-- Blizzard, hotfix of 1 December 2026: dungeons, NPCs and quests (from Everlake 7d3546eb, GPL-3.0, with credit). Safe to run again.

-- Stratholme: "Loot from Jarien and Sothos is now granted to the party". Sothos and Jarien's Heirlooms (181083) belonged to the
-- player who opened it; it takes the group's loot rules (ChestFlags 0x20, UseGroupLootRules).
UPDATE `gameobject_template` SET `Data20` = `Data20` | 32 WHERE `entry` = 181083 AND `type` = 3;

-- Tanaris Field Sampling (654): Model 4711-FTZ Power Source (8524, given by 379 and 841) leaves the bags on completion. Quantity 0
-- takes all of them on reward and none when the quest is abandoned.
UPDATE `quest_template` SET `ItemDrop4` = 8524, `ItemDropQuantity4` = 0 WHERE `ID` = 654 AND `ItemDrop4` = 0;
