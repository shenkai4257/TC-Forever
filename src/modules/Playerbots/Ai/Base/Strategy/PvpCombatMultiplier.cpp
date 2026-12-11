/*
 * This file is part of the mod-playerbots module for AzerothCore. See AUTHORS file for Copyright
 * information; released under GNU GPL v2 license, redistribute/modify under version 2 of the License,
 * or (at your option) any later version.
 */

#include "PvpCombatMultiplier.h"
#include "AttackAction.h"
#include "GenericSpellActions.h"
#include "Playerbots.h"
#include "PvpCombatState.h"

namespace
{
bool IsDefensiveResourceAction(Action* action)
{
    std::string const name = action->getName();
    return name == "use trinket" || name == "will of the forsaken" || name == "stoneform" ||
           name == "escape artist" || name == "every man for himself" || name == "war stomp";
}

bool IsCcSetupAction(Action* action)
{
    std::string const name = action->getName();
    // Ice Lance is the shatter payoff and is deliberately fired into a frozen target.
    return name == "sap" || name == "polymorph" || name == "blind" || name == "gouge" ||
           name == "frost nova" || name == "fear" || name == "psychic scream" || name == "scare beast" ||
           name == "ice lance";
}
}  // namespace

float PvpCombatMultiplier::GetValue(Action* action)
{
    PvpSelfState self = AI_VALUE(PvpSelfState, "pvp self state");
    if (!self.IsInPvPContext())
        return 1.0f;

    if (IsDefensiveResourceAction(action))
        return 1.0f;

    bool damageAction = dynamic_cast<AttackAction*>(action) != nullptr;
    auto* cast = dynamic_cast<CastSpellAction*>(action);
    bool hostileCast = cast && action->GetTargetName() == "current target" &&
                       dynamic_cast<CastHealingSpellAction*>(action) == nullptr;

    if (self.IsIncapacitated() && (damageAction || hostileCast))
        return 0.0f;

    PvpTargetState target = AI_VALUE(PvpTargetState, "pvp target state");
    if (!target.valid)
        return 1.0f;

    if (target.HasImmunity(PVP_IMMUNE_ICE_BLOCK) || target.HasImmunity(PVP_IMMUNE_DIVINE_SHIELD) ||
        target.HasImmunity(PVP_IMMUNE_BOP))
    {
        if (damageAction || hostileCast)
            return 0.0f;
    }

    if (target.IsBreakableCc() && !IsCcSetupAction(action) && (damageAction || hostileCast))
        return 0.0f;

    return 1.0f;
}
