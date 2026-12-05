/*
 * This file is part of the mod-playerbots module for AzerothCore. See AUTHORS file for Copyright
 * information; released under GNU GPL v2 license, redistribute/modify under version 2 of the License,
 * or (at your option) any later version.
 */

#include "ImbueAction.h"
#include "Event.h"
#include "Playerbots.h"

namespace
{
// Graccu's Mince Meat Fruitcake: the flat food aura; like real food and drink auras it marks the
// bot as seated for recovery.
constexpr uint32 SPELL_GRACCUS_MINCE_MEAT_FRUITCAKE = 25990;

// A bot that sat down to eat or drink must not be stood up for an unrelated weapon enchantment:
// standing ends the recovery. The "often" apply stone / oil / poison triggers fired about every ten
// seconds and stood the bot up mid-recovery, so the seat never held.
bool IsSeatedForRecovery(Player* bot)
{
    return bot->IsSitState() &&
           (bot->HasAura(SPELL_GRACCUS_MINCE_MEAT_FRUITCAKE) || bot->HasAuraType(SPELL_AURA_MOD_REGEN) ||
            bot->HasAuraType(SPELL_AURA_MOD_POWER_REGEN));
}
} // namespace

ImbueWithPoisonAction::ImbueWithPoisonAction(PlayerbotAI* botAI) : Action(botAI, "apply poison") {}

bool ImbueWithPoisonAction::Execute(Event /*event*/)
{
    if (bot->IsInCombat())
        return false;

    // remove stealth
    if (bot->HasAura(SPELL_AURA_MOD_STEALTH))
        bot->RemoveAurasByType(SPELL_AURA_MOD_STEALTH);

    static const std::vector<uint32_t> prioritizedInstantPoisons = {
        INSTANT_POISON_VI, INSTANT_POISON_V, INSTANT_POISON_IV,
        INSTANT_POISON_III, INSTANT_POISON_II, INSTANT_POISON
    };

    static const std::vector<uint32_t> prioritizedDeadlyPoisons = {
        DEADLY_POISON_V, DEADLY_POISON_IV,
        DEADLY_POISON_III, DEADLY_POISON_II, DEADLY_POISON
    };

    // Check if we have any deadly or instant poisons
    Item* deadlyPoison = nullptr;
    for (auto id : prioritizedDeadlyPoisons)
    {
        deadlyPoison = botAI->FindConsumable(id);
        if (deadlyPoison) break;
    }

    Item* instantPoison = nullptr;
    for (auto id : prioritizedInstantPoisons)
    {
        instantPoison = botAI->FindConsumable(id);
        if (instantPoison) break;
    }

    if (!deadlyPoison && !instantPoison)
        return false;   // nothing to apply, never stand up for an empty search

    // Pick the poison for each hand first; only stand up when something is actually applied.
    Item* mainPoison = nullptr;
    Item* weapon = bot->GetItemByPos(INVENTORY_SLOT_BAG_0, EQUIPMENT_SLOT_MAINHAND);
    if (weapon && weapon->GetEnchantmentId(TEMP_ENCHANTMENT_SLOT) == 0)
        mainPoison = (instantPoison && deadlyPoison) ? instantPoison : (deadlyPoison ? deadlyPoison : instantPoison);

    Item* offPoison = nullptr;
    weapon = bot->GetItemByPos(INVENTORY_SLOT_BAG_0, EQUIPMENT_SLOT_OFFHAND);
    if (weapon && weapon->GetEnchantmentId(TEMP_ENCHANTMENT_SLOT) == 0)
        offPoison = (deadlyPoison && instantPoison) ? deadlyPoison : (instantPoison ? instantPoison : deadlyPoison);

    if (!mainPoison && !offPoison)
        return false;   // weapons already enchanted (or no weapon), don't disturb the bot

    if (IsSeatedForRecovery(bot) || botAI->IsInFoodRecovery())
        return false;   // let the food / drink tick out first (the recovery hold counts even when
                        // the aura visual is missing)

    // A seated bot (resting with its master) must not be pulled to its feet by a cosmetic weapon
    // enchant: the per-tick master-sit sync sat it back down immediately, so the group visibly
    // bounced up/down. Defer the imbue until the bot is standing on its own.
    if (bot->IsSitState())
        return false;

    if (bot->GetStandState() != UNIT_STAND_STATE_STAND)
        bot->SetStandState(UNIT_STAND_STATE_STAND);

    if (mainPoison)
        botAI->ImbueItem(mainPoison, EQUIPMENT_SLOT_MAINHAND);
    if (offPoison)
        botAI->ImbueItem(offPoison, EQUIPMENT_SLOT_OFFHAND);
    botAI->SetNextCheckDelay(5);
    return true;
}

// Search and apply stone to weapons
ImbueWithStoneAction::ImbueWithStoneAction(PlayerbotAI* botAI) : Action(botAI, "apply stone") {}

bool ImbueWithStoneAction::Execute(Event /*event*/)
{
    if (bot->IsInCombat())
        return false;

    // remove stealth
    if (bot->HasAura(SPELL_AURA_MOD_STEALTH))
        bot->RemoveAurasByType(SPELL_AURA_MOD_STEALTH);

    // Find the stones first, without touching the stand state: an empty search must not stand the
    // bot up (the "often" trigger stood bots up every ~10 s with no stone at all).
    Item* mainStone = nullptr;
    Item* weapon = bot->GetItemByPos(INVENTORY_SLOT_BAG_0, EQUIPMENT_SLOT_MAINHAND);
    if (weapon && weapon->GetEnchantmentId(TEMP_ENCHANTMENT_SLOT) == 0)
        mainStone = botAI->FindStoneFor(weapon);

    Item* offStone = nullptr;
    weapon = bot->GetItemByPos(INVENTORY_SLOT_BAG_0, EQUIPMENT_SLOT_OFFHAND);
    if (weapon && weapon->GetEnchantmentId(TEMP_ENCHANTMENT_SLOT) == 0)
        offStone = botAI->FindStoneFor(weapon);

    if (!mainStone && !offStone)
        return false;   // nothing to apply

    if (IsSeatedForRecovery(bot) || botAI->IsInFoodRecovery())
        return false;   // let the food / drink tick out first

    // Defer a cosmetic weapon enchant while seated (see ImbueWithPoisonAction::Execute).
    if (bot->IsSitState())
        return false;

    if (bot->GetStandState() != UNIT_STAND_STATE_STAND)
        bot->SetStandState(UNIT_STAND_STATE_STAND);

    if (mainStone)
        botAI->ImbueItem(mainStone, EQUIPMENT_SLOT_MAINHAND);
    if (offStone)
        botAI->ImbueItem(offStone, EQUIPMENT_SLOT_OFFHAND);
    botAI->SetNextCheckDelay(5);
    return true;
}

// Search and apply oil to weapons
ImbueWithOilAction::ImbueWithOilAction(PlayerbotAI* botAI) : Action(botAI, "apply oil") {}

bool ImbueWithOilAction::Execute(Event /*event*/)
{
    if (bot->IsInCombat())
        return false;

    // remove stealth
    if (bot->HasAura(SPELL_AURA_MOD_STEALTH))
        bot->RemoveAurasByType(SPELL_AURA_MOD_STEALTH);

    // Find the oil first, without touching the stand state: an empty search must not stand the bot
    // up (same report as the stone path above).
    Item* oil = nullptr;
    Item* weapon = bot->GetItemByPos(INVENTORY_SLOT_BAG_0, EQUIPMENT_SLOT_MAINHAND);
    if (weapon && weapon->GetEnchantmentId(TEMP_ENCHANTMENT_SLOT) == 0)
        oil = botAI->FindOilFor(weapon);

    if (!oil)
        return false;   // nothing to apply

    if (IsSeatedForRecovery(bot) || botAI->IsInFoodRecovery())
        return false;   // let the food / drink tick out first

    // Defer a cosmetic weapon enchant while seated (see ImbueWithPoisonAction::Execute).
    if (bot->IsSitState())
        return false;

    if (bot->GetStandState() != UNIT_STAND_STATE_STAND)
        bot->SetStandState(UNIT_STAND_STATE_STAND);

    botAI->ImbueItem(oil, EQUIPMENT_SLOT_MAINHAND);
    botAI->SetNextCheckDelay(5);
    return true;
}

static const uint32 uPrioritizedHealingItemIds[19] = {
    HEALTHSTONE,
    FEL_REGENERATION_POTION,
    SUPER_HEALING_POTION,
    CRYSTAL_HEALING_POTION,
    MAJOR_DREAMLESS_SLEEP_POTION,
    VOLATILE_HEALING_POTION,
    MAJOR_HEALING_POTION,
    WHIPPER_ROOT_TUBER,
    NIGHT_DRAGON_BREATH,
    LIMITED_INVULNERABILITY_POTION,
    GREATER_DREAMLESS_SLEEP_POTION,
    SUPERIOR_HEALING_POTION,
    CRYSTAL_RESTORE,
    DREAMLESS_SLEEP_POTION,
    GREATER_HEALING_POTION,
    HEALING_POTION,
    LESSER_HEALING_POTION,
    DISCOLORED_HEALING_POTION,
    MINOR_HEALING_POTION,
};

TryEmergencyAction::TryEmergencyAction(PlayerbotAI* botAI) : Action(botAI, "try emergency") {}

bool TryEmergencyAction::Execute(Event /*event*/)
{
    // Do not use consumable if bot can heal self
    if ((PlayerbotAI::IsHeal(bot)) && (bot->GetPowerPct(POWER_MANA) > 20))
        return false;

    // If bot does not have aggro: use bandage instead of potion/stone/crystal
    if ((!AI_VALUE(uint8, "my attacker count")) && !bot->HasAura(11196))  // Recently bandaged
    {
        if (Item* bandage = botAI->FindBandage())
        {
            botAI->ImbueItem(bandage, bot);
            botAI->SetNextCheckDelay(8);
        }
    }

    // Else loop over the list of health consumable to pick one
    for (uint8 i = 0; i < std::size(uPrioritizedHealingItemIds); ++i)
    {
        if (Item* healthItem = botAI->FindConsumable(uPrioritizedHealingItemIds[i]))
        {
            botAI->ImbueItem(healthItem);
        }
    }

    return true;
}
