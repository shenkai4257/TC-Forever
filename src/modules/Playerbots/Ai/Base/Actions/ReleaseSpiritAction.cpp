/*
 * This file is part of the mod-playerbots module for AzerothCore. See AUTHORS file for Copyright
 * information; released under GNU GPL v2 license, redistribute/modify under version 2 of the License,
 * or (at your option) any later version.
 */

#include "ReleaseSpiritAction.h"
#include "CellImpl.h"
#include "Corpse.h"
#include "Event.h"
#include "GridNotifiers.h"
#include "GridNotifiersImpl.h"
#include "Log.h"
#include "NearestNpcsValue.h"
#include "ObjectDefines.h"
#include "ObjectGuid.h"
#include "PlayerbotTextMgr.h"
#include "Playerbots.h"
#include "MiscPackets.h"
#include "NPCPackets.h"
#include "SpellPackets.h"
#include "ServerFacade.h"

// ReleaseSpiritAction implementation
bool ReleaseSpiritAction::Execute(Event event)
{
    if (bot->IsAlive())
    {
        if (!bot->InBattleground())
        {
            botAI->TellMasterNoFacing(PlayerbotTextMgr::instance().GetBotTextOrDefault(
                "release_spirit_not_dead_wait", "I am not dead, will wait here", {}));
            // -follow in bg is overwriten each tick with +follow
            // +stay in bg causes stuttering effect as bot is cycled between +stay and +follow each tick
            botAI->ChangeStrategy("-follow,+stay", BOT_STATE_NON_COMBAT);
        }

        return false;
    }

    if (bot->GetCorpse() && bot->HasPlayerFlag(PLAYER_FLAGS_GHOST))
    {
        botAI->TellMasterNoFacing(PlayerbotTextMgr::instance().GetBotTextOrDefault(
            "release_spirit_already_spirit", "I am already a spirit", {}));
        return false;
    }

    WorldPacket const& packet = event.getPacket();
    const std::string message = !packet.empty() && packet.GetOpcode() == CMSG_REPOP_REQUEST
        ? PlayerbotTextMgr::instance().GetBotTextOrDefault("release_spirit_releasing", "Releasing...", {})
        : PlayerbotTextMgr::instance().GetBotTextOrDefault("release_spirit_meet_graveyard", "Meet me at the graveyard", {});
    botAI->TellMasterNoFacing(message);

    IncrementDeathCount();
    bot->DurabilityRepairAll(false, 1.0f, false);
    LogRelease("released");

    botAI->RunOnWorldThread("repop", [](Player* bot) {
        WorldPacket rawRepop(CMSG_REPOP_REQUEST);
        WorldPackets::Misc::RepopRequest repop(std::move(rawRepop));
        bot->GetSession()->HandleRepopRequest(repop);
    });

    return true;
}

void ReleaseSpiritAction::IncrementDeathCount() const
{
    // BG deaths don't count, matching PlayerbotAI::DoNextAction.
    if (bot->InBattleground())
        return;

    // Death Count to prevent skeleton piles
    Player* master = botAI->GetMaster();
    if (!master || GET_PLAYERBOT_AI(master))
    {
        uint32 deathCount = AI_VALUE(uint32, "death count");
        context->GetValue<uint32>("death count")->Set(deathCount + 1);
    }
}

void ReleaseSpiritAction::LogRelease(std::string const& releaseMsg) const
{
    const std::string teamPrefix = bot->GetTeamId() == TEAM_ALLIANCE ? "A" : "H";

    TC_LOG_DEBUG("playerbots", "Bot {} {}:{} <{}> {}",
        bot->GetGUID().ToString().c_str(),
        teamPrefix,
        bot->GetLevel(),
        bot->GetName().c_str(),
        releaseMsg.c_str());
}

// AutoReleaseSpiritAction implementation
bool AutoReleaseSpiritAction::Execute(Event /*event*/)
{
    IncrementDeathCount();
    bot->DurabilityRepairAll(false, 1.0f, false);
    LogRelease("auto released");

    botAI->RunOnWorldThread("repop", [](Player* bot) {
        WorldPacket rawRepop(CMSG_REPOP_REQUEST);
        WorldPackets::Misc::RepopRequest repop(std::move(rawRepop));
        bot->GetSession()->HandleRepopRequest(repop);
    });

    LogRelease("releases spirit");

    if (bot->InBattleground())
    {
        return HandleBattlegroundSpiritHealer();
    }

    botAI->SetNextCheckDelay(1000);
    return true;
}

bool AutoReleaseSpiritAction::isUseful()
{
    if (!bot->isDead() || bot->InArena())
        return false;

    if (bot->InBattleground())
        return ShouldDelayBattlegroundRelease();

    if (bot->HasPlayerFlag(PLAYER_FLAGS_GHOST))
        return false;

    return ShouldAutoRelease();
}

bool AutoReleaseSpiritAction::HandleBattlegroundSpiritHealer()
{
    constexpr uint32_t RESURRECT_DELAY = 15;
    const time_t now = time(nullptr);

    if ((now - m_bgGossipTime < RESURRECT_DELAY) &&
        bot->HasAura(SPELL_WAITING_FOR_RESURRECT))
    {
        return false;
    }

    float bgRange = 2000.0f;
    // A ghost inside a flag room has no line of sight to the guide across the base geometry, and the
    // "nearest npcs" value drops every unit that fails its LOS check - that is why the spirit service
    // was never found and bots stayed ghosts for the whole match. Search without LOS here.
    Unit* spiritHealer = nullptr;
    {
        std::list<Unit*> targets;
        Trinity::AnyUnitInObjectRangeCheck check(bot, bgRange);
        Trinity::UnitListSearcher<Trinity::AnyUnitInObjectRangeCheck> searcher(bot, targets, check);
        Cell::VisitAllObjects(bot, searcher, bgRange);

        for (Unit* unit : targets)
        {
            if (!unit || !unit->IsInWorld() || !unit->IsFriendlyTo(bot) || !unit->IsSpiritService())
                continue;
            if (!spiritHealer || bot->GetDistance(unit) < bot->GetDistance(spiritHealer))
                spiritHealer = unit;
        }
    }

    TC_LOG_INFO("playerbots", "BG release: {} ghost={} healer={} dist={:.1f}",
                bot->GetName(), bot->HasPlayerFlag(PLAYER_FLAGS_GHOST),
                spiritHealer ? spiritHealer->GetName() : "<none>",
                spiritHealer ? bot->GetDistance(spiritHealer) : -1.0f);

    if (!spiritHealer)
        return false;

    if (bot->GetDistance(spiritHealer) >= INTERACTION_DISTANCE)
    {
        // Teleport to the nearest friendly spirit guide when not in range of one yet; the next tick
        // resurrects the bot there.
        bot->RemoveAurasWithInterruptFlags(SpellAuraInterruptFlags::LeaveWorld | SpellAuraInterruptFlags::EnterWorld);
        bot->TeleportTo(bot->GetMapId(), spiritHealer->GetPositionX(), spiritHealer->GetPositionY(), spiritHealer->GetPositionZ(), 0.f);
        RESET_AI_VALUE(bool, "combat::self target");
        RESET_AI_VALUE(WorldPosition, "current position");
        return true;
    }

    // A player clicks the guide's gossip option to come back; a bot cannot, so it revives here, the
    // same way SpiritHealerAction revives at a world graveyard.
    bot->ResurrectPlayer(0.5f);
    bot->SpawnCorpseBones();
    RESET_AI_VALUE(bool, "combat::self target");
    RESET_AI_VALUE(Unit*, "current target");
    bot->SetTarget(ObjectGuid::Empty);
    TC_LOG_INFO("playerbots", "BG release: {} resurrected at {}", bot->GetName(), spiritHealer->GetName());
    return true;
}

bool AutoReleaseSpiritAction::ShouldAutoRelease() const
{
    if (!bot->GetGroup())
        return true;

    Player* groupLeader = botAI->GetGroupLeader();
    if (!groupLeader || groupLeader == bot)
        return true;

    if (!IsRealPlayer(botAI->GetMaster()))
        return true;

    if (IsRealPlayer(botAI->GetMaster()) &&
        groupLeader->GetMapId() == bot->GetMapId() &&
        bot->GetMap() &&
        (bot->GetMap()->IsRaid() || bot->GetMap()->IsDungeon()))
    {
        return false;
    }

    return ServerFacade::instance().IsDistanceGreaterThan(
        AI_VALUE2(float, "distance", "group leader"),
        sPlayerbotAIConfig.SightDistance);
}

bool AutoReleaseSpiritAction::ShouldDelayBattlegroundRelease() const
{
    // The below delays release to spirit with 6 seconds.
    // This prevents currently casted (ranged) spells to be re-directed to the died bot's ghost.

    // If the bot already is a spirit, reset release time and return true
    if (bot->HasPlayerFlag(PLAYER_FLAGS_GHOST))
    {
        botAI->bgReleaseAttemptTime = 0;
        return true;
    }

    // Delay release to spirit.
    const time_t now = time(nullptr);
    constexpr time_t RELEASE_DELAY = 6;

    if (botAI->bgReleaseAttemptTime == 0)
        botAI->bgReleaseAttemptTime = now;

    if (now - botAI->bgReleaseAttemptTime < RELEASE_DELAY)
        return false;

    botAI->bgReleaseAttemptTime = 0;
    return true;
}

bool RepopAction::Execute(Event /*event*/)
{
    WorldSafeLocsEntry const* graveyard = GetGrave(
        AI_VALUE(uint32, "death count") > 10 ||
        CalculateDeadTime() > 30 * MINUTE
    );

    if (!graveyard)
        return false;

    PerformGraveyardTeleport(graveyard);
    return true;
}

bool RepopAction::isUseful()
{
    return !bot->InBattleground();
}

int64 RepopAction::CalculateDeadTime() const
{
    if (Corpse* corpse = bot->GetCorpse())
        return time(nullptr) - corpse->GetGhostTime();

    return bot->isDead() ? 0 : 60 * MINUTE;
}

void RepopAction::PerformGraveyardTeleport(WorldSafeLocsEntry const* graveyard) const
{
    bot->RemoveAurasWithInterruptFlags(SpellAuraInterruptFlags::LeaveWorld | SpellAuraInterruptFlags::EnterWorld);
    bot->TeleportTo(graveyard->Loc.GetMapId(), graveyard->Loc.GetPositionX(), graveyard->Loc.GetPositionY(),
                    graveyard->Loc.GetPositionZ(), 0.f);
    RESET_AI_VALUE(bool, "combat::self target");
    RESET_AI_VALUE(WorldPosition, "current position");
}

// SelfResurrectAction implementation for Warlock's Soulstone Resurrection/Shaman's Reincarnation
bool SelfResurrectAction::Execute(Event /*event*/)
{
    if (!bot->IsAlive() && !(bot->m_activePlayerData->SelfResSpells.empty()))
    {
        botAI->RunOnWorldThread("self resurrect", [](Player* bot) {
            // HandleSelfResOpcode (SpellHandler.cpp:447) rejects anything not present in
            // SelfResSpells, so the default SpellID = 0 was silently refused and the action never
            // resurrected anybody. Send a spell the player really holds.
            auto const& selfResSpells = bot->m_activePlayerData->SelfResSpells;
            if (selfResSpells.empty())
                return;

            WorldPacket rawSelfRes(CMSG_SELF_RES);
            WorldPackets::Spells::SelfRes selfRes(std::move(rawSelfRes));
            selfRes.SpellID = selfResSpells[0];
            bot->GetSession()->HandleSelfResOpcode(selfRes);
        });
        return true;
    }
    return false;
}
bool SelfResurrectAction::isUseful()
{
    return !bot->IsAlive() && !(bot->m_activePlayerData->SelfResSpells.empty());
}
