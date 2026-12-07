/*
 * This file is part of the mod-playerbots module for AzerothCore. See AUTHORS file for Copyright
 * information; released under GNU GPL v2 license, redistribute/modify under version 2 of the License,
 * or (at your option) any later version.
 */

#include "PaladinTriggers.h"
#include "GenericBuffUtils.h"
#include "PaladinHelper.h"
#include "Playerbots.h"

HolyShieldTrigger::HolyShieldTrigger(PlayerbotAI* botAI)
    : BuffTrigger(botAI, "holy shield", 1, false, false, ai::paladin::HOLY_SHIELD_REFRESH_MS)
{
}

bool SealTrigger::IsActive()
{
    Unit* target = GetTarget();
    // Classic 1.60 seals: Vengeance / Corruption do not exist here, Fury (tank) and the Crusader do.
    return !botAI->HasAura("seal of justice", target) && !botAI->HasAura("seal of command", target) &&
           !botAI->HasAura("seal of fury", target) && !botAI->HasAura("seal of the crusader", target) &&
           !botAI->HasAura("seal of righteousness", target) && !botAI->HasAura("seal of light", target) &&
           (!botAI->HasAura("seal of wisdom", target) || AI_VALUE2(uint8, "mana", "self target") > 70);
}

bool DivineShieldLowHealthTrigger::IsActive()
{
    return botAI->HasAura("divine shield", bot) && AI_VALUE2(uint8, "health", "self target") < 80;
}

Unit* HandOfFreedomOnPartyTrigger::GetTarget()
{
    bool const selfImpaired = botAI->IsMovementImpaired(bot);
    bool const hasSelfHand = selfImpaired && ai::paladin::HasAnyPaladinHandFromCaster(bot, bot);

    if (!bot->GetGroup())
    {
        if (selfImpaired && !hasSelfHand)
            return bot;

        return nullptr;
    }

    if (selfImpaired && !hasSelfHand)
        return bot;

    return Trigger::GetTarget();
}

bool HandOfFreedomOnPartyTrigger::IsActive()
{
    Unit* target = GetTarget();
    if (!target)
        return false;

    if (target != bot &&
        bot->GetExactDist2dSq(target->GetPositionX(), target->GetPositionY()) > 30.0f * 30.0f)
        return false;

    if (!botAI->CanCastSpell("blessing of freedom", target))
        return false;

    return !ai::paladin::HasAnyPaladinHandFromCaster(target, bot) && botAI->IsMovementImpaired(target);
}

bool NotSensingUndeadTrigger::IsActive()
{
    return !botAI->HasAura("sense undead", bot);
}

bool UndeadDemonTargetTrigger::IsActive()
{
    Unit* target = GetTarget();
    if (!target || !target->IsAlive() || !target->IsInWorld())
        return false;

    uint32 const type = target->GetCreatureType();
    return type == CREATURE_TYPE_UNDEAD || type == CREATURE_TYPE_DEMON;
}

Value<Unit*>* BlessingOnPartyTrigger::GetTargetValue()
{
    // "already blessed" covers both the normal and the greater variant: a character holds only one
    // blessing, so the pair must be treated as the same slot.
    std::string const qualifier = spell + ",greater " + spell;
    return context->GetValue<Unit*>("party member without blessing", qualifier);
}

bool BlessingOnPartyTrigger::IsActive()
{
    // A low level bot that has not trained this blessing yet must stay quiet: otherwise the action
    // runs, finds no spell id and logs an IMPOSSIBLE every buff cycle (live log 2026-12-02: level 3
    // paladin spamming "blessing of might on party - IMPOSSIBLE"). The party value already ignores
    // blessings we cannot cast, the spell id check is what keeps the trigger from firing at all.
    if (!context->GetValue<uint32>("spell id", spell)->Get())
        return false;

    return BuffOnPartyTrigger::IsActive();
}
