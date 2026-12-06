/*
 * This file is part of the mod-playerbots module for AzerothCore. See AUTHORS file for Copyright
 * information; released under GNU GPL v2 license, redistribute/modify under version 2 of the License,
 * or (at your option) any later version.
 */

#include "GenericBuffUtils.h"
#include "SpellHistory.h"
#include "AiObjectContext.h"
#include "GameTime.h"
#include "Group.h"
#include "Player.h"
#include "PlayerbotAI.h"
#include "PlayerbotAIConfig.h"
#include "SpellAuras.h"
#include "SpellAuraEffects.h"
#include "SpellMgr.h"
#include "Unit.h"
#include "Value.h"

namespace ai::buff
{
    bool IsWithinPostLoginBuffGrace(Player* player)
    {
        if (!player)
            return false;

        constexpr uint32 POST_LOGIN_BUFF_GRACE_MS = 5 * IN_MILLISECONDS;
        return getMSTimeDiff(
            player->GetInGameTime(), GameTime::GetGameTimeMS()) < POST_LOGIN_BUFF_GRACE_MS;
    }

    bool IsGroupEligibleForBuffMode(Group const* group, AutoPartyBuffMode mode)
    {
        if (!group)
            return false;

        switch (mode)
        {
            case AutoPartyBuffMode::RAID_ONLY:
                return group->isRaidGroup();
            case AutoPartyBuffMode::GROUP_OR_RAID:
                return true;
            case AutoPartyBuffMode::DISABLED:
                return false;
        }

        return false;
    }

    bool BuffBelowRefreshTarget(PlayerbotAI* botAI, Aura* aura, uint32 baseBeforeDuration)
    {
        if (!aura)
            return true;

        return botAI->forceRebuff.BuffBelowRefreshTarget(
            aura->GetDuration(), aura->GetMaxDuration(), baseBeforeDuration);
    }

    // True when a same-stat aura on the target is at least as strong as what this bot would cast:
    // camp benefits (Faction Banner / Enchanted Lute), elixirs and scrolls share the stat spell
    // groups with the class buffs, and re-casting the class buff over a stronger one starts a
    // displacement war with whatever reapplies the stronger aura (camp tick, elixir refresh).
    bool BlockedByStrongerGroupAura(PlayerbotAI* botAI, Unit* target, std::string const& spell)
    {
        if (!target)
            return false;

        uint32 spellId = botAI->GetAiObjectContext()->GetValue<uint32>("spell id", spell)->Get();
        SpellInfo const* proto = spellId ? sSpellMgr->GetSpellInfo(spellId, DIFFICULTY_NONE) : nullptr;
        if (!proto)
            return false;

        for (SpellEffectInfo const& effect : proto->GetEffects())
        {
            if (!effect.IsAura())
                continue;

            AuraType auraType = effect.ApplyAuraName;
            if (auraType != SPELL_AURA_MOD_STAT && auraType != SPELL_AURA_MOD_RESISTANCE &&
                auraType != SPELL_AURA_MOD_ATTACK_POWER && auraType != SPELL_AURA_MOD_HEALING_DONE &&
                auraType != SPELL_AURA_MOD_DAMAGE_DONE)
                continue;

            int32 const ourAmount = effect.CalcBaseValue(nullptr, target, 0, -1);
            int32 const ourStat = effect.MiscValue;

            for (uint32 auraTypeIter = SPELL_AURA_BIND_SIGHT; auraTypeIter < TOTAL_AURAS; auraTypeIter++)
            {
                Unit::AuraEffectList const& auras = target->GetAuraEffectsByType((AuraType)auraTypeIter);
                for (AuraEffect const* existing : auras)
                {
                    if (!existing || existing->GetSpellInfo()->Id == proto->Id)
                        continue;
                    if (existing->GetAuraType() != auraType)
                        continue;
                    if (existing->GetMiscValue() != ourStat)
                        continue;

                    if (std::abs(existing->GetAmount()) >= std::abs(ourAmount))
                        return true;
                }
            }
        }
        return false;
    }

    static bool HasEnoughSameMapMissingPlayersForGroupVariant(
        Player* bot, PlayerbotAI* botAI, std::string const& baseName,
        std::string const& groupName, SpellInfo const* groupSpellInfo, uint32 requiredCount = 3)
    {
        Group* group = bot->GetGroup();
        if (!group)
            return false;

        uint32 missingCount = 0;
        for (GroupReference const& gref : group->GetMembers())
        {
            Player* member = gref.GetSource();
            if (!member || !member->IsInWorld() || !member->IsAlive() ||
                member->GetMap() != bot->GetMap() || !groupSpellInfo->GetAuraRankForLevel(member->GetLevel()))
            {
                continue;
            }

            if (!BuffBelowRefreshTarget(botAI, botAI->GetAura(baseName, member), 0) ||
                !BuffBelowRefreshTarget(botAI, botAI->GetAura(groupName, member), 0))
                continue;

            if (++missingCount >= requiredCount)
                return true;
        }

        return false;
    }

    static bool IsEligibleGroupForPartyBuffs(Group const* group)
    {
        return IsGroupEligibleForBuffMode(group, sPlayerbotAIConfig.AutoPartyBuffs);
    }

    bool IsGroupVariantEnabled(Player* bot, std::string const& name)
    {
        if (!IsEligibleGroupForPartyBuffs(bot->GetGroup()))
            return false;

        return !GroupVariantFor(name).empty();
    }

    std::string MakeAuraQualifierForBuff(std::string const& name)
    {
        // Paladin
        if (name == "blessing of kings")        return "blessing of kings,greater blessing of kings";
        if (name == "blessing of might")        return "blessing of might,greater blessing of might";
        if (name == "blessing of wisdom")       return "blessing of wisdom,greater blessing of wisdom";
        if (name == "blessing of sanctuary")    return "blessing of sanctuary,greater blessing of sanctuary";
        // Druid
        if (name == "mark of the wild")         return "mark of the wild,gift of the wild";
        // Mage
        if (name == "arcane intellect")         return "arcane intellect,arcane brilliance";
        // Priest
        if (name == "power word: fortitude")    return "power word: fortitude,prayer of fortitude";
        if (name == "divine spirit")            return "divine spirit,prayer of spirit";
        if (name == "shadow protection")        return "shadow protection,prayer of shadow protection";

        return name;
    }

    std::string GroupVariantFor(std::string const& name)
    {
        // Druid
        if (name == "mark of the wild")         return "gift of the wild";
        // Mage
        if (name == "arcane intellect")         return "arcane brilliance";
        // Priest
        if (name == "power word: fortitude")    return "prayer of fortitude";
        if (name == "divine spirit")            return "prayer of spirit";
        if (name == "shadow protection")        return "prayer of shadow protection";

        // Paladin blessings are intentionally not included here because they are
        // coordinated by the auto greater blessing system instead.
        return std::string();
    }

    bool NeedsPostLoginBuffGrace(std::string const& name)
    {
        static char const* const trackedBuffs[] = {
            "mark of the wild",
            "arcane intellect",
            "power word: fortitude",
            "prayer of fortitude",
            "divine spirit",
            "prayer of spirit",
            "shadow protection",
            "prayer of shadow protection",
            "blessing of kings",
            "blessing of might",
            "blessing of wisdom",
            "blessing of sanctuary"
        };

        for (char const* trackedBuff : trackedBuffs)
        {
            if (name.find(trackedBuff) != std::string::npos)
                return true;
        }

        return false;
    }

    bool ShouldDeferPartyBuffEvaluationForRecentLogin(
        Player* bot, Unit* target, std::string const& spell)
    {
        if (!NeedsPostLoginBuffGrace(spell))
            return false;

        if (IsWithinPostLoginBuffGrace(bot))
            return true;

        Player* playerTarget = target ? target->ToPlayer() : nullptr;
        return IsWithinPostLoginBuffGrace(playerTarget);
    }

    bool HasRequiredReagents(Player* bot, uint32 spellId)
    {
        if (!spellId)
            return false;

        if (SpellInfo const* info = sSpellMgr->GetSpellInfo(spellId, DIFFICULTY_NONE))
        {
            for (int i = 0; i < MAX_SPELL_REAGENTS; ++i)
            {
                if (info->Reagent[i] > 0)
                {
                    uint32 const itemId = info->Reagent[i];
                    int32 const need = info->ReagentCount[i];
                    if ((int32)bot->GetItemCount(itemId, false) < need)
                        return false;
                }
            }
            return true;
        }
        return false;
    }

    void ClearMissingBuffReagentNotice(PlayerbotAI* botAI, std::string const& groupName)
    {
        if (!botAI || groupName.empty())
            return;

        botAI->GetAiObjectContext()
            ->GetValue<MissingBuffReagentNoticeMap&>("missing buff reagent notice")->Get()
            .erase(groupName);
    }

    bool TryAnnounceMissingBuffReagents(
        PlayerbotAI* botAI, std::string const& baseName, std::string const& groupName)
    {
        if (!sPlayerbotAIConfig.TellWhenMissingBuffReagents)
            return false;

        Player* bot = botAI->GetBot();
        if (bot->InBattleground())
            return false;

        auto const cooldownMs = sPlayerbotAIConfig.MissingBuffReagentMessageCooldown * IN_MILLISECONDS;
        auto const now = GameTime::GetGameTimeMS();
        auto& noticeTimes = botAI->GetAiObjectContext()
            ->GetValue<MissingBuffReagentNoticeMap&>("missing buff reagent notice")->Get();
        auto const noticeIt = noticeTimes.find(groupName);

        if (cooldownMs && noticeIt != noticeTimes.end() &&
            getMSTimeDiff(noticeIt->second, now) < cooldownMs)
        {
            return false;
        }

        std::map<std::string, std::string> placeholders = {
            {"%base_spell", baseName},
            {"%group_spell", groupName}
        };

        std::string const message = PlayerbotTextMgr::instance().GetBotTextOrDefault(
            "missing_group_buff_reagent",
            "I am out of reagents for %group_spell and am casting %base_spell instead.",
            placeholders);

        Group* group = bot->GetGroup();
        if (!group)
            return false;

        const bool announced =
            group->isRaidGroup() ? botAI->SayToRaid(message) : botAI->SayToParty(message);

        if (announced)
            noticeTimes[groupName] = now;

        return announced;
    }

    std::string UpgradeToGroupIfAppropriate(
        Player* bot,
        PlayerbotAI* botAI,
        std::string const& baseName,
        std::string* outMissingReagentGroupName)
    {
        if (outMissingReagentGroupName)
            outMissingReagentGroupName->clear();

        if (!IsGroupVariantEnabled(bot, baseName))
            return baseName;

        std::string const groupName = GroupVariantFor(baseName);
        if (groupName.empty())
            return baseName;

        uint32 const groupSpellId = botAI->GetAiObjectContext()
            ->GetValue<uint32>("spell id", groupName)->Get();
        SpellInfo const* groupSpellInfo = sSpellMgr->GetSpellInfo(groupSpellId, DIFFICULTY_NONE);
        if (!groupSpellInfo)
            return baseName;

        // Prefer singles until at least three living, in-world group members on the bot's map
        // can receive the group buff and are missing both variants.
        if (!HasEnoughSameMapMissingPlayersForGroupVariant(bot, botAI, baseName, groupName, groupSpellInfo))
            return baseName;

        if (HasRequiredReagents(bot, groupSpellId))
        {
            ClearMissingBuffReagentNotice(botAI, groupName);
            return groupName;
        }

        if (outMissingReagentGroupName)
            *outMissingReagentGroupName = groupName;

        return baseName;
    }
}

namespace ai::spell
{
    bool HasSpellOrCategoryCooldown(Player* bot, uint32 spellId)
    {
        if (bot->GetSpellHistory()->HasCooldown(spellId))
            return true;

        SpellInfo const* spellInfo = sSpellMgr->GetSpellInfo(spellId, DIFFICULTY_NONE);
        if (!spellInfo)
            return false;

        uint32 category = spellInfo->GetCategory();
        if (!category)
            return false;

        // 12.x keeps cooldowns in SpellHistory; the category lookup covers the same intent.
        if (bot->GetSpellHistory()->HasCooldown(spellInfo))
            return true;
        if (bot->GetSpellHistory()->IsReady(spellInfo) == false)
            return true;

        return false;
    }
}
