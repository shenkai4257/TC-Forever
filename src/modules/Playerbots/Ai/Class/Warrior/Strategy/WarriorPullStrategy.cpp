/*
 * This file is part of the mod-playerbots module for AzerothCore. See AUTHORS file for Copyright
 * information; released under GNU GPL v2 license, redistribute/modify under version 2 of the License,
 * or (at your option) any later version.
 */

#include "WarriorPullStrategy.h"
#include "AiFactory.h"
#include "PlayerbotAI.h"

std::string WarriorPullStrategy::GetPullActionName() const
{
    // A protection tank opens with Charge, not a ranged pull: "tank charge" runs the stance dance
    // (Battle Stance -> Charge -> Defensive Stance) and needs no ranged weapon. Charge's own
    // 8-25 yd window still applies - closer targets simply fail the cast and the group walks in.
    // Other warrior specs keep the generic ranged pull.
    if (botAI && botAI->GetBot() &&
        AiFactory::GetPlayerSpecTab(botAI->GetBot()) == WARRIOR_TAB_PROTECTION)
        return "tank charge";

    return PullStrategy::GetPullActionName();
}
