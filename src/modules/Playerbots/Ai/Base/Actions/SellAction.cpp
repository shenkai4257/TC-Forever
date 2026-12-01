/*
 * This file is part of the mod-playerbots module for AzerothCore. See AUTHORS file for Copyright
 * information; released under GNU GPL v2 license, redistribute/modify under version 2 of the License,
 * or (at your option) any later version.
 */

#include "SellAction.h"

#include <algorithm>

#include "Bag.h"
#include "ChatHelper.h"
#include "Event.h"
#include "ItemPackets.h"
#include "ItemUsageValue.h"
#include "ItemVisitors.h"
#include "Playerbots.h"
#include "QuestHelper.h"

class SellItemsVisitor : public IterateItemsVisitor
{
public:
    SellItemsVisitor(SellAction* action) : IterateItemsVisitor(), action(action) {}

    bool Visit(Item* item) override
    {
        action->Sell(item);
        return true;
    }

private:
    SellAction* action;
};

class SellQualityItemsVisitor : public SellItemsVisitor
{
public:
    SellQualityItemsVisitor(SellAction* action, uint32 maxQuality, bool allClasses)
        : SellItemsVisitor(action), maxQuality(maxQuality), allClasses(allClasses)
    {
    }

    bool Visit(Item* item) override
    {
        ItemTemplate const* proto = item->GetTemplate();
        if (proto->GetQuality() > maxQuality)
            return true;

        if (IsProfessionTool(proto))
            return true;

        if (!allClasses && proto->GetQuality() > ITEM_QUALITY_POOR && !IsEquipment(proto))
            return true;

        return SellItemsVisitor::Visit(item);
    }

private:
    static bool IsEquipment(ItemTemplate const* proto)
    {
        return proto->GetClass() == ITEM_CLASS_ARMOR || proto->GetClass() == ITEM_CLASS_WEAPON;
    }

    static bool IsProfessionTool(ItemTemplate const* proto)
    {
        if (proto->GetClass() != ITEM_CLASS_WEAPON)
            return false;

        if (proto->GetSubClass() == ITEM_SUBCLASS_WEAPON_MISCELLANEOUS || proto->GetSubClass() == ITEM_SUBCLASS_WEAPON_FISHING_POLE)
            return true;

        return proto->GetTotemCategory() != 0;
    }

    uint32 maxQuality;
    bool allClasses;
};

class SellVendorItemsVisitor : public SellItemsVisitor
{
public:
    SellVendorItemsVisitor(SellAction* action, AiObjectContext* con) : SellItemsVisitor(action) { context = con; }

    AiObjectContext* context;

    bool Visit(Item* item) override
    {
        ItemUsage usage = context->GetValue<ItemUsage>("item usage", item->GetEntry())->Get();
        if (usage != ITEM_USAGE_VENDOR && usage != ITEM_USAGE_AH)
            return true;

        return SellItemsVisitor::Visit(item);
    }
};

bool SellAction::NearInteractableVendor() const
{
    for (ObjectGuid const guid : context->GetValue<GuidVector>("nearest npcs")->Get())
        if (bot->GetNPCIfCanInteractWith(guid, UNIT_NPC_FLAG_VENDOR, UNIT_NPC_FLAG_2_NONE))
            return true;

    return false;
}

bool SellAction::HasPoorItem() const
{
    for (uint8 bag = INVENTORY_SLOT_BAG_START; bag < INVENTORY_SLOT_BAG_END; ++bag)
    {
        Bag const* const bagItem = (Bag const*)bot->GetItemByPos(INVENTORY_SLOT_BAG_0, bag);
        if (!bagItem)
            continue;
        for (uint8 slot = 0; slot < bagItem->GetBagSize(); ++slot)
                if (Item* item = bot->GetItemByPos(bag, slot))
                    if (item->GetTemplate()->GetQuality() == ITEM_QUALITY_POOR)
                        return true;
            }

    for (uint8 slot = INVENTORY_SLOT_ITEM_START; slot < INVENTORY_SLOT_ITEM_END; ++slot)
        if (Item* item = bot->GetItemByPos(INVENTORY_SLOT_BAG_0, slot))
            if (item->GetTemplate()->GetQuality() == ITEM_QUALITY_POOR)
                return true;

    return false;
}

bool SellAction::SellGrays()
{
    if (!NearInteractableVendor() || !HasPoorItem())
        return false;

    SellQualityItemsVisitor visitor(this, ITEM_QUALITY_POOR, false);
    IterateItems(&visitor);
    botAI->ConsolidateItems();
    return true;
}

bool DropGraysWhenFullAction::Execute(Event /*event*/)
{
    // Selling beats dropping: the "near vendor with grays" trigger owns the vendor case.
    if (NearInteractableVendor())
        return false;

    bool dropped = false;
    auto destroyPoor = [&](Item* item) -> bool
    {
        if (!item)
            return false;

        ItemTemplate const* proto = item->GetTemplate();
        if (proto->GetQuality() != ITEM_QUALITY_POOR)
            return false;

        uint32 keep = GetQuestItemRequirement(item->GetEntry());
        uint32 count = item->GetCount();
        if (count <= keep)
            return false;

        uint32 destroy = count - keep;
        bot->DestroyItemCount(item, destroy, true);
        return true;
    };

    for (uint8 bag = INVENTORY_SLOT_BAG_START; bag < INVENTORY_SLOT_BAG_END; ++bag)
    {
        Bag const* const bagItem = (Bag const*)bot->GetItemByPos(INVENTORY_SLOT_BAG_0, bag);
        if (!bagItem)
            continue;
        for (uint8 slot = 0; slot < bagItem->GetBagSize(); ++slot)
            dropped |= destroyPoor(bot->GetItemByPos(bag, slot));
    }

    for (uint8 slot = INVENTORY_SLOT_ITEM_START; slot < INVENTORY_SLOT_ITEM_END; ++slot)
        dropped |= destroyPoor(bot->GetItemByPos(INVENTORY_SLOT_BAG_0, slot));

    if (dropped)
        botAI->ConsolidateItems();

    return dropped;
}

bool SellAction::Execute(Event event)
{
    std::string const text = event.getParam();
    if (text == "gray" || text == "*")
    {
        SellQualityItemsVisitor visitor(this, ITEM_QUALITY_POOR, false);
        IterateItems(&visitor);
        botAI->ConsolidateItems();  // re-stack what the partial sells fragmented
        return true;
    }

    if (text == "vendor")
    {
        SellVendorItemsVisitor visitor(this, context);
        IterateItems(&visitor);
        botAI->ConsolidateItems();  // re-stack what the partial sells fragmented
        return true;
    }

    std::string quality = text;
    bool allClasses = false;

    size_t const split = quality.rfind(' ');
    if (split != std::string::npos && quality.substr(split + 1) == "all")
    {
        quality.erase(split);
        allClasses = true;
    }

    uint32 const maxQuality = ChatHelper::parseItemQuality(quality);
    if (maxQuality != MAX_ITEM_QUALITY)
    {
        SellQualityItemsVisitor visitor(this, maxQuality, allClasses);
        IterateItems(&visitor);
        botAI->ConsolidateItems();  // re-stack what the partial sells fragmented
        return true;
    }

    if (text != "")
    {
        std::vector<Item*> items = parseItems(text, ITERATE_ITEMS_IN_BAGS);
        for (Item* item : items)
            Sell(item, true);

        return true;
    }

    botAI->TellError("Usage: s gray/*/vendor/<quality> [all]/[item link]");
    return false;
}

void SellAction::Sell(FindItemVisitor* visitor)
{
    IterateItems(visitor);
    std::vector<Item*> items = visitor->GetResult();
    for (Item* item : items)
    {
        Sell(item);
    }
}

uint32 SellAction::GetQuestItemRequirement(uint32 itemId)
{
    uint32 maxRequirement = 0;

    for (auto const& questPair : botAI->GetCurrentQuestsRequiringItemId(itemId))
    {
        Quest const* quest = questPair.first;
        if (!quest)
            continue;

        // 12.x keeps item objectives in the quest's objective list.
        if (uint32 required = PlayerbotQuest::GetRequiredItemAmount(quest, itemId))
            maxRequirement = std::max(maxRequirement, required);
    }

    return maxRequirement;
}

void SellAction::Sell(Item* item, bool force)
{
    if (!item)
        return;

    std::ostringstream out;
    uint32 itemId = item->GetEntry();
    ItemTemplate const* proto = item->GetTemplate();

    uint32 keepRequirement = force ? 0 : GetQuestItemRequirement(itemId);

    if (!force && (proto->GetClass() == ITEM_CLASS_TRADE_GOODS || proto->GetClass() == ITEM_CLASS_MISCELLANEOUS ||
        proto->GetClass() == ITEM_CLASS_REAGENT))
    {
        // Needed class reagents (spells in the bot's book consume them): keep exactly 2 full
        // stacks, so the sell stop point is consistent regardless of bag stack order.
        bool lowBagSpace = context->GetValue<uint8>("bag space")->Get() > 50;
        if (ItemUsageValue(botAI).IsItemNeededForUsefullSpell(proto, lowBagSpace))
            keepRequirement = std::max(keepRequirement, 2u * proto->GetMaxStackSize());
    }

    uint32 countToSell = item->GetCount();

    if (keepRequirement > 0)
    {
        QueryItemCountVisitor countVisitor(itemId);
        IterateItems(&countVisitor, ITERATE_ITEMS_IN_BAGS);
        uint32 totalCount = countVisitor.GetCount();

        if (totalCount <= keepRequirement)
            return;

        // Sell only the excess, keeping the required amount in the stack.
        uint32 excessCount = totalCount - keepRequirement;
        if (item->GetCount() > excessCount)
            countToSell = excessCount;
    }

    GuidVector vendors = botAI->GetAiObjectContext()->GetValue<GuidVector>("nearest npcs")->Get();

    for (ObjectGuid const vendorguid : vendors)
    {
        Creature* pCreature = bot->GetNPCIfCanInteractWith(vendorguid, UNIT_NPC_FLAG_VENDOR, UNIT_NPC_FLAG_2_NONE);
        if (!pCreature)
            continue;

        ObjectGuid itemguid = item->GetGUID();

        uint32 botMoney = bot->GetMoney();

        WorldPacket p(CMSG_SELL_ITEM);
        p << vendorguid << itemguid << countToSell;

        WorldPackets::Item::SellItem nicePacket(std::move(p));
        nicePacket.Read();
        bot->GetSession()->HandleSellItemOpcode(nicePacket);

        if (botAI->HasCheat(BotCheatMask::gold))
        {
            bot->SetMoney(botMoney);
        }

        out << "Selling " << chat->FormatItem(proto);
        if (keepRequirement > 0)
            out << " (keeping " << keepRequirement << ")";
        botAI->TellMaster(out);

        bot->PlayDistanceSound(120);
        break;
    }
}
