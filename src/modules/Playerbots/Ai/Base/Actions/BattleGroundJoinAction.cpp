/*
 * This file is part of the mod-playerbots module for AzerothCore. See AUTHORS file for Copyright
 * information; released under GNU GPL v2 license, redistribute/modify under version 2 of the License,
 * or (at your option) any later version.
 */

#include "BattleGroundJoinAction.h"
#include <cstring>
#include "BattlegroundPackets.h"
#include "LFGPacketsCommon.h"
#include "SpellPackets.h"

namespace
{
    // 3.3.5 constant: the client shows "leave battleground" once the match is over.
    constexpr uint32 TIME_TO_AUTOREMOVE = 60000;
}
#include "BattlegroundMgr.h"
#include "Event.h"
#include "GameTime.h"
#include "GroupMgr.h"
#include "PlayerbotAI.h"
#include "PlayerbotOperations.h"
#include "PlayerbotWorldThreadProcessor.h"
#include "Playerbots.h"
#include "PositionValue.h"
#include "RandomPlayerbotFactory.h"

namespace
{
// AC's BG status WAIT_JOIN handler: cancel the mount aura before the port request, rebuild the
// engines, and install the queue-side BG strategy until the teleport lands and the normal
// battleground switch can take over from GetBattleground().
void ApplyBattlegroundJoinState(PlayerbotAI* botAI)
{
    Player* bot = botAI->GetBot();
    botAI->ResetStrategies();
    if (!bot->GetBattleground())
        botAI->ChangeStrategy("+bg", BOT_STATE_NON_COMBAT);

    botAI->GetAiObjectContext()->GetValue<uint32>("bg role")->Set(urand(0, 9));
    PositionMap& posMap = botAI->GetAiObjectContext()->GetValue<PositionMap&>("position")->Get();
    PositionInfo pos = botAI->GetAiObjectContext()->GetValue<PositionMap&>("position")->Get()["bg objective"];
    pos.Reset();
    posMap["bg objective"] = pos;
}
}  // namespace

bool BGJoinAction::Execute(Event /*event*/)
{
    uint32 queueType = AI_VALUE(uint32, "bg type");
    if (!queueType)  // force join to fill bg
    {
        if (bgList.empty() && !isUseful())
            return false;

        if (bgList.empty())
            return false;

        BattlegroundQueueTypeId queueTypeId = (BattlegroundQueueTypeId)bgList[urand(0, bgList.size() - 1)];

        // 1.60 has no arena queues.
        botAI->GetAiObjectContext()->GetValue<uint32>("bg type")->Set(uint32(queueTypeId.GetPacked()));
        queueType = uint32(queueTypeId.GetPacked());
    }

    return JoinQueue(queueType);
}

bool BGJoinAction::canJoinBg(BattlegroundQueueTypeId queueTypeId, BattlegroundBracketId bracketId)
{
    // check if bot can join this bracket for the specific Battleground/Arena type
    BattlegroundTypeId bgTypeId = BattlegroundTypeId(queueTypeId.BattlemasterListId);

    // check if already in queue
    if (bot->InBattlegroundQueueForBattlegroundQueueType(queueTypeId))
        return false;

    // check too low/high level
    if (!bot->GetBGAccessByLevel(bgTypeId))
        return false;

    // check if the bracket exists for the bot's level for the specific Battleground/Arena type
    BattlegroundTemplate const* bg = sBattlegroundMgr->GetBattlegroundTemplateByTypeId(bgTypeId);
    uint32 mapId = uint32(bg->MapIDs.front());
    PVPDifficultyEntry const* pvpDiff = DB2Manager::GetBattlegroundBracketByLevel(mapId, bot->GetLevel());
    if (!pvpDiff)
        return false;

    BattlegroundBracketId bracket_temp = pvpDiff->GetBracketId();

    if (bracket_temp != bracketId)
        return false;

    return true;
}

bool BGJoinAction::shouldJoinBg(BattlegroundQueueTypeId queueTypeId, BattlegroundBracketId bracketId)
{
    BattlegroundTypeId bgTypeId = BattlegroundTypeId(queueTypeId.BattlemasterListId);
    BattlegroundTemplate const* bg = sBattlegroundMgr->GetBattlegroundTemplateByTypeId(bgTypeId);
    if (!bg)
        return false;

    TeamId teamId = bot->GetTeamId();
    // One match is sized by the population the core actually starts, not by the template maximum:
    // with min=10 and max=40 demanding 40 bots per side is what unbalanced the queues.
    uint32 BracketSize = std::min<uint32>(bg->GetMinPlayersPerTeam(), bg->GetMaxPlayersPerTeam()) * 2;
    uint32 TeamSize = std::min<uint32>(bg->GetMinPlayersPerTeam(), bg->GetMaxPlayersPerTeam());

    // If the bot is in a group, only the leader can queue
    if (bot->GetGroup() && !bot->GetGroup()->IsLeader(bot->GetGUID()))
        return false;

    // Check if bots should join Battleground
    uint32 bgAllianceBotCount = sRandomPlayerbotMgr.BattlegroundData[queueTypeId.GetPacked()][bracketId].bgAllianceBotCount;
    uint32 bgAlliancePlayerCount = sRandomPlayerbotMgr.BattlegroundData[queueTypeId.GetPacked()][bracketId].bgAlliancePlayerCount;
    uint32 bgHordeBotCount = sRandomPlayerbotMgr.BattlegroundData[queueTypeId.GetPacked()][bracketId].bgHordeBotCount;
    uint32 bgHordePlayerCount = sRandomPlayerbotMgr.BattlegroundData[queueTypeId.GetPacked()][bracketId].bgHordePlayerCount;
    uint32 demandedSlots =
        sRandomPlayerbotMgr.BattlegroundData[queueTypeId.GetPacked()][bracketId].DemandedBgSlotsPerTeam(TeamSize, teamId);

    if (teamId == TEAM_ALLIANCE)
    {
        if ((bgAllianceBotCount + bgAlliancePlayerCount) < demandedSlots)
            return true;
    }
    else
    {
        if ((bgHordeBotCount + bgHordePlayerCount) < demandedSlots)
            return true;
    }

    return false;
}

bool BGJoinAction::isUseful()
{
    // Diagnostic: sample one rejection reason several times a second is too noisy, so at most one per second.
    auto reject = [&](char const* why) -> bool
    {
        // level<10 bots flood this (they can never queue), so they are not logged: what matters is why
        // bots that SHOULD be able to join do not. Every other reason is sampled once per 3 seconds.
        if (std::strcmp(why, "level<10") != 0)
        {
            static std::unordered_map<std::string, time_t> lastLog;
            time_t const now = time(nullptr);
            time_t& last = lastLog[why];
            if (now - last >= 3)
            {
                last = now;
                TC_LOG_ERROR("playerbots", "bg join rejected: {} lvl {} ({})", bot->GetName(), bot->GetLevel(), why);
            }
        }
        return false;
    };

    // do not try if BG bots disabled
    if (!sPlayerbotAIConfig.RandomBotJoinBG)
        return reject("disabled");

    // can't queue while in BG/Arena
    if (bot->InBattleground())
        return reject("in bg");

    // can't queue while in BG/Arena queue
    if (bot->InBattlegroundQueue())
        return reject("in queue");

    // check level
    if (bot->GetLevel() < 10)
        return reject("level<10");

    // do not try if with player master
    if (IsRealPlayer(GET_PLAYERBOT_AI(bot)->GetMaster()))
        return reject("player master");

    // do not try if in group, if in group only leader can queue
    if (bot->GetGroup() && !bot->GetGroup()->IsLeader(bot->GetGUID()))
        return reject("group non-leader");

    // do not try if in combat
    if (bot->IsInCombat())
        return reject("in combat");

    // check Deserter debuff
    if (bot->IsDeserter())
        return reject("deserter");

    // check if has free queue slots (pointless as already making sure not in queue)
    // keeping just in case.
    if (!bot->HasFreeBattlegroundQueueId())
        return reject("no free queue slot");

    // do not try if in dungeon
    // Map* map = bot->GetMap();
    // if (map && map->Instanceable())
    //     return false;

    bgList.clear();

    // RandomBotAutoJoinBG: the randombot manager owns the queues (RandomPlayerbotMgr::UpdateBgAutoQueue).
    // It has to: this action only runs in the non-combat engine, a bot that is fighting never reaches it,
    // and only the manager knows how many running instances a per-team target has to account for. When both
    // paths added bots the queue ended up with 40 on one side and 8 on the other.
    if (sPlayerbotAIConfig.RandomBotAutoJoinBG)
        return false;

    // 1.60: bots support Warsong Gulch, Arathi Basin and Alterac Valley. The queue is addressed by the
    // template id, not by the 3.3.5 queue enum.
    BattlegroundTypeId const bgTypes[] = { BATTLEGROUND_WS, BATTLEGROUND_AB, BATTLEGROUND_AV };
    bool foundTemplate = false;
    bool foundBracket = false;
    bool foundJoinable = false;
    bool realPlayerWaiting = false;
    for (BattlegroundTypeId bgType : bgTypes)
    {
        BattlegroundTemplate const* bgTemplate = sBattlegroundMgr->GetBattlegroundTemplateByTypeId(bgType);
        if (!bgTemplate || bgTemplate->MapIDs.empty())
            continue;
        foundTemplate = true;

        BattlegroundQueueTypeId queueTypeId =
            sBattlegroundMgr->BGQueueTypeId(uint16(bgTemplate->Id), BattlegroundQueueIdType::Battleground, false, 0);
        uint32 const mapId = uint32(bgTemplate->MapIDs.front());
        PVPDifficultyEntry const* pvpDiff = DB2Manager::GetBattlegroundBracketByLevel(mapId, bot->GetLevel());
        if (!pvpDiff)
            continue;
        foundBracket = true;

        BattlegroundBracketId const bracketId = pvpDiff->GetBracketId();
        if (!canJoinBg(queueTypeId, bracketId))
            continue;
        foundJoinable = true;

        // With auto join off, random bots only fill a queue a real player has already joined.
        bool realPlayerQueued = false;
        for (Player* player : sRandomPlayerbotMgr.GetPlayers())
        {
            if (!player || !player->IsInWorld() || !player->GetSession() || player->GetSession()->IsBot())
                continue;
            if (player->InBattlegroundQueueForBattlegroundQueueType(queueTypeId))
            {
                realPlayerQueued = true;
                break;
            }
        }
        if (!realPlayerQueued)
            continue;
        realPlayerWaiting = true;

        // No login delay here: a real player is waiting, and the bots logged in to fill his queue
        // (RandomPlayerbotMgr::UpdateBgFill) have to be able to join right away. One demand model
        // for both paths: shouldJoinBg() reads BattlegroundData (the manager's snapshot).
        if (!shouldJoinBg(queueTypeId, bracketId))
            continue;

        bgList.push_back(uint32(queueTypeId.GetPacked()));
    }

    if (!foundTemplate)
        return reject("no bg template");
    if (!foundBracket)
        return reject("no bracket");
    if (!foundJoinable)
        return reject("canJoinBg");
    if (!realPlayerWaiting)
        return reject("no real player queued");
    if (bgList.empty())
        return reject("no demand");

    return true;
}

// Sends the join packet for whoever the caller hands in. Kept free of botAI so the randombot manager can
// fill a queue from its own tick (see RandomPlayerbotMgr::UpdateBgAutoQueue).
bool BGJoinAction::Enqueue(Player* bot, BattlegroundQueueTypeId queueTypeId)
{
    if (!bot || !bot->IsInWorld() || bot->InBattleground())
        return false;

    BattlegroundTypeId const bgTypeId = BattlegroundTypeId(queueTypeId.BattlemasterListId);
    if (!bot->GetBGAccessByLevel(bgTypeId))
        return false;

    if (bot->InBattlegroundQueueForBattlegroundQueueType(queueTypeId))
        return false;

    char const* name = "BG";
    switch (bgTypeId)
    {
        case BATTLEGROUND_AV: name = "AV"; break;
        case BATTLEGROUND_WS: name = "WSG"; break;
        case BATTLEGROUND_AB: name = "AB"; break;
        case BATTLEGROUND_RB: name = "Random"; break;
        default: break;
    }

    TC_LOG_INFO("playerbots", "Bot {} {}:{} <{}> queued {}", bot->GetGUID().ToString().c_str(),
                bot->GetTeamId() == TEAM_ALLIANCE ? "A" : "H", bot->GetLevel(), bot->GetName(), name);

    // 12.x takes the structured battlemaster join packet (packed queue id). QueueIDs is an Array
    // (vector-backed, starts empty): indexing it before growing it writes through a null pointer.
    WorldPacket rawJoin(CMSG_BATTLEMASTER_JOIN);
    WorldPackets::Battleground::BattlemasterJoin joinPacket(std::move(rawJoin));
    joinPacket.QueueIDs.emplace_back(queueTypeId.GetPacked());
    bot->GetSession()->HandleBattlemasterJoinOpcode(joinPacket);

    // The handler drops the join silently on several checks (permissions, deserter, free slots ...).
    // Report it instead of claiming the bot queued.
    if (!bot->InBattlegroundQueueForBattlegroundQueueType(queueTypeId))
    {
        static time_t lastFailLog = 0;
        time_t const now = time(nullptr);
        if (now - lastFailLog >= 3)
        {
            lastFailLog = now;
            TC_LOG_ERROR("playerbots", "bg join rejected by handler: {} lvl {} (queue not registered)", bot->GetName(),
                         bot->GetLevel());
        }
        return false;
    }

    return true;
}

bool BGJoinAction::JoinQueue(uint32 type)
{
    // ignore if player is already in BG, is logging out, or already being teleport
    if (!bot || (!bot->IsInWorld() && !bot->IsBeingTeleported()) || bot->InBattleground())
        return false;

    // get BG TypeId
    BattlegroundQueueTypeId queueTypeId = BattlegroundQueueTypeId(type);
    BattlegroundTypeId bgTypeId = BattlegroundTypeId(queueTypeId.BattlemasterListId);

    BattlegroundTemplate const* bg = sBattlegroundMgr->GetBattlegroundTemplateByTypeId(bgTypeId);
    if (!bg)
        return false;

    uint32 mapId = uint32(bg->MapIDs.front());
    PVPDifficultyEntry const* pvpDiff = DB2Manager::GetBattlegroundBracketByLevel(mapId, bot->GetLevel());
    if (!pvpDiff)
        return false;

    // check if already in queue / level access (Enqueue re-checks, keep the "bg type" reset below honest)
    if (bot->InBattlegroundQueueForBattlegroundQueueType(queueTypeId))
        return false;

    if (!bot->GetBGAccessByLevel(bgTypeId))
        return false;

    botAI->GetAiObjectContext()->GetValue<uint32>("bg type")->Set(0);

    return Enqueue(bot, queueTypeId);
}

// Not sure if this has ever worked, but it should be similar to BGJoinAction::shouldJoinBg
bool FreeBGJoinAction::shouldJoinBg(BattlegroundQueueTypeId queueTypeId, BattlegroundBracketId bracketId)
{
    BattlegroundTypeId bgTypeId = BattlegroundTypeId(queueTypeId.BattlemasterListId);
    BattlegroundTemplate const* bg = sBattlegroundMgr->GetBattlegroundTemplateByTypeId(bgTypeId);
    if (!bg)
        return false;

    TeamId teamId = bot->GetTeamId();

    // One match is sized by the population the core actually starts, not by the template maximum:
    // with min=10 and max=40 demanding 40 bots per side is what unbalanced the queues.
    uint32 BracketSize = std::min<uint32>(bg->GetMinPlayersPerTeam(), bg->GetMaxPlayersPerTeam()) * 2;
    uint32 TeamSize = std::min<uint32>(bg->GetMinPlayersPerTeam(), bg->GetMaxPlayersPerTeam());

    // If the bot is in a group, only the leader can queue
    if (bot->GetGroup() && !bot->GetGroup()->IsLeader(bot->GetGUID()))
        return false;

    // Check if bots should join Battleground
    uint32 bgAllianceBotCount = sRandomPlayerbotMgr.BattlegroundData[queueTypeId.GetPacked()][bracketId].bgAllianceBotCount;
    uint32 bgAlliancePlayerCount = sRandomPlayerbotMgr.BattlegroundData[queueTypeId.GetPacked()][bracketId].bgAlliancePlayerCount;
    uint32 bgHordeBotCount = sRandomPlayerbotMgr.BattlegroundData[queueTypeId.GetPacked()][bracketId].bgHordeBotCount;
    uint32 bgHordePlayerCount = sRandomPlayerbotMgr.BattlegroundData[queueTypeId.GetPacked()][bracketId].bgHordePlayerCount;
    uint32 demandedSlots =
        sRandomPlayerbotMgr.BattlegroundData[queueTypeId.GetPacked()][bracketId].DemandedBgSlotsPerTeam(TeamSize, teamId);

    if (teamId == TEAM_ALLIANCE)
    {
        if ((bgAllianceBotCount + bgAlliancePlayerCount) < demandedSlots)
            return true;
    }
    else
    {
        if ((bgHordeBotCount + bgHordePlayerCount) < demandedSlots)
            return true;
    }

    return false;
}

bool BGLeaveAction::Execute(Event /*event*/)
{
    if (!(bot->InBattlegroundQueue() || bot->InBattleground()))
        return false;

    // botAI->ChangeStrategy("-bg", BOT_STATE_NON_COMBAT);

    if (BGStatusAction::LeaveBG(botAI))
        return true;

    // leave queue if not in BG
    BattlegroundQueueTypeId queueTypeId = bot->GetBattlegroundQueueTypeId(0);
    BattlegroundTypeId _bgTypeId = BattlegroundTypeId(queueTypeId.BattlemasterListId);
    uint8 type = false;
    uint16 unk = 0x1F90;
    uint8 unk2 = 0x0;
    bool IsRandomBot = sRandomPlayerbotMgr.IsRandomBot(bot);

    uint32 queueType = AI_VALUE(uint32, "bg type");
    if (!queueType)
        return false;

    TC_LOG_INFO("playerbots", "Bot {} {}:{} <{}> leaves {} queue", bot->GetGUID().ToString().c_str(),
             bot->GetTeamId() == TEAM_ALLIANCE ? "A" : "H", bot->GetLevel(), bot->GetName().c_str(),
             "BG");

    WorldPacket rawPort(CMSG_BATTLEFIELD_PORT);
    WorldPackets::Battleground::BattlefieldPort port(std::move(rawPort));
    port.Ticket.RequesterGuid = bot->GetGUID();
    port.Ticket.Id = uint32(queueTypeId.GetPacked());
    port.Ticket.Type = WorldPackets::LFG::RideType::Battlegrounds;
    port.AcceptedInvite = false;
    bot->GetSession()->HandleBattleFieldPortOpcode(port);

    if (IsRandomBot)
        botAI->SetMaster(nullptr);

    botAI->ResetStrategies(!IsRandomBot);
    botAI->GetAiObjectContext()->GetValue<uint32>("bg type")->Set(0);
    botAI->GetAiObjectContext()->GetValue<uint32>("bg role")->Set(0);

    return true;
}

bool BGStatusAction::LeaveBG(PlayerbotAI* botAI)
{
    Player* bot = botAI->GetBot();
    Battleground* bg = bot->GetBattleground();
    if (!bg)
        return false;
    bool isRandomBot = sRandomPlayerbotMgr.IsRandomBot(bot);

    if (isRandomBot)
        botAI->SetMaster(nullptr);

    botAI->ChangeStrategy("-warsong", BOT_STATE_COMBAT);
    botAI->ChangeStrategy("-warsong", BOT_STATE_NON_COMBAT);
    botAI->ChangeStrategy("-arathi", BOT_STATE_COMBAT);
    botAI->ChangeStrategy("-arathi", BOT_STATE_NON_COMBAT);
    botAI->ChangeStrategy("-alterac", BOT_STATE_COMBAT);
    botAI->ChangeStrategy("-alterac", BOT_STATE_NON_COMBAT);
    botAI->ChangeStrategy("-battleground", BOT_STATE_COMBAT);
    botAI->ChangeStrategy("-battleground", BOT_STATE_NON_COMBAT);

    TC_LOG_INFO("playerbots", "Bot {} {}:{} <{}> leaves {}", bot->GetGUID().ToString().c_str(),
             bot->GetTeamId() == TEAM_ALLIANCE ? "A" : "H", bot->GetLevel(), bot->GetName(),
             "BG");

    WorldPacket rawLeave(CMSG_BATTLEFIELD_LEAVE);
    WorldPackets::Battleground::BattlefieldLeave leave(std::move(rawLeave));
    bot->GetSession()->HandleBattlefieldLeaveOpcode(leave);

    botAI->ResetStrategies(!isRandomBot);
    botAI->GetAiObjectContext()->GetValue<uint32>("bg type")->Set(0);
    botAI->GetAiObjectContext()->GetValue<uint32>("bg role")->Set(0);
    PositionMap& posMap = botAI->GetAiObjectContext()->GetValue<PositionMap&>("position")->Get();
    PositionInfo pos = botAI->GetAiObjectContext()->GetValue<PositionMap&>("position")->Get()["bg objective"];
    pos.Reset();
    posMap["bg objective"] = pos;
    return true;
}

// Also true inside a match: STATUS_ACTIVE packets are what tell the bot the battle ended (AC left on
// the same packet with TIME_TO_AUTOREMOVE).
bool BGStatusAction::isUseful() { return bot->InBattlegroundQueue() || bot->InBattleground(); }

bool BGStatusAction::AcceptInvite(Player* bot)
{
    // Same guard as Execute(): the client is told "active" only after the teleport lands.
    if (!bot || !bot->IsInWorld() || !bot->InBattlegroundQueue() || bot->InBattleground() || bot->IsBeingTeleported())
        return false;

    for (uint8 slot = 0; slot < PLAYER_MAX_BATTLEGROUND_QUEUES; ++slot)
    {
        BattlegroundQueueTypeId queueTypeId = bot->GetBattlegroundQueueTypeId(slot);
        if (queueTypeId == BATTLEGROUND_QUEUE_NONE)
            continue;

        GroupQueueInfo ginfo;
        BattlegroundQueue& bgQueue = sBattlegroundMgr->GetBattlegroundQueue(queueTypeId);
        if (!bgQueue.GetPlayerGroupInfoData(bot->GetGUID(), &ginfo) || !ginfo.IsInvitedToBGInstanceGUID)
            continue;

        WorldPacket rawCancelMount(CMSG_CANCEL_MOUNT_AURA);
        WorldPackets::Spells::CancelMountAura cancelMount(std::move(rawCancelMount));
        bot->GetSession()->HandleCancelMountAuraOpcode(cancelMount);

        WorldPacket rawPort(CMSG_BATTLEFIELD_PORT);
        WorldPackets::Battleground::BattlefieldPort port(std::move(rawPort));
        port.Ticket.RequesterGuid = bot->GetGUID();
        port.Ticket.Id = uint32(queueTypeId.GetPacked());
        port.Ticket.Type = WorldPackets::LFG::RideType::Battlegrounds;
        port.AcceptedInvite = true;
        TC_LOG_INFO("playerbots", "Bot {} {}:{} <{}> accepts BG invite (queue {}) [manager]",
                    bot->GetGUID().ToString().c_str(), bot->GetTeamId() == TEAM_ALLIANCE ? "A" : "H", bot->GetLevel(),
                    bot->GetName(), queueTypeId.GetPacked());
        bot->GetSession()->HandleBattleFieldPortOpcode(port);
        if (PlayerbotAI* botAI = GET_PLAYERBOT_AI(bot))
            ApplyBattlegroundJoinState(botAI);
        return true;
    }

    return false;
}

bool BGStatusAction::Execute(Event /*event*/)
{
    if (!bot)
        return false;

    // A status packet sent to a bot that is already inside: the battle is over once the battleground
    // says STATUS_WAIT_LEAVE. This mirrors AC's Time1 == TIME_TO_AUTOREMOVE branch.
    if (bot->InBattleground())
    {
        Battleground* bg = bot->GetBattleground();
        if (bg && bg->GetStatus() == STATUS_WAIT_LEAVE)
            return LeaveBG(botAI);

        return false;
    }

    // 12.x delivers battleground status through structured packets that do not carry the
    // 3.3.5 layout. Accept an outstanding invite directly from the queue state instead.
    // Not while a teleport is already running: TeleportTo() refuses then and the bot would be
    // flagged as being in the battleground while still standing in the open world.
    if (!bot->InBattlegroundQueue() || bot->IsBeingTeleported())
        return false;

    for (uint8 slot = 0; slot < PLAYER_MAX_BATTLEGROUND_QUEUES; ++slot)
    {
        BattlegroundQueueTypeId queueTypeId = bot->GetBattlegroundQueueTypeId(slot);
        if (queueTypeId == BATTLEGROUND_QUEUE_NONE)
            continue;

        // Only accept an invite that is actually outstanding; a QUEUED/NONE packet must not make the
        // bot send a port request for a slot that is merely waiting.
        GroupQueueInfo info;
        if (!sBattlegroundMgr->GetBattlegroundQueue(queueTypeId).GetPlayerGroupInfoData(bot->GetGUID(), &info) ||
            !info.IsInvitedToBGInstanceGUID)
            continue;

        WorldPacket rawCancelMount(CMSG_CANCEL_MOUNT_AURA);
        WorldPackets::Spells::CancelMountAura cancelMount(std::move(rawCancelMount));
        bot->GetSession()->HandleCancelMountAuraOpcode(cancelMount);

        WorldPacket rawPort(CMSG_BATTLEFIELD_PORT);
        WorldPackets::Battleground::BattlefieldPort port(std::move(rawPort));
        port.Ticket.RequesterGuid = bot->GetGUID();
        port.Ticket.Id = uint32(queueTypeId.GetPacked());
        port.Ticket.Type = WorldPackets::LFG::RideType::Battlegrounds;
        port.AcceptedInvite = true;
        TC_LOG_INFO("playerbots", "Bot {} {}:{} <{}> accepts BG invite (queue {})",
                    bot->GetGUID().ToString().c_str(), bot->GetTeamId() == TEAM_ALLIANCE ? "A" : "H", bot->GetLevel(),
                    bot->GetName(), queueTypeId.GetPacked());
        bot->GetSession()->HandleBattleFieldPortOpcode(port);
        ApplyBattlegroundJoinState(botAI);
        return true;
    }

    return false;
}

bool BGStatusCheckAction::Execute(Event /*event*/)
{
    if (bot->IsBeingTeleported())
        return false;

    // 12.x pushes the invite to the client and has no status query. The "bg invite active"
    // trigger only fires for an outstanding invite, so accept it here instead of leaving the
    // queue (the old 3.3.5 code could re-query status; we cannot).
    if (!bot->InBattleground() && bot->InBattlegroundQueue())
    {
        BGStatusAction accept(botAI);
        return accept.Execute(Event());
    }

    return true;
}

bool BGStatusCheckAction::isUseful() { return bot->InBattlegroundQueue(); }

bool BGStrategyCheckAction::Execute(Event /*event*/)
{
    bool inside_bg = bot->InBattleground() && bot->GetBattleground();
    ;
    if (!inside_bg && botAI->HasStrategy("battleground", BOT_STATE_NON_COMBAT))
    {
        botAI->ResetStrategies();
        return true;
    }
    if (inside_bg && !botAI->HasStrategy("battleground", BOT_STATE_NON_COMBAT))
    {
        botAI->ResetStrategies();
        return false;
    }
    return false;
}
