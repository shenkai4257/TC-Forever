/*
 * This file is part of the mod-playerbots module for AzerothCore. See AUTHORS file for Copyright
 * information; released under GNU GPL v2 license, redistribute/modify under version 2 of the License,
 * or (at your option) any later version.
 */

#include "GenericWarriorNonCombatStrategy.h"
#include "AiFactory.h"
#include "Playerbots.h"

class GenericWarriorNonCombatStrategyActionNodeFactory : public NamedObjectFactory<ActionNode>
{
public:
    GenericWarriorNonCombatStrategyActionNodeFactory() { creators["berserker rage"] = &berserker_rage; }

private:
    static ActionNode* berserker_rage([[maybe_unused]] PlayerbotAI* botAI)
    {
        return new ActionNode(
            "berserker rage",
            /*P*/ { NextAction("berserker stance") },
            /*A*/ {},
            /*C*/ {}
        );
    }
};

GenericWarriorNonCombatStrategy::GenericWarriorNonCombatStrategy(PlayerbotAI* botAI) : NonCombatStrategy(botAI)
{
    actionNodeFactories.Add(new GenericWarriorNonCombatStrategyActionNodeFactory());
}

void GenericWarriorNonCombatStrategy::InitTriggers(std::vector<TriggerNode*>& triggers)
{
    NonCombatStrategy::InitTriggers(triggers);

    triggers.push_back(new TriggerNode("rarely", { NextAction("apply stone", 1.0f) }));
    triggers.push_back(new TriggerNode(
        "fear sleep sap", { NextAction("berserker rage", ACTION_EMERGENCY + 1) }));

    // Out-of-combat half of the combat stance monitor (see TankWarriorStrategy): keep Battle
    // Stance up so the pull opener is ready and the stance survives death/revive. Low priority so
    // follow/pull actions always win the tick; PullMultiplier already suppresses it during a pull.
    triggers.push_back(
        new TriggerNode("combat stance monitor", { NextAction("combat stance", ACTION_NORMAL + 2) }));

    // The charge opener must live on the NON-combat engine: ChargeTrigger only fires while the bot
    // is out of combat, and the combat engine never runs at that point (the prot combat strategy
    // wiring could therefore never charge - the tank walked into every pack). Fires when the bot
    // has a selected target 8-25 yd away (master ordered attack / assist target); plain following
    // has no target and never charges. "tank charge" runs the stance dance around the charge.
    if (botAI->GetBot() && AiFactory::GetPlayerSpecTab(botAI->GetBot()) == WARRIOR_TAB_PROTECTION)
        triggers.push_back(new TriggerNode("charge", { NextAction("tank charge", ACTION_MOVE + 10) }));
}
