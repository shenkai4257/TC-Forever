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
#include "Chat.h"
#include "ChatCommand.h"
#include "ChatCommandTags.h"
#include "ObjectAccessor.h"
#include "Player.h"
#include "RBAC.h"
#include "SpellAuras.h"
#include "SpellInfo.h"
#include "SpellMgr.h"
#include "World.h"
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
            json += "{\"slot\":" + std::to_string(app->GetSlot())
                + ",\"spellId\":" + std::to_string(aura->GetId())
                + ",\"name\":" + JsonEscape(SpellDisplayName(aura->GetSpellInfo()))
                + ",\"caster\":" + JsonEscape(aura->GetCasterGUID().ToString())
                + ",\"self\":" + (selfCast ? "true" : "false")
                + ",\"flags\":" + std::to_string(app->GetFlags())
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

    class query_commandscript : public CommandScript
    {
    public:
        query_commandscript() : CommandScript("query_commandscript") { }

        std::span<ChatCommandBuilder const> GetCommands() const override
        {
            static ChatCommandTable queryCommandTable =
            {
                { "spell",  HandleQuerySpellCommand,  rbac::RBAC_PERM_COMMAND_DEBUG, Console::Yes },
                { "aura",   HandleQueryAuraCommand,   rbac::RBAC_PERM_COMMAND_DEBUG, Console::Yes },
                { "player", HandleQueryPlayerCommand, rbac::RBAC_PERM_COMMAND_DEBUG, Console::Yes },
            };
            static ChatCommandTable commandTable =
            {
                { "q", queryCommandTable },
            };
            return commandTable;
        }
    };
}

void AddSC_query_commandscript()
{
    new query_commandscript();
}
