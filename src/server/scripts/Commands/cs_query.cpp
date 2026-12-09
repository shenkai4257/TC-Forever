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

/* ScriptData
Name: query_commandscript
%Complete: 100
Comment: Machine-readable JSON queries for agent tooling (SOAP). See reference/soap-agent-tooling.md (L1).
Category: commandscripts
EndScriptData */

// Every handler prints exactly one line of JSON:
//   {"v":1,"ok":true,"data":{...}}
//   {"v":1,"ok":false,"error":"..."}
// Text stays single-line on purpose: SOAP returns the console output verbatim and
// agents parse it directly.

#include "ScriptMgr.h"
#include "Battleground.h"
#include <array>
#include <map>
#include <set>
#include "BattlegroundMgr.h"
#include "Chat.h"
#include "ChatCommand.h"
#include "ChatCommandTags.h"
#include "DatabaseEnv.h"
#include "InstanceScript.h"
#include "Map.h"
#include "MapManager.h"
#include "ObjectAccessor.h"
#include "ObjectMgr.h"
#include "PhasingHandler.h"
#include "Player.h"
#include "QuestDef.h"
#include "RBAC.h"
#include "SpellAuras.h"
#include "SpellInfo.h"
#include "SpellMgr.h"
#include "World.h"
#include "WorldSession.h"
#include <string>
#include <string_view>

using namespace Trinity::ChatCommands;

namespace
{
    std::string JsonEscape(std::string_view text)
    {
        std::string out;
        out.reserve(text.size() + 2);
        out.push_back('"');
        for (char c : text)
        {
            switch (c)
            {
                case '"':  out += "\\\""; break;
                case '\\': out += "\\\\"; break;
                case '\n': out += "\\n";  break;
                case '\r': out += "\\r";  break;
                case '\t': out += "\\t";  break;
                default:
                    if (static_cast<unsigned char>(c) < 0x20)
                        out.push_back(' ');
                    else
                        out.push_back(c);
                    break;
            }
        }
        out.push_back('"');
        return out;
    }

    std::string SpellDisplayName(SpellInfo const* spell)
    {
        if (!spell || !spell->SpellName)
            return {};
        return (*spell->SpellName)[sWorld->GetDefaultDbcLocale()];
    }

    void SendJson(ChatHandler* handler, std::string const& json)
    {
        handler->SendSysMessage(json);
    }

    void SendError(ChatHandler* handler, std::string_view error)
    {
        SendJson(handler, "{\"v\":1,\"ok\":false,\"error\":" + JsonEscape(error) + "}");
    }

    // .q spell <id>
    bool HandleQuerySpellCommand(ChatHandler* handler, uint32 spellId)
    {
        SpellInfo const* spell = sSpellMgr->GetSpellInfo(spellId, DIFFICULTY_NONE);
        if (!spell)
        {
            SendError(handler, "spell not found");
            return true;
        }

        std::string json = "{\"v\":1,\"ok\":true,\"data\":{\"id\":" + std::to_string(spellId)
            + ",\"name\":" + JsonEscape(SpellDisplayName(spell))
            + ",\"family\":" + std::to_string(spell->SpellFamilyName)
            + ",\"schoolMask\":" + std::to_string(spell->SchoolMask)
            + ",\"stances\":" + Trinity::StringFormat("\"0x{:X}\"", spell->Stances)
            + ",\"rank\":" + std::to_string(spell->ChainEntry ? spell->ChainEntry->rank : 0)
            + ",\"effects\":[";

        bool first = true;
        for (SpellEffectInfo const& effect : spell->GetEffects())
        {
            if (!first)
                json += ',';
            first = false;
            json += "{\"i\":" + std::to_string(uint32(effect.EffectIndex))
                + ",\"effect\":" + std::to_string(uint32(effect.Effect))
                + ",\"aura\":" + std::to_string(uint32(effect.ApplyAuraName))
                + ",\"trigger\":" + std::to_string(effect.TriggerSpell)
                + ",\"misc\":" + std::to_string(effect.MiscValue)
                + ",\"base\":" + Trinity::StringFormat("{:.3f}", effect.BasePoints)
                + ",\"targetA\":" + std::to_string(uint32(effect.TargetA.GetTarget()))
                + "}";
        }
        json += "]}}";
        SendJson(handler, json);
        return true;
    }

    // .q aura <player> [spellId]
    bool HandleQueryAuraCommand(ChatHandler* handler, PlayerIdentifier who, Optional<uint32> spellId)
    {
        Player* player = who.GetConnectedPlayer();
        if (!player)
        {
            SendError(handler, "player not online");
            return true;
        }

        std::string json = "{\"v\":1,\"ok\":true,\"data\":{\"player\":" + JsonEscape(player->GetName())
            + ",\"auras\":[";

        bool first = true;
        for (AuraApplication* app : player->GetVisibleAuras())
        {
            Aura const* aura = app->GetBase();
            if (spellId && aura->GetId() != *spellId)
                continue;

            if (!first)
                json += ',';
            first = false;

            bool selfCast = aura->GetCasterGUID() == player->GetGUID();
            // Report the flags actually sent to the client (same recomputation as
            // AuraApplication::BuildUpdatePacket): the 1.60 client reads 0x2 as "self cast",
            // so a non self aura must not carry it.
            uint16 sentFlags = app->GetFlags();
            if (selfCast)
                sentFlags |= AFLAG_SELF_CAST;
            else
                sentFlags &= ~uint16(AFLAG_SELF_CAST | AFLAG_POSITIVE);

            json += "{\"slot\":" + std::to_string(app->GetSlot())
                + ",\"spellId\":" + std::to_string(aura->GetId())
                + ",\"name\":" + JsonEscape(SpellDisplayName(aura->GetSpellInfo()))
                + ",\"caster\":" + JsonEscape(aura->GetCasterGUID().ToString())
                + ",\"self\":" + (selfCast ? "true" : "false")
                + ",\"flags\":" + std::to_string(sentFlags)
                + ",\"effectMask\":" + std::to_string(app->GetEffectMask())
                + ",\"stacks\":" + std::to_string(aura->GetStackAmount())
                + ",\"duration\":" + std::to_string(aura->GetDuration())
                + ",\"maxDuration\":" + std::to_string(aura->GetMaxDuration())
                + "}";
        }
        json += "]}}";
        SendJson(handler, json);
        return true;
    }

    // .q player <player>
    bool HandleQueryPlayerCommand(ChatHandler* handler, PlayerIdentifier who)
    {
        Player* player = who.GetConnectedPlayer();
        if (!player)
        {
            SendError(handler, "player not online");
            return true;
        }

        std::string json = "{\"v\":1,\"ok\":true,\"data\":{\"name\":" + JsonEscape(player->GetName())
            + ",\"guid\":" + JsonEscape(player->GetGUID().ToString())
            + ",\"level\":" + std::to_string(player->GetLevel())
            + ",\"class\":" + std::to_string(player->GetClass())
            + ",\"race\":" + std::to_string(player->GetRace())
            + ",\"map\":" + std::to_string(player->GetMapId())
            + ",\"x\":" + Trinity::StringFormat("{:.2f}", player->GetPositionX())
            + ",\"y\":" + Trinity::StringFormat("{:.2f}", player->GetPositionY())
            + ",\"z\":" + Trinity::StringFormat("{:.2f}", player->GetPositionZ())
            + ",\"health\":" + std::to_string(player->GetHealth())
            + ",\"maxHealth\":" + std::to_string(player->GetMaxHealth())
            + ",\"power\":" + std::to_string(player->GetPower(player->GetPowerType()))
            + ",\"maxPower\":" + std::to_string(player->GetMaxPower(player->GetPowerType()))
            + ",\"money\":" + std::to_string(player->GetMoney())
            + ",\"auras\":" + std::to_string(player->GetVisibleAuras().size())
            + "}}";
        SendJson(handler, json);
        return true;
    }

    // .q players
    bool HandleQueryPlayersCommand(ChatHandler* handler)
    {
        std::string json = "{\"v\":1,\"ok\":true,\"data\":{\"players\":[";
        bool first = true;
        for (auto const& entry : sWorld->GetAllSessions())
        {
            WorldSession* session = entry.second;
            Player* player = session ? session->GetPlayer() : nullptr;
            if (!player)
                continue;

            if (!first)
                json += ',';
            first = false;

            json += "{\"name\":" + JsonEscape(player->GetName())
                + ",\"guid\":" + JsonEscape(player->GetGUID().ToString())
                + ",\"level\":" + std::to_string(player->GetLevel())
                + ",\"class\":" + std::to_string(player->GetClass())
                + ",\"map\":" + std::to_string(player->GetMapId())
                + ",\"x\":" + Trinity::StringFormat("{:.1f}", player->GetPositionX())
                + ",\"y\":" + Trinity::StringFormat("{:.1f}", player->GetPositionY())
                + ",\"health\":" + std::to_string(player->GetHealth())
                + "}";
        }
        json += "]}}";
        SendJson(handler, json);
        return true;
    }

    // .q bg - live battleground view: every running instance (map, bracket, phase, match clock, score,
    // players per side) plus the Warsong Gulch queue per level bracket. Lets an external tool follow a
    // match over SOAP instead of grepping the server log.
    bool HandleQueryBattlegroundCommand(ChatHandler* handler)
    {
        BattlegroundQueueTypeId const wsQueueId =
            BattlegroundMgr::BGQueueTypeId(BATTLEGROUND_WS, BattlegroundQueueIdType::Battleground, false, 0);
        BattlegroundTemplate const* wsTemplate = sBattlegroundMgr->GetBattlegroundTemplateByTypeId(BATTLEGROUND_WS);
        uint32 const wsMapId = (wsTemplate && !wsTemplate->MapIDs.empty()) ? uint32(wsTemplate->MapIDs.front()) : 489;

        std::string instances = "[";
        bool firstInstance = true;
        std::set<uint32> seen;

        // bracket -> queued per team (0 alliance, 1 horde)
        std::map<uint32, std::array<uint32, 2>> queued;

        for (auto const& entry : sWorld->GetAllSessions())
        {
            WorldSession* session = entry.second;
            Player* player = session ? session->GetPlayer() : nullptr;
            if (!player || !player->IsInWorld())
                continue;

            if (Battleground* bg = player->GetBattleground())
            {
                if (seen.insert(bg->GetInstanceID()).second)
                {
                    if (!firstInstance)
                        instances += ',';
                    firstInstance = false;

                    instances += "{\"instance\":" + std::to_string(bg->GetInstanceID())
                        + ",\"map\":" + std::to_string(bg->GetMapId())
                        + ",\"bracket\":" + std::to_string(uint32(bg->GetBracketId()))
                        + ",\"status\":" + std::to_string(uint32(bg->GetStatus()))
                        + ",\"elapsedMs\":" + std::to_string(bg->GetElapsedTime())
                        + ",\"scoreA\":" + std::to_string(bg->GetTeamScore(TEAM_ALLIANCE))
                        + ",\"scoreH\":" + std::to_string(bg->GetTeamScore(TEAM_HORDE))
                        + ",\"playersA\":" + std::to_string(bg->GetPlayersCountByTeam(ALLIANCE))
                        + ",\"playersH\":" + std::to_string(bg->GetPlayersCountByTeam(HORDE))
                        + "}";
                }
            }
            else if (player->InBattlegroundQueueForBattlegroundQueueType(wsQueueId))
            {
                PVPDifficultyEntry const* diff =
                    DB2Manager::GetBattlegroundBracketByLevel(wsMapId, player->GetLevel());
                if (diff)
                    ++queued[uint32(diff->GetBracketId())][player->GetTeamId() == TEAM_ALLIANCE ? 0 : 1];
            }
        }
        instances += "]";

        std::string queues = "[";
        bool firstQueue = true;
        for (auto const& [bracket, counts] : queued)
        {
            if (!firstQueue)
                queues += ',';
            firstQueue = false;
            queues += "{\"bracket\":" + std::to_string(bracket) + ",\"queuedA\":" + std::to_string(counts[0]) +
                      ",\"queuedH\":" + std::to_string(counts[1]) + "}";
        }
        queues += "]";

        SendJson(handler, "{\"v\":1,\"ok\":true,\"data\":{\"battlegrounds\":" + instances + ",\"queues\":" + queues + "}}");
        return true;
    }

    // .q quest <id>
    std::string CollectQuestNpcs(char const* table, uint32 questId)
    {
        std::string out = "[";
        std::string sql = Trinity::StringFormat("SELECT id FROM {} WHERE quest = {}", table, questId);
        if (QueryResult result = WorldDatabase.Query(sql.c_str()))
        {
            bool first = true;
            do
            {
                if (!first)
                    out += ',';
                first = false;
                out += std::to_string(result->Fetch()[0].GetUInt32());
            } while (result->NextRow());
        }
        out += ']';
        return out;
    }

    bool HandleQueryQuestCommand(ChatHandler* handler, uint32 questId)
    {
        Quest const* quest = sObjectMgr->GetQuestTemplate(questId);
        if (!quest)
        {
            SendError(handler, "quest not found");
            return true;
        }

        std::string json = "{\"v\":1,\"ok\":true,\"data\":{\"id\":" + std::to_string(questId)
            + ",\"title\":" + JsonEscape(quest->GetLogTitle())
            + ",\"level\":" + std::to_string(quest->GetClassicQuestLevel())
            + ",\"type\":" + std::to_string(quest->GetQuestType())
            + ",\"zone\":" + std::to_string(quest->GetZoneOrSort())
            + ",\"prev\":" + std::to_string(quest->GetPrevQuestId())
            + ",\"next\":" + std::to_string(quest->GetNextQuestId())
            + ",\"suggestedPlayers\":" + std::to_string(quest->GetSuggestedPlayers())
            + ",\"starters\":" + CollectQuestNpcs("creature_queststarter", questId)
            + ",\"enders\":" + CollectQuestNpcs("creature_questender", questId)
            + ",\"objectives\":[";

        bool firstObjective = true;
        for (QuestObjective const& objective : quest->GetObjectives())
        {
            if (!firstObjective)
                json += ',';
            firstObjective = false;
            json += "{\"id\":" + std::to_string(objective.ID)
                + ",\"type\":" + std::to_string(uint32(objective.Type))
                + ",\"objectId\":" + std::to_string(objective.ObjectID)
                + ",\"amount\":" + std::to_string(objective.Amount)
                + ",\"desc\":" + JsonEscape(objective.Description)
                + "}";
        }
        json += "]}}";
        SendJson(handler, json);
        return true;
    }

    // .q instance <player>
    bool HandleQueryInstanceCommand(ChatHandler* handler, PlayerIdentifier who)
    {
        Player* player = who.GetConnectedPlayer();
        if (!player)
        {
            SendError(handler, "player not online");
            return true;
        }

        Map* map = player->GetMap();
        InstanceMap* instanceMap = map ? map->ToInstanceMap() : nullptr;
        InstanceScript* instance = instanceMap ? instanceMap->GetInstanceScript() : nullptr;
        if (!instance)
        {
            SendError(handler, "player is not in an instance");
            return true;
        }

        std::string json = "{\"v\":1,\"ok\":true,\"data\":{\"map\":" + std::to_string(map->GetId())
            + ",\"instance\":" + std::to_string(map->GetInstanceId())
            + ",\"encounters\":[";
        for (uint32 id = 0; id < instance->GetEncounterCount(); ++id)
        {
            if (id)
                json += ',';
            EncounterState state = instance->GetBossState(id);
            json += "{\"id\":" + std::to_string(id)
                + ",\"state\":" + std::to_string(uint32(state))
                + ",\"name\":" + JsonEscape(InstanceScript::GetBossStateName(uint8(state)))
                + "}";
        }
        json += "]}}";
        SendJson(handler, json);
        return true;
    }

    // .t quest link|unlink <quest> <creature> start|end
    bool HandleEditQuestRelation(ChatHandler* handler, bool link, uint32 questId, uint32 creatureEntry, std::string_view relation)
    {
        if (!sObjectMgr->GetQuestTemplate(questId))
        {
            SendError(handler, "quest not found");
            return true;
        }

        bool isStart;
        if (relation == "start")
            isStart = true;
        else if (relation == "end")
            isStart = false;
        else
        {
            SendError(handler, "relation must be start or end");
            return true;
        }

        char const* table = isStart ? "creature_queststarter" : "creature_questender";
        if (link)
            WorldDatabase.Execute(Trinity::StringFormat("INSERT IGNORE INTO {} (id, quest) VALUES ({}, {})", table, creatureEntry, questId).c_str());
        else
            WorldDatabase.Execute(Trinity::StringFormat("DELETE FROM {} WHERE id = {} AND quest = {}", table, creatureEntry, questId).c_str());

        if (isStart)
            sObjectMgr->LoadCreatureQuestStarters();
        else
            sObjectMgr->LoadCreatureQuestEnders();

        TC_LOG_INFO("misc", "SOAP edit: {} quest {} with creature {} ({})", link ? "link" : "unlink", questId, creatureEntry, relation);

        std::string json = "{\"v\":1,\"ok\":true,\"data\":{\"action\":" + JsonEscape(link ? "link" : "unlink")
            + ",\"quest\":" + std::to_string(questId)
            + ",\"creature\":" + std::to_string(creatureEntry)
            + ",\"relation\":" + JsonEscape(relation)
            + "}}";
        SendJson(handler, json);
        return true;
    }

    bool HandleEditQuestLinkCommand(ChatHandler* handler, uint32 questId, uint32 creatureEntry, std::string_view relation)
    {
        return HandleEditQuestRelation(handler, true, questId, creatureEntry, relation);
    }

    bool HandleEditQuestUnlinkCommand(ChatHandler* handler, uint32 questId, uint32 creatureEntry, std::string_view relation)
    {
        return HandleEditQuestRelation(handler, false, questId, creatureEntry, relation);
    }

    // .t aura <player> <spellId> add|remove
    bool HandleEditAuraAddCommand(ChatHandler* handler, PlayerIdentifier who, uint32 spellId)
    {
        Player* player = who.GetConnectedPlayer();
        if (!player)
        {
            SendError(handler, "player not online");
            return true;
        }

        SpellInfo const* spell = sSpellMgr->GetSpellInfo(spellId, DIFFICULTY_NONE);
        if (!spell)
        {
            SendError(handler, "spell not found");
            return true;
        }

        if (!player->AddAura(spellId, player))
        {
            SendError(handler, "aura could not be applied");
            return true;
        }

        std::string json = "{\"v\":1,\"ok\":true,\"data\":{\"action\":\"add\",\"player\":" + JsonEscape(player->GetName())
            + ",\"spellId\":" + std::to_string(spellId)
            + ",\"name\":" + JsonEscape(SpellDisplayName(spell))
            + "}}";
        SendJson(handler, json);
        return true;
    }

    bool HandleEditAuraRemoveCommand(ChatHandler* handler, PlayerIdentifier who, uint32 spellId)
    {
        Player* player = who.GetConnectedPlayer();
        if (!player)
        {
            SendError(handler, "player not online");
            return true;
        }

        player->RemoveAurasDueToSpell(spellId);

        std::string json = "{\"v\":1,\"ok\":true,\"data\":{\"action\":\"remove\",\"player\":" + JsonEscape(player->GetName())
            + ",\"spellId\":" + std::to_string(spellId)
            + "}}";
        SendJson(handler, json);
        return true;
    }

    // .t teleport <player> <map> <x> <y> <z>
    bool HandleEditTeleportCommand(ChatHandler* handler, PlayerIdentifier who, uint32 mapId, float x, float y, float z)
    {
        Player* player = who.GetConnectedPlayer();
        if (!player)
        {
            SendError(handler, "player not online");
            return true;
        }

        player->TeleportTo(mapId, x, y, z, player->GetOrientation());

        std::string json = "{\"v\":1,\"ok\":true,\"data\":{\"player\":" + JsonEscape(player->GetName())
            + ",\"map\":" + std::to_string(mapId)
            + ",\"x\":" + Trinity::StringFormat("{:.2f}", x)
            + ",\"y\":" + Trinity::StringFormat("{:.2f}", y)
            + ",\"z\":" + Trinity::StringFormat("{:.2f}", z)
            + "}}";
        SendJson(handler, json);
        return true;
    }

    // .t spawn <entry> <map> <x> <y>
    bool HandleEditSpawnCommand(ChatHandler* handler, uint32 entry, uint32 mapId, float x, float y)
    {
        if (!sObjectMgr->GetCreatureTemplate(entry))
        {
            SendError(handler, "creature template not found");
            return true;
        }

        Map* map = sMapMgr->PrewarmContinentMap(mapId);
        if (!map)
        {
            SendError(handler, "map not available");
            return true;
        }

        float const z = map->GetHeight(PhasingHandler::GetEmptyPhaseShift(), x, y, MAX_HEIGHT, true);
        if (z <= INVALID_HEIGHT + 1.0f)
        {
            SendError(handler, "no ground at that position");
            return true;
        }

        uint32 guid = 0;
        if (QueryResult result = WorldDatabase.Query("SELECT MAX(guid) FROM creature WHERE guid >= 930000000"))
            guid = result->Fetch()[0].GetUInt32();
        guid = std::max<uint32>(guid + 1, 930000000);

        WorldDatabase.Execute(Trinity::StringFormat(
            "INSERT INTO creature (guid, id, map, zoneId, areaId, position_x, position_y, position_z, orientation, spawntimesecs)"
            " VALUES ({}, {}, {}, 0, 0, {}, {}, {}, {}, 300)",
            guid, entry, mapId, x, y, z, float(urand(0, 628)) / 100.0f).c_str());

        std::string json = "{\"v\":1,\"ok\":true,\"data\":{\"guid\":" + std::to_string(guid)
            + ",\"entry\":" + std::to_string(entry)
            + ",\"map\":" + std::to_string(mapId)
            + ",\"x\":" + Trinity::StringFormat("{:.2f}", x)
            + ",\"y\":" + Trinity::StringFormat("{:.2f}", y)
            + ",\"z\":" + Trinity::StringFormat("{:.2f}", z)
            + ",\"note\":\"spawn applies after respawn/restart\"}}";
        SendJson(handler, json);
        return true;
    }

    class query_commandscript : public CommandScript
    {
    public:
        query_commandscript() : CommandScript("query_commandscript") { }

        std::span<ChatCommandBuilder const> GetCommands() const override
        {
            static ChatCommandTable editQuestCommandTable =
            {
                { "link",   HandleEditQuestLinkCommand,   rbac::RBAC_PERM_COMMAND_DEBUG, Console::Yes },
                { "unlink", HandleEditQuestUnlinkCommand, rbac::RBAC_PERM_COMMAND_DEBUG, Console::Yes },
            };
            static ChatCommandTable editAuraCommandTable =
            {
                { "add",    HandleEditAuraAddCommand,    rbac::RBAC_PERM_COMMAND_DEBUG, Console::Yes },
                { "remove", HandleEditAuraRemoveCommand, rbac::RBAC_PERM_COMMAND_DEBUG, Console::Yes },
            };
            static ChatCommandTable editCommandTable =
            {
                { "quest",    editQuestCommandTable },
                { "aura",     editAuraCommandTable },
                { "teleport", HandleEditTeleportCommand, rbac::RBAC_PERM_COMMAND_DEBUG, Console::Yes },
                { "spawn",    HandleEditSpawnCommand,    rbac::RBAC_PERM_COMMAND_DEBUG, Console::Yes },
            };
            static ChatCommandTable queryCommandTable =
            {
                { "spell",  HandleQuerySpellCommand,  rbac::RBAC_PERM_COMMAND_DEBUG, Console::Yes },
                { "aura",   HandleQueryAuraCommand,   rbac::RBAC_PERM_COMMAND_DEBUG, Console::Yes },
                { "player", HandleQueryPlayerCommand, rbac::RBAC_PERM_COMMAND_DEBUG, Console::Yes },
                { "players", HandleQueryPlayersCommand, rbac::RBAC_PERM_COMMAND_DEBUG, Console::Yes },
                { "quest",  HandleQueryQuestCommand,  rbac::RBAC_PERM_COMMAND_DEBUG, Console::Yes },
                { "instance", HandleQueryInstanceCommand, rbac::RBAC_PERM_COMMAND_DEBUG, Console::Yes },
                { "bg",     HandleQueryBattlegroundCommand, rbac::RBAC_PERM_COMMAND_DEBUG, Console::Yes },
            };
            static ChatCommandTable commandTable =
            {
                { "q", queryCommandTable },
                { "t", editCommandTable },
            };
            return commandTable;
        }
    };
}

void AddSC_query_commandscript()
{
    new query_commandscript();
}
