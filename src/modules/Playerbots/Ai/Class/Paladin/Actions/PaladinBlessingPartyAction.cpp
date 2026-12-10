/*
 * This file is part of the mod-playerbots module for AzerothCore. See AUTHORS file for Copyright
 * information; released under GNU GPL v2 license, redistribute/modify under version 2 of the License,
 * or (at your option) any later version.
 */

#include "PaladinBlessingPartyAction.h"
#include "Group.h"
#include "PaladinBlessingRegistry.h"
#include "Playerbots.h"
#include "SharedDefines.h"
#include "SpellInfo.h"
#include "SpellMgr.h"
#include <optional>

namespace
{
    // Reagent consumed by every Greater Blessing.
    constexpr uint32 SYMBOL_OF_KINGS = 21177;

    std::optional<ai::blessing::BaseBlessingCategory> BlessingCategoryByName(std::string const& name)
    {
        if (name == "blessing of might")
            return ai::blessing::BASE_MIGHT;
        if (name == "blessing of wisdom")
            return ai::blessing::BASE_WISDOM;
        if (name == "blessing of kings")
            return ai::blessing::BASE_KINGS;
        return std::nullopt;
    }

    // A Greater Blessing whose SpellInfo carries no effect would spend the reagent and apply
    // nothing (the 1.60 client data gap behind the 2026-12-02 report). The current data is
    // complete, but keep the guard so a future data regression falls back to the normal blessing
    // instead of silently wasting Symbols of Kings.
    bool GreaterBlessingHasEffect(uint32 spellId)
    {
        SpellInfo const* info = sSpellMgr->GetSpellInfo(spellId, DIFFICULTY_NONE);
        if (!info)
            return false;

        for (SpellEffectInfo const& effect : info->GetEffects())
            if (effect.Effect != SPELL_EFFECT_NONE)
                return true;

        return false;
    }
}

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

    // In a raid upgrade the normal blessing to the Greater one: one cast covers every member of
    // the target's class, which is the same per-paladin assignment this strategy already plans.
    // Needs the reagent (one Symbol of Kings per cast), a known Greater rank and a live
    // server-side effect; otherwise keep the normal blessing.
    Player* bot = botAI->GetBot();
    if (Group* group = bot->GetGroup(); group && group->isRaidGroup())
    {
        if (std::optional<ai::blessing::BaseBlessingCategory> category = BlessingCategoryByName(spell))
        {
            if (std::optional<uint32> greaterId = ai::blessing::HighestKnownBlessingRank(bot, *category, true);
                greaterId && bot->HasItemCount(SYMBOL_OF_KINGS, 1) && GreaterBlessingHasEffect(*greaterId)
                && botAI->CastSpell(*greaterId, target))
                return true;
        }
    }

    return botAI->CastSpell(spell, target);
}
