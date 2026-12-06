/*
 * This file is part of the mod-playerbots module for AzerothCore. See AUTHORS file for Copyright
 * information; released under GNU GPL v2 license, redistribute/modify under version 2 of the License,
 * or (at your option) any later version.
 */

#include "WarriorTriggers.h"
#include "SpellHistory.h"
#include "Playerbots.h"

bool CombatStanceMonitorTrigger::IsActive()
{
    // In combat the tank needs Defensive Stance; out of combat Battle Stance keeps the pull opener
    // ready (and restores the stance a revive wipes).
    if (bot->IsInCombat())
        return !botAI->HasAura("defensive stance", bot);

    return !botAI->HasAura("battle stance", bot);
}

bool BloodrageBuffTrigger::IsActive()
{
    // In combat only. Bloodrage costs no target and produces rage, so at full health with an empty
    // rage bar it fired on the pull - and entering combat that way takes Charge away (Charge needs
    // the caster to be out of combat), leaving the tank to walk up to every pack. The pull has to
    // start with a free Charge, which is also the only moment Charge can be used at all.
    if (!bot->IsInCombat())
        return false;

    // It is a cooldown that hands out free rage (10 at once, 10 over 10 s), so it is wasted while
    // the bar is nearly full but should not wait for it to drop under 20 either. V2 opens the same
    // window at 70 (Apl_Classic_Warrior.cpp: ShouldBloodrage).
    return AI_VALUE2(uint8, "health", "self target") >= sPlayerbotAIConfig.MediumHealth &&
           AI_VALUE2(uint8, "rage", "self target") < 70;
}

bool BattleShoutTrigger::IsActive()
{
    if (!BuffTrigger::IsActive())
        return false;

    uint32 battleShoutSpellId = AI_VALUE2(uint32, "spell id", "battle shout");
    if (!battleShoutSpellId)
        return false;

    SpellInfo const* bsInfo = sSpellMgr->GetSpellInfo(battleShoutSpellId, DIFFICULTY_NONE);
    if (!bsInfo)
        return false;

    int32 bsApValue = 0;
    for (uint8 eff = 0; eff < bsInfo->GetEffects().size(); ++eff)
    {
        if (GetEffectOrDefault(bsInfo, SpellEffIndex(eff)).ApplyAuraName == SPELL_AURA_MOD_ATTACK_POWER)
        {
            bsApValue = GetEffectOrDefault(bsInfo, SpellEffIndex(eff)).BasePoints + 1;
            break;
        }
    }
    if (!bsApValue)
        return false;

    // 1.60 has no Commanding Presence talent (WotLK): the shout AP value is used as-is.
    int32 effectiveBsAp = bsApValue;

    static char const* blessingNames[] = {
        "blessing of might", "greater blessing of might", nullptr
    };
    for (int i = 0; blessingNames[i] != nullptr; ++i)
    {
        Aura* bom = botAI->GetAura(blessingNames[i], bot);
        if (!bom)
            continue;

        SpellInfo const* bomInfo = bom->GetSpellInfo();
        if (!bomInfo)
            continue;

        for (uint8 eff = 0; eff < bomInfo->GetEffects().size(); ++eff)
        {
            if (GetEffectOrDefault(bomInfo, SpellEffIndex(eff)).ApplyAuraName == SPELL_AURA_MOD_ATTACK_POWER)
            {
                int32 bomApValue = GetEffectOrDefault(bomInfo, SpellEffIndex(eff)).BasePoints + 1;
                if (bomApValue >= effectiveBsAp)
                    return false;
                break;
            }
        }
    }

    return true;
}

bool ChargeTrigger::IsActive()
{
    if (bot->IsInCombat())
        return false;

    Unit* target = AI_VALUE(Unit*, "current target");
    if (!target || !target->IsAlive())
        return false;

    float const distance = bot->GetExactDist(target);
    return distance >= 8.0f && distance <= 25.0f;
}

bool WhirlwindDanceTrigger::IsActive()
{
    // Already in the stance the whirlwind needs: nothing to swap for.
    if (botAI->HasAura("berserker stance", bot))
        return false;

    Unit* target = AI_VALUE(Unit*, "current target");
    if (!target || !target->IsAlive())
        return false;

    // Only worth a stance swap (and its global cooldown) when the whirlwind will actually happen.
    return botAI->CanCastSpell("whirlwind", target);
}

bool WhirlwindDanceReturnTrigger::IsActive()
{
    if (!botAI->HasAura("berserker stance", bot))
        return false;

    Unit* target = AI_VALUE(Unit*, "current target");
    if (!target || !target->IsAlive())
        return true;

    // Whirlwind went on cooldown (or ran out of rage): back to Battle Stance, where Charge,
    // Overpower and Sweeping Strikes live.
    return !botAI->CanCastSpell("whirlwind", target);
}
