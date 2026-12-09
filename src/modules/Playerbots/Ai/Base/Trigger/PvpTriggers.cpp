/*
 * This file is part of the mod-playerbots module for AzerothCore. See AUTHORS file for Copyright
 * information; released under GNU GPL v2 license, redistribute/modify under version 2 of the License,
 * or (at your option) any later version.
 */

#include "PvpTriggers.h"

#include "BattlegroundConstants.h"
#include "BattlegroundMgr.h"
#include "GenericTriggers.h"
#include "GameObject.h"
#include "ObjectAccessor.h"
#include "Playerbots.h"
#include "PvpValues.h"
#include "ServerFacade.h"
#include "Timer.h"

namespace
{
constexpr uint8 WSG_FLAG_STATE_ON_BASE = 0;
constexpr uint8 WSG_FLAG_STATE_ON_PLAYER = 2;

constexpr float WSG_ALLIANCE_FLAG_X = 1539.219f;
constexpr float WSG_ALLIANCE_FLAG_Y = 1481.747f;
constexpr float WSG_HORDE_FLAG_X = 915.958f;
constexpr float WSG_HORDE_FLAG_Y = 1433.925f;

TeamId OtherTeam(TeamId team) { return team == TEAM_ALLIANCE ? TEAM_HORDE : TEAM_ALLIANCE; }

// a game from the random queue records BATTLEGROUND_RB as the player's type: use the rolled map
BattlegroundTypeId RealBgType(Player* bot)
{
    BattlegroundTypeId bgType = bot->GetBattlegroundTypeId();
    if (bgType == BATTLEGROUND_RB && bot->GetBattleground())
        bgType = bot->GetBattleground()->GetTypeID();
    return bgType;
}
}  // namespace

bool WsgSupportThreat::IsActive()
{
    Battleground* bg = bot->GetBattleground();
    return bg && bg->GetTypeID() == BATTLEGROUND_WS && bg->GetStatus() == STATUS_IN_PROGRESS && bot->IsAlive() &&
           !context->GetValue<ObjectGuid>("wsg support target")->Get().IsEmpty();
}

bool EnemyPlayerNear::IsActive() { return AI_VALUE(Unit*, "enemy player target"); }

bool PlayerHasNoFlag::IsActive()
{
    Battleground* bg = bot->GetBattleground();
    if (bg && bg->GetTypeID() == BATTLEGROUND_WS)
        return bg->GetFlagPickerGUIDForAI(OtherTeam(bot->GetTeamId())) != bot->GetGUID();

    return false;
}

bool PlayerIsInBattleground::IsActive() { return botAI->GetBot()->InBattleground(); }

bool BgWaitingTrigger::IsActive()
{
    if (bot->InBattleground())
    {
        if (bot->GetBattleground() && bot->GetBattleground()->GetStatus() == STATUS_WAIT_JOIN)
            return true;
    }

    return false;
}

bool BgActiveTrigger::IsActive()
{
    if (bot->InBattleground())
    {
        if (bot->GetBattleground() && bot->GetBattleground()->GetStatus() == STATUS_IN_PROGRESS)
            return true;
    }

    return false;
}

bool BgEndedTrigger::IsActive()
{
    Battleground* bg = bot->GetBattleground();
    return bot->InBattleground() && bg && bg->GetStatus() == STATUS_WAIT_LEAVE;
}

bool BgInviteActiveTrigger::IsActive()
{
    if (bot->InBattleground() || !bot->InBattlegroundQueue())
        return false;

    for (uint8 i = 0; i < PLAYER_MAX_BATTLEGROUND_QUEUES; ++i)
    {
        BattlegroundQueueTypeId queueTypeId = bot->GetBattlegroundQueueTypeId(i);
        if (queueTypeId == BATTLEGROUND_QUEUE_NONE)
            continue;

        BattlegroundQueue& bgQueue = sBattlegroundMgr->GetBattlegroundQueue(queueTypeId);

        GroupQueueInfo ginfo;
        if (bgQueue.GetPlayerGroupInfoData(bot->GetGUID(), &ginfo))
        {
            if (ginfo.IsInvitedToBGInstanceGUID && ginfo.RemoveInviteTime)
            {
                TC_LOG_INFO("playerbots", "Bot {} <{}> ({} {}) : Invited to BG but not in BG",
                         bot->GetGUID().ToString().c_str(), bot->GetName(), bot->GetLevel(),
                         bot->GetTeamId() == TEAM_ALLIANCE ? "A" : "H");
                return true;
            }
        }
    }

    return false;
}

bool InsideBGTrigger::IsActive() { return bot->InBattleground() && bot->GetBattleground(); }

bool PlayerIsInBattlegroundWithoutFlag::IsActive()
{
    Battleground* bg = bot->GetBattleground();
    if (bg && bg->GetTypeID() == BATTLEGROUND_WS)
        return bg->GetFlagPickerGUIDForAI(OtherTeam(bot->GetTeamId())) != bot->GetGUID();

    return bot->InBattleground();
}

bool PlayerHasFlag::IsActive() { return IsCapturingFlag(bot); }

bool PlayerHasFlag::IsCapturingFlag(Player* bot)
{
    if (!bot->InBattleground())
        return false;

    Battleground* bg = bot->GetBattleground();
    if (!bg || bg->GetTypeID() != BATTLEGROUND_WS)
        return false;

    // Bot carries the enemy flag and is therefore holding an enemy objective.
    if (bot->GetGUID() == bg->GetFlagPickerGUIDForAI(TEAM_ALLIANCE))
    {
        if (!bg->GetFlagPickerGUIDForAI(TEAM_HORDE).IsEmpty())
            return bot->GetExactDist2d(WSG_HORDE_FLAG_X, WSG_HORDE_FLAG_Y) > 36.0f;
        return true;
    }

    if (bot->GetGUID() == bg->GetFlagPickerGUIDForAI(TEAM_HORDE))
    {
        if (!bg->GetFlagPickerGUIDForAI(TEAM_ALLIANCE).IsEmpty())
            return bot->GetExactDist2d(WSG_ALLIANCE_FLAG_X, WSG_ALLIANCE_FLAG_Y) > 36.0f;
        return true;
    }

    return false;
}

bool TeamHasFlag::IsActive()
{
    if (!botAI->GetBot()->InBattleground())
        return false;

    Battleground* bg = bot->GetBattleground();
    if (!bg || bg->GetTypeID() != BATTLEGROUND_WS)
        return false;

    ObjectGuid botGuid = bot->GetGUID();
    TeamId teamId = bot->GetTeamId();
    TeamId enemyTeamId = OtherTeam(teamId);

    if (botGuid == bg->GetFlagPickerGUIDForAI(TEAM_ALLIANCE) || botGuid == bg->GetFlagPickerGUIDForAI(TEAM_HORDE))
        return false;

    bool ownTeamHasFlag = bg->GetFlagStateForAI(enemyTeamId) == WSG_FLAG_STATE_ON_PLAYER;
    bool enemyTeamHasFlag = bg->GetFlagStateForAI(teamId) == WSG_FLAG_STATE_ON_PLAYER;

    return ownTeamHasFlag && !enemyTeamHasFlag;
}

bool EnemyTeamHasFlag::IsActive()
{
    if (!botAI->GetBot()->InBattleground())
        return false;

    Battleground* bg = bot->GetBattleground();
    if (!bg || bg->GetTypeID() != BATTLEGROUND_WS)
        return false;

    // The flag owned by our team is held by an enemy player.
    return bg->GetFlagStateForAI(bot->GetTeamId()) == WSG_FLAG_STATE_ON_PLAYER;
}

bool EnemyFlagCarrierNear::IsActive()
{
    Unit* carrier = AI_VALUE(Unit*, "enemy flag carrier");
    Battleground* bg = bot->GetBattleground();
    if (bg && bg->GetTypeID() == BATTLEGROUND_WS)
        return CanRespondToWsgCarrier(botAI, carrier);

    return false;
}

bool WsgEscortSeparated::IsActive() { return ShouldRegroupWsgEscort(botAI); }

bool WsgFlagStateChanged::IsActive()
{
    Battleground* bg = bot->GetBattleground();
    bool isWarsong = bg && bg->GetTypeID() == BATTLEGROUND_WS;
    if (!isWarsong || bg->GetStatus() != STATUS_IN_PROGRESS || !bot->IsAlive())
    {
        _initialized = false;
        _markerValid = false;
        _lastMarkerSampleMs = 0;
        return false;
    }

    uint8 allianceFlagState = bg->GetFlagStateForAI(TEAM_ALLIANCE);
    uint8 hordeFlagState = bg->GetFlagStateForAI(TEAM_HORDE);
    ObjectGuid alliancePicker = bg->GetFlagPickerGUIDForAI(TEAM_ALLIANCE);
    ObjectGuid hordePicker = bg->GetFlagPickerGUIDForAI(TEAM_HORDE);
    bool allianceBaseReady = allianceFlagState == WSG_FLAG_STATE_ON_BASE;
    bool hordeBaseReady = hordeFlagState == WSG_FLAG_STATE_ON_BASE;
    WsgTeamAssignment assignment = context->GetValue<WsgTeamAssignment>("wsg team assignment")->Get();

    bool changed =
        !_initialized || _instanceId != bg->GetInstanceID() || _allianceFlagState != allianceFlagState ||
        _hordeFlagState != hordeFlagState || _alliancePicker != alliancePicker || _hordePicker != hordePicker ||
        _allianceBaseReady != allianceBaseReady || _hordeBaseReady != hordeBaseReady || _role != assignment.Role ||
        _defenders != assignment.Defenders || _escorts != assignment.Escorts || _escort != assignment.Escort ||
        _escortIndex != assignment.EscortIndex || _baseDefender != assignment.BaseDefender ||
        _defender != assignment.Defender || _attacker != assignment.Attacker || _returner != assignment.Returner ||
        _committedAttack != assignment.CommittedAttack || _assignmentValid != assignment.Valid;

    _initialized = true;
    _instanceId = bg->GetInstanceID();
    _allianceFlagState = allianceFlagState;
    _hordeFlagState = hordeFlagState;
    _alliancePicker = alliancePicker;
    _hordePicker = hordePicker;
    _allianceBaseReady = allianceBaseReady;
    _hordeBaseReady = hordeBaseReady;
    _role = assignment.Role;
    _defenders = assignment.Defenders;
    _escorts = assignment.Escorts;
    _escortIndex = assignment.EscortIndex;
    _escort = assignment.Escort;
    _baseDefender = assignment.BaseDefender;
    _defender = assignment.Defender;
    _attacker = assignment.Attacker;
    _returner = assignment.Returner;
    _committedAttack = assignment.CommittedAttack;
    _assignmentValid = assignment.Valid;
    return changed;
}

bool PlayerWantsInBattlegroundTrigger::IsActive()
{
    if (bot->InBattleground())
        return false;

    if (bot->GetBattleground() && bot->GetBattleground()->GetStatus() == STATUS_WAIT_JOIN)
        return false;

    if (bot->GetBattleground() && bot->GetBattleground()->GetStatus() == STATUS_IN_PROGRESS)
        return false;

    if (bot->IsDeserter())
        return false;

    return true;
}

bool VehicleNearTrigger::IsActive()
{
    GuidVector npcs = AI_VALUE(GuidVector, "nearest vehicles");
    return npcs.size();
}

bool InVehicleTrigger::IsActive() { return botAI->IsInVehicle(); }
