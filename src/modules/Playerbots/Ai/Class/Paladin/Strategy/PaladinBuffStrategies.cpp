/*
 * This file is part of the mod-playerbots module for AzerothCore. See AUTHORS file for Copyright
 * information; released under GNU GPL v2 license, redistribute/modify under version 2 of the License,
 * or (at your option) any later version.
 */

#include "PaladinBuffStrategies.h"
#include "AiFactory.h"
#include "Playerbots.h"

void PaladinBuffManaStrategy::InitTriggers(std::vector<TriggerNode*>& triggers)
{
    // Plan B: the strategy itself hands out the blessing instead of only flagging an assignment for
    // a planner. PartyMemberWithoutBlessingValue picks the healer/caster that still misses it.
    triggers.push_back(new TriggerNode("blessing of wisdom on party",
                                       { NextAction("blessing of wisdom on party", 11.0f) }));
}

void PaladinBuffHealthStrategy::InitTriggers(std::vector<TriggerNode*>& triggers)
{
    // Blessing of Sanctuary does not exist on the 1.60 data (not in the paladin skill lines), so the
    // health-side blessing here is Kings - it is the one every target benefits from.
    triggers.push_back(new TriggerNode("blessing of kings on party",
                                       { NextAction("blessing of kings on party", 10.5f) }));
}

void PaladinBuffDpsStrategy::InitTriggers(std::vector<TriggerNode*>& triggers)
{
    triggers.push_back(new TriggerNode("blessing of might on party",
                                       { NextAction("blessing of might on party", 11.0f) }));
}

void PaladinShadowResistanceStrategy::InitTriggers(std::vector<TriggerNode*>& triggers)
{
    triggers.push_back(
        new TriggerNode("shadow resistance aura",
                        { NextAction("shadow resistance aura", ACTION_NORMAL) }));
}

void PaladinFrostResistanceStrategy::InitTriggers(std::vector<TriggerNode*>& triggers)
{
    triggers.push_back(
        new TriggerNode("frost resistance aura",
                        { NextAction("frost resistance aura", ACTION_NORMAL) }));
}

void PaladinFireResistanceStrategy::InitTriggers(std::vector<TriggerNode*>& triggers)
{
    triggers.push_back(new TriggerNode(
        "fire resistance aura", { NextAction("fire resistance aura", ACTION_NORMAL) }));
}

void PaladinBuffArmorStrategy::InitTriggers(std::vector<TriggerNode*>& triggers)
{
    triggers.push_back(new TriggerNode("devotion aura",
                                       { NextAction("devotion aura", ACTION_NORMAL) }));
}

void PaladinBuffAoeStrategy::InitTriggers(std::vector<TriggerNode*>& triggers)
{
    triggers.push_back(new TriggerNode(
        "retribution aura", { NextAction("retribution aura", ACTION_NORMAL) }));
}

void PaladinBuffCastStrategy::InitTriggers(std::vector<TriggerNode*>& triggers)
{
    triggers.push_back(new TriggerNode(
        "concentration aura", { NextAction("concentration aura", ACTION_NORMAL) }));
}

void PaladinBuffSpeedStrategy::InitTriggers(std::vector<TriggerNode*>& triggers)
{
    // Crusader Aura is a WotLK aura with no spell in the 1.60 client; the only speed buff there
    // is Pursuit of Justice (talented), so this strategy keeps no trigger.
    (void)triggers;
}

void PaladinBuffThreatStrategy::InitTriggers(std::vector<TriggerNode*>& triggers)
{
    triggers.push_back(new TriggerNode(
        "righteous fury", { NextAction("righteous fury", ACTION_HIGH + 8) }));
}

void PaladinBuffStatsStrategy::InitTriggers(std::vector<TriggerNode*>& /*triggers*/)
{
    // Intentionally empty: enabling "bkings" signals a forced Kings assignment
}

void PaladinBlessingStrategy::InitTriggers(std::vector<TriggerNode*>& triggers)
{
    // planB logic: one paladin hands out all blessings. The KIND a target receives is not chosen
    // here - PartyMemberWithoutBlessingValue returns a target only for the kind it still misses
    // (Kings first, then Might/Wisdom by role, then the last one), so three paladins can cover all
    // three blessings. The spec order below only decides which kind this paladin looks for first,
    // i.e. which targets it serves first when several are waiting:
    //   holy       -> Wisdom  > Kings  > Might
    //   retribution-> Might   > Kings  > Wisdom
    //   protection -> Kings   > Wisdom > Might
    // The 1.60 data has no Blessing of Sanctuary (not in the paladin skill lines), so Kings takes
    // the protection slot. Order == trigger priority inside this strategy.
    float might = 11.0f;
    float wisdom = 11.0f;
    float kings = 10.5f;

    switch (AiFactory::GetPlayerSpecTab(botAI->GetBot()))
    {
        case PALADIN_TAB_HOLY:
            wisdom = 12.0f;
            kings = 11.0f;
            might = 10.5f;
            break;
        case PALADIN_TAB_PROTECTION:
            kings = 12.0f;
            wisdom = 11.0f;
            might = 10.5f;
            break;
        default: // PALADIN_TAB_RETRIBUTION
            might = 12.0f;
            kings = 11.0f;
            wisdom = 10.5f;
            break;
    }

    triggers.push_back(new TriggerNode(
        "blessing of might on party", { NextAction("blessing of might on party", might) }));
    triggers.push_back(new TriggerNode(
        "blessing of wisdom on party", { NextAction("blessing of wisdom on party", wisdom) }));
    triggers.push_back(new TriggerNode(
        "blessing of kings on party", { NextAction("blessing of kings on party", kings) }));
}
