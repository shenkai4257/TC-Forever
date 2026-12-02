/*
 * This file is part of the mod-playerbots module for AzerothCore. See AUTHORS file for Copyright
 * information; released under GNU GPL v2 license, redistribute/modify under version 2 of the License,
 * or (at your option) any later version.
 */

#include "HealPaladinStrategy.h"
#include "Playerbots.h"
#include "Strategy.h"

HealPaladinStrategy::HealPaladinStrategy(PlayerbotAI* botAI) : GenericPaladinStrategy(botAI)
{
    // No custom ActionNodeFactory needed
}

std::vector<NextAction> HealPaladinStrategy::getDefaultActions()
{
        // Client holy rotation opens on Seal of Righteousness and keeps Holy Strike in the line
        // (Data_ClassCombat.lua, PALADIN holy).
        return {
        NextAction("seal of righteousness", 0.90f),
        NextAction("judgement", 0.80f),
        NextAction("holy strike", 0.75f),
        NextAction("consecration", 0.70f),
        NextAction("exorcism", 0.60f),
        NextAction("hammer of wrath", 0.50f),
        NextAction("melee", 0.10f),
    };
}

void HealPaladinStrategy::InitTriggers(std::vector<TriggerNode*>& triggers)
{
    GenericPaladinStrategy::InitTriggers(triggers);

    triggers.push_back(
        new TriggerNode(
            "seal",
            {
                NextAction("seal of wisdom", ACTION_HIGH),
            }
        )
    );
    // Divine Illumination has no spell in the 1.60 client (WotLK entry), so the medium-mana
    // trigger that cast it was dead and removed.
    triggers.push_back(
        new TriggerNode(
            "low mana",
            {
                NextAction("divine favor", ACTION_HIGH + 1)
            }
        )
    );
    triggers.push_back(
        new TriggerNode(
            "party member to heal out of spell range",
            {
                NextAction("reach party member to heal", ACTION_EMERGENCY + 3)
            }
        )
    );
    triggers.push_back(
        new TriggerNode(
            "medium group heal setting",
            {
                NextAction("divine sacrifice", ACTION_CRITICAL_HEAL + 5),
                NextAction("avenging wrath", ACTION_HIGH + 4),
            }
        )
    );
    triggers.push_back(
        new TriggerNode(
            "party member critical health",
            {
                NextAction("holy shock on party", ACTION_CRITICAL_HEAL + 6),
                NextAction("divine sacrifice", ACTION_CRITICAL_HEAL + 5),
                NextAction("holy light on party", ACTION_CRITICAL_HEAL + 4)
            }
        )
    );
    triggers.push_back(
        new TriggerNode(
            "party member low health",
            {
                NextAction("holy light on party", ACTION_MEDIUM_HEAL + 5)
            }
        )
    );
    triggers.push_back(
        new TriggerNode(
            "party member medium health",
            {
                NextAction("holy light on party", ACTION_LIGHT_HEAL + 9),
                NextAction("flash of light on party", ACTION_LIGHT_HEAL + 8)
            }
        )
    );

    triggers.push_back(
        new TriggerNode(
        "party member almost full health",
        {
            NextAction("flash of light on party", ACTION_LIGHT_HEAL + 3)
        }
    )
);

    triggers.push_back(
        new TriggerNode(
        "beacon of light on main tank",
        {
            NextAction("beacon of light on main tank", ACTION_CRITICAL_HEAL + 7)
        }
    )
);

    triggers.push_back(
        new TriggerNode(
        "sacred shield on main tank",
        {
            NextAction("sacred shield on main tank", ACTION_CRITICAL_HEAL + 6)
        }
    )
);
}
