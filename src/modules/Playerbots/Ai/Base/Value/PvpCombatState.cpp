/*
 * This file is part of the mod-playerbots module for AzerothCore. See AUTHORS file for Copyright
 * information; released under GNU GPL v2 license, redistribute/modify under version 2 of the License,
 * or (at your option) any later version.
 */

#include "PvpCombatState.h"
#include "Playerbots.h"
#include "Spell.h"
#include "SpellHistory.h"
#include "SpellInfo.h"
#include "SpellMgr.h"

namespace
{
constexpr uint32 SPELL_PVP_TRINKET = 42292;
constexpr uint32 SPELL_WILL_OF_THE_FORSAKEN = 7744;
constexpr uint32 SPELL_STONEFORM = 20594;
constexpr uint32 SPELL_ESCAPE_ARTIST = 20589;
constexpr uint32 SPELL_EVERY_MAN_FOR_HIMSELF = 59752;
constexpr uint32 SPELL_FEAR_WARD = 6346;
constexpr uint32 SPELL_GROUNDING_TOTEM = 8177;
constexpr uint32 SPELL_TREMOR_TOTEM = 8143;
constexpr uint32 SPELL_ICE_BARRIER = 11426;
constexpr uint32 SPELL_MANA_SHIELD = 1463;

bool IsCrowdControlledByAura(Unit* unit, uint32 mechanic, std::initializer_list<uint32> auraTypes)
{
    if (unit->HasAuraWithMechanic(1ULL << mechanic))
        return true;

    for (uint32 auraType : auraTypes)
        if (unit->HasAuraType(AuraType(auraType)))
            return true;

    return false;
}

uint32 BuildImmunityMask(Unit* target)
{
    uint32 mask = 0;

    if (PvpHasAnyAura(target, {11958, 45438, 27619}))
        mask |= PVP_IMMUNE_ICE_BLOCK;

    if (PvpHasAnyAura(target, {642, 1020}))
        mask |= PVP_IMMUNE_DIVINE_SHIELD;

    if (target->HasAura(10278))
        mask |= PVP_IMMUNE_BOP;

    if (target->HasAura(1044))
        mask |= PVP_IMMUNE_FREEDOM;

    if (target->HasAura(19263))
        mask |= PVP_IMMUNE_DETERRENCE;

    if (target->HasAura(22812))
        mask |= PVP_IMMUNE_BARKSKIN;

    if (PvpHasAnyAura(target, {19028, 25228}))
        mask |= PVP_IMMUNE_SOUL_LINK;

    if (target->HasAura(7812))
        mask |= PVP_IMMUNE_SACRIFICE;

    return mask;
}

void FillCastState(Unit* unit, bool& casting, uint32& spellId, uint32& schoolMask, int32& remainingMs,
                   int32& totalMs, bool& interruptible, Unit* interruptCaster)
{
    Spell* spell = unit->GetCurrentSpell(CURRENT_GENERIC_SPELL);
    if (!spell)
        spell = unit->GetCurrentSpell(CURRENT_CHANNELED_SPELL);

    if (!spell)
        return;

    SpellInfo const* info = spell->GetSpellInfo();
    if (!info)
        return;

    casting = true;
    spellId = info->Id;
    schoolMask = info->GetSchoolMask();
    remainingMs = spell->GetRemainingCastTime();
    totalMs = spell->GetCastTime();
    interruptible = info->CanBeInterrupted(interruptCaster, unit);
}
}  // namespace

uint64 PvpMechanicMask(Unit* unit)
{
    if (!unit)
        return 0;

    uint64 mask = 0;

    if (IsCrowdControlledByAura(unit, MECHANIC_STUN, {SPELL_AURA_MOD_STUN, SPELL_AURA_MOD_STUN_DISABLE_GRAVITY}))
        mask |= 1ULL << MECHANIC_STUN;

    if (IsCrowdControlledByAura(unit, MECHANIC_FEAR, {SPELL_AURA_MOD_FEAR, SPELL_AURA_MOD_FEAR_2}))
        mask |= 1ULL << MECHANIC_FEAR;

    if (IsCrowdControlledByAura(unit, MECHANIC_CHARM, {SPELL_AURA_MOD_CHARM}))
        mask |= 1ULL << MECHANIC_CHARM;

    if (IsCrowdControlledByAura(unit, MECHANIC_ROOT,
                                {SPELL_AURA_MOD_ROOT, SPELL_AURA_MOD_ROOT_2, SPELL_AURA_MOD_ROOT_DISABLE_GRAVITY}))
        mask |= 1ULL << MECHANIC_ROOT;

    if (IsCrowdControlledByAura(unit, MECHANIC_SILENCE, {SPELL_AURA_MOD_SILENCE, SPELL_AURA_MOD_PACIFY_SILENCE}))
        mask |= 1ULL << MECHANIC_SILENCE;

    if (unit->HasAuraType(SPELL_AURA_MOD_DISARM) || unit->HasAuraType(SPELL_AURA_MOD_DISARM_OFFHAND) ||
        unit->HasAuraType(SPELL_AURA_MOD_DISARM_RANGED))
        mask |= 1ULL << MECHANIC_DISARM;

    if (unit->HasAuraWithMechanic(1ULL << MECHANIC_SLEEP))
        mask |= 1ULL << MECHANIC_SLEEP;

    if (unit->HasAuraWithMechanic(1ULL << MECHANIC_POLYMORPH))
        mask |= 1ULL << MECHANIC_POLYMORPH;

    if (unit->HasAuraWithMechanic(1ULL << MECHANIC_FREEZE))
        mask |= 1ULL << MECHANIC_FREEZE;

    if (unit->HasAuraWithMechanic(1ULL << MECHANIC_SNARE))
        mask |= 1ULL << MECHANIC_SNARE;

    if (unit->HasAuraWithMechanic(1ULL << MECHANIC_HORROR))
        mask |= 1ULL << MECHANIC_HORROR;

    if (unit->HasAuraWithMechanic(1ULL << MECHANIC_SAPPED))
        mask |= 1ULL << MECHANIC_SAPPED;

    if (unit->HasAuraWithMechanic(1ULL << MECHANIC_KNOCKOUT))
        mask |= 1ULL << MECHANIC_KNOCKOUT;

    if (IsCrowdControlledByAura(unit, MECHANIC_DISORIENTED, {SPELL_AURA_MOD_CONFUSE}))
        mask |= 1ULL << MECHANIC_DISORIENTED;

    if (unit->HasAuraWithMechanic(1ULL << MECHANIC_BANISH))
        mask |= 1ULL << MECHANIC_BANISH;

    return mask;
}

bool PvpHasAnyAura(Unit* unit, std::initializer_list<uint32> spellIds)
{
    if (!unit)
        return false;

    for (uint32 spellId : spellIds)
        if (unit->HasAura(spellId))
            return true;

    return false;
}

bool PvpSpellReady(Unit* unit, uint32 spellId)
{
    if (!unit || !unit->GetSpellHistory())
        return false;

    // Not every spell ID we know from retail exists in the 1.60.1 client data
    // (the PvP trinket, for example). SpellHistory::HasCooldown asserts when it
    // is handed an unknown spell, so treat an unknown spell as not ready.
    if (!sSpellMgr->GetSpellInfo(spellId, DIFFICULTY_NONE))
        return false;

    return !unit->GetSpellHistory()->HasCooldown(spellId);
}

bool PvpIsHealerClass(uint8 classId)
{
    return classId == CLASS_PRIEST || classId == CLASS_PALADIN || classId == CLASS_DRUID ||
           classId == CLASS_SHAMAN;
}

bool PvpIsCasterClass(uint8 classId)
{
    return classId == CLASS_MAGE || classId == CLASS_WARLOCK || classId == CLASS_PRIEST ||
           classId == CLASS_SHAMAN || classId == CLASS_DRUID || classId == CLASS_PALADIN;
}

bool PvpIsMeleeClass(uint8 classId)
{
    return classId == CLASS_WARRIOR || classId == CLASS_ROGUE;
}

bool PvpIsRangedClass(uint8 classId)
{
    return classId == CLASS_HUNTER || classId == CLASS_MAGE || classId == CLASS_WARLOCK;
}

PvpTargetState PvpTargetStateValue::Calculate()
{
    PvpTargetState state;

    Player* bot = botAI->GetBot();
    Unit* target = AI_VALUE(Unit*, "current target");
    auto usableTarget = [bot](Unit* unit)
    {
        return unit && unit->IsAlive() && unit->IsPlayer() && bot->IsValidAttackTarget(unit);
    };

    if (!usableTarget(target))
        target = AI_VALUE(Unit*, "enemy player target");
    if (!usableTarget(target))
        target = AI_VALUE(Unit*, "duel target");
    if (!usableTarget(target))
        return state;

    state.valid = true;
    state.isPlayer = true;
    state.guid = target->GetGUID();
    state.classId = target->GetClass();
    state.healthPct = uint32(target->GetHealthPct());
    state.manaPct = uint32(target->GetPowerPct(POWER_MANA));
    state.inCombat = target->IsInCombat();
    state.stealthed = target->HasStealthAura();
    state.hasLos = bot->IsWithinLOSInMap(target);
    state.distance = bot->GetDistance(target);

    state.ccMask = PvpMechanicMask(target);
    for (uint32 group = 0; group < DIMINISHING_MAX; ++group)
        state.drLevel[group] = uint8(target->GetDiminishing(DiminishingGroup(group)));

    FillCastState(target, state.casting, state.castSpellId, state.castSchoolMask, state.castRemainingMs,
                  state.castTotalMs, state.castInterruptible, bot);

    state.immunityMask = BuildImmunityMask(target);
    state.hasFearWard = target->HasAura(SPELL_FEAR_WARD);
    state.hasGroundingTotem = target->HasAura(SPELL_GROUNDING_TOTEM);
    state.hasTremorTotem = target->HasAura(SPELL_TREMOR_TOTEM);

    state.trinketReady = PvpSpellReady(target, SPELL_PVP_TRINKET);
    state.wotfReady = PvpSpellReady(target, SPELL_WILL_OF_THE_FORSAKEN);
    state.stoneformReady = PvpSpellReady(target, SPELL_STONEFORM);
    state.escapeArtistReady = PvpSpellReady(target, SPELL_ESCAPE_ARTIST);
    state.emfhReady = PvpSpellReady(target, SPELL_EVERY_MAN_FOR_HIMSELF);

    state.isHealer = PvpIsHealerClass(state.classId);
    state.isCaster = PvpIsCasterClass(state.classId);
    state.isMelee = PvpIsMeleeClass(state.classId);
    state.isRanged = PvpIsRangedClass(state.classId);

    return state;
}

PvpSelfState PvpSelfStateValue::Calculate()
{
    PvpSelfState state;

    Player* bot = botAI->GetBot();

    state.ccMask = PvpMechanicMask(bot);
    state.canAct = bot->IsAlive() && (state.ccMask & PVP_INCAPACITATE_MASK) == 0;
    state.silenced = bot->IsSilenced(SPELL_SCHOOL_MASK_ALL);

    bool castInterruptible = false;
    int32 castTotalMs = 0;
    FillCastState(bot, state.casting, state.castSpellId, state.castSchoolMask, state.castRemainingMs,
                  castTotalMs, castInterruptible, bot);

    state.healthPct = uint32(bot->GetHealthPct());
    state.manaPct = uint32(bot->GetPowerPct(POWER_MANA));
    state.inBattleground = bot->InBattleground();
    state.inDuel = bot->duel != nullptr;
    state.pvpFlagged = bot->IsPvP() || bot->IsFFAPvP();
    state.enemyPlayerNear = AI_VALUE(Unit*, "enemy player target") != nullptr;

    state.trinketReady = PvpSpellReady(bot, SPELL_PVP_TRINKET);
    state.wotfReady = PvpSpellReady(bot, SPELL_WILL_OF_THE_FORSAKEN);
    state.stoneformReady = PvpSpellReady(bot, SPELL_STONEFORM);
    state.escapeArtistReady = PvpSpellReady(bot, SPELL_ESCAPE_ARTIST);
    state.emfhReady = PvpSpellReady(bot, SPELL_EVERY_MAN_FOR_HIMSELF);

    state.hasFearWard = bot->HasAura(SPELL_FEAR_WARD);
    state.hasGroundingTotem = bot->HasAura(SPELL_GROUNDING_TOTEM);
    state.hasTremorTotem = bot->HasAura(SPELL_TREMOR_TOTEM);
    state.hasIceBarrier = bot->HasAura(SPELL_ICE_BARRIER);
    state.shapeshiftForm = uint8(bot->GetShapeshiftForm());

    return state;
}

Unit* PvpInterruptTargetValue::Calculate()
{
    PvpTargetState state = AI_VALUE(PvpTargetState, "pvp target state");
    if (!state.valid || !state.casting || !state.castInterruptible || state.castRemainingMs <= 0 ||
        state.castRemainingMs > 1500 || !state.hasLos || state.distance > 30.0f)
        return nullptr;

    return AI_VALUE(Unit*, "current target");
}

Unit* PvpDispelTargetValue::Calculate()
{
    Unit* target = AI_VALUE(Unit*, "current target");
    if (!target || !target->IsAlive() || !target->IsPlayer())
        return nullptr;

    return botAI->HasAuraToDispel(target, DISPEL_MAGIC) ? target : nullptr;
}
