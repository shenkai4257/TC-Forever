/*
 * This file is part of the mod-playerbots module for AzerothCore. See AUTHORS file for Copyright
 * information; released under GNU GPL v2 license, redistribute/modify under version 2 of the License,
 * or (at your option) any later version.
 */

#include "ArcaneMageStrategy.h"
#include "Playerbots.h"

// ===== Single Target Strategy =====
ArcaneMageStrategy::ArcaneMageStrategy(PlayerbotAI* botAI) : GenericMageStrategy(botAI)
{
}

// ===== Default Actions =====
std::vector<NextAction> ArcaneMageStrategy::getDefaultActions()
{
    // Classic 1.60 arcane line (trainer spells of SkillLine 237): Arcane Wrath is the cooldown
    // nuke (V2 Apl_Classic_Mage casts it right after Presence of Mind), Arcane Blast the stacking
    // nuke (10.15 rework: +15% intellect as spell power per cast, 4 stacks); Arcane Missiles fill.
    // Fire Blast stays the instant for movement, Frostbolt the answer to arcane-immune targets.
    return {
        NextAction("arcane wrath", 5.7f),
        NextAction("arcane blast", 5.6f),
        NextAction("arcane missiles", 5.5f),
        NextAction("fire blast", 5.3f),
        NextAction("frostbolt", 5.2f),        // for arcane immune targets
        NextAction("shoot", 5.1f)
    };
}

// ===== Trigger Initialization ===
void ArcaneMageStrategy::InitTriggers(std::vector<TriggerNode*>& triggers)
{
    GenericMageStrategy::InitTriggers(triggers);

    // Proc Trigger
}
