/*
 * This file is part of the mod-playerbots module for AzerothCore. See AUTHORS file for Copyright
 * information; released under GNU GPL v2 license, redistribute/modify under version 2 of the
 * License, or (at your option) any later version.
 */

#include "EnhancementShamanStrategy.h"
#include "Playerbots.h"

// ===== Action Node Factory =====
class EnhancementShamanStrategyActionNodeFactory : public NamedObjectFactory<ActionNode>
{
public:
    EnhancementShamanStrategyActionNodeFactory()
    {
        creators["lava lash"] = &lava_lash;
    }

private:
    static ActionNode* lava_lash([[maybe_unused]] PlayerbotAI* botAI)
    {
        return new ActionNode(
            "lava lash",
            /*P*/ {},
            /*A*/ { NextAction("melee") },
            /*C*/ {}
        );
    }
};

// ===== Single Target Strategy =====
EnhancementShamanStrategy::EnhancementShamanStrategy(PlayerbotAI* botAI) : GenericShamanStrategy(botAI)
{
    actionNodeFactories.Add(new EnhancementShamanStrategyActionNodeFactory());
}

// ===== Default Actions =====
std::vector<NextAction> EnhancementShamanStrategy::getDefaultActions()
{
    // Classic 1.60 order (V2 Apl_Classic_Shaman kEnhRules): stormstrike > flame/earth shock >
    // melee. Lava Burst is not in the 71037 shaman lines and the WotLK Maelstrom Weapon procs do
    // not exist, so the old chain-lightning opener was a dead entry.
    return {
        NextAction("stormstrike", 1.0f),
        NextAction("flame shock", 0.8f),
        NextAction("earth shock", 0.6f),
        NextAction("melee", 0.0f)
    };
}

// ===== Trigger Initialization ===
void EnhancementShamanStrategy::InitTriggers(std::vector<TriggerNode*>& triggers)
{
    GenericShamanStrategy::InitTriggers(triggers);

    // Totem Trigger
    triggers.push_back(
        new TriggerNode(
            "call of the elements and enemy within melee",
            {
                NextAction("call of the elements", 60.0f)
            }
        )
    );

    // Damage Triggers
    triggers.push_back(
        new TriggerNode(
            "enemy out of melee",
            {
                NextAction("reach melee", 40.0f)
            }
        )
    );

    // Earth Shock doubles as the interrupt on 1.60 (no Wind Shear in this client).
    triggers.push_back(
        new TriggerNode(
            "earth shock",
            {
                NextAction("earth shock", ACTION_INTERRUPT)
            }
        )
    );

    // V2: shocks are mana-hungry, keep them off below 40% mana and let Stormstrike carry.
    triggers.push_back(
        new TriggerNode(
            "flame shock",
            {
                NextAction("flame shock", 19.0f)
            }
        )
    );
    triggers.push_back(
        new TriggerNode(
            "earth shock execute",
            {
                NextAction("earth shock", 5.5f)
            }
        )
    );

    triggers.push_back(
        new TriggerNode(
            "lightning shield",
            {
                NextAction("lightning shield", 18.5f)
            }
        )
    );

    // Self heal: V2 casts Lesser Healing Wave below 30% health when nothing is on the bot.
    triggers.push_back(
        new TriggerNode(
            "low health",
            {
                NextAction("lesser healing wave", ACTION_EMERGENCY + 1)
            }
        )
    );
}
