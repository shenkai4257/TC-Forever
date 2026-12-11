/*
 * This file is part of the mod-playerbots module for AzerothCore. See AUTHORS file for Copyright
 * information; released under GNU GPL v2 license, redistribute/modify under version 2 of the License,
 * or (at your option) any later version.
 */

#include "ClassPvPStrategy.h"
#include "Playerbots.h"
#include "PvpCombatMultiplier.h"

void ClassPvPStrategy::InitTriggers(std::vector<TriggerNode*>& triggers)
{
    // Every class uses the same survival priorities. Class-specific buttons below are the first
    // approximation from the knowledge base; the per-class strategies can be split out later
    // without changing the shared state layer.
    triggers.push_back(new TriggerNode("pvp trinket ready", { NextAction("use trinket", ACTION_EMERGENCY + 20.0f) }));

    switch (botAI->GetBot()->GetClass())
    {
        case CLASS_WARRIOR:
            triggers.push_back(new TriggerNode("pvp interrupt window", {
                NextAction("pummel", ACTION_INTERRUPT + 12.0f),
                NextAction("shield bash", ACTION_INTERRUPT + 11.0f),
            }));
            triggers.push_back(new TriggerNode("pvp self movement impaired", {
                NextAction("berserker rage", ACTION_EMERGENCY + 12.0f),
                NextAction("intercept", ACTION_EMERGENCY + 11.0f),
            }));
            triggers.push_back(new TriggerNode("pvp target in melee", {
                NextAction("hamstring", ACTION_HIGH + 12.0f),
                NextAction("disarm", ACTION_HIGH + 11.0f),
                NextAction("concussion blow", ACTION_HIGH + 10.0f),
            }));
            triggers.push_back(new TriggerNode("low health", {
                NextAction("shield wall", ACTION_EMERGENCY + 8.0f),
                NextAction("last stand", ACTION_EMERGENCY + 7.0f),
            }));
            triggers.push_back(new TriggerNode("pvp target out of combat", { NextAction("charge", ACTION_HIGH + 15.0f) }));
            break;

        case CLASS_PALADIN:
            triggers.push_back(new TriggerNode("pvp self movement impaired", {
                NextAction("cleanse magic", ACTION_EMERGENCY + 12.0f),
                NextAction("divine protection", ACTION_EMERGENCY + 11.0f),
            }));
            triggers.push_back(new TriggerNode("pvp interrupt window", {
                NextAction("hammer of justice interrupt", ACTION_INTERRUPT + 12.0f),
                NextAction("repentance interrupt", ACTION_INTERRUPT + 11.0f),
            }));
            triggers.push_back(new TriggerNode("pvp target in melee", {
                NextAction("hammer of justice", ACTION_HIGH + 12.0f),
                NextAction("consecration", ACTION_HIGH + 11.0f),
            }));
            triggers.push_back(new TriggerNode("low health", {
                NextAction("divine shield", ACTION_EMERGENCY + 10.0f),
                NextAction("lay on hands", ACTION_EMERGENCY + 9.0f),
            }));
            triggers.push_back(new TriggerNode("pvp target out of combat", { NextAction("repentance", ACTION_HIGH + 15.0f) }));
            break;

        case CLASS_HUNTER:
            triggers.push_back(new TriggerNode("pvp self movement impaired", {
                NextAction("disengage", ACTION_EMERGENCY + 12.0f),
                NextAction("deterrence", ACTION_EMERGENCY + 11.0f),
            }));
            triggers.push_back(new TriggerNode("pvp interrupt window", { NextAction("intimidation", ACTION_INTERRUPT + 12.0f) }));
            triggers.push_back(new TriggerNode("pvp target in melee", {
                NextAction("wing clip", ACTION_HIGH + 12.0f),
                NextAction("concussive shot", ACTION_HIGH + 11.0f),
                NextAction("freezing trap", ACTION_HIGH + 10.0f),
            }));
            triggers.push_back(new TriggerNode("low health", { NextAction("deterrence", ACTION_EMERGENCY + 10.0f) }));
            triggers.push_back(new TriggerNode("pvp target out of combat", {
                NextAction("hunter's mark", ACTION_HIGH + 15.0f),
                NextAction("aimed shot", ACTION_HIGH + 14.0f),
            }));
            triggers.push_back(new TriggerNode("pvp target stealthed", { NextAction("freezing trap", ACTION_HIGH + 13.0f) }));
            break;

        case CLASS_SHAMAN:
            triggers.push_back(new TriggerNode("pvp self movement impaired", {
                NextAction("spirit walk", ACTION_EMERGENCY + 12.0f),
                NextAction("set earthbind totem", ACTION_EMERGENCY + 11.0f),
            }));
            triggers.push_back(new TriggerNode("pvp interrupt window", { NextAction("earth shock", ACTION_INTERRUPT + 12.0f) }));
            triggers.push_back(new TriggerNode("pvp target in melee", {
                NextAction("set earthbind totem", ACTION_HIGH + 12.0f),
                NextAction("fire nova", ACTION_HIGH + 11.0f),
                NextAction("frost shock", ACTION_HIGH + 10.0f),
            }));
            triggers.push_back(new TriggerNode("low health", {
                NextAction("lesser healing wave", ACTION_EMERGENCY + 10.0f),
            }));
            triggers.push_back(new TriggerNode("pvp target out of combat", { NextAction("flame shock", ACTION_HIGH + 15.0f) }));
            triggers.push_back(new TriggerNode("pvp target stealthed", {
                NextAction("set magma totem", ACTION_HIGH + 14.0f),
                NextAction("fire nova", ACTION_HIGH + 13.0f),
            }));
            break;

        case CLASS_PRIEST:
            triggers.push_back(new TriggerNode("pvp self movement impaired", {
                NextAction("power word: shield", ACTION_EMERGENCY + 12.0f),
            }));
            triggers.push_back(new TriggerNode("pvp interrupt window", { NextAction("silence", ACTION_INTERRUPT + 12.0f) }));
            triggers.push_back(new TriggerNode("pvp target in melee", {
                NextAction("psychic scream", ACTION_EMERGENCY + 12.0f),
                NextAction("power word: shield", ACTION_HIGH + 11.0f),
            }));
            triggers.push_back(new TriggerNode("low health", {
                NextAction("desperate prayer", ACTION_EMERGENCY + 10.0f),
                NextAction("power word: shield", ACTION_EMERGENCY + 9.0f),
            }));
            triggers.push_back(new TriggerNode("pvp target out of combat", { NextAction("shadow word: pain", ACTION_HIGH + 15.0f) }));
            triggers.push_back(new TriggerNode("pvp target fear ward", { NextAction("dispel magic on target", ACTION_HIGH + 14.0f) }));
            break;

        case CLASS_WARLOCK:
            triggers.push_back(new TriggerNode("pvp self movement impaired", {
                NextAction("fear", ACTION_EMERGENCY + 12.0f),
            }));
            triggers.push_back(new TriggerNode("pvp interrupt window", { NextAction("spell lock", ACTION_INTERRUPT + 12.0f) }));
            triggers.push_back(new TriggerNode("pvp target in melee", {
                NextAction("fear", ACTION_EMERGENCY + 12.0f),
                NextAction("drain life", ACTION_HIGH + 11.0f),
            }));
            triggers.push_back(new TriggerNode("low health", {
                NextAction("drain life", ACTION_EMERGENCY + 10.0f),
                NextAction("soul link", ACTION_EMERGENCY + 9.0f),
            }));
            triggers.push_back(new TriggerNode("pvp target out of combat", {
                NextAction("fear", ACTION_HIGH + 15.0f),
                NextAction("curse of agony", ACTION_HIGH + 14.0f),
            }));
            triggers.push_back(new TriggerNode("pvp target fear ward", { NextAction("devour magic purge", ACTION_HIGH + 13.0f) }));
            break;

        case CLASS_DRUID:
            triggers.push_back(new TriggerNode("pvp self movement impaired", {
                NextAction("cat form", ACTION_EMERGENCY + 12.0f),
                NextAction("travel form", ACTION_EMERGENCY + 11.0f),
            }));
            triggers.push_back(new TriggerNode("pvp interrupt window", {
                NextAction("feral charge - bear", ACTION_INTERRUPT + 12.0f),
                NextAction("bash", ACTION_INTERRUPT + 11.0f),
            }));
            triggers.push_back(new TriggerNode("pvp target in melee", {
                NextAction("entangling roots", ACTION_HIGH + 12.0f),
                NextAction("bash", ACTION_HIGH + 11.0f),
            }));
            triggers.push_back(new TriggerNode("low health", {
                NextAction("barkskin", ACTION_EMERGENCY + 10.0f),
                NextAction("nature's swiftness", ACTION_EMERGENCY + 9.0f),
                NextAction("bear form", ACTION_EMERGENCY + 8.0f),
            }));
            triggers.push_back(new TriggerNode("pvp target out of combat", {
                NextAction("pounce", ACTION_HIGH + 15.0f),
                NextAction("ravage", ACTION_HIGH + 14.0f),
            }));
            triggers.push_back(new TriggerNode("pvp target stealthed", { NextAction("faerie fire", ACTION_HIGH + 13.0f) }));
            break;

        default:
            break;
    }
}

void ClassPvPStrategy::InitMultipliers(std::vector<Multiplier*>& multipliers)
{
    multipliers.push_back(new PvpCombatMultiplier(botAI));
}
