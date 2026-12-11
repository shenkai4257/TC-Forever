/*
 * This file is part of the mod-playerbots module for AzerothCore. See AUTHORS file for Copyright
 * information; released under GNU GPL v2 license, redistribute/modify under version 2 of the License,
 * or (at your option) any later version.
 */

#ifndef PLAYERBOTS_PVPCOMBATSTATE_H
#define PLAYERBOTS_PVPCOMBATSTATE_H

#include "ObjectGuid.h"
#include "SharedDefines.h"
#include "Value.h"
#include <array>
#include <initializer_list>

class Player;
class PlayerbotAI;
class Unit;

// Full immunities that make damage pointless. Damage reduction (Deterrence, Barkskin) is not
// included: those change the burst decision, not whether the target can be hit at all.
enum PvpTargetImmunity : uint32
{
    PVP_IMMUNE_ICE_BLOCK     = 1u << 0,
    PVP_IMMUNE_DIVINE_SHIELD = 1u << 1,
    PVP_IMMUNE_BOP           = 1u << 2,
    PVP_IMMUNE_FREEDOM       = 1u << 3,
    PVP_IMMUNE_DETERRENCE    = 1u << 4,
    PVP_IMMUNE_BARKSKIN      = 1u << 5,
    PVP_IMMUNE_SOUL_LINK     = 1u << 6,
    PVP_IMMUNE_SACRIFICE     = 1u << 7,
};

// CC that any damage breaks. Stun/fear/charm/root are not here: stun and charm are not broken by
// damage, fear has a 10% max-health budget, and root is a movement control only.
inline constexpr uint64 PVP_BREAKABLE_CC_MASK =
    (1ULL << MECHANIC_POLYMORPH) | (1ULL << MECHANIC_SAPPED) | (1ULL << MECHANIC_FREEZE) |
    (1ULL << MECHANIC_SLEEP) | (1ULL << MECHANIC_KNOCKOUT) | (1ULL << MECHANIC_DISORIENTED);

// CC that stops the bot from acting (moving/casting/attacking). Silence and disarm are separate:
// a silenced caster can still move and melee, a disarmed melee can still cast.
inline constexpr uint64 PVP_INCAPACITATE_MASK =
    (1ULL << MECHANIC_STUN) | (1ULL << MECHANIC_FEAR) | (1ULL << MECHANIC_CHARM) |
    (1ULL << MECHANIC_SLEEP) | (1ULL << MECHANIC_POLYMORPH) | (1ULL << MECHANIC_FREEZE) |
    (1ULL << MECHANIC_HORROR) | (1ULL << MECHANIC_KNOCKOUT) | (1ULL << MECHANIC_SAPPED) |
    (1ULL << MECHANIC_DISORIENTED);

struct PvpTargetState
{
    ObjectGuid guid;
    bool valid = false;
    bool isPlayer = false;
    uint8 classId = 0;
    uint32 healthPct = 100;
    uint32 manaPct = 100;
    bool inCombat = false;
    bool stealthed = false;
    bool hasLos = false;
    float distance = 0.0f;

    uint64 ccMask = 0;
    std::array<uint8, DIMINISHING_MAX> drLevel{};

    bool casting = false;
    uint32 castSpellId = 0;
    uint32 castSchoolMask = 0;
    int32 castRemainingMs = 0;
    int32 castTotalMs = 0;
    bool castInterruptible = false;

    uint32 immunityMask = 0;
    bool hasFearWard = false;
    bool hasGroundingTotem = false;
    bool hasTremorTotem = false;

    bool trinketReady = false;
    bool wotfReady = false;
    bool stoneformReady = false;
    bool escapeArtistReady = false;
    bool emfhReady = false;

    bool isHealer = false;
    bool isCaster = false;
    bool isMelee = false;
    bool isRanged = false;

    bool HasCc(uint32 mechanic) const { return (ccMask & (1ULL << mechanic)) != 0; }
    bool HasImmunity(PvpTargetImmunity immunity) const { return (immunityMask & immunity) != 0; }
    bool IsBreakableCc() const { return (ccMask & PVP_BREAKABLE_CC_MASK) != 0; }
    bool IsIncapacitated() const { return (ccMask & PVP_INCAPACITATE_MASK) != 0; }
};

struct PvpSelfState
{
    uint64 ccMask = 0;
    bool canAct = true;
    bool silenced = false;
    bool casting = false;
    uint32 castSpellId = 0;
    uint32 castSchoolMask = 0;
    int32 castRemainingMs = 0;
    uint32 healthPct = 100;
    uint32 manaPct = 100;

    bool inBattleground = false;
    bool inDuel = false;
    bool pvpFlagged = false;
    bool enemyPlayerNear = false;

    bool trinketReady = false;
    bool wotfReady = false;
    bool stoneformReady = false;
    bool escapeArtistReady = false;
    bool emfhReady = false;

    bool hasFearWard = false;
    bool hasGroundingTotem = false;
    bool hasTremorTotem = false;
    bool hasIceBarrier = false;

    uint8 shapeshiftForm = 0;

    bool HasCc(uint32 mechanic) const { return (ccMask & (1ULL << mechanic)) != 0; }
    bool IsIncapacitated() const { return !canAct; }
    bool IsInPvPContext() const { return inBattleground || inDuel || enemyPlayerNear; }
};

class PvpTargetStateValue : public CalculatedValue<PvpTargetState>
{
public:
    PvpTargetStateValue(PlayerbotAI* botAI) : CalculatedValue<PvpTargetState>(botAI, "pvp target state", 250) {}

    PvpTargetState Calculate() override;
};

class PvpSelfStateValue : public CalculatedValue<PvpSelfState>
{
public:
    PvpSelfStateValue(PlayerbotAI* botAI) : CalculatedValue<PvpSelfState>(botAI, "pvp self state", 250) {}

    PvpSelfState Calculate() override;
};

class PvpInterruptTargetValue : public UnitCalculatedValue
{
public:
    PvpInterruptTargetValue(PlayerbotAI* botAI) : UnitCalculatedValue(botAI, "pvp interrupt target", 100) {}

    Unit* Calculate() override;
};

class PvpDispelTargetValue : public UnitCalculatedValue
{
public:
    PvpDispelTargetValue(PlayerbotAI* botAI) : UnitCalculatedValue(botAI, "pvp dispel target", 500) {}

    Unit* Calculate() override;
};

uint64 PvpMechanicMask(Unit* unit);
bool PvpHasAnyAura(Unit* unit, std::initializer_list<uint32> spellIds);
bool PvpSpellReady(Unit* unit, uint32 spellId);
bool PvpIsHealerClass(uint8 classId);
bool PvpIsCasterClass(uint8 classId);
bool PvpIsMeleeClass(uint8 classId);
bool PvpIsRangedClass(uint8 classId);

#endif
