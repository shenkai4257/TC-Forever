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

// Classic 1.60 port of VMaNGOS src/scripts/eastern_kingdoms/eastern_plaguelands/eastern_plaguelands.cpp (ScriptDev2 lineage, GPL-2)
// Ported: npc_eris_havenfire (quest 7622 The Balance of Light) + npc_eris_havenfire_peasant (summoned-only, required by the
// event), go_darrowshire_trigger + npc_joseph_redpath (quest 5721 The Battle of Darrowshire), go_mark_of_detonation
// (quest 6041), npc_guard_didier, npc_caravan_mule.
// Not ported (not requested): npc_demetria.

#include "ScriptMgr.h"
#include "CreatureGroups.h"
#include "GameObject.h"
#include "GameObjectAI.h"
#include "Map.h"
#include "MotionMaster.h"
#include "ObjectAccessor.h"
#include "Player.h"
#include "QuaternionData.h"
#include "QuestDef.h"
#include "Random.h"
#include "ScriptedCreature.h"
#include "SpellInfo.h"
#include "TemporarySummon.h"
#include "classic_script_text.h"
#include <array>
#include <functional>
#include <initializer_list>
#include <list>
#include <map>
#include <vector>

/*######
## go_darrowshire_trigger (quest 5721 The Battle of Darrowshire)
######*/

// The player puts down the Relic Bundle (item 15209, spell 18987 summons this object for 60 s) at the Darrowshire town square:
// the Scourge attack the town for about ten minutes, Davil Lightfire fights Horgus the Ravager, then Captain Redpath comes,
// Marduk the Black corrupts him, and when Redpath the Corrupted dies his son Joseph's spirit appears (the quest credit).
// Taking it as a proper port was prompted by ntlf9t's ForeverCore fork (94c1ca8f), which flagged the missing script.

Position const DarrowshireEvent[] =
{
    {1500.04f, -3662.67f, 82.832f, 3.70805f},       // Attacker spawn 1
    {1506.17f, -3686.72f, 82.8769f, 5.75945f},      // Attacker spawn 2
    {1512.81f, -3724.64f, 87.12099f, 1.64164f},     // Attacker spawn 3
    {1537.6f, -3677.1f, 88.7f, 3.14884f},           // Attacker spawn Bloodletter

    {1484.68f, -3668.74f, 80.6953f, 0.236567f},     // Defender spawn 1
    {1493.53f, -3695.01f, 80.1347f, 0.264055f},     // Defender spawn 2
    {1505.28f, -3718.83f, 83.343f, 1.36911f},       // Defender spawn 3
    {1446.8f, -3694.27f, 76.5966f, 0.401503f}       // Defender spawn Davil Lightfire / Captain Redpath / Joseph Redpath
};

enum DarrowshireTriggerData
{
    // Attacker
    NPC_MARAUDING_CORPSE        = 10951,
    NPC_MARAUDING_SKELETON      = 10952,
    NPC_SERVANT_OF_HORGUS       = 10953,
    NPC_BLOODLETTER             = 10954,
    NPC_HORGUS_THE_RAVAGER      = 10946,
    NPC_MARDUK_THE_BLACK        = 10939,
    NPC_REDPATH_THE_CORRUPTED   = 10938,
    NPC_DARROWSHIRE_BETRAYER    = 10947,

    // Defender
    NPC_DARROWSHIRE_DEFENDER    = 10948,
    NPC_SILVERHAND_DISCIPLE     = 10949,
    NPC_REDPATH_MILITIA         = 10950,
    NPC_DAVIL_LIGHTFIRE         = 10944,
    NPC_CAPTAIN_REDPATH         = 10937,
    NPC_JOSEPH_REDPATH          = 10936,
    NPC_DAVIL_CROKFORD          = 10945,

    GO_DARROWSHIRE_TRIGGER      = 177526, // Spawned by spell 18987

    SAY_HORGUS_DIED             = 7368,
    SAY_LIGHTFIRE_DIED          = 7366,
    SAY_REDPATH_DIED            = 7369,
    SAY_SCOURGE_DEFEATED        = 7407,
    SAY_MILITIA_RANDOM_1        = 7347,
    SAY_MILITIA_RANDOM_2        = 7348,
    SAY_MILITIA_RANDOM_3        = 7349,
    SAY_MILITIA_RANDOM_4        = 7350,
    SAY_MILITIA_RANDOM_5        = 7351,
    SAY_MILITIA_RANDOM_6        = 7352,
    SAY_MILITIA_RANDOM_7        = 7353,
    SAY_MILITIA_RANDOM_8        = 7354,
    SAY_DEFENDER_YELL           = 7358,
    SAY_LIGHTFIRE_YELL          = 7343,
    SAY_DAVIL_YELL              = 7346,
    SAY_HORGUS_YELL             = 7344,
    SAY_DAVIL_DESPAWN           = 7227,
    SAY_REDPATH_YELL            = 7355,
    SAY_REDPATH_CORRUPTED       = 7357,
    SAY_MARDUK_YELL             = 7471,

    QUEST_BATTLE_DARROWSHIRE    = 5721
};

// VMaNGOS keeps the object alive with SetRespawnTime(15 * MINUTE); the summoning spell gives it only 60 s.
constexpr Seconds DarrowshireTriggerLifetime = 15min;

struct classic_go_darrowshire_trigger : public GameObjectAI
{
    explicit classic_go_darrowshire_trigger(GameObject* go) : GameObjectAI(go), m_cleanupDone(false), m_initialized(false),
        m_defenderFaction(0), m_lifetimeTimer(0)
    {
        // TODO(classic): VMaNGOS SetCreatureSummonLimit(200) - TC master has no per-object summon limit.
        ResetEventData();
    }

    bool m_cleanupDone;
    bool m_initialized;

    uint32 m_phaseStep;
    uint32 m_phaseTimer;
    std::array<uint32, 7> m_mobTimer;
    uint32 m_defenderFaction;
    uint32 m_lifetimeTimer;
    std::list<ObjectGuid> m_summonedMobsList;

    // VMaNGOS SummonedMovementInform: TC has no movement hook for an object's summons, so the patrol tick (m_mobTimer[6],
    // run every second here) sends the next point once a summon has stopped at the point it was sent to.
    std::map<ObjectGuid, uint32> m_patrolPoint;
    ObjectGuid m_firstDefenderGuid;

    ObjectGuid m_mardukGuid;
    ObjectGuid m_redpathGuid;
    ObjectGuid m_redpathCorruptedGuid;
    ObjectGuid m_davilGuid;
    ObjectGuid m_horgusGuid;

    void ResetEventData()
    {
        m_phaseStep = 0;
        m_phaseTimer = 6000;

        m_mobTimer[0] = 15000;
        m_mobTimer[1] = 17000;
        m_mobTimer[2] = m_mobTimer[3] = m_mobTimer[4] = m_mobTimer[5] = m_mobTimer[6] = 0;
        m_summonedMobsList.clear();
        m_patrolPoint.clear();
    }

    // VMaNGOS Reset(): the defenders get the faction of the questing player's side, so they attack the Scourge on sight
    void SelectDefenderFaction()
    {
        m_defenderFaction = 0;
        if (!me->GetAreaId())
            return;

        for (MapReference const& ref : me->GetMap()->GetPlayers())
        {
            Player* player = ref.GetSource();
            if (player && player->IsAlive() && !player->IsGameMaster() && me->IsWithinDist(player, 20.0f, false)
                && player->GetQuestStatus(QUEST_BATTLE_DARROWSHIRE) == QUEST_STATUS_INCOMPLETE)
            {
                m_defenderFaction = player->GetTeam() == HORDE ? 85 /*Orgrimmar*/ : 57 /*Ironforge*/;
                break;
            }
        }
    }

    void ApplyDefenderFaction(Creature* summoned) const
    {
        // VMaNGOS sets the faction even when no questing player was found (0); we keep the template's faction then
        if (m_defenderFaction)
            summoned->SetFaction(m_defenderFaction);
    }

    void DespawnGuid(ObjectGuid& guid)
    {
        if (Creature* creature = me->GetMap()->GetCreature(guid))
            creature->DespawnOrUnsummon();
        guid.Clear();
    }

    void DespawnAll()
    {
        m_cleanupDone = true;
        m_mobTimer.fill(0);
        m_phaseTimer = 0;

        for (ObjectGuid const& guid : m_summonedMobsList)
            if (Creature* creature = me->GetMap()->GetCreature(guid))
                if (creature->IsAlive() && creature->GetEntry() != NPC_JOSEPH_REDPATH && creature->GetEntry() != NPC_DAVIL_CROKFORD)
                    creature->DespawnOrUnsummon(5s);

        m_summonedMobsList.clear();
        m_patrolPoint.clear();
        DespawnGuid(m_mardukGuid);
        DespawnGuid(m_redpathGuid);
        DespawnGuid(m_redpathCorruptedGuid);
        DespawnGuid(m_davilGuid);
        DespawnGuid(m_horgusGuid);

        std::list<Creature*> betrayers;
        me->GetCreatureListWithEntryInGrid(betrayers, NPC_DARROWSHIRE_BETRAYER, 150.0f);
        for (Creature* betrayer : betrayers)
            betrayer->DespawnOrUnsummon();

        me->DespawnOrUnsummon();
    }

    void MoveOnPatrol(Creature* summoned, uint32 pointId, uint32 eventIndex)
    {
        summoned->GetMotionMaster()->MovePoint(pointId, DarrowshireEvent[eventIndex], true, {}, 5.0f);
        m_patrolPoint[summoned->GetGUID()] = pointId;
    }

    void JustSummoned(Creature* summoned) override
    {
        m_summonedMobsList.push_back(summoned->GetGUID());

        switch (summoned->GetEntry())
        {
            case NPC_DARROWSHIRE_DEFENDER:
            case NPC_SILVERHAND_DISCIPLE:
            case NPC_REDPATH_MILITIA:
                ApplyDefenderFaction(summoned);
                [[fallthrough]];
            case NPC_MARAUDING_CORPSE:
            case NPC_MARAUDING_SKELETON:
            case NPC_SERVANT_OF_HORGUS:
                summoned->GetMotionMaster()->MoveRandom(5.0f); // VMaNGOS MoveRandom() default wander distance
                break;
            case NPC_BLOODLETTER:
                summoned->SetWalk(true);
                summoned->SetHomePosition(DarrowshireEvent[5]);
                MoveOnPatrol(summoned, 0, 5);
                break;
            case NPC_DAVIL_LIGHTFIRE:
            case NPC_CAPTAIN_REDPATH:
                ApplyDefenderFaction(summoned);
                summoned->SetWalk(false);
                summoned->SetHomePosition(DarrowshireEvent[4]);
                MoveOnPatrol(summoned, 2, 4);
                break;
            case NPC_MARDUK_THE_BLACK:
                summoned->SetUnitFlag(UNIT_FLAG_UNINTERACTIBLE);
                summoned->SetImmuneToNPC(true);
                summoned->DespawnOrUnsummon(12s);
                break;
            default:
                break;
        }
    }

    // VMaNGOS SummonedMovementInform, driven from the patrol tick: true when the summon was given its next movement
    bool PatrolPointReached(Creature* summoned, uint32 pointId)
    {
        switch (summoned->GetEntry())
        {
            case NPC_DAVIL_LIGHTFIRE:
            case NPC_CAPTAIN_REDPATH:
            case NPC_BLOODLETTER:
            {
                static constexpr std::array<uint32, 4> nextEventIndex = { 7, 4, 6, 5 }; // after point 0, 1, 2, 3
                if (pointId > 3)
                    return false;
                summoned->SetWalk(true);
                MoveOnPatrol(summoned, (pointId + 1) % 4, nextEventIndex[pointId]);
                return true;
            }
            default:
                return false;
        }
    }

    void SummonedCreatureDies(Creature* summoned, Unit* /*killer*/) override
    {
        m_patrolPoint.erase(summoned->GetGUID());

        switch (summoned->GetEntry())
        {
            case NPC_HORGUS_THE_RAVAGER:
            {
                if (Creature* defender = me->FindNearestCreature(NPC_DARROWSHIRE_DEFENDER, 100.0f, true))
                    ClassicScriptText(SAY_HORGUS_DIED, defender);
                m_phaseStep = 3;
                m_phaseTimer = 8000;
                break;
            }
            case NPC_DAVIL_LIGHTFIRE:
            {
                if (m_phaseStep < 3)
                {
                    // fail quest
                    if (Creature* defender = me->FindNearestCreature(NPC_DARROWSHIRE_DEFENDER, 100.0f, true))
                        ClassicScriptText(SAY_LIGHTFIRE_DIED, defender);
                    DespawnAll();
                }
                break;
            }
            case NPC_CAPTAIN_REDPATH:
            {
                if (m_phaseStep < 5)
                {
                    // fail quest
                    if (Creature* defender = me->FindNearestCreature(NPC_DARROWSHIRE_DEFENDER, 100.0f, true))
                        ClassicScriptText(SAY_REDPATH_DIED, defender);
                    DespawnAll();
                }
                break;
            }
            case NPC_REDPATH_THE_CORRUPTED:
            {
                if (Creature* defender = me->FindNearestCreature(NPC_DARROWSHIRE_DEFENDER, 100.0f, true))
                    ClassicScriptText(SAY_SCOURGE_DEFEATED, defender);
                me->SummonCreature(NPC_JOSEPH_REDPATH, DarrowshireEvent[7].GetPositionX(), DarrowshireEvent[7].GetPositionY(),
                    DarrowshireEvent[7].GetPositionZ(), 0.0f, TEMPSUMMON_TIMED_OR_DEAD_DESPAWN, 600s);
                me->SummonCreature(NPC_DAVIL_CROKFORD, 1465.43f, -3678.48f, 78.0816f, 0.0402176f, TEMPSUMMON_TIMED_OR_DEAD_DESPAWN, 120s);
                DespawnAll();
                break;
            }
            default:
                break;
        }
    }

    Creature* SummonNear(uint32 entry, Position const& center, float radius)
    {
        Position pos = me->GetRandomPoint(center, radius);
        return me->SummonCreature(entry, pos.GetPositionX(), pos.GetPositionY(), pos.GetPositionZ(), 0.0f, TEMPSUMMON_TIMED_OR_DEAD_DESPAWN, 120s);
    }

    Creature* SummonAtTownEdge(uint32 entry)
    {
        Position const& pos = DarrowshireEvent[7];
        return me->SummonCreature(entry, pos.GetPositionX(), pos.GetPositionY(), pos.GetPositionZ(), 0.0f, TEMPSUMMON_TIMED_OR_DEAD_DESPAWN, 120s);
    }

    void UpdatePatrols()
    {
        for (ObjectGuid const& guid : m_summonedMobsList)
        {
            Creature* creature = me->GetMap()->GetCreature(guid);
            if (!creature || !creature->IsAlive() || creature->IsInCombat())
                continue;

            MovementGeneratorType const moveType = creature->GetMotionMaster()->GetCurrentMovementGeneratorType();
            if (moveType == POINT_MOTION_TYPE || moveType == HOME_MOTION_TYPE)
                continue;

            // the first defender runs to the first defender spot, then wanders (VMaNGOS point 0 inform)
            if (guid == m_firstDefenderGuid)
            {
                m_firstDefenderGuid.Clear();
                creature->GetMotionMaster()->MoveRandom(5.0f);
                continue;
            }

            uint32 const entry = creature->GetEntry();
            if (entry != NPC_BLOODLETTER && entry != NPC_DAVIL_LIGHTFIRE && entry != NPC_CAPTAIN_REDPATH)
                continue;

            // reached the point it was sent to: go on to the next one
            auto itr = m_patrolPoint.find(guid);
            if (itr != m_patrolPoint.end() && PatrolPointReached(creature, itr->second))
                continue;

            // VMaNGOS patrol management: a patrolling summon that stands idle (after a fight) goes to a random patrol point
            uint32 const point = urand(0, 3);
            static constexpr std::array<uint32, 4> eventIndex = { 5, 7, 4, 6 };
            MoveOnPatrol(creature, point, eventIndex[point]);
        }
    }

    void UpdateAI(uint32 diff) override
    {
        if (m_cleanupDone)
            return;

        if (!m_initialized)
        {
            // Already summoned ? Do not launch the event twice.
            std::list<GameObject*> otherTriggers;
            me->GetGameObjectListWithEntryInGrid(otherTriggers, GO_DARROWSHIRE_TRIGGER, 100.0f);
            if (otherTriggers.size() > 1)
            {
                m_cleanupDone = true;
                me->DespawnOrUnsummon();
                return;
            }
            m_initialized = true;
            me->SetRespawnTime(DarrowshireTriggerLifetime.count());
            m_lifetimeTimer = uint32(Milliseconds(DarrowshireTriggerLifetime).count()) - 5000;
            SelectDefenderFaction();
        }

        // VMaNGOS OnRemoveFromWorld: clean up when the object goes (TC objects have no such AI hook, so a little before)
        if (m_lifetimeTimer <= diff)
        {
            DespawnAll();
            return;
        }
        m_lifetimeTimer -= diff;

        for (std::size_t i = 0; i < m_mobTimer.size(); ++i)
        {
            if (m_mobTimer[i] && m_mobTimer[i] <= diff)
            {
                switch (i)
                {
                    case 0: // NPC_MARAUDING_CORPSE / NPC_MARAUDING_SKELETON
                    {
                        for (uint32 j = 0; j < 3; ++j)
                        {
                            uint32 amount = urand(1, 2);
                            for (uint32 k = 0; k < amount; ++k)
                                SummonNear(urand(0, 1) ? NPC_MARAUDING_CORPSE : NPC_MARAUDING_SKELETON, DarrowshireEvent[j], 5.0f);
                        }
                        m_mobTimer[i] = 25000;
                        break;
                    }
                    case 1: // NPC_DARROWSHIRE_DEFENDER
                    {
                        for (uint32 j = 4; j < 7; ++j)
                            SummonNear(NPC_DARROWSHIRE_DEFENDER, DarrowshireEvent[j], 5.0f);
                        m_mobTimer[i] = 45000;
                        break;
                    }
                    case 2: // NPC_SERVANT_OF_HORGUS
                    {
                        if (m_phaseStep != 2)
                        {
                            m_mobTimer[i] = 0;
                            break;
                        }

                        for (uint32 j = 0; j < 3; ++j)
                        {
                            uint32 amount = urand(1, 2);
                            for (uint32 k = 0; k < amount; ++k)
                                SummonNear(NPC_SERVANT_OF_HORGUS, DarrowshireEvent[j], 5.0f);
                        }
                        m_mobTimer[i] = 35000;
                        break;
                    }
                    case 3: // NPC_SILVERHAND_DISCIPLE
                    {
                        if (m_phaseStep <= 2)
                        {
                            m_mobTimer[i] = 0;
                            break;
                        }

                        for (uint32 j = 4; j < 7; ++j)
                            SummonNear(NPC_SILVERHAND_DISCIPLE, DarrowshireEvent[j], 5.0f);
                        m_mobTimer[i] = 45000;
                        break;
                    }
                    case 4: // NPC_BLOODLETTER
                    {
                        for (uint32 j = 0; j < 3; ++j)
                            SummonNear(NPC_BLOODLETTER, DarrowshireEvent[3], 5.0f);
                        m_mobTimer[i] = 35000;
                        break;
                    }
                    case 5: // NPC_REDPATH_MILITIA
                    {
                        if (m_phaseStep <= 4)
                        {
                            m_mobTimer[i] = 0;
                            break;
                        }

                        bool yelled = false;
                        for (uint32 j = 4; j < 7; ++j)
                        {
                            if (Creature* militia = SummonNear(NPC_REDPATH_MILITIA, DarrowshireEvent[j], 6.0f))
                            {
                                if (!yelled)
                                {
                                    static constexpr std::array<uint32, 8> militiaSays = { SAY_MILITIA_RANDOM_1, SAY_MILITIA_RANDOM_2,
                                        SAY_MILITIA_RANDOM_3, SAY_MILITIA_RANDOM_4, SAY_MILITIA_RANDOM_5, SAY_MILITIA_RANDOM_6,
                                        SAY_MILITIA_RANDOM_7, SAY_MILITIA_RANDOM_8 };
                                    ClassicScriptText(militiaSays[urand(0, 7)], militia);
                                    yelled = true;
                                }
                            }
                        }
                        m_mobTimer[i] = 45000;
                        break;
                    }
                    case 6: // patrol management NPC_DAVIL_LIGHTFIRE NPC_BLOODLETTER NPC_CAPTAIN_REDPATH
                    {
                        UpdatePatrols();
                        m_mobTimer[i] = 1000; // VMaNGOS 5000 for the idle check; its point-reached hook ran at once
                        break;
                    }
                    default:
                        break;
                }

                if (m_cleanupDone)
                    return;
            }
            else if (m_mobTimer[i])
                m_mobTimer[i] -= diff;
        }

        if (m_phaseTimer && m_phaseTimer <= diff)
        {
            switch (m_phaseStep)
            {
                case 0: // spawn first defenders
                {
                    if (Creature* defender = SummonAtTownEdge(NPC_DARROWSHIRE_DEFENDER))
                    {
                        ClassicScriptText(SAY_DEFENDER_YELL, defender);
                        defender->SetWalk(false);
                        defender->SetHomePosition(DarrowshireEvent[4]);
                        defender->GetMotionMaster()->MovePoint(0, DarrowshireEvent[4], true, {}, 3.0f);
                        m_firstDefenderGuid = defender->GetGUID();
                        // the patrol tick also sends the first defender on (VMaNGOS starts that timer later, but its
                        // movement hook ran from the start)
                        m_mobTimer[6] = 1000;
                        m_phaseTimer = urand(120000, 180000);
                        m_phaseStep = 1;
                    }
                    break;
                }
                case 1: // 2:30 - 3 min after player puts down the bag
                {
                    if (Creature* davilLightfire = SummonAtTownEdge(NPC_DAVIL_LIGHTFIRE))
                    {
                        ClassicScriptText(SAY_LIGHTFIRE_YELL, davilLightfire);
                        m_davilGuid = davilLightfire->GetGUID();
                        m_phaseTimer = 60000;
                        m_mobTimer[2] = 4000;
                        m_mobTimer[3] = 6000;
                        m_phaseStep = 2;
                    }
                    break;
                }
                case 2: // Horgus is spawned
                {
                    Creature* davil = me->GetMap()->GetCreature(m_davilGuid);
                    if (!davil)
                        break;

                    if (me->GetMap()->GetCreature(m_horgusGuid))
                    {
                        ClassicScriptText(SAY_DAVIL_YELL, davil);
                        m_phaseTimer = 0;
                        break;
                    }

                    if (Creature* horgus = SummonNear(NPC_HORGUS_THE_RAVAGER, davil->GetPosition(), 6.0f))
                    {
                        horgus->AI()->AttackStart(davil);
                        m_horgusGuid = horgus->GetGUID();
                        ClassicScriptText(SAY_HORGUS_YELL, horgus);
                        m_phaseTimer = 3000;
                    }
                    break;
                }
                case 3: // Horgus the Ravager is slain, Davil despawns, and Redpath spawns
                {
                    if (Creature* davil = me->GetMap()->GetCreature(m_davilGuid))
                    {
                        m_patrolPoint.erase(m_davilGuid);
                        davil->DespawnOrUnsummon(2s);
                        ClassicScriptText(SAY_DAVIL_DESPAWN, davil);
                        m_davilGuid.Clear(); // VMaNGOS finds the despawned Davil gone on the next step
                        m_phaseTimer = 10000;
                        break;
                    }

                    if (Creature* redpath = SummonAtTownEdge(NPC_CAPTAIN_REDPATH))
                    {
                        ClassicScriptText(SAY_REDPATH_YELL, redpath);
                        m_redpathGuid = redpath->GetGUID();
                        m_phaseTimer = urand(300000, 350000);
                        m_phaseStep = 4;
                        m_mobTimer[4] = 4000;
                        m_mobTimer[5] = 6000;
                    }
                    break;
                }
                case 4: // Marduk spawns, normal Redpath is killed and corrupted Redpath spawns
                {
                    if (Creature* marduk = me->GetMap()->GetCreature(m_mardukGuid))
                    {
                        if (Creature* redpath = me->GetMap()->GetCreature(m_redpathGuid))
                        {
                            m_phaseStep = 5;
                            m_phaseTimer = 0;
                            Position const redpathPos = redpath->GetPosition();
                            Unit::DealDamage(marduk, redpath, redpath->GetHealth(), nullptr, DIRECT_DAMAGE, SPELL_SCHOOL_MASK_NORMAL, nullptr, false);
                            if (Creature* redpathCorrupted = me->SummonCreature(NPC_REDPATH_THE_CORRUPTED, redpathPos.GetPositionX(),
                                redpathPos.GetPositionY(), redpathPos.GetPositionZ(), 0.0f, TEMPSUMMON_TIMED_OR_DEAD_DESPAWN, 120s))
                            {
                                ClassicScriptText(SAY_REDPATH_CORRUPTED, redpathCorrupted);
                                m_redpathCorruptedGuid = redpathCorrupted->GetGUID();
                            }
                        }
                        break;
                    }

                    if (Creature* redpath = me->GetMap()->GetCreature(m_redpathGuid))
                    {
                        if (Creature* marduk = SummonNear(NPC_MARDUK_THE_BLACK, redpath->GetPosition(), 10.0f))
                        {
                            ClassicScriptText(SAY_MARDUK_YELL, marduk);
                            m_mardukGuid = marduk->GetGUID();
                            m_phaseTimer = 5000;
                        }
                    }
                    break;
                }
                default:
                    break;
            }
        }
        else if (m_phaseTimer)
            m_phaseTimer -= diff;
    }
};

/*######
## npc_joseph_redpath (quest 5721 credit, summoned by go_darrowshire_trigger)
######*/

enum JosephRedpathData
{
    SAY_JOSEPH_1            = 7397,
    SAY_PAMELA_1            = 7399,
    SAY_PAMELA_2            = 7400,
    SAY_PAMELA_3            = 7401,
    SAY_JOSEPH_2            = 7398,
    SAY_PAMELA_4            = 7402,
    SAY_JOSEPH_3            = 7403,

    NPC_PAMELA_REDPATH      = 10926
};

struct classic_npc_joseph_redpath : public ScriptedAI
{
    explicit classic_npc_joseph_redpath(Creature* creature) : ScriptedAI(creature), m_eventStarted(false), m_eventStep(0), m_eventTimer(0) { }

    bool m_eventStarted;
    uint32 m_eventStep;
    uint32 m_eventTimer;

    void Reset() override { }

    void BeginEvent()
    {
        if (!m_eventStarted)
        {
            m_eventTimer = 30000;
            m_eventStep = 0;
            m_eventStarted = true;
        }
    }

    bool OnGossipHello(Player* player) override
    {
        // VMaNGOS sends menu 3861 itself; ours comes from the creature's own gossip menu (return false)
        if (player->GetQuestStatus(QUEST_BATTLE_DARROWSHIRE) == QUEST_STATUS_INCOMPLETE)
        {
            player->KilledMonsterCredit(NPC_JOSEPH_REDPATH, me->GetGUID());
            me->HandleEmoteCommand(EMOTE_ONESHOT_BEG);
            BeginEvent();
        }
        return false;
    }

    void MovementInform(uint32 type, uint32 pointId) override
    {
        if (type != POINT_MOTION_TYPE)
            return;

        switch (pointId)
        {
            case 0:
                me->GetMotionMaster()->MovePoint(1, 1434.22f, -3668.756f, 76.671f, true, {}, 1.5f);
                break;
            case 1:
                me->GetMotionMaster()->MovePoint(2, 1438.526f, -3632.733f, 78.268f, true, {}, 1.2f);
                ClassicScriptText(SAY_JOSEPH_1, me);
                m_eventTimer = 3000;
                break;
            case 2:
                if (Creature* pamela = me->FindNearestCreature(NPC_PAMELA_REDPATH, 150.0f, true))
                {
                    ClassicScriptText(SAY_PAMELA_2, pamela);
                    me->SetWalk(false);
                    float x, y, z = 0.0f;
                    pamela->GetContactPoint(me, x, y, z, 1.0f);
                    me->GetMotionMaster()->MovePoint(3, x, y, z, true, {}, 4.0f);
                    m_eventTimer = 0;
                }
                else
                    m_eventTimer = 1;
                break;
            case 3:
                if (Creature* pamela = me->FindNearestCreature(NPC_PAMELA_REDPATH, 20.0f, true))
                {
                    me->SetFacingToObject(pamela);
                    pamela->SetFacingToObject(me);
                }
                m_eventTimer = 2000;
                break;
            default:
                break;
        }
    }

    void UpdateAI(uint32 diff) override
    {
        if (!m_eventTimer)
            return;

        if (m_eventTimer > diff)
        {
            m_eventTimer -= diff;
            return;
        }

        switch (m_eventStep)
        {
            case 0:
                me->RemoveNpcFlag(UNIT_NPC_FLAG_GOSSIP);
                me->GetMotionMaster()->MovePoint(0, 1431.501f, -3684.229f, 75.726f, true, {}, 1.5f);
                ++m_eventStep;
                m_eventTimer = 0;
                break;
            case 1:
                if (Creature* pamela = me->FindNearestCreature(NPC_PAMELA_REDPATH, 150.0f, true))
                {
                    ClassicScriptText(SAY_PAMELA_1, pamela);
                    pamela->GetMotionMaster()->MovePoint(0, 1450.733f, -3599.974f, 85.621f, true, {}, 4.0f);
                }
                ++m_eventStep;
                m_eventTimer = 0;
                break;
            case 2:
                if (Creature* pamela = me->FindNearestCreature(NPC_PAMELA_REDPATH, 150.0f, true))
                    ClassicScriptText(SAY_PAMELA_3, pamela);
                ++m_eventStep;
                m_eventTimer = 5000;
                break;
            case 3:
                ClassicScriptText(SAY_JOSEPH_2, me);
                ++m_eventStep;
                m_eventTimer = 3000;
                break;
            case 4:
                if (Creature* pamela = me->FindNearestCreature(NPC_PAMELA_REDPATH, 150.0f, true))
                    ClassicScriptText(SAY_PAMELA_4, pamela);
                ++m_eventStep;
                m_eventTimer = 4000;
                break;
            case 5:
                ClassicScriptText(SAY_JOSEPH_3, me);
                me->SetNpcFlag(UNIT_NPC_FLAG_GOSSIP);
                me->DespawnOrUnsummon(6s);
                if (Creature* pamela = me->FindNearestCreature(NPC_PAMELA_REDPATH, 150.0f, true))
                    pamela->DespawnOrUnsummon(4s);
                m_eventTimer = 0;
                break;
            default:
                m_eventTimer = 0;
                break;
        }
    }
};

/*######
## npc_eris_havenfire
######*/

enum ErisHavenfireData
{
    NPC_ERIS_HAVENFIRE      = 14494,
    NPC_PEASANT_0           = 14484,        // Injured
    NPC_PEASANT_1           = 14485,        // Plagued
    NPC_WARRIOR             = 14486,
    NPC_ARCHER              = 14489,
    NPC_CLEANER             = 14503,

    GO_LIGHT                = 179693,
    GO_DEATH_POST           = 179694,
    GO_SLAIN_PEASANT1       = 179695,
    GO_SLAIN_PEASANT2       = 179696,
    GO_SLAIN_PEASANT3       = 179698,
    GO_SLAIN_PEASANT4       = 179699,

    DEATH_POST_SPAWNS_COUNT = 14,

    SPELL_SEETHING_PLAGUE        = 23072,
    SPELL_SHOOT                  = 23073,
    SPELL_ENTER_THE_LIGHT        = 23107,
    SPELL_BLESSING_OF_NORDRASSIL = 23108,
    SPELL_CONJURE_PEASANT        = 23119,
    SPELL_DEATHS_DOOR            = 23127,

    SAY_PEASANT_RANDOM_3    = 9683,
    SAY_PEASANT_RANDOM_2    = 9680,
    SAY_PEASANT_RANDOM_1    = 9682,
    SAY_PEASANT_END_4       = 9653,
    SAY_PEASANT_END_3       = 9650,
    SAY_PEASANT_END_2       = 9652,
    SAY_PEASANT_END_1       = 9654,
    SAY_ERIS_FAIL_1         = 9648,
    SAY_ERIS_FAIL_2         = 9649,
    SAY_PEASANT_SPAWN_1     = 9712,
    SAY_PEASANT_SPAWN_2     = 9713,
    SAY_PEASANT_SPAWN_3     = 9714,
    SAY_PEASANT_SPAWN_4     = 9715,
    SAY_ERIS_END            = 9728,
    SAY_ERIS_HEAL           = 9655,

    QUEST_BALANCE_OF_LIGHT  = 7622,

    POINT_START_COMBAT      = 0,
    POINT_END_EVENT         = 1,

    POS_PEASANT_SPAWN       = 0,
    POS_PEASANT_DEST        = 1,
    POS_WARRIOR_SPAWN0      = 2,
    POS_WARRIOR_SPAWN1      = 3,
    POS_WARRIOR_SPAWN2      = 4,
    POS_ARCHER_SPAWN0       = 5,
    POS_ARCHER_SPAWN1       = POS_ARCHER_SPAWN0 + 1,
    POS_ARCHER_SPAWN2       = POS_ARCHER_SPAWN1 + 1,
    POS_ARCHER_SPAWN3       = POS_ARCHER_SPAWN2 + 1,
    POS_ARCHER_SPAWN4       = POS_ARCHER_SPAWN3 + 1,
    POS_ARCHER_SPAWN5       = POS_ARCHER_SPAWN4 + 1,
    POS_ARCHER_SPAWN6       = POS_ARCHER_SPAWN5 + 1,
    POS_ARCHER_SPAWN7       = POS_ARCHER_SPAWN6 + 1,
    POS_END                 = POS_ARCHER_SPAWN7 + 1
};

Position const ErisHavenfireEvent[] =
{
    {3358.1096f, -3049.8063f, 166.226f, 1.87f},  // Depart
    {3327.0f, -2970.0f, 161.0f, 0.0f},           // Arrive
    {3366.0f, -3045.0f, 166.0f, 3.3f},           // Warrior 0
    {3345.0f, -3054.0f, 167.0f, 0.4f},           // Warrior 1
    {3364.0f, -3057.0f, 166.0f, 2.0f},           // Warrior 2
    {3327.076f, -3017.9831f, 171.5497f, 5.777f}, // Archer 0
    {3313.686f, -3038.0459f, 168.5863f, 0.072f}, // Archer 1
    {3333.0f, -3052.0f, 175.0f, 0.61f},          // Archer 2
    {3380.0f, -3040.0f, 174.0f, 3.3885f},        // Archer 3
    {3381.0f, -3060.0f, 184.0f, 2.5991f},        // Archer 4
    {3371.4809f, -3070.0302f, 175.166f, 1.952f}, // Archer 5
    {3347.1079f, -3071.3110f, 177.910f, 1.356f}, // Archer 6
    {3358.7299f, -3075.9846f, 174.794f, 1.575f}  // Archer 7
};

struct ErisDeathPostSpawn
{
    uint32 entry;
    float x, y, z, o;
    float rot0, rot1, rot2, rot3;
};

ErisDeathPostSpawn const ErisDeathPostSpawns[DEATH_POST_SPAWNS_COUNT] =
{
    { GO_DEATH_POST,     3355.48f, -3010.68f, 175.212f, 5.06146f, 0.0f, 0.0f, -0.573576f, 0.819152f },
    { GO_SLAIN_PEASANT3, 3352.82f, -3007.79f, 177.409f, 2.53072f, 0.0f, 0.0f, 0.953716f, 0.300708f },
    { GO_SLAIN_PEASANT1, 3353.07f, -3009.16f, 176.615f, 3.01941f, 0.0f, 0.0f, 0.998135f, 0.0610518f },
    { GO_SLAIN_PEASANT4, 3354.08f, -3010.35f, 172.769f, 2.46091f, 0.0f, 0.0f, 0.942641f, 0.333808f },
    { GO_SLAIN_PEASANT2, 3353.87f, -3007.88f, 171.79f, 5.18363f, 0.0f, 0.0f, -0.522498f, 0.852641f },
    { GO_SLAIN_PEASANT2, 3353.28f, -3013.75f, 173.584f, 1.20428f, 0.0f, 0.0f, 0.566406f, 0.824126f },
    { GO_SLAIN_PEASANT2, 3353.34f, -3009.84f, 173.532f, 1.98967f, 0.0f, 0.0f, 0.83867f, 0.54464f },
    { GO_SLAIN_PEASANT3, 3353.8f, -3009.6f, 175.499f, 0.802851f, 0.0f, 0.0f, 0.390731f, 0.920505f },
    { GO_SLAIN_PEASANT4, 3355.88f, -3014.61f, 173.609f, 5.58505f, 0.0f, 0.0f, -0.34202f, 0.939693f },
    { GO_SLAIN_PEASANT4, 3354.33f, -3012.57f, 173.045f, 5.06146f, 0.0f, 0.0f, -0.573576f, 0.819152f },
    { GO_SLAIN_PEASANT2, 3354.29f, -3011.48f, 171.916f, 2.80997f, 0.0f, 0.0f, 0.986285f, 0.16505f },
    { GO_SLAIN_PEASANT1, 3354.74f, -3013.16f, 176.816f, 2.61799f, 0.0f, 0.0f, 0.965925f, 0.258821f },
    { GO_SLAIN_PEASANT3, 3355.1f, -3013.5f, 176.482f, 0.139625f, 0.0f, 0.0f, 0.0697555f, 0.997564f },
    { GO_SLAIN_PEASANT4, 3351.66f, -3007.61f, 175.0f, 4.53786f, 0.0f, 0.0f, -0.766044f, 0.642789f },
};

struct classic_npc_eris_havenfire : public ScriptedAI
{
    classic_npc_eris_havenfire(Creature* creature) : ScriptedAI(creature)
    {
        // TODO(classic): VMaNGOS SetCreatureSummonLimit(200) - TC master has no per-creature summon limit.
        ResetEventData();
    }

    uint32 m_wave;
    std::array<uint32, 2> m_waveTimer;
    uint32 m_buffTimer;
    std::array<uint32, 8> m_archerTimer;
    uint32 m_villagerDiedCount;
    uint32 m_villagerSurvivedCount;
    ObjectGuid m_playerGUID;
    std::array<ObjectGuid, 8> m_archerGUIDs;
    std::array<ObjectGuid, 50> m_villagerGUIDs;
    std::array<ObjectGuid, DEATH_POST_SPAWNS_COUNT> m_deathPostGUIDs;

    bool m_questStarted;
    bool m_cleanerSpawn;

    Player* GetPlayer()
    {
        return ObjectAccessor::GetPlayer(*me, m_playerGUID);
    }

    void ResetEventData()
    {
        m_wave = 0;
        m_villagerDiedCount = 0;
        m_villagerSurvivedCount = 0;
        m_questStarted = false;
        m_cleanerSpawn = false;

        m_waveTimer[0] = 10000;
        m_waveTimer[1] = 110000;
        m_buffTimer = 100000;
        for (int i = 0; i < 8; i++)
        {
            m_archerTimer[i] = 5000;
            m_archerGUIDs[i].Clear();
        }
        for (ObjectGuid& guid : m_villagerGUIDs)
            guid.Clear();
        for (ObjectGuid& guid : m_deathPostGUIDs)
            guid.Clear();
    }

    void Reset() override
    {
        ResetEventData();
    }

    void MoveInLineOfSight(Unit* who) override
    {
        if ((who->IsPlayer() || who->IsPet()) && !m_cleanerSpawn && m_questStarted)
        {
            if (who->GetGUID() != m_playerGUID || who->IsPet())
            {
                if (Creature* cleaner = me->SummonCreature(NPC_CLEANER, 3358.1096f, -3049.8063f, 166.226f, 1.87f, TEMPSUMMON_TIMED_DESPAWN_OUT_OF_COMBAT, 1000ms))
                {
                    cleaner->SetInCombatWith(who);
                    cleaner->GetMotionMaster()->MoveChase(who);
                    m_questStarted = false;
                    m_cleanerSpawn = true;
                    FailEvent(GetPlayer(), false);
                }
            }
        }
    }

    void GetPeasantsAndMobs(std::list<Creature*>& list, std::initializer_list<uint32> entries, float range)
    {
        for (uint32 entry : entries)
            me->GetCreatureListWithEntryInGrid(list, entry, range);
    }

    void SetAttackOnPeasantOrPlayer(Creature* summoned)
    {
        if (!summoned)
            return;

        std::list<Creature*> tmpMobsList;
        GetPeasantsAndMobs(tmpMobsList, { NPC_PEASANT_0, NPC_PEASANT_1 }, 100.0f);
        for (Creature* curr : tmpMobsList)
        {
            if (curr->IsAlive())
                summoned->GetThreatManager().AddThreat(curr, float(urand(100, 200)));
        }

        if (Player* player = GetPlayer())
        {
            if (player->IsAlive())
            {
                summoned->GetThreatManager().AddThreat(player, 50.0f);
                if ((rand32() % 4) > 0)
                {
                    summoned->GetThreatManager().AddThreat(player, 200.0f);
                    summoned->GetMotionMaster()->Clear();
                    summoned->GetMotionMaster()->MoveChase(player);
                }
            }
        }
    }

    void DespawnAll()
    {
        std::list<Creature*> tmpMobsList;
        GetPeasantsAndMobs(tmpMobsList, { NPC_PEASANT_0, NPC_PEASANT_1, NPC_WARRIOR, NPC_ARCHER }, 150.0f);
        for (Creature* curr : tmpMobsList)
        {
            if (curr->IsAlive())
                curr->DespawnOrUnsummon();
        }

        for (ObjectGuid& guid : m_deathPostGUIDs)
        {
            if (GameObject* go = ObjectAccessor::GetGameObject(*me, guid))
                go->DespawnOrUnsummon();
            guid.Clear();
        }
    }

    void JustSummoned(Creature* summoned) override
    {
        int j = 0;

        switch (summoned->GetEntry())
        {
            case NPC_ARCHER:
                summoned->SetSheath(SHEATH_STATE_RANGED);
                while (!m_archerGUIDs[j].IsEmpty() && j < 7)
                    ++j;

                m_archerGUIDs[j] = summoned->GetGUID();
                break;
            case NPC_WARRIOR:
                SetAttackOnPeasantOrPlayer(summoned);
                break;
            case NPC_PEASANT_1:
                summoned->CastSpell(summoned, SPELL_SEETHING_PLAGUE, true);
                [[fallthrough]];
            case NPC_PEASANT_0:
                while (!m_villagerGUIDs[j].IsEmpty() && j < 49)
                    ++j;

                if (j < 50)
                    m_villagerGUIDs[j] = summoned->GetGUID();

                summoned->SetPvP(true); // VMaNGOS UNIT_FLAG_PVP
                break;
        }
    }

    // VMaNGOS SummonedMovementInform(POINT_END_EVENT) - called by the peasant AI (TC has no summoned movement hook)
    void PeasantReachedEnd(Creature* summoned)
    {
        ++m_villagerSurvivedCount;
        switch (rand32() % 15)
        {
            case 0:
                ClassicScriptText(SAY_PEASANT_END_1, summoned);
                break;
            case 1:
                ClassicScriptText(SAY_PEASANT_END_2, summoned);
                break;
            case 2:
                ClassicScriptText(SAY_PEASANT_END_3, summoned);
                break;
            case 3:
                ClassicScriptText(SAY_PEASANT_END_4, summoned);
                break;
        }

        int j = 0;
        while (m_villagerGUIDs[j] != summoned->GetGUID() && j < 49)
            ++j;

        if (j < 50)
            m_villagerGUIDs[j].Clear();

        summoned->DespawnOrUnsummon();

        if (m_villagerSurvivedCount >= 50)
            if (Player* player = GetPlayer())
                CompleteEvent(player);
    }

    void SummonedCreatureDies(Creature* summoned, Unit* /*killer*/) override
    {
        if (summoned->GetEntry() == NPC_PEASANT_0 || summoned->GetEntry() == NPC_PEASANT_1)
        {
            if (m_villagerDiedCount < DEATH_POST_SPAWNS_COUNT)
            {
                ErisDeathPostSpawn const& spawn = ErisDeathPostSpawns[m_villagerDiedCount];
                if (GameObject* go = me->SummonGameObject(spawn.entry, spawn.x, spawn.y, spawn.z, spawn.o, QuaternionData(spawn.rot0, spawn.rot1, spawn.rot2, spawn.rot3), 1200000s))
                    m_deathPostGUIDs[m_villagerDiedCount] = go->GetGUID();
            }
            ++m_villagerDiedCount;
        }

        if (m_villagerDiedCount >= 15)
        {
            FailEvent(GetPlayer(), true);
            return;
        }

        int j = 0;
        while (m_villagerGUIDs[j] != summoned->GetGUID() && j < 49)
            ++j;

        if (j < 50)
            m_villagerGUIDs[j].Clear();
    }

    void FailEvent(Player* player, bool npcDespawn)
    {
        if (player && player->GetQuestStatus(QUEST_BALANCE_OF_LIGHT) == QUEST_STATUS_INCOMPLETE)
            player->FailQuest(QUEST_BALANCE_OF_LIGHT);

        if (rand32() % 2)
            ClassicScriptText(SAY_ERIS_FAIL_1, me);
        else
            ClassicScriptText(SAY_ERIS_FAIL_2, me);

        if (GameObject* light = me->FindNearestGameObject(GO_LIGHT, 100.0f))
            light->DespawnOrUnsummon();

        me->CombatStop();

        DespawnAll();

        if (npcDespawn)
            me->DespawnOrUnsummon();
        else
            ResetEventData();
    }

    void BeginEvent(Player* player)
    {
        if (!player)
            return;

        m_wave = 0;
        m_villagerDiedCount = 0;
        m_villagerSurvivedCount = 0;
        m_cleanerSpawn = false;
        m_questStarted = true;
        m_playerGUID = player->GetGUID();

        m_waveTimer[0] = 10000;
        m_waveTimer[1] = 100000;
        m_buffTimer = 95000;
        for (int i = 0; i < 8; i++)
        {
            m_archerTimer[i] = 5000;
            m_archerGUIDs[i].Clear();
        }
        for (ObjectGuid& guid : m_villagerGUIDs)
            guid.Clear();

        for (int i = POS_ARCHER_SPAWN0; i < POS_END; i++)
            me->SummonCreature(NPC_ARCHER, ErisHavenfireEvent[i], TEMPSUMMON_DEAD_DESPAWN, 0s);

        if (!me->FindNearestGameObject(GO_LIGHT, 100.0f))
            me->SummonGameObject(GO_LIGHT, 3327.0f, -2970.0f, 160.034f, 5.2135f, QuaternionData::fromEulerAnglesZYX(5.2135f, 0.0f, 0.0f), 0s);
    }

    void OnQuestAccept(Player* player, Quest const* quest) override
    {
        if (quest->GetQuestId() == QUEST_BALANCE_OF_LIGHT)
            BeginEvent(player);
    }

    void NewWave(bool peasants)
    {
        int count = GenerateWaveNumber(peasants);
        int rnd = urand(1, 4);
        bool yell = false;

        for (int i = 0; i < count; i++)
        {
            if (peasants)
            {
                uint32 entry = i >= rnd ? NPC_PEASANT_0 : NPC_PEASANT_1;
                Position pos = me->GetRandomPoint(ErisHavenfireEvent[POS_PEASANT_SPAWN], 6.0f);
                if (Creature* peasant = me->SummonCreature(entry, pos.GetPositionX(), pos.GetPositionY(), pos.GetPositionZ(), 0.0f, TEMPSUMMON_DEAD_DESPAWN, 0s))
                {
                    if (!yell)
                    {
                        ++m_wave;
                        yell = true;
                        switch (urand(0, 3))
                        {
                            case 0:
                                ClassicScriptText(SAY_PEASANT_SPAWN_1, peasant);
                                break;
                            case 1:
                                ClassicScriptText(SAY_PEASANT_SPAWN_2, peasant);
                                break;
                            case 2:
                                ClassicScriptText(SAY_PEASANT_SPAWN_3, peasant);
                                break;
                            case 3:
                                ClassicScriptText(SAY_PEASANT_SPAWN_4, peasant);
                                break;
                        }
                    }
                }
            }
            else
            {
                uint32 warriorPos = urand(POS_WARRIOR_SPAWN0, POS_WARRIOR_SPAWN2);
                Position pos = me->GetRandomPoint(ErisHavenfireEvent[warriorPos], 5.0f);
                me->SummonCreature(NPC_WARRIOR, pos.GetPositionX(), pos.GetPositionY(), pos.GetPositionZ(), 0.0f, TEMPSUMMON_DEAD_DESPAWN, 0s);
            }
        }
    }

    int GenerateWaveNumber(bool peasants)
    {
        if (m_wave > 4 && peasants)
            return 0;

        int count = 0;
        if (peasants)
        {
            count = 12;
            if (m_wave == 3)
                count = 13;
            else if (m_wave == 4)
                count = 16;
        }
        else
            count = urand(2, 6);

        return count;
    }

    void CompleteEvent(Player* player)
    {
        if (!player)
            return;

        if (player->GetQuestStatus(QUEST_BALANCE_OF_LIGHT) == QUEST_STATUS_INCOMPLETE)
            player->AreaExploredOrEventHappens(QUEST_BALANCE_OF_LIGHT);

        ClassicScriptText(SAY_ERIS_END, me);

        if (GameObject* light = me->FindNearestGameObject(GO_LIGHT, 30.0f))
            light->DespawnOrUnsummon();

        me->CombatStop();

        DespawnAll();

        ResetEventData();
    }

    void UpdateAI(uint32 diff) override
    {
        if (!m_questStarted || m_cleanerSpawn)
            return;

        // TODO(classic): VMaNGOS keeps the event player in combat (Player::SetCombatTimer(1500)); TC master has no equivalent API.

        for (int i = 0; i < 2; i++)
        {
            if (m_waveTimer[i] < diff)
            {
                if (i == 0)
                {
                    NewWave(true);
                    m_waveTimer[i] = 80000;
                }
                else
                {
                    m_waveTimer[i] = urand(10000, 14000);
                    if ((rand32() % 7) > 0) // 85% chance
                        NewWave(false);
                }
            }
            else
                m_waveTimer[i] -= diff;

            if (!m_questStarted) // event ended while spawning
                return;
        }

        if (m_buffTimer < diff)
        {
            if (DoCastSelf(SPELL_BLESSING_OF_NORDRASSIL) == SPELL_CAST_OK)
            {
                if (Player* player = GetPlayer())
                    ClassicScriptText(SAY_ERIS_HEAL, me, player);
                m_buffTimer = urand(75000, 90000);
            }
        }
        else
            m_buffTimer -= diff;

        for (int i = 0; i < 8; i++)
        {
            if (m_archerTimer[i] < diff)
            {
                if (!m_archerGUIDs[i].IsEmpty())
                {
                    if (Creature* archer = ObjectAccessor::GetCreature(*me, m_archerGUIDs[i]))
                    {
                        std::vector<ObjectGuid> aliveVillagers;
                        for (ObjectGuid const& guid : m_villagerGUIDs)
                        {
                            if (guid.IsEmpty())
                                continue;

                            Creature* villager = ObjectAccessor::GetCreature(*me, guid);
                            if (villager && villager->IsAlive())
                                aliveVillagers.push_back(guid);
                        }

                        if (aliveVillagers.empty())
                            continue;

                        if (Creature* target = ObjectAccessor::GetCreature(*me, aliveVillagers[urand(0, uint32(aliveVillagers.size()) - 1)]))
                            archer->CastSpell(target, SPELL_SHOOT, true);

                        m_archerTimer[i] = urand(3000, 4400);
                    }
                }
            }
            else
                m_archerTimer[i] -= diff;
        }
    }
};

/*######
## npc_eris_havenfire_peasant
######*/

struct classic_npc_eris_havenfire_peasant : public ScriptedAI
{
    classic_npc_eris_havenfire_peasant(Creature* creature) : ScriptedAI(creature),
        X(0.0f), Y(0.0f), Z(0.0f), cX(0.0f), cY(0.0f), cZ(0.0f), m_needToMove(true), m_uiSayPeasantTimer(10000) { }

    float X;
    float Y;
    float Z;
    float cX;
    float cY;
    float cZ;
    bool m_needToMove;

    uint32 m_uiSayPeasantTimer;

    void Reset() override
    {
        cX = 3347.801025f + float(urand(0, 12));
        cY = -3048.161865f + float(urand(0, 12));
        cZ = 163.679321f;
        X = 3324.0f + float(urand(0, 6));
        Y = -2973.0f + float(urand(0, 6));
        Z = 161.0f;
        m_needToMove = true;
        SetCombatMovement(false);

        m_uiSayPeasantTimer = urand(10000, 30000);
    }

    float GetEventSpeed() const
    {
        return me->GetEntry() == NPC_PEASANT_0 ? 1.0f : 1.7f;
    }

    classic_npc_eris_havenfire* GetErisAI() const
    {
        Creature* eris = nullptr;
        if (TempSummon* summon = me->ToTempSummon())
            eris = summon->GetSummonerCreatureBase();
        if (!eris)
            eris = me->FindNearestCreature(NPC_ERIS_HAVENFIRE, 100.0f, true);
        if (!eris)
            return nullptr;

        return dynamic_cast<classic_npc_eris_havenfire*>(eris->AI());
    }

    void KilledUnit(Unit* /*victim*/) override { }

    void DamageTaken(Unit* attacker, uint32& damage, DamageEffectType /*damageType*/, SpellInfo const* /*spellInfo*/) override
    {
        if (attacker && attacker->GetEntry() == NPC_ARCHER)
            damage = urand(80, 105);
    }

    void SpellHit(WorldObject* caster, SpellInfo const* spellInfo) override
    {
        if (spellInfo->Id == SPELL_SHOOT)
        {
            if (!urand(0, 10))
                me->CastSpell(me, SPELL_DEATHS_DOOR, true);
        }
        else if (caster && caster->IsPlayer())
        {
            Creature* eris = me->FindNearestCreature(NPC_ERIS_HAVENFIRE, 100.0f, true);
            if (!eris)
                return;

            if (classic_npc_eris_havenfire* erisAI = dynamic_cast<classic_npc_eris_havenfire*>(eris->AI()))
            {
                if (caster->GetGUID() != erisAI->m_playerGUID && erisAI->m_questStarted && !erisAI->m_cleanerSpawn)
                {
                    if (Creature* cleaner = me->SummonCreature(NPC_CLEANER, 3358.1096f, -3049.8063f, 166.226f, 1.87f, TEMPSUMMON_TIMED_DESPAWN_OUT_OF_COMBAT, 1000ms))
                    {
                        cleaner->AI()->AttackStart(caster->ToPlayer());
                        erisAI->m_questStarted = false;
                        erisAI->m_cleanerSpawn = true;
                        erisAI->FailEvent(erisAI->GetPlayer(), false);
                    }
                }
            }
        }
    }

    void MoveInLineOfSight(Unit* /*who*/) override { }

    void MovementInform(uint32 type, uint32 pointId) override
    {
        if (type != POINT_MOTION_TYPE)
            return;

        if (pointId == POINT_START_COMBAT)
        {
            me->SetWalk(true);
            me->GetMotionMaster()->MovePoint(POINT_END_EVENT, X, Y, Z, true, {}, GetEventSpeed());
            cX = 0.0f;
            cY = 0.0f;
            cZ = 0.0f;
        }
        else if (pointId == POINT_END_EVENT)
        {
            if (classic_npc_eris_havenfire* erisAI = GetErisAI())
                erisAI->PeasantReachedEnd(me);
        }
    }

    void UpdateAI(uint32 diff) override
    {
        if (m_needToMove)
        {
            me->SetWalk(true);
            me->GetMotionMaster()->MovePoint(POINT_START_COMBAT, cX, cY, cZ, true, {}, GetEventSpeed());
            m_needToMove = false;
        }

        if (!me->IsWalking())
            me->SetWalk(true);

        if (m_uiSayPeasantTimer < diff)
        {
            switch (rand32() % 30)
            {
                case 0:
                    ClassicScriptText(SAY_PEASANT_RANDOM_1, me);
                    break;
                case 1:
                    ClassicScriptText(SAY_PEASANT_RANDOM_2, me);
                    break;
                case 2:
                    ClassicScriptText(SAY_PEASANT_RANDOM_3, me);
                    break;
            }
            m_uiSayPeasantTimer = urand(20000, 50000);
        }
        else
            m_uiSayPeasantTimer -= diff;
    }
};

/******************************
*** go_mark_of_detonation ***
*******************************/

enum MarkOfDetonationData
{
    QUEST_WHEN_SMOKEY_SINGS_I_GET_VIOLENT   = 6041,
    SPELL_PLACING_SMOKEY_S_EXPLOSIVES       = 19250,
    TRIGGER_SCOURGE_STRUCTURE               = 12247
};

// Vanilla spawn import (sql/custom/world/2026_09_28_11_world_vanilla_spawns.sql): TC guid = base + VMaNGOS guid
constexpr ObjectGuid::LowType CLASSIC_CREATURE_GUID_BASE   = 20000000;
constexpr ObjectGuid::LowType CLASSIC_GAMEOBJECT_GUID_BASE = 30000000;

struct classic_go_mark_of_detonation : public GameObjectAI
{
    classic_go_mark_of_detonation(GameObject* go) : GameObjectAI(go) { }

    // VMaNGOS EffectDummyGameObj_go_mark_of_detonation (dummy effect of spell 19250 on this gameobject)
    void SpellHit(WorldObject* caster, SpellInfo const* spellInfo) override
    {
        if (spellInfo->Id != SPELL_PLACING_SMOKEY_S_EXPLOSIVES || !caster)
            return;

        Player* player = caster->ToPlayer();
        if (!player)
            return;

        if (Creature* creature = me->FindNearestCreature(TRIGGER_SCOURGE_STRUCTURE, 8.0f, true))
        {
            player->KilledMonsterCredit(creature->GetEntry(), creature->GetGUID());

            // VMaNGOS: SCRIPT_COMMAND_RESPAWN_GAMEOBJECT (despawn delay 180 s) for the fire objects of this structure
            // (key: VMaNGOS creature guid, values: VMaNGOS gameobject guids)
            static std::map<uint32, std::vector<uint32>> const fireObjectsMap =
            {
                { 53157, { 35947, 35948, 35949, 35950, 35951, 35952, 35953, 35954, 35955, 35956 } },
                { 53168, { 35936, 35937, 35938, 35939, 35940, 35941, 35942, 35943, 35944, 35945 } },
                { 54270, { 35903, 35904, 35905, 35906, 35907, 35908, 35909, 35910, 35911, 35912 } },
                { 54271, { 35892, 35893, 35894, 35895, 35896, 35897, 35898, 35899, 35900, 35901 } },
                { 56689, { 35958, 35959, 35960, 35961, 35962, 35963, 35964, 35965, 35966, 35967 } },
                { 92232, { 35881, 35882, 35883, 35884, 35885, 35886, 35887, 35888, 35889, 35890 } },
                { 92254, { 35925, 35926, 35927, 35928, 35929, 35930, 35931, 35932, 35933, 35934 } },
                { 92262, { 35914, 35915, 35916, 35917, 35918, 35919, 35920, 35921, 35922, 35923 } },
            };

            ObjectGuid::LowType const spawnId = creature->GetSpawnId();
            if (spawnId > CLASSIC_CREATURE_GUID_BASE)
            {
                auto itr = fireObjectsMap.find(uint32(spawnId - CLASSIC_CREATURE_GUID_BASE));
                if (itr != fireObjectsMap.end())
                {
                    for (uint32 goGuid : itr->second)
                    {
                        // same as TC MapScripts SCRIPT_COMMAND_RESPAWN_GAMEOBJECT
                        GameObject* fire = creature->GetMap()->GetGameObjectBySpawnId(CLASSIC_GAMEOBJECT_GUID_BASE + goGuid);
                        if (!fire || fire->isSpawned())
                            continue;

                        fire->SetLootState(GO_READY);
                        fire->SetRespawnTime(180);
                        fire->GetMap()->AddToMap(fire);
                    }
                }
            }

            creature->KillSelf();
        }

        // always return true when we are handling this spell and effect
        me->DespawnOrUnsummon();
    }
};

/*************************
*** npc_guard_didier / npc_caravan_mule ***
*************************/

enum GuardDidierData
{
    NPC_GUARD_DIDIER    = 16226,
    NPC_CARAVAN_MULE    = 16232,

    SAY_MULE_DIED       = 12118,
    SPELL_MARK_OF_DIDIER = 28114,
    GOSSIP_NOT_STARTED  = 7165,
    GOSSIP_MULE_DIED    = 7168,

    ACTION_GROUP_MEMBER_DIED = 1
};

// VMaNGOS CreatureGroup::DoForAllMembers. TC's CreatureGroup does not expose its members: search the caravan creatures
// around and keep the ones in the same formation (members of Didier's caravan are Didier and the mules).
// TODO(classic): needs VMaNGOS creature_groups leader 1383 (Didier) imported into world.creature_formations
// (TC leaderGUID/memberGUID = 20000000 + VMaNGOS guid); without a formation these group actions do nothing, as in VMaNGOS.
static void ForEachCaravanMember(Creature* source, std::function<void(Creature*)> const& func)
{
    CreatureGroup* group = source->GetFormation();
    if (!group)
        return;

    std::list<Creature*> candidates;
    source->GetCreatureListWithEntryInGrid(candidates, NPC_GUARD_DIDIER, 100.0f);
    source->GetCreatureListWithEntryInGrid(candidates, NPC_CARAVAN_MULE, 100.0f);
    for (Creature* member : candidates)
        if (member->GetFormation() == group)
            func(member);
}

struct ClassicCaravanPassiveAI : public ScriptedAI
{
    ClassicCaravanPassiveAI(Creature* creature) : ScriptedAI(creature) { }

    void EnableCombat(Unit* attacker)
    {
        me->SetReactState(REACT_AGGRESSIVE);

        ForEachCaravanMember(me, [attacker](Creature* member)
        {
            if (!member->HasReactState(REACT_AGGRESSIVE) && member->IsAlive())
            {
                member->SetReactState(REACT_AGGRESSIVE);
                member->AI()->AttackStart(attacker);
            }
        });
    }

    void DamageTaken(Unit* attacker, uint32& /*damage*/, DamageEffectType /*damageType*/, SpellInfo const* /*spellInfo*/) override
    {
        if (attacker && !me->HasReactState(REACT_AGGRESSIVE))
        {
            EnableCombat(attacker);
            AttackStart(attacker);
        }
    }

    void AttackStart(Unit* victim) override
    {
        if (!victim)
            return;

        if (me->HasReactState(REACT_PASSIVE))
        {
            if (me->IsWithinDistInMap(victim, me->GetAttackDistance(victim)))
                EnableCombat(victim);
            else
            {
                // always add threat even if passive to avoid constantly evading
                me->GetThreatManager().AddThreat(victim, 0.0f);
                return;
            }
        }

        ScriptedAI::AttackStart(victim);
    }
};

struct classic_npc_guard_didier : public ClassicCaravanPassiveAI
{
    classic_npc_guard_didier(Creature* creature) : ClassicCaravanPassiveAI(creature), m_muleDied(false) { }

    bool m_muleDied;

    void Reset() override { }

    // VMaNGOS JustRespawned
    void JustAppeared() override
    {
        m_muleDied = false;
        me->SetReactState(REACT_PASSIVE);
        me->SetGossipMenuId(GOSSIP_NOT_STARTED);
        ClassicCaravanPassiveAI::JustAppeared();
    }

    void JustDied(Unit* /*killer*/) override
    {
        m_muleDied = false;

        ForEachCaravanMember(me, [](Creature* member)
        {
            if (member->IsAlive())
                member->DespawnOrUnsummon(1ms);
        });
    }

    void JustReachedHome() override
    {
        if (m_muleDied)
        {
            m_muleDied = false;
            me->GetMotionMaster()->Clear();
            me->GetMotionMaster()->MoveIdle();
            me->Say(SAY_MULE_DIED);
            me->HandleEmoteCommand(EMOTE_ONESHOT_CRY);
            me->SetGossipMenuId(GOSSIP_MULE_DIED);
            me->SetNpcFlag(UNIT_NPC_FLAG_GOSSIP);

            ForEachCaravanMember(me, [](Creature* member)
            {
                if (member->IsAlive())
                {
                    if (member->HasAura(SPELL_MARK_OF_DIDIER))
                        member->RemoveAurasDueToSpell(SPELL_MARK_OF_DIDIER);

                    member->DespawnOrUnsummon(90s);
                }
            });
            me->DespawnOrUnsummon(90s);

            if (me->HasAura(SPELL_MARK_OF_DIDIER))
                me->RemoveAurasDueToSpell(SPELL_MARK_OF_DIDIER);
        }
        else
            me->SetReactState(REACT_PASSIVE);
    }

    // VMaNGOS GroupMemberJustDied (sent by the mule AI, TC has no formation member death hook)
    void DoAction(int32 action) override
    {
        if (action == ACTION_GROUP_MEMBER_DIED)
            m_muleDied = true;
    }
};

struct classic_npc_caravan_mule : public ClassicCaravanPassiveAI
{
    classic_npc_caravan_mule(Creature* creature) : ClassicCaravanPassiveAI(creature)
    {
        me->SetReactState(REACT_PASSIVE);
    }

    void Reset() override
    {
        me->SetReactState(REACT_PASSIVE);
    }

    void JustDied(Unit* /*killer*/) override
    {
        if (CreatureGroup* group = me->GetFormation())
            if (Creature* leader = group->GetLeader())
                if (leader != me && leader->IsAlive() && leader->AI())
                    leader->AI()->DoAction(ACTION_GROUP_MEMBER_DIED);
    }
};

void AddSC_classic_eastern_plaguelands()
{
    RegisterGameObjectAI(classic_go_darrowshire_trigger);
    RegisterCreatureAI(classic_npc_joseph_redpath);
    RegisterCreatureAI(classic_npc_eris_havenfire);
    RegisterCreatureAI(classic_npc_eris_havenfire_peasant);
    RegisterGameObjectAI(classic_go_mark_of_detonation);
    RegisterCreatureAI(classic_npc_guard_didier);
    RegisterCreatureAI(classic_npc_caravan_mule);
}
