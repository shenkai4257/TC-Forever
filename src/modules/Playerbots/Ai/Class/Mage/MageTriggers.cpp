/*
 * This file is part of the mod-playerbots module for AzerothCore. See AUTHORS file for Copyright
 * information; released under GNU GPL v2 license, redistribute/modify under version 2 of the License,
 * or (at your option) any later version.
 */

#include "MageTriggers.h"
#include "DynamicObject.h"
#include "MageActions.h"
#include "Player.h"
#include "PlayerbotAIConfig.h"
#include "Playerbots.h"
#include "PvpCombatState.h"
#include "ServerFacade.h"
#include "Spell.h"
#include "SpellAuraEffects.h"
#include "TargetValue.h"
#include "Value.h"

// Firestarter walks a mage to melee for Blast Wave and gives up Frost Nova and Blink Back for it.
static bool CanFirestarterUseBlastWave(PlayerbotAI* botAI)
{
    AiObjectContext* context = botAI->GetAiObjectContext();
    return !CastKnockbackSpellAction::IsBlocked(botAI->GetBot(), 0) &&
           AI_VALUE2(uint32, "spell id", "blast wave") && AI_VALUE2(bool, "spell cast useful", "blast wave");
}

bool BlastWaveOffCdTrigger::IsActive()
{
    return CanFirestarterUseBlastWave(botAI) && SpellNoCooldownTrigger::IsActive();
}

bool NoFirestarterStrategyTrigger::IsActive()
{
    return !botAI->HasStrategy("firestarter", BOT_STATE_COMBAT) || !CanFirestarterUseBlastWave(botAI);
}

bool ArcaneIntellectTrigger::IsActive()
{
    return BuffTrigger::IsActive() && !botAI->HasAura("arcane brilliance", GetTarget());
}

bool MageArmorTrigger::IsActive()
{
    Unit* target = GetTarget();
    return botAI->HasSpell("mage armor") && !botAI->HasAura("mage armor", target) &&
           !botAI->HasAura("ice armor", target) && !botAI->HasAura("frost armor", target);
}


bool FrostNovaOnTargetTrigger::IsActive()
{
    Unit* target = GetTarget();
    if (!target || !target->IsAlive() || !target->IsInWorld())
        return false;

    return botAI->HasAura(spell, target);
}

bool FrostbiteOnTargetTrigger::IsActive()
{
    Unit* target = GetTarget();
    if (!target || !target->IsAlive() || !target->IsInWorld())
        return false;

    return botAI->HasAura(spell, target);
}



const std::unordered_set<uint32> FlamestrikeNearbyTrigger::FLAMESTRIKE_SPELL_IDS = {
    2120, 2121, 8422, 8423, 10215, 10216, 27086, 42925, 42926
};

bool FlamestrikeNearbyTrigger::IsActive()
{
    for (uint32 spellId : FLAMESTRIKE_SPELL_IDS)
    {
        Aura* aura = bot->GetAura(spellId, bot->GetGUID());
        if (!aura)
            continue;

        // Classic ground spells (flamestrike included) create an area trigger plus a periodic dummy
        // aura on the caster instead of a dynobj-owned aura: there is no ground position to measure,
        // and calling GetDynobjOwner on a unit aura trips its assert.
        if (aura->GetType() != DYNOBJ_AURA_TYPE)
            continue;

        DynamicObject* dynObj = aura->GetDynobjOwner();
        if (!dynObj)
            continue;

        float dist = bot->GetDistance2d(dynObj->GetPositionX(), dynObj->GetPositionY());
        if (dist <= radius)
            return true;
    }
    return false;
}

bool ImprovedScorchTrigger::IsActive()
{
    Unit* target = GetTarget();
    if (!target || !target->IsAlive() || !target->IsInWorld())
        return false;

    static const uint32 ImprovedScorchExclusiveDebuffs[] = {// Shadow Mastery
                                                            17794, 17797, 17798, 17799, 17800,
                                                            // Winter's Chill
                                                            12579,
                                                            // Improved Scorch
                                                            22959};

    for (uint32 spellId : ImprovedScorchExclusiveDebuffs)
    {
        if (target->HasAura(spellId))
            return false;
    }

    return DebuffTrigger::IsActive();
}

const std::unordered_set<uint32> BlizzardChannelCheckTrigger::BLIZZARD_SPELL_IDS = {
    10,     // Blizzard Rank 1
    6141,   // Blizzard Rank 2
    8427,   // Blizzard Rank 3
    10185,  // Blizzard Rank 4
    10186,  // Blizzard Rank 5
    10187,  // Blizzard Rank 6
    27085,  // Blizzard Rank 7
    42938,  // Blizzard Rank 8
    42939   // Blizzard Rank 9
};

bool BlizzardChannelCheckTrigger::IsActive()
{
    if (Spell* spell = bot->GetCurrentSpell(CURRENT_CHANNELED_SPELL);
        spell && BLIZZARD_SPELL_IDS.count(spell->m_spellInfo->Id))
    {
        return !HasEnoughAoeTargets(botAI, bot->GetPosition(), sPlayerbotAIConfig.SightDistance, minEnemies);
    }

    return false;
}

bool MagePvpPolymorphTrigger::IsActive()
{
    PvpTargetState target = AI_VALUE(PvpTargetState, "pvp target state");
    if (!target.valid || target.IsIncapacitated() || target.IsBreakableCc() ||
        target.HasCc(MECHANIC_POLYMORPH) || target.HasImmunity(PVP_IMMUNE_ICE_BLOCK) ||
        target.HasImmunity(PVP_IMMUNE_DIVINE_SHIELD) || target.HasImmunity(PVP_IMMUNE_BOP))
        return false;

    return target.drLevel[DIMINISHING_POLYMORPH] <= uint8(DIMINISHING_LEVEL_2);
}

bool MagePvpIceBlockTrigger::IsActive()
{
    constexpr uint32 SPELL_ICE_BLOCK = 11958;
    PvpSelfState self = AI_VALUE(PvpSelfState, "pvp self state");
    PvpTargetState target = AI_VALUE(PvpTargetState, "pvp target state");
    if (!self.IsInPvPContext() || !self.canAct || !bot->HasSpell(SPELL_ICE_BLOCK) ||
        !PvpSpellReady(bot, SPELL_ICE_BLOCK))
        return false;

    if (self.healthPct <= 35)
        return true;

    // Pre-empt the melee opener rather than waiting for the stun: Ice Block cannot be pressed
    // while stunned, so it has to be committed before the rogue connects.
    return target.valid && target.isMelee && target.distance <= 8.0f && self.healthPct <= 70;
}

bool MagePvpColdSnapTrigger::IsActive()
{
    constexpr uint32 SPELL_COLD_SNAP = 12472;
    constexpr uint32 SPELL_ICE_BLOCK = 11958;
    constexpr uint32 SPELL_ICE_BARRIER = 11426;
    constexpr uint32 SPELL_FROST_NOVA = 122;

    PvpSelfState self = AI_VALUE(PvpSelfState, "pvp self state");
    PvpTargetState target = AI_VALUE(PvpTargetState, "pvp target state");
    if (!self.IsInPvPContext() || !self.canAct || !target.valid || !bot->HasSpell(SPELL_COLD_SNAP) ||
        !PvpSpellReady(bot, SPELL_COLD_SNAP))
        return false;

    return !PvpSpellReady(bot, SPELL_ICE_BLOCK) || !PvpSpellReady(bot, SPELL_ICE_BARRIER) ||
           !PvpSpellReady(bot, SPELL_FROST_NOVA);
}

bool MagePvpShieldTrigger::IsActive()
{
    constexpr uint32 SPELL_ICE_BARRIER = 11426;
    PvpSelfState self = AI_VALUE(PvpSelfState, "pvp self state");
    return self.IsInPvPContext() && self.enemyPlayerNear && !self.hasIceBarrier &&
           bot->HasSpell(SPELL_ICE_BARRIER) && PvpSpellReady(bot, SPELL_ICE_BARRIER);
}
