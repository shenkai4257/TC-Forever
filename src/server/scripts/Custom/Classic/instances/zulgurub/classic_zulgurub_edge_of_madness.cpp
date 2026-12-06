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

// Zul'Gurub, Edge of Madness: Gurubashi Mojo Madness (19931) opens the Brazier of Madness (180327, lock 1619) with
// its spell Extinguish (24264), and the madness boss of the fortnight rises beside it. Nothing on the realm did that:
// the instance script picks a boss, but its SpawnRandomBoss() is the VMaNGOS one, which VMaNGOS left switched off.
//
// The boss is the one whose game event (29 Gri'lek, 30 Hazza'rah, 31 Renataki, 32 Wushoolay) is active: each event
// shows its own brazier, so the boss always matches the brazier players see. It rises where VMaNGOS's switched-off
// SpawnRandomBoss() would have put it (-11901.45, -1906.337, 65.37), with its green ghost visual (25039). One boss per
// instance: none while one stands alive, and none once the instance's random boss is done (its death sets
// CLASSIC_ZG_TYPE_RANDOM_BOSS to DONE, and GetData then answers 0).
//
// INFERRED: no sniff or source says how live brings the boss in; the spot is VMaNGOS's, the trigger is the item's
// own spell. Spell row: sql/custom/world/2026_11_29_41_world_classic_zg_edge_of_madness.sql.

#include "ScriptMgr.h"
#include "Creature.h"
#include "GameEventMgr.h"
#include "GameObject.h"
#include "InstanceScript.h"
#include "Map.h"
#include "Player.h"
#include "SpellScript.h"
#include "TemporarySummon.h"
#include "classic_zulgurub.h"

namespace
{
constexpr uint32 GO_BRAZIER_OF_MADNESS = 180327;
constexpr uint32 SPELL_GREEN_GHOST_VISUAL = 25039;
Position const MadnessBossSpot = { -11901.45f, -1906.337f, 65.37f, 0.855f };

// game_event 29-32: "Edge of Madness, <boss>"
uint32 ActiveMadnessBoss()
{
    struct { uint16 event; uint32 boss; } const rotation[] =
    {
        { 29, CLASSIC_ZG_BOSS_ENTRY_GRILEK },
        { 30, CLASSIC_ZG_BOSS_ENTRY_HAZZARAH },
        { 31, CLASSIC_ZG_BOSS_ENTRY_RENATAKI },
        { 32, CLASSIC_ZG_BOSS_ENTRY_WUSHOOLAY },
    };
    for (auto const& r : rotation)
        if (sGameEventMgr->IsActiveEvent(r.event))
            return r.boss;
    return 0;
}

bool MadnessBossStands(GameObject const* near)
{
    for (uint32 entry = CLASSIC_ZG_BOSS_ENTRY_GRILEK; entry <= CLASSIC_ZG_BOSS_ENTRY_WUSHOOLAY; ++entry)
        if (near->FindNearestCreature(entry, 100.0f, true))
            return true;
    return false;
}
}

// 24264 Extinguish (Gurubashi Mojo Madness): opens the Brazier of Madness
class classic_spell_zg_brazier_of_madness : public SpellScript
{
    void HandleOpen(SpellEffIndex /*effIndex*/)
    {
        GameObject* brazier = GetHitGObj();
        if (!brazier || brazier->GetEntry() != GO_BRAZIER_OF_MADNESS)
            return;

        InstanceScript* instance = brazier->GetInstanceScript();
        if (!instance || !instance->GetData(CLASSIC_ZG_TYPE_RANDOM_BOSS))   // 0: this instance's madness boss is dead
            return;
        if (MadnessBossStands(brazier))
            return;

        uint32 boss = ActiveMadnessBoss();
        if (!boss)
            boss = instance->GetData(CLASSIC_ZG_TYPE_RANDOM_BOSS);
        instance->SetData(CLASSIC_ZG_TYPE_RANDOM_BOSS, boss);

        if (Creature* summoned = brazier->SummonCreature(boss, MadnessBossSpot, TEMPSUMMON_MANUAL_DESPAWN))
            summoned->CastSpell(summoned, SPELL_GREEN_GHOST_VISUAL, true);
    }

    void Register() override
    {
        OnEffectHitTarget += SpellEffectFn(classic_spell_zg_brazier_of_madness::HandleOpen, EFFECT_0, SPELL_EFFECT_OPEN_LOCK);
    }
};

void AddSC_classic_zulgurub_edge_of_madness()
{
    RegisterSpellScript(classic_spell_zg_brazier_of_madness);
}
