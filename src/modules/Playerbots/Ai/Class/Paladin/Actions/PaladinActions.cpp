/*
 * This file is part of the mod-playerbots module for AzerothCore. See AUTHORS file for Copyright
 * information; released under GNU GPL v2 license, redistribute/modify under version 2 of the License,
 * or (at your option) any later version.
 */

#include "PaladinActions.h"
#include "AiFactory.h"
#include "Event.h"
#include "Item.h"
#include "PaladinHelper.h"
#include "Pet.h"
#include "Playerbots.h"
#include "SharedDefines.h"
#include "SpellAuras.h"

CastHolyShieldAction::CastHolyShieldAction(PlayerbotAI* botAI)
    : CastBuffSpellAction(botAI, "holy shield", false, ai::paladin::HOLY_SHIELD_REFRESH_MS)
{
}

bool CastSealSpellAction::isUseful()
{
    return AI_VALUE2(bool, "combat", "self target");
}

bool CastJudgementOfTheCrusaderAction::Execute(Event /*event*/)
{
    // Seal of the Crusader first; Judgement (20271) then applies Judgement of the Crusader, which
    // increases the holy damage the target takes. Judgement does not consume the seal in this build.
    if (!botAI->HasAura("seal of the crusader", bot))
        return botAI->CastSpell("seal of the crusader", bot);

    return botAI->CastSpell("judgement", GetTarget());
}

bool CastJudgementOfTheCrusaderAction::isUseful()
{
    Unit* target = GetTarget();
    if (!target || !target->IsAlive() || !target->IsInWorld())
        return false;

    if (!bot->IsInCombat() || !bot->IsWithinDistInMap(target, 10.0f))
        return false;

    // Client guide: only worth the seal swap if the target lives a while.
    Creature* creature = target->ToCreature();
    if (!(creature && creature->IsElite()) && target->GetHealthPct() < 50.0f)
        return false;

    if (botAI->HasAura("judgement of the crusader", target))
        return false;

    // The judgement has to be ready before the dance starts (or continues), so the crusader seal
    // never replaces the damage seal for a judgement that cannot follow.
    return botAI->CanCastSpell("judgement", target);
}

bool CastDamageSealAction::Execute(Event /*event*/)
{
    uint8 const mana = AI_VALUE2(uint8, "mana", "self target");
    bool const wearingCommand = botAI->GetAura("seal of command", bot) != nullptr;
    bool const wearingRighteousness = botAI->GetAura("seal of righteousness", bot) != nullptr;
    bool const wearingWisdom = botAI->GetAura("seal of wisdom", bot) != nullptr;

    // Mana management (user spec): below 15% fall back to Seal of Wisdom, resume the dance at 80%.
    if (wearingWisdom)
    {
        if (mana < 80)
            return false;

        if (botAI->CastSpell("seal of command", bot))
            return true;

        return botAI->CastSpell("seal of righteousness", bot);
    }

    if (mana < 15)
        return botAI->CastSpell("seal of wisdom", bot);

    // Retribution seal dance (user spec, matches the Unsealed Wrath talent 1310735): Command is the
    // primary seal; at 3 stored Echo stacks switch to Righteousness, whose first melee hit consumes
    // them, then switch straight back to Command.
    if (wearingCommand)
    {
        Aura* echo = botAI->GetAura("echo of command", bot);
        if (echo && echo->GetStackAmount() >= 3)
            return botAI->CastSpell("seal of righteousness", bot);

        return false;
    }

    if (wearingRighteousness)
    {
        if (!botAI->CanCastSpell("seal of command", bot))
            return false;

        // Stored Command echoes still on the paladin: the next swing under Righteousness consumes them.
        if (botAI->GetAura("echo of command", bot))
            return false;

        return botAI->CastSpell("seal of command", bot);
    }

    // No damage seal yet: Command when the retribution talent is known, else Righteousness.
    if (botAI->CastSpell("seal of command", bot))
        return true;

    return botAI->CastSpell("seal of righteousness", bot);
}

bool CastDamageSealAction::isUseful()
{
    uint8 const mana = AI_VALUE2(uint8, "mana", "self target");
    bool const wearingCommand = botAI->GetAura("seal of command", bot) != nullptr;
    bool const wearingRighteousness = botAI->GetAura("seal of righteousness", bot) != nullptr;
    bool const wearingWisdom = botAI->GetAura("seal of wisdom", bot) != nullptr;

    if (wearingWisdom)
        return mana >= 80 && (botAI->CanCastSpell("seal of command", bot) ||
                              botAI->CanCastSpell("seal of righteousness", bot));

    if (mana < 15)
        return botAI->CanCastSpell("seal of wisdom", bot);

    if (!wearingCommand && !wearingRighteousness)
        return true;

    if (wearingCommand)
    {
        Aura* echo = botAI->GetAura("echo of command", bot);
        return echo && echo->GetStackAmount() >= 3 && botAI->CanCastSpell("seal of righteousness", bot);
    }

    // Wearing Righteousness: back to Command as soon as the stored echoes were consumed.
    if (!botAI->CanCastSpell("seal of command", bot))
        return false;

    return botAI->GetAura("echo of command", bot) == nullptr;
}

Value<Unit*>* CastTurnUndeadAction::GetTargetValue()
{
    return context->GetValue<Unit*>("cc target", getName());
}

Unit* CastHandOfFreedomOnPartyAction::GetTarget()
{
    bool const selfImpaired = botAI->IsMovementImpaired(bot);
    bool const hasSelfHand =
        selfImpaired && ai::paladin::HasAnyPaladinHandFromCaster(bot, bot);

    if (!bot->GetGroup())
    {
        if (selfImpaired && !hasSelfHand)
            return bot;

        return nullptr;
    }

    if (selfImpaired && !hasSelfHand)
        return bot;

    return CastBuffSpellAction::GetTarget();
}

Value<Unit*>* CastHandOfFreedomOnPartyAction::GetTargetValue()
{
    return context->GetValue<Unit*>("party member snared target");
}

bool CastHandOfFreedomOnPartyAction::isUseful()
{
    Unit* target = GetTarget();
    if (!target)
        return false;

    return CastBuffSpellAction::isUseful() &&
           !ai::paladin::HasAnyPaladinHandFromCaster(target, bot);
}

bool CastDivineSacrificeAction::isUseful()
{
    return GetTarget() && (GetTarget() != nullptr) && CastSpellAction::isUseful() &&
           !botAI->HasAura("divine guardian", GetTarget(), false, false, -1, true);
}

bool CastCancelDivineSacrificeAction::Execute(Event /*event*/)
{
    botAI->RemoveAura("divine sacrifice");
    return true;
}

bool CastCancelDivineSacrificeAction::isUseful()
{
    return botAI->HasAura("divine sacrifice", GetTarget(), false, true, -1, true);
}
