/*
 * This file is part of the mod-playerbots module for AzerothCore. See AUTHORS file for Copyright
 * information; released under GNU GPL v2 license, redistribute/modify under version 2 of the License,
 * or (at your option) any later version.
 */

#include "FollowActions.h"
#include "Event.h"
#include "Formations.h"
#include "LastMovementValue.h"
#include "Map.h"
#include "MotionMaster.h"
#include "Random.h"
#include "Timer.h"
#include "Position.h"
#include "PlayerbotAI.h"
#include "Playerbots.h"
#include "ServerFacade.h"
#include "Transport.h"
#include <algorithm>
#include <array>
#include <cmath>

namespace
{
    // AC's Map::GetTransportForPos has no 12.x equivalent; transports are a plain
    // set on the map. A point is "on" a transport when its offset to the transport
    // plane is small - the AC grid probe with z tolerance becomes a z tolerance here.
    Transport* GetTransportForPosTolerant(Map* map, WorldObject* /*ref*/, PhaseShift const& /*phaseShift*/, float x, float y, float z)
    {
        if (!map)
            return nullptr;

        std::array<float, 4> const probes = { z, z + 0.5f, z + 1.5f, z - 0.5f };
        for (Transport* t : map->GetTransports())
        {
            for (float const pz : probes)
            {
                Position const offset = t->GetPositionOffsetTo(Position(x, y, pz));
                if (std::fabs(offset.GetPositionZ()) < 2.5f && std::fabs(offset.GetPositionX()) < 40.0f && std::fabs(offset.GetPositionY()) < 40.0f)
                    return t;
            }
        }

        return nullptr;
    }

    // Attempts to find a point on the leader's transport that is closer to the bot,
    // by probing along the segment from master -> bot and returning the last point
    // that is still detected as being on the expected transport.
    bool FindBoardingPointOnTransport(Map* map, Transport* expectedTransport, WorldObject* ref,
        float masterX, float masterY, float masterZ,
        float botX, float botY, float botZ,
        float& outX, float& outY, float& outZ)
    {
        if (!map || !expectedTransport || !ref)
            return false;

        PhaseShift const& phaseShift = ref->GetPhaseShift();

        // Ensure master is actually detected on that transport (tolerant).
        if (GetTransportForPosTolerant(map, ref, phaseShift, masterX, masterY, masterZ) != expectedTransport)
            return false;

        // The raycast in GetTransportForPos starts at (z + 2). Probe with a safe Z.
        float const probeZ = std::max(masterZ, botZ);

        // Adaptive step count: small platforms need tighter sampling.
        float const dx2 = botX - masterX;
        float const dy2 = botY - masterY;
        float const dist2d = std::sqrt(dx2 * dx2 + dy2 * dy2);
        int32 const steps = std::clamp(static_cast<int32>(dist2d / 0.75f), 10, 28);

        float const dx = (botX - masterX) / static_cast<float>(steps);
        float const dy = (botY - masterY) / static_cast<float>(steps);

        // Master must actually be on the expected transport for this to work.
        if (GetTransportForPosTolerant(map, ref, ref->GetPhaseShift(), masterX, masterY, probeZ) != expectedTransport)
            return false;

        float lastX = masterX;
        float lastY = masterY;
        bool found = false;

        for (int32 i = 1; i <= steps; ++i)
        {
            float const px = masterX + dx * i;
            float const py = masterY + dy * i;

            Transport* const t = GetTransportForPosTolerant(map, ref, phaseShift, px, py, probeZ);
            if (t != expectedTransport)
                break;

            lastX = px;
            lastY = py;
            found = true;
        }

        if (!found)
            return false;

        outX = lastX;
        outY = lastY;
        outZ = masterZ; // keep deck-level Z to encourage stepping onto the platform/boat
        return true;
    }
}

bool FollowAction::Execute(Event /*event*/)
{
    Formation* formation = AI_VALUE(Formation*, "formation");
    std::string const target = formation->GetTargetName();

    // Transport handling for moving transports only (boats/zeppelins).
    Player* master = botAI->GetMaster();
    if (master && master->IsInWorld() && bot->IsInWorld() && bot->GetMapId() == master->GetMapId())
    {
        Map* map = master->GetMap();
        uint32 const mapId = bot->GetMapId();
        Transport* transport = nullptr;
        bool masterOnTransport = false;

        if (master->GetTransport())
        {
            transport = static_cast<Transport*>(master->GetTransport());
            masterOnTransport = true;
        }
        else if (map)
        {
            transport = GetTransportForPosTolerant(map, master, master->GetPhaseShift(),
                master->GetPositionX(), master->GetPositionY(), master->GetPositionZ());
            masterOnTransport = (transport != nullptr);
        }

        // Ignore static transports (elevators/trams): only keep boats/zeppelins here.
        // AC filtered "static transports" (elevators/trams) here; 12.x exposes
        // them all as Transport*, and stopped boats/zeppelins are equally safe to skip.
        if (transport && transport->IsStopped())
            transport = nullptr;

        if (transport && map && bot->GetTransport() != transport)
        {
            float const botProbeZ = std::max(bot->GetPositionZ(), transport->GetPositionZ());
            Transport* botSurfaceTransport = GetTransportForPosTolerant(map, bot, bot->GetPhaseShift(),
                bot->GetPositionX(), bot->GetPositionY(), botProbeZ);

            if (botSurfaceTransport == transport)
            {
                transport->AddPassenger(bot, Position());  // 12.x takes the board offset, not an update flag
                bot->StopMoving();
                return true;
            }

            float const boardingAssistDistance = 60.0f;
            float const dist2d = ServerFacade::instance().GetDistance2d(bot, master);
            bool const inAssist = ServerFacade::instance().IsDistanceLessOrEqualThan(dist2d, boardingAssistDistance);

            if (inAssist)
            {
                float destX = masterOnTransport ? master->GetPositionX() : transport->GetPositionX();
                float destY = masterOnTransport ? master->GetPositionY() : transport->GetPositionY();
                float destZ = masterOnTransport ? master->GetPositionZ() : transport->GetPositionZ();
                float edgeX = 0.0f;
                float edgeY = 0.0f;
                float edgeZ = 0.0f;

                if (masterOnTransport &&
                    FindBoardingPointOnTransport(map, transport, master,
                        master->GetPositionX(), master->GetPositionY(), master->GetPositionZ(),
                        bot->GetPositionX(), bot->GetPositionY(), bot->GetPositionZ(),
                        edgeX, edgeY, edgeZ))
                {
                    destX = edgeX;
                    destY = edgeY;
                    destZ = edgeZ;
                }

                MovementPriority const priority = botAI->GetState() == BOT_STATE_COMBAT
                    ? MovementPriority::MOVEMENT_COMBAT
                    : MovementPriority::MOVEMENT_NORMAL;

                bool const movingAllowed = IsMovingAllowed();
                bool const dupMove = IsDuplicateMove(destX, destY, destZ);
                bool const waiting = IsWaitingForLastMove(priority);

                if (movingAllowed && !dupMove && !waiting)
                {
                    if (bot->IsSitState())
                        bot->SetStandState(UNIT_STAND_STATE_STAND);

                    bot->CastStop();

                    if (MotionMaster* mm = bot->GetMotionMaster())
                    {
                        mm->MovePoint(
                            /*id*/ 0,
                            /*coords*/ destX, destY, destZ,
                            /*generatePath*/ false,
                            /*forceDestination*/ false);
                    }
                    else
                        return false;

                    float delay = IN_MILLISECONDS * MoveDelay(bot->GetExactDist(destX, destY, destZ));
                    delay = std::clamp(delay, 0.0f, static_cast<float>(sPlayerbotAIConfig.MaxWaitForMove));

                    AI_VALUE(LastMovement&, "last movement")
                        .Set(mapId, destX, destY, destZ, bot->GetOrientation(), delay, priority);
                    ClearIdleState();
                    return true;
                }
            }
        }
    }
    // end unified transport handling

    bool moved = false;
    if (!target.empty())
    {
        moved = Follow(AI_VALUE(Unit*, target));
    }
    else
    {
        // Random human-like hop while following. Parameters come from the 1.60 client jump packet
        // (vertical 7.96, horizontal = run speed, g = 19.6 -> 1.62y high, 5.69y far, 0.81s airborne).
        if (master && master->IsInWorld() && bot->IsAlive() && master->IsAlive() &&
            !bot->IsInCombat() && !bot->IsFlying() && !bot->IsInWater())
        {
            uint32 const now = getMSTime();

            // The second hop of the pair, right after the first one lands.
            if (pendingSecondJump && now >= secondJumpTime)
            {
                pendingSecondJump = false;
                if (DoRandomJump())
                    return true;
            }

            float const distToMaster = bot->GetDistance(master);
            if (!pendingSecondJump && distToMaster > 5.0f && distToMaster < 30.0f &&
                (now - lastJumpTime) > 20000 && urand(0, 100) < 5 && DoRandomJump())
            {
                lastJumpTime = now;
                pendingSecondJump = true;
                secondJumpTime = now + 850;   // ~0.81s flight + a little slack
                return true;
            }
        }

        WorldLocation loc = formation->GetLocation();
        if (Formation::IsNullLocation(loc) || loc.GetMapId() == MAPID_INVALID)
        {
            // The formation slot has no usable landing point here (narrow tunnel, stairs):
            // degrade to the melee behaviour - direct follow of the master (core MoveFollow).
            if (master && master->IsInWorld() && master->IsAlive())
                return Follow(master);
            return false;
        }

        // The formation point's Z was resolved against the master's collision height; clamp it to
        // the bot's own model height so short races (gnome/dwarf) do not get a spline end below
        // their feet, which the client renders as a brief fall animation.
        if (!bot->IsFlying())
        {
            float followZ = loc.GetPositionZ();
            bot->UpdateAllowedPositionZ(loc.GetPositionX(), loc.GetPositionY(), followZ);
            loc = WorldLocation(loc.GetMapId(), loc.GetPositionX(), loc.GetPositionY(), followZ);
        }

        // Formation slot -> (range, angle) relative to the master, then let the core
        // FollowMovementGenerator track it. Unlike MovePoint (Clear + new spline every tick), the
        // generator keeps the current relative angle inside the ChaseAngle tolerance and only
        // re-paths when the master actually drifts, which is what makes the "melee" formation
        // stable in narrow tunnels and stairs.
        if (!master || !master->IsInWorld())
            return false;
        if (!IsMovingAllowed())
            return false;

        float const toSlotX = loc.GetPositionX() - master->GetPositionX();
        float const toSlotY = loc.GetPositionY() - master->GetPositionY();
        // Keep a minimum follow distance: handing the generator a 0.2-yard range makes it start
        // and stop a short spline over and over (visible as a stuttering run animation).
        float const followRange = std::max(std::sqrt(toSlotX * toSlotX + toSlotY * toSlotY), 0.75f);
        float const followAngle = Position::NormalizeOrientation(
            std::atan2(toSlotY, toSlotX) - master->GetOrientation());

        bool const sameTarget = (lastFollowTarget == master->GetGUID());
        // Rebuilding restarts the follow spline (Clear + new generator) and that reads as a hitch
        // in the run animation - and a lagging bot is ALWAYS farther than a few yards from the
        // slot while the master runs, so "bot is far from the slot" must never trigger a rebuild.
        // Once following, the core generator keeps up by itself: it holds the relative angle
        // inside the ChaseAngle tolerance and re-paths when the master drifts. Only the follow
        // RANGE really changes (chaos random offset); rebuild for that, for a target change, and
        // nothing else.
        bool const following =
            bot->GetMotionMaster()->GetCurrentMovementGeneratorType() == FOLLOW_MOTION_TYPE;
        bool const needsRebuild = !following || !sameTarget || lastFollowRange < 0.0f ||
                                  std::fabs(followRange - lastFollowRange) > 1.0f;

        lastFollowTarget = master->GetGUID();
        lastFollowRange = followRange;
        lastFollowAngle = followAngle;

        if (!needsRebuild)
            return true;   // already following with compatible parameters

        if (bot->GetMotionMaster()->GetCurrentMovementGeneratorType() == FOLLOW_MOTION_TYPE)
            bot->GetMotionMaster()->Clear();

        moved = Follow(master, followRange, followAngle);
    }

    // This section has been commented out because it was forcing the pet to
    // follow the bot on every "follow" action tick, overriding any attack or
    // stay commands that might have been issued by the player.
    // if (Pet* pet = bot->GetPet())
    // {
    //     botAI->PetFollow();
    // }
    // if (moved)
    // botAI->SetNextCheckDelay(sPlayerbotAIConfig.ReactDelay);

    return moved;
}

bool FollowAction::isUseful()
{
    // move from group takes priority over follow as it's added and removed automatically
    // (without removing/adding follow)
    if (botAI->HasStrategy("move from group", BOT_STATE_COMBAT) ||
        botAI->HasStrategy("move from group", BOT_STATE_NON_COMBAT))
        return false;

    if (bot->GetCurrentSpell(CURRENT_CHANNELED_SPELL) != nullptr)
        return false;

    Formation* formation = AI_VALUE(Formation*, "formation");
    if (!formation)
        return false;

    std::string const target = formation->GetTargetName();

    Unit* fTarget = nullptr;
    if (!target.empty())
        fTarget = AI_VALUE(Unit*, target);
    else if (botAI->GetMaster())
        fTarget = botAI->GetMaster();
    else
        fTarget = AI_VALUE(Unit*, "group leader");

    if (fTarget)
    {
        if (fTarget->HasUnitState(UNIT_STATE_IN_FLIGHT))
            return false;

        if (!CanDeadFollow(fTarget))
            return false;

        if (fTarget->GetGUID() == bot->GetGUID())
            return false;
    }

    float distance = 0.f;
    if (!target.empty())
    {
        distance = AI_VALUE2(float, "distance", target);
    }
    else
    {
        WorldLocation loc = formation->GetLocation();
        if (Formation::IsNullLocation(loc) || bot->GetMapId() != loc.GetMapId())
        {
            // Unreachable slot: judge usefulness by the direct-follow distance instead, so the
            // fallback (Follow(master)) can still trigger.
            if (!fTarget || bot->GetMapId() != fTarget->GetMapId())
                return false;
            distance = bot->GetDistance(fTarget->GetPositionX(), fTarget->GetPositionY(), fTarget->GetPositionZ());
        }
        else
            distance = bot->GetDistance(loc.GetPositionX(), loc.GetPositionY(), loc.GetPositionZ());
    }
    if (botAI->HasStrategy("master fishing", BOT_STATE_NON_COMBAT))
        return ServerFacade::instance().IsDistanceGreaterThan(distance, sPlayerbotAIConfig.FishingDistanceFromMaster);

    return ServerFacade::instance().IsDistanceGreaterThan(distance, formation->GetMaxDistance());
}

bool FollowAction::CanDeadFollow(Unit* target)
{
    // In battleground, wait for spirit healer
    if (bot->InBattleground() && !bot->IsAlive())
        return false;

    // Move to corpse when dead and player is alive or not a ghost.
    if (!bot->IsAlive() && (target->IsAlive() || !target->ToPlayer() || !target->ToPlayer()->HasPlayerFlag(PLAYER_FLAGS_GHOST)))
        return false;

    return true;
}

bool FollowAction::DoRandomJump()
{
    // Measured 1.60 client jump parameters: vertical 7.96 y/s, gravity 19.6 y/s^2, horizontal = run
    // speed. Flight time 2*v/g = 0.812 s, jump distance 5.69 y, apex 1.62 y.
    constexpr float kVerticalSpeed = 7.96f;
    constexpr float kGravity = 19.6f;

    float const horizontalSpeed = bot->GetSpeed(MOVE_RUN);
    float const flightTime = 2.0f * kVerticalSpeed / kGravity;
    float const jumpDistance = horizontalSpeed * flightTime;
    float const jumpHeight = (kVerticalSpeed * kVerticalSpeed) / (2.0f * kGravity);

    float const angle = bot->GetOrientation();
    float x = bot->GetPositionX() + std::cos(angle) * jumpDistance;
    float y = bot->GetPositionY() + std::sin(angle) * jumpDistance;
    float z = bot->GetPositionZ();
    bot->UpdateAllowedPositionZ(x, y, z);

    // Do not jump off a descending slope: the parabolic path would sink into the ground (the client
    // does not collide along the jump) and the landing spot would appear to float.
    if (z <= INVALID_HEIGHT || bot->GetPositionZ() - z > 1.0f)
        return false;

    // Low ceiling: the 1.62y apex would clip the floor above (old report: jumping indoors popped the
    // bot through the ceiling). Require clear line of sight 2.2y above the head.
    if (!bot->IsWithinLOS(bot->GetPositionX(), bot->GetPositionY(), bot->GetPositionZ() + 2.2f))
        return false;

    // 12.x MoveJump derives the apex from duration^2, so pin min/max height to the measured 1.62y.
    bot->GetMotionMaster()->MoveJump(/*id*/ 0, Position(x, y, z, bot->GetOrientation()),
                                     horizontalSpeed, jumpHeight, jumpHeight);
    return true;
}
