/*
 * This file is part of the mod-playerbots module for AzerothCore. See AUTHORS file for Copyright
 * information; released under GNU GPL v2 license, redistribute/modify under version 2 of the License,
 * or (at your option) any later version.
 */

#include "PartyMemberWithoutBlessingValue.h"

#include "AiFactory.h"
#include "Playerbots.h"

extern std::vector<std::string> split(std::string const s, char delim);

namespace
{
    enum class BlessingKind
    {
        Might,
        Wisdom,
        Kings,
        None,
    };

    bool HasBlessingKind(PlayerbotAI* botAI, Unit* target, BlessingKind kind)
    {
        switch (kind)
        {
            case BlessingKind::Might:
                return botAI->HasAura("blessing of might", target) ||
                       botAI->HasAura("greater blessing of might", target);
            case BlessingKind::Wisdom:
                return botAI->HasAura("blessing of wisdom", target) ||
                       botAI->HasAura("greater blessing of wisdom", target);
            case BlessingKind::Kings:
                return botAI->HasAura("blessing of kings", target) ||
                       botAI->HasAura("greater blessing of kings", target);
            default:
                return false;
        }
    }

    bool HasBlessingKindFromMe(PlayerbotAI* botAI, Unit* target, BlessingKind kind)
    {
        switch (kind)
        {
            case BlessingKind::Might:
                return botAI->HasAura("blessing of might", target, false, true) ||
                       botAI->HasAura("greater blessing of might", target, false, true);
            case BlessingKind::Wisdom:
                return botAI->HasAura("blessing of wisdom", target, false, true) ||
                       botAI->HasAura("greater blessing of wisdom", target, false, true);
            case BlessingKind::Kings:
                return botAI->HasAura("blessing of kings", target, false, true) ||
                       botAI->HasAura("greater blessing of kings", target, false, true);
            default:
                return false;
        }
    }

    // Slot rule: a character holds one blessing PER PALADIN (a second cast by the same paladin
    // would overwrite its own), while different paladins can each add their own. Only OUR casts
    // count here (checkIsOwner), so another paladin's blessing never blocks this one.
    bool HasAnyBlessingFromMe(PlayerbotAI* botAI, Unit* target)
    {
        return HasBlessingKindFromMe(botAI, target, BlessingKind::Might) ||
               HasBlessingKindFromMe(botAI, target, BlessingKind::Wisdom) ||
               HasBlessingKindFromMe(botAI, target, BlessingKind::Kings);
    }

    // Mana users benefit from Wisdom, melee from Might (planB helpers GetActualBlessingOfMight /
    // GetActualBlessingOfWisdom).
    bool IsManaTarget(Player* player)
    {
        if (!player)
            return false;

        switch (player->GetClass())
        {
            case CLASS_MAGE:
            case CLASS_PRIEST:
            case CLASS_WARLOCK:
                return true;
            case CLASS_SHAMAN:
                return AiFactory::GetPlayerSpecTab(player) != SHAMAN_TAB_ENHANCEMENT;
            case CLASS_DRUID:
                return AiFactory::GetPlayerSpecTab(player) != DRUID_TAB_FERAL;
            case CLASS_PALADIN:
                return AiFactory::GetPlayerSpecTab(player) == PALADIN_TAB_HOLY;
            default:
                return false;
        }
    }

    // The blessing this target should receive next, given what it already carries (from anyone):
    //   Kings first for every target - with a single paladin in the group it is the best general
    //   blessing, tanks included; then the kind the role benefits from (melee Might, mana Wisdom);
    //   then the remaining one.
    // Because a kind already on the target is skipped, a second paladin adds the second kind and a
    // third paladin tops the character up with the last one - three paladins cover all blessings.
    BlessingKind NextBlessingFor(PlayerbotAI* botAI, Unit* target)
    {
        Player* player = target->ToPlayer();
        bool const mana = player && IsManaTarget(player);

        BlessingKind const order[3] = {
            BlessingKind::Kings,
            mana ? BlessingKind::Wisdom : BlessingKind::Might,
            mana ? BlessingKind::Might : BlessingKind::Wisdom,
        };

        for (BlessingKind kind : order)
            if (!HasBlessingKind(botAI, target, kind))
                return kind;

        return BlessingKind::None;
    }

    BlessingKind BlessingKindFromQualifier(std::string const& qualifier)
    {
        if (qualifier.find("wisdom") != std::string::npos)
            return BlessingKind::Wisdom;
        if (qualifier.find("kings") != std::string::npos)
            return BlessingKind::Kings;
        return BlessingKind::Might;
    }

    // Master first, then the group by role, so the bot blesses the people that matter first.
    std::vector<Player*> PartyByRoleOrder(Player* bot, PlayerbotAI* botAI)
    {
        std::vector<Player*> masters, healers, tanks, dps;
        Group* group = bot->GetGroup();
        if (!group)
        {
            if (bot->IsAlive())
                return { bot };
            return {};
        }

        Player* master = botAI->GetMaster();
        for (GroupReference const& ref : group->GetMembers())
        {
            Player* player = ref.GetSource();
            if (!player || !player->IsAlive())
                continue;
            if (bot->GetMapId() != player->GetMapId())
                continue;
            if (bot->GetDistance(player) > sPlayerbotAIConfig.SpellDistance * 2)
                continue;

            if (player == master)
                masters.push_back(player);
            else if (botAI->IsHeal(player))
                healers.push_back(player);
            else if (botAI->IsTank(player))
                tanks.push_back(player);
            else
                dps.push_back(player);
        }

        std::vector<Player*> result;
        result.reserve(masters.size() + healers.size() + tanks.size() + dps.size());
        for (Player* p : masters) result.push_back(p);
        for (Player* p : healers) result.push_back(p);
        for (Player* p : tanks) result.push_back(p);
        for (Player* p : dps) result.push_back(p);
        return result;
    }
}

Unit* PartyMemberWithoutBlessingValue::Calculate()
{
    BlessingKind const wanted = BlessingKindFromQualifier(qualifier);

    for (Player* player : PartyByRoleOrder(bot, botAI))
    {
        // This paladin already put a blessing on the target: a second one would overwrite its own,
        // so it leaves the target to the other paladins.
        if (HasAnyBlessingFromMe(botAI, player))
            continue;

        if (NextBlessingFor(botAI, player) == wanted)
            return player;
    }

    return nullptr;
}
