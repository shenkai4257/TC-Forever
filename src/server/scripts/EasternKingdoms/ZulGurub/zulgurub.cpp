/*
 * This file is part of the TrinityCore Project. See AUTHORS file for Copyright information
 *
 * This program is free software; you can redistribute it and/or modify it
 * under the terms of the GNU General Public License as published by the
 * Free Software Foundation; either version 2 of the License, or (at your
 * option) any later version.
 *
 * This program is distributed in the hope that it will be useful, but WITHOUT
 * ANY WARRANTY; without even the implied warranty of MERCHANTABILITY or
 * FITNESS FOR A PARTICULAR PURPOSE. See the GNU General Public License for
 * more details.
 *
 * You should have received a copy of the GNU General Public License along
 * with this program. If not, see <http://www.gnu.org/licenses/>.
 */

#include "ScriptMgr.h"
#include "Containers.h"
#include "SpellScript.h"
#include "zulgurub.h"
#include "Unit.h"

enum PoisonousBlood
{
    SPELL_POISONOUS_BLOOD     = 24321
};

// 24320 - Poisonous Blood
class spell_zulgurub_poisonous_blood : public SpellScript
{
    bool Validate(SpellInfo const* /*spellInfo*/) override
    {
        return ValidateSpellInfo({ SPELL_POISONOUS_BLOOD });
    }

    void HandleScript(SpellEffIndex /*effIndex*/)
    {
        GetHitUnit()->CastSpell(GetHitUnit(), SPELL_POISONOUS_BLOOD);
    }

    void Register() override
    {
        OnEffectHitTarget += SpellEffectFn(spell_zulgurub_poisonous_blood::HandleScript, EFFECT_0, SPELL_EFFECT_SCRIPT_EFFECT);
    }
};

enum AxeFlurry
{
    SPELL_AXE_FLURRY      = 24020
};

// 24019 - Axe Flurry
// The Gurubashi Axe Thrower's 10 s spin (24018) triggers this every second. Each pulse throws one axe (24020: damage and a
// 2 s knockdown) at one enemy within the spell's 30 yards, not at every enemy: players describe the axes picking on a few
// people in turn, while the rest of the group fights on. Hitting everyone each second kept the whole group stunned to a wipe.
// INFERRED: one axe per pulse. The spell data sets no target limit (the 30 yd area is the server's to narrow), and no
// source states the exact count; "a tendency to pick on the same few people" (Wowhead Classic comments) rules out all.
class spell_zulgurub_axe_flurry : public SpellScript
{
    bool Validate(SpellInfo const* /*spellInfo*/) override
    {
        return ValidateSpellInfo({ SPELL_AXE_FLURRY });
    }

    void FilterTargets(std::list<WorldObject*>& targets)
    {
        if (targets.size() > 1)
            Trinity::Containers::RandomResize(targets, 1);
    }

    void HandleDummy(SpellEffIndex /*effIndex*/)
    {
        GetCaster()->CastSpell(GetHitUnit(), SPELL_AXE_FLURRY, true);
    }

    void Register() override
    {
        OnObjectAreaTargetSelect += SpellObjectAreaTargetSelectFn(spell_zulgurub_axe_flurry::FilterTargets, EFFECT_0, TARGET_UNIT_SRC_AREA_ENEMY);
        OnEffectHitTarget += SpellEffectFn(spell_zulgurub_axe_flurry::HandleDummy, EFFECT_0, SPELL_EFFECT_DUMMY);
    }
};

void AddSC_zulgurub()
{
    RegisterSpellScript(spell_zulgurub_poisonous_blood);
    RegisterSpellScript(spell_zulgurub_axe_flurry);
}
