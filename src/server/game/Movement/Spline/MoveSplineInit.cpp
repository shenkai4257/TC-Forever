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

#include "MoveSplineInit.h"
#include "Log.h"
#include "Creature.h"
#include "MoveSpline.h"
#include "MovementInfo.h"
#include "MovementPackets.h"
#include "PathGenerator.h"
#include "Player.h"
#include "Timer.h"
#include "Unit.h"
#include "VehicleDefines.h"
#include "WorldSession.h"
#include <cmath>
#include <mutex>

namespace Movement
{
    // Defined in this file (Movement scope): advertises / restores the dash run speed for bot
    // movers. Declared here because the anonymous-namespace stop path below restores through it.
    void SendBotSpeedUpdate(Unit* unit, OpcodeServer opcode, float speed);

    namespace
    {
        // A unit whose movement the owning client authors itself: a player (a bot driven by monster moves) or a unit under direct
        // client control via UNIT_FLAG_POSSESSED (possess / vehicle charms set it in Unit::SetCharmedBy together with client control).
        // Ordinary player pets are NOT here: they emit a Pet-type GUID and the client merges their splines freely. An official-realm
        // capture (build 71139) shows ~70% of pet-follow splines replaced mid-flight with no preceding stop, identical to creature
        // movers. Routing pets through this path made them stutter; the 2026-10-08 hunter-pet assert is treated as the same
        // player-side merge anomaly, not a reason to hold pets back.
        bool PlayerSideUnit(Unit const* unit)
        {
            return unit->IsPlayer() || unit->HasUnitFlag(UNIT_FLAG_POSSESSED);
        }

        // Client-side merge chain tracker. The 12.x client APPENDS every new spline packet to the one
        // that is still running (Unit_C.cpp(9651) "count(18) index(7) ... mergePathResult(12)"; a WSG
        // fight grew a 76-point chain and asserted). The crash is an unbounded chain, not merging
        // itself: keep an estimate of how many points the client still has queued, and only clear it
        // with a stop when the next path would push the chain near the client limit.
        struct MergeChainState
        {
            uint32 Points = 0;        // estimated points still queued on the client
            uint32 StartedMs = 0;     // when the last spline packet was sent
            uint32 DurationMs = 0;    // its duration (estimate of how fast the chain drains)
        };

        constexpr uint32 MAX_MERGED_CHAIN_POINTS = 12;   // client asserts around 18, keep a margin

        uint32 EstimateQueuedPoints(MergeChainState const& chain, uint32 nowMs)
        {
            if (!chain.Points || !chain.DurationMs)
                return 0;

            uint32 const elapsed = nowMs - chain.StartedMs;
            if (elapsed >= chain.DurationMs)
                return 0;

            double const left = 1.0 - double(elapsed) / double(chain.DurationMs);
            return uint32(double(chain.Points) * left);
        }

        // Bots are broadcast to observers the way a real player's client broadcasts its own
        // movement (SMSG_MOVE_UPDATE), instead of the NPC-oriented monster-move spline. The server
        // keeps the spline and the position authority; only the observer-facing packet changes, so
        // the client uses its player movement/animation path for bots. This is the adopted design
        // (2026-12-05): the 12.x client renders creature splines and player movement differently,
        // and the monster-move path kept fighting the client's spline merging/animation state.
        // Native client cadence, measured from the master's own packets (2026-12-05):
        //   CMSG_MOVE_HEARTBEAT            every ~517 ms while running straight
        //   CMSG_MOVE_SET_FACING_HEARTBEAT every ~138 ms while turning
        // plus event packets on start/stop/jump. Observers of a real player therefore receive
        // position samples at 2 Hz with extra 7 Hz samples while the heading changes; using our own
        // dense 10 Hz stream made bots look different from players ("floaty", dizzy to watch).
        // Match the native split: a 500 ms heartbeat, an early update when the heading changed.
        constexpr uint32 BOT_MOVE_UPDATE_INTERVAL_MS = 500;
        constexpr float BOT_MOVE_TURN_UPDATE_RAD = 0.10f;
        // Error bound for the observer client's own extrapolation: when the bot leaves the straight
        // line the client is predicting (turns, path re-targets) by more than this, send an update
        // early. At walking speed this rarely triggers, so it keeps the native sparse heartbeat;
        // at mounted speed it samples the curve densely enough that the render does not cut the
        // corner and snap back (the "lurching" seen on a fast bot).
        constexpr float BOT_MOVE_DEVIATION_YD = 0.35f;
        // Vertical error bound. The observer client has no collision for a remote unit: between two
        // move updates it predicts the unit horizontally (zspeed 0 on the ground), so on a slope the
        // rendered bot stays at the old height while the terrain rises and its feet sink into the
        // hill until the next 500 ms heartbeat (reported as "running uphill the bot goes under the
        // ground"; a real player's own client walks the terrain every frame). When the bot's z has
        // moved this far from the last reported sample, send a correction early. The floor keeps a
        // steep climb from turning into a per-tick packet storm; flat ground never triggers it, so
        // the native cadence is unchanged there.
        constexpr float BOT_MOVE_Z_DEVIATION_YD = 0.25f;
        constexpr uint32 BOT_MOVE_Z_MIN_INTERVAL_MS = 100;
        // A real client sends one jump packet and then only a heartbeat roughly every 0.5 s; the
        // receiving client simulates the fall itself from the takeoff zspeed/fallTime. Feeding it
        // 100 ms corrections restarts that simulation and the jump reads as a series of hitches,
        // so airborne bots follow the native heartbeat cadence instead.
        constexpr uint32 BOT_AIRBORNE_UPDATE_INTERVAL_MS = 500;

        // These maps must NOT be thread_local: MapUpdater runs map updates on a worker thread pool,
        // so the same bot can be updated by a different thread on the next tick. A per-thread
        // timestamp meant the throttle almost never saw its own last send and broadcast at nearly
        // every server tick (~100 Hz, measured 10-20 ms intervals in the 2026-12-05 packet log).
        std::mutex s_botMoveStateMutex;
        std::unordered_map<uint64, uint32> s_botMoveUpdateMs;
        std::unordered_map<uint64, bool> s_botMoveWasMoving;
        // Initial vertical speed of the bot's current parabolic jump, derived from the spline's
        // actual amplitude (see Launch). Movement::gravity belongs to the server's spline math,
        // not to the value the 1.60 client expects: it uses the amplitude, so 4*height/duration.
        std::unordered_map<uint64, float> s_botJumpV0;
        // Heading and position of the last broadcast, so a turn or a growing interpolation error
        // can be sent immediately (native SET_FACING_HEARTBEAT / correction update).
        std::unordered_map<uint64, float> s_botMoveLastOri;
        std::unordered_map<uint64, Vector3> s_botMoveLastPos;
        // TEMPORARY slope diagnostic: rate-limits the below-ground log to one line per bot / 3 s.
        std::unordered_map<uint64, uint32> s_botSlopeLogMs;

        float OrientationDelta(float a, float b)
        {
            constexpr float TwoPi = float(2.0 * M_PI);
            float const d = std::fmod(std::abs(a - b), TwoPi);
            return std::min(d, TwoPi - d);
        }

        Optional<float> GetBotJumpV0(uint64 key)
        {
            std::lock_guard lock(s_botMoveStateMutex);
            auto it = s_botJumpV0.find(key);
            return it != s_botJumpV0.end() ? Optional<float>(it->second) : Optional<float>();
        }

        bool IsBotPlayer(Unit const* unit)
        {
            if (!unit || !unit->IsPlayer())
                return false;

            WorldSession* session = unit->ToPlayer()->GetSession();
            return session && session->IsBot();
        }

        // The player-style MoveUpdate takeover does not fit every movement:
        //  - taxi flights: the client renders the flight-path spline itself (monster move is the
        //    protocol real players get for taxis);
        //  - units riding a transport: the packet needs the world position plus the transport
        //    offset, which a transport-local spline position does not provide.
        // Those keep the legacy monster-move broadcast.
        bool IsBotMover(Unit const* unit)
        {
            return IsBotPlayer(unit) && !unit->HasUnitState(UNIT_STATE_IN_FLIGHT) && !unit->GetTransport();
        }

        MovementInfo BuildBotMovementInfo(Unit* unit, bool moving)
        {
            MovementInfo info;
            info.guid = unit->GetGUID();

            if (!unit->movespline->Finalized())
            {
                Location const loc = unit->movespline->ComputePosition();
                info.pos.Relocate(loc.x, loc.y, loc.z, loc.orientation);
            }
            else
                info.pos.Relocate(unit->GetPositionX(), unit->GetPositionY(), unit->GetPositionZ(), unit->GetOrientation());

            bool const jumping = moving && unit->HasUnitState(UNIT_STATE_JUMPING);
            bool const falling = moving && (jumping || unit->movespline->isFalling());
            float const elapsedMs = float(std::max(0, unit->movespline->timePassed()));
            float const durationMs = float(std::max(0, unit->movespline->Duration()));

            // Report the terrain height at the reported x/y instead of the value the navmesh spline
            // interpolated. The receiver only extrapolates x/y between move updates and has no way to
            // know the slope on its own: if the z anchor in the packet is under the client's terrain
            // the bot is planted inside the hill on every update ("running uphill the bot goes under
            // the ground"). The monster-move path did not show this because the client followed
            // explicit path points there. So: x/y stay authoritative (spline), z is always derived
            // from the map at that x/y - the same as AC's MoveTo(x, y, GetHeight(x, y)) form.
            // GetMapHeight probes from the unit's own z, so a bridge or cave keeps the floor the bot
            // stands on; the 2 yd bound keeps a multi-level step from snapping the packet to a floor
            // far above/below.
            //
            // Water needs the same treatment but against the water plane: the server's swim path
            // clamps the bot to the surface itself, while a real client swims its character about
            // half a collision height UNDER that plane (measured at Lakeshire: the player's own
            // packets sit 1.0-1.5 yd below the plane the bots were floating on). Without this the
            // bot renders on top of the water instead of in it.
            bool forceSwim = false;
            if (!falling)
            {
                float const z = info.pos.GetPositionZ();
                uint32 const liquid = unit->GetLiquidStatus();
                bool const inLiquid = (liquid & (LIQUID_MAP_WATER_WALK | LIQUID_MAP_IN_WATER | LIQUID_MAP_UNDER_WATER)) != 0;
                bool const waterWalking = unit->HasUnitMovementFlag(MOVEMENTFLAG_WATERWALKING);

                float newZ = z;
                char const* source = "ground";
                bool apply = false;
                // The swim-depth anchor gates on the SWIMMING movement flag alone: a unit whose
                // server-side z rides exactly ON the water plane (the swim path clamps it there)
                // reads as "not in water" by GetLiquidStatus, which leaked raw surface z to the
                // viewer - the bot visibly popped above the water and sank back on the next
                // update. A unit WITHOUT the flag is wading on the bottom: lifting its broadcast
                // to the mid-water swim depth made it flip between walking-in-water and floating
                // mid-water with every path recalculation, so grounded units keep the ground
                // anchor regardless of the liquid status.
                bool const swimming = unit->HasUnitMovementFlag(MOVEMENTFLAG_SWIMMING);
                if (swimming && !waterWalking)
                {
                    float groundZ = 0.0f;
                    float const waterOrGround = unit->GetMapWaterOrGroundLevel(
                        info.pos.GetPositionX(), info.pos.GetPositionY(), z, &groundZ);
                    if (waterOrGround > groundZ + 0.1f)
                    {
                        // Only pull down to the swim depth: a unit already deeper (diving, knockback)
                        // keeps its z; the ground clamp keeps a shallow-water swimmer on the floor.
                        newZ = std::max(waterOrGround - unit->GetCollisionHeight() * 0.72f, groundZ);
                        source = "water";
                        apply = newZ < z - 0.05f;
                    }
                    else if (groundZ > INVALID_HEIGHT + 1.0f && std::fabs(z - groundZ) <= 2.0f)
                    {
                        newZ = groundZ;   // no water at this x/y any more
                        apply = std::fabs(newZ - z) > 0.05f;
                    }
                }
                else if (!waterWalking)
                {
                    float const groundZ = unit->GetMapHeight(
                        info.pos.GetPositionX(), info.pos.GetPositionY(), z);
                    if (groundZ > INVALID_HEIGHT + 1.0f && std::fabs(z - groundZ) <= 2.0f)
                    {
                        // Vanilla clients force the swim state once the water is deeper than the
                        // model can wade (a human male walked at 1.92 yd submersion - 0.95x his
                        // collision height - and the swim flag appeared past that). The bot's
                        // ground spline happily walks the lake floor far below that line, which
                        // renders as running along the bottom then swimming in bursts. Past the
                        // wading depth broadcast the swim state: surface-float depth plus the
                        // SWIMMING flag, regardless of the grounded server state.
                        float const floorZ = groundZ;
                        float const waterZ = unit->GetMapWaterOrGroundLevel(
                            info.pos.GetPositionX(), info.pos.GetPositionY(), z, nullptr);
                        if (waterZ > INVALID_HEIGHT + 1.0f && waterZ > floorZ + 0.1f &&
                            waterZ - floorZ > unit->GetCollisionHeight() * 0.95f)
                        {
                            newZ = std::max(waterZ - unit->GetCollisionHeight() * 0.72f, floorZ);
                            source = "water-force";
                            apply = true;
                            forceSwim = true;
                        }
                        else
                        {
                            newZ = groundZ;
                            apply = std::fabs(newZ - z) > 0.05f;
                        }
                    }
                }

                if (apply && newZ > INVALID_HEIGHT + 1.0f)
                {
                    bool logIt = false;
                    {
                        uint64 const key = unit->GetGUID().GetCounter();
                        uint32 const now = getMSTime();
                        std::lock_guard lock(s_botMoveStateMutex);
                        uint32& lastLog = s_botSlopeLogMs[key];
                        if (now - lastLog >= 3000)
                        {
                            lastLog = now;
                            logIt = true;
                        }
                    }
                    if (logIt)
                        TC_LOG_INFO("playerbots", "[slope] {} src={} z={:.2f} new={:.2f} dz={:+.2f} pos=({:.1f},{:.1f})",
                            unit->ToPlayer()->GetName(), source, z, newZ, z - newZ,
                            info.pos.GetPositionX(), info.pos.GetPositionY());

                    info.pos.Relocate(info.pos.GetPositionX(), info.pos.GetPositionY(), newZ, info.pos.GetOrientation());
                }
            }

                info.flags = unit->m_movementInfo.GetMovementFlags() & ~MOVEMENTFLAG_MASK_MOVING;
                if (moving)
                    info.flags |= MOVEMENTFLAG_FORWARD;
                if (forceSwim)
                    info.flags |= MOVEMENTFLAG_SWIMMING;
            // The 1.60 client marks grounded movement with TOUCHING_GROUND and clears it while
            // airborne. The takeoff frame still counts as grounded (real CMSG_MOVE_JUMP carries
            // both TOUCHING_GROUND and FALLING at fallTime 0); without the flag the observer client
            // never sees a ground -> air transition and renders the whole jump as ground movement.
            if (!falling || elapsedMs <= 0.0f)
                info.flags |= MOVEMENTFLAG_TOUCHING_GROUND;
            else
                info.flags &= ~MOVEMENTFLAG_TOUCHING_GROUND;
            info.time = getMSTime();
            info.transport = unit->m_movementInfo.transport;

            // TEST BRANCH (test-move): a server-driven jump/fall spline only tells the client the
            // trajectory through monster-move spline flags. In a player-style MoveUpdate those flags
            // do not exist, so without the fall state and the jump parameters the observer client
            // renders the airborne bot with the running animation. Fill the same fields a real
            // client sends for a jump: FALLING, fall time, vertical/horizontal speed and direction.
            if (falling)
            {
                info.flags |= MOVEMENTFLAG_FALLING;

                float const orientation = info.pos.GetOrientation();
                info.jump.fallTime = uint32(elapsedMs);
                info.jump.xyspeed = unit->movespline->Velocity();
                // Field mapping taken from a real 1.60 client jump packet: sinAngle carries the
                // X component (cos of the orientation) and cosAngle the Y component (sin).
                info.jump.sinAngle = std::cos(orientation);
                info.jump.cosAngle = std::sin(orientation);

                if (jumping)
                {
                    // Real client jump packet (CMSG_MOVE_JUMP, captured 2026-12-05): zspeed is the
                    // NEGATED takeoff speed (about -7.96) and stays constant for the whole flight;
                    // fallTime is the elapsed time. The receiver integrates z(t) = -zspeed*t - g*t^2/2,
                    // so sending the positive current speed made the bot sink instead of jump.
                    Optional<float> const v0 = GetBotJumpV0(unit->GetGUID().GetCounter());
                    info.jump.zspeed = -(v0 ? *v0 : Movement::gravity * durationMs / 2000.0f);
                }
                else
                    // A plain fall spline starts with zero vertical speed; the client integrates
                    // the fall from fallTime itself.
                    info.jump.zspeed = 0.0f;
            }
            else if (!moving)
            {
                // Landing packet: the native CMSG_MOVE_FALL_LAND keeps fallTime (total flight) and
                // the takeoff zspeed with FALLING cleared and TOUCHING_GROUND set, so observers can
                // end the fall and play the landing animation.
                if (Optional<float> const v0 = GetBotJumpV0(unit->GetGUID().GetCounter()))
                {
                    info.jump.fallTime = uint32(durationMs);
                    info.jump.zspeed = -*v0;
                }
            }

            return info;
        }

        void SendBotMoveUpdate(Unit* unit, bool moving)
        {
            uint64 const key = unit->GetGUID().GetCounter();

            // One stop update is enough; an interrupted spline reaches both DisableSpline() and the
            // arrival path in UpdateSplineMovement().
            {
                std::lock_guard lock(s_botMoveStateMutex);
                bool& wasMoving = s_botMoveWasMoving[key];
                if (!moving && !wasMoving)
                    return;
                wasMoving = moving;
            }

            MovementInfo info = BuildBotMovementInfo(unit, moving);

            WorldPackets::Movement::MoveUpdate packet;
            packet.Status = &info;
            unit->SendMessageToSet(packet.Write(), unit->ToPlayer());

            std::lock_guard lock(s_botMoveStateMutex);
            s_botMoveUpdateMs[key] = getMSTime();
            if (moving)
            {
                s_botMoveLastOri[key] = info.pos.GetOrientation();
                s_botMoveLastPos[key] = Vector3(info.pos.GetPositionX(), info.pos.GetPositionY(), info.pos.GetPositionZ());
            }
            if (s_botMoveWasMoving.size() > 8192)
            {
                s_botMoveUpdateMs.clear();
                s_botMoveWasMoving.clear();
                s_botJumpV0.clear();
                s_botMoveLastOri.clear();
                s_botMoveLastPos.clear();
                s_botSlopeLogMs.clear();
            }
        }
    }

    void UpdateBotMoveBroadcast(Unit* unit, bool force)
    {
        if (!IsBotMover(unit) || unit->movespline->Finalized())
            return;

        // A dash (charge/knockback) broadcasts its full spline natively (see Launch): MoveUpdate
        // heartbeats in between would only fight the client-side spline playback.
        if (unit->movespline->Velocity() > unit->GetSpeed(MOVE_RUN) * 1.05f + 0.1f)
            return;

        bool const jumping = unit->HasUnitState(UNIT_STATE_JUMPING);

        // A native client sends only the takeoff packet for an ordinary hop: the receiving client
        // simulates the whole arc from the takeoff zspeed. Every correction in between restarts
        // that simulation and reads as a hitch, so short parabolic jumps get no mid-air update at
        // all - the takeoff packet (forced in Launch) and the landing packet are enough.
        if (!force && jumping && unit->movespline->Duration() <= 1200)
            return;

        bool const airborne = jumping || unit->movespline->isFalling();
        uint64 const key = unit->GetGUID().GetCounter();
        uint32 const now = getMSTime();
        uint32 const interval = airborne ? BOT_AIRBORNE_UPDATE_INTERVAL_MS : BOT_MOVE_UPDATE_INTERVAL_MS;

        Location current;
        if (!airborne)
            current = unit->movespline->ComputePosition();

        {
            std::lock_guard lock(s_botMoveStateMutex);
            auto it = s_botMoveUpdateMs.find(key);
            // Starting to move: send at once, like CMSG_MOVE_START_FORWARD.
            bool const starting = !s_botMoveWasMoving[key];
            // Heading changed: send early, like CMSG_MOVE_SET_FACING_HEARTBEAT (~138 ms native).
            bool turning = false;
            // Position left the straight line the observer client extrapolates: send a correction.
            bool deviating = false;
            // Height left the last sample by more than the client's flat-ground prediction allows:
            // on a slope the client would render the bot below (climb) or above (descent) the
            // terrain until the next heartbeat.
            bool climbing = false;
            if (!airborne)
            {
                auto oit = s_botMoveLastOri.find(key);
                if (oit != s_botMoveLastOri.end())
                    turning = OrientationDelta(current.orientation, oit->second) >= BOT_MOVE_TURN_UPDATE_RAD;

                auto pit = s_botMoveLastPos.find(key);
                if (oit != s_botMoveLastOri.end() && pit != s_botMoveLastPos.end() && it != s_botMoveUpdateMs.end())
                {
                    float const dt = float(now - it->second) / 1000.0f;
                    float const speed = unit->movespline->Velocity();
                    float const px = pit->second.x + std::cos(oit->second) * speed * dt;
                    float const py = pit->second.y + std::sin(oit->second) * speed * dt;
                    float const dx = px - current.x;
                    float const dy = py - current.y;
                    deviating = (dx * dx + dy * dy) > BOT_MOVE_DEVIATION_YD * BOT_MOVE_DEVIATION_YD;

                    climbing = now - it->second >= BOT_MOVE_Z_MIN_INTERVAL_MS &&
                               std::fabs(current.z - pit->second.z) >= BOT_MOVE_Z_DEVIATION_YD;
                }
            }
            if (!force && !starting && !turning && !deviating && !climbing && it != s_botMoveUpdateMs.end() && now - it->second < interval)
                return;
        }

        // The height correction and its rate-limited [slope] line live in BuildBotMovementInfo so
        // every packet (move, stop, speed) carries the same ground-derived z.

        SendBotMoveUpdate(unit, true);
    }

    void StopBotMoveBroadcast(Unit* unit)
    {
        if (!IsBotMover(unit))
            return;

        // The dash speed override is restored inside SendBotMoveUpdate's stop path, which every
        // interruption funnels through (arrival, DisableSpline, StopMoving's spline stop, death).
        SendBotMoveUpdate(unit, false);
    }

    void SendBotSpeedUpdate(Unit* unit, OpcodeServer opcode, float speed)
    {
        if (!IsBotMover(unit))
            return;

        // Unit::SetSpeedRate's generic MoveUpdateSpeed uses &unit->m_movementInfo, whose guid is
        // only filled from real CMSG movement packets. A bot never receives those, so the packet
        // went out with an empty guid and observers ignored it: the mounted bot's client-side speed
        // stayed at the old value and the mount animation played in slow motion (legs sliding).
        MovementInfo info = BuildBotMovementInfo(unit, !unit->movespline->Finalized());

        WorldPackets::Movement::MoveUpdateSpeed packet(opcode);
        packet.Status = &info;
        packet.Speed = speed;
        unit->SendMessageToSet(packet.Write(), unit->ToPlayer());
    }

    // Transforms coordinates from global to transport offsets
    class TransportPathTransform
    {
    public:
        TransportPathTransform(Unit const* owner, bool transformForTransport)
            : _transport(transformForTransport ? owner->GetDirectTransport() : nullptr) { }

        Vector3 operator()(Vector3 input) const
        {
            if (_transport)
                _transport->GetPositionOffsetTo({ input.x, input.y, input.z }).GetPosition(input.x, input.y, input.z);

            return input;
        }

        float operator()(float input) const
        {
            if (_transport)
                input -= _transport->GetTransportOrientation();

            return input;
        }

    private:
        TransportBase* _transport;
    };

    UnitMoveType SelectSpeedType(MovementFlags moveFlags)
    {
        if (moveFlags & MOVEMENTFLAG_FLYING)
        {
            if (moveFlags & MOVEMENTFLAG_BACKWARD /*&& speed_obj.flight >= speed_obj.flight_back*/)
                return MOVE_FLIGHT_BACK;
            else
                return MOVE_FLIGHT;
        }
        else if (moveFlags & MOVEMENTFLAG_SWIMMING)
        {
            if (moveFlags & MOVEMENTFLAG_BACKWARD /*&& speed_obj.swim >= speed_obj.swim_back*/)
                return MOVE_SWIM_BACK;
            else
                return MOVE_SWIM;
        }
        else if (moveFlags & MOVEMENTFLAG_WALKING)
        {
            //if (speed_obj.run > speed_obj.walk)
            return MOVE_WALK;
        }
        else if (moveFlags & MOVEMENTFLAG_BACKWARD /*&& speed_obj.run >= speed_obj.run_back*/)
            return MOVE_RUN_BACK;

        // Flying creatures use MOVEMENTFLAG_CAN_FLY or MOVEMENTFLAG_DISABLE_GRAVITY
        // Run speed is their default flight speed.
        return MOVE_RUN;
    }

    int32 MoveSplineInit::Launch()
    {
        MoveSpline& move_spline = *unit->movespline;

        bool transport = !unit->GetTransGUID().IsEmpty();
        Location real_position;
        // there is a big chance that current position is unknown if current state is not finalized, need compute it
        // this also allows calculate spline position and update map position in much greater intervals
        // Don't compute for transport movement if the unit is in a motion between two transports
        if (!move_spline.Finalized() && move_spline.onTransport == transport)
            real_position = move_spline.ComputePosition();
        else
        {
            Position const* pos;
            if (!transport)
                pos = unit;
            else
                pos = &unit->m_movementInfo.transport.pos;

            real_position.x = pos->GetPositionX();
            real_position.y = pos->GetPositionY();
            real_position.z = pos->GetPositionZ();
            real_position.orientation = unit->GetOrientation();
        }

        // should i do the things that user should do? - no.
        if (args.path.empty())
            return 0;

        // correct first vertex
        args.path[0] = real_position;
        args.initialOrientation = real_position.orientation;

        // The client rejects a path with a non-finite point or a segment shorter than 0.1 y (BadSpline / FLT_DIVIDE_BY_ZERO) and
        // Validate() does not check the first segment: the corrected start can coincide with path[1]. Drop such points so the server
        // spline has no zero-length segment either. Paths whose points are indexed (cyclic, catmullrom, parabolic, falling, spell
        // effect) are left alone.
        if (!args.flags.Cyclic && !args.flags.Catmullrom && !args.flags.Parabolic && !args.flags.Falling &&
            !args.spellEffectExtra && args.effect_start_point == 0)
        {
            auto const isFinite = [](Vector3 const& v) { return std::isfinite(v.x) && std::isfinite(v.y) && std::isfinite(v.z); };
            size_t kept = 1;    // path[0] is the corrected start
            for (size_t i = 1; i < args.path.size(); ++i)
            {
                if (!isFinite(args.path[i]))
                    continue;
                if ((args.path[i] - args.path[kept - 1]).squaredLength() < 0.01f)
                {
                    if (i == args.path.size() - 1 && kept > 1)
                        args.path[kept - 1] = args.path[i];     // keep the exact destination
                    continue;
                }
                args.path[kept++] = args.path[i];
            }
            args.path.resize(kept);
            if (args.path.size() < 2)
            {
                // facing only (MoveSpline::splineIsFacingOnly), turn, animation and transport enter/exit splines in place keep the
                // unit's own position twice
                if (args.facing.type != MONSTER_MOVE_NORMAL || args.turnData || args.animTier || args.flags.TransportEnter || args.flags.TransportExit)
                {
                    args.path.push_back(args.path[0]);
                    // A stationary facing-only spline is a pure turn: official capture packets carry flags=0 for
                    // these. Steering/FastSteering on a zero-length path is malformed and the client discards
                    // the packet - the pet never turns at all.
                    if (args.facing.type != MONSTER_MOVE_NORMAL)
                    {
                        args.flags.Steering = false;
                        args.flags.FastSteering = false;
                        args.flags.CanSwim = false;
                    }
                }
                else
                {
                    // nothing to move to, end the current movement instead
                    if (!move_spline.Finalized())
                        MoveSplineInit(unit).Stop(true);
                    return 0;
                }
            }
        }

        args.flags.Enter_Cycle = args.flags.Cyclic;
        move_spline.onTransport = transport;

        MovementFlags moveFlags = unit->m_movementInfo.GetMovementFlags();
        if (!args.flags.Backward)
            moveFlags = (moveFlags & ~MOVEMENTFLAG_BACKWARD) | MOVEMENTFLAG_FORWARD;
        else
            moveFlags = (moveFlags & ~MOVEMENTFLAG_FORWARD) | MOVEMENTFLAG_BACKWARD;

        if (moveFlags & MOVEMENTFLAG_ROOT)
            moveFlags &= ~MOVEMENTFLAG_MASK_MOVING;

        if (!args.HasVelocity)
        {
            // If spline is initialized with SetWalk method it only means we need to select
            // walk move speed for it but not add walk flag to unit
            MovementFlags moveFlagsForSpeed = moveFlags;
            if (args.walk)
                moveFlagsForSpeed |= MOVEMENTFLAG_WALKING;
            else
                moveFlagsForSpeed &= ~MOVEMENTFLAG_WALKING;

            args.velocity = unit->GetSpeed(SelectSpeedType(moveFlagsForSpeed));
            if (Creature* creature = unit->ToCreature())
                if (creature->HasSearchedAssistance())
                    args.velocity *= 0.66f;
        }

        // limit the speed in the same way the client does
        float speedLimit = [&]()
        {
            if (args.flags.UnlimitedSpeed)
                return std::numeric_limits<float>::max();

            if (args.flags.Falling || args.flags.Catmullrom || args.flags.Flying || args.flags.Parabolic)
                return 50.0f;

            return std::max(28.0f, unit->GetSpeed(MOVE_RUN) * 4.0f);
        }();

        args.velocity = std::min(args.velocity, speedLimit);

        if (!args.Validate(unit))
            return 0;

        // A player unit (a bot) that re-paths while its previous spline is still in flight: end that spline on the client first. The
        // client otherwise merges the new path into the one running and asserts when the merged path does not fit
        // (Unit_C.cpp(9651) "count(18) index(7) ... mergePathResult(12) splineFlags(00200000)", WSG start room 2026-10-08, with the
        // Steering flags already off). After the stop the new spline starts on an idle unit and there is nothing to merge.
        // The server finishes a spline before the client does (latency, and the client interpolates against its own clock), so
        // "not finalized" misses the common case: the third WSG crash had the unit at the same spot with a 76-point merged path although
        // this stop was already there. A player unit that got a spline in the last 3 s is stopped on the client as well. The map is
        // thread_local (a unit is updated by one map thread at a time; a stale entry on another thread only costs an extra stop).
        thread_local std::unordered_map<uint64, MergeChainState> s_mergeChain;

        if (PlayerSideUnit(unit))
        {
            uint64 const chainKey = unit->GetGUID().GetCounter();
            MergeChainState& chain = s_mergeChain[chainKey];
            uint32 const nowMs = getMSTime();

            uint32 const queued = EstimateQueuedPoints(chain, nowMs);
            uint32 const newPoints = uint32(args.path.size());

            // +2 points of slack for the latency between the server and the client clock.
            bool const mergeFits = (queued + newPoints + 2u) <= MAX_MERGED_CHAIN_POINTS;
            bool const splineRunning = !move_spline.Finalized();

            // A running DASH is exempt from the merge-chain stop: the dash drains its own chain in
            // about a second at charge speed, and the stop packet carries the launch position -
            // sent mid-dash it yanked the bot back to the start (the BRS charge flash-back).
            bool const dashRunning = splineRunning &&
                move_spline.Velocity() > unit->GetSpeed(MOVE_RUN) * 1.05f + 0.1f;

            if ((splineRunning || queued) && !mergeFits && !dashRunning)
            {
                TC_LOG_INFO("playerbots", "[merge-stop] {} queued={} new={} z={:.2f} pos=({:.1f},{:.1f})",
                    unit->ToPlayer()->GetName(), queued, newPoints, unit->GetPositionZ(),
                    unit->GetPositionX(), unit->GetPositionY());
                MoveSplineInit(unit).Stop(true);
                chain = MergeChainState{};
            }
            else if (dashRunning && !mergeFits)
            {
                TC_LOG_INFO("playerbots", "[merge-skip] {} queued={} new={}",
                    unit->ToPlayer()->GetName(), queued, newPoints);
            }

            if (s_mergeChain.size() > 8192)
                s_mergeChain.clear();
        }

        // Water-column pass for bot movers: the pathfinder builds water travel along the mmaps
        // liquid surface, and the generator's walk/swim decision then consults the liquid status
        // at the unit's own z - which rides exactly ON that surface, so the decision flips between
        // walk and swim on every repath (observers see the bot run upright on the water, then swim,
        // then run again). Sink every path point that lies inside a deep water column to the swim
        // depth and let the whole spline swim: the unit's server-side z stays below the surface,
        // the liquid checks stabilize, and the broadcast flag stops flapping. Points over land and
        // genuinely shallow water (above the wading depth) keep their z.
        if (IsBotMover(unit) && !unit->IsFalling())
        {
            float const swimDepth = unit->GetCollisionHeight() * 0.72f;
            bool anyWater = false;
            for (Vector3& pt : args.path)
            {
                float const columnGround = unit->GetMapHeight(pt.x, pt.y, pt.z);
                if (columnGround <= INVALID_HEIGHT + 1.0f)
                    continue;

                // Water only: magma (Blackrock lava) shares the liquid stack, and sinking a charge
                // or walk path onto the lava surface is exactly what must never happen here.
                LiquidData liquidData;
                if (unit->GetMap()->GetLiquidStatus(unit->GetPhaseShift(), pt.x, pt.y, pt.z,
                        Optional<map_liquidHeaderTypeFlags>(), &liquidData,
                        unit->GetCollisionHeight()) == LIQUID_MAP_NO_WATER)
                    continue;
                if (liquidData.type_flags.HasFlag(map_liquidHeaderTypeFlags::Magma))
                    continue;

                float const waterZ = liquidData.level;
                if (waterZ > INVALID_HEIGHT + 1.0f && waterZ > columnGround + 0.1f &&
                    waterZ - columnGround > unit->GetCollisionHeight() * 0.95f &&
                    pt.z > waterZ - swimDepth + 0.05f)
                {
                    // Sink only points riding above the swim depth (the liquid-surface clamp);
                    // points already at/below it are an intentional dive and keep their depth.
                    pt.z = std::max(waterZ - swimDepth, columnGround);
                    anyWater = true;
                }
            }
            if (anyWater)
                args.flags.CanSwim = true;
        }

        unit->m_movementInfo.SetMovementFlags(moveFlags);
        move_spline.Initialize(args);

        // TEST BRANCH (test-move): remember the parabolic takeoff speed for the MoveUpdate jump
        // fields. MoveSpline::computeParabolicElevation uses a = 8h/T^2, so the parabolic part of the
        // takeoff speed is 4h/T (the measured 1.60 client jump is 7.96 y/s). The spline also climbs
        // along its path, so the WORLD-space vertical speed is 4h/T + (endZ - startZ)/T; recording
        // only 4h/T made a sloped jump integrate to the takeoff height instead of the landing one
        // (client floats down a hill, sinks up one).
        if (IsBotMover(unit))
        {
            uint64 const jumpKey = unit->GetGUID().GetCounter();
            std::lock_guard lock(s_botMoveStateMutex);
            if (args.flags.Parabolic && args.parabolic_amplitude > 0.0f && move_spline.Duration() > 0)
            {
                float const durationSec = float(move_spline.Duration()) / 1000.0f;
                float const startZ = unit->GetPositionZ();   // the spline starts where the unit is
                float const endZ = move_spline.FinalDestination().z;
                s_botJumpV0[jumpKey] = (4.0f * args.parabolic_amplitude + (endZ - startZ)) / durationSec;
            }
            else
                s_botJumpV0.erase(jumpKey);
        }

        // TEST BRANCH (test-move): forced dashes (charge, knockback) run far above the run speed
        // observers know. Captured a real 1.60 client charging (2026-12-05, "暗之夜"): the caster's
        // own client simulates the whole dash and sends ONE CMSG_MOVE_SPLINE_DONE with the landing
        // spot; observers get the NATIVE spline broadcast the server generates for any forced
        // movement - full path, no interpolation gap, no speed fudging. So dashes keep the native
        // MonsterMove path below instead of the sparse MoveUpdate stream: byte-identical to what
        // observers already render for a real player's server-forced charge, and there is no
        // advertised-speed state to leak on death mid-dash (a real stuck-speed bug we hit).
        bool const dashSpline = IsBotMover(unit) &&
                                args.velocity > unit->GetSpeed(MOVE_RUN) * 1.05f + 0.1f;
        if (dashSpline)
            TC_LOG_INFO("playerbots", "[dash] {} native spline speed={:.2f} (run {:.2f})",
                unit->ToPlayer()->GetName(), args.velocity, unit->GetSpeed(MOVE_RUN));

        // TEST BRANCH (test-move): every bot movement starts with an explicit stand transition.
        // The follow/formation generators can move a seated bot without going through the module's
        // Follow() stand-up code (the generator is already running), which is what made observers
        // see a sitting unit slide around; the server field stayed SIT and the client had no
        // stand/sit transition to play. This is the single choke point for all bot movement.
        if (IsBotMover(unit) && unit->IsSitState())
            unit->SetStandState(UNIT_STAND_STATE_STAND);

        // TEST BRANCH (test-move): send the first player-style move update instead of the NPC
        // monster-move spline for bots; the per-tick broadcast continues from Unit::UpdateSplineMovement.
        // Throttled as well: some generators relaunch a spline every server tick (10 ms), and an
        // unthrottled send here produced ~100 updates/s per bot in the packet log.
        if (IsBotMover(unit) && !dashSpline)
        {
            // A jump/fall must never wait for the 100 ms throttle: observers need the takeoff
            // update (FALLING + jump parameters) in the same instant the spline starts. If that
            // first packet is late they keep extrapolating the previous ground movement, which is
            // what the client renders as a ghost/afterimage.
            bool const jumpTakeoff = unit->HasUnitState(UNIT_STATE_JUMPING) || move_spline.isFalling();
            UpdateBotMoveBroadcast(unit, jumpTakeoff);
            return move_spline.Duration();
        }

        WorldPackets::Movement::MonsterMove packet;
        packet.MoverGUID = unit->GetGUID();
        packet.Pos = Position(real_position.x, real_position.y, real_position.z, real_position.orientation);
        packet.InitializeSplineData(move_spline);
        if (transport)
        {
            packet.SplineData.Move.TransportGUID = unit->GetTransGUID();
            packet.SplineData.Move.VehicleSeat = unit->GetTransSeat();
        }

        unit->SendMessageToSet(packet.Write(), true);

        if (PlayerSideUnit(unit))
        {
            uint64 const chainKey = unit->GetGUID().GetCounter();
            uint32 const nowMs = getMSTime();
            MergeChainState& chain = s_mergeChain[chainKey];
            // If the chain was just cleared by a stop above, only the new path is queued.
            uint32 const queued = (chain.StartedMs == nowMs) ? 0u : EstimateQueuedPoints(chain, nowMs);
            chain.Points = queued + uint32(args.path.size());
            chain.StartedMs = nowMs;
            chain.DurationMs = uint32(std::max(1, move_spline.Duration()));
        }

        return move_spline.Duration();
    }

    void MoveSplineInit::Stop(bool force /*= false*/)
    {
        MoveSpline& move_spline = *unit->movespline;

        // No need to stop if we are not moving
        if (!force && move_spline.Finalized())
            return;

        bool transport = !unit->GetTransGUID().IsEmpty();
        Location loc;
        if (move_spline.onTransport == transport && !move_spline.Finalized())
            loc = move_spline.ComputePosition();
        else
        {
            Position const* pos;
            if (!transport)
                pos = unit;
            else
                pos = &unit->m_movementInfo.transport.pos;

            loc.x = pos->GetPositionX();
            loc.y = pos->GetPositionY();
            loc.z = pos->GetPositionZ();
            loc.orientation = unit->GetOrientation();
        }

        if (move_spline.isTurning())
            SetFacing(loc.orientation);

        args.flags = MoveSplineFlagEnum::Done;
        unit->m_movementInfo.RemoveMovementFlag(MOVEMENTFLAG_FORWARD);
        move_spline.onTransport = transport;
        move_spline.Initialize(args);

        // TEST BRANCH (test-move): a bot's stop is a player-style move update with no moving flags.
        if (IsBotMover(unit))
        {
            SendBotMoveUpdate(unit, false);
            return;
        }

        WorldPackets::Movement::MonsterMove packet;
        packet.MoverGUID = unit->GetGUID();
        packet.Pos = Position(loc.x, loc.y, loc.z, loc.orientation);
        packet.SplineData.StopSplineStyle = 2;
        packet.SplineData.ID = move_spline.GetId();
        packet.SplineData.StopUseFaceDirection = args.facing.type == MONSTER_MOVE_FACING_ANGLE;
        packet.SplineData.Move.Face = args.facing.type;
        packet.SplineData.Move.FaceDirection = args.facing.angle;

        if (transport)
        {
            packet.SplineData.Move.TransportGUID = unit->GetTransGUID();
            packet.SplineData.Move.VehicleSeat = unit->GetTransSeat();
        }

        unit->SendMessageToSet(packet.Write(), true);
    }

    MoveSplineInit::MoveSplineInit(Unit* m) : unit(m)
    {
        args.splineId = splineIdGen.NewId();
        // Elevators also use MOVEMENTFLAG_ONTRANSPORT but we do not keep track of their position changes
        args.TransformForTransport = !unit->GetTransGUID().IsEmpty();
        // mix existing state into new
        args.walk = unit->HasUnitMovementFlag(MOVEMENTFLAG_WALKING);
        args.flags.CanSwim = unit->CanSwim();
        args.flags.Flying = unit->HasUnitMovementFlag(MovementFlags(MOVEMENTFLAG_CAN_FLY | MOVEMENTFLAG_DISABLE_GRAVITY));
        args.flags.FastSteering = true;
        args.flags.Steering = unit->HasNpcFlag2(UNIT_NPC_FLAG_2_STEERING) || !unit->IsInCombat();
        // Steering makes the client merge a new path into the spline still in flight; for a player unit (a bot driven by monster moves)
        // that merge asserted on the client ("Unit(Player-...), count(11) index(5), mergePathResult(12)", splineFlags 0x11200000 =
        // Steering | FastSteering | CanSwim). Players get plain splines: the new path replaces the old one.
        if (PlayerSideUnit(unit))
        {
            args.flags.FastSteering = false;
            args.flags.Steering = false;
        }
    }

    MoveSplineInit::~MoveSplineInit() = default;

    void MoveSplineInit::SetFacing(Vector3 const& spot)
    {
        TransportPathTransform transform(unit, args.TransformForTransport);
        Vector3 finalSpot = transform(spot);
        args.facing.f.x = finalSpot.x;
        args.facing.f.y = finalSpot.y;
        args.facing.f.z = finalSpot.z;
        args.facing.type = MONSTER_MOVE_FACING_SPOT;
    }

    void MoveSplineInit::SetFacing(float x, float y, float z)
    {
        SetFacing({ x, y, z });
    }

    void MoveSplineInit::SetFacing(Unit const* target)
    {
        args.facing.angle = unit->GetAbsoluteAngle(target);
        args.facing.target = target->GetGUID();
        args.facing.type = MONSTER_MOVE_FACING_TARGET;
    }

    void MoveSplineInit::SetFacing(float angle)
    {
        TransportPathTransform transform(unit, args.TransformForTransport);
        args.facing.angle = Position::NormalizeOrientation(transform(angle));
        args.facing.type = MONSTER_MOVE_FACING_ANGLE;
    }

    void MoveSplineInit::MovebyPath(std::span<Vector3 const> path, int32 pointId)
    {
        args.path_Idx_offset = pointId;
        args.path.resize(path.size());
        std::ranges::transform(path, args.path.begin(), TransportPathTransform(unit, args.TransformForTransport));
    }

    void MoveSplineInit::MoveTo(float x, float y, float z, bool generatePath, bool forceDestination)
    {
        MoveTo(G3D::Vector3(x, y, z), generatePath, forceDestination);
    }

    void MoveSplineInit::MoveTo(Vector3 const& dest, bool generatePath, bool forceDestination)
    {
        if (generatePath)
        {
            PathGenerator path(unit);
            bool result = path.CalculatePath(dest.x, dest.y, dest.z, forceDestination);
            if (result && !(path.GetPathType() & PATHFIND_NOPATH))
            {
                MovebyPath(path.GetPath());
                return;
            }
        }

        args.path_Idx_offset = 0;
        args.path.resize(2);
        TransportPathTransform transform(unit, args.TransformForTransport);
        args.path[1] = transform(dest);
    }

    void MoveSplineInit::SetFall()
    {
        args.flags.Falling = true;
        args.flags.FallingSlow = unit->HasUnitMovementFlag(MOVEMENTFLAG_FALLING_SLOW);
    }

    void MoveSplineInitFacingVisitor::operator()(Position const& point) const
    {
        _init.SetFacing(point.GetPositionX(), point.GetPositionY(), point.GetPositionZ());
    }
}
