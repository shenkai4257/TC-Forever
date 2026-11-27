/*
 * This file is part of the mod-playerbots module for AzerothCore. See AUTHORS file for Copyright
 * information; released under GNU GPL v2 license, redistribute/modify under version 2 of the License,
 * or (at your option) any later version.
 */

#include "DruidPullStrategy.h"
#include "PlayerbotAI.h"
#include "Playerbots.h"

std::string DruidPullStrategy::GetPullActionName() const
{
    std::string const pullActionName = PullStrategy::GetPullActionName();
    // 1.60 has a single "faerie fire" spell (770), so the feral pull action casts it too; only
    // the action key keeps the "(feral)" suffix.
    std::string const actionName =
        botAI->HasSpell("faerie fire") &&
            (botAI->HasStrategy("bear", BOT_STATE_COMBAT) || botAI->HasStrategy("cat", BOT_STATE_COMBAT))
            ? "faerie fire (feral)" : pullActionName;

    Unit* target = GetTarget();
    if (!target)
        return actionName;

    if (!botAI->CanCastSpell(actionName, target) && botAI->CanCastSpell("growl", target))
        return "growl";

    return actionName;
}

std::string DruidPullStrategy::GetPreActionName() const
{
    // Faerie Fire is a ranged pull, so no "reach target"-style pre-action is needed. The feral
    // action key carries the "(feral)" suffix (see GetPullActionName).
    std::string const pullActionName = GetPullActionName();
    if (pullActionName == "faerie fire" || pullActionName == "faerie fire (feral)")
        return "";

    return PullStrategy::GetPreActionName();
}
