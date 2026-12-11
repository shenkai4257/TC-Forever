/*
 * This file is part of the mod-playerbots module for AzerothCore. See AUTHORS file for Copyright
 * information; released under GNU GPL v2 license, redistribute/modify under version 2 of the License,
 * or (at your option) any later version.
 */

#include "MagePvPStrategy.h"
#include "Playerbots.h"
#include "PvpCombatMultiplier.h"

void MagePvPStrategy::InitTriggers(std::vector<TriggerNode*>& triggers)
{
    triggers.push_back(new TriggerNode("pvp trinket ready", { NextAction("use trinket", ACTION_EMERGENCY + 20.0f) }));

    // Blink is the escape after a root/snare; frost nova buys the second of distance it needs.
    triggers.push_back(new TriggerNode("pvp self movement impaired", {
        NextAction("blink back", ACTION_EMERGENCY + 12.0f),
        NextAction("frost nova", ACTION_EMERGENCY + 11.0f),
    }));

    triggers.push_back(new TriggerNode("pvp interrupt window", { NextAction("counterspell", ACTION_INTERRUPT + 10.0f) }));

    // Keep a melee off at arm's length.
    triggers.push_back(new TriggerNode("pvp target in melee", { NextAction("frost nova", ACTION_HIGH + 12.0f) }));

    // Ice Lance is the shatter payoff; the frost rotation already knows how to cast it, this just
    // gives it PvP priority once the target is frozen.
    triggers.push_back(new TriggerNode("pvp target frozen", { NextAction("ice lance", ACTION_HIGH + 10.0f) }));

    // Anti-stealth: Arcane Explosion is instant and does not need a target in front.
    triggers.push_back(new TriggerNode("pvp target stealthed", {
        NextAction("arcane explosion", ACTION_HIGH + 9.0f),
        NextAction("blizzard", ACTION_HIGH + 8.0f),
    }));

    triggers.push_back(new TriggerNode("pvp mage polymorph", { NextAction("polymorph", ACTION_HIGH + 15.0f) }));
    triggers.push_back(new TriggerNode("pvp mage ice block", { NextAction("ice block", ACTION_EMERGENCY + 18.0f) }));
    triggers.push_back(new TriggerNode("pvp mage cold snap", { NextAction("cold snap", ACTION_HIGH + 6.0f) }));
    triggers.push_back(new TriggerNode("pvp mage shield", { NextAction("ice barrier", ACTION_HIGH + 5.0f) }));

    triggers.push_back(new TriggerNode("low health", { NextAction("mana shield", ACTION_EMERGENCY + 3.0f) }));
    triggers.push_back(new TriggerNode("low mana", { NextAction("evocation", ACTION_HIGH + 2.0f) }));
}

void MagePvPStrategy::InitMultipliers(std::vector<Multiplier*>& multipliers)
{
    multipliers.push_back(new PvpCombatMultiplier(botAI));
}
