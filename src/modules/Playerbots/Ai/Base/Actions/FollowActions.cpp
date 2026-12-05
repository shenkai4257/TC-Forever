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
#include "MoveSpline.h"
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
    // A deliberately seated bot (food/drink recovery, or mirroring the sitting master nearby) must
    // not be re-positioned by the follow/formation movement generator. Retargeting the formation
    // slot while seated emits movement splines with the server still on SIT; the client animates
    // the moving unit as standing and the sit never applies.
    if (bot->IsSitState())
    {
        Player* master = botAI->GetMaster();
        if (botAI->IsInFoodRecovery() ||
            (master && master->IsSitState() && bot->GetDistance(master) < 10.0f))
            return false;
    }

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
                    // Seated food/drink recovery owns the stand state: hold active = keep the seat.
                    if (bot->IsSitState())
                    {
                        if (botAI->IsInFoodRecovery())
                            return false;
                        bot->SetStandState(UNIT_STAND_STATE_STAND);
                    }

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

            // The second hop of the pair, 3-4 s later so the two jumps read as separate hops.
            // Never launch it from mid-air: if the first jump has not landed yet (longer fall, jump
            // off a ledge) the takeoff is pushed back until the bot is grounded again.
            if (pendingSecondJump && now >= secondJumpTime)
            {
                if (bot->HasUnitState(UNIT_STATE_JUMPING) || bot->IsFalling())
                    secondJumpTime = now + 200;
                else
                {
                    pendingSecondJump = false;
                    if (DoRandomJump(bot))
                        return true;
                }
            }

            float const distToMaster = bot->GetDistance(master);
            if (!pendingSecondJump && distToMaster > 5.0f && distToMaster < 30.0f &&
                (now - lastJumpTime) > 20000 && urand(0, 100) < 5 && DoRandomJump(bot))
            {
                lastJumpTime = now;
                pendingSecondJump = true;
                secondJumpTime = now + 3000 + urand(0, 1000);   // 3-4 s between the two hops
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

        // Never rebuild the follow generator during a jump/fall. MotionMaster::Clear() removes the
        // jump generator and clears UNIT_STATE_JUMPING, but does NOT stop the parabolic spline:
        // the unit keeps flying while our broadcast no longer tags it as airborne, so the observer
        // client never gets a landing and its animation state machine stays stuck (sit/stand then
        // ignored until an emote resets it). Wait for the landing; the next tick rebuilds.
        if (bot->HasUnitState(UNIT_STATE_JUMPING) || bot->IsFalling())
            return true;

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
    // Same hold as Execute: while the bot is intentionally seated, follow must not run at all.
    if (bot->IsSitState())
    {
        Player* master = botAI->GetMaster();
        if (botAI->IsInFoodRecovery() ||
            (master && master->IsSitState() && bot->GetDistance(master) < 10.0f))
            return false;
    }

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

bool FollowAction::DoRandomJump(Player* bot)
{
    if (!bot || !bot->IsAlive())
        return false;

    // No jump while already airborne: the old second-hop code could launch from mid-fall.
    if (bot->HasUnitState(UNIT_STATE_JUMPING) || bot->IsFalling())
        return false;

    // Measured 1.60 client jump parameters: vertical 7.96 y/s, gravity 19.6 y/s^2. These are the only
    // inputs: the flight is the physical arc, and the landing point is where that arc meets the
    // terrain - NOT a fixed flight time with the takeoff height copied to the landing spot. That
    // fixed-time version landed in mid-air on a descending slope and under the ground on an
    // ascending one; both are just the same arc/ground intersection solved for x/y first and z from
    // the map at that x/y.
    constexpr float kVerticalSpeed = 7.96f;
    constexpr float kGravity = 19.6f;

    // Horizontal takeoff speed is the bot's CURRENT speed. A running spline is the only real
    // velocity source; a facing-only spline (turn in place) carries the run speed as its launch
    // velocity without moving the bot, so it counts as standing still.
    // The takeoff DIRECTION is always the bot's own facing, moving or not - not the spline
    // direction and not anything derived from the master.
    float horizontalSpeed = 0.0f;
    if (bot->movespline && !bot->movespline->Finalized() && !bot->movespline->splineIsFacingOnly)
        horizontalSpeed = bot->movespline->Velocity();

    float const angle = bot->GetOrientation();
    float const cosAngle = std::cos(angle);
    float const sinAngle = std::sin(angle);
    float const startX = bot->GetPositionX();
    float const startY = bot->GetPositionY();
    float const startZ = bot->GetPositionZ();

    // Low ceiling: the world-space apex is always startZ + v0^2/2g (1.62 y); require clear line of
    // sight above the head (old report: jumping indoors popped the bot through the ceiling).
    if (!bot->IsWithinLOS(startX, startY, startZ + 2.2f))
        return false;

    // Integrate the arc and find the first time it reaches the terrain. The x/y sample uses the
    // takeoff speed and facing; z(t) = startZ + v0*t - g*t^2/2. A step roughly every 25 ms keeps
    // the ground crossing accurate to a few centimetres; the crossing is then bisected.
    constexpr float kStepSeconds = 0.025f;
    constexpr float kMaxFlightSeconds = 3.0f;

    float flightTime = -1.0f;
    float landX = startX;
    float landY = startY;
    float prevT = 0.0f;
    for (float t = kStepSeconds; t <= kMaxFlightSeconds + 0.0001f; t += kStepSeconds)
    {
        float const arcZ = startZ + kVerticalSpeed * t - 0.5f * kGravity * t * t;
        float const x = startX + cosAngle * horizontalSpeed * t;
        float const y = startY + sinAngle * horizontalSpeed * t;
        float const groundZ = bot->GetMapHeight(x, y, arcZ);
        if (groundZ <= INVALID_HEIGHT + 1.0f)
        {
            prevT = t;   // over a void (cliff edge); keep looking
            continue;
        }

        if (arcZ <= groundZ)
        {
            float lo = prevT;
            float hi = t;
            for (int i = 0; i < 12; ++i)
            {
                float const mid = (lo + hi) * 0.5f;
                float const midZ = startZ + kVerticalSpeed * mid - 0.5f * kGravity * mid * mid;
                float const midX = startX + cosAngle * horizontalSpeed * mid;
                float const midY = startY + sinAngle * horizontalSpeed * mid;
                float const midGroundZ = bot->GetMapHeight(midX, midY, midZ);
                if (midGroundZ > INVALID_HEIGHT + 1.0f && midZ <= midGroundZ)
                    hi = mid;
                else
                    lo = mid;
            }
            flightTime = hi;
            landX = startX + cosAngle * horizontalSpeed * flightTime;
            landY = startY + sinAngle * horizontalSpeed * flightTime;
            break;
        }

        prevT = t;
    }

    // No terrain within the arc (void / too steep a step) or the slope cuts the jump at once: stay
    // on the ground instead of launching into nothing.
    if (flightTime < 0.15f)
        return false;

    float landZ = startZ + kVerticalSpeed * flightTime - 0.5f * kGravity * flightTime * flightTime;
    float const groundZ = bot->GetMapHeight(landX, landY, landZ);
    if (groundZ <= INVALID_HEIGHT + 1.0f)
        return false;
    landZ = groundZ;

    // A standing jump still needs a tiny horizontal displacement: MoveJump rejects a zero speed. The
    // 2 cm token keeps the full vertical arc and looks like a jump in place.
    if (std::hypot(landX - startX, landY - startY) < 0.02f)
    {
        landX = startX + cosAngle * 0.02f;
        landY = startY + sinAngle * 0.02f;
        landZ = bot->GetMapHeight(landX, landY, landZ);
        if (landZ <= INVALID_HEIGHT + 1.0f)
            return false;
    }

    // Server spline must reproduce the same physical arc: same duration, and the parabolic amplitude
    // relative to the start->landing chord is g*T^2/8, which is exactly what makes the world-space
    // takeoff speed the 7.96 y/s the client integrates. Pinning min=max to that amplitude keeps
    // MoveJump's own 8h/T^2 clamp from changing it.
    float const amplitude = kGravity * flightTime * flightTime / 8.0f;
    bot->GetMotionMaster()->MoveJump(/*id*/ 0, Position(landX, landY, landZ, angle),
                                     Milliseconds(uint32(flightTime * 1000.0f)), amplitude, amplitude);
    return true;
}
