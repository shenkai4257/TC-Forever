/*
 * This file is part of the mod-playerbots module for AzerothCore. See AUTHORS file for Copyright
 * information; released under GNU GPL v2 license, redistribute/modify under version 2 of the
 * License, or (at your option) any later version.
 */

#include "SubtletyRogueStrategy.h"
#include "Playerbots.h"

SubtletyRogueStrategy::SubtletyRogueStrategy(PlayerbotAI* botAI) : GenericRogueStrategy(botAI)
{
}

std::vector<NextAction> SubtletyRogueStrategy::getDefaultActions()
{
    // Classic 1.60 subtlety (V2 Apl_Classic_Rogue): Hemorrhage is the combo generator, Eviscerate
    // the finisher, Slice and Dice is kept up by its trigger. Expose Armor stays out of the line:
    // V2 only lets one rogue in a raid maintain it on a boss.
        return {
        NextAction("slice and dice", 0.90f),
        NextAction("eviscerate", 0.70f),
        NextAction("hemorrhage", 0.60f),
        NextAction("melee", 0.10f),
    };
}

void SubtletyRogueStrategy::InitTriggers(std::vector<TriggerNode*>& triggers)
{
    GenericRogueStrategy::InitTriggers(triggers);

    // Stealth opener (Garrote from behind, otherwise Ambush / Cheap Shot from the generic
    // strategy) on a full energy bar.
    triggers.push_back(
        new TriggerNode(
            "high energy available",
            {
                NextAction("garrote", ACTION_HIGH + 7),
                NextAction("ambush", ACTION_HIGH + 6)
            }
        )
    );

    triggers.push_back(
        new TriggerNode(
            "high energy available",
            {
                NextAction("hemorrhage", ACTION_NORMAL + 3)
            }
        )
    );

    triggers.push_back(
        new TriggerNode(
            "slice and dice",
            {
                NextAction("slice and dice", ACTION_HIGH + 5)
            }
        )
    );

    triggers.push_back(
        new TriggerNode(
            "combo points 5 available",
            {
                NextAction("eviscerate", ACTION_HIGH)
            }
        )
    );

    triggers.push_back(
        new TriggerNode(
            "target with combo points almost dead",
            {
                NextAction("eviscerate", ACTION_HIGH + 2)
            }
        )
    );
}
