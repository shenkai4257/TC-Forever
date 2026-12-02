/*
 * This file is part of the mod-playerbots module for AzerothCore. See AUTHORS file for Copyright
 * information; released under GNU GPL v2 license, redistribute/modify under version 2 of the License,
 * or (at your option) any later version.
 */

#ifndef PLAYERBOTS_DRUIDCATACTIONS_H
#define PLAYERBOTS_DRUIDCATACTIONS_H

#include "GenericSpellActions.h"
#include "ReachTargetActions.h"

constexpr uint32 SPELL_POUNCE_RANK_1 = 9005;
constexpr uint32 SPELL_RAVAGE_RANK_1 = 6785;

class PlayerbotAI;

class CastFeralChargeCatAction : public CastReachTargetSpellAction
{
public:
    // 1.60 names this spell "feral charge (cat)" (414924); the action key keeps the module's
    // "feral charge - cat" spelling so the cat strategy's creators/NextAction stay unchanged.
    CastFeralChargeCatAction(PlayerbotAI* botAI) : CastReachTargetSpellAction(botAI, "feral charge (cat)", 1.5f) {}
    std::string const getName() override { return "feral charge - cat"; }

    bool isUseful() override
    {
        if (botAI->HasAura("prowl", bot))
            return false;

        return CastReachTargetSpellAction::isUseful();
    }
};

class CastCowerAction : public CastBuffSpellAction
{
public:
    CastCowerAction(PlayerbotAI* botAI) : CastBuffSpellAction(botAI, "cower") {}
    bool isUseful() override;
};

class CastBerserkAction : public CastBuffSpellAction
{
public:
    CastBerserkAction(PlayerbotAI* botAI) : CastBuffSpellAction(botAI, "berserk") {}
};

class CastTigersFuryAction : public CastBuffSpellAction
{
public:
    CastTigersFuryAction(PlayerbotAI* botAI) : CastBuffSpellAction(botAI, "tiger's fury") {}
};

// 1.60 cat talent active (spell 1322605, node entry of the Feral tab). The client rotation lists
// it first on the feral line: keep it on cooldown (Data_ClassCombat.lua, DRUID feral).
class CastShiftingPowerAction : public CastBuffSpellAction
{
public:
    CastShiftingPowerAction(PlayerbotAI* botAI) : CastBuffSpellAction(botAI, "shifting power") {}
};


class CastRakeAction : public CastDebuffSpellAction
{
public:
    CastRakeAction(PlayerbotAI* botAI) : CastDebuffSpellAction(botAI, "rake", true, 6.0f) {}
};

class CastClawAction : public CastMeleeSpellAction
{
public:
    CastClawAction(PlayerbotAI* botAI) : CastMeleeSpellAction(botAI, "claw") {}

    bool isUseful() override
    {
        // Block Claw once Pounce is learned; Claw remains available as the stealth opener before then.
        if (botAI->HasAura("prowl", bot) && bot->HasSpell(SPELL_POUNCE_RANK_1))
            return false;

        return CastMeleeSpellAction::isUseful();
    }
};


class CastSwipeCatAction : public CastMeleeSpellAction
{
public:
    // 1.60 has a single "swipe" spell for both forms; the action name keeps the "(cat)" suffix
    // so the cat strategy's creators/NextAction keys stay unchanged.
    CastSwipeCatAction(PlayerbotAI* botAI) : CastMeleeSpellAction(botAI, "swipe") {}
    std::string const getName() override { return "swipe (cat)"; }

    bool isUseful() override
    {
        if (botAI->HasAura("prowl", bot))
            return false;

        return CastMeleeSpellAction::isUseful();
    }
};

class CastFerociousBiteAction : public CastMeleeSpellAction
{
public:
    CastFerociousBiteAction(PlayerbotAI* botAI) : CastMeleeSpellAction(botAI, "ferocious bite") {}
};


class CastRipAction : public CastMeleeDebuffSpellAction
{
public:
    CastRipAction(PlayerbotAI* botAI) : CastMeleeDebuffSpellAction(botAI, "rip", true, 12.0f) {}
};

class CastShredAction : public CastMeleeSpellAction
{
public:
    CastShredAction(PlayerbotAI* botAI) : CastMeleeSpellAction(botAI, "shred") {}

    bool isUseful() override
    {
        if (botAI->HasAura("prowl", bot) && bot->HasSpell(SPELL_RAVAGE_RANK_1))
            return false;

        return CastMeleeSpellAction::isUseful();
    }
};

class CastProwlAction : public CastBuffSpellAction
{
public:
    CastProwlAction(PlayerbotAI* botAI) : CastBuffSpellAction(botAI, "prowl") {}
};

class CastDashAction : public CastBuffSpellAction
{
public:
    CastDashAction(PlayerbotAI* botAI) : CastBuffSpellAction(botAI, "dash") {}
};

class CastRavageAction : public CastMeleeSpellAction
{
public:
    CastRavageAction(PlayerbotAI* botAI) : CastMeleeSpellAction(botAI, "ravage") {}

    bool isUseful() override
    {
        if (!botAI->HasAura("prowl", bot))
            return false;

        return CastMeleeSpellAction::isUseful();
    }
};

class CastPounceAction : public CastMeleeSpellAction
{
public:
    CastPounceAction(PlayerbotAI* botAI) : CastMeleeSpellAction(botAI, "pounce") {}

    bool isUseful() override
    {
        if (!botAI->HasAura("prowl", bot))
            return false;

        return CastMeleeSpellAction::isUseful();
    }
};

#endif
