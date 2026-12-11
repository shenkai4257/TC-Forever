/*
 * This file is part of the mod-playerbots module for AzerothCore. See AUTHORS file for Copyright
 * information; released under GNU GPL v2 license, redistribute/modify under version 2 of the License,
 * or (at your option) any later version.
 */

#include "PvpCombatTriggers.h"
#include "Playerbots.h"
#include "PvpCombatState.h"

bool PvpInterruptWindowTrigger::IsActive()
{
    PvpTargetState state = AI_VALUE(PvpTargetState, "pvp target state");
    return state.valid && state.casting && state.castInterruptible && state.castRemainingMs > 0 &&
           state.castRemainingMs <= maxRemainingMs && state.hasLos && state.distance <= 30.0f;
}

bool PvpSelfIncapacitatedTrigger::IsActive()
{
    PvpSelfState state = AI_VALUE(PvpSelfState, "pvp self state");
    return state.IsInPvPContext() && state.IsIncapacitated();
}

bool PvpSelfMovementImpairedTrigger::IsActive()
{
    PvpSelfState state = AI_VALUE(PvpSelfState, "pvp self state");
    return state.IsInPvPContext() &&
           (state.HasCc(MECHANIC_ROOT) || state.HasCc(MECHANIC_SNARE) || state.HasCc(MECHANIC_FREEZE));
}

bool PvpSelfSilencedTrigger::IsActive()
{
    PvpSelfState state = AI_VALUE(PvpSelfState, "pvp self state");
    return state.IsInPvPContext() && state.silenced;
}

bool PvpTrinketReadyTrigger::IsActive()
{
    PvpSelfState state = AI_VALUE(PvpSelfState, "pvp self state");
    if (!state.IsInPvPContext() || !state.IsIncapacitated())
        return false;

    return state.trinketReady || state.wotfReady || state.stoneformReady || state.escapeArtistReady ||
           state.emfhReady;
}

bool PvpTargetImmuneTrigger::IsActive()
{
    PvpTargetState state = AI_VALUE(PvpTargetState, "pvp target state");
    return state.valid && (state.HasImmunity(PVP_IMMUNE_ICE_BLOCK) ||
                           state.HasImmunity(PVP_IMMUNE_DIVINE_SHIELD) ||
                           state.HasImmunity(PVP_IMMUNE_BOP));
}

bool PvpTargetCcBreakableTrigger::IsActive()
{
    PvpTargetState state = AI_VALUE(PvpTargetState, "pvp target state");
    return state.valid && state.IsBreakableCc();
}

bool PvpTargetDrReadyTrigger::IsActive()
{
    PvpTargetState state = AI_VALUE(PvpTargetState, "pvp target state");
    return state.valid && state.drLevel[group] <= uint8(maxLevel);
}

bool PvpTargetOutOfCombatTrigger::IsActive()
{
    PvpTargetState state = AI_VALUE(PvpTargetState, "pvp target state");
    return state.valid && !state.inCombat;
}

bool PvpTargetStealthedTrigger::IsActive()
{
    PvpTargetState state = AI_VALUE(PvpTargetState, "pvp target state");
    return state.valid && state.stealthed;
}

bool PvpTargetInMeleeTrigger::IsActive()
{
    PvpTargetState state = AI_VALUE(PvpTargetState, "pvp target state");
    return state.valid && state.distance <= 5.0f;
}

bool PvpTargetFrozenTrigger::IsActive()
{
    PvpTargetState state = AI_VALUE(PvpTargetState, "pvp target state");
    return state.valid && state.HasCc(MECHANIC_FREEZE);
}

bool PvpLowHealthTrigger::IsActive()
{
    PvpSelfState state = AI_VALUE(PvpSelfState, "pvp self state");
    return state.IsInPvPContext() && state.healthPct <= threshold;
}

bool PvpTargetFearWardTrigger::IsActive()
{
    PvpTargetState state = AI_VALUE(PvpTargetState, "pvp target state");
    return state.valid && state.hasFearWard;
}
