/*
 * This file is part of the mod-playerbots module for AzerothCore. See AUTHORS file for Copyright
 * information; released under GNU GPL v2 license, redistribute/modify under version 2 of the License,
 * or (at your option) any later version.
 */

#include "CharacterCache.h"
#include "Chat.h"
#include "ChatCommand.h"
#include "ChatCommandTags.h"
#include "DatabaseEnv.h"
#include "FollowActions.h"
#include "GridDefines.h"
#include "GuildTaskMgr.h"
#include "BattlegroundMgr.h"
#include <array>
#include <map>
#include <set>
#include "Map.h"
#include "MapManager.h"
#include "ObjectAccessor.h"
#include "PerfMonitor.h"
#include "PhasingHandler.h"
#include "PlayerbotAI.h"
#include "PlayerbotGuildMgr.h"
#include "PlayerbotMgr.h"
#include "RBAC.h"
#include "Random.h"
#include "RandomPlayerbotMgr.h"
#include "ScriptMgr.h"
#include "StringFormat.h"
#include <fstream>
#include <sstream>
#include <unordered_map>
#include <unordered_set>

using namespace Trinity::ChatCommands;

class playerbots_commandscript : public CommandScript
{
public:
    playerbots_commandscript() : CommandScript("playerbots_commandscript") {}

    // The 3.3.5 table declared security levels (SEC_PLAYER / SEC_GAMEMASTER). A 12.x command carries an RBAC
    // permission and the session only checks the permissions the account was granted, so the two command roles
    // stand in for the levels: every account is granted the player command role, a game master and up the
    // game master command role.
    std::span<ChatCommandBuilder const> GetCommands() const override
    {
        static ChatCommandTable playerbotsAccountCommandTable = {
            {"setKey", HandleSetSecurityKeyCommand, rbac::RBAC_ROLE_PLAYER, Console::No},
            {"link", HandleLinkAccountCommand, rbac::RBAC_ROLE_PLAYER, Console::No},
            {"linkedAccounts", HandleViewLinkedAccountsCommand, rbac::RBAC_ROLE_PLAYER, Console::No},
            {"unlink", HandleUnlinkAccountCommand, rbac::RBAC_ROLE_PLAYER, Console::No},
        };

        static ChatCommandTable playerbotsCommandTable = {
            {"bot", HandlePlayerbotCommand, rbac::RBAC_ROLE_PLAYER, Console::No},
            {"addclass", HandleAddClassConsoleCommand, rbac::RBAC_ROLE_GAMEMASTER, Console::Yes},
            {"unbot", HandleUnbotConsoleCommand, rbac::RBAC_ROLE_GAMEMASTER, Console::Yes},
            {"moveto", HandleMoveToConsoleCommand, rbac::RBAC_ROLE_GAMEMASTER, Console::Yes},
            {"engage", HandleEngageConsoleCommand, rbac::RBAC_ROLE_GAMEMASTER, Console::Yes},
            {"exec", HandleExecCommand, rbac::RBAC_ROLE_GAMEMASTER, Console::Yes},
            {"jump", HandleJumpCommand, rbac::RBAC_ROLE_GAMEMASTER, Console::Yes},
            {"inspect", HandleInspectCommand, rbac::RBAC_ROLE_GAMEMASTER, Console::Yes},
            {"gtask", HandleGuildTaskCommand, rbac::RBAC_ROLE_GAMEMASTER, Console::Yes},
            {"pmon", HandlePerfMonCommand, rbac::RBAC_ROLE_GAMEMASTER, Console::Yes},
            {"bgstate", HandleBgStateCommand, rbac::RBAC_ROLE_GAMEMASTER, Console::Yes},
            {"spawnimport", HandleSpawnImportCommand, rbac::RBAC_ROLE_GAMEMASTER, Console::Yes},
            {"rndbot", HandleRandomPlayerbotCommand, rbac::RBAC_ROLE_GAMEMASTER, Console::Yes},
            {"account", playerbotsAccountCommandTable},
        };

        static ChatCommandTable commandTable = {
            {"playerbots", playerbotsCommandTable},
        };

        return commandTable;
    }

    static bool HandlePlayerbotCommand(ChatHandler* handler, char const* args)
    {
        return PlayerbotMgr::HandlePlayerbotMgrCommand(handler, args);
    }

    // Sends its own error so the core does not append its generic help text.
    static PlayerbotAI* GetOnlineBotAI(ChatHandler* handler, PlayerIdentifier const& target)
    {
        Player* player = target.GetConnectedPlayer();
        PlayerbotAI* botAI = player ? PlayerbotsMgr::instance().GetPlayerbotAI(player) : nullptr;
        if (!botAI)
            handler->SendSysMessage(Trinity::StringFormat("{} is not an online bot", target.GetName()));
        return botAI;
    }

    // From the console or SOAP there is no player object to send the command, so the bot sends it to itself.
    // The bot's security check always lets a bot command itself.
    static bool HandleExecCommand(ChatHandler* handler, PlayerIdentifier target, Tail command)
    {
        PlayerbotAI* botAI = GetOnlineBotAI(handler, target);
        if (!botAI)
            return false;

        if (command.empty())
        {
            handler->SendSysMessage("Usage: .playerbots exec <bot> <command> (state-changing commands; "
                                    "query replies go to the bot's master - use inspect)");
            return false;
        }

        Player* from = handler->GetSession() ? handler->GetSession()->GetPlayer() : botAI->GetBot();
        botAI->HandleCommand(CHAT_MSG_WHISPER, std::string(command), from);
        handler->SendSysMessage(Trinity::StringFormat("{}: '{}' sent", target.GetName(), std::string(command)));
        return true;
    }

    // Console/SOAP counterpart of the in-game `.playerbots bot addclass`: logs an AddClass-pool
    // character in without a master. The bot joins ConsoleBotHolder, so no random-bot activity is
    // scheduled for it — it stands still until ordered (`.playerbots exec <bot> <command>`) and is
    // observable with `.playerbots inspect <bot> <query>`. The pool is filled at startup from
    // accounts marked as AddClass (see RandomPlayerbotMgr::PrepareAddclassCache).
    static bool HandleAddClassConsoleCommand(ChatHandler* handler, Tail args)
    {
        std::string input(args);
        std::string classArg, teamArg;
        std::istringstream stream(input);
        stream >> classArg >> teamArg;

        static std::unordered_map<std::string, uint8> const classIds = {
            {"warrior", 1}, {"paladin", 2}, {"hunter", 3}, {"rogue", 4}, {"priest", 5},
            {"shaman", 7}, {"mage", 8}, {"warlock", 9}, {"druid", 11}};

        auto classItr = classIds.find(classArg);
        if (classItr == classIds.end())
        {
            handler->SendSysMessage(
                "Usage: .playerbots addclass <warrior|paladin|hunter|rogue|priest|shaman|mage|warlock|druid> "
                "[alliance|horde]");
            return false;
        }

        uint8 const claz = classItr->second;

        bool preferAlliance = true;
        bool const teamGiven = !teamArg.empty();
        if (teamGiven)
        {
            if (teamArg == "alliance" || teamArg == "a")
                preferAlliance = true;
            else if (teamArg == "horde" || teamArg == "h")
                preferAlliance = false;
            else
            {
                handler->SendSysMessage("addclass: unknown team (alliance|horde)");
                return false;
            }
        }

        auto pickFrom = [](std::unordered_set<ObjectGuid> const& pool) -> ObjectGuid
        {
            // Prefer the highest-level eligible character: the console command is used for rotation
            // tests at the level cap, while the pool also holds level-1 placeholders.
            ObjectGuid best;
            uint32 bestLevel = 0;
            for (ObjectGuid const& guid : pool)
            {
                if (ObjectAccessor::FindConnectedPlayer(guid))
                    continue;
                uint32 guildId = sCharacterCache->GetCharacterGuildIdByGuid(guid);
                if (guildId && PlayerbotGuildMgr::instance().IsRealGuild(guildId))
                    continue;

                uint32 const level = sCharacterCache->GetCharacterLevelByGuid(guid);
                if (best.IsEmpty() || level > bestLevel)
                {
                    best = guid;
                    bestLevel = level;
                }
            }
            return best;
        };

        auto tryPool = [&](bool isAlliance) -> ObjectGuid
        {
            return pickFrom(sRandomPlayerbotMgr.addclassCache[RandomPlayerbotMgr::GetTeamClassIdx(isAlliance, claz)]);
        };

        ObjectGuid picked = preferAlliance ? tryPool(true) : tryPool(false);
        if (picked.IsEmpty() && !teamGiven)
            picked = tryPool(!preferAlliance);

        if (picked.IsEmpty())
        {
            handler->SendSysMessage("addclass: no available characters in the AddClass pool");
            return false;
        }

        std::string name;
        sCharacterCache->GetCharacterNameByGuid(picked, name);

        ConsoleBotHolder::instance().AddPlayerBot(picked, 0);
        handler->SendSysMessage(Trinity::StringFormat(
            "addclass: logging in {} ({}); verify with '.playerbots inspect {} state'",
            name, classArg, name));
        return true;
    }

    // Console/SOAP cleanup: log out a bot owned by the console holder.
    static bool HandleUnbotConsoleCommand(ChatHandler* handler, PlayerIdentifier target)
    {
        Player* bot = target.GetConnectedPlayer();
        if (!bot)
        {
            handler->SendSysMessage(Trinity::StringFormat("{} is not an online player", target.GetName()));
            return false;
        }

        if (!ConsoleBotHolder::instance().GetPlayerBot(bot->GetGUID()))
        {
            handler->SendSysMessage(Trinity::StringFormat("{} is not a console-owned bot", target.GetName()));
            return false;
        }

        ConsoleBotHolder::instance().LogoutPlayerBot(bot->GetGUID());
        handler->SendSysMessage(Trinity::StringFormat("{}: logged out", target.GetName()));
        return true;
    }

    // Console/SOAP test aid: start attacking the nearest attackable unit around the bot. Bypasses
    // the master-relative chat order, so a console-owned bot (no master) can be pointed at a
    // training dummy or any neutral/hostile creature for rotation tests.
    static bool HandleEngageConsoleCommand(ChatHandler* handler, PlayerIdentifier target)
    {
        PlayerbotAI* botAI = GetOnlineBotAI(handler, target);
        if (!botAI)
            return false;

        Player* bot = botAI->GetBot();
        if (bot->IsInCombat())
        {
            handler->SendSysMessage(Trinity::StringFormat("{}: already in combat", target.GetName()));
            return false;
        }

        Unit* victim = nullptr;
        float bestDist = 40.0f;
        for (ObjectGuid const& guid : botAI->GetAiObjectContext()->GetValue<GuidVector>("all targets")->Get())
        {
            Unit* unit = botAI->GetUnit(guid);
            if (!unit || !unit->IsAlive() || !unit->IsInWorld() || bot->IsFriendlyTo(unit))
                continue;
            if (float const dist = bot->GetDistance(unit); dist < bestDist)
            {
                bestDist = dist;
                victim = unit;
            }
        }

        if (!victim)
        {
            handler->SendSysMessage(Trinity::StringFormat("{}: no attackable unit within 40 yd", target.GetName()));
            return false;
        }

        botAI->GetAiObjectContext()->GetValue<Unit*>("current target")->Set(victim);
        bot->SetSelection(victim->GetGUID());
        botAI->ChangeEngine(BOT_STATE_COMBAT);
        botAI->DoSpecificAction("attack");

        handler->SendSysMessage(Trinity::StringFormat("{}: engaging {} ({:.1f} yd)", target.GetName(),
                                                      victim->GetName(), bestDist));
        return true;
    }

    // Console/SOAP: walk a bot to explicit world coordinates (no master needed). Uses the normal
    // player-style spline and MoveUpdate broadcast, so observers see the same walk as any other move.
    // Coordinates are on the bot's current map; z omitted -> map height probed from the bot's z.
    static bool HandleMoveToConsoleCommand(ChatHandler* handler, PlayerIdentifier target, Tail args)
    {
        PlayerbotAI* botAI = GetOnlineBotAI(handler, target);
        if (!botAI)
            return false;

        Player* bot = botAI->GetBot();

        std::istringstream in{std::string(args)};
        float x = 0.0f, y = 0.0f, z = 0.0f;
        if (!(in >> x >> y))
        {
            handler->SendSysMessage("Usage: .playerbots moveto <bot> <x> <y> [z] (bot's current map)");
            return false;
        }

        bool const hasZ = static_cast<bool>(in >> z);
        if (!hasZ)
            z = bot->GetMapHeight(x, y, bot->GetPositionZ());

        float const dist = bot->GetDistance2d(x, y);
        if (dist > 200.0f)
        {
            handler->SendSysMessage(Trinity::StringFormat(
                "moveto: target is {:.1f} yd away (limit 200); use a closer coordinate", dist));
            return false;
        }

        bot->GetMotionMaster()->MovePoint(0, x, y, z);
        handler->SendSysMessage(Trinity::StringFormat("{}: moving to ({:.1f}, {:.1f}, {:.1f}), {:.0f} yd",
                                                      target.GetName(), x, y, z, dist));
        return true;
    }

    // Test/debug: trigger one random human-like hop on the bot right now, so the jump animation and
    // packet stream can be observed without the master running around waiting for the 20 s random roll.
    static bool HandleJumpCommand(ChatHandler* handler, PlayerIdentifier target)
    {
        PlayerbotAI* botAI = GetOnlineBotAI(handler, target);
        if (!botAI)
            return false;

        Player* bot = botAI->GetBot();
        if (!FollowAction::DoRandomJump(bot))
        {
            handler->SendSysMessage(Trinity::StringFormat(
                "{}: cannot jump here (dead, falling, steep slope, low ceiling or invalid ground)", target.GetName()));
            return false;
        }

        handler->SendSysMessage(Trinity::StringFormat("{}: jump", target.GetName()));
        return true;
    }

    static bool HandleInspectCommand(ChatHandler* handler, PlayerIdentifier target, Tail command)
    {
        PlayerbotAI* botAI = GetOnlineBotAI(handler, target);
        if (!botAI)
            return false;

        if (command.empty())
        {
            handler->SendSysMessage("Usage: .playerbots inspect <bot> <query> (state, position, tpos, "
                                    "movement, anim, target, hp, strategy, action, values, travel, budget)");
            return false;
        }

        std::string const result = botAI->HandleRemoteCommand(std::string(command));
        handler->SendSysMessage(Trinity::StringFormat("{}: {}", target.GetName(), result.empty() ? "<empty>" : result));
        return true;
    }

    static bool HandleRandomPlayerbotCommand(ChatHandler* handler, char const* args)
    {
        return RandomPlayerbotMgr::HandlePlayerbotConsoleCommand(handler, args);
    }

    // .playerbots bgstate - live battleground view for SOAP/external tooling: one line per running
    // instance (phase, match clock, score, players per side) and one per level bracket with a queue.
    static bool HandleBgStateCommand(ChatHandler* handler, char const* /*args*/)
    {
        struct BgQueueRef
        {
            BattlegroundTypeId type;
            BattlegroundQueueTypeId queueId;
            uint32 mapId;
            char const* name;
        };
        std::vector<BgQueueRef> queues;
        for (BattlegroundTypeId type : { BATTLEGROUND_WS, BATTLEGROUND_AB, BATTLEGROUND_AV })
        {
            BattlegroundTemplate const* bgTemplate = sBattlegroundMgr->GetBattlegroundTemplateByTypeId(type);
            if (!bgTemplate || bgTemplate->MapIDs.empty())
                continue;
            char const* name = type == BATTLEGROUND_AB ? "AB" : type == BATTLEGROUND_AV ? "AV" : "WSG";
            queues.push_back({ type,
                               BattlegroundMgr::BGQueueTypeId(uint16(bgTemplate->Id), BattlegroundQueueIdType::Battleground, false, 0),
                               uint32(bgTemplate->MapIDs.front()), name });
        }

        std::set<uint32> seenInstances;
        std::map<std::pair<uint32, uint8>, std::array<uint32, 2>> queued;

        auto visit = [&](Player* player)
        {
            if (!player || !player->IsInWorld())
                return;

            if (Battleground* bg = player->GetBattleground())
            {
                if (seenInstances.insert(bg->GetInstanceID()).second)
                {
                    if (bg->GetTypeID() == BATTLEGROUND_AB)
                        handler->SendSysMessage(Trinity::StringFormat(
                            "bg instance={} type=AB map={} bracket={} status={} elapsedMs={} remainingMs={} scoreA={} scoreH={} "
                            "playersA={} playersH={} nodes={}{}{}{}{}",
                            bg->GetInstanceID(), bg->GetMapId(), uint32(bg->GetBracketId()), uint32(bg->GetStatus()),
                            bg->GetElapsedTime(), bg->GetRemainingTime(), bg->GetTeamScore(TEAM_ALLIANCE),
                            bg->GetTeamScore(TEAM_HORDE), bg->GetPlayersCountByTeam(ALLIANCE), bg->GetPlayersCountByTeam(HORDE),
                            bg->GetArathiNodeStateForAI(0), bg->GetArathiNodeStateForAI(1), bg->GetArathiNodeStateForAI(2),
                            bg->GetArathiNodeStateForAI(3), bg->GetArathiNodeStateForAI(4)));
                    else if (bg->GetTypeID() == BATTLEGROUND_AV)
                    {
                        std::string avNodes;
                        for (uint8 node = 0; node < 15; ++node)
                            avNodes += std::to_string(bg->GetAlteracValleyNodeStateForAI(node));
                        handler->SendSysMessage(Trinity::StringFormat(
                            "bg instance={} type=AV map={} bracket={} status={} elapsedMs={} remainingMs={} scoreA={} scoreH={} "
                            "playersA={} playersH={} mines={}{} nodes={}",
                            bg->GetInstanceID(), bg->GetMapId(), uint32(bg->GetBracketId()), uint32(bg->GetStatus()),
                            bg->GetElapsedTime(), bg->GetRemainingTime(), bg->GetTeamScore(TEAM_ALLIANCE),
                            bg->GetTeamScore(TEAM_HORDE), bg->GetPlayersCountByTeam(ALLIANCE), bg->GetPlayersCountByTeam(HORDE),
                            uint32(bg->GetAlteracValleyMineOwnerForAI(0)), uint32(bg->GetAlteracValleyMineOwnerForAI(1)),
                            avNodes));
                    }
                    else
                        handler->SendSysMessage(Trinity::StringFormat(
                            "bg instance={} type=WSG map={} bracket={} status={} elapsedMs={} remainingMs={} scoreA={} scoreH={} "
                            "playersA={} playersH={}",
                            bg->GetInstanceID(), bg->GetMapId(), uint32(bg->GetBracketId()), uint32(bg->GetStatus()),
                            bg->GetElapsedTime(), bg->GetRemainingTime(), bg->GetTeamScore(TEAM_ALLIANCE),
                            bg->GetTeamScore(TEAM_HORDE), bg->GetPlayersCountByTeam(ALLIANCE), bg->GetPlayersCountByTeam(HORDE)));
                }
                return;
            }

            for (BgQueueRef const& queue : queues)
            {
                if (!player->InBattlegroundQueueForBattlegroundQueueType(queue.queueId))
                    continue;
                PVPDifficultyEntry const* diff = DB2Manager::GetBattlegroundBracketByLevel(queue.mapId, player->GetLevel());
                if (diff)
                    ++queued[{ uint32(queue.queueId.GetPacked()), uint8(diff->GetBracketId()) }]
                            [player->GetTeamId() == TEAM_ALLIANCE ? 0 : 1];
                break;
            }
        };

        // random bots and real players live in different containers
        for (auto const& [guid, bot] : sRandomPlayerbotMgr.GetAllBots())
        {
            (void)guid;
            visit(bot);
        }
        for (Player* player : sRandomPlayerbotMgr.GetPlayers())
            visit(player);

        for (auto const& [key, counts] : queued)
        {
            char const* name = "?";
            for (BgQueueRef const& queue : queues)
                if (uint32(queue.queueId.GetPacked()) == key.first)
                    name = queue.name;
            handler->SendSysMessage(Trinity::StringFormat("bg queue type={} bracket={} queuedA={} queuedH={}", name,
                                                         key.second, counts[0], counts[1]));
        }

        if (seenInstances.empty() && queued.empty())
            handler->SendSysMessage("bg state: no battleground running and no queue");
        return true;
    }

    static bool HandleGuildTaskCommand(ChatHandler* handler, char const* args)
    {
        return GuildTaskMgr::HandleConsoleCommand(handler, args);
    }

    static bool HandlePerfMonCommand(ChatHandler* /*handler*/, char const* args)
    {
        if (!strcmp(args, "reset"))
        {
            sPerfMonitor.Reset();
            return true;
        }

        if (!strcmp(args, "tick"))
        {
            sPerfMonitor.PrintStats(true, false);
            sPerfMonitor.DumpJson(true);
            return true;
        }

        if (!strcmp(args, "stack"))
        {
            sPerfMonitor.PrintStats(false, true);
            sPerfMonitor.DumpJson(false);
            return true;
        }

        if (!strcmp(args, "toggle"))
        {
            sPlayerbotAIConfig.PerfMonEnabled = !sPlayerbotAIConfig.PerfMonEnabled;
            if (sPlayerbotAIConfig.PerfMonEnabled)
                TC_LOG_INFO("playerbots", "Performance monitor enabled");
            else
                TC_LOG_INFO("playerbots", "Performance monitor disabled");
            return true;
        }

        sPerfMonitor.PrintStats();
        sPerfMonitor.DumpJson(false);
        return true;
    }

    // One-shot import of the Forever community spawn points (forever-db spm/spw segments).
    // Those carry planar coordinates only (a Questie-style addon needs no more), so the ground
    // height is resolved here through vmaps before the creature row is written. File format,
    // one point per line: entry<TAB>map<TAB>areaId<TAB>x<TAB>y
    // Guids start at 930000000, above the compacted range (max 920014001), so a re-run inserts a
    // second copy - check world.creature first when importing a newer snapshot.
    static bool HandleSpawnImportCommand(ChatHandler* handler, char const* args)
    {
        std::string const path = (args && *args) ? args : "/home/shenk/tools/tmp/spawn_import.tsv";
        std::ifstream in(path);
        if (!in)
        {
            handler->SendSysMessage(Trinity::StringFormat("spawn import: cannot open {}", path));
            return false;
        }

        PhaseShift const& phase = PhasingHandler::GetEmptyPhaseShift();
        std::unordered_map<uint32, Map*> maps;
        uint32 inserted = 0, noGround = 0, badLine = 0;
        uint64 guid = 930000000;
        std::string line;
        while (std::getline(in, line))
        {
            if (line.empty() || line[0] == '#')
                continue;

            std::istringstream fields(line);
            uint32 entry = 0, mapId = 0, areaId = 0;
            float x = 0.0f, y = 0.0f;
            if (!(fields >> entry >> mapId >> areaId >> x >> y))
            {
                ++badLine;
                continue;
            }

            auto [itr, created] = maps.try_emplace(mapId, nullptr);
            if (created)
                itr->second = sMapMgr->PrewarmContinentMap(mapId);
            Map* map = itr->second;
            if (!map)
            {
                ++badLine;
                continue;
            }

            float const z = map->GetHeight(phase, x, y, MAX_HEIGHT, true);
            if (z <= INVALID_HEIGHT + 1.0f)
            {
                ++noGround;
                continue;
            }

            WorldDatabase.PExecute(
                "INSERT INTO creature (guid, id, map, zoneId, areaId, position_x, position_y, position_z, orientation, spawntimesecs)"
                " VALUES ({}, {}, {}, 0, {}, {}, {}, {}, {}, 300)",
                guid++, entry, mapId, areaId, x, y, z, float(urand(0, 628)) / 100.0f);
            ++inserted;
        }

        handler->SendSysMessage(Trinity::StringFormat(
            "spawn import: inserted {}, no ground found {}, bad lines {} (from {})", inserted, noGround, badLine, path));
        return true;
    }


    static bool HandleSetSecurityKeyCommand(ChatHandler* handler, char const* args)
    {
        if (!args || !*args)
        {
            handler->PSendSysMessage("Usage: .playerbots account setKey <securityKey>");
            return false;
        }

        Player* player = handler->GetSession()->GetPlayer();
        std::string key = args;

        PlayerbotMgr* mgr = PlayerbotsMgr::instance().GetPlayerbotMgr(player);
        if (mgr)
        {
            mgr->HandleSetSecurityKeyCommand(player, key);
            return true;
        }
        else
        {
            handler->PSendSysMessage("PlayerbotMgr instance not found.");
            return false;
        }
    }

    static bool HandleLinkAccountCommand(ChatHandler* handler, char const* args)
    {
        if (!args || !*args)
            return false;

        char* accountName = strtok((char*)args, " ");
        char* key = strtok(nullptr, " ");

        if (!accountName || !key)
        {
            handler->PSendSysMessage("Usage: .playerbots account link <accountName> <securityKey>");
            return false;
        }

        Player* player = handler->GetSession()->GetPlayer();

        PlayerbotMgr* mgr = PlayerbotsMgr::instance().GetPlayerbotMgr(player);
        if (mgr)
        {
            mgr->HandleLinkAccountCommand(player, accountName, key);
            return true;
        }
        else
        {
            handler->PSendSysMessage("PlayerbotMgr instance not found.");
            return false;
        }
    }

    static bool HandleViewLinkedAccountsCommand(ChatHandler* handler, char const* /*args*/)
    {
        Player* player = handler->GetSession()->GetPlayer();

        PlayerbotMgr* mgr = PlayerbotsMgr::instance().GetPlayerbotMgr(player);
        if (mgr)
        {
            mgr->HandleViewLinkedAccountsCommand(player);
            return true;
        }
        else
        {
            handler->PSendSysMessage("PlayerbotMgr instance not found.");
            return false;
        }
    }

    static bool HandleUnlinkAccountCommand(ChatHandler* handler, char const* args)
    {
        if (!args || !*args)
            return false;

        char* accountName = strtok((char*)args, " ");
        if (!accountName)
        {
            handler->PSendSysMessage("Usage: .playerbots account unlink <accountName>");
            return false;
        }

        Player* player = handler->GetSession()->GetPlayer();

        PlayerbotMgr* mgr = PlayerbotsMgr::instance().GetPlayerbotMgr(player);
        if (mgr)
        {
            mgr->HandleUnlinkAccountCommand(player, accountName);
            return true;
        }
        else
        {
            handler->PSendSysMessage("PlayerbotMgr instance not found.");
            return false;
        }
    }
};

void AddPlayerbotsCommandscripts() { new playerbots_commandscript(); }
