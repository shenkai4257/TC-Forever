/*
 * This file is part of the mod-playerbots module for AzerothCore. See AUTHORS file for Copyright
 * information; released under GNU GPL v2 license, redistribute/modify under version 2 of the License,
 * or (at your option) any later version.
 */

#include "RoguePvPStrategy.h"
#include "Playerbots.h"
#include "PvpCombatMultiplier.h"

void RoguePvPStrategy::InitTriggers(std::vector<TriggerNode*>& triggers)
{
    // Survival resources first: trinket/racial out of a stun or sap beats any damage button.
    triggers.push_back(new TriggerNode("pvp trinket ready", { NextAction("use trinket", ACTION_EMERGENCY + 20.0f) }));
    triggers.push_back(new TriggerNode("pvp self movement impaired", {
        NextAction("sprint", ACTION_HIGH + 8.0f),
        NextAction("vanish", ACTION_HIGH + 7.0f),
    }));
    triggers.push_back(new TriggerNode("pvp interrupt window", { NextAction("kick", ACTION_INTERRUPT + 10.0f) }));

    // Opener: sap an out-of-combat target, cheap shot one already in combat. The action list order
    // lets the engine fall through when one of them is not possible (e.g. sap in combat).
    triggers.push_back(new TriggerNode("pvp rogue opener", {
        NextAction("sap", ACTION_HIGH + 20.0f),
        NextAction("cheap shot", ACTION_HIGH + 19.0f),
        NextAction("ambush", ACTION_HIGH + 18.0f),
    }));

    // STUN and KIDNEY_SHOT are separate DR groups; the kidney trigger checks its own group.
    triggers.push_back(new TriggerNode("pvp rogue kidney", { NextAction("kidney shot", ACTION_HIGH + 15.0f) }));

    // Blind has no DR. Use it as the reset after the stun/kidney chain has been spent.
    triggers.push_back(new TriggerNode("pvp rogue blind", { NextAction("blind", ACTION_HIGH + 14.0f) }));

    triggers.push_back(new TriggerNode("pvp rogue preparation", { NextAction("preparation", ACTION_HIGH + 5.0f) }));
    triggers.push_back(new TriggerNode("pvp rogue vanish", { NextAction("vanish", ACTION_EMERGENCY + 5.0f) }));
    triggers.push_back(new TriggerNode("low health", { NextAction("evasion", ACTION_EMERGENCY + 4.0f) }));
}

void RoguePvPStrategy::InitMultipliers(std::vector<Multiplier*>& multipliers)
{
    multipliers.push_back(new PvpCombatMultiplier(botAI));
}
