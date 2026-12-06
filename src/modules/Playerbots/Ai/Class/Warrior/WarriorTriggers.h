/*
 * This file is part of the mod-playerbots module for AzerothCore. See AUTHORS file for Copyright
 * information; released under GNU GPL v2 license, redistribute/modify under version 2 of the License,
 * or (at your option) any later version.
 */

#ifndef PLAYERBOTS_WARRIORTRIGGERS_H
#define PLAYERBOTS_WARRIORTRIGGERS_H

#include "GenericTriggers.h"
#include "PlayerbotAI.h"

class BattleShoutTrigger : public BuffTrigger
{
public:
    BattleShoutTrigger(PlayerbotAI* botAI) : BuffTrigger(botAI, "battle shout") {}
    bool IsActive() override;
};

// Combat stance maintenance (owner spec 2026-12-05, checked every 2 s): in combat the tank needs
// Defensive Stance, out of combat Battle Stance keeps the pull opener ready - and restores the
// stance a revive wipes. Wired into BOTH engines (same trigger/action names): each half only fires
// in its own state, so the combat instance swaps to Defensive and the non-combat instance back to
// Battle.
class CombatStanceMonitorTrigger : public Trigger
{
public:
    CombatStanceMonitorTrigger(PlayerbotAI* botAI) : Trigger(botAI, "combat stance monitor", 2 * IN_MILLISECONDS) {}
    bool IsActive() override;
};

BUFF_TRIGGER(BattleStanceTrigger, "battle stance");
BUFF_TRIGGER(DefensiveStanceTrigger, "defensive stance");
BUFF_TRIGGER(BerserkerStanceTrigger, "berserker stance");

// Charge is usable out of combat only, and only from 8 to 25 yards (vanilla). It is the warrior's
// pull opener, so nothing may enter combat before it: a bloodrage cast at the pull (empty rage bar)
// or simply walking in takes charge away for the whole fight. In defensive stance the charge cast
// check reports SPELL_FAILED_ONLY_SHAPESHIFT unless the Vanguard talent (1310317) is learned.
class ChargeTrigger : public Trigger
{
public:
    ChargeTrigger(PlayerbotAI* botAI) : Trigger(botAI, "charge") {}
    bool IsActive() override;
};

BUFF_TRIGGER(ShieldBlockTrigger, "shield block");
BUFF_TRIGGER(CommandingShoutTrigger, "commanding shout");
DEBUFF_TRIGGER(DisarmDebuffTrigger, "disarm");
DEBUFF_TRIGGER(SunderArmorDebuffTrigger, "sunder armor");
DEBUFF_TRIGGER(MortalStrikeDebuffTrigger, "mortal strike");
// DEBUFF_ENEMY_TRIGGER(RendDebuffOnAttackerTrigger, "rend");

class RendDebuffOnAttackerTrigger : public DebuffOnMeleeAttackerTrigger
{
public:
    RendDebuffOnAttackerTrigger(PlayerbotAI* botAI) : DebuffOnMeleeAttackerTrigger(botAI, "rend") {}
};

CAN_CAST_TRIGGER(RevengeAvailableTrigger, "revenge");
CAN_CAST_TRIGGER(OverpowerAvailableTrigger, "overpower");
BUFF_TRIGGER_A(BloodrageBuffTrigger, "bloodrage");
SNARE_TRIGGER(ConcussionBlowTrigger, "concussion blow");
SNARE_TRIGGER(HamstringTrigger, "hamstring");
SNARE_TRIGGER(MockingBlowTrigger, "mocking blow");
SNARE_TRIGGER(ThunderClapSnareTrigger, "thunder clap");
DEBUFF_TRIGGER(ThunderClapTrigger, "thunder clap");
SNARE_TRIGGER(TauntSnareTrigger, "taunt");
SNARE_TRIGGER(InterceptSnareTrigger, "intercept");
CD_TRIGGER(InterceptCanCastTrigger, "intercept");
BOOST_TRIGGER(DeathWishTrigger, "death wish");
BOOST_TRIGGER(RecklessnessTrigger, "recklessness");
BUFF_TRIGGER(BloodthirstBuffTrigger, "bloodthirst");
BUFF_TRIGGER(WhirlwindTrigger, "whirlwind");

// Arms whirlwind dance. Whirlwind is Berserker Stance only, so an arms warrior parked in Battle
// Stance (Charge, Overpower, Sweeping Strikes) never gets to cast it - the live log showed every
// whirlwind attempt refused with SPELL_FAILED_ONLY_SHAPESHIFT. The dance swaps to Berserker Stance
// while the Whirlwind is ready and swaps back the moment it is on cooldown, which keeps the
// Battle-Stance-only abilities coming in between two whirlwinds.
class WhirlwindDanceTrigger : public Trigger
{
public:
    WhirlwindDanceTrigger(PlayerbotAI* botAI) : Trigger(botAI, "whirlwind dance") {}
    bool IsActive() override;
};

class WhirlwindDanceReturnTrigger : public Trigger
{
public:
    WhirlwindDanceReturnTrigger(PlayerbotAI* botAI) : Trigger(botAI, "whirlwind dance return") {}
    bool IsActive() override;
};
BUFF_TRIGGER(BerserkerRageBuffTrigger, "berserker rage");
INTERRUPT_HEALER_TRIGGER(ShieldBashInterruptEnemyHealerSpellTrigger, "shield bash");
INTERRUPT_TRIGGER(ShieldBashInterruptSpellTrigger, "shield bash");
INTERRUPT_HEALER_TRIGGER(PummelInterruptEnemyHealerSpellTrigger, "pummel");
INTERRUPT_TRIGGER(PummelInterruptSpellTrigger, "pummel");
INTERRUPT_HEALER_TRIGGER(InterceptInterruptEnemyHealerSpellTrigger, "intercept");
INTERRUPT_TRIGGER(InterceptInterruptSpellTrigger, "intercept");

class RendDebuffTrigger : public DebuffTrigger
{
public:
    RendDebuffTrigger(PlayerbotAI* botAI) : DebuffTrigger(botAI, "rend", 1, true) {}
};

// class SlamTrigger : public HasAuraTrigger
// {
// public:
//     SlamTrigger(PlayerbotAI* botAI) : HasAuraTrigger(botAI, "slam!") {}
// };

#endif
