/*
 * This file is part of the mod-playerbots module for AzerothCore. See AUTHORS file for Copyright
 * information; released under GNU GPL v2 license, redistribute/modify under version 2 of the License,
 * or (at your option) any later version.
 */

#include "ChangeTalentsAction.h"
#include "AiFactory.h"
#include "AiObjectContext.h"
#include "ChatHelper.h"
#include "ClassicSpec.h"
#include "ClassicTalentBuilds.h"
#include "ClassicTalentsApply.h"
#include "DB2Stores.h"
#include "Event.h"
#include "PlayerbotAI.h"
#include "Playerbots.h"

using namespace ::Playerbot::Classic;

static std::string SpecName(uint8 cls, uint32 spec)
{
    // 1.60 clients keep one ChrSpecialization per class (the hotfix table has no rows for these
    // ids), so the store cannot name a build. Name the builds the module ships
    // (Api/ClassicTalentBuilds.cpp) in Chinese: the owner reads these replies, and "1. 255" told
    // nothing. The druid balance build is the Moonkin caster, so its name carries the form too.
    switch (cls)
    {
        case CLASS_WARRIOR: return spec == 71 ? "武器" : spec == 72 ? "狂暴" : "防护";
        case CLASS_PALADIN: return spec == 70 ? "惩戒" : spec == 65 ? "神圣" : "防护";
        case CLASS_HUNTER:  return spec == 254 ? "射击" : spec == 253 ? "兽王" : "生存";
        case CLASS_ROGUE:   return spec == 260 ? "战斗" : spec == 259 ? "刺杀" : "敏锐";
        case CLASS_PRIEST:  return spec == 257 ? "神圣" : spec == 256 ? "戒律" : "暗影";
        case CLASS_SHAMAN:  return spec == 263 ? "增强" : spec == 262 ? "元素" : "恢复";
        case CLASS_MAGE:    return spec == 64 ? "冰霜" : spec == 63 ? "火焰" : "奥术";
        case CLASS_WARLOCK: return spec == 265 ? "痛苦" : spec == 266 ? "恶魔学识" : "毁灭";
        case CLASS_DRUID:
            return spec == 102 ? "平衡(鸟德)" : spec == 103 ? "野性(猫)"
                 : spec == 104 ? "野性(熊)" : "恢复";
        default: break;
    }
    return std::to_string(spec);
}

static std::vector<uint32> SpecsForClass(uint8 cls)
{
    std::vector<uint32> specs;
    for (TalentBuild const& build : GetTalentBuilds())
        if (build.cls == cls && std::find(specs.begin(), specs.end(), build.spec) == specs.end())
            specs.push_back(build.spec);
    return specs;
}

std::string ChangeTalentsAction::SpecList()
{
    std::vector<uint32> const specs = SpecsForClass(bot->GetClass());
    std::ostringstream out;
    if (specs.empty())
    {
        out << "No classic talent builds for my class.";
        return out.str();
    }

    for (size_t i = 0; i < specs.size(); ++i)
        out << (i + 1) << ". " << SpecName(bot->GetClass(), specs[i]) << "\n";
    out << "Usage: talents spec <number>, talents auto, talents apply <link>";
    return out.str();
}

std::string ChangeTalentsAction::ApplySpec(uint32 specNo)
{
    std::vector<uint32> const specs = SpecsForClass(bot->GetClass());
    if (specNo == 0 || specNo > specs.size())
    {
        std::ostringstream out;
        out << "No such spec (1-" << specs.size() << ").";
        return out.str();
    }

    uint32 const spec = specs[specNo - 1];
    uint32 const previousSpec = GetSpecOverride(bot->GetGUID());
    SetSpecOverride(bot, spec);
    TalentsApplyResult const result = ApplyClassicTalents(bot, /*force*/ true);
    if (result != TalentsApplyResult::Ok)
    {
        // Nothing was applied (e.g. the bot is in combat): keep the old spec, otherwise the
        // strategies would be rebuilt for a spec the talents do not match.
        SetSpecOverride(bot, previousSpec);
        std::ostringstream failed;
        failed << "Switching to " << SpecName(bot->GetClass(), spec) << ": not applied now, ask me again";
        return failed.str();
    }

    std::ostringstream out;
    out << "Switching to " << SpecName(bot->GetClass(), spec) << ": talents set";
    botAI->ResetStrategies();
    return out.str();
}

bool ChangeTalentsAction::Execute(Event event)
{
    std::string const param = event.getParam();
    std::ostringstream out;

    if (param.empty())
    {
        out << "My spec is " << SpecName(bot->GetClass(), EffectiveSpecId(bot)) << ". " << SpecList();
    }
    else if (param.find("help") != std::string::npos)
    {
        out << SpecList();
    }
    else if (param.find("autopick") != std::string::npos || param.find("auto") != std::string::npos)
    {
        TalentsApplyResult const result = ApplyClassicTalents(bot, /*force*/ true);
        out << (result == TalentsApplyResult::Ok ? "Talents set" : "Talents not applied now, ask me again");
        botAI->ResetStrategies();
    }
    else if (param.find("spec list") != std::string::npos)
    {
        out << SpecList();
    }
    else if (param.rfind("spec ", 0) == 0 || param.rfind("setspec ", 0) == 0)
    {
        out << ApplySpec(atol(param.c_str() + param.find(' ') + 1));
    }
    else if (param.find("apply ") != std::string::npos)
    {
        std::string const code = param.substr(6);
        // Strip a Wowhead link down to its code if the master pasted a URL.
        size_t const slash = code.rfind('/');
        std::string const tail = slash != std::string::npos ? code.substr(slash + 1) : code;
        TalentsApplyResult const result = ApplyTalentCode(bot, tail);
        switch (result)
        {
            case TalentsApplyResult::Ok:
                out << "Talent code applied";
                // The owner's build decides the spec from now on: drop a pinned spec so the talent
                // inference (and the strategy set with it) follows the new build.
                SetSpecOverride(bot, 0);
                botAI->ResetStrategies();
                break;
            case TalentsApplyResult::Locked:
                out << "I am busy, ask me again";
                break;
            case TalentsApplyResult::InvalidTarget:
                out << "This talent code does not fit my class";
                break;
            default:
                out << "I cannot read this talent code";
                break;
        }
    }
    else
    {
        // A bare Wowhead code or link.
        TalentsApplyResult const result = ApplyTalentCode(bot, param);
        if (result != TalentsApplyResult::NotKnown)
        {
            out << (result == TalentsApplyResult::Ok ? "Talent code applied"
                    : result == TalentsApplyResult::Locked ? "I am busy, ask me again"
                    : result == TalentsApplyResult::InvalidTarget ? "This talent code does not fit my class"
                                                                 : "I cannot read this talent code");
            if (result == TalentsApplyResult::Ok)
            {
                SetSpecOverride(bot, 0);
                botAI->ResetStrategies();
            }
        }
        else
            out << "Unknown command. " << SpecList();
    }

    botAI->TellMaster(out);
    return true;
}

bool AutoSetTalentsAction::Execute(Event /*event*/)
{
    TalentsApplyResult const result = ApplyClassicTalents(bot, /*force*/ true);
    return result == TalentsApplyResult::Ok;
}
