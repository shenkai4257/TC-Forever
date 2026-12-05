/*
 * This file is part of the mod-playerbots module for AzerothCore. See AUTHORS file for Copyright
 * information; released under GNU GPL v2 license, redistribute/modify under version 2 of the License,
 * or (at your option) any later version.
 */

#include "FoodActions.h"
#include "Event.h"
#include "Playerbots.h"
#include <algorithm>

namespace
{

bool IsFullMana(Player* bot)
{
    return bot->GetPower(POWER_MANA) >= bot->GetMaxPower(POWER_MANA);
}

uint32 StartFoodCheatRecovery(PlayerbotAI* botAI, Player* bot)
{
    bot->ClearUnitState(UNIT_STATE_CHASE);
    bot->ClearUnitState(UNIT_STATE_FOLLOW);

    if (bot->isMoving())
        bot->StopMoving();

    bot->SetStandState(UNIT_STAND_STATE_SIT);
    bot->CastStop();

    // Hold the decision engine for exactly the missing fraction: PlayerbotAI::UpdateFoodRecovery
    // refills both pools at 5% of their max per second (the tooltip rate) and releases the hold
    // when they are full. The rank food/drink spells carry no working effect rows on the 1.60
    // client, so without the driven refill the bot only got its natural resting regen - the
    // "recovery crawls" complaint.
    uint32 const holdMs = botAI->ComputeRecoveryHoldMs();
    botAI->BeginRecovery(holdMs);
    return holdMs;
}

bool IsDisallowedFoodState(Player* bot)
{
    if (bot->HasUnitState(UNIT_STATE_LOST_CONTROL))
        return true;

    if (bot->GetClass() == CLASS_DRUID)
    {
        ShapeshiftForm form = bot->GetShapeshiftForm();
        return form == FORM_TRAVEL_FORM || form == FORM_AQUATIC_FORM || form == FORM_FLIGHT_FORM || form == FORM_FLIGHT_FORM_EPIC ||
               form == FORM_BEAR_FORM || form == FORM_DIRE_BEAR_FORM || form == FORM_CAT_FORM;
    }

    return bot->GetClass() == CLASS_PRIEST && bot->GetShapeshiftForm() == FORM_SPIRIT_OF_REDEMPTION;
}

// The recovery is a group convenience, not a reason to fall behind: when the master is farther
// than the abort distance, follow must win and the bot must not sit at all. Without this check the
// food action started a recovery every tick while the master was out of range, UpdateFoodRecovery
// aborted it on the same tick (master-far) and released the hold, and the two loops produced a
// SIT -> STAND -> SIT flap for as long as the master stayed away.
bool MasterTooFarForRecovery(PlayerbotAI* botAI, Player* bot)
{
    Player* master = botAI->GetMaster();
    if (!master || master->GetMapId() != bot->GetMapId())
        return false;

    return master->GetExactDist2d(bot) > PlayerbotAI::RECOVERY_ABORT_MASTER_DISTANCE;
}
} // end anonymous namespace

bool DrinkAction::Execute(Event event)
{
    if (IsDisallowedFoodState(bot) || bot->IsInCombat())
        return false;

    if (MasterTooFarForRecovery(botAI, bot))
        return false;

    if (botAI->HasCheat(BotCheatMask::food))
    {
        // Already drinking: keep the seat and re-derive the hold tail from the remaining missing
        // fraction. Only while the recovery is actually running - after an interruption (combat,
        // the master walking off) the hold must stay released so follow can take over.
        if (botAI->IsInFoodRecovery())
        {
            if (!bot->isMoving() && !bot->IsSitState())
                bot->SetStandState(UNIT_STAND_STATE_SIT);
            SetDuration(botAI->ComputeRecoveryHoldMs());
            return true;
        }

        if (bot->isMoving())
            return false;   // the drink would only cancel

        SetDuration(StartFoodCheatRecovery(botAI, bot));
        return true;
    }

    // Real food / drink from the inventory: same treatment as the cheat supply - sit down, hold
    // the engine and refill at the tooltip rate (these 1.12 rank spells have no working effect
    // rows on the 1.60 client either, so without the driven refill the item is an icon only).
    bool const used = UseItemAction::Execute(event);
    if (used)
    {
        bot->SetStandState(UNIT_STAND_STATE_SIT);
        uint32 const holdMs = botAI->ComputeRecoveryHoldMs();
        botAI->BeginRecovery(holdMs);
        SetDuration(holdMs);
    }
    return used;
}

bool DrinkAction::isUseful()
{
    if (!bot->GetMaxPower(POWER_MANA)) // no mana pool to refill
        return false;

    return !IsFullMana(bot) || (botAI->HasCheat(BotCheatMask::food) && !bot->IsFullHealth());
}

bool DrinkAction::isPossible()
{
    if (bot->IsInCombat() || bot->IsMounted() || IsDisallowedFoodState(bot))
        return false;

    return botAI->HasCheat(BotCheatMask::food) || UseItemAction::isPossible();
}

bool EatAction::Execute(Event event)
{
    if (IsDisallowedFoodState(bot) || bot->IsInCombat())
        return false;

    if (MasterTooFarForRecovery(botAI, bot))
        return false;

    if (botAI->HasCheat(BotCheatMask::food))
    {
        // Already eating: keep the seat and re-derive the hold tail (see DrinkAction::Execute).
        if (botAI->IsInFoodRecovery())
        {
            if (!bot->isMoving() && !bot->IsSitState())
                bot->SetStandState(UNIT_STAND_STATE_SIT);
            SetDuration(botAI->ComputeRecoveryHoldMs());
            return true;
        }

        if (bot->isMoving())
            return false;   // the food would only cancel

        SetDuration(StartFoodCheatRecovery(botAI, bot));
        return true;
    }

    // Real food / drink from the inventory (see DrinkAction::Execute).
    bool const used = UseItemAction::Execute(event);
    if (used)
    {
        bot->SetStandState(UNIT_STAND_STATE_SIT);
        uint32 const holdMs = botAI->ComputeRecoveryHoldMs();
        botAI->BeginRecovery(holdMs);
        SetDuration(holdMs);
    }
    return used;
}

bool EatAction::isUseful()
{
    return !bot->IsFullHealth() || (botAI->HasCheat(BotCheatMask::food) && !IsFullMana(bot));
}

bool EatAction::isPossible()
{
    if (bot->IsInCombat() || bot->IsMounted() || IsDisallowedFoodState(bot))
        return false;

    return botAI->HasCheat(BotCheatMask::food) || UseItemAction::isPossible();
}
