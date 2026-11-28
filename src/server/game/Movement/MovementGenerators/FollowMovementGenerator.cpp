/*
 * This file is part of the TrinityCore Project. See AUTHORS file for Copyright information
 *
 * This program is free software; you can redistribute it and/or modify it
 * under the terms of the GNU General Public License as published by the
 * Free Software Foundation; either version 2 of the License, or (at your
 * option) any later version.
 *
 * This program is distributed in the hope that it will be useful, but WITHOUT
 * ANY WARRANTY; without even the implied warranty of MERCHANTABILITY or
 * FITNESS FOR A PARTICULAR PURPOSE. See the GNU General Public License for
 * more details.
 *
 * You should have received a copy of the GNU General Public License along
 * with this program. If not, see <http://www.gnu.org/licenses/>.
 */

#include "FollowMovementGenerator.h"
#include "Creature.h"
#include "CreatureAI.h"
#include "MoveSpline.h"
#include "MoveSplineInit.h"
#include "Optional.h"
#include "PathGenerator.h"
#include "Pet.h"
#include "Unit.h"
#include "Player.h"
#include "Random.h"
#include "WorldSession.h"

// Target drift (yards) a playerbot follower tolerates before re-pathing a follow spline that is
// still in flight. 2.5y at run speed is ~0.35 s of leader movement.
static constexpr float FOLLOW_BOT_REPATH_DIST = 2.5f;

static void DoMovementInform(Unit* owner, Unit* target)
{
    if (owner->GetTypeId() != TYPEID_UNIT)
        return;

    if (CreatureAI* AI = owner->ToCreature()->AI())
        AI->MovementInform(FOLLOW_MOTION_TYPE, target->GetGUID().GetCounter());
}

FollowMovementGenerator::FollowMovementGenerator(Unit* target, float range, Optional<ChaseAngle> angle, Optional<Milliseconds> duration,
    bool ignoreTargetWalk /*= false*/, Scripting::v2::ActionResultSetter<MovementStopReason>&& scriptResult /*= {}*/)
    : AbstractFollower(ASSERT_NOTNULL(target)), _range(range), _angle(angle), _ignoreTargetWalk(ignoreTargetWalk), _checkTimer(CHECK_INTERVAL)
{
    Priority = MOTION_PRIORITY_NORMAL;
    Flags = MOVEMENTGENERATOR_FLAG_INITIALIZATION_PENDING;
    BaseUnitState = UNIT_STATE_FOLLOW;
    ScriptResult = std::move(scriptResult);
    if (duration)
        _duration.emplace(*duration);
}
FollowMovementGenerator::~FollowMovementGenerator() = default;

static bool PositionOkay(Unit* owner, Unit* target, float range, Optional<ChaseAngle> angle = {})
{
    if (!owner->IsInDist(target, owner->GetCombatReach() + target->GetCombatReach() + range))
        return false;

    return !angle || angle->IsAngleOkay(target->GetRelativeAngle(owner));
}

// AC 3.3.5 TargetedMovementGenerator::PredictPosition(): the client sends MSG_MOVE_START_FORWARD a
// moment before the first heartbeat, so the server position of a running leader is always slightly
// behind where it really is. Extrapolating half a second along its movement flags keeps the follow
// spline pointing ahead of the leader instead of at a point it has already passed.
static Position PredictPosition(Unit* target)
{
    Position pos = target->GetPosition();
    MovementInfo const& movementInfo = target->m_movementInfo;
    float const speed = target->GetSpeed(target->IsWalking() ? MOVE_WALK : MOVE_RUN) * 0.5f;
    float const orientation = target->GetOrientation();

    if (movementInfo.HasMovementFlag(MOVEMENTFLAG_FORWARD))
    {
        pos.m_positionX += std::cos(orientation) * speed;
        pos.m_positionY += std::sin(orientation) * speed;
    }
    else if (movementInfo.HasMovementFlag(MOVEMENTFLAG_BACKWARD))
    {
        pos.m_positionX -= std::cos(orientation) * speed;
        pos.m_positionY -= std::sin(orientation) * speed;
    }

    if (movementInfo.HasMovementFlag(MOVEMENTFLAG_STRAFE_LEFT))
    {
        pos.m_positionX += std::cos(orientation + float(M_PI) / 2.0f) * speed;
        pos.m_positionY += std::sin(orientation + float(M_PI) / 2.0f) * speed;
    }
    else if (movementInfo.HasMovementFlag(MOVEMENTFLAG_STRAFE_RIGHT))
    {
        pos.m_positionX += std::cos(orientation - float(M_PI) / 2.0f) * speed;
        pos.m_positionY += std::sin(orientation - float(M_PI) / 2.0f) * speed;
    }

    return pos;
}

static bool IsValidPredictedPosition(Unit* target, Position const& predicted)
{
    Position current = target->GetPosition();
    float const dx = predicted.GetPositionX() - current.GetPositionX();
    float const dy = predicted.GetPositionY() - current.GetPositionY();
    if (dx * dx + dy * dy > 15.0f * 15.0f)
        return false;

    // Do not follow into geometry: keep the current (known good) position instead.
    return target->IsWithinLOS(predicted.GetPositionX(), predicted.GetPositionY(), predicted.GetPositionZ());
}

static bool IsTargetMoving(Unit* target)
{
    return target->m_movementInfo.HasMovementFlag(MOVEMENTFLAG_FORWARD | MOVEMENTFLAG_BACKWARD |
                                                 MOVEMENTFLAG_STRAFE_LEFT | MOVEMENTFLAG_STRAFE_RIGHT);
}

bool FollowMovementGenerator::Initialize(Unit* owner)
{
    RemoveFlag(MOVEMENTGENERATOR_FLAG_INITIALIZATION_PENDING | MOVEMENTGENERATOR_FLAG_DEACTIVATED);
    AddFlag(MOVEMENTGENERATOR_FLAG_INITIALIZED | MOVEMENTGENERATOR_FLAG_INFORM_ENABLED);

    UpdatePetSpeed(owner);
    _path = nullptr;
    _lastTargetPosition.reset();
    // Pets and guardians of a player are throttled too: MoveSplineInit sends them the same stop packet before every new spline
    // (PlayerSideUnit), so a pet re-pathing on every step of its bot owner (a monster spline moves the owner every map update) was
    // shown sliding in its run pose, as if hovering (Karrz, Ironforge 2026-10-26: a bot hunter's wolf).
    Player const* playerOwner = owner->ToPlayer();
    _throttleRepath = (playerOwner && playerOwner->GetSession() && playerOwner->GetSession()->IsBot())
        || (!owner->IsPlayer() && owner->GetCharmerOrOwnerGUID().IsPlayer());
    return true;
}

bool FollowMovementGenerator::Reset(Unit* owner)
{
    RemoveFlag(MOVEMENTGENERATOR_FLAG_DEACTIVATED);

    return Initialize(owner);
}

bool FollowMovementGenerator::Update(Unit* owner, uint32 diff)
{
    // owner might be dead or gone
    if (!owner || !owner->IsAlive())
        return false;

    // our target might have gone away
    Unit* const target = GetTarget();
    if (!target || !target->IsInWorld())
        return false;

    if (_duration)
    {
        _duration->Update(diff);
        if (_duration->Passed())
        {
            owner->StopMoving();
            DoMovementInform(owner, target);
            return false;
        }
    }

    if (owner->HasUnitState(UNIT_STATE_NOT_MOVE) || owner->IsMovementPreventedByCasting())
    {
        _path = nullptr;
        owner->StopMoving();
        _lastTargetPosition.reset();
        return true;
    }

    float range = _range;
    if (Creature* cOwner = owner->ToCreature())
        if (cOwner->IsIgnoringChaseRange())
            range = 0.0f;

    _checkTimer.Update(diff);
    if (_checkTimer.Passed())
    {
        _checkTimer.Reset(CHECK_INTERVAL);
        if (HasFlag(MOVEMENTGENERATOR_FLAG_INFORM_ENABLED) && !IsTargetMoving(target) &&
            PositionOkay(owner, target, range, _angle))
        {
            RemoveFlag(MOVEMENTGENERATOR_FLAG_INFORM_ENABLED);
            _path = nullptr;
            owner->StopMoving();
            _lastTargetPosition.reset();
            DoMovementInform(owner, target);
            return true;
        }
    }

    if (owner->HasUnitState(UNIT_STATE_FOLLOW_MOVE) && owner->movespline->Finalized())
    {
        RemoveFlag(MOVEMENTGENERATOR_FLAG_INFORM_ENABLED);
        _path = nullptr;
        owner->ClearUnitState(UNIT_STATE_FOLLOW_MOVE);
        DoMovementInform(owner, target);
    }

    // Playerbot followers: while a follow spline is still in flight, re-path only once the
    // target has drifted FOLLOW_BOT_REPATH_DIST from where it stood at the last launch.
    // The stock rule re-paths and re-launches on ANY target movement, i.e. every map update
    // while the leader runs; with a raid of bot followers that is tens of SMSG_ON_MONSTER_MOVE
    // per bot per second to every viewer (and a pathfind each), which chokes the client.
    // _lastTargetPosition is left untouched while holding, so the drift accumulates; a
    // finished spline, a speed change (reset) or a large drift re-paths exactly as before.
    // Only playerbot owners get the predictive follow: a bot's movement is driven by server
    // splines, while pets/guardians have their own speed inheritance and were getting a new
    // spline every tick (visible as a constantly restarting run animation).
    Player* const playerOwner = owner->ToPlayer();
    bool const isBotOwner = playerOwner && playerOwner->GetSession() && playerOwner->GetSession()->IsBot();
    bool const targetMoving = isBotOwner && IsTargetMoving(target);

    // While the target runs, aim at its predicted position (AC 3.3.5 behaviour): a moving target is
    // never "in position", so the follower keeps running instead of reaching the last snap point,
    // stopping, and restarting once the leader drifted far enough. Only re-path when the predicted
    // point actually changed (0.5y), which keeps the pathfinder load bounded.
    Position followPosition = target->GetPosition();
    if (targetMoving)
    {
        // AC keeps a noticeably lazier follow than one re-path per map update: while the spline
        // is still running, wait out a short cooldown before predicting/re-pathing again. This is
        // what makes the follower feel like a companion instead of a mirror of every input.
        if (_predictedRepathCooldown > 0)
        {
            _predictedRepathCooldown = (_predictedRepathCooldown > diff) ? _predictedRepathCooldown - diff : 0;
            return true;
        }

        Position const predicted = PredictPosition(target);
        if (_lastPredictedPosition)
        {
            float const pdx = predicted.GetPositionX() - _lastPredictedPosition->GetPositionX();
            float const pdy = predicted.GetPositionY() - _lastPredictedPosition->GetPositionY();
            if (pdx * pdx + pdy * pdy < 0.25f)
                return true;   // prediction did not move - keep the spline that is already running
        }

        if (IsValidPredictedPosition(target, predicted))
        {
            _lastPredictedPosition = predicted;
            followPosition = predicted;
        }
        else
            _lastPredictedPosition.reset();
    }
    else
    {
        _lastPredictedPosition.reset();
    }

    if (_throttleRepath && _lastTargetPosition && owner->HasUnitState(UNIT_STATE_FOLLOW_MOVE)
        && !owner->movespline->Finalized()
        && _lastTargetPosition->GetExactDistSq(target->GetPosition()) < FOLLOW_BOT_REPATH_DIST * FOLLOW_BOT_REPATH_DIST)
        return true;

    if (!_lastTargetPosition || _lastTargetPosition->GetExactDistSq(target->GetPosition()) > 0.0f || targetMoving)
    {
        _lastTargetPosition = target->GetPosition();
        if (owner->HasUnitState(UNIT_STATE_FOLLOW_MOVE) || targetMoving
            || !PositionOkay(owner, target, range + FOLLOW_RANGE_TOLERANCE))
        {
            if (!_path)
                _path = std::make_unique<PathGenerator>(owner);

            float x, y, z;

            // select angle
            float tAngle;
            float const curAngle = target->GetRelativeAngle(owner);
            if (!_angle || _angle->IsAngleOkay(curAngle))
                tAngle = curAngle;
            else
            {
                float const diffUpper = Position::NormalizeOrientation(curAngle - _angle->UpperBound());
                float const diffLower = Position::NormalizeOrientation(_angle->LowerBound() - curAngle);
                if (diffUpper < diffLower)
                    tAngle = _angle->UpperBound();
                else
                    tAngle = _angle->LowerBound();
            }

            if (targetMoving)
            {
                float const absAngle = target->ToAbsoluteAngle(tAngle);
                x = followPosition.GetPositionX() + std::cos(absAngle) * range;
                y = followPosition.GetPositionY() + std::sin(absAngle) * range;
                z = followPosition.GetPositionZ();
            }
            else
                target->GetNearPoint(owner, x, y, z, range, target->ToAbsoluteAngle(tAngle));

            // pets are allowed to "cheat" on pathfinding when following their master
            bool allowShortcut = false;
            if (Pet* oPet = owner->ToPet())
            {
                if (target->GetGUID() == oPet->GetOwnerGUID())
                    allowShortcut = true;
            }

            bool success = _path->CalculatePath(x, y, z, allowShortcut);
            if (!success || (_path->GetPathType() & PATHFIND_NOPATH))
            {
                owner->StopMoving();
                return true;
            }

            owner->AddUnitState(UNIT_STATE_FOLLOW_MOVE);
            AddFlag(MOVEMENTGENERATOR_FLAG_INFORM_ENABLED);

            Movement::MoveSplineInit init(owner);
            init.MovebyPath(_path->GetPath());
            if (!_ignoreTargetWalk)
                init.SetWalk(target->IsWalking());
            init.SetFacing(target->GetOrientation());
            init.Launch();
            if (targetMoving)
            {
                // Per-unit randomized cadence: a fixed tick for every follower makes a group move in
                // lockstep and reads as artificial. Each unit re-randomizes on every re-path.
                _predictedRepathCooldown = urand(500, 700);
            }
        }
    }
    return true;
}

void FollowMovementGenerator::Deactivate(Unit* owner)
{
    AddFlag(MOVEMENTGENERATOR_FLAG_DEACTIVATED);
    RemoveFlag(MOVEMENTGENERATOR_FLAG_TRANSITORY | MOVEMENTGENERATOR_FLAG_INFORM_ENABLED);
    owner->ClearUnitState(UNIT_STATE_FOLLOW_MOVE);
}

void FollowMovementGenerator::Finalize(Unit* owner, bool active, bool movementInform)
{
    AddFlag(MOVEMENTGENERATOR_FLAG_FINALIZED);
    if (active)
    {
        owner->ClearUnitState(UNIT_STATE_FOLLOW_MOVE);
        UpdatePetSpeed(owner);
        if (movementInform)
            SetScriptResult(MovementStopReason::Finished);
    }
}

void FollowMovementGenerator::UpdatePetSpeed(Unit* owner)
{
    if (Pet* oPet = owner->ToPet())
    {
        if (!GetTarget() || GetTarget()->GetGUID() == owner->GetOwnerGUID())
        {
            oPet->UpdateSpeed(MOVE_RUN);
            oPet->UpdateSpeed(MOVE_WALK);
            oPet->UpdateSpeed(MOVE_SWIM);
        }
    }
}
