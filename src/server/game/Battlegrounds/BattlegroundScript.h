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

#ifndef TRINITY_BATTLEGROUND_SCRIPT_H
#define TRINITY_BATTLEGROUND_SCRIPT_H

#include "ObjectGuid.h"
#include "SharedDefines.h"
#include "ZoneScript.h"

#ifdef TRINITY_API_USE_DYNAMIC_LINKING
#include <memory>
#endif

class Battleground;
class BattlegroundMap;
class ModuleReference;

class TC_GAME_API BattlegroundScript : public ZoneScript
{
public:
    explicit BattlegroundScript(BattlegroundMap* map) noexcept;
    ~BattlegroundScript() override = default;

    virtual void OnInit() { }
    virtual void OnUpdate([[maybe_unused]] uint32 diff) { }
    virtual void OnPrepareStage1() { }
    virtual void OnPrepareStage2() { }
    virtual void OnPrepareStage3() { }
    virtual void OnStart() { }
    virtual void OnEnd([[maybe_unused]] Team winner) { }
    virtual void OnPlayerJoined([[maybe_unused]] Player* player, [[maybe_unused]] bool inBattleground) { }
    virtual void OnPlayerLeft([[maybe_unused]] Player* player) { }
    virtual void OnPlayerKilled([[maybe_unused]] Player* victim, [[maybe_unused]] Player* killer) { }
    virtual void OnUnitKilled([[maybe_unused]] Creature* victim, [[maybe_unused]] Unit* killer) { }
    virtual Team GetPrematureWinner();

    // Optional battleground objective state for AI modules. Only scripts that implement the
    // corresponding game override these; 0/Empty means "not exposed".
    virtual uint8 GetFlagStateForAI([[maybe_unused]] TeamId flagTeam) const { return 0; }
    virtual ObjectGuid GetFlagPickerGUIDForAI([[maybe_unused]] TeamId flagTeam) const { return ObjectGuid::Empty; }
    // Classic Arathi Basin node state (node: 0 stables, 1 blacksmith, 2 farm, 3 lumber mill, 4 gold mine):
    // 0 neutral, 1 Alliance occupied, 2 Horde occupied, 3 Alliance contested, 4 Horde contested.
    virtual uint8 GetArathiNodeStateForAI([[maybe_unused]] uint8 node) const { return 0; }
    // Classic Alterac Valley objective state. Node state uses BG_AV_States numbering:
    // 1 assaulted, 2 destroyed, 3 controlled. Owners are TeamId values (2 = neutral).
    virtual uint8 GetAlteracValleyNodeStateForAI([[maybe_unused]] uint8 node) const { return 0; }
    virtual TeamId GetAlteracValleyNodeOwnerForAI([[maybe_unused]] uint8 node) const { return TEAM_NEUTRAL; }
    virtual TeamId GetAlteracValleyNodeTotalOwnerForAI([[maybe_unused]] uint8 node) const { return TEAM_NEUTRAL; }
    // Mine: 0 Irondeep (north), 1 Coldtooth (south).
    virtual TeamId GetAlteracValleyMineOwnerForAI([[maybe_unused]] uint8 mine) const { return TEAM_NEUTRAL; }
    virtual bool IsAlteracValleyCaptainAliveForAI([[maybe_unused]] TeamId team) const { return false; }

    void TriggerGameEvent(uint32 gameEventId, WorldObject* source = nullptr, WorldObject* target = nullptr) override;

protected:
    void UpdateWorldState(int32 worldStateId, int32 value, bool hidden = false) const;

    BattlegroundMap* battlegroundMap;
    Battleground* battleground;

private:
#ifdef TRINITY_API_USE_DYNAMIC_LINKING
    // Strong reference to the associated script module
    std::shared_ptr<ModuleReference> module_reference;
#endif // #ifndef TRINITY_API_USE_DYNAMIC_LINKING
};

class TC_GAME_API ArenaScript : public BattlegroundScript
{
public:
    explicit ArenaScript(BattlegroundMap* map);
    ~ArenaScript() override = default;

protected:
    GameObject* CreateObject(uint32 entry, float x, float y, float z, float o, float rotation0, float rotation1, float rotation2, float rotation3, GOState goState = GO_STATE_READY) const;
    Creature* CreateCreature(uint32 entry, float x, float y, float z, float o) const;
};

#endif // TRINITY_BATTLEGROUND_SCRIPT_H
