/*
 * This file is part of the mod-playerbots module for AzerothCore. See AUTHORS file for Copyright
 * information; released under GNU GPL v2 license, redistribute/modify under version 2 of the
 * License, or (at your option) any later version.
 */

#include "ElementalShamanStrategy.h"
#include "Playerbots.h"

ElementalShamanStrategy::ElementalShamanStrategy(PlayerbotAI* botAI) : GenericShamanStrategy(botAI)
{
    // No custom ActionNodeFactory needed
}

// ===== Default Actions =====
std::vector<NextAction> ElementalShamanStrategy::getDefaultActions()
{
    // Classic 1.60 order (V2 Apl_Classic_Shaman kElementalRules): flame shock > chain lightning
    // (AoE only here: it is the mana-hungry one, Lightning Bolt is the single-target filler) >
    // lightning bolt. Lava Burst and Elemental Mastery are not in the 71037 shaman lines, so the
    // old lava-burst opener was a dead entry.
    return {
        NextAction("flame shock", 0.9f),
        NextAction("lightning bolt", 0.5f)
    };
}

// ===== Trigger Initialization ===
void ElementalShamanStrategy::InitTriggers(std::vector<TriggerNode*>& triggers)
{
    GenericShamanStrategy::InitTriggers(triggers);

    // Totem Triggers
    triggers.push_back(
        new TriggerNode(
            "call of the elements",
            {
                NextAction("call of the elements", 60.0f)
            }
        )
    );
    triggers.push_back(
        new TriggerNode(
            "low health",
            {
                NextAction("stoneclaw totem", 40.0f)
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
    triggers.push_back(
        new TriggerNode(
            "earth shock execute",
            {
                NextAction("earth shock", 5.5f)
            }
        )
    );

    // Damage Triggers: Flame Shock first (it is the DoT every shock build keeps up).
    triggers.push_back(
        new TriggerNode(
            "flame shock",
            {
                NextAction("flame shock", 5.3f)
            }
        )
    );

    // Mana Triggers
    triggers.push_back(
        new TriggerNode(
            "water shield",
            {
                NextAction("water shield", 19.5f)
            }
        )
    );

    // V2: Chain Lightning only pays off with 2+ targets; otherwise Lightning Bolt is the filler.
    triggers.push_back(
        new TriggerNode(
            "light aoe",
            {
                NextAction("chain lightning", 5.1f)
            }
        )
    );
}
