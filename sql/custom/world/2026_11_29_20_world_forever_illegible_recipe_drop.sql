-- WoW Forever: Illegible Recipe (213422) starts Anyone Can Cook (79624). The Boulderfist Ogre (2562) drop row was marked as a
-- quest-only drop, so it could only drop for players who already had the quest the item starts, which means never.
-- The other Boulderfist drops (2564, 2566, 2569, 2570, 2571) are already open drops. Same chance (4.35%, EG Link + NorgannonDB).
-- Safe to run again.

UPDATE `creature_loot_template` SET `QuestRequired`=0 WHERE `Entry`=2562 AND `ItemType`=0 AND `Item`=213422;
