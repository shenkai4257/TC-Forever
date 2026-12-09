/*
 * This file is part of the mod-playerbots module for AzerothCore. See AUTHORS file for Copyright
 * information; released under GNU GPL v2 license, redistribute/modify under version 2 of the License,
 * or (at your option) any later version.
 */

#include "BattleGroundTactics.h"

#include "BattleGroundJoinAction.h"
#include "Battleground.h"
#include "BattlegroundConstants.h"
#include "GameObject.h"
#include "MotionMaster.h"
#include "ObjectAccessor.h"
#include "Player.h"
#include "Playerbots.h"
#include "PvpValues.h"

#include <mutex>
#include <unordered_map>

namespace
{
std::unordered_map<uint32, BGStrategyData> bgStrategies;
std::mutex bgStrategiesMutex;

constexpr uint8 WSG_FLAG_STATE_ON_BASE = 0;
constexpr uint8 WSG_FLAG_STATE_ON_PLAYER = 2;
constexpr uint8 WSG_FLAG_STATE_ON_GROUND = 3;
constexpr uint8 WSG_DEFENDER_ROLES_VS_DEFENSIVE = 2;

constexpr float WSG_ALLIANCE_FLAG_X = 1539.219f;
constexpr float WSG_ALLIANCE_FLAG_Y = 1481.747f;
constexpr float WSG_ALLIANCE_FLAG_Z = 352.458f;
constexpr float WSG_HORDE_FLAG_X = 915.958f;
constexpr float WSG_HORDE_FLAG_Y = 1433.925f;
constexpr float WSG_HORDE_FLAG_Z = 346.193f;

TeamId OtherTeam(TeamId team) { return team == TEAM_ALLIANCE ? TEAM_HORDE : TEAM_ALLIANCE; }

uint32 BaseFlagEntry(TeamId team) { return team == TEAM_ALLIANCE ? BG_OBJECT_A_FLAG_WS_ENTRY : BG_OBJECT_H_FLAG_WS_ENTRY; }
uint32 DroppedFlagEntry(TeamId team)
{
    return team == TEAM_ALLIANCE ? BG_OBJECT_A_FLAG_GROUND_WS_ENTRY : BG_OBJECT_H_FLAG_GROUND_WS_ENTRY;
}

void BasePosition(TeamId team, float& x, float& y, float& z)
{
    if (team == TEAM_ALLIANCE)
    {
        x = WSG_ALLIANCE_FLAG_X;
        y = WSG_ALLIANCE_FLAG_Y;
        z = WSG_ALLIANCE_FLAG_Z;
    }
    else
    {
        x = WSG_HORDE_FLAG_X;
        y = WSG_HORDE_FLAG_Y;
        z = WSG_HORDE_FLAG_Z;
    }
}
}  // namespace

uint8 BGTactics::GetBotStrategyForTeam(Battleground* bg, TeamId teamId)
{
    if (!bg)
        return WS_STRATEGY_BALANCED;

    std::lock_guard<std::mutex> lock(bgStrategiesMutex);
    auto itr = bgStrategies.find(bg->GetInstanceID());
    if (itr == bgStrategies.end())
        return WS_STRATEGY_BALANCED;

    return teamId == TEAM_ALLIANCE ? itr->second.allianceStrategy : itr->second.hordeStrategy;
}

void BGTactics::SetBotStrategies(uint32 instanceId, BGStrategyData const& data)
{
    std::lock_guard<std::mutex> lock(bgStrategiesMutex);
    bgStrategies[instanceId] = data;
}

void BGTactics::ClearBotStrategies(uint32 instanceId)
{
    std::lock_guard<std::mutex> lock(bgStrategiesMutex);
    bgStrategies.erase(instanceId);
}

// The manager calls this the first time it sees an instance: one random plan per team, like AC's
// PlayerBotsBGScript::OnBattlegroundStart. Without it every match stayed BALANCED forever.
void BGTactics::EnsureBotStrategies(uint32 instanceId)
{
    std::lock_guard<std::mutex> lock(bgStrategiesMutex);
    if (bgStrategies.find(instanceId) != bgStrategies.end())
        return;

    BGStrategyData data;
    data.allianceStrategy = static_cast<uint8>(urand(0, WS_STRATEGY_MAX - 1));
    data.hordeStrategy = static_cast<uint8>(urand(0, WS_STRATEGY_MAX - 1));
    bgStrategies[instanceId] = data;
}

void BGTactics::PruneBotStrategies(std::set<uint32> const& liveInstances)
{
    std::lock_guard<std::mutex> lock(bgStrategiesMutex);
    for (auto itr = bgStrategies.begin(); itr != bgStrategies.end();)
    {
        if (liveInstances.find(itr->first) == liveInstances.end())
            itr = bgStrategies.erase(itr);
        else
            ++itr;
    }
}

uint8 BGTactics::GetWsgDefenderCount(Battleground* bg, TeamId teamId)
{
    if (!bg)
        return WSG_DEFENDER_ROLES_BALANCED;

    WSBotStrategy teamStrategy = static_cast<WSBotStrategy>(GetBotStrategyForTeam(bg, teamId));
    WSBotStrategy enemyStrategy = static_cast<WSBotStrategy>(GetBotStrategyForTeam(bg, OtherTeam(teamId)));

    uint8 defenders = WSG_DEFENDER_ROLES_BALANCED;
    switch (teamStrategy)
    {
        case WS_STRATEGY_OFFENSIVE:
            defenders = WSG_DEFENDER_ROLES_OFFENSIVE;
            break;
        case WS_STRATEGY_DEFENSIVE:
            defenders = WSG_DEFENDER_ROLES_DEFENSIVE;
            break;
        default:
            defenders = WSG_DEFENDER_ROLES_BALANCED;
            break;
    }

    if (enemyStrategy == WS_STRATEGY_DEFENSIVE)
        defenders = WSG_DEFENDER_ROLES_VS_DEFENSIVE;

    return defenders;
}

bool BGTactics::isUseful()
{
    Battleground* bg = bot->GetBattleground();
    return bg && bg->GetTypeID() == BATTLEGROUND_WS && bg->GetStatus() != STATUS_WAIT_LEAVE;
}

bool BGTactics::Execute(Event /*event*/)
{
    Battleground* bg = bot->GetBattleground();
    if (!bg || bg->GetTypeID() != BATTLEGROUND_WS)
    {
        botAI->ResetStrategies();
        return false;
    }

    if (bg->GetStatus() == STATUS_WAIT_LEAVE)
        return BGStatusAction::LeaveBG(botAI);

    std::string const name = getName();
    if (name == "move to start")
        return moveToStart();

    if (name == "reset objective force")
    {
        if (!bot->HasAura(BG_WS_SPELL_WARSONG_FLAG) && !bot->HasAura(BG_WS_SPELL_SILVERWING_FLAG))
        {
            resetObjective();
            return true;
        }
        return false;
    }

    if (name == "select objective")
        return selectObjective(true);

    if (name == "attack fc")
        return attackFC();

    if (name == "move to objective" || name == "bg wsg route" || name == "bg wsg approach" ||
        name == "bg wsg corridor" || name == "bg wsg direct")
    {
        bool const carrying =
            bg->GetFlagPickerGUIDForAI(OtherTeam(bot->GetTeamId())) == bot->GetGUID();

        // AC keeps its committed attackers moving: if everyone stops to fight the first enemy they
        // meet, both teams brawl in mid-field forever and no flag ever reaches a base. Attackers and
        // returners push through combat; defenders, escorts and everyone without a pushing role fight
        // where they stand.
        WsgTeamAssignment assignment =
            botAI->GetAiObjectContext()->GetValue<WsgTeamAssignment>("wsg team assignment")->Get();
        bool const pushThrough = carrying || (assignment.Valid && (assignment.Attacker || assignment.Returner));

        if (bg->GetStatus() != STATUS_IN_PROGRESS || (bot->IsInCombat() && !pushThrough))
            return false;
        if (!carrying && atFlag())
            return true;
        return moveToObjective();
    }

    if (name == "check objective" || name == "refresh wsg objective")
        return RefreshWsgObjective();

    if (name == "check flag")
        return atFlag();

    if (name == "use buff")
        return useBuff();

    return false;
}

bool BGTactics::moveToStart()
{
    Battleground* bg = bot->GetBattleground();
    if (!bg || bg->GetStatus() != STATUS_WAIT_JOIN)
        return false;

    float x, y, z;
    BasePosition(bot->GetTeamId(), x, y, z);
    x += frand(-10.0f, 10.0f);
    y += frand(-10.0f, 10.0f);
    return MoveTo(bot->GetMapId(), x, y, z);
}

bool BGTactics::RefreshWsgObjective()
{
    botAI->GetAiObjectContext()->GetValue<WsgTeamAssignment>("wsg team assignment")->Reset();
    return selectObjective(true);
}

bool BGTactics::selectObjective(bool reset)
{
    Battleground* bg = bot->GetBattleground();
    if (!bg || bg->GetTypeID() != BATTLEGROUND_WS || bg->GetStatus() != STATUS_IN_PROGRESS)
        return false;

    TeamId const ownTeam = bot->GetTeamId();
    TeamId const enemyTeam = OtherTeam(ownTeam);
    ObjectGuid const ownPicker = bg->GetFlagPickerGUIDForAI(ownTeam);
    ObjectGuid const enemyPicker = bg->GetFlagPickerGUIDForAI(enemyTeam);
    uint8 const ownState = bg->GetFlagStateForAI(ownTeam);

    float x = 0.0f, y = 0.0f, z = 0.0f;
    BasePosition(ownTeam, x, y, z);
    float enemyX = 0.0f, enemyY = 0.0f, enemyZ = 0.0f;
    BasePosition(enemyTeam, enemyX, enemyY, enemyZ);

    _carryingFlag = bot->GetGUID() == enemyPicker;

    WsgTeamAssignment assignment =
        botAI->GetAiObjectContext()->GetValue<WsgTeamAssignment>("wsg team assignment")->Get();
    Player* friendlyCarrier = ObjectAccessor::GetPlayer(bot->GetMap(), enemyPicker);
    Player* enemyCarrier = ObjectAccessor::GetPlayer(bot->GetMap(), ownPicker);

    if (_carryingFlag)
    {
        // Carrying the enemy flag: head to our flag room.
    }
    else if (assignment.Valid && assignment.Escort && friendlyCarrier && friendlyCarrier->IsAlive())
    {
        // Stay on our carrier instead of running to the enemy base with the attackers.
        x = friendlyCarrier->GetPositionX();
        y = friendlyCarrier->GetPositionY();
        z = friendlyCarrier->GetPositionZ();
    }
    else if (ownState == WSG_FLAG_STATE_ON_GROUND)
    {
        if (GameObject* dropped = bot->FindNearestGameObject(DroppedFlagEntry(ownTeam), 120.0f))
        {
            x = dropped->GetPositionX();
            y = dropped->GetPositionY();
            z = dropped->GetPositionZ();
        }
    }
    else if (assignment.Valid && assignment.Returner && ownState == WSG_FLAG_STATE_ON_PLAYER)
    {
        // AC sends the returners after the enemy carrier; everyone else keeps their role.
        if (enemyCarrier)
        {
            x = enemyCarrier->GetPositionX();
            y = enemyCarrier->GetPositionY();
            z = enemyCarrier->GetPositionZ();
        }
    }
    else if (assignment.Valid && (assignment.Defender || assignment.BaseDefender))
    {
        // Hold our flag room. This is also what breaks the both-flags-held standoff: the base guard
        // fights the carrier when it arrives instead of chasing it across the map.
    }
    else if (assignment.Valid && assignment.Attacker)
    {
        x = enemyX;
        y = enemyY;
        z = enemyZ;
    }
    else if (ownState == WSG_FLAG_STATE_ON_PLAYER && enemyCarrier)
    {
        // No plan yet (first tick after joining): keep the old fallback and chase the carrier.
        x = enemyCarrier->GetPositionX();
        y = enemyCarrier->GetPositionY();
        z = enemyCarrier->GetPositionZ();
    }
    else
    {
        x = enemyX;
        y = enemyY;
        z = enemyZ;
    }

    // A carrier must always retarget: it picks the flag up standing on the enemy base, so the old
    // target is right under its feet and the distance check below would keep it there instead of
    // sending it home with the flag.
    if (reset || _carryingFlag || !_target.set || bot->GetExactDist2d(_target.x, _target.y) > 5.0f)
    {
        _target.set = true;
        _target.x = x;
        _target.y = y;
        _target.z = z;
    }

    return true;
}

bool BGTactics::moveToObjective()
{
    Battleground* bg = bot->GetBattleground();
    bool const carrying =
        bg && bg->GetFlagPickerGUIDForAI(OtherTeam(bot->GetTeamId())) == bot->GetGUID();

    WsgTeamAssignment assignment =
        botAI->GetAiObjectContext()->GetValue<WsgTeamAssignment>("wsg team assignment")->Get();
    bool const chasing = assignment.Valid && assignment.Returner;

    // A carrier and a returner must re-plan on every move: "check objective" lives in the non-combat
    // strategy, which stops running as soon as the bot fights. Without this the carrier kept the
    // enemy flag-stand target it had before picking the flag up and stood there until it died.
    if (carrying || chasing)
        selectObjective(true);
    else if (!_target.set && !selectObjective(true))
        return false;

    // A carrier has to end up inside the flag room's capture area trigger (radius 5), so stop closer to
    // the objective than the old 6 yard tolerance allowed - that left carriers hovering just outside.
    float const tolerance = carrying ? 2.0f : 6.0f;
    if (bot->GetExactDist2d(_target.x, _target.y) < tolerance)
        return false;

    return MoveTo(bot->GetMapId(), _target.x, _target.y, _target.z);
}

void BGTactics::resetObjective()
{
    _target.set = false;
    bot->StopMoving();
    bot->GetMotionMaster()->Clear();
}

bool BGTactics::atFlag()
{
    Battleground* bg = bot->GetBattleground();
    if (!bg || bg->GetStatus() != STATUS_IN_PROGRESS)
        return false;

    if (bot->HasAura(BG_WS_SPELL_WARSONG_FLAG) || bot->HasAura(BG_WS_SPELL_SILVERWING_FLAG))
        return false;

    TeamId const ownTeam = bot->GetTeamId();
    TeamId const enemyTeam = OtherTeam(ownTeam);

    uint32 entries[] = { BaseFlagEntry(enemyTeam), DroppedFlagEntry(ownTeam), DroppedFlagEntry(enemyTeam) };
    for (uint32 entry : entries)
    {
        if (GameObject* flag = bot->FindNearestGameObject(entry, 8.0f))
        {
            flag->Use(bot);
            return true;
        }
    }

    return false;
}

bool BGTactics::attackFC()
{
    Unit* carrier = botAI->GetAiObjectContext()->GetValue<Unit*>("enemy flag carrier")->Get();
    if (!carrier || carrier == bot || !carrier->IsAlive())
        return false;

    if (bot->IsWithinMeleeRange(carrier))
        return false;  // in range: the combat engine swings

    return MoveTo(carrier, 5.0f);
}

bool BGTactics::protectFC()
{
    Unit* carrier = botAI->GetAiObjectContext()->GetValue<Unit*>("team flag carrier")->Get();
    if (carrier && carrier != bot && carrier->IsAlive())
        return MoveTo(carrier, 5.0f);

    return false;
}

bool BGTactics::useBuff()
{
    if (GameObject* buff = bot->FindNearestGameObjectWithOptions(8.0f, { .StringId = "bg_buff_object" }))
    {
        buff->Use(bot);
        return true;
    }

    return false;
}

bool WsgObjectiveRefreshAction::isUseful()
{
    Battleground* bg = bot->GetBattleground();
    return bg && bg->GetTypeID() == BATTLEGROUND_WS && bg->GetStatus() == STATUS_IN_PROGRESS && bot->IsAlive();
}

bool WsgEscortFollowAction::isUseful()
{
    Unit* carrier = botAI->GetAiObjectContext()->GetValue<Unit*>("team flag carrier")->Get();
    return carrier && carrier != bot && IsValidWsgCarrier(bot, carrier, true);
}

bool WsgObjectiveRouteAction::isUseful()
{
    Battleground* bg = bot->GetBattleground();
    if (!bg || bg->GetTypeID() != BATTLEGROUND_WS || bg->GetStatus() != STATUS_IN_PROGRESS || !bot->IsAlive())
        return false;

    if (!bot->IsInCombat())
        return true;

    // In combat only the bots that own a pushing objective keep moving. Everyone else fights where
    // they stand, otherwise a mid-field brawl freezes both teams in place.
    if (bg->GetFlagPickerGUIDForAI(OtherTeam(bot->GetTeamId())) == bot->GetGUID())
        return true;

    WsgTeamAssignment assignment =
        botAI->GetAiObjectContext()->GetValue<WsgTeamAssignment>("wsg team assignment")->Get();
    return assignment.Valid && (assignment.Attacker || assignment.Returner);
}

bool WsgObjectiveRouteAction::Execute(Event /*event*/) { return BGTactics::Execute(Event()); }

Unit* WsgSupportAttackAction::GetTarget()
{
    ObjectGuid guid = botAI->GetAiObjectContext()->GetValue<ObjectGuid>("wsg support target")->Get();
    return guid.IsEmpty() ? nullptr : botAI->GetUnit(guid);
}

bool WsgSupportAttackAction::isUseful()
{
    Unit* target = GetTarget();
    return target && target->IsAlive() && IsWsgSupportTarget(botAI, target);
}

bool WsgSupportAttackAction::Execute(Event event) { return AttackAction::Execute(event); }

bool WsgRegroupAction::isUseful() { return ShouldRegroupWsgEscort(botAI); }

bool WsgRegroupAction::Execute(Event /*event*/)
{
    Unit* carrier = botAI->GetAiObjectContext()->GetValue<Unit*>("team flag carrier")->Get();
    if (carrier && carrier != bot && carrier->IsAlive())
        return MoveTo(carrier, 5.0f);

    return false;
}
