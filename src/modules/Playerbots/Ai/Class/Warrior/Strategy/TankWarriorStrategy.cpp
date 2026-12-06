/*
 * This file is part of the mod-playerbots module for AzerothCore. See AUTHORS file for Copyright
 * information; released under GNU GPL v2 license, redistribute/modify under version 2 of the License,
 * or (at your option) any later version.
 */

#include "TankWarriorStrategy.h"

class TankWarriorStrategyActionNodeFactory : public NamedObjectFactory<ActionNode>
{
public:
    TankWarriorStrategyActionNodeFactory()
    {
        creators["sunder armor"] = &sunder_armor;
        creators["commanding shout"] = &commanding_shout;
        creators["last stand"] = &last_stand;
        creators["taunt"] = &taunt;
        creators["taunt spell"] = &taunt;
    }

private:
    static ActionNode* last_stand(PlayerbotAI* /*botAI*/)
    {
        return new ActionNode(
            "last stand",
            /*P*/ {},
            /*A*/ { NextAction("intimidating shout") },
            /*C*/ {}
        );
    }

    static ActionNode* commanding_shout(PlayerbotAI* /*botAI*/)
    {
        return new ActionNode(
            "commanding shout",
            /*P*/ {},
            /*A*/ { NextAction("battle shout") },
            /*C*/ {}
        );
    }

    static ActionNode* sunder_armor(PlayerbotAI* /*botAI*/)
    {
        return new ActionNode(
            "sunder armor",
            /*P*/ {},
            /*A*/ { NextAction("melee") },
            /*C*/ {}
        );
    }

    static ActionNode* taunt(PlayerbotAI* /*botAI*/)
    {
        return new ActionNode(
            "taunt",
            /*P*/ {},
            /*A*/ { NextAction("shield slam") },
            /*C*/ {}
        );
    }
};

TankWarriorStrategy::TankWarriorStrategy(PlayerbotAI* botAI) : GenericWarriorStrategy(botAI)
{
    actionNodeFactories.Add(new TankWarriorStrategyActionNodeFactory());
}

std::vector<NextAction> TankWarriorStrategy::getDefaultActions()
{
    // Classic 1.60 order (V2 Apl_Classic_Warrior kTankRules): shield slam > revenge > sunder >
    // demoralizing shout > thunder clap > cleave > heroic strike.
    return {
        NextAction("shield slam", ACTION_DEFAULT + 0.9f),
        NextAction("revenge", ACTION_DEFAULT + 0.8f),
        NextAction("sunder armor", ACTION_DEFAULT + 0.7f),
        NextAction("demoralizing shout", ACTION_DEFAULT + 0.6f),
        NextAction("thunder clap", ACTION_DEFAULT + 0.5f),
        NextAction("cleave", ACTION_DEFAULT + 0.4f),
        NextAction("heroic strike", ACTION_DEFAULT + 0.3f),
        NextAction("melee", ACTION_DEFAULT)
    };
}

void TankWarriorStrategy::InitTriggers(std::vector<TriggerNode*>& triggers)
{
    GenericWarriorStrategy::InitTriggers(triggers);

    // A pack mob that peels off to the healer or a caster has to be reclaimed before any damage
    // ability: the per-target "lose aggro" below only sees the selected target, so without this the
    // tank never notices. Highest priority on purpose - above the taunt and shield block entries -
    // because every second the mob spends on a cloth wearer is a second of healing taken from the
    // tank. "attacker lost aggro" re-checks every other tick so the target does not flicker.
    triggers.push_back(
        new TriggerNode(
            "attacker lost aggro",
            {
                NextAction("switch to attacker without aggro", ACTION_INTERRUPT + 2)
            }
        )
    );

    // Charge is NOT wired here on purpose: this is a combat strategy, its triggers only run while
    // the bot is in the combat engine, and ChargeTrigger requires the bot to be OUT of combat -
    // the two can never be true together, so the pull opener silently never fired. The opener
    // lives in WarriorPullStrategy (pull action) and the non-combat engine's charge trigger.

    triggers.push_back(
        new TriggerNode(
            "thunder clap and rage",
            {
                NextAction("thunder clap", ACTION_MOVE + 11)
            }
        )
    );
    // Combat stance maintenance (owner spec, 2 s cadence): in combat Defensive Stance. The same
    // trigger/action pair is wired into the non-combat engine (Battle Stance half) so the stance
    // survives death/revive and stays pull-ready. This replaces the old plain "defensive stance"
    // buff trigger, which per the 2026-12-05 field test never visibly fired.
    triggers.push_back(
        new TriggerNode(
            "combat stance monitor",
            {
                NextAction("combat stance", ACTION_HIGH + 9)
            }
        )
    );
    triggers.push_back(
        new TriggerNode(
            "commanding shout",
            {
                NextAction("commanding shout", ACTION_HIGH + 8)
            }
        )
    );
    triggers.push_back(
        new TriggerNode(
            "bloodrage",
            {
                NextAction("bloodrage", ACTION_HIGH + 2)
            }
        )
    );
    triggers.push_back(
        new TriggerNode(
            "sunder armor",
            {
                NextAction("sunder armor", ACTION_HIGH + 2)
            }
        )
    );
    triggers.push_back(
        new TriggerNode(
            "medium rage available",
            {
                NextAction("shield slam", ACTION_HIGH + 2)
            }
        )
    );
    triggers.push_back(
        new TriggerNode(
            "shield block",
            {
                NextAction("shield block", ACTION_INTERRUPT + 1)
            }
        )
    );
    triggers.push_back(
        new TriggerNode(
            "revenge",
            {
                NextAction("revenge", ACTION_HIGH + 2)
            }
        )
    );
    triggers.push_back(
        new TriggerNode(
            "disarm",
            {
                NextAction("disarm", ACTION_HIGH + 1)
            }
        )
    );
    triggers.push_back(
        new TriggerNode(
            "lose aggro",
            {
                NextAction("taunt", ACTION_INTERRUPT + 1)
            }
        )
    );
    triggers.push_back(
        new TriggerNode(
            "low health",
            {
                NextAction("shield wall", ACTION_MEDIUM_HEAL)
            }
        )
    );
    triggers.push_back(
        new TriggerNode(
            "critical health",
            {
                NextAction("last stand", ACTION_EMERGENCY + 3)
            }
        )
    );
    triggers.push_back(
        new TriggerNode(
            "high aoe",
            {
                NextAction("challenging shout", ACTION_HIGH + 3)
            }
        )
    );
    triggers.push_back(
        new TriggerNode(
            "concussion blow",
            {
                NextAction("concussion blow", ACTION_INTERRUPT)
            }
        )
    );
    triggers.push_back(
        new TriggerNode(
            "shield bash",
            {
                NextAction("shield bash", ACTION_INTERRUPT)
            }
        )
    );
    triggers.push_back(
        new TriggerNode(
            "shield bash on enemy healer",
            {
                NextAction("shield bash on enemy healer", ACTION_INTERRUPT)
            }
        )
    );
    triggers.push_back(
        new TriggerNode(
            "rend",
            {
                NextAction("rend", ACTION_NORMAL + 1)
            }
        )
    );
    triggers.push_back(
        new TriggerNode(
        "rend on attacker",
            {
                NextAction("rend on attacker", ACTION_NORMAL + 1)
            }
        )
    );
    triggers.push_back(
        new TriggerNode(
            "high rage available",
            {
                NextAction("heroic strike", ACTION_HIGH)
            }
        )
    );
    triggers.push_back(
        new TriggerNode(
            "medium rage available",
            {
                NextAction("thunder clap", ACTION_HIGH + 1)
            }
        )
    );
}
