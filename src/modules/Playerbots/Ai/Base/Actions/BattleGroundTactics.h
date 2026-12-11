/*
 * This file is part of the mod-playerbots module for AzerothCore. See AUTHORS file for Copyright
 * information; released under GNU GPL v2 license, redistribute/modify under version 2 of the License,
 * or (at your option) any later version.
 */

#ifndef PLAYERBOTS_BATTLEGROUNDTACTICS_H
#define PLAYERBOTS_BATTLEGROUNDTACTICS_H

#include "Action.h"
#include "AttackAction.h"
#include "ChooseTargetActions.h"
#include "MovementActions.h"
#include "ObjectGuid.h"
#include "SharedDefines.h"
#include "WsgRouteState.h"
#include <set>
#include <string>

class ChatHandler;
class PlayerbotAI;
struct Battleground;

constexpr uint8 WSG_DEFENDER_ROLES_BALANCED = 3;
constexpr uint8 WSG_DEFENDER_ROLES_OFFENSIVE = 2;
constexpr uint8 WSG_DEFENDER_ROLES_DEFENSIVE = 5;
constexpr uint8 WSG_ATTACKER_ROLES_BALANCED = 3;
constexpr uint8 WSG_ATTACKER_ROLES_OFFENSIVE = 5;
constexpr uint8 WSG_ATTACKER_ROLES_DEFENSIVE = 2;

enum WSBotStrategy : uint8
{
    WS_STRATEGY_BALANCED = 0,
    WS_STRATEGY_OFFENSIVE = 1,
    WS_STRATEGY_DEFENSIVE = 2,
    WS_STRATEGY_MAX = 3,
};

struct BGStrategyData
{
    uint8 allianceStrategy = WS_STRATEGY_BALANCED;
    uint8 hordeStrategy = WS_STRATEGY_BALANCED;
};

// Warsong Gulch tactics restored from the AC module, trimmed to the classic map and with no
// arena paths. WSG movement uses the AC corridor/graveyard paths; direct objective movement is
// the fallback when no path can be resumed.
class BGTactics : public MovementAction
{
public:
    static bool HandleConsoleCommand(ChatHandler* /*handler*/, char const* /*args*/) { return true; }
    static uint8 GetBotStrategyForTeam(Battleground* bg, TeamId teamId);
    static void SetBotStrategies(uint32 instanceId, BGStrategyData const& data);
    static void ClearBotStrategies(uint32 instanceId);
    static void EnsureBotStrategies(uint32 instanceId);
    static void PruneBotStrategies(std::set<uint32> const& liveInstances);
    static uint8 GetWsgDefenderCount(Battleground* bg, TeamId teamId);
    static bool ShouldYieldWsgTactics(PlayerbotAI* /*botAI*/) { return false; }

    BGTactics(PlayerbotAI* botAI, std::string const name = "bg tactics")
        : MovementAction(botAI, name), _wsgState(context->GetValue<WsgRouteState>("wsg route")->RefGet())
    {
    }

    bool Execute(Event event) override;
    bool isUseful() override;

protected:
    bool ExecuteWsgRoute();
    bool CanStartWsgRouteFallback();
    bool RefreshWsgObjective();
    bool protectFC();
    bool useBuff();
    bool atFlag();
    bool moveToObjective();
    bool SelectWsgPath();
    void ClearObsoleteWsgFollow() {}
    void SuspendWsgRouteProgress();
    void ClearWsgRoute();

    WsgRouteState& _wsgState;

private:
    enum class WsgJumpResult
    {
        NotApplicable,
        Blocked,
        Moved
    };

    bool moveToStart();
    bool selectObjective(bool reset = false);
    bool attackFC();
    void resetObjective();

    bool MoveToWsgWaypoint();
    void ValidateWsgRoute();
    void CheckWsgRouteProgress();
    void ClearWsgJump();
    bool IsUnsafeWsgCliffApproach(float x, float y, float z) const;
    WsgJumpResult WsJumpDown();

    struct Target
    {
        bool set = false;
        float x = 0.0f;
        float y = 0.0f;
        float z = 0.0f;
    } _target;
    bool _carryingFlag = false;
};

class WsgObjectiveRefreshAction : public BGTactics
{
public:
    WsgObjectiveRefreshAction(PlayerbotAI* botAI) : BGTactics(botAI, "refresh wsg objective") {}
    bool isUseful() override;
    bool Execute(Event /*event*/) override { return RefreshWsgObjective(); }
};

class WsgEscortFollowAction : public BGTactics
{
public:
    WsgEscortFollowAction(PlayerbotAI* botAI) : BGTactics(botAI, "protect fc") {}
    bool isUseful() override;
    bool Execute(Event /*event*/) override { return protectFC(); }
};

class WsgObjectiveRouteAction : public BGTactics
{
public:
    explicit WsgObjectiveRouteAction(PlayerbotAI* botAI, std::string const name = "bg wsg route") : BGTactics(botAI, name) {}
    bool isUseful() override;
    bool Execute(Event /*event*/) override;
};

class WsgObjectiveApproachAction : public WsgObjectiveRouteAction
{
public:
    WsgObjectiveApproachAction(PlayerbotAI* botAI) : WsgObjectiveRouteAction(botAI, "bg wsg approach") {}
    bool isUseful() override;
    bool Execute(Event event) override;
};

class WsgObjectiveCorridorAction : public WsgObjectiveRouteAction
{
public:
    WsgObjectiveCorridorAction(PlayerbotAI* botAI) : WsgObjectiveRouteAction(botAI, "bg wsg corridor") {}
    bool isUseful() override;
    bool Execute(Event event) override;
};

class WsgObjectiveDirectAction : public WsgObjectiveRouteAction
{
public:
    WsgObjectiveDirectAction(PlayerbotAI* botAI) : WsgObjectiveRouteAction(botAI, "bg wsg direct") {}
    bool isUseful() override;
    bool Execute(Event event) override;
};

class WsgSupportAttackAction : public AttackAction
{
public:
    WsgSupportAttackAction(PlayerbotAI* botAI) : AttackAction(botAI, "attack wsg support") {}
    Unit* GetTarget() override;
    bool isUseful() override;
    bool Execute(Event event) override;
};

class WsgRegroupAction : public MovementAction
{
public:
    WsgRegroupAction(PlayerbotAI* botAI) : MovementAction(botAI, "wsg regroup") {}
    std::string const getName() override { return "wsg regroup"; }
    bool isUseful() override;
    bool Execute(Event /*event*/) override;
};

#endif
