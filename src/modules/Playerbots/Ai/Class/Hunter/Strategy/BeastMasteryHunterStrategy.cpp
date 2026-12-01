/*
 * This file is part of the mod-playerbots module for AzerothCore. See AUTHORS file for Copyright
 * information; released under GNU GPL v2 license, redistribute/modify under version 2 of the License,
 * or (at your option) any later version.
 */

#include "BeastMasteryHunterStrategy.h"
#include "Playerbots.h"

BeastMasteryHunterStrategy::BeastMasteryHunterStrategy(PlayerbotAI* botAI) : GenericHunterStrategy(botAI)
{
    // No custom ActionNodeFactory needed
}

// ===== Default Actions =====
std::vector<NextAction> BeastMasteryHunterStrategy::getDefaultActions()
{
        return {
        // Classic 1.60 (V2 Apl_Classic_Hunter): Multi-Shot leaves the filler line - it shares the
        // 6 s shot cooldown with Aimed Shot and only pays off on 2+ targets (the "light aoe"
        // trigger in the generic strategy casts it). Serpent Sting > Arcane Shot > Aimed Shot
        // (the 2 s cast that holds Auto Shot back) is V2's order.
        NextAction("serpent sting", 0.90f),
        NextAction("arcane shot", 0.80f),
        NextAction("aimed shot", 0.70f),
        // Auto Shot goes first: it is the ranged white attack (auto-repeat, no GCD). Once it is
        // running the action reports not-useful and the instant shots take over; with the old 0.50
        // priority the shots always won the pick and the bow never fired between them.
        NextAction("auto shot", 1.0f),
    };
}

// ===== Trigger Initialization ===
void BeastMasteryHunterStrategy::InitTriggers(std::vector<TriggerNode*>& triggers)
{
    GenericHunterStrategy::InitTriggers(triggers);
    triggers.push_back(
        new TriggerNode(
            "intimidation",
            {
                NextAction("intimidation", 40.0f)
            }
        )
    );
    triggers.push_back(
        new TriggerNode(
            "target critical health",
            {
            }
        )
    );
    triggers.push_back(
        new TriggerNode(
            "low mana",
            {
                NextAction("viper sting", 17.5f)
            }
        )
    );
    triggers.push_back(
        new TriggerNode(
            "no stings",
            {
                NextAction("serpent sting", 17.0f)
            }
        )
    );
    triggers.push_back(
        new TriggerNode(
            "serpent sting on attacker",
            {
                NextAction("serpent sting on attacker", 16.5f)
            }
        )
    );
}
