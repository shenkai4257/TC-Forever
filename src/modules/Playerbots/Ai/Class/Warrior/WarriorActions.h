/*
 * This file is part of the mod-playerbots module for AzerothCore. See AUTHORS file for Copyright
 * information; released under GNU GPL v2 license, redistribute/modify under version 2 of the License,
 * or (at your option) any later version.
 */

#ifndef PLAYERBOTS_WARRIORACTIONS_H
#define PLAYERBOTS_WARRIORACTIONS_H

#include "AiObject.h"
#include "GenericSpellActions.h"
#include "Player.h"
#include "PlayerbotAI.h"
#include "ReachTargetActions.h"

// stances
BUFF_ACTION(CastBattleStanceAction, "battle stance");
BUFF_ACTION(CastDefensiveStanceAction, "defensive stance");
BUFF_ACTION(CastBerserkerStanceAction, "berserker stance");

// shouts
BUFF_ACTION(CastBattleShoutAction, "battle shout");
MELEE_ACTION_U(CastBattleShoutTauntAction, "battle shout", CastSpellAction::isUseful());  // useful to rebuff
// DEBUFF_ACTION_R(CastDemoralizingShoutAction, "demoralizing shout", 8.0f);                 // low range debuff

class CastDemoralizingShoutAction : public CastMeleeDebuffSpellAction
{
public:
    CastDemoralizingShoutAction(PlayerbotAI* botAI) : CastMeleeDebuffSpellAction(botAI, "demoralizing shout") {}
};

class CastDemoralizingShoutWithoutLifeTimeCheckAction : public CastMeleeDebuffSpellAction
{
public:
    CastDemoralizingShoutWithoutLifeTimeCheckAction(PlayerbotAI* botAI)
        : CastMeleeDebuffSpellAction(botAI, "demoralizing shout", false, 0.0f)
    {
    }
};

MELEE_ACTION(CastChallengingShoutAction, "challenging shout");
DEBUFF_ACTION_R(CastIntimidatingShoutAction, "intimidating shout", 8.0f);
// shouts 2.4.3
BUFF_ACTION(CastCommandingShoutAction, "commanding shout");

// arms
MELEE_ACTION(CastHeroicStrikeAction, "heroic strike");
REACH_ACTION(CastChargeAction, "charge", 8.0f);

// The Vanguard talent (1310317) lets the vanilla Battle-Stance-only Charge fly from Defensive
// Stance. Protection pulls are routed through this wrapper, one step per tick:
//   no talent:   Battle Stance -> Charge -> (combat) -> Defensive Stance -> normal rotation
//   talent:      Charge straight from Defensive Stance -> normal rotation
// The stance swap only needs to happen once and sticks until death, so no separate stance strategy
// is wired: the combat engine's defensive stance trigger (ACTION_HIGH + 9) recovers the stance the
// same tick the fight starts even if step 3's swap was refused by the 1 s stance cooldown.
constexpr uint32 SPELL_TANK_CHARGE_VANGUARD = 1310317;

class CastTankChargeAction : public CastChargeAction
{
public:
    CastTankChargeAction(PlayerbotAI* botAI) : CastChargeAction(botAI) {}

    bool Execute(Event event) override
    {
        bool const hasVanguard = bot->HasSpell(SPELL_TANK_CHARGE_VANGUARD);
        bool const inBattle = botAI->HasAura("battle stance", bot);
        bool const inDefensive = botAI->HasAura("defensive stance", bot);

        // Step 1 - stance. A revived tank sits in no stance at all, so the Vanguard branch needs
        // its Defensive Stance swap just the same. One swap per tick: the pull trigger fires again
        // next tick and this action then reaches the charge step.
        if (!inBattle && !(hasVanguard && inDefensive))
        {
            if (hasVanguard)
                botAI->CastSpell("defensive stance", bot);
            else
                botAI->CastSpell("battle stance", bot);
            // Even a refused swap (1 s stance cooldown) consumes this basket on purpose: falling
            // through to "reach melee" here would give up the charge opener entirely.
            return true;
        }

        // Step 2 - the charge itself.
        bool const charged = CastChargeAction::Execute(event);

        // Step 3 - back to Defensive Stance after the pull (no talent: we swapped away for it).
        if (charged && !hasVanguard && !inDefensive)
            botAI->CastSpell("defensive stance", bot);

        return charged;
    }
};

// The maintenance half of CombatStanceMonitorTrigger: one action, branch on the combat state.
// In combat Defensive Stance, out of combat Battle Stance (pull opener ready).
class CastCombatStanceAction : public Action
{
public:
    CastCombatStanceAction(PlayerbotAI* botAI) : Action(botAI, "combat stance") {}

    bool Execute(Event /*event*/) override
    {
        if (bot->IsInCombat())
            return botAI->CastSpell("defensive stance", bot);

        return botAI->CastSpell("battle stance", bot);
    }
};

// Protection pull opener, shared with AttackAction::Attack (the "attack" command flow): the
// stance dance around the charge, in one call. Validates the vanilla Charge window itself
// (out of combat, 8-25 yd, spell ready, line of sight). Returns true when the charge is flying -
// the dash then runs as a HIGHEST-priority effect motion (follow cannot cut it), the landing
// starts the fight in melee range, and the stance monitor finishes the Defensive swap once
// combat is underway (the 1 s stance cooldown would refuse it in the same tick).
bool DoTankChargeOpener(PlayerbotAI* botAI, Unit* target);

DEBUFF_CHECKISOWNER_ACTION(CastRendAction, "rend");
// DEBUFF_ENEMY_ACTION(CastRendOnAttackerAction, "rend");

class CastRendOnAttackerAction : public CastDebuffSpellOnMeleeAttackerAction
{
public:
    CastRendOnAttackerAction(PlayerbotAI* botAI) : CastDebuffSpellOnMeleeAttackerAction(botAI, "rend") {}
};

MELEE_ACTION(CastThunderClapAction, "thunder clap");
SNARE_ACTION(CastThunderClapSnareAction, "thunder clap");
SNARE_ACTION(CastHamstringAction, "hamstring");
MELEE_ACTION(CastOverpowerAction, "overpower");
MELEE_ACTION(CastMockingBlowAction, "mocking blow");
// BUFF_ACTION(CastRetaliationAction, "retaliation");

// arms talents
MELEE_ACTION(CastMortalStrikeAction, "mortal strike");
// 1.60 client arms strike (spell 1310222): a rage-free filler the client rotation lists right
// under Overpower, ahead of Slam and Heroic Strike (DungeonsForeverClass Data_ClassCombat.lua).
MELEE_ACTION(CastSpearingStrikeAction, "spearing strike");
BUFF_ACTION(CastSweepingStrikesAction, "sweeping strikes");

// fury
MELEE_ACTION(CastCleaveAction, "cleave");
MELEE_ACTION(CastExecuteAction, "execute");
REACH_ACTION(CastInterceptAction, "intercept", 8.0f);
ENEMY_HEALER_ACTION(CastInterceptOnEnemyHealerAction, "intercept");
SNARE_ACTION(CastInterceptOnSnareTargetAction, "intercept");
MELEE_ACTION(CastSlamAction, "slam");
class CastBerserkerRageAction : public CastSpellAction
{
public:
    CastBerserkerRageAction(PlayerbotAI* botAI) : CastSpellAction(botAI, "berserker rage") {}

    std::string const GetTargetName() override { return "self target"; }
    bool isPossible() override;
    bool isUseful() override;
};
MELEE_ACTION(CastWhirlwindAction, "whirlwind");
MELEE_ACTION(CastPummelAction, "pummel");
ENEMY_HEALER_ACTION(CastPummelOnEnemyHealerAction, "pummel");

// fury talents
BUFF_ACTION(CastDeathWishAction, "death wish");
BUFF_ACTION(CastRecklessnessAction, "recklessness");
MELEE_ACTION(CastBloodthirstAction, "bloodthirst");
DEBUFF_ACTION_R(CastPiercingHowlAction, "piercing howl", 8.0f);

// protection
MELEE_ACTION_U(CastTauntAction, "taunt", GetTarget() && GetTarget()->GetTarget() != bot->GetGUID());
SNARE_ACTION(CastTauntOnSnareTargetAction, "taunt");
BUFF_ACTION(CastBloodrageAction, "bloodrage");
MELEE_ACTION(CastShieldBashAction, "shield bash");
ENEMY_HEALER_ACTION(CastShieldBashOnEnemyHealerAction, "shield bash");
MELEE_ACTION(CastRevengeAction, "revenge");
BUFF_ACTION(CastShieldBlockAction, "shield block");
DEBUFF_ACTION_U(CastDisarmAction, "disarm",
                GetTarget() && GetTarget()->IsPlayer() ? !PlayerbotAI::IsRanged((Player*)GetTarget())
                                                       : CastDebuffSpellAction::isUseful());
DEBUFF_ENEMY_ACTION(CastDisarmOnAttackerAction, "disarm");
BUFF_ACTION(CastShieldWallAction, "shield wall");

// protection talents
BUFF_ACTION(CastLastStandAction, "last stand");
MELEE_ACTION(CastShieldSlamAction, "shield slam");
MELEE_ACTION(CastConcussionBlowAction, "concussion blow");

class CastSunderArmorAction : public CastDebuffSpellAction
{
public:
    CastSunderArmorAction(PlayerbotAI* botAI) : CastDebuffSpellAction(botAI, "sunder armor")
    {
        range = ATTACK_DISTANCE;
    }

    bool isUseful() override;
};

class CastRetaliationAction : public CastBuffSpellAction
{
public:
    CastRetaliationAction(PlayerbotAI* botAI) : CastBuffSpellAction(botAI, "retaliation") {}

    bool isUseful() override;
};

#endif
