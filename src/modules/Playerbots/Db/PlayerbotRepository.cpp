/*
 * This file is part of the mod-playerbots module for AzerothCore. See AUTHORS file for Copyright
 * information; released under GNU GPL v2 license, redistribute/modify under version 2 of the License,
 * or (at your option) any later version.
 */

#include "PlayerbotRepository.h"
#include "DatabaseEnv.h"
#include "StringFormat.h"
#include "AiObjectContext.h"
#include "ClassicSpec.h"
#include <cstdlib>

void PlayerbotRepository::Load(PlayerbotAI* botAI)
{
    ObjectGuid::LowType guid = botAI->GetBot()->GetGUID().GetCounter();

    QueryResult result = CharacterDatabase.PQuery("SELECT `key`,`value` FROM `playerbots_db_store` WHERE `guid` = {}", guid);
    if (!result)
        return;

    std::vector<std::string> values;
    std::string combatStrategies;
    std::string nonCombatStrategies;
    std::string deadStrategies;
    std::string storedSpec;

    do
    {
        Field* fields = result->Fetch();
        std::string const key = PlayerbotFieldGet<std::string>(fields[0]);
        std::string const value = PlayerbotFieldGet<std::string>(fields[1]);

        if (key == "value")
            values.push_back(value);
        else if (key == "co")
            combatStrategies = value;
        else if (key == "nc")
            nonCombatStrategies = value;
        else if (key == "dead")
            deadStrategies = value;
        else if (key == "spec")
            storedSpec = value;
    } while (result->NextRow());

    // A saved strategy string belongs to the spec the bot played when it was saved: the rotation is
    // chosen by spec (prot/arms/fury, affli/demo/destro, cat/bear/resto ...). After a respec, applying
    // the old snapshot would put the old rotation back over the spec-based defaults, so ignore it.
    // Rows saved before this key existed have no spec and keep the old behaviour.
    bool specMatches = true;
    if (!storedSpec.empty())
    {
        uint32 const stored = uint32(std::strtoul(storedSpec.c_str(), nullptr, 10));
        // The pinned spec lives in memory only: a restart drops it, and a low-level bot without
        // talents then falls back to the inferred class build, which differs from the spec the
        // rotation was saved for (37 of 200 bots logged a false respec on the first login after a
        // restart). Pin the saved spec back before comparing, unless the bot already has a pin
        // (an owner respec or the factory set one), so only a real respec is reported.
        if (stored && !Playerbot::Classic::GetSpecOverride(botAI->GetBot()->GetGUID()))
            Playerbot::Classic::SetSpecOverride(botAI->GetBot(), stored);
        uint32 const current = Playerbot::Classic::EffectiveSpecId(botAI->GetBot());
        specMatches = current == 0 || stored == current;
        if (!specMatches)
            TC_LOG_INFO("playerbots", "PlayerbotRepository: {} played spec {} when its strategies were saved, now spec {}; ignoring the saved rotation",
                        botAI->GetBot()->GetName(), stored, current);
    }

    if (specMatches)
    {
        if (!combatStrategies.empty())
        {
            botAI->ClearStrategies(BOT_STATE_COMBAT);
            botAI->ChangeStrategy("+chat", BOT_STATE_COMBAT);
            botAI->ChangeStrategy(combatStrategies, BOT_STATE_COMBAT);
        }
        if (!nonCombatStrategies.empty())
        {
            botAI->ClearStrategies(BOT_STATE_NON_COMBAT);
            botAI->ChangeStrategy("+chat", BOT_STATE_NON_COMBAT);
            botAI->ChangeStrategy(nonCombatStrategies, BOT_STATE_NON_COMBAT);
        }
        if (!deadStrategies.empty())
            botAI->ChangeStrategy(deadStrategies, BOT_STATE_DEAD);
    }

    botAI->GetAiObjectContext()->GetUntypedValue("outfit list");

    botAI->GetAiObjectContext()->Load(values);
}

void PlayerbotRepository::Save(PlayerbotAI* botAI)
{
    ObjectGuid::LowType guid = botAI->GetBot()->GetGUID().GetCounter();

    CharacterDatabaseTransaction trans = CharacterDatabase.BeginTransaction();

    trans->Append(Trinity::StringFormat("DELETE FROM `playerbots_db_store` WHERE `guid` = {}", guid).c_str());

    std::vector<std::string> data = botAI->GetAiObjectContext()->Save();
    for (std::vector<std::string>::iterator i = data.begin(); i != data.end(); ++i)
    {
        SaveValue(trans, guid, "value", *i);
    }

    SaveValue(trans, guid, "co", FormatStrategies("co", botAI->GetStrategies(BOT_STATE_COMBAT)));
    SaveValue(trans, guid, "nc", FormatStrategies("nc", botAI->GetStrategies(BOT_STATE_NON_COMBAT)));
    SaveValue(trans, guid, "dead", FormatStrategies("dead", botAI->GetStrategies(BOT_STATE_DEAD)));
    // Which spec the saved rotation belongs to; Load refuses a snapshot saved for another spec.
    SaveValue(trans, guid, "spec",
              std::to_string(Playerbot::Classic::EffectiveSpecId(botAI->GetBot())));

    CharacterDatabase.DirectCommitTransaction(trans);
}

std::string const PlayerbotRepository::FormatStrategies(std::string const /*type*/, std::vector<std::string> strategies)
{
    std::ostringstream out;
    for (std::vector<std::string>::iterator i = strategies.begin(); i != strategies.end(); ++i)
        out << "+" << (*i).c_str() << ",";

    std::string const res = out.str();
    return res.substr(0, res.size() - 1);
}

void PlayerbotRepository::Reset(PlayerbotAI* botAI)
{
    ObjectGuid::LowType guid = botAI->GetBot()->GetGUID().GetCounter();

    CharacterDatabase.DirectPExecute("DELETE FROM `playerbots_db_store` WHERE `guid` = {}", guid);
}

void PlayerbotRepository::SaveValue(CharacterDatabaseTransaction trans, uint32 guid, std::string const key,
                                    std::string const value)
{
    std::string escapedKey = key;
    std::string escapedValue = value;
    CharacterDatabase.EscapeString(escapedKey);
    CharacterDatabase.EscapeString(escapedValue);

    trans->Append(Trinity::StringFormat("INSERT INTO `playerbots_db_store` (`guid`, `key`, `value`) VALUES ({}, '{}', '{}')",
                                        guid, escapedKey, escapedValue).c_str());
}
