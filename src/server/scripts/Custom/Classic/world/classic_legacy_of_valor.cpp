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

// Legacy of Valor (84124), the warrior's challenge at the Altar of Reverence (410158, Burning Steppes 39.6, 28).
//
// Live (Wowhead Forever, Icy Veins and NorgannonDB records): players talk to the altar, whose use bar reads "The golden
// hour graces us!"; the Revered Champion (208841, rare elite undead, level 60, Sunder Armor 11597, Deep Rend 418506,
// Whirlwind 459621) is seen within a few yards of it; the quest's text is "The spectral champion yields and motions
// toward the altar." and it is handed in at the altar. The client has the pieces: [DNT] Spawn Challenge 459620 summons
// the champion, and [DNT] Arena Victory 459623 offers the quest to its target (quest-start effect). Nothing in the client
// casts either one, and nothing on the realm did.
//
// Here: a warrior of level 55 or more who can take the quest uses the altar; the champion rises beside it and attacks.
// At 15% health it yields instead of dying: it stops fighting, turns friendly and casts Arena Victory on the warrior who
// fought it, then fades. One champion at a time at the altar.
//
// INFERRED: no record says what starts the challenge or when the champion yields. The trigger is the altar's own use
// (players are recorded talking to it), "the golden hour" is not read as a time window, the champion is summoned
// directly 6 yd from the altar (459620 summons at a nearby entry, TARGET_DEST_NEARBY_ENTRY, most likely the altar, but no
// condition row says which), and the yield is at 15% health.
// The ability timers are chosen, not recorded. SQL: sql/custom/world/2026_11_29_40_world_classic_legacy_of_valor.sql.

#include "ScriptMgr.h"
#include "Creature.h"
#include "GameObject.h"
#include "GameObjectAI.h"
#include "MotionMaster.h"
#include "ObjectAccessor.h"
#include "ObjectMgr.h"
#include "Player.h"
#include "QuestDef.h"
#include "ScriptedCreature.h"
#include "TemporarySummon.h"

namespace
{
enum LegacyOfValor
{
    QUEST_LEGACY_OF_VALOR       = 84124,
    NPC_REVERED_CHAMPION        = 208841,
    SPELL_ARENA_VICTORY         = 459623,   // offers 84124 to its target
    SPELL_SUNDER_ARMOR          = 11597,
    SPELL_DEEP_REND             = 418506,
    SPELL_WHIRLWIND             = 459621,
    MIN_LEVEL                   = 55,
    YIELD_PCT                   = 15,       // INFERRED
};

enum LegacyOfValorEvents
{
    EVENT_SUNDER_ARMOR = 1,
    EVENT_DEEP_REND,
    EVENT_WHIRLWIND,
    EVENT_FADE,
};

}

// 410158 Altar of Reverence: a warrior who can take Legacy of Valor calls the Revered Champion
struct classic_go_altar_of_reverence : public GameObjectAI
{
    classic_go_altar_of_reverence(GameObject* go) : GameObjectAI(go) { }

    bool OnGossipHello(Player* player) override
    {
        if (player->GetClass() != CLASS_WARRIOR || player->GetLevel() < MIN_LEVEL)
            return false;
        Quest const* quest = sObjectMgr->GetQuestTemplate(QUEST_LEGACY_OF_VALOR);
        if (!quest || player->GetQuestStatus(QUEST_LEGACY_OF_VALOR) != QUEST_STATUS_NONE || !player->CanTakeQuest(quest, false))
            return false;                       // the altar's own window: the turn-in
        if (me->FindNearestCreature(NPC_REVERED_CHAMPION, 60.0f, true))
            return true;                        // a challenge is already on

        Position spot = me->GetPosition();
        me->MovePosition(spot, 6.0f, float(M_PI) / 4);   // beside the altar (INFERRED)
        if (TempSummon* champion = me->SummonCreature(NPC_REVERED_CHAMPION, spot, TEMPSUMMON_TIMED_DESPAWN_OUT_OF_COMBAT, 2min))
        {
            champion->SetFacingToObject(player);
            if (champion->IsAIEnabled())
                champion->AI()->AttackStart(player);
        }
        return true;
    }
};

// 208841 Revered Champion: fights until 15% health, then yields and offers Legacy of Valor
struct classic_npc_revered_champion : public ScriptedAI
{
    classic_npc_revered_champion(Creature* creature) : ScriptedAI(creature) { }

    void Reset() override
    {
        _events.Reset();
        _yielded = false;
    }

    void JustEngagedWith(Unit* /*who*/) override
    {
        _events.ScheduleEvent(EVENT_SUNDER_ARMOR, 4s);
        _events.ScheduleEvent(EVENT_DEEP_REND, 7s);
        _events.ScheduleEvent(EVENT_WHIRLWIND, 12s);
    }

    void DamageTaken(Unit* attacker, uint32& damage, DamageEffectType /*damageType*/, SpellInfo const* /*spellInfo*/) override
    {
        if (_yielded)
        {
            damage = 0;
            return;
        }
        if (!me->HealthBelowPctDamaged(YIELD_PCT, damage))
            return;
        if (damage >= me->GetHealth())
            damage = me->GetHealth() - 1;
        Yield(attacker);
    }

    void UpdateAI(uint32 diff) override
    {
        _events.Update(diff);
        if (_yielded)
        {
            while (uint32 eventId = _events.ExecuteEvent())
                if (eventId == EVENT_FADE)
                    me->DespawnOrUnsummon();
            return;
        }

        if (!UpdateVictim())
            return;
        if (me->HasUnitState(UNIT_STATE_CASTING))
            return;

        while (uint32 eventId = _events.ExecuteEvent())
        {
            switch (eventId)
            {
                case EVENT_SUNDER_ARMOR:
                    DoCastVictim(SPELL_SUNDER_ARMOR);
                    _events.Repeat(8s, 10s);
                    break;
                case EVENT_DEEP_REND:
                    DoCastVictim(SPELL_DEEP_REND);
                    _events.Repeat(15s, 18s);
                    break;
                case EVENT_WHIRLWIND:
                    DoCastSelf(SPELL_WHIRLWIND);
                    _events.Repeat(14s, 18s);
                    break;
                default:
                    break;
            }
            if (me->HasUnitState(UNIT_STATE_CASTING))
                return;
        }
    }

private:
    void Yield(Unit* attacker)
    {
        _yielded = true;
        _events.Reset();
        me->InterruptNonMeleeSpells(false);
        me->RemoveAllAuras();
        me->SetFaction(FACTION_FRIENDLY);
        me->SetImmuneToAll(true);
        me->AttackStop();
        me->CombatStop(true);
        me->GetMotionMaster()->Clear();
        me->GetMotionMaster()->MoveIdle();

        Player* player = attacker ? attacker->GetCharmerOrOwnerPlayerOrPlayerItself() : nullptr;
        if (player && player->GetClass() == CLASS_WARRIOR && player->GetQuestStatus(QUEST_LEGACY_OF_VALOR) == QUEST_STATUS_NONE)
        {
            me->SetFacingToObject(player);
            me->CastSpell(player, SPELL_ARENA_VICTORY, true);
        }
        _events.ScheduleEvent(EVENT_FADE, 30s);
    }

    EventMap _events;
    bool _yielded = false;
};

void AddSC_classic_legacy_of_valor()
{
    RegisterGameObjectAI(classic_go_altar_of_reverence);
    RegisterCreatureAI(classic_npc_revered_champion);
}
