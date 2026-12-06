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

// Classic 1.60: vanilla Stormwind Stockade (map 34). Replaces TC's instance_the_stockade (Cataclysm encounters
// 1144-1146 that the Classic client does not have) with the five vanilla bosses; all of them run SmartAI, so the boss
// states come from ClassicDungeonEncounterTracker.

#include "ScriptMgr.h"
#include "Creature.h"
#include "InstanceScript.h"
#include "Map.h"
#include "ScriptedCreature.h"
#include "Containers.h"
#include "CreatureGroups.h"
#include "Log.h"
#include "classic_dungeon_encounter_tracker.h"

namespace
{
constexpr uint32 CLASSIC_STOCKADE_MAP_ID = 34;

// Classic 1.60: TC boss states for the DungeonEncounter.db2 encounters of The Stockade (map 34), driven by
// ClassicDungeonEncounterTracker (boss kill credit, encounter start / end, instance lock)
enum ClassicTheStockadeEncounterBosses : uint32
{
    CSTK_ENC_TARGORR = 0,
    CSTK_ENC_KAM_DEEPFURY = 1,
    CSTK_ENC_HAMHOCK = 2,
    CSTK_ENC_DEXTREN_WARD = 3,
    CSTK_ENC_BAZIL_THREDD = 4,
    CSTK_ENC_MAX
};

constexpr ClassicDungeonBossEntry ClassicTheStockadeEncounterBossEntries[] =
{
    { CSTK_ENC_TARGORR, 1696 }, // Targorr the Dread
    { CSTK_ENC_KAM_DEEPFURY, 1666 }, // Kam Deepfury
    { CSTK_ENC_HAMHOCK, 1717 }, // Hamhock
    { CSTK_ENC_DEXTREN_WARD, 1663 }, // Dextren Ward
    { CSTK_ENC_BAZIL_THREDD, 1716 } // Bazil Thredd
};
}

class classic_instance_the_stockade : public InstanceMapScript
{
public:
    classic_instance_the_stockade() : InstanceMapScript("classic_instance_the_stockade", CLASSIC_STOCKADE_MAP_ID) { }

    struct classic_instance_the_stockade_InstanceScript : public InstanceScript
    {
        classic_instance_the_stockade_InstanceScript(InstanceMap* map) : InstanceScript(map)
        {
            SetHeaders("CSTK");
            SetBossNumber(CSTK_ENC_MAX);
            static constexpr DungeonEncounterData encounters[] =
            {
                { CSTK_ENC_TARGORR, {{ 2756 }} },
                { CSTK_ENC_KAM_DEEPFURY, {{ 2757 }} },
                { CSTK_ENC_HAMHOCK, {{ 2758 }} },
                { CSTK_ENC_DEXTREN_WARD, {{ 2759 }} },
                { CSTK_ENC_BAZIL_THREDD, {{ 2760 }} }
            };
            LoadDungeonEncounterData(encounters);
        }

        ClassicDungeonEncounterTracker _encounterTracker{ *this, ClassicTheStockadeEncounterBossEntries };

        void OnCreatureCreate(Creature* creature) override
        {
            InstanceScript::OnCreatureCreate(creature);
            _encounterTracker.OnCreatureCreate(creature);
        }

        void OnCreatureRemove(Creature* creature) override
        {
            InstanceScript::OnCreatureRemove(creature);
            _encounterTracker.OnCreatureRemove(creature);
        }

        void OnUnitDeath(Unit* unit) override
        {
            _encounterTracker.OnUnitDeath(unit);
        }

        void Update(uint32 diff) override
        {
            _encounterTracker.Update(diff);
        }
    };

    InstanceScript* GetInstanceScript(InstanceMap* map) const override
    {
        return new classic_instance_the_stockade_InstanceScript(map);
    }
};

// Hamhock (1717). Live (11-28 capture, encounter 2758): Bloodlust (6742) at 8.8 s and again 8.6 s later, both times on one of his
// Defias Insurgents (1715, two stand in his formation), and Chain Lightning (421) on the player at 10.0 s. His SmartAI cast
// Bloodlust on himself; a SmartAI creature target picks dead Insurgents too, so the cast would fail once one was down. Here the
// target is a random living Insurgent of his own formation that lacks the buff (a third Insurgent of the next pack stands 24 yd
// off). While every living Insurgent still has the buff he waits and tries again in 2 s (af179: the fallback put two of six casts
// on himself; live shows only Insurgents). With no Insurgent alive he buffs himself (INFERRED: no live data on a lone Hamhock).
// Each cast is logged (scripts, INFO) with its target and result.
enum ClassicHamhock : uint32
{
    NPC_HAMHOCK_DEFIAS_INSURGENT    = 1715,
    SPELL_HAMHOCK_BLOODLUST         = 6742,
    SPELL_HAMHOCK_CHAIN_LIGHTNING   = 421,

    EVENT_HAMHOCK_BLOODLUST         = 1,
    EVENT_HAMHOCK_CHAIN_LIGHTNING
};

constexpr float HamhockBloodlustRange = 30.0f;

struct classic_npc_hamhock : public ScriptedAI
{
    classic_npc_hamhock(Creature* creature) : ScriptedAI(creature) { }

    void Reset() override
    {
        _events.Reset();
    }

    void JustEngagedWith(Unit* /*who*/) override
    {
        _events.ScheduleEvent(EVENT_HAMHOCK_BLOODLUST, 8s, 10s);
        _events.ScheduleEvent(EVENT_HAMHOCK_CHAIN_LIGHTNING, 9s, 11s);
    }

    Unit* SelectBloodlustTarget() const
    {
        // nullptr: every living Insurgent of his pack is still buffed
        std::list<Creature*> insurgents;
        me->GetCreatureListWithEntryInGrid(insurgents, NPC_HAMHOCK_DEFIAS_INSURGENT, HamhockBloodlustRange);
        CreatureGroup* formation = me->GetFormation();
        std::erase_if(insurgents, [formation](Creature* c) { return !c->IsAlive() || (formation && !formation->HasMember(c)); });
        if (insurgents.empty())
            return me->HasAura(SPELL_HAMHOCK_BLOODLUST) ? nullptr : me;
        std::erase_if(insurgents, [](Creature const* c) { return c->HasAura(SPELL_HAMHOCK_BLOODLUST); });
        if (insurgents.empty())
            return nullptr;
        return Trinity::Containers::SelectRandomContainerElement(insurgents);
    }

    void UpdateAI(uint32 diff) override
    {
        if (!UpdateVictim())
            return;

        _events.Update(diff);
        if (me->HasUnitState(UNIT_STATE_CASTING))
            return;

        while (uint32 eventId = _events.ExecuteEvent())
        {
            switch (eventId)
            {
                case EVENT_HAMHOCK_BLOODLUST:
                {
                    Unit* target = SelectBloodlustTarget();
                    if (!target)
                    {
                        _events.Repeat(2s);
                        break;
                    }
                    SpellCastResult const result = DoCast(target, SPELL_HAMHOCK_BLOODLUST);
                    TC_LOG_INFO("scripts", "[hamhock] {} casts Bloodlust {} on {} {}: result {}", me->GetGUID().ToString(), SPELL_HAMHOCK_BLOODLUST,
                        target->GetName(), target->GetGUID().ToString(), uint32(result));
                    _events.Repeat(8s, 10s);
                    break;
                }
                case EVENT_HAMHOCK_CHAIN_LIGHTNING:
                    DoCastVictim(SPELL_HAMHOCK_CHAIN_LIGHTNING);
                    _events.Repeat(12s, 19s);
                    break;
                default:
                    break;
            }
            if (me->HasUnitState(UNIT_STATE_CASTING))
                return;
        }
    }

private:
    EventMap _events;
};

void AddSC_classic_instance_the_stockade()
{
    new classic_instance_the_stockade();
    RegisterCreatureAI(classic_npc_hamhock);
}
