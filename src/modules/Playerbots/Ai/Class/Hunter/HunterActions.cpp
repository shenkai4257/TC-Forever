/*
 * This file is part of the mod-playerbots module for AzerothCore. See AUTHORS file for Copyright
 * information; released under GNU GPL v2 license, redistribute/modify under version 2 of the License,
 * or (at your option) any later version.
 */

#include "HunterActions.h"
#include "Event.h"
#include "GenericSpellActions.h"
#include "PlayerbotAI.h"
#include "Playerbots.h"

bool CastViperStingAction::isUseful()
{
    return CastAuraSpellAction::isUseful() && AI_VALUE2(uint8, "mana", "self target") < 50 &&
           AI_VALUE2(uint8, "mana", "current target") >= 30;
}

bool CastAspectOfTheHawkAction::isUseful()
{
    Unit* target = GetTarget();
    return target && !botAI->HasSpell("aspect of the dragonhawk");
}

bool CastArcaneShotAction::isUseful()
{
    Unit* target = GetTarget();
    if (!target)
        return false;

    // Armor Penetration rating check - will not cast Arcane Shot above 435 ArP
    int32 armorPenRating =
        bot->GetRatingBonusValue(CR_ARMOR_PENETRATION);
    if (armorPenRating > 435)
        return false;

    return true;
}

bool CastImmolationTrapAction::isUseful()
{
    Unit* target = GetTarget();
    return target && !botAI->HasSpell("explosive trap");
}

Value<Unit*>* CastFreezingTrap::GetTargetValue()
{
    return context->GetValue<Unit*>("cc target", "freezing trap");
}

bool FeedPetAction::Execute(Event /*event*/)
{
    if (Pet* pet = bot->GetPet(); pet && pet->getPetType() == HUNTER_PET &&
        pet->GetHappinessState() != Pet::HAPPY)
    {
        pet->SetPower(POWER_HAPPINESS, pet->GetMaxPower(Powers(POWER_HAPPINESS)));
    }

    return true;
}

bool CastAutoShotAction::Execute(Event /*event*/)
{
    Unit* target = GetTarget();
    if (!target)
        return false;

    // A bot has no Auto Shot button and 1.60's spellbook carries no row for spell 75 (a real
    // hunter's character_spell has none either - the client files it as its own action). The
    // generic CastSpellAction path resolves the id through the spellbook and lets CanCastSpell
    // refuse a spell the bot does not "know", so it never fires. Player::CastSpell starts the
    // auto-repeat directly: Spell::prepare stores the spell in CURRENT_AUTOREPEAT_SPELL and
    // Unit::UpdateAutoRepeatSpell then re-fires it server-side (1.60 wind-up/movement rules and
    // all). A non-OK result is not a failure to start: prepare queues the repeat for a retry.
    auto const result = bot->CastSpell(target, 75, false);

    TC_LOG_INFO("playerbots", "[auto shot] {} cast result {} (target {}, current autorepeat {}, current spell {})",
        bot->GetName(), uint32(result), target->GetName(),
        bot->GetCurrentSpell(CURRENT_AUTOREPEAT_SPELL) ? bot->GetCurrentSpell(CURRENT_AUTOREPEAT_SPELL)->m_spellInfo->Id : 0,
        bot->GetCurrentSpell(CURRENT_GENERIC_SPELL) ? bot->GetCurrentSpell(CURRENT_GENERIC_SPELL)->m_spellInfo->Id : 0);

    return true;
}

bool CastAutoShotAction::isUseful()
{
    if (botAI->IsInVehicle() && !botAI->IsInVehicle(false, false, true))
        return false;

    Unit* target = AI_VALUE(Unit*, "current target");
    if (!target)
        return false;

    // Already repeating on this target: Unit::UpdateAutoRepeatSpell fires the next shot. Casting
    // again would restart the repeat instead of letting it run (the toggle a player clicks off).
    if (Spell* repeat = bot->GetCurrentSpell(CURRENT_AUTOREPEAT_SPELL))
        if (repeat->m_targets.GetUnitTargetGUID() == target->GetGUID())
            return false;

    return true;
}

bool CastAutoShotAction::isPossible()
{
    if (botAI->IsInVehicle() && !botAI->IsInVehicle(false, false, true))
        return false;

    Unit* target = GetTarget();
    if (!target || !target->IsInWorld() || target->GetMapId() != bot->GetMapId())
        return false;

    // Spell::CheckCast owns ammo, range, aspect and dead-target refusals; the one thing it cannot
    // see is the bot's lack of a spellbook row, so gate only on the ranged weapon here.
    return bot->GetWeaponForAttack(RANGED_ATTACK, true) != nullptr;
}

bool KiteOutOfDeadZoneAction::Execute(Event /*event*/)
{
    Unit* target = AI_VALUE(Unit*, "current target");
    if (!target)
        return false;

    return MoveAway(target, 12.0f, true);
}

bool CastDisengageAction::Execute(Event event)
{
    Unit* target = AI_VALUE(Unit*, "current target");
    if (!target)
        return false;

    // can cast spell check passed in isUseful()
    bot->SetOrientation(bot->GetAbsoluteAngle(target));
    return CastSpellAction::Execute(event);
}

bool CastDisengageAction::isUseful()
{
    return !botAI->HasStrategy("trap weave", BOT_STATE_COMBAT);
}

Value<Unit*>* CastScareBeastCcAction::GetTargetValue()
{
    return context->GetValue<Unit*>("cc target", "scare beast");
}

bool CastScareBeastCcAction::Execute(Event /*event*/)
{
    return botAI->CastSpell("scare beast", GetTarget());
}

bool CastWingClipAction::isUseful()
{
    return CastSpellAction::isUseful() && !botAI->HasAura(spell, GetTarget());
}

std::vector<NextAction> CastWingClipAction::getPrerequisites()
{
    return {};
}
