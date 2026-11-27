/*
 * This file is part of the mod-playerbots module for AzerothCore. See AUTHORS file for Copyright
 * information; released under GNU GPL v2 license, redistribute/modify under version 2 of the License,
 * or (at your option) any later version.
 */

#include "TaxiAction.h"
#include "Config.h"
#include "Event.h"
#include "LastMovementValue.h"
#include "PlayerbotAIConfig.h"
#include "PlayerbotTextMgr.h"
#include "Playerbots.h"

bool TaxiAction::Execute(Event event)
{
    botAI->RemoveShapeshift();

    LastMovement& movement = context->GetValue<LastMovement&>("last taxi")->Get();

    WorldPacket& p = event.getPacket();
    std::string const param = event.getParam();

    // Inputs of the follower taxi path: which event fired, what the packet carried, what
    // RememberTaxiAction stored and what stimuli the bot has around it. One line per taxi event.
    TC_LOG_INFO("playerbots", "[taxi] action: event '{}', param '{}', packet opcode 0x{:X} size {}, remembered nodes {}",
        event.GetSource(), param, p.empty() ? 0 : uint32(p.GetOpcode()), p.size(), movement.taxiNodes.size());

    if ((!p.empty() && (p.GetOpcode() == CMSG_ENABLE_TAXI_NODE)) ||
        param == "clear")
    {
        movement.taxiNodes.clear();
        movement.Set(nullptr);
        botAI->TellMaster(PlayerbotTextMgr::instance().GetBotTextOrDefault(
            "taxi_ready_next_flight", "I am ready for the next flight", {}));
        return true;
    }

    GuidVector units = *context->GetValue<GuidVector>("nearest npcs");
    for (ObjectGuid const guid : units)
    {
        Creature* npc = ObjectAccessor::GetCreature(*bot, guid);
        if (!npc || !npc->IsAlive())
            continue;

        if (!(npc->GetNpcFlags() & UNIT_NPC_FLAG_FLIGHTMASTER))
            continue;

        if (bot->GetDistance(npc) > sPlayerbotAIConfig.FarDistance)
            continue;

        bot->GetSession()->SendLearnNewTaxiNode(npc);
        uint32 curloc = sObjectMgr->GetNearestTaxiNode(npc->GetPositionX(), npc->GetPositionY(), npc->GetPositionZ(),
                                                       npc->GetMapId(), bot->GetTeamId());

        TC_LOG_INFO("playerbots", "[taxi] flightmaster '{}' dist {:.1f}, current node {}, destination {}",
            npc->GetName(), bot->GetDistance(npc), curloc,
            movement.taxiNodes.empty() ? 0 : movement.taxiNodes.back());

        std::vector<uint32> nodes;
        for (uint32 i = 0; i < sTaxiPathStore.GetNumRows(); ++i)
        {
            if (TaxiPathEntry const* entry = sTaxiPathStore.LookupEntry(i))
                if (entry->FromTaxiNode == curloc)
                    nodes.push_back(i);
        }

        // Only for follower bots
        if (botAI->HasGameClientMaster())
        {
            uint32 index = botAI->GetGroupSlotIndex(bot);
            uint32 delay = sPlayerbotAIConfig.BotTaxiDelayMin +
                          index * sPlayerbotAIConfig.BotTaxiGapMs +
                          urand(0, sPlayerbotAIConfig.BotTaxiGapJitterMs);

            delay = std::min(delay, sPlayerbotAIConfig.BotTaxiDelayMax);

            // Store the NPC's GUID so we can re-acquire the pointer later
            ObjectGuid npcGuid = npc->GetGUID();

            TC_LOG_INFO("playerbots", "[taxi] follower schedule: slot {}, delay {}ms", index, delay);

            // schedule the take-off
            botAI->AddTimedEvent(
                [bot = bot, &movement, npcGuid]() -> void
                {
                    Creature* npcPtr = ObjectAccessor::GetCreature(*bot, npcGuid);
                    if (!npcPtr || movement.taxiNodes.empty())
                    {
                        TC_LOG_INFO("playerbots", "[taxi] timed take-off skipped: npc {} nodes {}",
                            npcPtr ? "found" : "gone", movement.taxiNodes.size());
                        return;
                    }

                    // The remembered taxi node is the destination only (1.60 client packet); the
                    // path needs the node the bot stands at as its source.
                    uint32 const from = sObjectMgr->GetNearestTaxiNode(
                        npcPtr->GetPositionX(), npcPtr->GetPositionY(), npcPtr->GetPositionZ(),
                        npcPtr->GetMapId(), bot->GetTeamId());
                    std::vector<uint32> path = { from, movement.taxiNodes.back() };
                    bool const ok = bot->ActivateTaxiPathTo(path, npcPtr, 0);
                    TC_LOG_INFO("playerbots", "[taxi] timed take-off: ActivateTaxiPathTo({}, {}) -> {} (moving {}, in combat {})",
                        from, movement.taxiNodes.back(), ok, bot->isMoving(), bot->IsInCombat());
                },
                delay);
            botAI->SetNextCheckDelay(delay + 50);
            return true;
        }

        if (param == "?")
        {
            botAI->TellMasterNoFacing("=== Taxi ===");

            uint32 index = 1;
            for (uint32 node : nodes)
            {
                TaxiPathEntry const* entry = sTaxiPathStore.LookupEntry(node);
                if (!entry)
                    continue;

                TaxiNodesEntry const* dest = sTaxiNodesStore.LookupEntry(entry->ToTaxiNode);
                if (!dest)
                    continue;

                std::ostringstream out;
                out << index++ << ": " << dest->Name[LOCALE_enUS];
                botAI->TellMasterNoFacing(out.str());
            }

            return true;
        }

        uint32 selected = atoi(param.c_str());
        if (selected)
        {
            uint32 path = nodes[selected - 1];
            TaxiPathEntry const* entry = sTaxiPathStore.LookupEntry(path);
            if (!entry)
                return false;

            return bot->ActivateTaxiPathTo({entry->FromTaxiNode, entry->ToTaxiNode}, npc, 0);
        }

        if (!movement.taxiNodes.empty())
        {
            // Same as above: destination from the master's packet, source from this flight master.
            std::vector<uint32> path = { curloc, movement.taxiNodes.back() };
            if (!bot->ActivateTaxiPathTo(path, npc, 0))
            {
                movement.taxiNodes.clear();
                movement.Set(nullptr);
                botAI->TellError(PlayerbotTextMgr::instance().GetBotTextOrDefault(
                    "taxi_cant_fly_with_you", "I can't fly with you", {}));
                return false;
            }
        }

        return true;
    }

    botAI->TellError(PlayerbotTextMgr::instance().GetBotTextOrDefault(
        "taxi_no_flightmaster_nearby", "Cannot find any flightmaster to talk", {}));
    return false;
}
