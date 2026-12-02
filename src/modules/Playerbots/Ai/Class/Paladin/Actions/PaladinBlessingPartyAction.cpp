/*
 * This file is part of the mod-playerbots module for AzerothCore. See AUTHORS file for Copyright
 * information; released under GNU GPL v2 license, redistribute/modify under version 2 of the License,
 * or (at your option) any later version.
 */

#include "PaladinBlessingPartyAction.h"
#include "Playerbots.h"

Value<Unit*>* CastBlessingOnPartyAction::GetTargetValue()
{
    // The value treats both variants as "already blessed", so a target carrying the normal
    // blessing is not double blessed with the greater one (same slot for this paladin).
    std::string const qualifier = spell + ",greater " + spell;
    return context->GetValue<Unit*>("party member without blessing", qualifier);
}

bool CastBlessingOnPartyAction::Execute(Event /*event*/)
{
    Unit* target = GetTarget();
    if (!target)
        return false;

    // Great blessings are deliberately not cast yet. On the 1.60 data the cast is accepted by the
    // server but the target never receives the aura (live report 2026-12-02: "it casts and nothing
    // happens"), so trying the greater variant would retry the same failing cast every buff cycle
    // and still leave the group unbuffed. The plain blessing works and is what a group actually
    // needs; the greater variant is tracked as an open item (handoff.md).
    //
    // TODO: re-enable greater blessings (Symbol of Kings 21177 + raid group) once the server side
    // aura application is diagnosed.
    return botAI->CastSpell(spell, target);
}
