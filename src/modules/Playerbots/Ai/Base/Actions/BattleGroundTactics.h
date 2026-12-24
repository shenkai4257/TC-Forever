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

// Arathi Basin team plans (same numeric values as WSBotStrategy, the manager randomises both teams 0..2).
constexpr uint8 AB_DEFENDER_ROLES_BALANCED = 3;
constexpr uint8 AB_DEFENDER_ROLES_OFFENSIVE = 1;
constexpr uint8 AB_DEFENDER_ROLES_DEFENSIVE = 6;

enum WSBotStrategy : uint8
{
    WS_STRATEGY_BALANCED = 0,
    WS_STRATEGY_OFFENSIVE = 1,
    WS_STRATEGY_DEFENSIVE = 2,
    WS_STRATEGY_MAX = 3,
};

enum AVBotStrategy : uint8
{
    AV_STRATEGY_BALANCED = 0,
    AV_STRATEGY_OFFENSIVE = 1,
    AV_STRATEGY_DEFENSIVE = 2,
    AV_STRATEGY_MAX = 3,
};

// Alterac Valley team plans (same numeric values as WSBotStrategy, the manager randomises both teams 0..2).
constexpr uint8 AV_DEFENDER_ROLES_BALANCED = 4;
constexpr uint8 AV_DEFENDER_ROLES_OFFENSIVE = 1;
constexpr uint8 AV_DEFENDER_ROLES_DEFENSIVE = 9;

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

    bool moveToStart(bool force = false);
    bool selectObjective(bool reset = false);
    bool selectArathiObjective(bool reset);
    bool moveToArathiObjective();
    bool SelectAbPath();
    bool MoveToAbWaypoint();
    void ClearAbPath();
    bool IsArathiDefender() const;
    bool selectAlteracObjective(bool reset);
    bool moveToAlteracObjective();
    bool SelectAvPath();
    bool MoveToAvWaypoint();
    void ClearAvPath();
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

    // Arathi Basin objective and path state (kept per BGTactics instance, like _target for WSG).
    int32 _abTargetNode = -1;
    uint8 _abTargetNodeState = 0;
    uint32 _abInstanceId = 0;
    float _abGoalX = 0.0f;
    float _abGoalY = 0.0f;
    BattleBotPath* _abPath = nullptr;
    uint32 _abNextPoint = 0;
    bool _abReverse = false;
    uint32 _abPathMs = 0;
    float _abPathDistance = 0.0f;

    // Alterac Valley objective and path state.
    int32 _avTargetNode = -1;
    uint32 _avInstanceId = 0;
    float _avGoalX = 0.0f;
    float _avGoalY = 0.0f;
    BattleBotPath* _avPath = nullptr;
    uint32 _avNextPoint = 0;
    bool _avReverse = false;
    uint32 _avPathMs = 0;
    float _avPathDistance = 0.0f;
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
