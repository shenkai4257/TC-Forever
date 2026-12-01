/*
 * This file is part of the mod-playerbots module for AzerothCore. See AUTHORS file for Copyright
 * information; released under GNU GPL v2 license, redistribute/modify under version 2 of the License,
 * or (at your option) any later version.
 */

#ifndef PLAYERBOTS_SELLACTION_H
#define PLAYERBOTS_SELLACTION_H

#include "InventoryAction.h"

class FindItemVisitor;
class Item;
class PlayerbotAI;

class SellAction : public InventoryAction
{
public:
    SellAction(PlayerbotAI* botAI, std::string const name = "sell") : InventoryAction(botAI, name) {}

    bool Execute(Event event) override;
    void Sell(FindItemVisitor* visitor);
    void Sell(Item* item, bool force = false);

    // Bag hygiene (2026-12-01): sold only on the owner's "sell gray" command before. These let the
    // non-combat engine dump vendor-trash automatically - sell when an interactable vendor is in
    // range, drop when the bags are nearly full and none is.
    bool SellGrays();
    bool NearInteractableVendor() const;
    bool HasPoorItem() const;

protected:
    uint32 GetQuestItemRequirement(uint32 itemId);
};

// Passive bag cleanup: sells gray items when the bot passes an interactable vendor. The quest-item
// and reagent protections of SellAction::Sell apply.
class SellGraysAutoAction : public SellAction
{
public:
    SellGraysAutoAction(PlayerbotAI* botAI) : SellAction(botAI, "sell grays") {}

    bool Execute(Event /*event*/) override { return SellGrays(); }
};

// Last-resort bag cleanup: no vendor in range and the bags are nearly full - destroy gray items
// (quest-required stacks kept) so looting keeps working. Whites and better are never touched.
class DropGraysWhenFullAction : public SellAction
{
public:
    DropGraysWhenFullAction(PlayerbotAI* botAI) : SellAction(botAI, "drop grays") {}

    bool Execute(Event /*event*/) override;
};

#endif
