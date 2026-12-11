/*
 * This file is part of the mod-playerbots module for AzerothCore. See AUTHORS file for Copyright
 * information; released under GNU GPL v2 license, redistribute/modify under version 2 of the License,
 * or (at your option) any later version.
 */

#include "AiFactory.h"
#include "Api/ClassicSpec.h"
#include "BattlegroundMgr.h"
#include "DruidAiObjectContext.h"
#include "Engine.h"
#include "Group.h"
#include "HunterAiObjectContext.h"
#include "Item.h"
#include "MageAiObjectContext.h"
#include "PaladinAiObjectContext.h"
#include "PlayerbotAI.h"
#include "PlayerbotAIConfig.h"
#include "Playerbots.h"
#include "PriestAiObjectContext.h"
#include "ReactionEngine.h"
#include "RogueAiObjectContext.h"
#include "ShamanAiObjectContext.h"
#include "SharedDefines.h"
#include "SpellInfo.h"
#include "SpellMgr.h"
#include "WarlockAiObjectContext.h"
#include "WarriorAiObjectContext.h"

namespace
{
constexpr uint32 SPELL_FROSTFIRE_BOLT = 44614;
constexpr uint32 SPELL_ICE_SHARDS = 15047;
constexpr uint32 SPELL_WHIRLWIND = 1680;
constexpr uint32 SPELL_CAT_FORM = 768;
constexpr uint32 SPELL_DRUID_THICK_HIDE = 16931;
}

AiObjectContext* AiFactory::createAiObjectContext(Player* player, PlayerbotAI* botAI)
{
    switch (player->GetClass())
    {
        case CLASS_PRIEST:
            return new PriestAiObjectContext(botAI);
        case CLASS_MAGE:
            return new MageAiObjectContext(botAI);
        case CLASS_WARLOCK:
            return new WarlockAiObjectContext(botAI);
        case CLASS_WARRIOR:
            return new WarriorAiObjectContext(botAI);
        case CLASS_SHAMAN:
            return new ShamanAiObjectContext(botAI);
        case CLASS_PALADIN:
            return new PaladinAiObjectContext(botAI);
        case CLASS_DRUID:
            return new DruidAiObjectContext(botAI);
        case CLASS_HUNTER:
            return new HunterAiObjectContext(botAI);
        case CLASS_ROGUE:
            return new RogueAiObjectContext(botAI);
    }

    return new AiObjectContext(botAI);
}

uint8 AiFactory::GetPlayerSpecTab(Player* bot)
{
    // 1.60 has no talent UI: the spec comes from Classic::EffectiveSpecId (override or learned
    // signature spells), mapped to the vanilla talent tab each retail spec id corresponds to.
    // GetPlayerSpecTabs reads retail talent data that Classic bots never fill, so the old
    // empty-table path always fell into the hardcoded default below.
    uint32 const spec = Playerbot::Classic::EffectiveSpecId(bot);
    if (spec)
    {
        switch (bot->GetClass())
        {
            case CLASS_MAGE:
                return spec == 62 ? uint8(MAGE_TAB_ARCANE) : spec == 63 ? uint8(MAGE_TAB_FIRE) : uint8(MAGE_TAB_FROST);
            case CLASS_PRIEST:
                return spec == 256 ? uint8(PRIEST_TAB_DISCIPLINE) : spec == 257 ? uint8(PRIEST_TAB_HOLY) : uint8(PRIEST_TAB_SHADOW);
            case CLASS_PALADIN:
                return spec == 65 ? uint8(PALADIN_TAB_HOLY) : spec == 66 ? uint8(PALADIN_TAB_PROTECTION) : uint8(PALADIN_TAB_RETRIBUTION);
            case CLASS_WARLOCK:
                return spec == 265 ? uint8(WARLOCK_TAB_AFFLICTION) : spec == 266 ? uint8(WARLOCK_TAB_DEMONOLOGY) : uint8(WARLOCK_TAB_DESTRUCTION);
            case CLASS_WARRIOR:
                return spec == 71 ? uint8(WARRIOR_TAB_ARMS) : spec == 72 ? uint8(WARRIOR_TAB_FURY) : uint8(WARRIOR_TAB_PROTECTION);
            case CLASS_HUNTER:
                return spec == 253 ? uint8(HUNTER_TAB_BEAST_MASTERY) : spec == 254 ? uint8(HUNTER_TAB_MARKSMANSHIP) : uint8(HUNTER_TAB_SURVIVAL);
            case CLASS_SHAMAN:
                return spec == 262 ? uint8(SHAMAN_TAB_ELEMENTAL) : spec == 263 ? uint8(SHAMAN_TAB_ENHANCEMENT) : uint8(SHAMAN_TAB_RESTORATION);
            case CLASS_DRUID:
                return spec == 102 ? uint8(DRUID_TAB_BALANCE)
                     : (spec == 103 || spec == 104) ? uint8(DRUID_TAB_FERAL)
                     : uint8(DRUID_TAB_RESTORATION);
            case CLASS_ROGUE:
                return spec == 259 ? uint8(ROGUE_TAB_ASSASSINATION) : spec == 260 ? uint8(ROGUE_TAB_COMBAT) : uint8(ROGUE_TAB_SUBTLETY);
            default:
                break;
        }
    }

    {
        uint8 tab = 0;

        switch (bot->GetClass())
        {
            case CLASS_MAGE:
                tab = MAGE_TAB_FROST;
                break;
            case CLASS_PALADIN:
                tab = PALADIN_TAB_RETRIBUTION;
                break;
            case CLASS_PRIEST:
                tab = PRIEST_TAB_HOLY;
                break;
            case CLASS_WARLOCK:
                tab = WARLOCK_TAB_DEMONOLOGY;
                break;
        }

        return tab;
    }
}

std::map<uint8, uint32> AiFactory::GetPlayerSpecTabs(Player* /*bot*/)
{
    // 3.3.5 talent trees do not exist in 1.60: talents are trait configs, handled by the V2
    // classic talent package, so every tab starts empty here.
    return {};
}

BotRoles AiFactory::GetPlayerRoles(Player* player)
{
    BotRoles role = BOT_ROLE_NONE;
    uint8 tab = GetPlayerSpecTab(player);

    switch (player->GetClass())
    {
        case CLASS_PRIEST:
            if (tab == PRIEST_TAB_SHADOW)
                role = BOT_ROLE_DPS;
            else
                role = BOT_ROLE_HEALER;
            break;
        case CLASS_SHAMAN:
            if (tab == SHAMAN_TAB_RESTORATION)
                role = BOT_ROLE_HEALER;
            else
                role = BOT_ROLE_DPS;
            break;
        case CLASS_WARRIOR:
            if (tab == WARRIOR_TAB_PROTECTION)
                role = BOT_ROLE_TANK;
            else
                role = BOT_ROLE_DPS;
            break;
        case CLASS_PALADIN:
            if (tab == PALADIN_TAB_HOLY)
                role = BOT_ROLE_HEALER;
            else if (tab == PALADIN_TAB_PROTECTION)
                role = BOT_ROLE_TANK;
            else if (tab == PALADIN_TAB_RETRIBUTION)
                role = BOT_ROLE_DPS;
            break;
        case CLASS_DRUID:
            if (tab == DRUID_TAB_BALANCE)
                role = BOT_ROLE_DPS;
            else if (tab == DRUID_TAB_FERAL)
                role = (BotRoles)(BOT_ROLE_TANK | BOT_ROLE_DPS);
            else if (tab == DRUID_TAB_RESTORATION)
                role = BOT_ROLE_HEALER;
            break;
        default:
            role = BOT_ROLE_DPS;
            break;
    }

    return role;
}

std::string AiFactory::GetPlayerSpecName(Player* player)
{
    std::string specName;
    int tab = GetPlayerSpecTab(player);
    switch (player->GetClass())
    {
        case CLASS_PRIEST:
            if (tab == PRIEST_TAB_SHADOW)
                specName = "shadow";
            else if (tab == PRIEST_TAB_HOLY)
                specName = "holy";
            else
                specName = "disc";
            break;
        case CLASS_SHAMAN:
            if (tab == SHAMAN_TAB_RESTORATION)
                specName = "resto";
            else if (tab == SHAMAN_TAB_ENHANCEMENT)
                specName = "enhance";
            else
                specName = "elem";
            break;
        case CLASS_WARRIOR:
            if (tab == WARRIOR_TAB_PROTECTION)
                specName = "prot";
            else if (tab == WARRIOR_TAB_FURY)
                specName = "fury";
            else
                specName = "arms";
            break;
        case CLASS_PALADIN:
            if (tab == PALADIN_TAB_HOLY)
                specName = "holy";
            else if (tab == PALADIN_TAB_PROTECTION)
                specName = "prot";
            else if (tab == PALADIN_TAB_RETRIBUTION)
                specName = "retrib";
            break;
        case CLASS_DRUID:
            if (tab == DRUID_TAB_BALANCE)
                specName = "balance";
            else if (tab == DRUID_TAB_FERAL)
                specName = "feraldps";
            else if (tab == DRUID_TAB_RESTORATION)
                specName = "resto";
            break;
        case CLASS_ROGUE:
            if (tab == ROGUE_TAB_ASSASSINATION)
                specName = "assas";
            else if (tab == ROGUE_TAB_COMBAT)
                specName = "combat";
            else if (tab == ROGUE_TAB_SUBTLETY)
                specName = "subtle";
            break;
        case CLASS_HUNTER:
            if (tab == HUNTER_TAB_BEAST_MASTERY)
                specName = "beast";
            else if (tab == HUNTER_TAB_MARKSMANSHIP)
                specName = "marks";
            else if (tab == HUNTER_TAB_SURVIVAL)
                specName = "surv";
            break;
        case CLASS_MAGE:
            if (tab == MAGE_TAB_ARCANE)
                specName = "arcane";
            else if (tab == MAGE_TAB_FIRE)
                specName = "fire";
            else if (tab == MAGE_TAB_FROST)
                specName = "frost";
            break;
        case CLASS_WARLOCK:
            if (tab == WARLOCK_TAB_AFFLICTION)
                specName = "afflic";
            else if (tab == WARLOCK_TAB_DEMONOLOGY)
                specName = "demo";
            else if (tab == WARLOCK_TAB_DESTRUCTION)
                specName = "destro";
            break;
        default:
            break;
    }

    return specName;
}

void AiFactory::AddDefaultCombatStrategies(Player* player, PlayerbotAI* const facade, Engine* engine)
{
    uint8 tab = GetPlayerSpecTab(player);

    if (!player->InBattleground())
        engine->addStrategiesNoInit("racials", "chat", "default", "cast time", "potions", "duel", "boost", nullptr);

    if (sPlayerbotAIConfig.AutoAvoidAoe && facade->HasGameClientMaster())
        engine->addStrategy("avoid aoe", false);

    engine->addStrategy("formation", false);

    switch (player->GetClass())
    {
        case CLASS_PRIEST:
            if (tab == PRIEST_TAB_SHADOW)
                engine->addStrategiesNoInit("shadow", "shadow debuff", "shadow aoe", nullptr);
            else if (tab == PRIEST_TAB_DISCIPLINE)
                engine->addStrategy("disc", false);
            else // if (tab == PRIEST_TAB_HOLY)
                engine->addStrategy("holy heal", false);
            engine->addStrategiesNoInit("dps assist", "cure", nullptr);
            break;

        case CLASS_MAGE:
            if (tab == MAGE_TAB_ARCANE)
                engine->addStrategiesNoInit("arcane", "bdps", nullptr);
            else if (tab == MAGE_TAB_FIRE)
            {
                if (player->HasSpell(SPELL_FROSTFIRE_BOLT) && player->HasAura(SPELL_ICE_SHARDS))
                    engine->addStrategiesNoInit("frostfire", "bdps", nullptr);
                else
                    engine->addStrategiesNoInit("fire", "bdps", nullptr);
            }
            else // if (tab == MAGE_TAB_FROST)
                engine->addStrategiesNoInit("frost", "bmana", nullptr);
            engine->addStrategy("mage pvp", false);
            engine->addStrategiesNoInit("dps assist", "cure", "cc", "aoe", nullptr);
            break;

        case CLASS_WARRIOR:
            if (tab == WARRIOR_TAB_PROTECTION)
                engine->addStrategiesNoInit("prot", "tank assist", "pull", "pull back", "aoe", nullptr);
            else if (tab == WARRIOR_TAB_ARMS || !player->HasSpell(SPELL_WHIRLWIND))
                engine->addStrategiesNoInit("arms", "aoe", "dps assist", nullptr);
            else // if (tab == WARRIOR_TAB_FURY)
                engine->addStrategiesNoInit("fury", "aoe", "dps assist", nullptr);
            break;

        case CLASS_SHAMAN:
            if (tab == SHAMAN_TAB_ELEMENTAL)
                engine->addStrategiesNoInit("ele", "stoneskin", "wrath", "mana spring", "wrath of air", nullptr);
            else if (tab == SHAMAN_TAB_RESTORATION)
                engine->addStrategiesNoInit("resto", "stoneskin", "flametongue", "mana spring", "wrath of air", nullptr);
            else // if (tab == SHAMAN_TAB_ENHANCEMENT)
                engine->addStrategiesNoInit("enh", "strength of earth", "magma", "healing stream", "windfury", nullptr);
            engine->addStrategiesNoInit("dps assist", "cure", "aoe", nullptr);
            break;

        case CLASS_PALADIN:
            // planB: every paladin hands out every blessing it can (a character carries only one,
            // so the bot fills whatever slot is free; priority lives in PaladinBlessingStrategy).
            // Enabled in both engines on purpose: buffing happens out of combat (only the non
            // combat engine is evaluated then), but re-buffing/refreshing in combat is legal in
            // 1.60 and while fighting only the combat engine runs.
            engine->addStrategy("blessing", false);
            if (tab == PALADIN_TAB_PROTECTION)
                engine->addStrategiesNoInit("prot", "tank assist", "pull", "pull back", "bthreat", "barmor", "cure", nullptr);
            else if (tab == PALADIN_TAB_HOLY)
                engine->addStrategiesNoInit("holy", "dps assist", "cure", "bcast", nullptr);
            else // if (tab == PALADIN_TAB_RETRIBUTION)
                engine->addStrategiesNoInit("ret", "dps assist", "cure", "baoe", nullptr);
            break;

        case CLASS_DRUID:
            if (tab == DRUID_TAB_BALANCE)
            {
                engine->addStrategiesNoInit("balance", "cure", "aoe", "cc", "dps assist", nullptr);
            }
            else if (tab == DRUID_TAB_RESTORATION)
                engine->addStrategiesNoInit("resto", "cure", "dps assist", "tranquility", nullptr);
            else
            {
                if (player->HasSpell(SPELL_CAT_FORM) && !player->HasAura(SPELL_DRUID_THICK_HIDE))
                    engine->addStrategiesNoInit("cat", "aoe", "cc", "dps assist", "feral charge", nullptr);
                else
                    engine->addStrategiesNoInit("bear", "tank assist", "pull", "pull back", "feral charge", nullptr);
            }
            break;

        case CLASS_HUNTER:
            if (tab == HUNTER_TAB_BEAST_MASTERY)
                engine->addStrategy("bm", false);
            else if (tab == HUNTER_TAB_MARKSMANSHIP)
                engine->addStrategy("mm", false);
            else // if (tab == HUNTER_TAB_SURVIVAL)
                engine->addStrategy("surv", false);
            engine->addStrategiesNoInit("cc", "dps assist", "aoe", "bdps", nullptr);
            break;

        case CLASS_ROGUE:
            // Classic 1.60: each rogue tree has its own combat strategy (V2 Apl_Classic_Rogue picks
            // the combo generator by what the rogue knows: Mutilate / Backstab / Hemorrhage).
            if (tab == ROGUE_TAB_COMBAT)
                engine->addStrategiesNoInit("combat", nullptr);
            else if (tab == ROGUE_TAB_SUBTLETY)
                engine->addStrategiesNoInit("subtlety", nullptr);
            else
                engine->addStrategiesNoInit("assassin", nullptr);
            engine->addStrategy("rogue pvp", false);
            engine->addStrategiesNoInit("dps assist", "aoe", nullptr);
            break;

        case CLASS_WARLOCK:
            if (tab == WARLOCK_TAB_AFFLICTION)
                engine->addStrategiesNoInit("affli", "curse of agony", nullptr);
            else if (tab == WARLOCK_TAB_DEMONOLOGY)
                engine->addStrategiesNoInit("demo", "curse of agony", "meta melee", nullptr);
            else // if (tab == WARLOCK_TAB_DESTRUCTION)
                engine->addStrategiesNoInit("destro", "curse of elements", nullptr);
            engine->addStrategiesNoInit("cc", "dps assist", "aoe", nullptr);
            break;
    }

    switch (player->GetClass())
    {
        case CLASS_WARRIOR: engine->addStrategy("warrior pvp", false); break;
        case CLASS_PALADIN: engine->addStrategy("paladin pvp", false); break;
        case CLASS_HUNTER: engine->addStrategy("hunter pvp", false); break;
        case CLASS_SHAMAN: engine->addStrategy("shaman pvp", false); break;
        case CLASS_PRIEST: engine->addStrategy("priest pvp", false); break;
        case CLASS_WARLOCK: engine->addStrategy("warlock pvp", false); break;
        case CLASS_DRUID: engine->addStrategy("druid pvp", false); break;
        default: break;
    }

    if (PlayerbotAI::IsTank(player, true))
        engine->addStrategy("tank face", false);

    if (PlayerbotAI::IsMelee(player, true) && PlayerbotAI::IsDps(player, true))
        engine->addStrategy("behind", false);

    if (PlayerbotAI::IsHeal(player, true))
    {
        if (sPlayerbotAIConfig.AutoSaveMana)
            engine->addStrategy("save mana", false);
        if (!sPlayerbotAIConfig.IsRestrictedHealerDPSMap(player->GetMapId()))
            engine->addStrategy("healer dps", false);
    }

    if (IsSelfBot(player) || sRandomPlayerbotMgr.IsRandomBot(player))
    {
        if (!player->GetGroup())
        {
            // change for heal spec
            engine->addStrategy("boost", false);
            engine->addStrategy("dps assist", false);
            engine->removeStrategy("threat", false);

            switch (player->GetClass())
            {
                case CLASS_PRIEST:
                {
                    if (tab != PRIEST_TAB_SHADOW)
                        engine->addStrategiesNoInit("holy dps", "shadow debuff", "shadow aoe", nullptr);
                    break;
                }
                case CLASS_DRUID:
                {
                    if (tab == DRUID_TAB_RESTORATION)
                        engine->addStrategiesNoInit("aoe", nullptr);
                    break;
                }
                case CLASS_SHAMAN:
                {
                    if (tab == SHAMAN_TAB_RESTORATION)
                        engine->addStrategiesNoInit("ele", "caster aoe", nullptr);
                    break;
                }
                case CLASS_PALADIN:
                {
                    if (tab == PALADIN_TAB_HOLY)
                        engine->addStrategiesNoInit("ret", "baoe", nullptr);
                    break;
                }
                default:
                    break;
            }
        }
    }
    // Battleground switch
    if (player->InBattleground() && player->GetBattleground())
    {
        // Racials were only installed outside BG. Keep WotF/Stoneform/Escape Artist available
        // inside the one PvP context where they matter most.
        engine->addStrategy("racials", false);

        BattlegroundTypeId bgType = player->GetBattlegroundTypeId();
        if (bgType == BATTLEGROUND_RB)
            bgType = player->GetBattleground()->GetTypeID();

        if (bgType == BATTLEGROUND_WS)
            engine->addStrategy("warsong", false);
        else if (bgType == BATTLEGROUND_AV)
            engine->addStrategy("alterac", false);
        else if (bgType == BATTLEGROUND_AB)
            engine->addStrategy("arathi", false);
    }

    if (sRandomPlayerbotMgr.IsRandomBot(player))
        engine->ChangeStrategy(sPlayerbotAIConfig.RandomBotCombatStrategies);
    else
        engine->ChangeStrategy(sPlayerbotAIConfig.CombatStrategies);

}

Engine* AiFactory::createCombatEngine(Player* player, PlayerbotAI* const facade, AiObjectContext* aiObjectContext)
{
    Engine* engine = new Engine(facade, aiObjectContext);
    AddDefaultCombatStrategies(player, facade, engine);
    engine->Init();
    return engine;
}

void AiFactory::AddDefaultNonCombatStrategies(Player* player, PlayerbotAI* const facade, Engine* nonCombatEngine)
{
    uint8 tab = GetPlayerSpecTab(player);

    switch (player->GetClass())
    {
        case CLASS_PRIEST:
            nonCombatEngine->addStrategiesNoInit("dps assist", "cure", "rshadow", nullptr);
            break;
        case CLASS_PALADIN:
            // Same blessing strategy as the combat engine, and here it is the only one that runs
            // while the bot is out of combat (the old "paladins never buff" bug was this strategy
            // being wired to the combat engine only).
            nonCombatEngine->addStrategy("blessing", false);
            if (tab == PALADIN_TAB_PROTECTION)
                nonCombatEngine->addStrategiesNoInit("bthreat", "tank assist", "pull", "barmor", nullptr);
            else if (tab == PALADIN_TAB_HOLY)
                nonCombatEngine->addStrategiesNoInit("dps assist", "bcast", nullptr);
            else
                nonCombatEngine->addStrategiesNoInit("dps assist", "baoe", nullptr);

            nonCombatEngine->addStrategiesNoInit("cure", nullptr);
            break;
        case CLASS_HUNTER:
            nonCombatEngine->addStrategiesNoInit("bdps", "dps assist", "pet", nullptr);
            break;
        case CLASS_SHAMAN:
            nonCombatEngine->addStrategiesNoInit("dps assist", "cure", nullptr);
            break;
        case CLASS_MAGE:
            if (tab == MAGE_TAB_ARCANE || tab == MAGE_TAB_FIRE)
                nonCombatEngine->addStrategy("bdps", false);
            else
                nonCombatEngine->addStrategy("bmana", false);

            nonCombatEngine->addStrategiesNoInit("dps assist", "cure", nullptr);
            break;
        case CLASS_DRUID:
            if (tab == DRUID_TAB_FERAL)
            {
                if (player->GetLevel() >= 20 && !player->HasAura(SPELL_DRUID_THICK_HIDE))
                    nonCombatEngine->addStrategy("dps assist", false);
                else
                    nonCombatEngine->addStrategiesNoInit("tank assist", "pull", nullptr);
            }
            else
                nonCombatEngine->addStrategiesNoInit("dps assist", "cure", nullptr);
            break;
        case CLASS_WARRIOR:
            if (tab == WARRIOR_TAB_PROTECTION)
                nonCombatEngine->addStrategiesNoInit("tank assist", "pull", nullptr);
            else
                nonCombatEngine->addStrategy("dps assist", false);
            break;
        case CLASS_WARLOCK:
            if (tab == WARLOCK_TAB_AFFLICTION)
                nonCombatEngine->addStrategiesNoInit("felhunter", "spellstone", nullptr);
            else if (tab == WARLOCK_TAB_DEMONOLOGY)
                nonCombatEngine->addStrategiesNoInit("felguard", "spellstone", nullptr);
            else if (tab == WARLOCK_TAB_DESTRUCTION)
                nonCombatEngine->addStrategiesNoInit("imp", "firestone", nullptr);

            nonCombatEngine->addStrategiesNoInit("dps assist", "ss self", nullptr);
            break;
        default:
            nonCombatEngine->addStrategy("dps assist", false);
            break;
    }

    if (player->GetClass() == CLASS_ROGUE)
    {
        nonCombatEngine->addStrategy("rogue pvp", false);
        nonCombatEngine->addStrategy("stealth", false);
    }

    if (player->GetClass() == CLASS_MAGE)
        nonCombatEngine->addStrategy("mage pvp", false);

    switch (player->GetClass())
    {
        case CLASS_WARRIOR: nonCombatEngine->addStrategy("warrior pvp", false); break;
        case CLASS_PALADIN: nonCombatEngine->addStrategy("paladin pvp", false); break;
        case CLASS_HUNTER: nonCombatEngine->addStrategy("hunter pvp", false); break;
        case CLASS_SHAMAN: nonCombatEngine->addStrategy("shaman pvp", false); break;
        case CLASS_PRIEST: nonCombatEngine->addStrategy("priest pvp", false); break;
        case CLASS_WARLOCK: nonCombatEngine->addStrategy("warlock pvp", false); break;
        case CLASS_DRUID: nonCombatEngine->addStrategy("druid pvp", false); break;
        default: break;
    }

    if (!player->InBattleground())
    {
        nonCombatEngine->addStrategiesNoInit("nc", "food", "chat", "follow", "default", "force rebuff", "quest", "loot",
                                            "gather", "duel", "pvp", "buff", "mount", "emote", nullptr);
    }

    if (sPlayerbotAIConfig.AutoSaveMana && PlayerbotAI::IsHeal(player, true))
        nonCombatEngine->addStrategy("save mana", false);

    if ((sRandomPlayerbotMgr.IsRandomBot(player)) && !player->InBattleground())
    {
        Player* master = facade->GetMaster();

        // let 25% of free bots start duels.
        if (!urand(0, 3))
            nonCombatEngine->addStrategy("start duel", false);

        if (!player->GetGroup() || player->GetGroup()->GetLeaderGUID() == player->GetGUID())
        {
            // let 25% of random not grouped (or grp leader) bots help other players
            // if (!urand(0, 3))
            //     nonCombatEngine->addStrategy("attack tagged");

            // nonCombatEngine->addStrategy("pvp", false);
            // nonCombatEngine->addStrategy("collision");
            // nonCombatEngine->addStrategy("group");
            // nonCombatEngine->addStrategy("guild");
            nonCombatEngine->addStrategy("grind", false);

            if (sPlayerbotAIConfig.EnableNewRpgStrategy)
                nonCombatEngine->addStrategy("new rpg", false);
            else if (sPlayerbotAIConfig.AutoDoQuests)
            {
                nonCombatEngine->addStrategy("rpg", false);
            }
            else
                nonCombatEngine->addStrategy("move random", false);

            if (sPlayerbotAIConfig.RandomBotJoinBG)
                nonCombatEngine->addStrategy("bg", false);

            // if (!master || GET_PLAYERBOT_AI(master))
            //     nonCombatEngine->addStrategy("maintenance");

            nonCombatEngine->ChangeStrategy(sPlayerbotAIConfig.RandomBotNonCombatStrategies);
        }
        else
        {
            if (facade)
            {
                if (master)
                {
                    PlayerbotAI* masterBotAI = GET_PLAYERBOT_AI(master);
                    if (masterBotAI || sRandomPlayerbotMgr.IsRandomBot(player))
                    {
                        // nonCombatEngine->addStrategy("pvp", false);
                        // nonCombatEngine->addStrategy("collision");
                        // nonCombatEngine->addStrategy("group");
                        // nonCombatEngine->addStrategy("guild");

                        // if (sPlayerbotAIConfig.AutoDoQuests)
                        // {
                        //     nonCombatEngine->addStrategy("rpg");
                        // }
                        // else
                        // {
                        //     nonCombatEngine->addStrategy("move random");
                        // }

                        // if (masterBotAI)
                        //     nonCombatEngine->addStrategy("maintenance");

                        nonCombatEngine->ChangeStrategy(sPlayerbotAIConfig.RandomBotNonCombatStrategies);
                    }
                    else
                    {
                        // nonCombatEngine->addStrategy("pvp", false);
                        nonCombatEngine->ChangeStrategy(sPlayerbotAIConfig.NonCombatStrategies);
                    }
                }
            }
        }
    }
    else
        nonCombatEngine->ChangeStrategy(sPlayerbotAIConfig.NonCombatStrategies);

    // Battleground switch
    if (player->InBattleground() && player->GetBattleground())
    {
        nonCombatEngine->addStrategiesNoInit("nc", "chat", "default", "force rebuff", "buff", "food", "mount", "pvp",
                                             "dps assist", "emote", nullptr);
        nonCombatEngine->removeStrategy("custom::say", false);
        nonCombatEngine->removeStrategy("travel", false);
        nonCombatEngine->removeStrategy("rpg", false);
        nonCombatEngine->removeStrategy("grind", false);

        BattlegroundTypeId bgType = player->GetBattlegroundTypeId();
        if (bgType == BATTLEGROUND_RB)
            bgType = player->GetBattleground()->GetTypeID();

        if (bgType == BATTLEGROUND_AV || bgType == BATTLEGROUND_WS || bgType == BATTLEGROUND_AB)
        {
            nonCombatEngine->addStrategy("battleground", false);

            static time_t lastDiag = 0;
            time_t const now = time(nullptr);
            if (now - lastDiag >= 2)
            {
                lastDiag = now;
                TC_LOG_ERROR("playerbots", "BG switch: {} bgType {} bottlegroundInstalled={}", player->GetName(),
                             uint32(bgType), nonCombatEngine->HasStrategy("battleground") ? 1 : 0);
            }
        }

        if (bgType == BATTLEGROUND_WS)
            nonCombatEngine->addStrategy("warsong", false);
        else if (bgType == BATTLEGROUND_AV)
            nonCombatEngine->addStrategy("alterac", false);
        else if (bgType == BATTLEGROUND_AB)
            nonCombatEngine->addStrategy("arathi", false);
    }
}

Engine* AiFactory::createNonCombatEngine(Player* player, PlayerbotAI* const facade, AiObjectContext* aiObjectContext)
{
    Engine* nonCombatEngine = new Engine(facade, aiObjectContext);

    AddDefaultNonCombatStrategies(player, facade, nonCombatEngine);
    nonCombatEngine->Init();
    return nonCombatEngine;
}

void AiFactory::AddDefaultDeadStrategies(Player* player, PlayerbotAI* const facade, Engine* deadEngine)
{
    (void)facade;  // unused and remove warning
    deadEngine->addStrategiesNoInit("dead", "stay", "chat", "default", "follow", nullptr);

    if (sRandomPlayerbotMgr.IsRandomBot(player) && !player->GetGroup())
        deadEngine->removeStrategy("follow", false);
}

Engine* AiFactory::createDeadEngine(Player* player, PlayerbotAI* const facade, AiObjectContext* AiObjectContext)
{
    Engine* deadEngine = new Engine(facade, AiObjectContext);
    AddDefaultDeadStrategies(player, facade, deadEngine);
    deadEngine->Init();
    return deadEngine;
}

void AiFactory::AddDefaultReactionStrategies(Player* player, PlayerbotAI* const /*facade*/,
                                             ReactionEngine* reactionEngine)
{
    reactionEngine->addStrategies("react", "chat", nullptr);

    if (sRandomPlayerbotMgr.IsRandomBot(player))
        reactionEngine->ChangeStrategy(sPlayerbotAIConfig.RandomBotReactStrategies);
    else
        reactionEngine->ChangeStrategy(sPlayerbotAIConfig.ReactStrategies);
}

ReactionEngine* AiFactory::createReactionEngine(Player* player, PlayerbotAI* const facade, AiObjectContext* aiObjectContext)
{
    ReactionEngine* reactionEngine = new ReactionEngine(facade, aiObjectContext);
    AddDefaultReactionStrategies(player, facade, reactionEngine);
    reactionEngine->Init();
    return reactionEngine;
}
