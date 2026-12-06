-- WoW Forever world data from Everlake, 27-29 November (buildthehomelab/wow-everlake-world-data 53ff03be..2c2d077c, GPL-3.0,
-- used with credit and thanks). Their facts come from Wowhead Forever, Icy Veins' WoW Forever database, EG Link (CC BY 4.0)
-- and QuestieDB (GPL-3.0). Everything up to 53ff03be is already in our world (2026_11_27_20).
--   Live values: creature levels, health and mana multipliers, factions, beast attack speeds, money drops, loot chances (third
--     pass), creature, skinning and pickpocket loot items, quest drops, tame abilities, mob spells, aggro and combat lines.
--   Quests: missing givers, takers and objectives (58 quests), quest texts with $N instead of recorded names, Saving the Best
--     class quests, autocomplete givers, sealed crates and writs, the dead writs taken out of the letters.
--   World: 15 Forever creatures live has and we had no spawn of (353 spawns), Drowned City tablets, Black Tome and Ambermill
--     Leyline Focus, Wooden Figurine, Hyjal Silphium, Unfinished Masterwork Sword chest, Harvest Golem V000-A defensive,
--     Deadmines and Wailing Caverns chests spread out, City of Dalaran exit and graveyards, Field of Honor week 4.
--   Vendors and trainers: missing vendor items, live vendor prices, 115 trainer spells, 49 service NPCs open their window,
--     gossip text for 9 NPCs, Dala Fairmaw's Alchemist's Stone recipe, Mor Grayhoof formula, released recipe drops.
--   Undermine Real currency drops (pairs with 2026_11_29_41 hotfixes), Pix Xizzix season items, containers and their contents.
-- Left out: their dungeon spawns from EG Link (2026_11_28_30, we keep our own Alcaz, Krol'dok and Blackmaw spots) and the
-- Shaper's Terrace Wowhead pins (2026_11_28_31, we keep our sniffed layout). Their row log table everlake_import_rows and
-- their work tables are temporary here, so nothing of them stays in our world database. Each part only changes what is
-- still missing or wrong, so it is safe to run twice.


-- ===== Everlake 2026_11_27_00_world_everlake_undermine_real_currency.sql =====
-- 2026_11_27_00_world_everlake_undermine_real_currency.sql: the Tarnished Undermine Real drops as WoW Forever's currency 3469, not as the item 226404.
-- Forever made the Season of Discovery coin a currency: the client's ItemExtendedCost rows Pix Xizzix (227853) sells for
-- (9077-9881) ask CurrencyTypes 3469, and Show Me the Money! (83934) is an obtain-currency objective on 3469. Nothing turns
-- the item into the currency, so a looted coin bought nothing. The drops (bosses and chests, chances from Wowhead Classic
-- and QuestieDB, NOTICE.md) were on the test realm as item rows from a ForeverTracker import (2026-11-17) and in no file
-- here: this file adds them as currency rows (ItemType 2; the core gives a currency drop to everyone who loots) and
-- removes the item rows.
-- Never edit this file once it is deployed: a later fix is a new file. Running it again changes nothing: a row is added only
-- where none exists, and each added row is recorded in everlake_import_rows.

CREATE TEMPORARY TABLE IF NOT EXISTS `everlake_import_rows` (
  `tbl` varchar(64) NOT NULL COMMENT 'world table of the row',
  `k1` bigint NOT NULL COMMENT 'the row''s key, in the table''s primary key order',
  `k2` bigint NOT NULL DEFAULT '0',
  `k3` bigint NOT NULL DEFAULT '0',
  `k4` bigint NOT NULL DEFAULT '0',
  `file` varchar(200) NOT NULL COMMENT 'the update file that added the row',
  `note` varchar(255) NOT NULL DEFAULT '' COMMENT 'the sources that gave it',
  PRIMARY KEY (`tbl`, `k1`, `k2`, `k3`, `k4`),
  KEY `file` (`file`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Rows the Everlake world import added (docs/forever-import.md)';

START TRANSACTION;
-- creature_loot_template: 104 row(s)
DROP TEMPORARY TABLE IF EXISTS `everlake_forge_stage`;
DROP TEMPORARY TABLE IF EXISTS `everlake_forge_stage`;
CREATE TEMPORARY TABLE `everlake_forge_stage` SELECT `Entry`, `ItemType`, `Item`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment` FROM `creature_loot_template` LIMIT 0;
INSERT INTO `everlake_forge_stage` (`Entry`, `ItemType`, `Item`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`) VALUES
(1853, 2, 3469, 55.51, 0, 1, 0, 1, 1, 'Wowhead Classic 2026-11-17'),
(6109, 2, 3469, 1.21, 0, 1, 0, 1, 1, 'Wowhead Classic 2026-11-17'),
(8983, 2, 3469, 59.28, 0, 1, 0, 1, 1, 'Wowhead Classic 2026-11-17'),
(9016, 2, 3469, 59.34, 0, 1, 0, 1, 1, 'Wowhead Classic 2026-11-17'),
(9017, 2, 3469, 51.89, 0, 1, 0, 1, 1, 'Wowhead Classic 2026-11-17'),
(9019, 2, 3469, 48.42, 0, 1, 0, 1, 1, 'Wowhead Classic 2026-11-17'),
(9033, 2, 3469, 58.75, 0, 1, 0, 1, 1, 'Wowhead Classic 2026-11-17'),
(9056, 2, 3469, 59.79, 0, 1, 0, 1, 1, 'Wowhead Classic 2026-11-17'),
(9156, 2, 3469, 58.3, 0, 1, 0, 1, 1, 'Wowhead Classic 2026-11-17'),
(9196, 2, 3469, 42.04, 0, 1, 0, 1, 1, 'Wowhead Classic 2026-11-17'),
(9236, 2, 3469, 50.75, 0, 1, 0, 1, 1, 'Wowhead Classic 2026-11-17'),
(9237, 2, 3469, 48.04, 0, 1, 0, 1, 1, 'Wowhead Classic 2026-11-17'),
(9502, 2, 3469, 60.37, 0, 1, 0, 1, 1, 'Wowhead Classic 2026-11-17'),
(9537, 2, 3469, 61.34, 0, 1, 0, 1, 1, 'Wowhead Classic 2026-11-17'),
(9568, 2, 3469, 52.72, 0, 1, 0, 1, 1, 'Wowhead Classic 2026-11-17'),
(9816, 2, 3469, 43.61, 0, 1, 0, 1, 1, 'Wowhead Classic 2026-11-17'),
(9938, 2, 3469, 44.89, 0, 1, 0, 1, 1, 'Wowhead Classic 2026-11-17'),
(10184, 2, 3469, 4.24, 0, 1, 0, 1, 1, 'Wowhead Classic 2026-11-17'),
(10220, 2, 3469, 54.14, 0, 1, 0, 1, 1, 'Wowhead Classic 2026-11-17'),
(10268, 2, 3469, 53.12, 0, 1, 0, 1, 1, 'Wowhead Classic 2026-11-17'),
(10363, 2, 3469, 49.97, 0, 1, 0, 1, 1, 'Wowhead Classic 2026-11-17'),
(10429, 2, 3469, 46.95, 0, 1, 0, 1, 1, 'Wowhead Classic 2026-11-17'),
(10430, 2, 3469, 47.05, 0, 1, 0, 1, 1, 'Wowhead Classic 2026-11-17'),
(10432, 2, 3469, 62.73, 0, 1, 0, 1, 1, 'Wowhead Classic 2026-11-17'),
(10433, 2, 3469, 63.28, 0, 1, 0, 1, 1, 'Wowhead Classic 2026-11-17'),
(10435, 2, 3469, 44.7, 0, 1, 0, 1, 1, 'Wowhead Classic 2026-11-17'),
(10436, 2, 3469, 53.08, 0, 1, 0, 1, 1, 'Wowhead Classic 2026-11-17'),
(10437, 2, 3469, 49.91, 0, 1, 0, 1, 1, 'Wowhead Classic 2026-11-17'),
(10438, 2, 3469, 52.57, 0, 1, 0, 1, 1, 'Wowhead Classic 2026-11-17'),
(10439, 2, 3469, 51.98, 0, 1, 0, 1, 1, 'Wowhead Classic 2026-11-17'),
(10440, 2, 3469, 51.84, 0, 1, 0, 1, 1, 'Wowhead Classic 2026-11-17'),
(10502, 2, 3469, 54.59, 0, 1, 0, 1, 1, 'Wowhead Classic 2026-11-17'),
(10503, 2, 3469, 59.39, 0, 1, 0, 1, 1, 'Wowhead Classic 2026-11-17'),
(10504, 2, 3469, 54.89, 0, 1, 0, 1, 1, 'Wowhead Classic 2026-11-17'),
(10505, 2, 3469, 54.86, 0, 1, 0, 1, 1, 'Wowhead Classic 2026-11-17'),
(10506, 2, 3469, 55.74, 0, 1, 0, 1, 1, 'Wowhead Classic 2026-11-17'),
(10507, 2, 3469, 53.11, 0, 1, 0, 1, 1, 'Wowhead Classic 2026-11-17'),
(10508, 2, 3469, 51.87, 0, 1, 0, 1, 1, 'Wowhead Classic 2026-11-17'),
(10516, 2, 3469, 56.93, 0, 1, 0, 1, 1, 'Wowhead Classic 2026-11-17'),
(10584, 2, 3469, 53.38, 0, 1, 0, 1, 1, 'Wowhead Classic 2026-11-17'),
(10596, 2, 3469, 57.16, 0, 1, 0, 1, 1, 'Wowhead Classic 2026-11-17'),
(10808, 2, 3469, 57.67, 0, 1, 0, 1, 1, 'Wowhead Classic 2026-11-17'),
(10811, 2, 3469, 59.55, 0, 1, 0, 1, 1, 'Wowhead Classic 2026-11-17'),
(10813, 2, 3469, 58.52, 0, 1, 0, 1, 1, 'Wowhead Classic 2026-11-17'),
(10901, 2, 3469, 56.68, 0, 1, 0, 1, 1, 'Wowhead Classic 2026-11-17'),
(10997, 2, 3469, 58.55, 0, 1, 0, 1, 1, 'Wowhead Classic 2026-11-17'),
(11032, 2, 3469, 95.29, 0, 1, 0, 1, 1, 'Wowhead Classic 2026-11-17'),
(11058, 2, 3469, 65.36, 0, 1, 0, 1, 1, 'Wowhead Classic 2026-11-17'),
(11143, 2, 3469, 66.4, 0, 1, 0, 1, 1, 'Wowhead Classic 2026-11-17'),
(11261, 2, 3469, 53.99, 0, 1, 0, 1, 1, 'Wowhead Classic 2026-11-17'),
(11380, 2, 3469, 71.63, 0, 1, 0, 1, 1, 'Wowhead Classic 2026-11-17'),
(11382, 2, 3469, 70.91, 0, 1, 0, 1, 1, 'Wowhead Classic 2026-11-17'),
(11486, 2, 3469, 62.08, 0, 1, 0, 1, 1, 'Wowhead Classic 2026-11-17'),
(11487, 2, 3469, 63.08, 0, 1, 0, 1, 1, 'Wowhead Classic 2026-11-17'),
(11488, 2, 3469, 65.01, 0, 1, 0, 1, 1, 'Wowhead Classic 2026-11-17'),
(11489, 2, 3469, 64.99, 0, 1, 0, 1, 1, 'Wowhead Classic 2026-11-17'),
(11490, 2, 3469, 52.47, 0, 1, 0, 1, 1, 'Wowhead Classic 2026-11-17'),
(11492, 2, 3469, 55.28, 0, 1, 0, 1, 1, 'Wowhead Classic 2026-11-17'),
(11496, 2, 3469, 60.46, 0, 1, 0, 1, 1, 'Wowhead Classic 2026-11-17'),
(11501, 2, 3469, 51.98, 0, 1, 0, 1, 1, 'Wowhead Classic 2026-11-17'),
(11583, 2, 3469, 75.08, 0, 1, 0, 1, 1, 'Wowhead Classic 2026-11-17'),
(11622, 2, 3469, 55.62, 0, 1, 0, 1, 1, 'Wowhead Classic 2026-11-17'),
(11981, 2, 3469, 84.85, 0, 1, 0, 1, 1, 'Wowhead Classic 2026-11-17'),
(11983, 2, 3469, 85.87, 0, 1, 0, 1, 1, 'Wowhead Classic 2026-11-17'),
(12017, 2, 3469, 80.66, 0, 1, 0, 1, 1, 'Wowhead Classic 2026-11-17'),
(12435, 2, 3469, 81.84, 0, 1, 0, 1, 1, 'Wowhead Classic 2026-11-17'),
(13020, 2, 3469, 82.39, 0, 1, 0, 1, 1, 'Wowhead Classic 2026-11-17'),
(13280, 2, 3469, 52.14, 0, 1, 0, 1, 1, 'Wowhead Classic 2026-11-17'),
(14020, 2, 3469, 77.77, 0, 1, 0, 1, 1, 'Wowhead Classic 2026-11-17'),
(14327, 2, 3469, 60.6, 0, 1, 0, 1, 1, 'Wowhead Classic 2026-11-17'),
(14354, 2, 3469, 64.75, 0, 1, 0, 1, 1, 'Wowhead Classic 2026-11-17'),
(14507, 2, 3469, 73.94, 0, 1, 0, 1, 1, 'Wowhead Classic 2026-11-17'),
(14509, 2, 3469, 74.72, 0, 1, 0, 1, 1, 'Wowhead Classic 2026-11-17'),
(14510, 2, 3469, 72.31, 0, 1, 0, 1, 1, 'Wowhead Classic 2026-11-17'),
(14515, 2, 3469, 68.79, 0, 1, 0, 1, 1, 'Wowhead Classic 2026-11-17'),
(14517, 2, 3469, 73.26, 0, 1, 0, 1, 1, 'Wowhead Classic 2026-11-17'),
(14601, 2, 3469, 83.81, 0, 1, 0, 1, 1, 'Wowhead Classic 2026-11-17'),
(14684, 2, 3469, 42.46, 0, 1, 0, 1, 1, 'Wowhead Classic 2026-11-17'),
(14690, 2, 3469, 48.15, 0, 1, 0, 1, 1, 'Wowhead Classic 2026-11-17'),
(14695, 2, 3469, 61.59, 0, 1, 0, 1, 1, 'Wowhead Classic 2026-11-17'),
(14834, 2, 3469, 71.8, 0, 1, 0, 1, 1, 'Wowhead Classic 2026-11-17'),
(15082, 2, 3469, 76.63, 0, 1, 0, 1, 1, 'Wowhead Classic 2026-11-17'),
(15083, 2, 3469, 82.96, 0, 1, 0, 1, 1, 'Wowhead Classic 2026-11-17'),
(15084, 2, 3469, 82.12, 0, 1, 0, 1, 1, 'Wowhead Classic 2026-11-17'),
(15085, 2, 3469, 79.17, 0, 1, 0, 1, 1, 'Wowhead Classic 2026-11-17'),
(15114, 2, 3469, 67.61, 0, 1, 0, 1, 1, 'Wowhead Classic 2026-11-17'),
(15263, 2, 3469, 6.06, 0, 1, 0, 1, 1, 'Wowhead Classic 2026-11-17'),
(15275, 2, 3469, 8.01, 0, 1, 0, 1, 1, 'Wowhead Classic 2026-11-17'),
(15276, 2, 3469, 9.57, 0, 1, 0, 1, 1, 'Wowhead Classic 2026-11-17'),
(15299, 2, 3469, 6.41, 0, 1, 0, 1, 1, 'Wowhead Classic 2026-11-17'),
(15339, 2, 3469, 6.71, 0, 1, 0, 1, 1, 'Wowhead Classic 2026-11-17'),
(15340, 2, 3469, 5.69, 0, 1, 0, 1, 1, 'Wowhead Classic 2026-11-17'),
(15341, 2, 3469, 5.86, 0, 1, 0, 1, 1, 'Wowhead Classic 2026-11-17'),
(15348, 2, 3469, 6.23, 0, 1, 0, 1, 1, 'Wowhead Classic 2026-11-17'),
(15369, 2, 3469, 6.54, 0, 1, 0, 1, 1, 'Wowhead Classic 2026-11-17'),
(15370, 2, 3469, 7.24, 0, 1, 0, 1, 1, 'Wowhead Classic 2026-11-17'),
(15509, 2, 3469, 7.79, 0, 1, 0, 1, 1, 'Wowhead Classic 2026-11-17'),
(15510, 2, 3469, 7.16, 0, 1, 0, 1, 1, 'Wowhead Classic 2026-11-17'),
(15511, 2, 3469, 12.28, 0, 1, 0, 1, 1, 'Wowhead Classic 2026-11-17'),
(15516, 2, 3469, 7.57, 0, 1, 0, 1, 1, 'Wowhead Classic 2026-11-17'),
(15517, 2, 3469, 4.02, 0, 1, 0, 1, 1, 'Wowhead Classic 2026-11-17'),
(15543, 2, 3469, 23.08, 0, 1, 0, 1, 1, 'Wowhead Classic 2026-11-17'),
(15544, 2, 3469, 8.09, 0, 1, 0, 1, 1, 'Wowhead Classic 2026-11-17'),
(15727, 2, 3469, 36.59, 0, 1, 0, 1, 1, 'Wowhead Classic 2026-11-17');
DELETE s FROM `everlake_forge_stage` s JOIN `creature_loot_template` x ON x.`Entry` <=> s.`Entry` AND x.`ItemType` <=> s.`ItemType` AND x.`Item` <=> s.`Item`;
INSERT INTO `creature_loot_template` (`Entry`, `ItemType`, `Item`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`) SELECT `Entry`, `ItemType`, `Item`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment` FROM `everlake_forge_stage`;
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `k2`, `k3`, `k4`, `file`, `note`) SELECT 'creature_loot_template', s.`Entry`, s.`ItemType`, s.`Item`, 0, '2026_11_27_00_world_everlake_undermine_real_currency.sql', CONCAT(s.`Comment`, ': Tarnished Undermine Real as currency 3469') FROM `everlake_forge_stage` s;
-- the item rows: the Undermine Real is no item drop on Forever
DELETE FROM `creature_loot_template` WHERE `ItemType` = 0 AND `Item` = 226404;
DELETE FROM `everlake_import_rows` WHERE `tbl` = 'creature_loot_template' AND `k2` = 0 AND `k3` = 226404;

-- gameobject_loot_template: 2 row(s)
DROP TEMPORARY TABLE IF EXISTS `everlake_forge_stage`;
DROP TEMPORARY TABLE IF EXISTS `everlake_forge_stage`;
CREATE TEMPORARY TABLE `everlake_forge_stage` SELECT `Entry`, `ItemType`, `Item`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment` FROM `gameobject_loot_template` LIMIT 0;
INSERT INTO `everlake_forge_stage` (`Entry`, `ItemType`, `Item`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`) VALUES
(13645, 2, 3469, 95.29, 0, 1, 0, 1, 1, 'QuestieDB v1.1.2'),
(16719, 2, 3469, 84.17, 0, 1, 0, 1, 1, 'Wowhead Classic 2026-11-17');
DELETE s FROM `everlake_forge_stage` s JOIN `gameobject_loot_template` x ON x.`Entry` <=> s.`Entry` AND x.`ItemType` <=> s.`ItemType` AND x.`Item` <=> s.`Item`;
INSERT INTO `gameobject_loot_template` (`Entry`, `ItemType`, `Item`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`) SELECT `Entry`, `ItemType`, `Item`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment` FROM `everlake_forge_stage`;
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `k2`, `k3`, `k4`, `file`, `note`) SELECT 'gameobject_loot_template', s.`Entry`, s.`ItemType`, s.`Item`, 0, '2026_11_27_00_world_everlake_undermine_real_currency.sql', CONCAT(s.`Comment`, ': Tarnished Undermine Real as currency 3469') FROM `everlake_forge_stage` s;
-- the item rows: the Undermine Real is no item drop on Forever
DELETE FROM `gameobject_loot_template` WHERE `ItemType` = 0 AND `Item` = 226404;
DELETE FROM `everlake_import_rows` WHERE `tbl` = 'gameobject_loot_template' AND `k2` = 0 AND `k3` = 226404;

DROP TEMPORARY TABLE IF EXISTS `everlake_forge_stage`;
COMMIT;


-- ===== Everlake 2026_11_27_01_world_everlake_pix_xizzix_season_items.sql =====
-- 2026_11_27_01_world_everlake_pix_xizzix_season_items.sql: Pix Xizzix (227853, Booty Bay) stops selling 10 Season of
-- Discovery items WoW Forever's Pix does not sell.
-- The core's restore file 2026_11_05_99_world_forever_restore_forever_quest_data.sql stocked her with Season of
-- Discovery's list. Forever's own lists (Wowhead Forever's npc page, ForeverDB) name 43 items and forg.gg names Core
-- Leather (17012) too: those 44 stay. No source of Forever's lists these 10:
--   226405, 236414  Damaged Undermine Supply Crate (Forever sells 272151)
--   228121          Pattern: Leather-Reinforced Runecloth Bag
--   228175          Libram of Holy Alacrity
--   228176          Totem of Thunder
--   228189          Gift of Gob
--   232454-232457   Emblem of the Wild Gods, of Dishonor, of the Violet Eye, of the Worldcore
-- A correction: a row goes only while it is still the row the core's file wrote (same price). Running it again changes
-- nothing. Never edit this file once it is deployed: a later fix is a new file.

DELETE FROM `npc_vendor` WHERE `entry` = 227853 AND `type` = 1 AND (`item`, `ExtendedCost`) IN (
  (226405, 9083), (236414, 9077), (228121, 9084), (228175, 9078), (228176, 9078), (228189, 9080),
  (232454, 9083), (232455, 9083), (232456, 9083), (232457, 9083));


-- ===== Everlake 2026_11_27_02_world_everlake_undermine_real_dungeon_bosses.sql =====
-- 2026_11_27_02_world_everlake_undermine_real_dungeon_bosses.sql: the Tarnished Undermine Real (currency 3469) drops only
-- from dungeon bosses of level 55 and up, as on WoW Forever (forg.gg's Undermine Real guide; Wowhead's Forever pages
-- name no raid or world boss). 2026_11_27_00 added Season of Discovery's droppers, raids and world bosses included.
-- Taken away (43 creature loot tables, 2 chests):
--   Onyxia's Lair: Onyxia (10184)
--   Zul'Gurub: 11380, 11382, 14507, 14509, 14510, 14515, 14517, 14834, 15114; Edge of Madness 15082-15085
--   Blackwing Lair: 11981, 11983, 12017, 12435, 13020, 14020, 14601; Nefarian 11583
--   Ruins of Ahn'Qiraj: 15339, 15340, 15341, 15348, 15369, 15370
--   Temple of Ahn'Qiraj: 15263, 15275, 15276, 15299, 15509, 15510, 15511, 15516, 15543, 15544, 15727; Ouro 15517
--   world boss: Azuregos (6109)
--   Blackrock Depths bosses below level 55: Bael'Gar (9016, 54), Fineous Darkvire (9056, 54)
--   chests: Cache of the Firelord (loot 16719, Molten Core), Cannonball Stack (loot 13645, Stratholme: no boss)
-- Kept: 61 bosses of Blackrock Depths, Lower and Upper Blackrock Spire, Scholomance, Stratholme and Dire Maul, level 55-62.
-- Running it again changes nothing. Never edit this file once it is deployed: a later fix is a new file.

DELETE FROM `creature_loot_template` WHERE `ItemType` = 2 AND `Item` = 3469 AND `Entry` IN (
  10184,
  11380, 11382, 14507, 14509, 14510, 14515, 14517, 14834, 15114, 15082, 15083, 15084, 15085,
  11981, 11983, 12017, 12435, 13020, 14020, 14601, 11583,
  15339, 15340, 15341, 15348, 15369, 15370,
  15263, 15275, 15276, 15299, 15509, 15510, 15511, 15516, 15543, 15544, 15727, 15517,
  6109,
  9016, 9056);
DELETE FROM `everlake_import_rows` WHERE `tbl` = 'creature_loot_template' AND `k2` = 2 AND `k3` = 3469 AND `k1` IN (
  10184,
  11380, 11382, 14507, 14509, 14510, 14515, 14517, 14834, 15114, 15082, 15083, 15084, 15085,
  11981, 11983, 12017, 12435, 13020, 14020, 14601, 11583,
  15339, 15340, 15341, 15348, 15369, 15370,
  15263, 15275, 15276, 15299, 15509, 15510, 15511, 15516, 15543, 15544, 15727, 15517,
  6109,
  9016, 9056);
DELETE FROM `gameobject_loot_template` WHERE `ItemType` = 2 AND `Item` = 3469 AND `Entry` IN (13645, 16719);
DELETE FROM `everlake_import_rows` WHERE `tbl` = 'gameobject_loot_template' AND `k2` = 2 AND `k3` = 3469 AND `k1` IN (13645, 16719);


-- ===== Everlake 2026_11_27_03_world_everlake_undermine_real_daily.sql =====
-- 2026_11_27_03_world_everlake_undermine_real_daily.sql: every dungeon boss that drops the Tarnished Undermine Real (currency 3469) gives it every time, once a day per
-- character, as on WoW Forever (forg.gg's Undermine Real guide: each boss of a level 55+ dungeon, once a day).
-- How: each of the 61 bosses' loot tables (2026_11_27_02 left them) gets a hidden daily tracking quest (QUEST_FLAGS_TRACKING_EVENT
-- 0x400 | QUEST_FLAGS_DAILY 0x1000, ids 9346901-9346961, given by a loot row of ItemType 3), and the coin row a condition: only
-- while that daily quest is not done (CONDITION_DAILY_QUEST_DONE 43, negated). The core weighs a looter's free-for-all rows
-- (the coin, the tracking quest) when the loot is made and completes the tracking quests only after the looter opened it
-- (Loot::AutoStoreTrackingQuests), so the first kill of the day pays and the next ones do not. The daily reset clears it
-- (Player::DailyReset). The coin's chance goes to 100.
-- Grand Crusader Dathrohan and Balnazzar share loot table 10813: one boss, one quest.
-- Running it again changes nothing: a row is added only where none exists, and each added row is recorded in
-- everlake_import_rows. Never edit this file once it is deployed: a later fix is a new file.

CREATE TEMPORARY TABLE IF NOT EXISTS `everlake_import_rows` (
  `tbl` varchar(64) NOT NULL COMMENT 'world table of the row',
  `k1` bigint NOT NULL COMMENT 'the row''s key, in the table''s primary key order',
  `k2` bigint NOT NULL DEFAULT '0',
  `k3` bigint NOT NULL DEFAULT '0',
  `k4` bigint NOT NULL DEFAULT '0',
  `file` varchar(200) NOT NULL COMMENT 'the update file that added the row',
  `note` varchar(255) NOT NULL DEFAULT '' COMMENT 'the sources that gave it',
  PRIMARY KEY (`tbl`, `k1`, `k2`, `k3`, `k4`),
  KEY `file` (`file`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Rows the Everlake world import added (docs/forever-import.md)';

START TRANSACTION;

-- the coin: every kill
UPDATE `creature_loot_template` SET `Chance` = 100 WHERE `ItemType` = 2 AND `Item` = 3469 AND `Chance` <> 100 AND `Entry` IN (1853, 8983, 9017, 9019, 9033, 9156, 9196, 9236, 9237, 9502, 9537, 9568, 9816, 9938, 10220, 10268, 10363, 10429, 10430, 10432, 10433, 10435, 10436, 10437, 10438, 10439, 10440, 10502, 10503, 10504, 10505, 10506, 10507, 10508, 10516, 10584, 10596, 10808, 10811, 10813, 10901, 10997, 11032, 11058, 11143, 11261, 11486, 11487, 11488, 11489, 11490, 11492, 11496, 11501, 11622, 13280, 14327, 14354, 14684, 14690, 14695);

-- quest_template: 61 hidden daily tracking quests
DROP TEMPORARY TABLE IF EXISTS `everlake_forge_stage`;
DROP TEMPORARY TABLE IF EXISTS `everlake_forge_stage`;
CREATE TEMPORARY TABLE `everlake_forge_stage` SELECT `ID`, `QuestType`, `Flags`, `LogTitle` FROM `quest_template` LIMIT 0;
INSERT INTO `everlake_forge_stage` (`ID`, `QuestType`, `Flags`, `LogTitle`) VALUES
(9346901, 2, 5120, 'Tarnished Undermine Real: Darkmaster Gandling'),
(9346902, 2, 5120, 'Tarnished Undermine Real: Golem Lord Argelmach'),
(9346903, 2, 5120, 'Tarnished Undermine Real: Lord Incendius'),
(9346904, 2, 5120, 'Tarnished Undermine Real: Emperor Dagran Thaurissan'),
(9346905, 2, 5120, 'Tarnished Undermine Real: General Angerforge'),
(9346906, 2, 5120, 'Tarnished Undermine Real: Ambassador Flamelash'),
(9346907, 2, 5120, 'Tarnished Undermine Real: Highlord Omokk'),
(9346908, 2, 5120, 'Tarnished Undermine Real: Shadow Hunter Vosh''gajin'),
(9346909, 2, 5120, 'Tarnished Undermine Real: War Master Voone'),
(9346910, 2, 5120, 'Tarnished Undermine Real: Phalanx'),
(9346911, 2, 5120, 'Tarnished Undermine Real: Hurley Blackbreath'),
(9346912, 2, 5120, 'Tarnished Undermine Real: Overlord Wyrmthalak'),
(9346913, 2, 5120, 'Tarnished Undermine Real: Pyroguard Emberseer'),
(9346914, 2, 5120, 'Tarnished Undermine Real: Magmus'),
(9346915, 2, 5120, 'Tarnished Undermine Real: Halycon'),
(9346916, 2, 5120, 'Tarnished Undermine Real: Gizrul the Slavener'),
(9346917, 2, 5120, 'Tarnished Undermine Real: General Drakkisath'),
(9346918, 2, 5120, 'Tarnished Undermine Real: Warchief Rend Blackhand'),
(9346919, 2, 5120, 'Tarnished Undermine Real: The Beast'),
(9346920, 2, 5120, 'Tarnished Undermine Real: Vectus'),
(9346921, 2, 5120, 'Tarnished Undermine Real: Marduk Blackpool'),
(9346922, 2, 5120, 'Tarnished Undermine Real: Magistrate Barthilas'),
(9346923, 2, 5120, 'Tarnished Undermine Real: Baroness Anastari'),
(9346924, 2, 5120, 'Tarnished Undermine Real: Nerub''enkan'),
(9346925, 2, 5120, 'Tarnished Undermine Real: Maleki the Pallid'),
(9346926, 2, 5120, 'Tarnished Undermine Real: Ramstein the Gorger'),
(9346927, 2, 5120, 'Tarnished Undermine Real: Baron Rivendare'),
(9346928, 2, 5120, 'Tarnished Undermine Real: Lady Illucia Barov'),
(9346929, 2, 5120, 'Tarnished Undermine Real: Jandice Barov'),
(9346930, 2, 5120, 'Tarnished Undermine Real: Lord Alexei Barov'),
(9346931, 2, 5120, 'Tarnished Undermine Real: Instructor Malicia'),
(9346932, 2, 5120, 'Tarnished Undermine Real: Kirtonos the Herald'),
(9346933, 2, 5120, 'Tarnished Undermine Real: The Ravenian'),
(9346934, 2, 5120, 'Tarnished Undermine Real: Ras Frostwhisper'),
(9346935, 2, 5120, 'Tarnished Undermine Real: The Unforgiven'),
(9346936, 2, 5120, 'Tarnished Undermine Real: Urok Doomhowl'),
(9346937, 2, 5120, 'Tarnished Undermine Real: Mother Smolderweb'),
(9346938, 2, 5120, 'Tarnished Undermine Real: Timmy the Cruel'),
(9346939, 2, 5120, 'Tarnished Undermine Real: Archivist Galford'),
(9346940, 2, 5120, 'Tarnished Undermine Real: Balnazzar'),
(9346941, 2, 5120, 'Tarnished Undermine Real: Lorekeeper Polkelt'),
(9346942, 2, 5120, 'Tarnished Undermine Real: Cannon Master Willey'),
(9346943, 2, 5120, 'Tarnished Undermine Real: Malor the Zealous'),
(9346944, 2, 5120, 'Tarnished Undermine Real: Ezra Grimm'),
(9346945, 2, 5120, 'Tarnished Undermine Real: Postmaster Malown'),
(9346946, 2, 5120, 'Tarnished Undermine Real: Doctor Theolen Krastinov'),
(9346947, 2, 5120, 'Tarnished Undermine Real: Prince Tortheldrin'),
(9346948, 2, 5120, 'Tarnished Undermine Real: Magister Kalendris'),
(9346949, 2, 5120, 'Tarnished Undermine Real: Illyanna Ravenoak'),
(9346950, 2, 5120, 'Tarnished Undermine Real: Tendris Warpwood'),
(9346951, 2, 5120, 'Tarnished Undermine Real: Zevrim Thornhoof'),
(9346952, 2, 5120, 'Tarnished Undermine Real: Alzzin the Wildshaper'),
(9346953, 2, 5120, 'Tarnished Undermine Real: Immol''thar'),
(9346954, 2, 5120, 'Tarnished Undermine Real: King Gordok'),
(9346955, 2, 5120, 'Tarnished Undermine Real: Rattlegore'),
(9346956, 2, 5120, 'Tarnished Undermine Real: Hydrospawn'),
(9346957, 2, 5120, 'Tarnished Undermine Real: Lethtendris'),
(9346958, 2, 5120, 'Tarnished Undermine Real: Pusillin'),
(9346959, 2, 5120, 'Tarnished Undermine Real: Balzaphon'),
(9346960, 2, 5120, 'Tarnished Undermine Real: Revanchion'),
(9346961, 2, 5120, 'Tarnished Undermine Real: Lord Blackwood');
DELETE s FROM `everlake_forge_stage` s JOIN `quest_template` x ON x.`ID` = s.`ID`;
INSERT INTO `quest_template` (`ID`, `QuestType`, `Flags`, `LogTitle`) SELECT `ID`, `QuestType`, `Flags`, `LogTitle` FROM `everlake_forge_stage`;
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `k2`, `k3`, `k4`, `file`, `note`) SELECT 'quest_template', s.`ID`, 0, 0, 0, '2026_11_27_03_world_everlake_undermine_real_daily.sql', 'Undermine Real daily tracking (forg.gg)' FROM `everlake_forge_stage` s;

-- creature_loot_template: 61 tracking quest rows
DROP TEMPORARY TABLE IF EXISTS `everlake_forge_stage`;
DROP TEMPORARY TABLE IF EXISTS `everlake_forge_stage`;
CREATE TEMPORARY TABLE `everlake_forge_stage` SELECT `Entry`, `ItemType`, `Item`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment` FROM `creature_loot_template` LIMIT 0;
INSERT INTO `everlake_forge_stage` (`Entry`, `ItemType`, `Item`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`) VALUES
(1853, 3, 9346901, 100, 0, 1, 0, 1, 1, 'Undermine Real once a day'),
(8983, 3, 9346902, 100, 0, 1, 0, 1, 1, 'Undermine Real once a day'),
(9017, 3, 9346903, 100, 0, 1, 0, 1, 1, 'Undermine Real once a day'),
(9019, 3, 9346904, 100, 0, 1, 0, 1, 1, 'Undermine Real once a day'),
(9033, 3, 9346905, 100, 0, 1, 0, 1, 1, 'Undermine Real once a day'),
(9156, 3, 9346906, 100, 0, 1, 0, 1, 1, 'Undermine Real once a day'),
(9196, 3, 9346907, 100, 0, 1, 0, 1, 1, 'Undermine Real once a day'),
(9236, 3, 9346908, 100, 0, 1, 0, 1, 1, 'Undermine Real once a day'),
(9237, 3, 9346909, 100, 0, 1, 0, 1, 1, 'Undermine Real once a day'),
(9502, 3, 9346910, 100, 0, 1, 0, 1, 1, 'Undermine Real once a day'),
(9537, 3, 9346911, 100, 0, 1, 0, 1, 1, 'Undermine Real once a day'),
(9568, 3, 9346912, 100, 0, 1, 0, 1, 1, 'Undermine Real once a day'),
(9816, 3, 9346913, 100, 0, 1, 0, 1, 1, 'Undermine Real once a day'),
(9938, 3, 9346914, 100, 0, 1, 0, 1, 1, 'Undermine Real once a day'),
(10220, 3, 9346915, 100, 0, 1, 0, 1, 1, 'Undermine Real once a day'),
(10268, 3, 9346916, 100, 0, 1, 0, 1, 1, 'Undermine Real once a day'),
(10363, 3, 9346917, 100, 0, 1, 0, 1, 1, 'Undermine Real once a day'),
(10429, 3, 9346918, 100, 0, 1, 0, 1, 1, 'Undermine Real once a day'),
(10430, 3, 9346919, 100, 0, 1, 0, 1, 1, 'Undermine Real once a day'),
(10432, 3, 9346920, 100, 0, 1, 0, 1, 1, 'Undermine Real once a day'),
(10433, 3, 9346921, 100, 0, 1, 0, 1, 1, 'Undermine Real once a day'),
(10435, 3, 9346922, 100, 0, 1, 0, 1, 1, 'Undermine Real once a day'),
(10436, 3, 9346923, 100, 0, 1, 0, 1, 1, 'Undermine Real once a day'),
(10437, 3, 9346924, 100, 0, 1, 0, 1, 1, 'Undermine Real once a day'),
(10438, 3, 9346925, 100, 0, 1, 0, 1, 1, 'Undermine Real once a day'),
(10439, 3, 9346926, 100, 0, 1, 0, 1, 1, 'Undermine Real once a day'),
(10440, 3, 9346927, 100, 0, 1, 0, 1, 1, 'Undermine Real once a day'),
(10502, 3, 9346928, 100, 0, 1, 0, 1, 1, 'Undermine Real once a day'),
(10503, 3, 9346929, 100, 0, 1, 0, 1, 1, 'Undermine Real once a day'),
(10504, 3, 9346930, 100, 0, 1, 0, 1, 1, 'Undermine Real once a day'),
(10505, 3, 9346931, 100, 0, 1, 0, 1, 1, 'Undermine Real once a day'),
(10506, 3, 9346932, 100, 0, 1, 0, 1, 1, 'Undermine Real once a day'),
(10507, 3, 9346933, 100, 0, 1, 0, 1, 1, 'Undermine Real once a day'),
(10508, 3, 9346934, 100, 0, 1, 0, 1, 1, 'Undermine Real once a day'),
(10516, 3, 9346935, 100, 0, 1, 0, 1, 1, 'Undermine Real once a day'),
(10584, 3, 9346936, 100, 0, 1, 0, 1, 1, 'Undermine Real once a day'),
(10596, 3, 9346937, 100, 0, 1, 0, 1, 1, 'Undermine Real once a day'),
(10808, 3, 9346938, 100, 0, 1, 0, 1, 1, 'Undermine Real once a day'),
(10811, 3, 9346939, 100, 0, 1, 0, 1, 1, 'Undermine Real once a day'),
(10813, 3, 9346940, 100, 0, 1, 0, 1, 1, 'Undermine Real once a day'),
(10901, 3, 9346941, 100, 0, 1, 0, 1, 1, 'Undermine Real once a day'),
(10997, 3, 9346942, 100, 0, 1, 0, 1, 1, 'Undermine Real once a day'),
(11032, 3, 9346943, 100, 0, 1, 0, 1, 1, 'Undermine Real once a day'),
(11058, 3, 9346944, 100, 0, 1, 0, 1, 1, 'Undermine Real once a day'),
(11143, 3, 9346945, 100, 0, 1, 0, 1, 1, 'Undermine Real once a day'),
(11261, 3, 9346946, 100, 0, 1, 0, 1, 1, 'Undermine Real once a day'),
(11486, 3, 9346947, 100, 0, 1, 0, 1, 1, 'Undermine Real once a day'),
(11487, 3, 9346948, 100, 0, 1, 0, 1, 1, 'Undermine Real once a day'),
(11488, 3, 9346949, 100, 0, 1, 0, 1, 1, 'Undermine Real once a day'),
(11489, 3, 9346950, 100, 0, 1, 0, 1, 1, 'Undermine Real once a day'),
(11490, 3, 9346951, 100, 0, 1, 0, 1, 1, 'Undermine Real once a day'),
(11492, 3, 9346952, 100, 0, 1, 0, 1, 1, 'Undermine Real once a day'),
(11496, 3, 9346953, 100, 0, 1, 0, 1, 1, 'Undermine Real once a day'),
(11501, 3, 9346954, 100, 0, 1, 0, 1, 1, 'Undermine Real once a day'),
(11622, 3, 9346955, 100, 0, 1, 0, 1, 1, 'Undermine Real once a day'),
(13280, 3, 9346956, 100, 0, 1, 0, 1, 1, 'Undermine Real once a day'),
(14327, 3, 9346957, 100, 0, 1, 0, 1, 1, 'Undermine Real once a day'),
(14354, 3, 9346958, 100, 0, 1, 0, 1, 1, 'Undermine Real once a day'),
(14684, 3, 9346959, 100, 0, 1, 0, 1, 1, 'Undermine Real once a day'),
(14690, 3, 9346960, 100, 0, 1, 0, 1, 1, 'Undermine Real once a day'),
(14695, 3, 9346961, 100, 0, 1, 0, 1, 1, 'Undermine Real once a day');
DELETE s FROM `everlake_forge_stage` s JOIN `creature_loot_template` x ON x.`Entry` = s.`Entry` AND x.`ItemType` = s.`ItemType` AND x.`Item` = s.`Item`;
INSERT INTO `creature_loot_template` (`Entry`, `ItemType`, `Item`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`) SELECT `Entry`, `ItemType`, `Item`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment` FROM `everlake_forge_stage`;
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `k2`, `k3`, `k4`, `file`, `note`) SELECT 'creature_loot_template', s.`Entry`, s.`ItemType`, s.`Item`, 0, '2026_11_27_03_world_everlake_undermine_real_daily.sql', 'Undermine Real daily tracking (forg.gg)' FROM `everlake_forge_stage` s;

-- conditions: 61 rows, the coin only while the boss's daily quest is not done
DROP TEMPORARY TABLE IF EXISTS `everlake_forge_stage`;
DROP TEMPORARY TABLE IF EXISTS `everlake_forge_stage`;
CREATE TEMPORARY TABLE `everlake_forge_stage` SELECT `SourceTypeOrReferenceId`, `SourceGroup`, `SourceEntry`, `SourceId`, `ElseGroup`, `ConditionTypeOrReference`, `ConditionTarget`, `ConditionValue1`, `ConditionValue2`, `ConditionValue3`, `ConditionStringValue1`, `NegativeCondition`, `ErrorType`, `ErrorTextId`, `ScriptName`, `Comment` FROM `conditions` LIMIT 0;
INSERT INTO `everlake_forge_stage` (`SourceTypeOrReferenceId`, `SourceGroup`, `SourceEntry`, `SourceId`, `ElseGroup`, `ConditionTypeOrReference`, `ConditionTarget`, `ConditionValue1`, `ConditionValue2`, `ConditionValue3`, `ConditionStringValue1`, `NegativeCondition`, `ErrorType`, `ErrorTextId`, `ScriptName`, `Comment`) VALUES
(1, 1853, 3469, 0, 0, 43, 0, 9346901, 0, 0, '', 1, 0, 0, '', 'Darkmaster Gandling: Undermine Real only if not looted today'),
(1, 8983, 3469, 0, 0, 43, 0, 9346902, 0, 0, '', 1, 0, 0, '', 'Golem Lord Argelmach: Undermine Real only if not looted today'),
(1, 9017, 3469, 0, 0, 43, 0, 9346903, 0, 0, '', 1, 0, 0, '', 'Lord Incendius: Undermine Real only if not looted today'),
(1, 9019, 3469, 0, 0, 43, 0, 9346904, 0, 0, '', 1, 0, 0, '', 'Emperor Dagran Thaurissan: Undermine Real only if not looted today'),
(1, 9033, 3469, 0, 0, 43, 0, 9346905, 0, 0, '', 1, 0, 0, '', 'General Angerforge: Undermine Real only if not looted today'),
(1, 9156, 3469, 0, 0, 43, 0, 9346906, 0, 0, '', 1, 0, 0, '', 'Ambassador Flamelash: Undermine Real only if not looted today'),
(1, 9196, 3469, 0, 0, 43, 0, 9346907, 0, 0, '', 1, 0, 0, '', 'Highlord Omokk: Undermine Real only if not looted today'),
(1, 9236, 3469, 0, 0, 43, 0, 9346908, 0, 0, '', 1, 0, 0, '', 'Shadow Hunter Vosh''gajin: Undermine Real only if not looted today'),
(1, 9237, 3469, 0, 0, 43, 0, 9346909, 0, 0, '', 1, 0, 0, '', 'War Master Voone: Undermine Real only if not looted today'),
(1, 9502, 3469, 0, 0, 43, 0, 9346910, 0, 0, '', 1, 0, 0, '', 'Phalanx: Undermine Real only if not looted today'),
(1, 9537, 3469, 0, 0, 43, 0, 9346911, 0, 0, '', 1, 0, 0, '', 'Hurley Blackbreath: Undermine Real only if not looted today'),
(1, 9568, 3469, 0, 0, 43, 0, 9346912, 0, 0, '', 1, 0, 0, '', 'Overlord Wyrmthalak: Undermine Real only if not looted today'),
(1, 9816, 3469, 0, 0, 43, 0, 9346913, 0, 0, '', 1, 0, 0, '', 'Pyroguard Emberseer: Undermine Real only if not looted today'),
(1, 9938, 3469, 0, 0, 43, 0, 9346914, 0, 0, '', 1, 0, 0, '', 'Magmus: Undermine Real only if not looted today'),
(1, 10220, 3469, 0, 0, 43, 0, 9346915, 0, 0, '', 1, 0, 0, '', 'Halycon: Undermine Real only if not looted today'),
(1, 10268, 3469, 0, 0, 43, 0, 9346916, 0, 0, '', 1, 0, 0, '', 'Gizrul the Slavener: Undermine Real only if not looted today'),
(1, 10363, 3469, 0, 0, 43, 0, 9346917, 0, 0, '', 1, 0, 0, '', 'General Drakkisath: Undermine Real only if not looted today'),
(1, 10429, 3469, 0, 0, 43, 0, 9346918, 0, 0, '', 1, 0, 0, '', 'Warchief Rend Blackhand: Undermine Real only if not looted today'),
(1, 10430, 3469, 0, 0, 43, 0, 9346919, 0, 0, '', 1, 0, 0, '', 'The Beast: Undermine Real only if not looted today'),
(1, 10432, 3469, 0, 0, 43, 0, 9346920, 0, 0, '', 1, 0, 0, '', 'Vectus: Undermine Real only if not looted today'),
(1, 10433, 3469, 0, 0, 43, 0, 9346921, 0, 0, '', 1, 0, 0, '', 'Marduk Blackpool: Undermine Real only if not looted today'),
(1, 10435, 3469, 0, 0, 43, 0, 9346922, 0, 0, '', 1, 0, 0, '', 'Magistrate Barthilas: Undermine Real only if not looted today'),
(1, 10436, 3469, 0, 0, 43, 0, 9346923, 0, 0, '', 1, 0, 0, '', 'Baroness Anastari: Undermine Real only if not looted today'),
(1, 10437, 3469, 0, 0, 43, 0, 9346924, 0, 0, '', 1, 0, 0, '', 'Nerub''enkan: Undermine Real only if not looted today'),
(1, 10438, 3469, 0, 0, 43, 0, 9346925, 0, 0, '', 1, 0, 0, '', 'Maleki the Pallid: Undermine Real only if not looted today'),
(1, 10439, 3469, 0, 0, 43, 0, 9346926, 0, 0, '', 1, 0, 0, '', 'Ramstein the Gorger: Undermine Real only if not looted today'),
(1, 10440, 3469, 0, 0, 43, 0, 9346927, 0, 0, '', 1, 0, 0, '', 'Baron Rivendare: Undermine Real only if not looted today'),
(1, 10502, 3469, 0, 0, 43, 0, 9346928, 0, 0, '', 1, 0, 0, '', 'Lady Illucia Barov: Undermine Real only if not looted today'),
(1, 10503, 3469, 0, 0, 43, 0, 9346929, 0, 0, '', 1, 0, 0, '', 'Jandice Barov: Undermine Real only if not looted today'),
(1, 10504, 3469, 0, 0, 43, 0, 9346930, 0, 0, '', 1, 0, 0, '', 'Lord Alexei Barov: Undermine Real only if not looted today'),
(1, 10505, 3469, 0, 0, 43, 0, 9346931, 0, 0, '', 1, 0, 0, '', 'Instructor Malicia: Undermine Real only if not looted today'),
(1, 10506, 3469, 0, 0, 43, 0, 9346932, 0, 0, '', 1, 0, 0, '', 'Kirtonos the Herald: Undermine Real only if not looted today'),
(1, 10507, 3469, 0, 0, 43, 0, 9346933, 0, 0, '', 1, 0, 0, '', 'The Ravenian: Undermine Real only if not looted today'),
(1, 10508, 3469, 0, 0, 43, 0, 9346934, 0, 0, '', 1, 0, 0, '', 'Ras Frostwhisper: Undermine Real only if not looted today'),
(1, 10516, 3469, 0, 0, 43, 0, 9346935, 0, 0, '', 1, 0, 0, '', 'The Unforgiven: Undermine Real only if not looted today'),
(1, 10584, 3469, 0, 0, 43, 0, 9346936, 0, 0, '', 1, 0, 0, '', 'Urok Doomhowl: Undermine Real only if not looted today'),
(1, 10596, 3469, 0, 0, 43, 0, 9346937, 0, 0, '', 1, 0, 0, '', 'Mother Smolderweb: Undermine Real only if not looted today'),
(1, 10808, 3469, 0, 0, 43, 0, 9346938, 0, 0, '', 1, 0, 0, '', 'Timmy the Cruel: Undermine Real only if not looted today'),
(1, 10811, 3469, 0, 0, 43, 0, 9346939, 0, 0, '', 1, 0, 0, '', 'Archivist Galford: Undermine Real only if not looted today'),
(1, 10813, 3469, 0, 0, 43, 0, 9346940, 0, 0, '', 1, 0, 0, '', 'Balnazzar: Undermine Real only if not looted today'),
(1, 10901, 3469, 0, 0, 43, 0, 9346941, 0, 0, '', 1, 0, 0, '', 'Lorekeeper Polkelt: Undermine Real only if not looted today'),
(1, 10997, 3469, 0, 0, 43, 0, 9346942, 0, 0, '', 1, 0, 0, '', 'Cannon Master Willey: Undermine Real only if not looted today'),
(1, 11032, 3469, 0, 0, 43, 0, 9346943, 0, 0, '', 1, 0, 0, '', 'Malor the Zealous: Undermine Real only if not looted today'),
(1, 11058, 3469, 0, 0, 43, 0, 9346944, 0, 0, '', 1, 0, 0, '', 'Ezra Grimm: Undermine Real only if not looted today'),
(1, 11143, 3469, 0, 0, 43, 0, 9346945, 0, 0, '', 1, 0, 0, '', 'Postmaster Malown: Undermine Real only if not looted today'),
(1, 11261, 3469, 0, 0, 43, 0, 9346946, 0, 0, '', 1, 0, 0, '', 'Doctor Theolen Krastinov: Undermine Real only if not looted today'),
(1, 11486, 3469, 0, 0, 43, 0, 9346947, 0, 0, '', 1, 0, 0, '', 'Prince Tortheldrin: Undermine Real only if not looted today'),
(1, 11487, 3469, 0, 0, 43, 0, 9346948, 0, 0, '', 1, 0, 0, '', 'Magister Kalendris: Undermine Real only if not looted today'),
(1, 11488, 3469, 0, 0, 43, 0, 9346949, 0, 0, '', 1, 0, 0, '', 'Illyanna Ravenoak: Undermine Real only if not looted today'),
(1, 11489, 3469, 0, 0, 43, 0, 9346950, 0, 0, '', 1, 0, 0, '', 'Tendris Warpwood: Undermine Real only if not looted today'),
(1, 11490, 3469, 0, 0, 43, 0, 9346951, 0, 0, '', 1, 0, 0, '', 'Zevrim Thornhoof: Undermine Real only if not looted today'),
(1, 11492, 3469, 0, 0, 43, 0, 9346952, 0, 0, '', 1, 0, 0, '', 'Alzzin the Wildshaper: Undermine Real only if not looted today'),
(1, 11496, 3469, 0, 0, 43, 0, 9346953, 0, 0, '', 1, 0, 0, '', 'Immol''thar: Undermine Real only if not looted today'),
(1, 11501, 3469, 0, 0, 43, 0, 9346954, 0, 0, '', 1, 0, 0, '', 'King Gordok: Undermine Real only if not looted today'),
(1, 11622, 3469, 0, 0, 43, 0, 9346955, 0, 0, '', 1, 0, 0, '', 'Rattlegore: Undermine Real only if not looted today'),
(1, 13280, 3469, 0, 0, 43, 0, 9346956, 0, 0, '', 1, 0, 0, '', 'Hydrospawn: Undermine Real only if not looted today'),
(1, 14327, 3469, 0, 0, 43, 0, 9346957, 0, 0, '', 1, 0, 0, '', 'Lethtendris: Undermine Real only if not looted today'),
(1, 14354, 3469, 0, 0, 43, 0, 9346958, 0, 0, '', 1, 0, 0, '', 'Pusillin: Undermine Real only if not looted today'),
(1, 14684, 3469, 0, 0, 43, 0, 9346959, 0, 0, '', 1, 0, 0, '', 'Balzaphon: Undermine Real only if not looted today'),
(1, 14690, 3469, 0, 0, 43, 0, 9346960, 0, 0, '', 1, 0, 0, '', 'Revanchion: Undermine Real only if not looted today'),
(1, 14695, 3469, 0, 0, 43, 0, 9346961, 0, 0, '', 1, 0, 0, '', 'Lord Blackwood: Undermine Real only if not looted today');
DELETE s FROM `everlake_forge_stage` s JOIN `conditions` x ON x.`SourceTypeOrReferenceId` = s.`SourceTypeOrReferenceId` AND x.`SourceGroup` = s.`SourceGroup`
  AND x.`SourceEntry` = s.`SourceEntry` AND x.`SourceId` = s.`SourceId` AND x.`ElseGroup` = s.`ElseGroup` AND x.`ConditionTypeOrReference` = s.`ConditionTypeOrReference`
  AND x.`ConditionTarget` = s.`ConditionTarget` AND x.`ConditionValue1` = s.`ConditionValue1` AND x.`ConditionValue2` = s.`ConditionValue2`
  AND x.`ConditionValue3` = s.`ConditionValue3` AND x.`ConditionStringValue1` = s.`ConditionStringValue1`;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`, `SourceGroup`, `SourceEntry`, `SourceId`, `ElseGroup`, `ConditionTypeOrReference`, `ConditionTarget`, `ConditionValue1`, `ConditionValue2`, `ConditionValue3`, `ConditionStringValue1`, `NegativeCondition`, `ErrorType`, `ErrorTextId`, `ScriptName`, `Comment`) SELECT `SourceTypeOrReferenceId`, `SourceGroup`, `SourceEntry`, `SourceId`, `ElseGroup`, `ConditionTypeOrReference`, `ConditionTarget`, `ConditionValue1`, `ConditionValue2`, `ConditionValue3`, `ConditionStringValue1`, `NegativeCondition`, `ErrorType`, `ErrorTextId`, `ScriptName`, `Comment` FROM `everlake_forge_stage`;
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `k2`, `k3`, `k4`, `file`, `note`) SELECT 'conditions', s.`SourceTypeOrReferenceId`, s.`SourceGroup`, s.`SourceEntry`, s.`ConditionValue1`, '2026_11_27_03_world_everlake_undermine_real_daily.sql', 'Undermine Real daily tracking (forg.gg)' FROM `everlake_forge_stage` s;

DROP TEMPORARY TABLE IF EXISTS `everlake_forge_stage`;
COMMIT;


-- ===== Everlake 2026_11_27_04_world_everlake_undermine_real_last_bosses.sql =====
-- 2026_11_27_04_world_everlake_undermine_real_last_bosses.sql: the last boss of each level 55+ dungeon gives 3 Tarnished
-- Undermine Reals (currency 3469) instead of 1, as Wowhead's Forever guide has it (forg.gg's Undermine Real guide quotes
-- it). Still once a day per character (2026_11_27_03).
--   Blackrock Depths       Emperor Dagran Thaurissan (9019)
--   Lower Blackrock Spire  Overlord Wyrmthalak (9568)
--   Upper Blackrock Spire  General Drakkisath (10363)
--   Scholomance            Darkmaster Gandling (1853)
--   Stratholme (Live)      Balnazzar (loot 10813, shared with Grand Crusader Dathrohan)
--   Stratholme (Dead)      Baron Rivendare (10440)
--   Dire Maul East         Alzzin the Wildshaper (11492)
--   Dire Maul West         Prince Tortheldrin (11486)
--   Dire Maul North        King Gordok (11501)
-- Running it again changes nothing. Never edit this file once it is deployed: a later fix is a new file.

UPDATE `creature_loot_template` SET `MinCount` = 3, `MaxCount` = 3
 WHERE `ItemType` = 2 AND `Item` = 3469 AND `Entry` IN (9019, 9568, 10363, 1853, 10813, 10440, 11492, 11486, 11501);


-- ===== Everlake 2026_11_27_05_world_everlake_undermine_real_sunken_temple.sql =====
-- 2026_11_27_05_world_everlake_undermine_real_sunken_temple.sql: the Sunken Temple bosses drop the Tarnished Undermine Real (currency 3469) too, as forg.gg's Undermine Real
-- guide lists the dungeon. Same rules as the level 55+ dungeons (2026_11_27_03, 2026_11_27_04): every kill, once a day per
-- character through a hidden daily tracking quest (ids 9346962-9346970), and 3 from the last boss, Shade of Eranikus.
-- Bosses: Atal'alarion, Dreamscythe, Weaver, Avatar of Hakkar, Jammal'an the Prophet, Ogom the Wretched, Morphaz, Hazzas,
-- Shade of Eranikus. The six troll minibosses (Gasher, Loro, Hukku, Zolo, Mijan, Zul'Lor) are left out.
-- Running it again changes nothing: a row is added only where none exists, and each added row is recorded in
-- everlake_import_rows. Never edit this file once it is deployed: a later fix is a new file.

CREATE TEMPORARY TABLE IF NOT EXISTS `everlake_import_rows` (
  `tbl` varchar(64) NOT NULL COMMENT 'world table of the row',
  `k1` bigint NOT NULL COMMENT 'the row''s key, in the table''s primary key order',
  `k2` bigint NOT NULL DEFAULT '0',
  `k3` bigint NOT NULL DEFAULT '0',
  `k4` bigint NOT NULL DEFAULT '0',
  `file` varchar(200) NOT NULL COMMENT 'the update file that added the row',
  `note` varchar(255) NOT NULL DEFAULT '' COMMENT 'the sources that gave it',
  PRIMARY KEY (`tbl`, `k1`, `k2`, `k3`, `k4`),
  KEY `file` (`file`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Rows the Everlake world import added (docs/forever-import.md)';

START TRANSACTION;

-- quest_template: 9 hidden daily tracking quests
DROP TEMPORARY TABLE IF EXISTS `everlake_forge_stage`;
DROP TEMPORARY TABLE IF EXISTS `everlake_forge_stage`;
CREATE TEMPORARY TABLE `everlake_forge_stage` SELECT `ID`, `QuestType`, `Flags`, `LogTitle` FROM `quest_template` LIMIT 0;
INSERT INTO `everlake_forge_stage` (`ID`, `QuestType`, `Flags`, `LogTitle`) VALUES
(9346962, 2, 5120, 'Tarnished Undermine Real: Shade of Eranikus'),
(9346963, 2, 5120, 'Tarnished Undermine Real: Jammal''an the Prophet'),
(9346964, 2, 5120, 'Tarnished Undermine Real: Ogom the Wretched'),
(9346965, 2, 5120, 'Tarnished Undermine Real: Morphaz'),
(9346966, 2, 5120, 'Tarnished Undermine Real: Weaver'),
(9346967, 2, 5120, 'Tarnished Undermine Real: Dreamscythe'),
(9346968, 2, 5120, 'Tarnished Undermine Real: Hazzas'),
(9346969, 2, 5120, 'Tarnished Undermine Real: Avatar of Hakkar'),
(9346970, 2, 5120, 'Tarnished Undermine Real: Atal''alarion');
DELETE s FROM `everlake_forge_stage` s JOIN `quest_template` x ON x.`ID` = s.`ID`;
INSERT INTO `quest_template` (`ID`, `QuestType`, `Flags`, `LogTitle`) SELECT `ID`, `QuestType`, `Flags`, `LogTitle` FROM `everlake_forge_stage`;
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `k2`, `k3`, `k4`, `file`, `note`) SELECT 'quest_template', s.`ID`, 0, 0, 0, '2026_11_27_05_world_everlake_undermine_real_sunken_temple.sql', 'Undermine Real Sunken Temple (forg.gg)' FROM `everlake_forge_stage` s;

-- creature_loot_template: the coin (3 from Shade of Eranikus) and the tracking quest for each boss
DROP TEMPORARY TABLE IF EXISTS `everlake_forge_stage`;
DROP TEMPORARY TABLE IF EXISTS `everlake_forge_stage`;
CREATE TEMPORARY TABLE `everlake_forge_stage` SELECT `Entry`, `ItemType`, `Item`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment` FROM `creature_loot_template` LIMIT 0;
INSERT INTO `everlake_forge_stage` (`Entry`, `ItemType`, `Item`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`) VALUES
(5709, 2, 3469, 100, 0, 1, 0, 3, 3, 'Undermine Real, Sunken Temple (forg.gg)'),
(5709, 3, 9346962, 100, 0, 1, 0, 1, 1, 'Undermine Real once a day'),
(5710, 2, 3469, 100, 0, 1, 0, 1, 1, 'Undermine Real, Sunken Temple (forg.gg)'),
(5710, 3, 9346963, 100, 0, 1, 0, 1, 1, 'Undermine Real once a day'),
(5711, 2, 3469, 100, 0, 1, 0, 1, 1, 'Undermine Real, Sunken Temple (forg.gg)'),
(5711, 3, 9346964, 100, 0, 1, 0, 1, 1, 'Undermine Real once a day'),
(5719, 2, 3469, 100, 0, 1, 0, 1, 1, 'Undermine Real, Sunken Temple (forg.gg)'),
(5719, 3, 9346965, 100, 0, 1, 0, 1, 1, 'Undermine Real once a day'),
(5720, 2, 3469, 100, 0, 1, 0, 1, 1, 'Undermine Real, Sunken Temple (forg.gg)'),
(5720, 3, 9346966, 100, 0, 1, 0, 1, 1, 'Undermine Real once a day'),
(5721, 2, 3469, 100, 0, 1, 0, 1, 1, 'Undermine Real, Sunken Temple (forg.gg)'),
(5721, 3, 9346967, 100, 0, 1, 0, 1, 1, 'Undermine Real once a day'),
(5722, 2, 3469, 100, 0, 1, 0, 1, 1, 'Undermine Real, Sunken Temple (forg.gg)'),
(5722, 3, 9346968, 100, 0, 1, 0, 1, 1, 'Undermine Real once a day'),
(8443, 2, 3469, 100, 0, 1, 0, 1, 1, 'Undermine Real, Sunken Temple (forg.gg)'),
(8443, 3, 9346969, 100, 0, 1, 0, 1, 1, 'Undermine Real once a day'),
(8580, 2, 3469, 100, 0, 1, 0, 1, 1, 'Undermine Real, Sunken Temple (forg.gg)'),
(8580, 3, 9346970, 100, 0, 1, 0, 1, 1, 'Undermine Real once a day');
DELETE s FROM `everlake_forge_stage` s JOIN `creature_loot_template` x ON x.`Entry` = s.`Entry` AND x.`ItemType` = s.`ItemType` AND x.`Item` = s.`Item`;
INSERT INTO `creature_loot_template` (`Entry`, `ItemType`, `Item`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`) SELECT `Entry`, `ItemType`, `Item`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment` FROM `everlake_forge_stage`;
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `k2`, `k3`, `k4`, `file`, `note`) SELECT 'creature_loot_template', s.`Entry`, s.`ItemType`, s.`Item`, 0, '2026_11_27_05_world_everlake_undermine_real_sunken_temple.sql', 'Undermine Real Sunken Temple (forg.gg)' FROM `everlake_forge_stage` s;

-- conditions: the coin only while the boss's daily quest is not done
DROP TEMPORARY TABLE IF EXISTS `everlake_forge_stage`;
DROP TEMPORARY TABLE IF EXISTS `everlake_forge_stage`;
CREATE TEMPORARY TABLE `everlake_forge_stage` SELECT `SourceTypeOrReferenceId`, `SourceGroup`, `SourceEntry`, `SourceId`, `ElseGroup`, `ConditionTypeOrReference`, `ConditionTarget`, `ConditionValue1`, `ConditionValue2`, `ConditionValue3`, `ConditionStringValue1`, `NegativeCondition`, `ErrorType`, `ErrorTextId`, `ScriptName`, `Comment` FROM `conditions` LIMIT 0;
INSERT INTO `everlake_forge_stage` (`SourceTypeOrReferenceId`, `SourceGroup`, `SourceEntry`, `SourceId`, `ElseGroup`, `ConditionTypeOrReference`, `ConditionTarget`, `ConditionValue1`, `ConditionValue2`, `ConditionValue3`, `ConditionStringValue1`, `NegativeCondition`, `ErrorType`, `ErrorTextId`, `ScriptName`, `Comment`) VALUES
(1, 5709, 3469, 0, 0, 43, 0, 9346962, 0, 0, '', 1, 0, 0, '', 'Shade of Eranikus: Undermine Real only if not looted today'),
(1, 5710, 3469, 0, 0, 43, 0, 9346963, 0, 0, '', 1, 0, 0, '', 'Jammal''an the Prophet: Undermine Real only if not looted today'),
(1, 5711, 3469, 0, 0, 43, 0, 9346964, 0, 0, '', 1, 0, 0, '', 'Ogom the Wretched: Undermine Real only if not looted today'),
(1, 5719, 3469, 0, 0, 43, 0, 9346965, 0, 0, '', 1, 0, 0, '', 'Morphaz: Undermine Real only if not looted today'),
(1, 5720, 3469, 0, 0, 43, 0, 9346966, 0, 0, '', 1, 0, 0, '', 'Weaver: Undermine Real only if not looted today'),
(1, 5721, 3469, 0, 0, 43, 0, 9346967, 0, 0, '', 1, 0, 0, '', 'Dreamscythe: Undermine Real only if not looted today'),
(1, 5722, 3469, 0, 0, 43, 0, 9346968, 0, 0, '', 1, 0, 0, '', 'Hazzas: Undermine Real only if not looted today'),
(1, 8443, 3469, 0, 0, 43, 0, 9346969, 0, 0, '', 1, 0, 0, '', 'Avatar of Hakkar: Undermine Real only if not looted today'),
(1, 8580, 3469, 0, 0, 43, 0, 9346970, 0, 0, '', 1, 0, 0, '', 'Atal''alarion: Undermine Real only if not looted today');
DELETE s FROM `everlake_forge_stage` s JOIN `conditions` x ON x.`SourceTypeOrReferenceId` = s.`SourceTypeOrReferenceId` AND x.`SourceGroup` = s.`SourceGroup` AND x.`SourceEntry` = s.`SourceEntry` AND x.`SourceId` = s.`SourceId` AND x.`ElseGroup` = s.`ElseGroup` AND x.`ConditionTypeOrReference` = s.`ConditionTypeOrReference` AND x.`ConditionTarget` = s.`ConditionTarget` AND x.`ConditionValue1` = s.`ConditionValue1` AND x.`ConditionValue2` = s.`ConditionValue2` AND x.`ConditionValue3` = s.`ConditionValue3` AND x.`ConditionStringValue1` = s.`ConditionStringValue1`;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`, `SourceGroup`, `SourceEntry`, `SourceId`, `ElseGroup`, `ConditionTypeOrReference`, `ConditionTarget`, `ConditionValue1`, `ConditionValue2`, `ConditionValue3`, `ConditionStringValue1`, `NegativeCondition`, `ErrorType`, `ErrorTextId`, `ScriptName`, `Comment`) SELECT `SourceTypeOrReferenceId`, `SourceGroup`, `SourceEntry`, `SourceId`, `ElseGroup`, `ConditionTypeOrReference`, `ConditionTarget`, `ConditionValue1`, `ConditionValue2`, `ConditionValue3`, `ConditionStringValue1`, `NegativeCondition`, `ErrorType`, `ErrorTextId`, `ScriptName`, `Comment` FROM `everlake_forge_stage`;
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `k2`, `k3`, `k4`, `file`, `note`) SELECT 'conditions', s.`SourceTypeOrReferenceId`, s.`SourceGroup`, s.`SourceEntry`, s.`ConditionValue1`, '2026_11_27_05_world_everlake_undermine_real_sunken_temple.sql', 'Undermine Real Sunken Temple (forg.gg)' FROM `everlake_forge_stage` s;
DROP TEMPORARY TABLE IF EXISTS `everlake_forge_stage`;
COMMIT;


-- ===== Everlake 2026_11_27_06_world_everlake_undermine_real_sunken_temple_trolls.sql =====
-- 2026_11_27_06_world_everlake_undermine_real_sunken_temple_trolls.sql: the six troll minibosses of the Sunken Temple (Zolo, Gasher, Loro, Hukku, Zul'Lor, Mijan) drop the
-- Tarnished Undermine Real (currency 3469) too, like the dungeon's bosses (2026_11_27_05): every kill, once a day per
-- character through a hidden daily tracking quest (ids 9346971-9346976), 1 each.
-- Running it again changes nothing: a row is added only where none exists, and each added row is recorded in
-- everlake_import_rows. Never edit this file once it is deployed: a later fix is a new file.

CREATE TEMPORARY TABLE IF NOT EXISTS `everlake_import_rows` (
  `tbl` varchar(64) NOT NULL COMMENT 'world table of the row',
  `k1` bigint NOT NULL COMMENT 'the row''s key, in the table''s primary key order',
  `k2` bigint NOT NULL DEFAULT '0',
  `k3` bigint NOT NULL DEFAULT '0',
  `k4` bigint NOT NULL DEFAULT '0',
  `file` varchar(200) NOT NULL COMMENT 'the update file that added the row',
  `note` varchar(255) NOT NULL DEFAULT '' COMMENT 'the sources that gave it',
  PRIMARY KEY (`tbl`, `k1`, `k2`, `k3`, `k4`),
  KEY `file` (`file`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Rows the Everlake world import added (docs/forever-import.md)';

START TRANSACTION;

-- quest_template: 6 hidden daily tracking quests
DROP TEMPORARY TABLE IF EXISTS `everlake_forge_stage`;
DROP TEMPORARY TABLE IF EXISTS `everlake_forge_stage`;
CREATE TEMPORARY TABLE `everlake_forge_stage` SELECT `ID`, `QuestType`, `Flags`, `LogTitle` FROM `quest_template` LIMIT 0;
INSERT INTO `everlake_forge_stage` (`ID`, `QuestType`, `Flags`, `LogTitle`) VALUES
(9346971, 2, 5120, 'Tarnished Undermine Real: Zolo'),
(9346972, 2, 5120, 'Tarnished Undermine Real: Gasher'),
(9346973, 2, 5120, 'Tarnished Undermine Real: Loro'),
(9346974, 2, 5120, 'Tarnished Undermine Real: Hukku'),
(9346975, 2, 5120, 'Tarnished Undermine Real: Zul''Lor'),
(9346976, 2, 5120, 'Tarnished Undermine Real: Mijan');
DELETE s FROM `everlake_forge_stage` s JOIN `quest_template` x ON x.`ID` = s.`ID`;
INSERT INTO `quest_template` (`ID`, `QuestType`, `Flags`, `LogTitle`) SELECT `ID`, `QuestType`, `Flags`, `LogTitle` FROM `everlake_forge_stage`;
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `k2`, `k3`, `k4`, `file`, `note`) SELECT 'quest_template', s.`ID`, 0, 0, 0, '2026_11_27_06_world_everlake_undermine_real_sunken_temple_trolls.sql', 'Undermine Real Sunken Temple minibosses (forg.gg)' FROM `everlake_forge_stage` s;

-- creature_loot_template: the coin and the tracking quest for each boss
DROP TEMPORARY TABLE IF EXISTS `everlake_forge_stage`;
DROP TEMPORARY TABLE IF EXISTS `everlake_forge_stage`;
CREATE TEMPORARY TABLE `everlake_forge_stage` SELECT `Entry`, `ItemType`, `Item`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment` FROM `creature_loot_template` LIMIT 0;
INSERT INTO `everlake_forge_stage` (`Entry`, `ItemType`, `Item`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`) VALUES
(5712, 2, 3469, 100, 0, 1, 0, 1, 1, 'Undermine Real, Sunken Temple miniboss (forg.gg)'),
(5712, 3, 9346971, 100, 0, 1, 0, 1, 1, 'Undermine Real once a day'),
(5713, 2, 3469, 100, 0, 1, 0, 1, 1, 'Undermine Real, Sunken Temple miniboss (forg.gg)'),
(5713, 3, 9346972, 100, 0, 1, 0, 1, 1, 'Undermine Real once a day'),
(5714, 2, 3469, 100, 0, 1, 0, 1, 1, 'Undermine Real, Sunken Temple miniboss (forg.gg)'),
(5714, 3, 9346973, 100, 0, 1, 0, 1, 1, 'Undermine Real once a day'),
(5715, 2, 3469, 100, 0, 1, 0, 1, 1, 'Undermine Real, Sunken Temple miniboss (forg.gg)'),
(5715, 3, 9346974, 100, 0, 1, 0, 1, 1, 'Undermine Real once a day'),
(5716, 2, 3469, 100, 0, 1, 0, 1, 1, 'Undermine Real, Sunken Temple miniboss (forg.gg)'),
(5716, 3, 9346975, 100, 0, 1, 0, 1, 1, 'Undermine Real once a day'),
(5717, 2, 3469, 100, 0, 1, 0, 1, 1, 'Undermine Real, Sunken Temple miniboss (forg.gg)'),
(5717, 3, 9346976, 100, 0, 1, 0, 1, 1, 'Undermine Real once a day');
DELETE s FROM `everlake_forge_stage` s JOIN `creature_loot_template` x ON x.`Entry` = s.`Entry` AND x.`ItemType` = s.`ItemType` AND x.`Item` = s.`Item`;
INSERT INTO `creature_loot_template` (`Entry`, `ItemType`, `Item`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`) SELECT `Entry`, `ItemType`, `Item`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment` FROM `everlake_forge_stage`;
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `k2`, `k3`, `k4`, `file`, `note`) SELECT 'creature_loot_template', s.`Entry`, s.`ItemType`, s.`Item`, 0, '2026_11_27_06_world_everlake_undermine_real_sunken_temple_trolls.sql', 'Undermine Real Sunken Temple minibosses (forg.gg)' FROM `everlake_forge_stage` s;

-- conditions: the coin only while the boss's daily quest is not done
DROP TEMPORARY TABLE IF EXISTS `everlake_forge_stage`;
DROP TEMPORARY TABLE IF EXISTS `everlake_forge_stage`;
CREATE TEMPORARY TABLE `everlake_forge_stage` SELECT `SourceTypeOrReferenceId`, `SourceGroup`, `SourceEntry`, `SourceId`, `ElseGroup`, `ConditionTypeOrReference`, `ConditionTarget`, `ConditionValue1`, `ConditionValue2`, `ConditionValue3`, `ConditionStringValue1`, `NegativeCondition`, `ErrorType`, `ErrorTextId`, `ScriptName`, `Comment` FROM `conditions` LIMIT 0;
INSERT INTO `everlake_forge_stage` (`SourceTypeOrReferenceId`, `SourceGroup`, `SourceEntry`, `SourceId`, `ElseGroup`, `ConditionTypeOrReference`, `ConditionTarget`, `ConditionValue1`, `ConditionValue2`, `ConditionValue3`, `ConditionStringValue1`, `NegativeCondition`, `ErrorType`, `ErrorTextId`, `ScriptName`, `Comment`) VALUES
(1, 5712, 3469, 0, 0, 43, 0, 9346971, 0, 0, '', 1, 0, 0, '', 'Zolo: Undermine Real only if not looted today'),
(1, 5713, 3469, 0, 0, 43, 0, 9346972, 0, 0, '', 1, 0, 0, '', 'Gasher: Undermine Real only if not looted today'),
(1, 5714, 3469, 0, 0, 43, 0, 9346973, 0, 0, '', 1, 0, 0, '', 'Loro: Undermine Real only if not looted today'),
(1, 5715, 3469, 0, 0, 43, 0, 9346974, 0, 0, '', 1, 0, 0, '', 'Hukku: Undermine Real only if not looted today'),
(1, 5716, 3469, 0, 0, 43, 0, 9346975, 0, 0, '', 1, 0, 0, '', 'Zul''Lor: Undermine Real only if not looted today'),
(1, 5717, 3469, 0, 0, 43, 0, 9346976, 0, 0, '', 1, 0, 0, '', 'Mijan: Undermine Real only if not looted today');
DELETE s FROM `everlake_forge_stage` s JOIN `conditions` x ON x.`SourceTypeOrReferenceId` = s.`SourceTypeOrReferenceId` AND x.`SourceGroup` = s.`SourceGroup` AND x.`SourceEntry` = s.`SourceEntry` AND x.`SourceId` = s.`SourceId` AND x.`ElseGroup` = s.`ElseGroup` AND x.`ConditionTypeOrReference` = s.`ConditionTypeOrReference` AND x.`ConditionTarget` = s.`ConditionTarget` AND x.`ConditionValue1` = s.`ConditionValue1` AND x.`ConditionValue2` = s.`ConditionValue2` AND x.`ConditionValue3` = s.`ConditionValue3` AND x.`ConditionStringValue1` = s.`ConditionStringValue1`;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`, `SourceGroup`, `SourceEntry`, `SourceId`, `ElseGroup`, `ConditionTypeOrReference`, `ConditionTarget`, `ConditionValue1`, `ConditionValue2`, `ConditionValue3`, `ConditionStringValue1`, `NegativeCondition`, `ErrorType`, `ErrorTextId`, `ScriptName`, `Comment`) SELECT `SourceTypeOrReferenceId`, `SourceGroup`, `SourceEntry`, `SourceId`, `ElseGroup`, `ConditionTypeOrReference`, `ConditionTarget`, `ConditionValue1`, `ConditionValue2`, `ConditionValue3`, `ConditionStringValue1`, `NegativeCondition`, `ErrorType`, `ErrorTextId`, `ScriptName`, `Comment` FROM `everlake_forge_stage`;
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `k2`, `k3`, `k4`, `file`, `note`) SELECT 'conditions', s.`SourceTypeOrReferenceId`, s.`SourceGroup`, s.`SourceEntry`, s.`ConditionValue1`, '2026_11_27_06_world_everlake_undermine_real_sunken_temple_trolls.sql', 'Undermine Real Sunken Temple minibosses (forg.gg)' FROM `everlake_forge_stage` s;
DROP TEMPORARY TABLE IF EXISTS `everlake_forge_stage`;
COMMIT;


-- ===== Everlake 2026_11_27_07_world_everlake_undermine_real_blackmaw_shapers.sql =====
-- 2026_11_27_07_world_everlake_undermine_real_blackmaw_shapers.sql: the bosses of Blackmaw Hold (map 2974) and The Shaper's Terrace (map 3001) drop the Tarnished
-- Undermine Real (currency 3469), as forg.gg's Undermine Real guide lists both dungeons. Same rules as the other dungeons
-- (2026_11_27_03, 2026_11_27_04): every kill, once a day per character through a hidden daily tracking quest (ids
-- 9346977-9346994), and 3 from each dungeon's last boss (and King Op and Direhorn Matriarch).
--   Blackmaw Hold: Withermaw, Impaan the Imprisoner, Elder Shaman Bloodmane, Bonesnout the Unbroken, Varrox Bleakhoof,
--     Blackmaw Behemoth, Unbound Spirit (last: highest DungeonEncounter OrderIndex, 6000).
--   The Shaper's Terrace: Titanosaur, Ravasaur Hunters (on Tor'Rel 261811, who carries the encounter's loot), Thunderhoof,
--     Venomridge, Direhorn Matriarch, Cinder, King Op, Snowtalon, Bolt, Nanaya, Vitrix (last). King Op and Direhorn Matriarch give 3 as well.
-- Bosses from the tracker's encounter list (DungeonEncounter.db2, enUS client).
-- Running it again changes nothing: a row is added only where none exists, and each added row is recorded in
-- everlake_import_rows. Never edit this file once it is deployed: a later fix is a new file.

CREATE TEMPORARY TABLE IF NOT EXISTS `everlake_import_rows` (
  `tbl` varchar(64) NOT NULL COMMENT 'world table of the row',
  `k1` bigint NOT NULL COMMENT 'the row''s key, in the table''s primary key order',
  `k2` bigint NOT NULL DEFAULT '0',
  `k3` bigint NOT NULL DEFAULT '0',
  `k4` bigint NOT NULL DEFAULT '0',
  `file` varchar(200) NOT NULL COMMENT 'the update file that added the row',
  `note` varchar(255) NOT NULL DEFAULT '' COMMENT 'the sources that gave it',
  PRIMARY KEY (`tbl`, `k1`, `k2`, `k3`, `k4`),
  KEY `file` (`file`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Rows the Everlake world import added (docs/forever-import.md)';

START TRANSACTION;

-- quest_template: 18 hidden daily tracking quests
DROP TEMPORARY TABLE IF EXISTS `everlake_forge_stage`;
DROP TEMPORARY TABLE IF EXISTS `everlake_forge_stage`;
CREATE TEMPORARY TABLE `everlake_forge_stage` SELECT `ID`, `QuestType`, `Flags`, `LogTitle` FROM `quest_template` LIMIT 0;
INSERT INTO `everlake_forge_stage` (`ID`, `QuestType`, `Flags`, `LogTitle`) VALUES
(9346977, 2, 5120, 'Tarnished Undermine Real: Withermaw'),
(9346978, 2, 5120, 'Tarnished Undermine Real: Impaan the Imprisoner'),
(9346979, 2, 5120, 'Tarnished Undermine Real: Elder Shaman Bloodmane'),
(9346980, 2, 5120, 'Tarnished Undermine Real: Bonesnout the Unbroken'),
(9346981, 2, 5120, 'Tarnished Undermine Real: Varrox Bleakhoof'),
(9346982, 2, 5120, 'Tarnished Undermine Real: Blackmaw Behemoth'),
(9346983, 2, 5120, 'Tarnished Undermine Real: Unbound Spirit'),
(9346984, 2, 5120, 'Tarnished Undermine Real: Titanosaur'),
(9346985, 2, 5120, 'Tarnished Undermine Real: Tor''Rel'),
(9346986, 2, 5120, 'Tarnished Undermine Real: Thunderhoof'),
(9346987, 2, 5120, 'Tarnished Undermine Real: Venomridge'),
(9346988, 2, 5120, 'Tarnished Undermine Real: Direhorn Matriarch'),
(9346989, 2, 5120, 'Tarnished Undermine Real: Cinder'),
(9346990, 2, 5120, 'Tarnished Undermine Real: King Op'),
(9346991, 2, 5120, 'Tarnished Undermine Real: Snowtalon'),
(9346992, 2, 5120, 'Tarnished Undermine Real: Bolt'),
(9346993, 2, 5120, 'Tarnished Undermine Real: Vitrix'),
(9346994, 2, 5120, 'Tarnished Undermine Real: Nanaya');
DELETE s FROM `everlake_forge_stage` s JOIN `quest_template` x ON x.`ID` = s.`ID`;
INSERT INTO `quest_template` (`ID`, `QuestType`, `Flags`, `LogTitle`) SELECT `ID`, `QuestType`, `Flags`, `LogTitle` FROM `everlake_forge_stage`;
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `k2`, `k3`, `k4`, `file`, `note`) SELECT 'quest_template', s.`ID`, 0, 0, 0, '2026_11_27_07_world_everlake_undermine_real_blackmaw_shapers.sql', 'Undermine Real Blackmaw Hold + Shaper''s Terrace (forg.gg)' FROM `everlake_forge_stage` s;

-- creature_loot_template: the coin (3 from each last boss) and the tracking quest for each boss
DROP TEMPORARY TABLE IF EXISTS `everlake_forge_stage`;
DROP TEMPORARY TABLE IF EXISTS `everlake_forge_stage`;
CREATE TEMPORARY TABLE `everlake_forge_stage` SELECT `Entry`, `ItemType`, `Item`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment` FROM `creature_loot_template` LIMIT 0;
INSERT INTO `everlake_forge_stage` (`Entry`, `ItemType`, `Item`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`) VALUES
(247195, 2, 3469, 100, 0, 1, 0, 1, 1, 'Undermine Real (forg.gg)'),
(247195, 3, 9346977, 100, 0, 1, 0, 1, 1, 'Undermine Real once a day'),
(247206, 2, 3469, 100, 0, 1, 0, 1, 1, 'Undermine Real (forg.gg)'),
(247206, 3, 9346978, 100, 0, 1, 0, 1, 1, 'Undermine Real once a day'),
(247209, 2, 3469, 100, 0, 1, 0, 1, 1, 'Undermine Real (forg.gg)'),
(247209, 3, 9346979, 100, 0, 1, 0, 1, 1, 'Undermine Real once a day'),
(247198, 2, 3469, 100, 0, 1, 0, 1, 1, 'Undermine Real (forg.gg)'),
(247198, 3, 9346980, 100, 0, 1, 0, 1, 1, 'Undermine Real once a day'),
(247234, 2, 3469, 100, 0, 1, 0, 1, 1, 'Undermine Real (forg.gg)'),
(247234, 3, 9346981, 100, 0, 1, 0, 1, 1, 'Undermine Real once a day'),
(247207, 2, 3469, 100, 0, 1, 0, 1, 1, 'Undermine Real (forg.gg)'),
(247207, 3, 9346982, 100, 0, 1, 0, 1, 1, 'Undermine Real once a day'),
(247231, 2, 3469, 100, 0, 1, 0, 3, 3, 'Undermine Real (forg.gg)'),
(247231, 3, 9346983, 100, 0, 1, 0, 1, 1, 'Undermine Real once a day'),
(253201, 2, 3469, 100, 0, 1, 0, 1, 1, 'Undermine Real (forg.gg)'),
(253201, 3, 9346984, 100, 0, 1, 0, 1, 1, 'Undermine Real once a day'),
(261811, 2, 3469, 100, 0, 1, 0, 1, 1, 'Undermine Real (forg.gg)'),
(261811, 3, 9346985, 100, 0, 1, 0, 1, 1, 'Undermine Real once a day'),
(261812, 2, 3469, 100, 0, 1, 0, 1, 1, 'Undermine Real (forg.gg)'),
(261812, 3, 9346986, 100, 0, 1, 0, 1, 1, 'Undermine Real once a day'),
(261813, 2, 3469, 100, 0, 1, 0, 1, 1, 'Undermine Real (forg.gg)'),
(261813, 3, 9346987, 100, 0, 1, 0, 1, 1, 'Undermine Real once a day'),
(262127, 2, 3469, 100, 0, 1, 0, 3, 3, 'Undermine Real (forg.gg)'),
(262127, 3, 9346988, 100, 0, 1, 0, 1, 1, 'Undermine Real once a day'),
(261974, 2, 3469, 100, 0, 1, 0, 1, 1, 'Undermine Real (forg.gg)'),
(261974, 3, 9346989, 100, 0, 1, 0, 1, 1, 'Undermine Real once a day'),
(261993, 2, 3469, 100, 0, 1, 0, 3, 3, 'Undermine Real (forg.gg)'),
(261993, 3, 9346990, 100, 0, 1, 0, 1, 1, 'Undermine Real once a day'),
(262297, 2, 3469, 100, 0, 1, 0, 1, 1, 'Undermine Real (forg.gg)'),
(262297, 3, 9346991, 100, 0, 1, 0, 1, 1, 'Undermine Real once a day'),
(262081, 2, 3469, 100, 0, 1, 0, 1, 1, 'Undermine Real (forg.gg)'),
(262081, 3, 9346992, 100, 0, 1, 0, 1, 1, 'Undermine Real once a day'),
(272561, 2, 3469, 100, 0, 1, 0, 3, 3, 'Undermine Real (forg.gg)'),
(272561, 3, 9346993, 100, 0, 1, 0, 1, 1, 'Undermine Real once a day'),
(261809, 2, 3469, 100, 0, 1, 0, 1, 1, 'Undermine Real (forg.gg)'),
(261809, 3, 9346994, 100, 0, 1, 0, 1, 1, 'Undermine Real once a day');
DELETE s FROM `everlake_forge_stage` s JOIN `creature_loot_template` x ON x.`Entry` = s.`Entry` AND x.`ItemType` = s.`ItemType` AND x.`Item` = s.`Item`;
INSERT INTO `creature_loot_template` (`Entry`, `ItemType`, `Item`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`) SELECT `Entry`, `ItemType`, `Item`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment` FROM `everlake_forge_stage`;
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `k2`, `k3`, `k4`, `file`, `note`) SELECT 'creature_loot_template', s.`Entry`, s.`ItemType`, s.`Item`, 0, '2026_11_27_07_world_everlake_undermine_real_blackmaw_shapers.sql', 'Undermine Real Blackmaw Hold + Shaper''s Terrace (forg.gg)' FROM `everlake_forge_stage` s;

-- conditions: the coin only while the boss's daily quest is not done
DROP TEMPORARY TABLE IF EXISTS `everlake_forge_stage`;
DROP TEMPORARY TABLE IF EXISTS `everlake_forge_stage`;
CREATE TEMPORARY TABLE `everlake_forge_stage` SELECT `SourceTypeOrReferenceId`, `SourceGroup`, `SourceEntry`, `SourceId`, `ElseGroup`, `ConditionTypeOrReference`, `ConditionTarget`, `ConditionValue1`, `ConditionValue2`, `ConditionValue3`, `ConditionStringValue1`, `NegativeCondition`, `ErrorType`, `ErrorTextId`, `ScriptName`, `Comment` FROM `conditions` LIMIT 0;
INSERT INTO `everlake_forge_stage` (`SourceTypeOrReferenceId`, `SourceGroup`, `SourceEntry`, `SourceId`, `ElseGroup`, `ConditionTypeOrReference`, `ConditionTarget`, `ConditionValue1`, `ConditionValue2`, `ConditionValue3`, `ConditionStringValue1`, `NegativeCondition`, `ErrorType`, `ErrorTextId`, `ScriptName`, `Comment`) VALUES
(1, 247195, 3469, 0, 0, 43, 0, 9346977, 0, 0, '', 1, 0, 0, '', 'Withermaw: Undermine Real only if not looted today'),
(1, 247206, 3469, 0, 0, 43, 0, 9346978, 0, 0, '', 1, 0, 0, '', 'Impaan the Imprisoner: Undermine Real only if not looted today'),
(1, 247209, 3469, 0, 0, 43, 0, 9346979, 0, 0, '', 1, 0, 0, '', 'Elder Shaman Bloodmane: Undermine Real only if not looted today'),
(1, 247198, 3469, 0, 0, 43, 0, 9346980, 0, 0, '', 1, 0, 0, '', 'Bonesnout the Unbroken: Undermine Real only if not looted today'),
(1, 247234, 3469, 0, 0, 43, 0, 9346981, 0, 0, '', 1, 0, 0, '', 'Varrox Bleakhoof: Undermine Real only if not looted today'),
(1, 247207, 3469, 0, 0, 43, 0, 9346982, 0, 0, '', 1, 0, 0, '', 'Blackmaw Behemoth: Undermine Real only if not looted today'),
(1, 247231, 3469, 0, 0, 43, 0, 9346983, 0, 0, '', 1, 0, 0, '', 'Unbound Spirit: Undermine Real only if not looted today'),
(1, 253201, 3469, 0, 0, 43, 0, 9346984, 0, 0, '', 1, 0, 0, '', 'Titanosaur: Undermine Real only if not looted today'),
(1, 261811, 3469, 0, 0, 43, 0, 9346985, 0, 0, '', 1, 0, 0, '', 'Tor''Rel: Undermine Real only if not looted today'),
(1, 261812, 3469, 0, 0, 43, 0, 9346986, 0, 0, '', 1, 0, 0, '', 'Thunderhoof: Undermine Real only if not looted today'),
(1, 261813, 3469, 0, 0, 43, 0, 9346987, 0, 0, '', 1, 0, 0, '', 'Venomridge: Undermine Real only if not looted today'),
(1, 262127, 3469, 0, 0, 43, 0, 9346988, 0, 0, '', 1, 0, 0, '', 'Direhorn Matriarch: Undermine Real only if not looted today'),
(1, 261974, 3469, 0, 0, 43, 0, 9346989, 0, 0, '', 1, 0, 0, '', 'Cinder: Undermine Real only if not looted today'),
(1, 261993, 3469, 0, 0, 43, 0, 9346990, 0, 0, '', 1, 0, 0, '', 'King Op: Undermine Real only if not looted today'),
(1, 262297, 3469, 0, 0, 43, 0, 9346991, 0, 0, '', 1, 0, 0, '', 'Snowtalon: Undermine Real only if not looted today'),
(1, 262081, 3469, 0, 0, 43, 0, 9346992, 0, 0, '', 1, 0, 0, '', 'Bolt: Undermine Real only if not looted today'),
(1, 272561, 3469, 0, 0, 43, 0, 9346993, 0, 0, '', 1, 0, 0, '', 'Vitrix: Undermine Real only if not looted today'),
(1, 261809, 3469, 0, 0, 43, 0, 9346994, 0, 0, '', 1, 0, 0, '', 'Nanaya: Undermine Real only if not looted today');
DELETE s FROM `everlake_forge_stage` s JOIN `conditions` x ON x.`SourceTypeOrReferenceId` = s.`SourceTypeOrReferenceId` AND x.`SourceGroup` = s.`SourceGroup` AND x.`SourceEntry` = s.`SourceEntry` AND x.`SourceId` = s.`SourceId` AND x.`ElseGroup` = s.`ElseGroup` AND x.`ConditionTypeOrReference` = s.`ConditionTypeOrReference` AND x.`ConditionTarget` = s.`ConditionTarget` AND x.`ConditionValue1` = s.`ConditionValue1` AND x.`ConditionValue2` = s.`ConditionValue2` AND x.`ConditionValue3` = s.`ConditionValue3` AND x.`ConditionStringValue1` = s.`ConditionStringValue1`;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`, `SourceGroup`, `SourceEntry`, `SourceId`, `ElseGroup`, `ConditionTypeOrReference`, `ConditionTarget`, `ConditionValue1`, `ConditionValue2`, `ConditionValue3`, `ConditionStringValue1`, `NegativeCondition`, `ErrorType`, `ErrorTextId`, `ScriptName`, `Comment`) SELECT `SourceTypeOrReferenceId`, `SourceGroup`, `SourceEntry`, `SourceId`, `ElseGroup`, `ConditionTypeOrReference`, `ConditionTarget`, `ConditionValue1`, `ConditionValue2`, `ConditionValue3`, `ConditionStringValue1`, `NegativeCondition`, `ErrorType`, `ErrorTextId`, `ScriptName`, `Comment` FROM `everlake_forge_stage`;
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `k2`, `k3`, `k4`, `file`, `note`) SELECT 'conditions', s.`SourceTypeOrReferenceId`, s.`SourceGroup`, s.`SourceEntry`, s.`ConditionValue1`, '2026_11_27_07_world_everlake_undermine_real_blackmaw_shapers.sql', 'Undermine Real Blackmaw Hold + Shaper''s Terrace (forg.gg)' FROM `everlake_forge_stage` s;
DROP TEMPORARY TABLE IF EXISTS `everlake_forge_stage`;
COMMIT;


-- ===== Everlake 2026_11_27_40_world_everlake_writs_commerce_fixes.sql =====
-- Craftsman's Writs and the Commerce Authority / Supply & Logistics camps: gaps found against live.
-- 2026_11_27_40_world_everlake_writs_commerce_fixes.sql: written by hand.
--
-- Checked on 2026-11-27 against Wowhead's Forever guides "Craftsman's Writs: Recipes, Rewards & Routes" and
-- "Azeroth Commerce Authority Guide" (both updated 2026-11-26) and their player comments, and the client's
-- ItemSparse / ItemExtendedCost tables. What this file changes:
--
-- 1. Writ kept on accept. 17 Artisan writ quests added after 2026_11_21_104 (94321, 94325, 94330-94332, 94337-94339,
--    94342-94345, 94349, 94351, 94352, 94357, 94359) still have StartItem 0, so the core destroys the writ the moment
--    the quest is accepted (see 2026_11_21_104 for the cause). Same rule as that file: StartItem = the quest's own
--    first item objective.
-- 2. Coin Pouch reward. Every writ pays a Coin Pouch on live (guide: "These reward reputation ... and a Coin Pouch";
--    players report a pouch from Artisan writs such as Runic Leather Headband). 26 Artisan writ quests reward
--    nothing: Wowhead's quest rows list no reward for them, so the export wrote none. They get the Artisan pouch
--    284586 like the other 19 Artisan writs; by tier the pouch is 284584 (75 rep), 284585 (125), 284586 (200).
-- 3. Coin Pouch money. The three pouches (ItemSparse flag HAS_LOOT) had no money and no loot rows, so they opened
--    empty. Money from player reports (INFERRED range around them): Journeyman 30s 1c, about 35s on average;
--    Expert 50s 29c, 51s 82c, 54s 70c, 81s 38c, 84s 94c, 85s 45c, about 88s, about 75s on average; Artisan 1g 44s 80c,
--    about 1g 88s, about 1g 52s on average. Ranges: 25s-45s, 50s-90s, 1g 40s-1g 90s.
-- 4. Writ drops. A writ comes two ways: inside a Sealed Journeyman's / Expert's / Artisan's Writ (creature loot,
--    opened by spells 1269671 / 1269673 / 1269675, every writ of the tier), and as a direct world drop (the guide: "A
--    Craftsman's Writ is a world drop"). 2026_11_19_982 made the three direct drop lists (9500001-9500003) from the 94
--    writ quests of that day; writs added before and after it never joined them, so 43 writs came only from the
--    sealed writs. Every writ quest that has a turn-in NPC or object joins its tier's list (75 / 125 / 200
--    reputation). The 9 writs that nobody records a turn-in for (live included) stay out of the direct lists.
-- 5. Archmage Xylem (8379) offered the Potion of Demonslaying writ quest 94316 himself; writ quests start only from
--    their writ (live quest pages give no starter). His starter row goes.
-- 6. Camp vendor prices (ItemExtendedCost from the client, every one is "this much Merchant's Favor", currency 3402):
--    the Forged Delivery Receipt 262902 cost nothing at Kurvelk Shadowhoof (256672) and Dianne Softstep (256742);
--    live: 15 Favor (11047 / 11048). Gishah (256384), the Horde side of Tamelyn Aldridge, sold the tabard 262764,
--    the Advertising License 270887 and the Packmule Treat 284664 for nothing; live and Tamelyn: 200 (11041),
--    1,200 (11517) and 1,500 (11879).
-- 7. Recipe: Disorienting Smog Potion 250996 (skill 180, 120 Favor) was missing from both Alchemy camp vendors, Nina
--    Surefire (256729) and Apothecary Durelle (248196). Added as their other 120-Favor recipes are (11841, condition
--    163380).
--
-- Not here: the Forged Delivery Receipt's +50 reputation (spell 1269600 is a dummy effect: core work), the rare and
-- Elite sealed crates' hand-ins and the 9 writs' turn-in NPCs (no source records them).
--
-- Corrections change a row only while it is as written against; added rows go in the ledger. Never edit this file
-- once it is deployed: a later fix is a new file. Running it again changes nothing. Not tried in game.

CREATE TEMPORARY TABLE IF NOT EXISTS `everlake_import_rows` (
  `tbl` varchar(64) NOT NULL COMMENT 'world table of the row',
  `k1` bigint NOT NULL COMMENT 'the row''s key, in the table''s primary key order',
  `k2` bigint NOT NULL DEFAULT '0',
  `k3` bigint NOT NULL DEFAULT '0',
  `k4` bigint NOT NULL DEFAULT '0',
  `file` varchar(200) NOT NULL COMMENT 'the update file that added the row',
  `note` varchar(255) NOT NULL DEFAULT '' COMMENT 'the sources that gave it',
  PRIMARY KEY (`tbl`, `k1`, `k2`, `k3`, `k4`),
  KEY `file` (`file`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Rows the Everlake world import added (docs/forever-import.md)';

START TRANSACTION;

-- 1. the writ is the quest's StartItem
UPDATE `quest_template` q
JOIN (
    SELECT o.`QuestID`, MIN(o.`ObjectID`) AS `writ`
    FROM `quest_objectives` o
    WHERE o.`Type` = 1 AND o.`Order` = 0 AND o.`Amount` = 1 AND (o.`Flags` & 0x20) <> 0
    GROUP BY o.`QuestID`
    HAVING COUNT(*) = 1
) w ON w.`QuestID` = q.`ID`
SET q.`StartItem` = w.`writ`
WHERE q.`StartItem` = 0
  AND q.`LogTitle` LIKE 'Craftsman''s Writ:%'
  AND (q.`Flags` & 0x8) = 0;

-- 2. the tier's Coin Pouch, where a writ quest rewards no item at all
UPDATE `quest_template` q
SET q.`RewardItem1` = CASE q.`RewardFactionOverride1` WHEN 7500 THEN 284584 WHEN 12500 THEN 284585 ELSE 284586 END,
    q.`RewardAmount1` = 1
WHERE q.`LogTitle` LIKE 'Craftsman''s Writ:%'
  AND q.`RewardFactionID1` IN (2586, 2587)
  AND q.`RewardFactionOverride1` IN (7500, 12500, 20000)
  AND q.`RewardItem1` = 0 AND q.`RewardItem2` = 0 AND q.`RewardItem3` = 0 AND q.`RewardItem4` = 0
  AND q.`RewardChoiceItemID1` = 0;

-- 3. money in the Coin Pouches (copper)
DROP TEMPORARY TABLE IF EXISTS `everlake_pouch`;
DROP TEMPORARY TABLE IF EXISTS `everlake_pouch`;
CREATE TEMPORARY TABLE `everlake_pouch` (`Id` int unsigned NOT NULL, `lo` int unsigned NOT NULL, `hi` int unsigned NOT NULL, `note` varchar(255) NOT NULL, `missing` tinyint NOT NULL DEFAULT 0, PRIMARY KEY (`Id`)) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
INSERT INTO `everlake_pouch` (`Id`, `lo`, `hi`, `note`) VALUES
(284584, 2500, 4500, 'Coin Pouch (Journeyman writ): player reports ~30-35s, range INFERRED'),
(284585, 5000, 9000, 'Coin Pouch (Expert writ): player reports 50s-88s, range INFERRED'),
(284586, 14000, 19000, 'Coin Pouch (Artisan writ): player reports 1g44s-1g88s, range INFERRED');
UPDATE `everlake_pouch` s SET s.`missing` = 1
WHERE NOT EXISTS (SELECT 1 FROM `item_template_addon` a WHERE a.`Id` = s.`Id`)
  AND NOT EXISTS (SELECT 1 FROM `everlake_import_rows` r WHERE r.`tbl` = 'item_template_addon' AND r.`k1` = s.`Id`);
INSERT INTO `item_template_addon` (`Id`, `FlagsCu`, `FoodType`, `MinMoneyLoot`, `MaxMoneyLoot`, `SpellPPMChance`, `RandomBonusListTemplateId`, `QuestLogItemId`)
SELECT s.`Id`, 0, 0, s.`lo`, s.`hi`, 0, 0, 0 FROM `everlake_pouch` s WHERE s.`missing` = 1;
INSERT INTO `everlake_import_rows` (`tbl`, `k1`, `file`, `note`)
SELECT 'item_template_addon', s.`Id`, '2026_11_27_40_world_everlake_writs_commerce_fixes.sql', LEFT(s.`note`, 255) FROM `everlake_pouch` s WHERE s.`missing` = 1;
DROP TEMPORARY TABLE `everlake_pouch`;

-- 4. every writ that can be handed in drops from its tier's list
DROP TEMPORARY TABLE IF EXISTS `everlake_writ_ref`;
DROP TEMPORARY TABLE IF EXISTS `everlake_writ_ref`;
CREATE TEMPORARY TABLE `everlake_writ_ref` (`Entry` int unsigned NOT NULL, `Item` int unsigned NOT NULL, `note` varchar(255) NOT NULL, `missing` tinyint NOT NULL DEFAULT 0, PRIMARY KEY (`Entry`, `Item`)) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
INSERT IGNORE INTO `everlake_writ_ref` (`Entry`, `Item`, `note`)
SELECT CASE q.`RewardFactionOverride1` WHEN 7500 THEN 9500001 WHEN 12500 THEN 9500002 ELSE 9500003 END,
       q.`StartItem`,
       CONCAT(CASE q.`RewardFactionOverride1` WHEN 7500 THEN 'Journeyman' WHEN 12500 THEN 'Expert' ELSE 'Artisan' END, ': ', q.`LogTitle`, ' (quest ', q.`ID`, ')')
FROM `quest_template` q
WHERE q.`LogTitle` LIKE 'Craftsman''s Writ:%'
  AND q.`StartItem` > 0
  AND q.`RewardFactionOverride1` IN (7500, 12500, 20000)
  AND (EXISTS (SELECT 1 FROM `creature_questender` e WHERE e.`quest` = q.`ID`)
       OR EXISTS (SELECT 1 FROM `gameobject_questender` e WHERE e.`quest` = q.`ID`))
  AND EXISTS (SELECT 1 FROM `reference_loot_template` r WHERE r.`Entry` IN (9500001, 9500002, 9500003));
UPDATE `everlake_writ_ref` s SET s.`missing` = 1
WHERE NOT EXISTS (SELECT 1 FROM `reference_loot_template` t WHERE t.`Entry` IN (9500001, 9500002, 9500003) AND t.`ItemType` = 0 AND t.`Item` = s.`Item`)
  AND NOT EXISTS (SELECT 1 FROM `everlake_import_rows` r WHERE r.`tbl` = 'reference_loot_template' AND r.`k1` = s.`Entry` AND r.`k2` = 0 AND r.`k3` = s.`Item`);
INSERT INTO `reference_loot_template` (`Entry`, `ItemType`, `Item`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`Entry`, 0, s.`Item`, 0, 0, 1, 1, 1, 1, LEFT(s.`note`, 255) FROM `everlake_writ_ref` s WHERE s.`missing` = 1;
INSERT INTO `everlake_import_rows` (`tbl`, `k1`, `k2`, `k3`, `file`, `note`)
SELECT 'reference_loot_template', s.`Entry`, 0, s.`Item`, '2026_11_27_40_world_everlake_writs_commerce_fixes.sql', 'Wowhead Forever writ guide (tier); drop list INFERRED as 2026_11_19_982' FROM `everlake_writ_ref` s WHERE s.`missing` = 1;
DROP TEMPORARY TABLE `everlake_writ_ref`;

-- 5. writ quests start from their writ only
DELETE FROM `creature_queststarter` WHERE `id` = 8379 AND `quest` = 94316;

-- 6. camp vendor prices in Merchant's Favor
UPDATE `npc_vendor` SET `ExtendedCost` = 11047 WHERE `entry` = 256742 AND `item` = 262902 AND `type` = 1 AND `ExtendedCost` = 0;
UPDATE `npc_vendor` SET `ExtendedCost` = 11048 WHERE `entry` = 256672 AND `item` = 262902 AND `type` = 1 AND `ExtendedCost` = 0;
UPDATE `npc_vendor` SET `ExtendedCost` = 11041 WHERE `entry` = 256384 AND `item` = 262764 AND `type` = 1 AND `ExtendedCost` = 0;
UPDATE `npc_vendor` SET `ExtendedCost` = 11517 WHERE `entry` = 256384 AND `item` = 270887 AND `type` = 1 AND `ExtendedCost` = 0;
UPDATE `npc_vendor` SET `ExtendedCost` = 11879 WHERE `entry` = 256384 AND `item` = 284664 AND `type` = 1 AND `ExtendedCost` = 0;

-- 7. Recipe: Disorienting Smog Potion at both Alchemy camp vendors
DROP TEMPORARY TABLE IF EXISTS `everlake_vendor_add`;
DROP TEMPORARY TABLE IF EXISTS `everlake_vendor_add`;
CREATE TEMPORARY TABLE `everlake_vendor_add` (`entry` int unsigned NOT NULL, `item` int NOT NULL, `missing` tinyint NOT NULL DEFAULT 0, PRIMARY KEY (`entry`, `item`)) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
INSERT INTO `everlake_vendor_add` (`entry`, `item`) VALUES (256729, 250996), (248196, 250996);
UPDATE `everlake_vendor_add` s SET s.`missing` = 1
WHERE EXISTS (SELECT 1 FROM `creature_template` t WHERE t.`entry` = s.`entry`)
  AND NOT EXISTS (SELECT 1 FROM `npc_vendor` v WHERE v.`entry` = s.`entry` AND v.`item` = s.`item`)
  AND NOT EXISTS (SELECT 1 FROM `everlake_import_rows` r WHERE r.`tbl` = 'npc_vendor' AND r.`k1` = s.`entry` AND r.`k2` = s.`item`);
INSERT INTO `npc_vendor` (`entry`, `slot`, `item`, `maxcount`, `incrtime`, `ExtendedCost`, `type`, `BonusListIDs`, `PlayerConditionID`, `IgnoreFiltering`, `VerifiedBuild`)
SELECT s.`entry`, 0, s.`item`, 0, 0, 11841, 1, '', 163380, 0, 0 FROM `everlake_vendor_add` s WHERE s.`missing` = 1;
INSERT INTO `everlake_import_rows` (`tbl`, `k1`, `k2`, `k3`, `file`, `note`)
SELECT 'npc_vendor', s.`entry`, s.`item`, 11841, '2026_11_27_40_world_everlake_writs_commerce_fixes.sql', 'Wowhead Forever ACA guide (sold, 120 Favor); cost + condition as the vendor''s other 120-Favor recipes' FROM `everlake_vendor_add` s WHERE s.`missing` = 1;
DROP TEMPORARY TABLE `everlake_vendor_add`;

COMMIT;


-- ===== Everlake 2026_11_27_41_world_everlake_crate_return_quest.sql =====
-- Crate Return (93862): the hand-in of the Forged Delivery Receipt (262902). The receipt (spell 1269600, core script
-- classic_spell_item_forge_delivery_receipt) turns an empty labeled Waylaid Crate into a Notarized Shipping Container (262917); Marcy
-- Baker (256390) and Dokimi (256386) take one for +50 reputation with Azeroth Commerce Authority (2586) / Durotar Supply and
-- Logistics (2587). From the Icy Veins WoW Forever catalogue (live quest row: objective 467615 = 1 x 262917, reputation 50 + 50,
-- flags as A Sealed Crate; both camp NPCs give and take it) and its recorded texts. The quest was missing on our realm.
-- The row is A Sealed Crate (91899) with Crate Return's title, objective and rewards: same flags, races, repeatable addon row.
-- Game names and text belong to Blizzard Entertainment.
-- Each row is recorded in `everlake_import_rows`. Running it again changes nothing.
CREATE TEMPORARY TABLE IF NOT EXISTS `everlake_import_rows` (
  `tbl` varchar(64) NOT NULL COMMENT 'world table of the row',
  `k1` bigint NOT NULL COMMENT 'the row''s key, in the table''s primary key order',
  `k2` bigint NOT NULL DEFAULT '0',
  `k3` bigint NOT NULL DEFAULT '0',
  `k4` bigint NOT NULL DEFAULT '0',
  `file` varchar(200) NOT NULL COMMENT 'the update file that added the row',
  `note` varchar(255) NOT NULL DEFAULT '' COMMENT 'the sources that gave it',
  PRIMARY KEY (`tbl`, `k1`, `k2`, `k3`, `k4`),
  KEY `file` (`file`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Rows the Everlake world import added';
START TRANSACTION;

-- quest_template: a copy of 91899
DROP TEMPORARY TABLE IF EXISTS `everlake_crate_return`;
CREATE TEMPORARY TABLE `everlake_crate_return` SELECT * FROM `quest_template` WHERE `ID` = 91899;
UPDATE `everlake_crate_return` SET `ID` = 93862, `LogTitle` = 'Crate Return', `RewardCurrencyID1` = 0, `RewardCurrencyQty1` = 0,
  `RewardFactionID1` = 2586, `RewardFactionValue1` = 0, `RewardFactionOverride1` = 5000,
  `RewardFactionID2` = 2587, `RewardFactionValue2` = 0, `RewardFactionOverride2` = 5000, `VerifiedBuild` = 0;
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `file`, `note`)
SELECT 'quest_template', 93862, '2026_11_27_41_world_everlake_crate_return_quest.sql', 'seen-live: icyveins:catalog'
FROM `everlake_crate_return` WHERE NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `ID` = 93862);
INSERT INTO `quest_template` SELECT * FROM `everlake_crate_return` WHERE NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `ID` = 93862);
DROP TEMPORARY TABLE `everlake_crate_return`;

-- quest_template_addon: repeatable, like 91899
INSERT INTO `quest_template_addon` (`ID`, `SpecialFlags`, `ScriptName`)
SELECT 93862, 1, '' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `quest_template_addon` WHERE `ID` = 93862);

-- objective: 1 Notarized Shipping Container
INSERT INTO `quest_objectives` (`ID`, `QuestID`, `Type`, `Order`, `StorageIndex`, `ObjectID`, `Amount`, `ConditionalAmount`, `Flags`, `Flags2`, `ProgressBarWeight`, `ParentObjectiveID`, `Visible`, `Description`, `VerifiedBuild`)
SELECT 467615, 93862, 1, 0, 0, 262917, 1, 0, 0, 0, 0, 0, 1, '', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `quest_objectives` WHERE `ID` = 467615 OR `QuestID` = 93862);

-- texts (Icy Veins recordings)
INSERT INTO `quest_request_items` (`ID`, `EmoteOnComplete`, `EmoteOnIncomplete`, `EmoteOnCompleteDelay`, `EmoteOnIncompleteDelay`, `CompletionText`, `VerifiedBuild`)
SELECT 93862, 0, 0, 0, 0, 'Picking up or dropping off?', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `quest_request_items` WHERE `ID` = 93862);
INSERT INTO `quest_offer_reward` (`ID`, `Emote1`, `Emote2`, `Emote3`, `Emote4`, `EmoteDelay1`, `EmoteDelay2`, `EmoteDelay3`, `EmoteDelay4`, `RewardText`, `VerifiedBuild`)
SELECT 93862, 0, 0, 0, 0, 0, 0, 0, 0, 'Another successful delivery, I see. Everything looks to be in order, and the recipient even signed and dated the label!$B$BFantastic work, $N. Though you should have already been properly compensated for with your initial delivery, here''s a tip as my personal thanks. Sturdy shipping containers can be expensive, so I am happy to share some of the savings with someone diligent enough to return them in good shape.', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `quest_offer_reward` WHERE `ID` = 93862);

-- givers and enders: both camp quartermasters, like the Sealed Crate quests
INSERT IGNORE INTO `creature_queststarter` (`id`, `quest`, `VerifiedBuild`) VALUES (256386, 93862, 0), (256390, 93862, 0);
INSERT IGNORE INTO `creature_questender` (`id`, `quest`, `VerifiedBuild`) VALUES (256386, 93862, 0), (256390, 93862, 0);

COMMIT;


-- ===== Everlake 2026_11_27_42_world_everlake_sealed_crate_text_name.sql =====
-- A Sealed Crate (91899, 91901, 91902, 91906, 91907): the turn-in text greeted every player as "Ana", a player's name recorded with
-- the text. The live text (Icy Veins and Forever change recordings) has $N there.
-- Running it again changes nothing.
UPDATE `quest_offer_reward` SET `RewardText` = REPLACE(`RewardText`, 'Thank you for your hard work, Ana.', 'Thank you for your hard work, $N.')
WHERE `ID` IN (91899, 91900, 91901, 91902, 91904, 91905, 91906, 91907) AND `RewardText` LIKE 'Thank you for your hard work, Ana.%';


-- ===== Everlake 2026_11_27_43_world_everlake_sealed_elite_crate_quest.sql =====
-- A Sealed Crate (91903): the hand-in for the Sealed Elite Crate 248769, missing on our realm. Live quest from the Icy Veins WoW
-- Forever catalogue (added in build 70959, objective 463655 = 1 x 248769, flags as the other Sealed Crate quests); Questie gives
-- Marcy Baker (256390) and Dokimi (256386) as givers and enders, like 91899-91902.
-- The row is the Artisan one (91902) with the Elite crate. Reward: 25 Merchant's Favor (3402), INFERRED: no source records it;
-- it continues the 5/10/15/20 steps of 91899-91902 (user's choice, 2026-11-27). Reputation factions as 91902 (amount 0, as live).
-- Game names and text belong to Blizzard Entertainment.
-- Each row is recorded in `everlake_import_rows`. Running it again changes nothing.
CREATE TEMPORARY TABLE IF NOT EXISTS `everlake_import_rows` (
  `tbl` varchar(64) NOT NULL COMMENT 'world table of the row',
  `k1` bigint NOT NULL COMMENT 'the row''s key, in the table''s primary key order',
  `k2` bigint NOT NULL DEFAULT '0',
  `k3` bigint NOT NULL DEFAULT '0',
  `k4` bigint NOT NULL DEFAULT '0',
  `file` varchar(200) NOT NULL COMMENT 'the update file that added the row',
  `note` varchar(255) NOT NULL DEFAULT '' COMMENT 'the sources that gave it',
  PRIMARY KEY (`tbl`, `k1`, `k2`, `k3`, `k4`),
  KEY `file` (`file`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Rows the Everlake world import added';
START TRANSACTION;

DROP TEMPORARY TABLE IF EXISTS `everlake_elite_crate`;

CREATE TEMPORARY TABLE `everlake_elite_crate` SELECT * FROM `quest_template` WHERE `ID` = 91902;
UPDATE `everlake_elite_crate` SET `ID` = 91903, `RewardCurrencyID1` = 3402, `RewardCurrencyQty1` = 25, `VerifiedBuild` = 0;
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `file`, `note`)
SELECT 'quest_template', 91903, '2026_11_27_43_world_everlake_sealed_elite_crate_quest.sql', 'seen-live: icyveins:catalog, questie; Favor inferred'
FROM `everlake_elite_crate` WHERE NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `ID` = 91903);
INSERT INTO `quest_template` SELECT * FROM `everlake_elite_crate` WHERE NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `ID` = 91903);
DROP TEMPORARY TABLE `everlake_elite_crate`;

INSERT INTO `quest_template_addon` (`ID`, `SpecialFlags`, `ScriptName`)
SELECT 91903, 1, '' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `quest_template_addon` WHERE `ID` = 91903);

INSERT INTO `quest_objectives` (`ID`, `QuestID`, `Type`, `Order`, `StorageIndex`, `ObjectID`, `Amount`, `ConditionalAmount`, `Flags`, `Flags2`, `ProgressBarWeight`, `ParentObjectiveID`, `Visible`, `Description`, `VerifiedBuild`)
SELECT 463655, 91903, 1, 0, 0, 248769, 1, 0, 0, 0, 0, 0, 1, '', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `quest_objectives` WHERE `ID` = 463655 OR `QuestID` = 91903);

INSERT INTO `quest_request_items` (`ID`, `EmoteOnComplete`, `EmoteOnIncomplete`, `EmoteOnCompleteDelay`, `EmoteOnIncompleteDelay`, `CompletionText`, `VerifiedBuild`)
SELECT 91903, 0, 0, 0, 0, 'Another delivery! Fantastic. Set it over by the pile and we can discuss your compensation.', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `quest_request_items` WHERE `ID` = 91903);
INSERT INTO `quest_offer_reward` (`ID`, `Emote1`, `Emote2`, `Emote3`, `Emote4`, `EmoteDelay1`, `EmoteDelay2`, `EmoteDelay3`, `EmoteDelay4`, `RewardText`, `VerifiedBuild`)
SELECT 91903, 0, 0, 0, 0, 0, 0, 0, 0, 'Thank you for your hard work, $N. There has been an uprising in bandits and thieves intercepting trade routes as of late. If you find other crates lying around, please bring them here and we''ll handle the rest.$B$BHere is your payment.', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `quest_offer_reward` WHERE `ID` = 91903);

INSERT IGNORE INTO `creature_queststarter` (`id`, `quest`, `VerifiedBuild`) VALUES (256386, 91903, 0), (256390, 91903, 0);
INSERT IGNORE INTO `creature_questender` (`id`, `quest`, `VerifiedBuild`) VALUES (256386, 91903, 0), (256390, 91903, 0);

COMMIT;


-- ===== Everlake 2026_11_27_44_world_everlake_sealed_elite_crate_quest_b.sql =====
-- A Sealed Crate (91908): a hand-in for the Sealed Elite Crate 248774, the second set's Elite crate (91904-91907 take 248770-248773).
-- NO SOURCE has a live quest for it, so the id and reward are OURS (user's request, 2026-11-27): 91908 is the next id of the set
-- and unused in every source and on the PTR; objective id 9190800 follows our quest*100 objective ids. The row is the set's Artisan
-- quest (91907) with the Elite crate. Reward: 50 Merchant's Favor (3402), INFERRED: it continues the 10/20/30/40 steps of
-- 91904-91907, the rule chosen for 91903. Givers and enders as the set: Marcy Baker (256390) and Dokimi (256386).
-- Game names and text belong to Blizzard Entertainment.
-- Each row is recorded in `everlake_import_rows`. Running it again changes nothing.
CREATE TEMPORARY TABLE IF NOT EXISTS `everlake_import_rows` (
  `tbl` varchar(64) NOT NULL COMMENT 'world table of the row',
  `k1` bigint NOT NULL COMMENT 'the row''s key, in the table''s primary key order',
  `k2` bigint NOT NULL DEFAULT '0',
  `k3` bigint NOT NULL DEFAULT '0',
  `k4` bigint NOT NULL DEFAULT '0',
  `file` varchar(200) NOT NULL COMMENT 'the update file that added the row',
  `note` varchar(255) NOT NULL DEFAULT '' COMMENT 'the sources that gave it',
  PRIMARY KEY (`tbl`, `k1`, `k2`, `k3`, `k4`),
  KEY `file` (`file`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Rows the Everlake world import added';
START TRANSACTION;

DROP TEMPORARY TABLE IF EXISTS `everlake_elite_crate_b`;

CREATE TEMPORARY TABLE `everlake_elite_crate_b` SELECT * FROM `quest_template` WHERE `ID` = 91907;
UPDATE `everlake_elite_crate_b` SET `ID` = 91908, `RewardCurrencyID1` = 3402, `RewardCurrencyQty1` = 50, `VerifiedBuild` = 0;
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `file`, `note`)
SELECT 'quest_template', 91908, '2026_11_27_44_world_everlake_sealed_elite_crate_quest_b.sql', 'our quest: no live source; Favor inferred'
FROM `everlake_elite_crate_b` WHERE NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `ID` = 91908);
INSERT INTO `quest_template` SELECT * FROM `everlake_elite_crate_b` WHERE NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `ID` = 91908);
DROP TEMPORARY TABLE `everlake_elite_crate_b`;

INSERT INTO `quest_template_addon` (`ID`, `SpecialFlags`, `ScriptName`)
SELECT 91908, 1, '' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `quest_template_addon` WHERE `ID` = 91908);

INSERT INTO `quest_objectives` (`ID`, `QuestID`, `Type`, `Order`, `StorageIndex`, `ObjectID`, `Amount`, `ConditionalAmount`, `Flags`, `Flags2`, `ProgressBarWeight`, `ParentObjectiveID`, `Visible`, `Description`, `VerifiedBuild`)
SELECT 9190800, 91908, 1, 0, 0, 248774, 1, 0, 0, 0, 0, 0, 1, '', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `quest_objectives` WHERE `ID` = 9190800 OR `QuestID` = 91908);

INSERT INTO `quest_request_items` (`ID`, `EmoteOnComplete`, `EmoteOnIncomplete`, `EmoteOnCompleteDelay`, `EmoteOnIncompleteDelay`, `CompletionText`, `VerifiedBuild`)
SELECT 91908, 0, 0, 0, 0, 'Another delivery! Fantastic. Set it over by the pile and we can discuss your compensation.', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `quest_request_items` WHERE `ID` = 91908);
INSERT INTO `quest_offer_reward` (`ID`, `Emote1`, `Emote2`, `Emote3`, `Emote4`, `EmoteDelay1`, `EmoteDelay2`, `EmoteDelay3`, `EmoteDelay4`, `RewardText`, `VerifiedBuild`)
SELECT 91908, 0, 0, 0, 0, 0, 0, 0, 0, 'Thank you for your hard work, $N. There has been an uprising in bandits and thieves intercepting trade routes as of late. If you find other crates lying around, please bring them here and we''ll handle the rest.$B$BHere is your payment.', 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `quest_offer_reward` WHERE `ID` = 91908);

INSERT IGNORE INTO `creature_queststarter` (`id`, `quest`, `VerifiedBuild`) VALUES (256386, 91908, 0), (256390, 91908, 0);
INSERT IGNORE INTO `creature_questender` (`id`, `quest`, `VerifiedBuild`) VALUES (256386, 91908, 0), (256390, 91908, 0);

COMMIT;


-- ===== Everlake 2026_11_27_45_world_everlake_sealed_crate_text_name_b.sql =====
-- A Sealed Crate (91905): the turn-in text greeted every player as "Big", another player's name recorded with the text
-- (2026_11_27_42 fixed the "Ana" ones). The live text has $N there.
-- Running it again changes nothing.
UPDATE `quest_offer_reward` SET `RewardText` = REPLACE(`RewardText`, 'Thank you for your hard work, Big.', 'Thank you for your hard work, $N.')
WHERE `ID` = 91905 AND `RewardText` LIKE 'Thank you for your hard work, Big.%';


-- ===== Everlake 2026_11_27_46_world_everlake_quest_text_player_names.sql =====
-- Two more quest texts with a player's name recorded in place of $N. Found by matching every PTR quest text against
-- the texts that use $N: these two are the same text as their sibling quests with one word swapped for a name.
--   94822 Confounding Flash, turn-in text: "Cub" (94817, 94821 and 94823 have $n there).
--   8708 Mace of Unending Life, progress text: "Bueno" (8558, 8705 and 8706 have $N there).
-- Running it again changes nothing.
UPDATE `quest_offer_reward` SET `RewardText` = REPLACE(`RewardText`, 'You took your time arriving, Cub.', 'You took your time arriving, $n.')
WHERE `ID` = 94822 AND `RewardText` LIKE 'You took your time arriving, Cub.%';
UPDATE `quest_request_items` SET `CompletionText` = 'Did you bring me the components I require, $N?'
WHERE `ID` = 8708 AND `CompletionText` = 'Did you bring me the components I require, Bueno?';


-- ===== Everlake 2026_11_27_47_world_everlake_quest_94235_text_name.sql =====
-- 94235 Craftsman's Writ: Gnomish Universal Remote, progress text: "Careful where you walk, Gizmo!" reads as a player's name
-- recorded with the text. $N there, as in 2026_11_27_46.
-- Running it again changes nothing.
UPDATE `quest_request_items` SET `CompletionText` = REPLACE(`CompletionText`, 'Careful where you walk, Gizmo!', 'Careful where you walk, $N!')
WHERE `ID` = 94235 AND `CompletionText` LIKE 'Careful where you walk, Gizmo!%';


-- ===== Everlake 2026_11_27_48_world_everlake_quest_text_player_names_c.sql =====
-- Three more quest progress texts with a player's name recorded in place of $N (older quests; see 2026_11_27_46 and _47).
--   8550 The Horde Needs More Peacebloom!: "Hello again, Abyssmal." (the other "Hello again" texts have $N there).
--   11171 Hex Lord? Hah!: "...the opportunity I've given you, Diedthreexs."
--   5621 Garments of the Moon: "Our spells of Fortify are very powerful, Delor."
-- Running it again changes nothing.
UPDATE `quest_request_items` SET `CompletionText` = REPLACE(`CompletionText`, 'Hello again, Abyssmal.', 'Hello again, $N.')
WHERE `ID` = 8550 AND `CompletionText` LIKE 'Hello again, Abyssmal.%';
UPDATE `quest_request_items` SET `CompletionText` = REPLACE(`CompletionText`, 'I''ve given you, Diedthreexs.', 'I''ve given you, $N.')
WHERE `ID` = 11171 AND `CompletionText` LIKE '%I''ve given you, Diedthreexs.%';
UPDATE `quest_request_items` SET `CompletionText` = REPLACE(`CompletionText`, 'Our spells of Fortify are very powerful, Delor.', 'Our spells of Fortify are very powerful, $N.')
WHERE `ID` = 5621 AND `CompletionText` LIKE 'Our spells of Fortify are very powerful, Delor.%';


-- ===== Everlake 2026_11_27_60_world_everlake_empty_containers.sql =====
-- Two bags that opened empty: Arena Spoils and the Entomology Starter Kit.
-- 2026_11_27_60_world_everlake_empty_containers.sql: written by hand.
--
-- Found by the tracker's new 'contents' check (an item with the client's HAS_LOOT flag, no item loot and no money).
-- Its 22 hits were checked against the tracker's Wowhead and Icy Veins data; only these two have their contents on
-- record. The other 20 stay as they are until a source gives their contents.
--
-- 1. Arena Spoils (277534). On live the Gurubashi Arena Treasure Chest (179697, loot 16718) gives Arena Spoils every
--    time (Wowhead: 30 of 30) and the old chest loot comes out of the Spoils (Wowhead "Contains": Arena Master 37 of
--    48, Mageweave and Silk Cloth, then the green and blue items). Here the chest still dropped the old loot itself and
--    an empty Arena Spoils on top. The chest's rows move into the Spoils unchanged (same chances and counts), so the
--    chest gives only the Spoils.
-- 2. Entomology Starter Kit (213565, sold by 217412). Wowhead "Contains": 213563 (194 of 216) and 213562 (192 of 216),
--    both nearly every time, so both at 100%.
--
-- Corrections change a row only while it is as written against; added rows go in the ledger. Never edit this file
-- once it is deployed: a later fix is a new file. Running it again changes nothing. Not tried in game.

CREATE TEMPORARY TABLE IF NOT EXISTS `everlake_import_rows` (
  `tbl` varchar(64) NOT NULL COMMENT 'world table of the row',
  `k1` bigint NOT NULL COMMENT 'the row''s key, in the table''s primary key order',
  `k2` bigint NOT NULL DEFAULT '0',
  `k3` bigint NOT NULL DEFAULT '0',
  `k4` bigint NOT NULL DEFAULT '0',
  `file` varchar(200) NOT NULL COMMENT 'the update file that added the row',
  `note` varchar(255) NOT NULL DEFAULT '' COMMENT 'the sources that gave it',
  PRIMARY KEY (`tbl`, `k1`, `k2`, `k3`, `k4`),
  KEY `file` (`file`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Rows the Everlake world import added (docs/forever-import.md)';

START TRANSACTION;

-- 1. the Arena Treasure Chest's loot goes inside Arena Spoils
DROP TEMPORARY TABLE IF EXISTS `everlake_spoils`;
DROP TEMPORARY TABLE IF EXISTS `everlake_spoils`;
CREATE TEMPORARY TABLE `everlake_spoils` ENGINE=InnoDB AS
SELECT g.`ItemType`, g.`Item`, g.`Chance`, g.`QuestRequired`, g.`LootMode`, g.`GroupId`, g.`MinCount`, g.`MaxCount`
FROM `gameobject_loot_template` g
WHERE g.`Entry` = 16718 AND NOT (g.`ItemType` = 0 AND g.`Item` = 277534)
  AND EXISTS (SELECT 1 FROM `gameobject_loot_template` s WHERE s.`Entry` = 16718 AND s.`ItemType` = 0 AND s.`Item` = 277534)
  AND NOT EXISTS (SELECT 1 FROM `item_loot_template` i WHERE i.`Entry` = 277534 AND i.`ItemType` = g.`ItemType` AND i.`Item` = g.`Item`);
INSERT INTO `item_loot_template` (`Entry`, `ItemType`, `Item`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT 277534, s.`ItemType`, s.`Item`, s.`Chance`, s.`QuestRequired`, s.`LootMode`, s.`GroupId`, s.`MinCount`, s.`MaxCount`, 'Arena Treasure Chest loot (Wowhead Contains)'
FROM `everlake_spoils` s;
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `k2`, `k3`, `file`, `note`)
SELECT 'item_loot_template', 277534, s.`ItemType`, s.`Item`, '2026_11_27_60_world_everlake_empty_containers.sql', 'moved from Arena Treasure Chest loot 16718; Wowhead item 277534 Contains'
FROM `everlake_spoils` s;
DELETE g FROM `gameobject_loot_template` g
JOIN `everlake_spoils` s ON s.`ItemType` = g.`ItemType` AND s.`Item` = g.`Item`
WHERE g.`Entry` = 16718;
DROP TEMPORARY TABLE `everlake_spoils`;

-- 2. Entomology Starter Kit contents
DROP TEMPORARY TABLE IF EXISTS `everlake_kit`;
DROP TEMPORARY TABLE IF EXISTS `everlake_kit`;
CREATE TEMPORARY TABLE `everlake_kit` (`Item` int unsigned NOT NULL PRIMARY KEY, `missing` tinyint NOT NULL DEFAULT 0) ENGINE=InnoDB;
INSERT INTO `everlake_kit` (`Item`) VALUES (213562), (213563);
UPDATE `everlake_kit` k SET k.`missing` = 1
WHERE NOT EXISTS (SELECT 1 FROM `item_loot_template` i WHERE i.`Entry` = 213565 AND i.`ItemType` = 0 AND i.`Item` = k.`Item`);
INSERT INTO `item_loot_template` (`Entry`, `ItemType`, `Item`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT 213565, 0, k.`Item`, 100, 0, 1, 0, 1, 1, 'Entomology Starter Kit (Wowhead Contains)' FROM `everlake_kit` k WHERE k.`missing` = 1;
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `k2`, `k3`, `file`, `note`)
SELECT 'item_loot_template', 213565, 0, k.`Item`, '2026_11_27_60_world_everlake_empty_containers.sql', 'Wowhead item 213565 Contains (about 9 in 10 each)'
FROM `everlake_kit` k WHERE k.`missing` = 1;
DROP TEMPORARY TABLE `everlake_kit`;

COMMIT;


-- ===== Everlake 2026_11_27_61_world_everlake_container_contents.sql =====
-- Five containers that opened empty get their contents from Wowhead.
-- 2026_11_27_61_world_everlake_container_contents.sql: written from the tracker's Wowhead pages (tabs.contains), by a script run once.
--
-- Follow-up to 2026_11_27_60_world_everlake_empty_containers.sql: the tracker's 'contents' check found 20 items with the
-- client's HAS_LOOT flag and no loot. Their Wowhead pages were crawled again on 11-27; five list what they contain:
--   13247  Quartermaster Zigris' Footlocker       78 green armour pieces, 3,993 opened (about 2.2 a time)
--   272151 Damaged Undermine Supply Crate         19 herbs, ores, leather, fish..., 130 opened
--   280567 Small Sack of Gems                     6 low gems, each about 46%, 5,736 opened
--   280943 Tome of Tremayne Family Blacksmithing  8 Plans, 567 opened, exactly one a time: one group, equal shares
--   285366 Whirleygig's Supply Stash              4 engineering parts, 398 opened
-- Every other row is its own roll: Chance = times seen / times opened, MinCount/MaxCount = Wowhead's stack range.
-- The other 15 have no Contains tab on Wowhead (coin purses, packages and others): left as they are.
--
-- Adds a row only while that Entry has no row for that Item; added rows go in the ledger. Never edit this file once
-- it is deployed: a later fix is a new file. Running it again changes nothing. Not tried in game.

CREATE TEMPORARY TABLE IF NOT EXISTS `everlake_import_rows` (
  `tbl` varchar(64) NOT NULL COMMENT 'world table of the row',
  `k1` bigint NOT NULL COMMENT 'the row''s key, in the table''s primary key order',
  `k2` bigint NOT NULL DEFAULT '0',
  `k3` bigint NOT NULL DEFAULT '0',
  `k4` bigint NOT NULL DEFAULT '0',
  `file` varchar(200) NOT NULL COMMENT 'the update file that added the row',
  `note` varchar(255) NOT NULL DEFAULT '' COMMENT 'the sources that gave it',
  PRIMARY KEY (`tbl`, `k1`, `k2`, `k3`, `k4`),
  KEY `file` (`file`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Rows the Everlake world import added (docs/forever-import.md)';

START TRANSACTION;

DROP TEMPORARY TABLE IF EXISTS `everlake_contents`;
DROP TEMPORARY TABLE IF EXISTS `everlake_contents`;
CREATE TEMPORARY TABLE `everlake_contents` (
  `Entry` int unsigned NOT NULL, `Item` int unsigned NOT NULL, `Chance` float NOT NULL, `GroupId` tinyint unsigned NOT NULL,
  `MinCount` tinyint unsigned NOT NULL, `MaxCount` tinyint unsigned NOT NULL, `missing` tinyint NOT NULL DEFAULT 0,
  PRIMARY KEY (`Entry`, `Item`)
) ENGINE=InnoDB;
INSERT INTO `everlake_contents` (`Entry`, `Item`, `Chance`, `GroupId`, `MinCount`, `MaxCount`) VALUES
(13247, 10144, 7.31, 0, 1, 1),
(13247, 10228, 7.11, 0, 1, 1),
(13247, 10219, 7.11, 0, 1, 1),
(13247, 10147, 6.91, 0, 1, 1),
(13247, 10380, 6.86, 0, 1, 1),
(13247, 10156, 6.56, 0, 1, 1),
(13247, 10105, 6.54, 0, 1, 1),
(13247, 10258, 6.51, 0, 1, 1),
(13247, 10230, 6.46, 0, 1, 1),
(13247, 10210, 6.26, 0, 1, 1),
(13247, 10136, 6.16, 0, 1, 1),
(13247, 10376, 5.96, 0, 1, 1),
(13247, 10275, 5.66, 0, 1, 1),
(13247, 10391, 5.28, 0, 1, 1),
(13247, 10377, 5.26, 0, 1, 1),
(13247, 10214, 4.71, 0, 1, 1),
(13247, 10145, 4.46, 0, 1, 1),
(13247, 10236, 4.33, 0, 1, 1),
(13247, 10104, 4.13, 0, 1, 1),
(13247, 10211, 4.13, 0, 1, 1),
(13247, 10280, 4.11, 0, 1, 1),
(13247, 10225, 4.11, 0, 1, 1),
(13247, 10222, 3.86, 0, 1, 1),
(13247, 10159, 3.73, 0, 1, 1),
(13247, 10235, 3.73, 0, 1, 1),
(13247, 10138, 3.41, 0, 1, 1),
(13247, 10381, 2.98, 0, 1, 1),
(13247, 10226, 2.7, 0, 1, 1),
(13247, 10267, 2.68, 0, 1, 1),
(13247, 10154, 2.68, 0, 1, 1),
(13247, 10155, 2.48, 0, 1, 1),
(13247, 10146, 2.43, 0, 1, 1),
(13247, 10256, 2.3, 0, 1, 1),
(13247, 10387, 2.23, 0, 1, 1),
(13247, 10140, 2.15, 0, 1, 1),
(13247, 10137, 2.13, 0, 1, 1),
(13247, 10379, 2.1, 0, 1, 1),
(13247, 10149, 2, 0, 1, 1),
(13247, 10248, 1.98, 0, 1, 1),
(13247, 10160, 1.95, 0, 1, 1),
(13247, 10373, 1.93, 0, 1, 1),
(13247, 10257, 1.9, 0, 1, 1),
(13247, 10255, 1.9, 0, 1, 1),
(13247, 10249, 1.88, 0, 1, 1),
(13247, 10161, 1.8, 0, 1, 1),
(13247, 10265, 1.7, 0, 1, 1),
(13247, 10259, 1.63, 0, 1, 1),
(13247, 10382, 1.6, 0, 1, 1),
(13247, 10269, 1.55, 0, 1, 1),
(13247, 10227, 1.5, 0, 1, 1),
(13247, 10383, 1.5, 0, 1, 1),
(13247, 10385, 1.48, 0, 1, 1),
(13247, 10150, 1.45, 0, 1, 1),
(13247, 10142, 1.45, 0, 1, 1),
(13247, 10217, 1.4, 0, 1, 1),
(13247, 10215, 1.38, 0, 1, 1),
(13247, 10153, 1.33, 0, 1, 1),
(13247, 10386, 1.3, 0, 1, 1),
(13247, 10163, 1.28, 0, 1, 1),
(13247, 10261, 1.2, 0, 1, 1),
(13247, 10251, 1.2, 0, 1, 1),
(13247, 10260, 1.18, 0, 1, 1),
(13247, 10270, 1.18, 0, 1, 1),
(13247, 10390, 1.18, 0, 1, 1),
(13247, 10152, 1.13, 0, 1, 1),
(13247, 10274, 1.08, 0, 1, 1),
(13247, 10247, 1.03, 0, 1, 1),
(13247, 10250, 1.03, 0, 1, 1),
(13247, 10220, 0.95, 0, 1, 1),
(13247, 10141, 0.95, 0, 1, 1),
(13247, 10263, 0.93, 0, 1, 1),
(13247, 10139, 0.9, 0, 1, 1),
(13247, 10272, 0.9, 0, 1, 1),
(13247, 10268, 0.88, 0, 1, 1),
(13247, 10388, 0.85, 0, 1, 1),
(13247, 10378, 0.83, 0, 1, 1),
(13247, 10253, 0.8, 0, 1, 1),
(13247, 10162, 0.73, 0, 1, 1),
(272151, 13467, 10.77, 0, 2, 5),
(272151, 13466, 10.77, 0, 2, 5),
(272151, 13465, 10.77, 0, 3, 5),
(272151, 15417, 10, 0, 2, 3),
(272151, 13463, 9.23, 0, 2, 5),
(272151, 10620, 8.46, 0, 2, 5),
(272151, 13755, 8.46, 0, 2, 4),
(272151, 13422, 7.69, 0, 2, 5),
(272151, 8846, 6.92, 0, 2, 5),
(272151, 7082, 6.15, 0, 1, 1),
(272151, 7080, 5.38, 0, 1, 1),
(272151, 13468, 5.38, 0, 1, 1),
(272151, 12820, 5.38, 0, 2, 3),
(272151, 14344, 4.62, 0, 1, 3),
(272151, 7078, 4.62, 0, 1, 1),
(272151, 16203, 3.85, 0, 2, 2),
(272151, 12363, 3.08, 0, 1, 1),
(272151, 12811, 2.31, 0, 1, 1),
(272151, 12364, 0.77, 0, 1, 1),
(280567, 1705, 47.75, 0, 1, 1),
(280567, 818, 47.11, 0, 1, 1),
(280567, 774, 46.44, 0, 1, 1),
(280567, 1210, 45.76, 0, 1, 1),
(280567, 1529, 45.59, 0, 1, 1),
(280567, 1206, 45.43, 0, 1, 1),
(280943, 3874, 0, 1, 1, 1),
(280943, 3869, 0, 1, 1, 1),
(280943, 3868, 0, 1, 1, 1),
(280943, 7976, 0, 1, 1, 1),
(280943, 7975, 0, 1, 1, 1),
(280943, 7992, 0, 1, 1, 1),
(280943, 8029, 0, 1, 1, 1),
(280943, 3873, 0, 1, 1, 1),
(285366, 4357, 90.2, 0, 5, 12),
(285366, 4359, 89.95, 0, 4, 7),
(285366, 4360, 87.19, 0, 3, 5),
(285366, 260793, 80.4, 0, 2, 4);
UPDATE `everlake_contents` k SET k.`missing` = 1
WHERE NOT EXISTS (SELECT 1 FROM `item_loot_template` i WHERE i.`Entry` = k.`Entry` AND i.`ItemType` = 0 AND i.`Item` = k.`Item`);
INSERT INTO `item_loot_template` (`Entry`, `ItemType`, `Item`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT k.`Entry`, 0, k.`Item`, k.`Chance`, 0, 1, k.`GroupId`, k.`MinCount`, k.`MaxCount`, 'Wowhead Contains'
FROM `everlake_contents` k WHERE k.`missing` = 1;
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `k2`, `k3`, `file`, `note`)
SELECT 'item_loot_template', k.`Entry`, 0, k.`Item`, '2026_11_27_61_world_everlake_container_contents.sql', 'Wowhead item page Contains (tracker crawl 11-27)'
FROM `everlake_contents` k WHERE k.`missing` = 1;
DROP TEMPORARY TABLE `everlake_contents`;

COMMIT;


-- ===== Everlake 2026_11_27_70_world_everlake_autocomplete_quest_givers.sql =====
-- Turn-in quests nobody could hand in: givers for 15 autocomplete quests (QuestType 0) that had only an ender.
-- 2026_11_27_70_world_everlake_autocomplete_quest_givers.sql
-- The core offers a turn-in quest from the quest giver list only (Player::PrepareQuestMenu: IsTurnIn() quests come from
-- the creature's quest relations, never from its involved relations), so a turn-in with an ender and no giver never
-- shows. Every turn-in quest of the world that does have a giver (640) has the same creature as giver and ender.
-- Sources (the tracker's tables: Wowhead WoW Forever quest pages, Icy Veins, EG Link's live recording):
--   Gelvas Grimegate 14828 gives and takes the Darkmoon Faire ticket prizes 7930-7936, 7940, 7981 (Wowhead).
--   Jang 15078 gives and takes Apprentice Angler 8194 (Wowhead).
--   Fishbot 5000 15079 gives and takes the Stranglethorn rare fish 8221, 8224, 8225 (EG Link live, Icy Veins, Wowhead).
--   Grinkle 15116 gives and takes Could I get a Fishing Flier? 8228 (EG Link live, Icy Veins, Wowhead); Barrus 15119
--   gives and takes 8229 (Icy Veins, Wowhead).
-- Left out: 9249 (40 Tickets - Schematic: Steam Tonk Controller), which no source records, and Bang a Gong! 8743 (the
-- Scarab Gong), part of the Ahn'Qiraj war effort the realm keeps closed.
-- Game names and text belong to Blizzard Entertainment.
-- Each row is recorded in `everlake_import_rows`. Never edit this file once it is deployed: a later fix is a new file.
-- Running it again changes nothing.
CREATE TEMPORARY TABLE IF NOT EXISTS `everlake_import_rows` (
  `tbl` varchar(64) NOT NULL COMMENT 'world table of the row',
  `k1` bigint NOT NULL COMMENT 'the row''s key, in the table''s primary key order',
  `k2` bigint NOT NULL DEFAULT '0',
  `k3` bigint NOT NULL DEFAULT '0',
  `k4` bigint NOT NULL DEFAULT '0',
  `file` varchar(200) NOT NULL COMMENT 'the update file that added the row',
  `note` varchar(255) NOT NULL DEFAULT '' COMMENT 'the sources that gave it',
  PRIMARY KEY (`tbl`, `k1`, `k2`, `k3`, `k4`),
  KEY `file` (`file`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Rows the Everlake world import added';
START TRANSACTION;
DROP TEMPORARY TABLE IF EXISTS `everlake_build_stage`;
CREATE TEMPORARY TABLE `everlake_build_stage` (`n` INT NOT NULL PRIMARY KEY, `id` INT UNSIGNED NOT NULL, `quest` INT UNSIGNED NOT NULL, `note` VARCHAR(255) NOT NULL DEFAULT '', `missing` TINYINT NOT NULL DEFAULT 0);
INSERT INTO `everlake_build_stage` (`n`, `id`, `quest`, `note`) VALUES
(1, 14828, 7930, 'Wowhead WoW Forever quest page: Gelvas Grimegate gives and takes it'),
(2, 14828, 7931, 'Wowhead WoW Forever quest page: Gelvas Grimegate gives and takes it'),
(3, 14828, 7932, 'Wowhead WoW Forever quest page: Gelvas Grimegate gives and takes it'),
(4, 14828, 7933, 'Wowhead WoW Forever quest page: Gelvas Grimegate gives and takes it'),
(5, 14828, 7934, 'Wowhead WoW Forever quest page: Gelvas Grimegate gives and takes it'),
(6, 14828, 7935, 'Wowhead WoW Forever quest page: Gelvas Grimegate gives and takes it'),
(7, 14828, 7936, 'Wowhead WoW Forever quest page: Gelvas Grimegate gives and takes it'),
(8, 14828, 7940, 'Wowhead WoW Forever quest page: Gelvas Grimegate gives and takes it'),
(9, 14828, 7981, 'Wowhead WoW Forever quest page: Gelvas Grimegate gives and takes it'),
(10, 15078, 8194, 'Wowhead WoW Forever quest page: Jang gives and takes it'),
(11, 15079, 8221, 'EG Link live, Icy Veins, Wowhead WoW Forever: Fishbot 5000 gives and takes it'),
(12, 15079, 8224, 'EG Link live, Icy Veins, Wowhead WoW Forever: Fishbot 5000 gives and takes it'),
(13, 15079, 8225, 'EG Link live, Icy Veins, Wowhead WoW Forever: Fishbot 5000 gives and takes it'),
(14, 15116, 8228, 'EG Link live, Icy Veins, Wowhead WoW Forever: Grinkle gives and takes it'),
(15, 15119, 8229, 'Icy Veins, Wowhead WoW Forever: Barrus gives and takes it');
UPDATE `everlake_build_stage` s SET s.`missing` = 1 WHERE NOT EXISTS (SELECT 1 FROM `creature_queststarter` t WHERE t.`id` = s.`id` AND t.`quest` = s.`quest`) AND NOT EXISTS (SELECT 1 FROM `everlake_import_rows` r WHERE r.`tbl` = 'creature_queststarter' AND r.`k1` = s.`id` AND r.`k2` = s.`quest`) AND EXISTS (SELECT 1 FROM `creature_template` c WHERE c.`entry` = s.`id`) AND EXISTS (SELECT 1 FROM `quest_template` q WHERE q.`ID` = s.`quest`);
INSERT INTO `creature_queststarter` (`id`, `quest`, `VerifiedBuild`) SELECT s.`id`, s.`quest`, 0 FROM `everlake_build_stage` s WHERE s.`missing` = 1 ORDER BY s.`n`;
INSERT INTO `everlake_import_rows` (`tbl`, `k1`, `k2`, `file`, `note`) SELECT 'creature_queststarter', s.`id`, s.`quest`, '2026_11_27_70_world_everlake_autocomplete_quest_givers.sql', s.`note` FROM `everlake_build_stage` s WHERE s.`missing` = 1;
DROP TEMPORARY TABLE `everlake_build_stage`;
COMMIT;


-- ===== Everlake 2026_11_27_71_world_everlake_saving_the_best_class_quests.sql =====
-- "Saving the Best for Last" for the classes the realm lacked: 84197-84199, 84201 (Alliance, Deliana 230319) and 84205,
-- 84206, 84209 (Horde, Mokvar 230317), and a giver and class for 84207 (Horde rogue), which had a quest row only.
-- 2026_11_27_71_world_everlake_saving_the_best_class_quests.sql: written by hand from the tracker's kept facts (2026-11-27).
--
-- Live Forever's Tier 0.5 head and chest upgrade: give Deliana or Mokvar your Dungeon Set 1 head and chest, get Forever's
-- own Tier 0.5 pieces. 2026_11_21_101 held these back because no source named a giver or ender and 84201 had no
-- title; Wowhead's Forever quest pages now name Deliana (84197-84201) and Mokvar (84205-84209) as giver and ender of
-- each, and Icy Veins' WoW Forever records give every quest's title, texts, objectives (with their ids), rewards,
-- levels and XP. Wowhead's item pages show players rewarded by 84199, 84201, 84206 and 84209.
-- Races as the realm's own copies of the series have them (Icy Veins' race masks lost their last digits). Class and
-- chain as the other 842xx quests: INFERRED from the old quest asking for the same pieces (9001/9014 mage, 9002
-- paladin, 9003/9009 priest, 9004/9010 rogue, 9005/9012 warlock; after 8997 Alliance, 8998 Horde).
-- Left out: the progress and reward texts (no record holds them for these ids).
-- Game names and text belong to Blizzard Entertainment.
--
-- Every added row is recorded in everlake_import_rows. Never edit this file once it is deployed: a later fix is a new
-- file. Running it again changes nothing. Not checked in game.

CREATE TEMPORARY TABLE IF NOT EXISTS `everlake_import_rows` (
  `tbl` varchar(64) NOT NULL COMMENT 'world table of the row',
  `k1` bigint NOT NULL COMMENT 'the row''s key, in the table''s primary key order',
  `k2` bigint NOT NULL DEFAULT '0',
  `k3` bigint NOT NULL DEFAULT '0',
  `k4` bigint NOT NULL DEFAULT '0',
  `file` varchar(200) NOT NULL COMMENT 'the update file that added the row',
  `note` varchar(255) NOT NULL DEFAULT '' COMMENT 'the sources that gave it',
  PRIMARY KEY (`tbl`, `k1`, `k2`, `k3`, `k4`),
  KEY `file` (`file`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Rows the Everlake world import added';
SET @EVERLAKE_FILE := '2026_11_27_71_world_everlake_saving_the_best_class_quests.sql';
START TRANSACTION;


-- 84197: Give Deliana your Magister's Crown and Magister's Robes.
SET @NOTE := 'Icy Veins WoW Forever record 84197; giver/ender Wowhead Forever quest page';
SET @MISSING := (SELECT COUNT(*) = 0 FROM `quest_template` WHERE `ID` = 84197);
INSERT INTO `quest_template` (`ID`, `QuestType`, `QuestSortID`, `QuestInfoID`, `RewardXPDifficulty`, `RewardXPMultiplier`, `RewardMoneyMultiplier`, `RewardArtifactXPMultiplier`, `Flags`, `RewardItem1`, `RewardAmount1`, `RewardItem2`, `RewardAmount2`, `RewardItem3`, `RewardAmount3`, `RewardItem4`, `RewardAmount4`, `RewardChoiceItemID1`, `RewardChoiceItemQuantity1`, `RewardChoiceItemID2`, `RewardChoiceItemQuantity2`, `RewardChoiceItemID3`, `RewardChoiceItemQuantity3`, `RewardChoiceItemID4`, `RewardChoiceItemQuantity4`, `RewardChoiceItemID5`, `RewardChoiceItemQuantity5`, `RewardChoiceItemID6`, `RewardChoiceItemQuantity6`, `RewardFactionCapIn1`, `RewardFactionCapIn2`, `RewardFactionCapIn3`, `RewardFactionCapIn4`, `RewardFactionCapIn5`, `AcceptedSoundKitID`, `CompleteSoundKitID`, `AllowableRaces`, `Expansion`, `LogTitle`, `LogDescription`, `QuestDescription`, `AreaDescription`, `QuestCompletionLog`, `VerifiedBuild`)
SELECT 84197, 2, 1537, 81, 2, 2, 1, 1, 8, 226935, 1, 226932, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 7, 7, 7, 7, 7, 890, 878, 6130900294268439629, -2, 'Saving the Best for Last', 'Give Deliana your Magister''s Crown and Magister''s Robes.', 'That''s an amazing story, $n! You have my thanks, and the heartfelt gratitude of all who were involved. Now maybe I''ll be able to sleep at night with both eyes shut.$B$BAs to your reward, I believe I have a few things that you''ll really enjoy.', '', '', 0 FROM DUAL WHERE @MISSING;
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `file`, `note`) SELECT 'quest_template', 84197, @EVERLAKE_FILE, @NOTE FROM DUAL WHERE @MISSING;
INSERT INTO `quest_objectives` (`ID`, `QuestID`, `Type`, `Order`, `StorageIndex`, `ObjectID`, `Amount`, `Flags`, `Description`, `VerifiedBuild`)
SELECT 452055, 84197, 1, 0, 0, 16686, 1, 32, '', 0 FROM DUAL WHERE @MISSING AND NOT EXISTS (SELECT 1 FROM `quest_objectives` WHERE `ID` = 452055);
INSERT INTO `quest_objectives` (`ID`, `QuestID`, `Type`, `Order`, `StorageIndex`, `ObjectID`, `Amount`, `Flags`, `Description`, `VerifiedBuild`)
SELECT 452056, 84197, 1, 1, 1, 16688, 1, 32, '', 0 FROM DUAL WHERE @MISSING AND NOT EXISTS (SELECT 1 FROM `quest_objectives` WHERE `ID` = 452056);
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `file`, `note`) SELECT 'quest_objectives', o.`ID`, @EVERLAKE_FILE, @NOTE FROM `quest_objectives` o WHERE @MISSING AND o.`QuestID` = 84197;
INSERT INTO `quest_classic_level` (`ID`, `QuestLevel`, `MinLevel`, `MaxLevel`) SELECT 84197, 60, 58, 0 FROM DUAL WHERE @MISSING AND NOT EXISTS (SELECT 1 FROM `quest_classic_level` WHERE `ID` = 84197);
INSERT INTO `quest_template_classic_level` (`ID`, `LevelType`, `QuestLevel`) SELECT 84197, 2, 60 FROM DUAL WHERE @MISSING AND NOT EXISTS (SELECT 1 FROM `quest_template_classic_level` WHERE `ID` = 84197);
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `k2`, `file`, `note`) SELECT 'quest_classic_level', 84197, 0, @EVERLAKE_FILE, @NOTE FROM DUAL WHERE @MISSING UNION ALL SELECT 'quest_template_classic_level', 84197, 2, @EVERLAKE_FILE, @NOTE FROM DUAL WHERE @MISSING;
SET @NOTE_A := 'INFERRED: mage class and chain of the old quest asking for the same pieces';
INSERT INTO `quest_template_addon` (`ID`, `AllowableClasses`, `PrevQuestID`, `NextQuestID`) SELECT 84197, 128, 8997, 0 FROM DUAL WHERE @MISSING AND NOT EXISTS (SELECT 1 FROM `quest_template_addon` WHERE `ID` = 84197);
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `file`, `note`) SELECT 'quest_template_addon', 84197, @EVERLAKE_FILE, @NOTE_A FROM DUAL WHERE @MISSING;
INSERT INTO `creature_queststarter` (`id`, `quest`, `VerifiedBuild`) SELECT 230319, 84197, 0 FROM DUAL WHERE @MISSING AND NOT EXISTS (SELECT 1 FROM `creature_queststarter` WHERE `id` = 230319 AND `quest` = 84197);
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `k2`, `file`, `note`) SELECT 'creature_queststarter', 230319, 84197, @EVERLAKE_FILE, 'Wowhead WoW Forever quest page' FROM DUAL WHERE @MISSING;
INSERT INTO `creature_questender` (`id`, `quest`, `VerifiedBuild`) SELECT 230319, 84197, 0 FROM DUAL WHERE @MISSING AND NOT EXISTS (SELECT 1 FROM `creature_questender` WHERE `id` = 230319 AND `quest` = 84197);
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `k2`, `file`, `note`) SELECT 'creature_questender', 230319, 84197, @EVERLAKE_FILE, 'Wowhead WoW Forever quest page' FROM DUAL WHERE @MISSING;

-- 84198: Give Deliana your Lightforge Helm and Lightforge Breastplate.
SET @NOTE := 'Icy Veins WoW Forever record 84198; giver/ender Wowhead Forever quest page';
SET @MISSING := (SELECT COUNT(*) = 0 FROM `quest_template` WHERE `ID` = 84198);
INSERT INTO `quest_template` (`ID`, `QuestType`, `QuestSortID`, `QuestInfoID`, `RewardXPDifficulty`, `RewardXPMultiplier`, `RewardMoneyMultiplier`, `RewardArtifactXPMultiplier`, `Flags`, `RewardItem1`, `RewardAmount1`, `RewardItem2`, `RewardAmount2`, `RewardItem3`, `RewardAmount3`, `RewardItem4`, `RewardAmount4`, `RewardChoiceItemID1`, `RewardChoiceItemQuantity1`, `RewardChoiceItemID2`, `RewardChoiceItemQuantity2`, `RewardChoiceItemID3`, `RewardChoiceItemQuantity3`, `RewardChoiceItemID4`, `RewardChoiceItemQuantity4`, `RewardChoiceItemID5`, `RewardChoiceItemQuantity5`, `RewardChoiceItemID6`, `RewardChoiceItemQuantity6`, `RewardFactionCapIn1`, `RewardFactionCapIn2`, `RewardFactionCapIn3`, `RewardFactionCapIn4`, `RewardFactionCapIn5`, `AcceptedSoundKitID`, `CompleteSoundKitID`, `AllowableRaces`, `Expansion`, `LogTitle`, `LogDescription`, `QuestDescription`, `AreaDescription`, `QuestCompletionLog`, `VerifiedBuild`)
SELECT 84198, 2, 1537, 81, 2, 2, 1, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 227390, 1, 227391, 1, 227392, 1, 0, 0, 0, 0, 0, 0, 7, 7, 7, 7, 7, 890, 878, 6130900294268439629, -2, 'Saving the Best for Last', 'Give Deliana your Lightforge Helm and Lightforge Breastplate.', 'That''s an amazing story, $n! You have my thanks, and the heartfelt gratitude of all who were involved. Now maybe I''ll be able to sleep at night with both eyes shut.$B$BAs to your reward, I believe I have a few things that you''ll really enjoy.', '', '', 0 FROM DUAL WHERE @MISSING;
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `file`, `note`) SELECT 'quest_template', 84198, @EVERLAKE_FILE, @NOTE FROM DUAL WHERE @MISSING;
INSERT INTO `quest_objectives` (`ID`, `QuestID`, `Type`, `Order`, `StorageIndex`, `ObjectID`, `Amount`, `Flags`, `Description`, `VerifiedBuild`)
SELECT 452059, 84198, 1, 0, 0, 16727, 1, 32, '', 0 FROM DUAL WHERE @MISSING AND NOT EXISTS (SELECT 1 FROM `quest_objectives` WHERE `ID` = 452059);
INSERT INTO `quest_objectives` (`ID`, `QuestID`, `Type`, `Order`, `StorageIndex`, `ObjectID`, `Amount`, `Flags`, `Description`, `VerifiedBuild`)
SELECT 452060, 84198, 1, 1, 1, 16726, 1, 32, '', 0 FROM DUAL WHERE @MISSING AND NOT EXISTS (SELECT 1 FROM `quest_objectives` WHERE `ID` = 452060);
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `file`, `note`) SELECT 'quest_objectives', o.`ID`, @EVERLAKE_FILE, @NOTE FROM `quest_objectives` o WHERE @MISSING AND o.`QuestID` = 84198;
INSERT INTO `quest_classic_level` (`ID`, `QuestLevel`, `MinLevel`, `MaxLevel`) SELECT 84198, 60, 58, 0 FROM DUAL WHERE @MISSING AND NOT EXISTS (SELECT 1 FROM `quest_classic_level` WHERE `ID` = 84198);
INSERT INTO `quest_template_classic_level` (`ID`, `LevelType`, `QuestLevel`) SELECT 84198, 2, 60 FROM DUAL WHERE @MISSING AND NOT EXISTS (SELECT 1 FROM `quest_template_classic_level` WHERE `ID` = 84198);
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `k2`, `file`, `note`) SELECT 'quest_classic_level', 84198, 0, @EVERLAKE_FILE, @NOTE FROM DUAL WHERE @MISSING UNION ALL SELECT 'quest_template_classic_level', 84198, 2, @EVERLAKE_FILE, @NOTE FROM DUAL WHERE @MISSING;
SET @NOTE_A := 'INFERRED: paladin class and chain of the old quest asking for the same pieces';
INSERT INTO `quest_template_addon` (`ID`, `AllowableClasses`, `PrevQuestID`, `NextQuestID`) SELECT 84198, 2, 8997, 0 FROM DUAL WHERE @MISSING AND NOT EXISTS (SELECT 1 FROM `quest_template_addon` WHERE `ID` = 84198);
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `file`, `note`) SELECT 'quest_template_addon', 84198, @EVERLAKE_FILE, @NOTE_A FROM DUAL WHERE @MISSING;
INSERT INTO `creature_queststarter` (`id`, `quest`, `VerifiedBuild`) SELECT 230319, 84198, 0 FROM DUAL WHERE @MISSING AND NOT EXISTS (SELECT 1 FROM `creature_queststarter` WHERE `id` = 230319 AND `quest` = 84198);
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `k2`, `file`, `note`) SELECT 'creature_queststarter', 230319, 84198, @EVERLAKE_FILE, 'Wowhead WoW Forever quest page' FROM DUAL WHERE @MISSING;
INSERT INTO `creature_questender` (`id`, `quest`, `VerifiedBuild`) SELECT 230319, 84198, 0 FROM DUAL WHERE @MISSING AND NOT EXISTS (SELECT 1 FROM `creature_questender` WHERE `id` = 230319 AND `quest` = 84198);
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `k2`, `file`, `note`) SELECT 'creature_questender', 230319, 84198, @EVERLAKE_FILE, 'Wowhead WoW Forever quest page' FROM DUAL WHERE @MISSING;

-- 84199: Give Deliana your Devout Crown and Devout Robe.
SET @NOTE := 'Icy Veins WoW Forever record 84199; giver/ender Wowhead Forever quest page';
SET @MISSING := (SELECT COUNT(*) = 0 FROM `quest_template` WHERE `ID` = 84199);
INSERT INTO `quest_template` (`ID`, `QuestType`, `QuestSortID`, `QuestInfoID`, `RewardXPDifficulty`, `RewardXPMultiplier`, `RewardMoneyMultiplier`, `RewardArtifactXPMultiplier`, `Flags`, `RewardItem1`, `RewardAmount1`, `RewardItem2`, `RewardAmount2`, `RewardItem3`, `RewardAmount3`, `RewardItem4`, `RewardAmount4`, `RewardChoiceItemID1`, `RewardChoiceItemQuantity1`, `RewardChoiceItemID2`, `RewardChoiceItemQuantity2`, `RewardChoiceItemID3`, `RewardChoiceItemQuantity3`, `RewardChoiceItemID4`, `RewardChoiceItemQuantity4`, `RewardChoiceItemID5`, `RewardChoiceItemQuantity5`, `RewardChoiceItemID6`, `RewardChoiceItemQuantity6`, `RewardFactionCapIn1`, `RewardFactionCapIn2`, `RewardFactionCapIn3`, `RewardFactionCapIn4`, `RewardFactionCapIn5`, `AcceptedSoundKitID`, `CompleteSoundKitID`, `AllowableRaces`, `Expansion`, `LogTitle`, `LogDescription`, `QuestDescription`, `AreaDescription`, `QuestCompletionLog`, `VerifiedBuild`)
SELECT 84199, 2, 1537, 81, 2, 2, 1, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 227393, 1, 227394, 1, 0, 0, 0, 0, 0, 0, 0, 0, 7, 7, 7, 7, 7, 890, 878, 6130900294268439629, -2, 'Saving the Best for Last', 'Give Deliana your Devout Crown and Devout Robe.', 'That''s an amazing story, $n! You have my thanks, and the heartfelt gratitude of all who were involved. Now maybe I''ll be able to sleep at night with both eyes shut.$B$BAs to your reward, I believe I have a few things that you''ll really enjoy.', '', '', 0 FROM DUAL WHERE @MISSING;
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `file`, `note`) SELECT 'quest_template', 84199, @EVERLAKE_FILE, @NOTE FROM DUAL WHERE @MISSING;
INSERT INTO `quest_objectives` (`ID`, `QuestID`, `Type`, `Order`, `StorageIndex`, `ObjectID`, `Amount`, `Flags`, `Description`, `VerifiedBuild`)
SELECT 452063, 84199, 1, 0, 0, 16693, 1, 32, '', 0 FROM DUAL WHERE @MISSING AND NOT EXISTS (SELECT 1 FROM `quest_objectives` WHERE `ID` = 452063);
INSERT INTO `quest_objectives` (`ID`, `QuestID`, `Type`, `Order`, `StorageIndex`, `ObjectID`, `Amount`, `Flags`, `Description`, `VerifiedBuild`)
SELECT 452064, 84199, 1, 1, 1, 16690, 1, 32, '', 0 FROM DUAL WHERE @MISSING AND NOT EXISTS (SELECT 1 FROM `quest_objectives` WHERE `ID` = 452064);
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `file`, `note`) SELECT 'quest_objectives', o.`ID`, @EVERLAKE_FILE, @NOTE FROM `quest_objectives` o WHERE @MISSING AND o.`QuestID` = 84199;
INSERT INTO `quest_classic_level` (`ID`, `QuestLevel`, `MinLevel`, `MaxLevel`) SELECT 84199, 60, 58, 0 FROM DUAL WHERE @MISSING AND NOT EXISTS (SELECT 1 FROM `quest_classic_level` WHERE `ID` = 84199);
INSERT INTO `quest_template_classic_level` (`ID`, `LevelType`, `QuestLevel`) SELECT 84199, 2, 60 FROM DUAL WHERE @MISSING AND NOT EXISTS (SELECT 1 FROM `quest_template_classic_level` WHERE `ID` = 84199);
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `k2`, `file`, `note`) SELECT 'quest_classic_level', 84199, 0, @EVERLAKE_FILE, @NOTE FROM DUAL WHERE @MISSING UNION ALL SELECT 'quest_template_classic_level', 84199, 2, @EVERLAKE_FILE, @NOTE FROM DUAL WHERE @MISSING;
SET @NOTE_A := 'INFERRED: priest class and chain of the old quest asking for the same pieces';
INSERT INTO `quest_template_addon` (`ID`, `AllowableClasses`, `PrevQuestID`, `NextQuestID`) SELECT 84199, 16, 8997, 0 FROM DUAL WHERE @MISSING AND NOT EXISTS (SELECT 1 FROM `quest_template_addon` WHERE `ID` = 84199);
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `file`, `note`) SELECT 'quest_template_addon', 84199, @EVERLAKE_FILE, @NOTE_A FROM DUAL WHERE @MISSING;
INSERT INTO `creature_queststarter` (`id`, `quest`, `VerifiedBuild`) SELECT 230319, 84199, 0 FROM DUAL WHERE @MISSING AND NOT EXISTS (SELECT 1 FROM `creature_queststarter` WHERE `id` = 230319 AND `quest` = 84199);
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `k2`, `file`, `note`) SELECT 'creature_queststarter', 230319, 84199, @EVERLAKE_FILE, 'Wowhead WoW Forever quest page' FROM DUAL WHERE @MISSING;
INSERT INTO `creature_questender` (`id`, `quest`, `VerifiedBuild`) SELECT 230319, 84199, 0 FROM DUAL WHERE @MISSING AND NOT EXISTS (SELECT 1 FROM `creature_questender` WHERE `id` = 230319 AND `quest` = 84199);
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `k2`, `file`, `note`) SELECT 'creature_questender', 230319, 84199, @EVERLAKE_FILE, 'Wowhead WoW Forever quest page' FROM DUAL WHERE @MISSING;

-- 84201: Give Deliana your Dreadmist Mask and Dreadmist Robe.
SET @NOTE := 'Icy Veins WoW Forever record 84201; giver/ender Wowhead Forever quest page';
SET @MISSING := (SELECT COUNT(*) = 0 FROM `quest_template` WHERE `ID` = 84201);
INSERT INTO `quest_template` (`ID`, `QuestType`, `QuestSortID`, `QuestInfoID`, `RewardXPDifficulty`, `RewardXPMultiplier`, `RewardMoneyMultiplier`, `RewardArtifactXPMultiplier`, `Flags`, `RewardItem1`, `RewardAmount1`, `RewardItem2`, `RewardAmount2`, `RewardItem3`, `RewardAmount3`, `RewardItem4`, `RewardAmount4`, `RewardChoiceItemID1`, `RewardChoiceItemQuantity1`, `RewardChoiceItemID2`, `RewardChoiceItemQuantity2`, `RewardChoiceItemID3`, `RewardChoiceItemQuantity3`, `RewardChoiceItemID4`, `RewardChoiceItemQuantity4`, `RewardChoiceItemID5`, `RewardChoiceItemQuantity5`, `RewardChoiceItemID6`, `RewardChoiceItemQuantity6`, `RewardFactionCapIn1`, `RewardFactionCapIn2`, `RewardFactionCapIn3`, `RewardFactionCapIn4`, `RewardFactionCapIn5`, `AcceptedSoundKitID`, `CompleteSoundKitID`, `AllowableRaces`, `Expansion`, `LogTitle`, `LogDescription`, `QuestDescription`, `AreaDescription`, `QuestCompletionLog`, `VerifiedBuild`)
SELECT 84201, 2, 1537, 81, 2, 2, 1, 1, 8, 226909, 1, 226906, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 7, 7, 7, 7, 7, 890, 878, 6130900294268439629, -2, 'Saving the Best for Last', 'Give Deliana your Dreadmist Mask and Dreadmist Robe.', 'That''s an amazing story, $n! You have my thanks, and the heartfelt gratitude of all who were involved. Now maybe I''ll be able to sleep at night with both eyes shut.$B$BAs to your reward, I believe I have a few things that you''ll really enjoy.', '', '', 0 FROM DUAL WHERE @MISSING;
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `file`, `note`) SELECT 'quest_template', 84201, @EVERLAKE_FILE, @NOTE FROM DUAL WHERE @MISSING;
INSERT INTO `quest_objectives` (`ID`, `QuestID`, `Type`, `Order`, `StorageIndex`, `ObjectID`, `Amount`, `Flags`, `Description`, `VerifiedBuild`)
SELECT 452071, 84201, 1, 0, 0, 16698, 1, 32, '', 0 FROM DUAL WHERE @MISSING AND NOT EXISTS (SELECT 1 FROM `quest_objectives` WHERE `ID` = 452071);
INSERT INTO `quest_objectives` (`ID`, `QuestID`, `Type`, `Order`, `StorageIndex`, `ObjectID`, `Amount`, `Flags`, `Description`, `VerifiedBuild`)
SELECT 452072, 84201, 1, 1, 1, 16700, 1, 32, '', 0 FROM DUAL WHERE @MISSING AND NOT EXISTS (SELECT 1 FROM `quest_objectives` WHERE `ID` = 452072);
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `file`, `note`) SELECT 'quest_objectives', o.`ID`, @EVERLAKE_FILE, @NOTE FROM `quest_objectives` o WHERE @MISSING AND o.`QuestID` = 84201;
INSERT INTO `quest_classic_level` (`ID`, `QuestLevel`, `MinLevel`, `MaxLevel`) SELECT 84201, 60, 58, 0 FROM DUAL WHERE @MISSING AND NOT EXISTS (SELECT 1 FROM `quest_classic_level` WHERE `ID` = 84201);
INSERT INTO `quest_template_classic_level` (`ID`, `LevelType`, `QuestLevel`) SELECT 84201, 2, 60 FROM DUAL WHERE @MISSING AND NOT EXISTS (SELECT 1 FROM `quest_template_classic_level` WHERE `ID` = 84201);
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `k2`, `file`, `note`) SELECT 'quest_classic_level', 84201, 0, @EVERLAKE_FILE, @NOTE FROM DUAL WHERE @MISSING UNION ALL SELECT 'quest_template_classic_level', 84201, 2, @EVERLAKE_FILE, @NOTE FROM DUAL WHERE @MISSING;
SET @NOTE_A := 'INFERRED: warlock class and chain of the old quest asking for the same pieces';
INSERT INTO `quest_template_addon` (`ID`, `AllowableClasses`, `PrevQuestID`, `NextQuestID`) SELECT 84201, 256, 8997, 0 FROM DUAL WHERE @MISSING AND NOT EXISTS (SELECT 1 FROM `quest_template_addon` WHERE `ID` = 84201);
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `file`, `note`) SELECT 'quest_template_addon', 84201, @EVERLAKE_FILE, @NOTE_A FROM DUAL WHERE @MISSING;
INSERT INTO `creature_queststarter` (`id`, `quest`, `VerifiedBuild`) SELECT 230319, 84201, 0 FROM DUAL WHERE @MISSING AND NOT EXISTS (SELECT 1 FROM `creature_queststarter` WHERE `id` = 230319 AND `quest` = 84201);
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `k2`, `file`, `note`) SELECT 'creature_queststarter', 230319, 84201, @EVERLAKE_FILE, 'Wowhead WoW Forever quest page' FROM DUAL WHERE @MISSING;
INSERT INTO `creature_questender` (`id`, `quest`, `VerifiedBuild`) SELECT 230319, 84201, 0 FROM DUAL WHERE @MISSING AND NOT EXISTS (SELECT 1 FROM `creature_questender` WHERE `id` = 230319 AND `quest` = 84201);
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `k2`, `file`, `note`) SELECT 'creature_questender', 230319, 84201, @EVERLAKE_FILE, 'Wowhead WoW Forever quest page' FROM DUAL WHERE @MISSING;

-- 84205: Give Mokvar your Magister's Crown and Magister's Robes.
SET @NOTE := 'Icy Veins WoW Forever record 84205; giver/ender Wowhead Forever quest page';
SET @MISSING := (SELECT COUNT(*) = 0 FROM `quest_template` WHERE `ID` = 84205);
INSERT INTO `quest_template` (`ID`, `QuestType`, `QuestSortID`, `QuestInfoID`, `RewardXPDifficulty`, `RewardXPMultiplier`, `RewardMoneyMultiplier`, `RewardArtifactXPMultiplier`, `Flags`, `RewardItem1`, `RewardAmount1`, `RewardItem2`, `RewardAmount2`, `RewardItem3`, `RewardAmount3`, `RewardItem4`, `RewardAmount4`, `RewardChoiceItemID1`, `RewardChoiceItemQuantity1`, `RewardChoiceItemID2`, `RewardChoiceItemQuantity2`, `RewardChoiceItemID3`, `RewardChoiceItemQuantity3`, `RewardChoiceItemID4`, `RewardChoiceItemQuantity4`, `RewardChoiceItemID5`, `RewardChoiceItemQuantity5`, `RewardChoiceItemID6`, `RewardChoiceItemQuantity6`, `RewardFactionCapIn1`, `RewardFactionCapIn2`, `RewardFactionCapIn3`, `RewardFactionCapIn4`, `RewardFactionCapIn5`, `AcceptedSoundKitID`, `CompleteSoundKitID`, `AllowableRaces`, `Expansion`, `LogTitle`, `LogDescription`, `QuestDescription`, `AreaDescription`, `QuestCompletionLog`, `VerifiedBuild`)
SELECT 84205, 2, 1637, 81, 2, 1, 1, 1, 8, 226935, 1, 226932, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 7, 7, 7, 7, 7, 890, 878, 12261800583900083616, -2, 'Saving the Best for Last', 'Give Mokvar your Magister''s Crown and Magister''s Robes.', 'A truly amazing story, $n! You have my thanks, and the heartfelt gratitude of all who were involved, I can assure you. Through your efforts we are delivered from the mistakes of our past.$B$BAs to your reward, I believe I have a few things that you have definitely earned and will truly enjoy.', '', '', 0 FROM DUAL WHERE @MISSING;
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `file`, `note`) SELECT 'quest_template', 84205, @EVERLAKE_FILE, @NOTE FROM DUAL WHERE @MISSING;
INSERT INTO `quest_objectives` (`ID`, `QuestID`, `Type`, `Order`, `StorageIndex`, `ObjectID`, `Amount`, `Flags`, `Description`, `VerifiedBuild`)
SELECT 452087, 84205, 1, 0, 0, 16686, 1, 32, '', 0 FROM DUAL WHERE @MISSING AND NOT EXISTS (SELECT 1 FROM `quest_objectives` WHERE `ID` = 452087);
INSERT INTO `quest_objectives` (`ID`, `QuestID`, `Type`, `Order`, `StorageIndex`, `ObjectID`, `Amount`, `Flags`, `Description`, `VerifiedBuild`)
SELECT 452088, 84205, 1, 1, 1, 16688, 1, 32, '', 0 FROM DUAL WHERE @MISSING AND NOT EXISTS (SELECT 1 FROM `quest_objectives` WHERE `ID` = 452088);
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `file`, `note`) SELECT 'quest_objectives', o.`ID`, @EVERLAKE_FILE, @NOTE FROM `quest_objectives` o WHERE @MISSING AND o.`QuestID` = 84205;
INSERT INTO `quest_classic_level` (`ID`, `QuestLevel`, `MinLevel`, `MaxLevel`) SELECT 84205, 60, 58, 0 FROM DUAL WHERE @MISSING AND NOT EXISTS (SELECT 1 FROM `quest_classic_level` WHERE `ID` = 84205);
INSERT INTO `quest_template_classic_level` (`ID`, `LevelType`, `QuestLevel`) SELECT 84205, 2, 60 FROM DUAL WHERE @MISSING AND NOT EXISTS (SELECT 1 FROM `quest_template_classic_level` WHERE `ID` = 84205);
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `k2`, `file`, `note`) SELECT 'quest_classic_level', 84205, 0, @EVERLAKE_FILE, @NOTE FROM DUAL WHERE @MISSING UNION ALL SELECT 'quest_template_classic_level', 84205, 2, @EVERLAKE_FILE, @NOTE FROM DUAL WHERE @MISSING;
SET @NOTE_A := 'INFERRED: mage class and chain of the old quest asking for the same pieces';
INSERT INTO `quest_template_addon` (`ID`, `AllowableClasses`, `PrevQuestID`, `NextQuestID`) SELECT 84205, 128, 8998, 0 FROM DUAL WHERE @MISSING AND NOT EXISTS (SELECT 1 FROM `quest_template_addon` WHERE `ID` = 84205);
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `file`, `note`) SELECT 'quest_template_addon', 84205, @EVERLAKE_FILE, @NOTE_A FROM DUAL WHERE @MISSING;
INSERT INTO `creature_queststarter` (`id`, `quest`, `VerifiedBuild`) SELECT 230317, 84205, 0 FROM DUAL WHERE @MISSING AND NOT EXISTS (SELECT 1 FROM `creature_queststarter` WHERE `id` = 230317 AND `quest` = 84205);
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `k2`, `file`, `note`) SELECT 'creature_queststarter', 230317, 84205, @EVERLAKE_FILE, 'Wowhead WoW Forever quest page' FROM DUAL WHERE @MISSING;
INSERT INTO `creature_questender` (`id`, `quest`, `VerifiedBuild`) SELECT 230317, 84205, 0 FROM DUAL WHERE @MISSING AND NOT EXISTS (SELECT 1 FROM `creature_questender` WHERE `id` = 230317 AND `quest` = 84205);
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `k2`, `file`, `note`) SELECT 'creature_questender', 230317, 84205, @EVERLAKE_FILE, 'Wowhead WoW Forever quest page' FROM DUAL WHERE @MISSING;

-- 84206: Give Mokvar your Devout Crown and Devout Robe.
SET @NOTE := 'Icy Veins WoW Forever record 84206; giver/ender Wowhead Forever quest page';
SET @MISSING := (SELECT COUNT(*) = 0 FROM `quest_template` WHERE `ID` = 84206);
INSERT INTO `quest_template` (`ID`, `QuestType`, `QuestSortID`, `QuestInfoID`, `RewardXPDifficulty`, `RewardXPMultiplier`, `RewardMoneyMultiplier`, `RewardArtifactXPMultiplier`, `Flags`, `RewardItem1`, `RewardAmount1`, `RewardItem2`, `RewardAmount2`, `RewardItem3`, `RewardAmount3`, `RewardItem4`, `RewardAmount4`, `RewardChoiceItemID1`, `RewardChoiceItemQuantity1`, `RewardChoiceItemID2`, `RewardChoiceItemQuantity2`, `RewardChoiceItemID3`, `RewardChoiceItemQuantity3`, `RewardChoiceItemID4`, `RewardChoiceItemQuantity4`, `RewardChoiceItemID5`, `RewardChoiceItemQuantity5`, `RewardChoiceItemID6`, `RewardChoiceItemQuantity6`, `RewardFactionCapIn1`, `RewardFactionCapIn2`, `RewardFactionCapIn3`, `RewardFactionCapIn4`, `RewardFactionCapIn5`, `AcceptedSoundKitID`, `CompleteSoundKitID`, `AllowableRaces`, `Expansion`, `LogTitle`, `LogDescription`, `QuestDescription`, `AreaDescription`, `QuestCompletionLog`, `VerifiedBuild`)
SELECT 84206, 2, 1637, 81, 2, 1, 1, 1, 8, 0, 0, 0, 0, 0, 0, 0, 0, 227393, 1, 227394, 1, 0, 0, 0, 0, 0, 0, 0, 0, 7, 7, 7, 7, 7, 890, 878, 12261800583900083616, -2, 'Saving the Best for Last', 'Give Mokvar your Devout Crown and Devout Robe.', 'A truly amazing story, $n! You have my thanks, and the heartfelt gratitude of all who were involved, I can assure you. Through your efforts we are delivered from the mistakes of our past.$B$BAs to your reward, I believe I have a few things that you have definitely earned and will truly enjoy.', '', '', 0 FROM DUAL WHERE @MISSING;
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `file`, `note`) SELECT 'quest_template', 84206, @EVERLAKE_FILE, @NOTE FROM DUAL WHERE @MISSING;
INSERT INTO `quest_objectives` (`ID`, `QuestID`, `Type`, `Order`, `StorageIndex`, `ObjectID`, `Amount`, `Flags`, `Description`, `VerifiedBuild`)
SELECT 452091, 84206, 1, 0, 0, 16693, 1, 32, '', 0 FROM DUAL WHERE @MISSING AND NOT EXISTS (SELECT 1 FROM `quest_objectives` WHERE `ID` = 452091);
INSERT INTO `quest_objectives` (`ID`, `QuestID`, `Type`, `Order`, `StorageIndex`, `ObjectID`, `Amount`, `Flags`, `Description`, `VerifiedBuild`)
SELECT 452092, 84206, 1, 1, 1, 16690, 1, 32, '', 0 FROM DUAL WHERE @MISSING AND NOT EXISTS (SELECT 1 FROM `quest_objectives` WHERE `ID` = 452092);
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `file`, `note`) SELECT 'quest_objectives', o.`ID`, @EVERLAKE_FILE, @NOTE FROM `quest_objectives` o WHERE @MISSING AND o.`QuestID` = 84206;
INSERT INTO `quest_classic_level` (`ID`, `QuestLevel`, `MinLevel`, `MaxLevel`) SELECT 84206, 60, 58, 0 FROM DUAL WHERE @MISSING AND NOT EXISTS (SELECT 1 FROM `quest_classic_level` WHERE `ID` = 84206);
INSERT INTO `quest_template_classic_level` (`ID`, `LevelType`, `QuestLevel`) SELECT 84206, 2, 60 FROM DUAL WHERE @MISSING AND NOT EXISTS (SELECT 1 FROM `quest_template_classic_level` WHERE `ID` = 84206);
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `k2`, `file`, `note`) SELECT 'quest_classic_level', 84206, 0, @EVERLAKE_FILE, @NOTE FROM DUAL WHERE @MISSING UNION ALL SELECT 'quest_template_classic_level', 84206, 2, @EVERLAKE_FILE, @NOTE FROM DUAL WHERE @MISSING;
SET @NOTE_A := 'INFERRED: priest class and chain of the old quest asking for the same pieces';
INSERT INTO `quest_template_addon` (`ID`, `AllowableClasses`, `PrevQuestID`, `NextQuestID`) SELECT 84206, 16, 8998, 0 FROM DUAL WHERE @MISSING AND NOT EXISTS (SELECT 1 FROM `quest_template_addon` WHERE `ID` = 84206);
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `file`, `note`) SELECT 'quest_template_addon', 84206, @EVERLAKE_FILE, @NOTE_A FROM DUAL WHERE @MISSING;
INSERT INTO `creature_queststarter` (`id`, `quest`, `VerifiedBuild`) SELECT 230317, 84206, 0 FROM DUAL WHERE @MISSING AND NOT EXISTS (SELECT 1 FROM `creature_queststarter` WHERE `id` = 230317 AND `quest` = 84206);
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `k2`, `file`, `note`) SELECT 'creature_queststarter', 230317, 84206, @EVERLAKE_FILE, 'Wowhead WoW Forever quest page' FROM DUAL WHERE @MISSING;
INSERT INTO `creature_questender` (`id`, `quest`, `VerifiedBuild`) SELECT 230317, 84206, 0 FROM DUAL WHERE @MISSING AND NOT EXISTS (SELECT 1 FROM `creature_questender` WHERE `id` = 230317 AND `quest` = 84206);
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `k2`, `file`, `note`) SELECT 'creature_questender', 230317, 84206, @EVERLAKE_FILE, 'Wowhead WoW Forever quest page' FROM DUAL WHERE @MISSING;

-- 84209: Give Mokvar your Dreadmist Mask and Dreadmist Robe.
SET @NOTE := 'Icy Veins WoW Forever record 84209; giver/ender Wowhead Forever quest page';
SET @MISSING := (SELECT COUNT(*) = 0 FROM `quest_template` WHERE `ID` = 84209);
INSERT INTO `quest_template` (`ID`, `QuestType`, `QuestSortID`, `QuestInfoID`, `RewardXPDifficulty`, `RewardXPMultiplier`, `RewardMoneyMultiplier`, `RewardArtifactXPMultiplier`, `Flags`, `RewardItem1`, `RewardAmount1`, `RewardItem2`, `RewardAmount2`, `RewardItem3`, `RewardAmount3`, `RewardItem4`, `RewardAmount4`, `RewardChoiceItemID1`, `RewardChoiceItemQuantity1`, `RewardChoiceItemID2`, `RewardChoiceItemQuantity2`, `RewardChoiceItemID3`, `RewardChoiceItemQuantity3`, `RewardChoiceItemID4`, `RewardChoiceItemQuantity4`, `RewardChoiceItemID5`, `RewardChoiceItemQuantity5`, `RewardChoiceItemID6`, `RewardChoiceItemQuantity6`, `RewardFactionCapIn1`, `RewardFactionCapIn2`, `RewardFactionCapIn3`, `RewardFactionCapIn4`, `RewardFactionCapIn5`, `AcceptedSoundKitID`, `CompleteSoundKitID`, `AllowableRaces`, `Expansion`, `LogTitle`, `LogDescription`, `QuestDescription`, `AreaDescription`, `QuestCompletionLog`, `VerifiedBuild`)
SELECT 84209, 2, 1637, 81, 2, 1, 1, 1, 8, 226909, 1, 226906, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 7, 7, 7, 7, 7, 890, 878, 12261800583900083616, -2, 'Saving the Best for Last', 'Give Mokvar your Dreadmist Mask and Dreadmist Robe.', 'A truly amazing story, $n! You have my thanks, and the heartfelt gratitude of all who were involved, I can assure you. Through your efforts we are delivered from the mistakes of our past.$B$BAs to your reward, I believe I have a few things that you have definitely earned and will truly enjoy.', '', '', 0 FROM DUAL WHERE @MISSING;
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `file`, `note`) SELECT 'quest_template', 84209, @EVERLAKE_FILE, @NOTE FROM DUAL WHERE @MISSING;
INSERT INTO `quest_objectives` (`ID`, `QuestID`, `Type`, `Order`, `StorageIndex`, `ObjectID`, `Amount`, `Flags`, `Description`, `VerifiedBuild`)
SELECT 452103, 84209, 1, 0, 0, 16698, 1, 32, '', 0 FROM DUAL WHERE @MISSING AND NOT EXISTS (SELECT 1 FROM `quest_objectives` WHERE `ID` = 452103);
INSERT INTO `quest_objectives` (`ID`, `QuestID`, `Type`, `Order`, `StorageIndex`, `ObjectID`, `Amount`, `Flags`, `Description`, `VerifiedBuild`)
SELECT 452104, 84209, 1, 1, 1, 16700, 1, 32, '', 0 FROM DUAL WHERE @MISSING AND NOT EXISTS (SELECT 1 FROM `quest_objectives` WHERE `ID` = 452104);
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `file`, `note`) SELECT 'quest_objectives', o.`ID`, @EVERLAKE_FILE, @NOTE FROM `quest_objectives` o WHERE @MISSING AND o.`QuestID` = 84209;
INSERT INTO `quest_classic_level` (`ID`, `QuestLevel`, `MinLevel`, `MaxLevel`) SELECT 84209, 60, 58, 0 FROM DUAL WHERE @MISSING AND NOT EXISTS (SELECT 1 FROM `quest_classic_level` WHERE `ID` = 84209);
INSERT INTO `quest_template_classic_level` (`ID`, `LevelType`, `QuestLevel`) SELECT 84209, 2, 60 FROM DUAL WHERE @MISSING AND NOT EXISTS (SELECT 1 FROM `quest_template_classic_level` WHERE `ID` = 84209);
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `k2`, `file`, `note`) SELECT 'quest_classic_level', 84209, 0, @EVERLAKE_FILE, @NOTE FROM DUAL WHERE @MISSING UNION ALL SELECT 'quest_template_classic_level', 84209, 2, @EVERLAKE_FILE, @NOTE FROM DUAL WHERE @MISSING;
SET @NOTE_A := 'INFERRED: warlock class and chain of the old quest asking for the same pieces';
INSERT INTO `quest_template_addon` (`ID`, `AllowableClasses`, `PrevQuestID`, `NextQuestID`) SELECT 84209, 256, 8998, 0 FROM DUAL WHERE @MISSING AND NOT EXISTS (SELECT 1 FROM `quest_template_addon` WHERE `ID` = 84209);
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `file`, `note`) SELECT 'quest_template_addon', 84209, @EVERLAKE_FILE, @NOTE_A FROM DUAL WHERE @MISSING;
INSERT INTO `creature_queststarter` (`id`, `quest`, `VerifiedBuild`) SELECT 230317, 84209, 0 FROM DUAL WHERE @MISSING AND NOT EXISTS (SELECT 1 FROM `creature_queststarter` WHERE `id` = 230317 AND `quest` = 84209);
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `k2`, `file`, `note`) SELECT 'creature_queststarter', 230317, 84209, @EVERLAKE_FILE, 'Wowhead WoW Forever quest page' FROM DUAL WHERE @MISSING;
INSERT INTO `creature_questender` (`id`, `quest`, `VerifiedBuild`) SELECT 230317, 84209, 0 FROM DUAL WHERE @MISSING AND NOT EXISTS (SELECT 1 FROM `creature_questender` WHERE `id` = 230317 AND `quest` = 84209);
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `k2`, `file`, `note`) SELECT 'creature_questender', 230317, 84209, @EVERLAKE_FILE, 'Wowhead WoW Forever quest page' FROM DUAL WHERE @MISSING;

-- 84207 (Horde rogue, Shadowcraft Cap and Tunic): the realm has its quest row but no class, chain, giver or ender
SET @HAS := (SELECT COUNT(*) = 1 FROM `quest_template` WHERE `ID` = 84207);
INSERT INTO `quest_template_addon` (`ID`, `AllowableClasses`, `PrevQuestID`, `NextQuestID`) SELECT 84207, 8, 8998, 0 FROM DUAL WHERE @HAS AND NOT EXISTS (SELECT 1 FROM `quest_template_addon` WHERE `ID` = 84207) AND NOT EXISTS (SELECT 1 FROM `everlake_import_rows` WHERE `tbl` = 'quest_template_addon' AND `k1` = 84207);
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `file`, `note`) SELECT 'quest_template_addon', 84207, @EVERLAKE_FILE, 'INFERRED: rogue class and chain of the old quest 9010' FROM `quest_template_addon` WHERE `ID` = 84207 AND `AllowableClasses` = 8 AND `PrevQuestID` = 8998;
INSERT INTO `creature_queststarter` (`id`, `quest`, `VerifiedBuild`) SELECT 230317, 84207, 0 FROM DUAL WHERE @HAS AND NOT EXISTS (SELECT 1 FROM `creature_queststarter` WHERE `quest` = 84207) AND NOT EXISTS (SELECT 1 FROM `everlake_import_rows` WHERE `tbl` = 'creature_queststarter' AND `k2` = 84207);
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `k2`, `file`, `note`) SELECT 'creature_queststarter', 230317, 84207, @EVERLAKE_FILE, 'Wowhead WoW Forever quest page' FROM `creature_queststarter` WHERE `id` = 230317 AND `quest` = 84207;
INSERT INTO `creature_questender` (`id`, `quest`, `VerifiedBuild`) SELECT 230317, 84207, 0 FROM DUAL WHERE @HAS AND NOT EXISTS (SELECT 1 FROM `creature_questender` WHERE `quest` = 84207) AND NOT EXISTS (SELECT 1 FROM `everlake_import_rows` WHERE `tbl` = 'creature_questender' AND `k2` = 84207);
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `k2`, `file`, `note`) SELECT 'creature_questender', 230317, 84207, @EVERLAKE_FILE, 'Wowhead WoW Forever quest page' FROM `creature_questender` WHERE `id` = 230317 AND `quest` = 84207;

COMMIT;


-- ===== Everlake 2026_11_27_80_world_everlake_shadowy_assassin_stealth.sql =====
-- Mobs that are stealthed on live but stand visible on the realm. First found on 2434 Shadowy Assassin (Syndicate,
-- 37-38, Southshore): Marshal Redpath 2263 and the Southshore guards saw them and killed them over and over.
-- 2026_11_27_80_world_everlake_shadowy_assassin_stealth.sql: written by hand, not tried in game (2026-11-27).
--
-- How live does it (sources, the tracker's tables):
--   Wowhead WoW Forever npc 2434 abilities: 1785 Stealth, 744 Poison, 1604 Dazed.
--   Wowhead map + EG Link live recording + NorgannonDB: they stand in and around Southshore (zone 267, ~50,57), which is
--   where the realm's six spawns are (91524001-91524006, AnoCore restore). VMaNGOS, AzerothCore and TrinityCore place
--   none, so these six are the only ones.
-- The realm: creature_template_addon 2434 auras '3616' (Poison Proc), no stealth, no stealth in its SmartAI.
--
-- The same check over the whole realm (Wowhead WoW Forever npc abilities with a stealth spell, against the realm's
-- template auras, spawn auras and SmartAI casts):
--   a) 25 spawns whose own creature_addon row has empty auras. The core takes a spawn's addon row INSTEAD of the
--      template's (Creature::GetCreatureAddon), so their template stealth never goes on, and their SmartAI casts none:
--      Razormane Stalker 3457 (4), Deviate Stalker 3634 (2), Fallenroot Shadowstalker 4798 (13), Razorfen Stalker 6035
--      (1), Jadefire Shadowstalker 7110 (2), Putridus Shadowstalker 11792 (3), Hungry Bandit 252802 (1: 43000289; its
--      SmartAI re-casts Sneak only in combat). Their rows keep their paths; the auras get the template's.
--   b) Creatures with no stealth anywhere (no template addon row, no spawn addon rows, no AI): Wowhead lists Sneak 22766 for
--      Zulian Stalker 15067, Legashi Blackguard 236876, Nightsaber Guardian 249493, Dragonmaw Infiltrator 271346, and
--      Stealth 1784 for Wormwing Ambusher 249222. They get a template addon row with that aura.
--   c) Rares and quest creatures, looked at one by one: Tunnelweb Matriarch 250034 (rare elite ambush spider, Sneak
--      22766; its SmartAI only casts Web), Zarrat Wormwing 260826 (the named Wormwing Ambusher, Stealth 1784), and the
--      kittens Solstice 255685 and Whisperfur 255771 of Kits and Cats 93615 ("Find Shalla'kal's kittens", Sneak 22766;
--      Wowhead lists none for the third kitten, Brie 255773, so the hiding is per kitten) get the same template row.
--   d) A second pass over every idle stealth Wowhead lists (Stealth, Prowl, Sneak, Faded, Hide, Shadowmeld, Greater
--      Invisibility and Forever's own stealth spells, not Vanish or timed ones): Thicket Lurker 260800 (6, dungeon 2998;
--      Stealth 1286462, its SmartAI casts it only in combat) and Burrow Beetle 256714 (Stealth 1270035) get a template row.
--      Tamable cats that list only the hunter-pet Prowl ranks (Wowhead files those under the hunter class: what they
--      teach) are left out, and so are the quest NPCs Anastasia Miller 266847 and Deathstalker Masoj 270438.
--   Left out: Colonel Kurzen 813, whose VMaNGOS fight script already goes into stealth mid-fight (Smoke Bomb, Garrote
--   from stealth), and Perith Stormhoof 272203, giver of the escort The Longwalkers 98430: stealthed at rest he would
--   be hidden from the players who must find him; his Sneak is most likely used on the way out.
--
-- Rows for 2434: Stealth 1785 added to the template addon auras beside Poison Proc, so it is on at spawn and again after
-- evading. Only changed while the auras are still '3616'. Every change is recorded in everlake_import_rows.
-- Never edit this file once it is deployed: a later fix is a new file. Running it again changes nothing.

CREATE TEMPORARY TABLE IF NOT EXISTS `everlake_import_rows` (
  `tbl` varchar(64) NOT NULL COMMENT 'world table of the row',
  `k1` bigint NOT NULL COMMENT 'the row''s key, in the table''s primary key order',
  `k2` bigint NOT NULL DEFAULT '0',
  `k3` bigint NOT NULL DEFAULT '0',
  `k4` bigint NOT NULL DEFAULT '0',
  `file` varchar(200) NOT NULL COMMENT 'the update file that added the row',
  `note` varchar(255) NOT NULL DEFAULT '' COMMENT 'the sources that gave it',
  PRIMARY KEY (`tbl`, `k1`, `k2`, `k3`, `k4`),
  KEY `file` (`file`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Rows the Everlake world import added';
SET @EVERLAKE_FILE := '2026_11_27_80_world_everlake_shadowy_assassin_stealth.sql';

START TRANSACTION;

UPDATE `creature_template_addon` a
SET a.`auras` = '3616 1785'
WHERE a.`entry` = 2434 AND a.`auras` = '3616';

INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `k2`, `k3`, `k4`, `file`, `note`)
SELECT 'creature_template_addon', 2434, 0, 0, 0, @EVERLAKE_FILE, 'auras 3616 -> 3616 1785 (Stealth); Wowhead Forever npc 2434 ability 1785'
FROM `creature_template_addon` a WHERE a.`entry` = 2434 AND a.`auras` = '3616 1785';


-- a) spawn rows with empty auras take their template's stealth
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `k2`, `k3`, `k4`, `file`, `note`)
SELECT 'creature_addon', ca.`guid`, 0, 0, 0, @EVERLAKE_FILE, CONCAT('auras empty -> template ', t.`auras`, ' (stealth; Wowhead Forever npc ', c.`id`, ')')
FROM `creature_addon` ca JOIN `creature` c ON c.`guid` = ca.`guid` JOIN `creature_template_addon` t ON t.`entry` = c.`id`
WHERE c.`id` IN (3457, 3634, 4798, 6035, 7110, 11792, 252802) AND IFNULL(ca.`auras`, '') = ''
  AND t.`auras` REGEXP '(^| )(22766|6408|5916)( |$)';
UPDATE `creature_addon` ca JOIN `creature` c ON c.`guid` = ca.`guid` JOIN `creature_template_addon` t ON t.`entry` = c.`id`
SET ca.`auras` = t.`auras`
WHERE c.`id` IN (3457, 3634, 4798, 6035, 7110, 11792, 252802) AND IFNULL(ca.`auras`, '') = ''
  AND t.`auras` REGEXP '(^| )(22766|6408|5916)( |$)';

-- b) + c) creatures with no stealth at all get a template addon row with Wowhead's stealth spell
DROP TEMPORARY TABLE IF EXISTS `everlake_build_stage`;
CREATE TEMPORARY TABLE `everlake_build_stage` (`entry` INT UNSIGNED NOT NULL PRIMARY KEY, `auras` VARCHAR(32) NOT NULL, `note` VARCHAR(255) NOT NULL);
INSERT INTO `everlake_build_stage` (`entry`, `auras`, `note`) VALUES
(15067, '22766', 'Wowhead Forever npc 15067 ability 22766 Sneak (Zulian Stalker)'),
(236876, '22766', 'Wowhead Forever npc 236876 ability 22766 Sneak (Legashi Blackguard)'),
(249222, '1784', 'Wowhead Forever npc 249222 ability 1784 Stealth (Wormwing Ambusher)'),
(249493, '22766', 'Wowhead Forever npc 249493 ability 22766 Sneak (Nightsaber Guardian)'),
(271346, '22766', 'Wowhead Forever npc 271346 ability 22766 Sneak (Dragonmaw Infiltrator)'),
(250034, '22766', 'Wowhead Forever npc 250034 ability 22766 Sneak (Tunnelweb Matriarch, rare elite)'),
(260826, '1784', 'Wowhead Forever npc 260826 ability 1784 Stealth (Zarrat Wormwing)'),
(255685, '22766', 'Wowhead Forever npc 255685 ability 22766 Sneak (Solstice, Kits and Cats 93615)'),
(255771, '22766', 'Wowhead Forever npc 255771 ability 22766 Sneak (Whisperfur, Kits and Cats 93615)'),
(260800, '1286462', 'Wowhead Forever npc 260800 ability 1286462 Stealth (Thicket Lurker; its SmartAI casts it only in combat)'),
(256714, '1270035', 'Wowhead Forever npc 256714 ability 1270035 Stealth (Burrow Beetle)');
DELETE s FROM `everlake_build_stage` s
WHERE NOT EXISTS (SELECT 1 FROM `creature_template` t WHERE t.`entry` = s.`entry`)
   OR EXISTS (SELECT 1 FROM `creature_template_addon` a WHERE a.`entry` = s.`entry`);
INSERT INTO `creature_template_addon` (`entry`, `auras`) SELECT s.`entry`, s.`auras` FROM `everlake_build_stage` s;
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `k2`, `k3`, `k4`, `file`, `note`)
SELECT 'creature_template_addon', s.`entry`, 0, 0, 0, @EVERLAKE_FILE, s.`note` FROM `everlake_build_stage` s;
DROP TEMPORARY TABLE `everlake_build_stage`;

COMMIT;


-- ===== Everlake 2026_11_28_00_world_everlake_drop_redundant_event_givers.sql =====
-- Takes back six giver rows 2026_11_27_70_world_everlake_autocomplete_quest_givers.sql added that the realm did not need.
-- 2026_11_28_00_world_everlake_drop_redundant_event_givers.sql
-- Apprentice Angler 8194 (Jang 15078), the Stranglethorn rare fish 8221, 8224, 8225 (Fishbot 5000 15079) and
-- Could I get a Fishing Flier? 8228 (Grinkle 15116), 8229 (Barrus 15119) were already offered while their game event
-- runs: game_event_creature_quest gives them to these creatures during events 40 (the fishing tournament) and 14.
-- The plain rows were harmless (the creatures stand only during those events) but say nothing the realm needed.
-- The nine Darkmoon Faire ticket prizes stay: no game event offers them.
-- Only rows that file added and recorded are removed, and only while the event's own row is still there.
-- Running it again changes nothing.
START TRANSACTION;
DELETE s FROM `creature_queststarter` s
JOIN `everlake_import_rows` r ON r.`tbl` = 'creature_queststarter' AND r.`k1` = s.`id` AND r.`k2` = s.`quest`
  AND r.`file` = '2026_11_27_70_world_everlake_autocomplete_quest_givers.sql'
JOIN `game_event_creature_quest` g ON g.`id` = s.`id` AND g.`quest` = s.`quest`
WHERE (s.`id`, s.`quest`) IN ((15078, 8194), (15079, 8221), (15079, 8224), (15079, 8225), (15116, 8228), (15119, 8229));
DELETE r FROM `everlake_import_rows` r
WHERE r.`tbl` = 'creature_queststarter' AND r.`file` = '2026_11_27_70_world_everlake_autocomplete_quest_givers.sql'
  AND (r.`k1`, r.`k2`) IN ((15078, 8194), (15079, 8221), (15079, 8224), (15079, 8225), (15116, 8228), (15119, 8229))
  AND NOT EXISTS (SELECT 1 FROM `creature_queststarter` s WHERE s.`id` = r.`k1` AND s.`quest` = r.`k2`);
COMMIT;


-- ===== Everlake 2026_11_28_01_world_everlake_mor_grayhoof_formula.sql =====
-- 2026_11_28_01_world_everlake_mor_grayhoof_formula.sql: Mor Grayhoof (16080, the Tier 0.5 druid summon in Upper
-- Blackrock Spire) drops Formula: Frozen Heart of the Mountain (249519), as Wowhead's Forever database has it (17.98%
-- of kills) and QuestieDB and the Icy Veins WoW Forever catalogue agree. The realm's loot table lacked it, so nothing
-- gave the formula. Written by hand from the tracker's kept facts (2026-11-28).
-- The row is recorded in everlake_import_rows. Running it again changes nothing. Never edit this file once it is
-- deployed: a later fix is a new file. Not checked in game.

CREATE TEMPORARY TABLE IF NOT EXISTS `everlake_import_rows` (
  `tbl` varchar(64) NOT NULL COMMENT 'world table of the row',
  `k1` bigint NOT NULL COMMENT 'the row''s key, in the table''s primary key order',
  `k2` bigint NOT NULL DEFAULT '0',
  `k3` bigint NOT NULL DEFAULT '0',
  `k4` bigint NOT NULL DEFAULT '0',
  `file` varchar(200) NOT NULL COMMENT 'the update file that added the row',
  `note` varchar(255) NOT NULL DEFAULT '' COMMENT 'the sources that gave it',
  PRIMARY KEY (`tbl`, `k1`, `k2`, `k3`, `k4`),
  KEY `file` (`file`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Rows the Everlake world import added (docs/forever-import.md)';
SET @EVERLAKE_FILE := '2026_11_28_01_world_everlake_mor_grayhoof_formula.sql';
SET @EVERLAKE_LOOT := (SELECT `LootID` FROM `creature_template_difficulty` WHERE `Entry` = 16080 AND `DifficultyID` = 0 AND `LootID` > 0);
START TRANSACTION;
INSERT INTO `creature_loot_template` (`Entry`, `ItemType`, `Item`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT @EVERLAKE_LOOT, 0, 249519, 17.98, 0, 1, 0, 1, 1, 'Mor Grayhoof: Formula: Frozen Heart of the Mountain' FROM DUAL
WHERE @EVERLAKE_LOOT IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `Entry` = @EVERLAKE_LOOT AND `ItemType` = 0 AND `Item` = 249519)
  AND NOT EXISTS (SELECT 1 FROM `everlake_import_rows` WHERE `tbl` = 'creature_loot_template' AND `k1` = @EVERLAKE_LOOT AND `k2` = 0 AND `k3` = 249519);
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `k2`, `k3`, `k4`, `file`, `note`)
SELECT 'creature_loot_template', @EVERLAKE_LOOT, 0, 249519, 0, @EVERLAKE_FILE, 'Wowhead Forever: 16080 drops 249519 at 17.98%; QuestieDB, Icy Veins agree'
FROM DUAL WHERE EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `Entry` = @EVERLAKE_LOOT AND `ItemType` = 0 AND `Item` = 249519 AND `Comment` = 'Mor Grayhoof: Formula: Frozen Heart of the Mountain');
COMMIT;


-- ===== Everlake 2026_11_28_02_world_everlake_rare_new_drops_2.sql =====
-- Fifteen more new WoW Forever items that Classic rares drop on live are added to those rares' loot, at 35% each.
-- 2026_11_28_02_world_everlake_rare_new_drops_2.sql: written by hand from the tracker's kept facts (2026-11-28).
--
-- The same case as 2026_11_25_26: QuestieDB's WoW Forever data (and for all but one the Icy Veins WoW Forever
-- catalogue; Malfunctioning Reaver's only there) records each item as dropped by the rare below, and the test realm's
-- loot table for that rare lacks it. The tracker had filed them as "not out yet" because Wowhead's Forever page for
-- each names no source, so the 2026-11-25 batch missed them. No source has a kill sample (Icy Veins lists the pairs
-- with no rate); 35% is the rate the realm owner chose for these rare drops (2026-11-25).
-- Each rare has its own loot table (no other creature shares its loot id) and is spawned on the realm.
--
-- Every row is recorded in everlake_import_rows. Never edit this file once it is deployed: a later fix is a new file.
-- Running it again changes nothing. Not checked in game.

CREATE TEMPORARY TABLE IF NOT EXISTS `everlake_import_rows` (
  `tbl` varchar(64) NOT NULL COMMENT 'world table of the row',
  `k1` bigint NOT NULL COMMENT 'the row''s key, in the table''s primary key order',
  `k2` bigint NOT NULL DEFAULT '0',
  `k3` bigint NOT NULL DEFAULT '0',
  `k4` bigint NOT NULL DEFAULT '0',
  `file` varchar(200) NOT NULL COMMENT 'the update file that added the row',
  `note` varchar(255) NOT NULL DEFAULT '' COMMENT 'the sources that gave it',
  PRIMARY KEY (`tbl`, `k1`, `k2`, `k3`, `k4`),
  KEY `file` (`file`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Rows the Everlake world import added (docs/forever-import.md)';

SET @EVERLAKE_FILE := '2026_11_28_02_world_everlake_rare_new_drops_2.sql';
START TRANSACTION;

DROP TEMPORARY TABLE IF EXISTS `everlake_rare_drops`;
DROP TEMPORARY TABLE IF EXISTS `everlake_rare_drops`;
CREATE TEMPORARY TABLE `everlake_rare_drops` (`entry` int unsigned NOT NULL, `item` int unsigned NOT NULL, `chance` float NOT NULL, `comment` varchar(100) NOT NULL, `note` varchar(255) NOT NULL, `lid` int unsigned NOT NULL DEFAULT 0, `missing` tinyint NOT NULL DEFAULT 0, PRIMARY KEY (`entry`, `item`)) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
INSERT INTO `everlake_rare_drops` (`entry`, `item`, `chance`, `comment`, `note`) VALUES
(14487, 281750, 35, 'Gluggle: Murloc Oracle''s Dagger', 'QuestieDB + Icy Veins (live WoW Forever): 14487 drops 281750; rate 35% as 2026_11_25_26'),
(8303, 282010, 35, 'Grunter: Tusk of Grunter', 'QuestieDB + Icy Veins (live WoW Forever): 8303 drops 282010; rate 35% as 2026_11_25_26'),
(8298, 282019, 35, 'Akubar the Seer: Braided Seer Stones', 'QuestieDB + Icy Veins (live WoW Forever): 8298 drops 282019; rate 35% as 2026_11_25_26'),
(8297, 282026, 35, 'Magronos the Unyielding: Unyielding Battle Signet', 'QuestieDB + Icy Veins (live WoW Forever): 8297 drops 282026; rate 35% as 2026_11_25_26'),
(8981, 282029, 35, 'Malfunctioning Reaver: Reaver''s Repeater', 'Icy Veins (live WoW Forever): 8981 drops 282029; rate 35% as 2026_11_25_26'),
(9604, 282074, 35, 'Gorgon''och: Ogre Sorcerer Belt', 'QuestieDB + Icy Veins (live WoW Forever): 9604 drops 282074; rate 35% as 2026_11_25_26'),
(8218, 284046, 35, 'Witherheart the Stalker: Witherheart''s Stabber', 'QuestieDB + Icy Veins (live WoW Forever): 8218 drops 284046; rate 35% as 2026_11_25_26'),
(10822, 284158, 35, 'Warlord Thresh''jin: Mossflayer Warlord''s Girdle', 'QuestieDB + Icy Veins (live WoW Forever): 10822 drops 284158; rate 35% as 2026_11_25_26'),
(10641, 284574, 35, 'Branch Snapper: Snapped Branch Wand', 'QuestieDB + Icy Veins (live WoW Forever): 10641 drops 284574; rate 35% as 2026_11_25_26'),
(10640, 284696, 35, 'Oakpaw: Carved Furbolg Tooth', 'QuestieDB + Icy Veins (live WoW Forever): 10640 drops 284696; rate 35% as 2026_11_25_26'),
(10639, 284700, 35, 'Rorgish Jowl: Den Guardian''s Crusher', 'QuestieDB + Icy Veins (live WoW Forever): 10639 drops 284700; rate 35% as 2026_11_25_26'),
(14233, 285093, 35, 'Ripscale: Ripscaled Cuffs', 'QuestieDB + Icy Veins (live WoW Forever): 14233 drops 285093; rate 35% as 2026_11_25_26'),
(8208, 286568, 35, 'Murderous Blisterpaw: Blisterpaw Bones', 'QuestieDB + Icy Veins (live WoW Forever): 8208 drops 286568; rate 35% as 2026_11_25_26'),
(6581, 286616, 35, 'Ravasaur Matriarch: Matriarch''s Prowlers', 'QuestieDB + Icy Veins (live WoW Forever): 6581 drops 286616; rate 35% as 2026_11_25_26'),
(5400, 286644, 35, 'Zekkis: Shattered Atal''ai Spear', 'QuestieDB + Icy Veins (live WoW Forever): 5400 drops 286644; rate 35% as 2026_11_25_26');

-- the creature's own loot id, while the creature stands somewhere and its table lacks the item
UPDATE `everlake_rare_drops` s SET s.`lid` = COALESCE((SELECT d.`LootID` FROM `creature_template_difficulty` d WHERE d.`Entry` = s.`entry` AND d.`DifficultyID` = 0 AND d.`LootID` > 0), 0);
UPDATE `everlake_rare_drops` s SET s.`missing` = 1 WHERE s.`lid` > 0
  AND EXISTS (SELECT 1 FROM `creature` c WHERE c.`id` = s.`entry`)
  AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` l WHERE l.`Entry` = s.`lid` AND l.`ItemType` = 0 AND l.`Item` = s.`item`)
  AND NOT EXISTS (SELECT 1 FROM `everlake_import_rows` r WHERE r.`tbl` = 'creature_loot_template' AND r.`k1` = s.`lid` AND r.`k2` = 0 AND r.`k3` = s.`item`);
INSERT INTO `creature_loot_template` (`Entry`, `ItemType`, `Item`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`lid`, 0, s.`item`, s.`chance`, 0, 1, 0, 1, 1, s.`comment` FROM `everlake_rare_drops` s WHERE s.`missing` = 1;
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `k2`, `k3`, `k4`, `file`, `note`)
SELECT 'creature_loot_template', s.`lid`, 0, s.`item`, 0, @EVERLAKE_FILE, s.`note` FROM `everlake_rare_drops` s WHERE s.`missing` = 1;
DROP TEMPORARY TABLE `everlake_rare_drops`;

COMMIT;


-- ===== Everlake 2026_11_28_03_world_everlake_released_recipe_drops.sql =====
-- 2026_11_28_03_world_everlake_released_recipe_drops.sql: six recipes the tracker had kept as "not out yet" (its hand list of
-- 2026-11-18: Wowhead's Forever pages named no source) drop on live WoW Forever by the Icy Veins WoW Forever catalogue, which
-- records players' addons looting them, with a rate; QuestieDB names the same creatures. The realm owner released them
-- (2026-11-28). Each creature is spawned and has its own loot table; the rate is Icy Veins'.
--   Swamp Talker (950)        Pattern: Charged Scorpid Shoulders (252917)   0.86%
--   Scarlet Paladin (1834)    Plans: Blessed Plate Helm (251445)            1.82%
--   Scourge Soldier (8523)    Pattern: Wicked Leather Shoulders (252884)    1.99%
--   Flamekin Sprite (9777)    Pattern: Tooled Leather Epaulets (252887)     2.44%
--   Flamekin Torcher (9778)   Formula: Greater Eternal Wand (249522)        1.56%
--   Gordok Ogre-Mage (11443)  Pattern: Dawn Armor (252892)                  10.53%
-- Every row is recorded in everlake_import_rows. Never edit this file once it is deployed: a later fix is a new file.
-- Running it again changes nothing. Not checked in game.

CREATE TEMPORARY TABLE IF NOT EXISTS `everlake_import_rows` (
  `tbl` varchar(64) NOT NULL COMMENT 'world table of the row',
  `k1` bigint NOT NULL COMMENT 'the row''s key, in the table''s primary key order',
  `k2` bigint NOT NULL DEFAULT '0',
  `k3` bigint NOT NULL DEFAULT '0',
  `k4` bigint NOT NULL DEFAULT '0',
  `file` varchar(200) NOT NULL COMMENT 'the update file that added the row',
  `note` varchar(255) NOT NULL DEFAULT '' COMMENT 'the sources that gave it',
  PRIMARY KEY (`tbl`, `k1`, `k2`, `k3`, `k4`),
  KEY `file` (`file`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Rows the Everlake world import added (docs/forever-import.md)';

SET @EVERLAKE_FILE := '2026_11_28_03_world_everlake_released_recipe_drops.sql';
START TRANSACTION;

DROP TEMPORARY TABLE IF EXISTS `everlake_recipe_drops`;
DROP TEMPORARY TABLE IF EXISTS `everlake_recipe_drops`;
CREATE TEMPORARY TABLE `everlake_recipe_drops` (`entry` int unsigned NOT NULL, `item` int unsigned NOT NULL, `chance` float NOT NULL, `comment` varchar(100) NOT NULL, `note` varchar(255) NOT NULL, `lid` int unsigned NOT NULL DEFAULT 0, `missing` tinyint NOT NULL DEFAULT 0, PRIMARY KEY (`entry`, `item`)) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
INSERT INTO `everlake_recipe_drops` (`entry`, `item`, `chance`, `comment`, `note`) VALUES
(950, 252917, 0.86, 'Swamp Talker: Pattern: Charged Scorpid Shoulders', 'Icy Veins (live WoW Forever) 0.855%, QuestieDB: 950 drops 252917; released 2026-11-28'),
(1834, 251445, 1.82, 'Scarlet Paladin: Plans: Blessed Plate Helm', 'Icy Veins (live WoW Forever) 1.818%, QuestieDB: 1834 drops 251445; released 2026-11-28'),
(8523, 252884, 1.99, 'Scourge Soldier: Pattern: Wicked Leather Shoulders', 'Icy Veins (live WoW Forever) 1.987%, QuestieDB: 8523 drops 252884; released 2026-11-28'),
(9777, 252887, 2.44, 'Flamekin Sprite: Pattern: Tooled Leather Epaulets', 'Icy Veins (live WoW Forever) 2.439%, QuestieDB: 9777 drops 252887; released 2026-11-28'),
(9778, 249522, 1.56, 'Flamekin Torcher: Formula: Greater Eternal Wand', 'Icy Veins (live WoW Forever) 1.563%, QuestieDB: 9778 drops 249522; released 2026-11-28'),
(11443, 252892, 10.53, 'Gordok Ogre-Mage: Pattern: Dawn Armor', 'Icy Veins (live WoW Forever) 10.526%, QuestieDB: 11443 drops 252892; released 2026-11-28');

-- the creature's own loot id, while the creature stands somewhere and its table lacks the item
UPDATE `everlake_recipe_drops` s SET s.`lid` = COALESCE((SELECT d.`LootID` FROM `creature_template_difficulty` d WHERE d.`Entry` = s.`entry` AND d.`DifficultyID` = 0 AND d.`LootID` > 0), 0);
UPDATE `everlake_recipe_drops` s SET s.`missing` = 1 WHERE s.`lid` > 0
  AND EXISTS (SELECT 1 FROM `creature` c WHERE c.`id` = s.`entry`)
  AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` l WHERE l.`Entry` = s.`lid` AND l.`ItemType` = 0 AND l.`Item` = s.`item`)
  AND NOT EXISTS (SELECT 1 FROM `everlake_import_rows` r WHERE r.`tbl` = 'creature_loot_template' AND r.`k1` = s.`lid` AND r.`k2` = 0 AND r.`k3` = s.`item`);
INSERT INTO `creature_loot_template` (`Entry`, `ItemType`, `Item`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`lid`, 0, s.`item`, s.`chance`, 0, 1, 0, 1, 1, s.`comment` FROM `everlake_recipe_drops` s WHERE s.`missing` = 1;
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `k2`, `k3`, `k4`, `file`, `note`)
SELECT 'creature_loot_template', s.`lid`, 0, s.`item`, 0, @EVERLAKE_FILE, s.`note` FROM `everlake_recipe_drops` s WHERE s.`missing` = 1;
DROP TEMPORARY TABLE `everlake_recipe_drops`;

COMMIT;


-- ===== Everlake 2026_11_28_04_world_everlake_danithas_satchel.sql =====
-- 2026_11_28_04_world_everlake_danithas_satchel.sql: Danitha's Satchel (276785), what Justice and Retribution (97185, the
-- paladin's Forever charger quest) hands over on accept, opened empty on the realm (the client marks it as holding loot).
-- Wowhead's Forever item page lists what it holds: Blessed Arcanite Barding (18792, the quest's own objective; 22 of 29
-- openings) and the Divination Scryer (18746, which brings Death Knight Darkreaver in Scholomance; 18 of 29). Both are
-- unique, and players who already carried one did not get another, which is what keeps Wowhead's counts below every
-- opening: here each is in every satchel (INFERRED). Written by hand from the tracker's kept Wowhead page (2026-11-28).
-- The rows are recorded in everlake_import_rows. Running it again changes nothing. Never edit this file once it is
-- deployed: a later fix is a new file. Not checked in game.

CREATE TEMPORARY TABLE IF NOT EXISTS `everlake_import_rows` (
  `tbl` varchar(64) NOT NULL COMMENT 'world table of the row',
  `k1` bigint NOT NULL COMMENT 'the row''s key, in the table''s primary key order',
  `k2` bigint NOT NULL DEFAULT '0',
  `k3` bigint NOT NULL DEFAULT '0',
  `k4` bigint NOT NULL DEFAULT '0',
  `file` varchar(200) NOT NULL COMMENT 'the update file that added the row',
  `note` varchar(255) NOT NULL DEFAULT '' COMMENT 'the sources that gave it',
  PRIMARY KEY (`tbl`, `k1`, `k2`, `k3`, `k4`),
  KEY `file` (`file`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Rows the Everlake world import added (docs/forever-import.md)';

SET @EVERLAKE_FILE := '2026_11_28_04_world_everlake_danithas_satchel.sql';
START TRANSACTION;
INSERT INTO `item_loot_template` (`Entry`, `ItemType`, `Item`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT 276785, 0, v.`item`, 100, 0, 1, 0, 1, 1, v.`comment`
FROM (SELECT 18792 AS `item`, 'Danitha''s Satchel: Blessed Arcanite Barding' AS `comment` UNION ALL
      SELECT 18746, 'Danitha''s Satchel: Divination Scryer') v
WHERE NOT EXISTS (SELECT 1 FROM `item_loot_template` l WHERE l.`Entry` = 276785 AND l.`ItemType` = 0 AND l.`Item` = v.`item`)
  AND NOT EXISTS (SELECT 1 FROM `everlake_import_rows` r WHERE r.`tbl` = 'item_loot_template' AND r.`k1` = 276785 AND r.`k2` = 0 AND r.`k3` = v.`item`);
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `k2`, `k3`, `k4`, `file`, `note`)
SELECT 'item_loot_template', 276785, 0, l.`Item`, 0, @EVERLAKE_FILE, 'Wowhead Forever: Danitha''s Satchel contains this item (rate INFERRED 100%)'
FROM `item_loot_template` l WHERE l.`Entry` = 276785 AND l.`ItemType` = 0 AND l.`Item` IN (18792, 18746) AND l.`Comment` LIKE 'Danitha''s Satchel:%';
COMMIT;


-- ===== Everlake 2026_11_28_05_world_everlake_jerris_bindings.sql =====
-- 2026_11_28_05_world_everlake_jerris_bindings.sql: Foreman Jerris (1843, the Western Plaguelands rare) drops Scarlet
-- Forgemaster's Bindings (284091) on live WoW Forever: Wowhead's Forever database saw it in 2 of 7 kills. The realm's loot
-- table lacked it, so nothing gave the item. 35%, the rate the realm owner chose for new Forever items on Classic rares
-- (2026_11_25_26), close to Wowhead's small sample. Written by hand from the tracker's kept Wowhead page (2026-11-28).
-- The row is recorded in everlake_import_rows. Running it again changes nothing. Never edit this file once it is
-- deployed: a later fix is a new file. Not checked in game.

CREATE TEMPORARY TABLE IF NOT EXISTS `everlake_import_rows` (
  `tbl` varchar(64) NOT NULL COMMENT 'world table of the row',
  `k1` bigint NOT NULL COMMENT 'the row''s key, in the table''s primary key order',
  `k2` bigint NOT NULL DEFAULT '0',
  `k3` bigint NOT NULL DEFAULT '0',
  `k4` bigint NOT NULL DEFAULT '0',
  `file` varchar(200) NOT NULL COMMENT 'the update file that added the row',
  `note` varchar(255) NOT NULL DEFAULT '' COMMENT 'the sources that gave it',
  PRIMARY KEY (`tbl`, `k1`, `k2`, `k3`, `k4`),
  KEY `file` (`file`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Rows the Everlake world import added (docs/forever-import.md)';
SET @EVERLAKE_FILE := '2026_11_28_05_world_everlake_jerris_bindings.sql';
SET @EVERLAKE_LOOT := (SELECT `LootID` FROM `creature_template_difficulty` WHERE `Entry` = 1843 AND `DifficultyID` = 0 AND `LootID` > 0);
START TRANSACTION;
INSERT INTO `creature_loot_template` (`Entry`, `ItemType`, `Item`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT @EVERLAKE_LOOT, 0, 284091, 35, 0, 1, 0, 1, 1, 'Foreman Jerris: Scarlet Forgemaster''s Bindings' FROM DUAL
WHERE @EVERLAKE_LOOT IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `Entry` = @EVERLAKE_LOOT AND `ItemType` = 0 AND `Item` = 284091)
  AND NOT EXISTS (SELECT 1 FROM `everlake_import_rows` WHERE `tbl` = 'creature_loot_template' AND `k1` = @EVERLAKE_LOOT AND `k2` = 0 AND `k3` = 284091);
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `k2`, `k3`, `k4`, `file`, `note`)
SELECT 'creature_loot_template', @EVERLAKE_LOOT, 0, 284091, 0, @EVERLAKE_FILE, 'Wowhead Forever: 1843 drops 284091 (2 of 7 kills); rate 35% as 2026_11_25_26'
FROM DUAL WHERE EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `Entry` = @EVERLAKE_LOOT AND `ItemType` = 0 AND `Item` = 284091 AND `Comment` = 'Foreman Jerris: Scarlet Forgemaster''s Bindings');
COMMIT;


-- ===== Everlake 2026_11_28_10_world_everlake_forge_spawns_off_pins.sql =====
-- Forge spawns that stand off their live spots: Ombassa (263315, named elite cat, 41) and two Children of Tortolla
-- (249224, Mount Hyjal).
-- 2026_11_28_10_world_everlake_forge_spawns_off_pins.sql: written by hand, not tried in game (2026-11-27).
--
-- Found by checking every creature spawn the tracker's Forge still owns on the realm (runs 56, 101, 336; 32 rows)
-- against Wowhead Forever's map pins, turned into world positions with the client's UiMapAssignment rectangles (the
-- tracker's tools/ft/geo.py), and against EG Link's live sightings. 29 rows stand within 20 yards of a pin; these do not:
--
--   Ombassa: seven Forge spawns 974002120-974002126 (run 336), no pool, 31-255 yards from every pin, one of them
--     (974002124) inside the Rog'mar camp, 22 yards from Kreza Darkthorn, where it fought the camp all the time.
--     Wowhead's nine pins (UiMap 2548) and EG Link's three live sightings (-8208 -4779, -8181 -4785, -8179 -4798) put it
--     on a rise west of the camp (six pins within 25 yards of -8206 -4777) and along a trail south-east of it
--     (-8222 -4865, -8151 -4923, -8119 -4957). Now: four spots, the rise and the three trail pins, one pool, one up.
--     974002124-974002126 are removed. Respawn time and wander are left as they are (no source gives them).
--   Child of Tortolla: 974002116 (5192 -2008) and 974002117 (5105 -2209) stand 85 and 62 yards from the nearest of its
--     18 pins (UiMap 2482), about 100 yards up the mountain (z 1366 and 1385; the pins' ground is 1261-1282). They move
--     onto pins: 5283 -2045 and 5212 -2187. 974002115 (18 yards from a pin) stays.
--
-- Heights from the server's maps and vmaps (tools/height.py, terrain at every point). Rows are changed only while they
-- are as the Forge left them. Every change is recorded in everlake_import_rows.
-- Never edit this file once it is deployed: a later fix is a new file. Running it again changes nothing.

CREATE TEMPORARY TABLE IF NOT EXISTS `everlake_import_rows` (
  `tbl` varchar(64) NOT NULL COMMENT 'world table of the row',
  `k1` bigint NOT NULL COMMENT 'the row''s key, in the table''s primary key order',
  `k2` bigint NOT NULL DEFAULT '0',
  `k3` bigint NOT NULL DEFAULT '0',
  `k4` bigint NOT NULL DEFAULT '0',
  `file` varchar(200) NOT NULL COMMENT 'the update file that added the row',
  `note` varchar(255) NOT NULL DEFAULT '' COMMENT 'the sources that gave it',
  PRIMARY KEY (`tbl`, `k1`, `k2`, `k3`, `k4`),
  KEY `file` (`file`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Rows the Everlake world import added';
SET @EVERLAKE_FILE := '2026_11_28_10_world_everlake_forge_spawns_off_pins.sql';
SET @EVERLAKE_NOTE := 'moved onto Wowhead Forever pins (client UiMapAssignment) + EG Link live sightings';

START TRANSACTION;

DROP TEMPORARY TABLE IF EXISTS `everlake_moves`;
DROP TEMPORARY TABLE IF EXISTS `everlake_moves`;
CREATE TEMPORARY TABLE `everlake_moves` (`guid` BIGINT UNSIGNED NOT NULL PRIMARY KEY, `id` INT UNSIGNED NOT NULL,
  `old_x` FLOAT NOT NULL, `old_y` FLOAT NOT NULL, `x` FLOAT NOT NULL, `y` FLOAT NOT NULL, `z` FLOAT NOT NULL, `label` VARCHAR(80) NOT NULL);
INSERT INTO `everlake_moves` VALUES
(974002120, 263315, -8170.63, -4804.09, -8206.0, -4777.0, 46.79, 'Ombassa: the rise west of the Rog''mar camp'),
(974002121, 263315, -8287.03, -4647.92, -8222.0, -4865.0, 24.77, 'Ombassa: trail pin'),
(974002122, 263315, -8048.74, -4690.60, -8151.0, -4923.0, 24.99, 'Ombassa: trail pin'),
(974002123, 263315, -8380.80, -4747.83, -8119.0, -4957.0, 24.35, 'Ombassa: trail pin'),
(974002116, 249224, 5192.01, -2007.51, 5283.0, -2045.0, 1282.46, 'Child of Tortolla: onto a pin'),
(974002117, 249224, 5105.44, -2208.59, 5212.0, -2187.0, 1261.41, 'Child of Tortolla: onto a pin');
DELETE m FROM `everlake_moves` m
WHERE NOT EXISTS (SELECT 1 FROM `creature` c WHERE c.`guid` = m.`guid` AND c.`id` = m.`id`
  AND ABS(c.`position_x` - m.`old_x`) < 1 AND ABS(c.`position_y` - m.`old_y`) < 1);
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `k2`, `k3`, `k4`, `file`, `note`)
SELECT 'creature', m.`guid`, 0, 0, 0, @EVERLAKE_FILE, CONCAT(m.`label`, '; ', @EVERLAKE_NOTE) FROM `everlake_moves` m;
UPDATE `creature` c JOIN `everlake_moves` m ON m.`guid` = c.`guid`
SET c.`position_x` = m.`x`, c.`position_y` = m.`y`, c.`position_z` = m.`z`;
DROP TEMPORARY TABLE `everlake_moves`;

-- Ombassa's other three Forge spots, none on a pin (974002124 inside the Rog'mar camp)
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `k2`, `k3`, `k4`, `file`, `note`)
SELECT 'creature', c.`guid`, 0, 0, 0, @EVERLAKE_FILE, 'removed: Ombassa Forge spot off every pin'
FROM `creature` c WHERE c.`guid` BETWEEN 974002124 AND 974002126 AND c.`id` = 263315;
DELETE FROM `creature` WHERE `guid` BETWEEN 974002124 AND 974002126 AND `id` = 263315;

-- Ombassa: one pool, one up
INSERT INTO `pool_template` (`entry`, `max_limit`, `description`)
SELECT 920000205, 1, 'Ombassa (263315) - one of its spots'
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `pool_template` WHERE `entry` = 920000205)
  AND EXISTS (SELECT 1 FROM `creature` WHERE `id` = 263315 AND `guid` BETWEEN 974002120 AND 974002123);
INSERT INTO `pool_members` (`type`, `spawnId`, `poolSpawnId`, `chance`, `description`)
SELECT 0, c.`guid`, 920000205, 0, 'Ombassa (263315)'
FROM `creature` c
WHERE c.`id` = 263315 AND c.`guid` BETWEEN 974002120 AND 974002123
  AND EXISTS (SELECT 1 FROM `pool_template` WHERE `entry` = 920000205)
  AND NOT EXISTS (SELECT 1 FROM `pool_members` p WHERE p.`type` = 0 AND p.`spawnId` = c.`guid`);
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `k2`, `k3`, `k4`, `file`, `note`)
SELECT 'pool_template', 920000205, 0, 0, 0, @EVERLAKE_FILE, 'Ombassa one at a time' FROM `pool_template` WHERE `entry` = 920000205;
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `k2`, `k3`, `k4`, `file`, `note`)
SELECT 'pool_members', 0, p.`spawnId`, 0, 0, @EVERLAKE_FILE, 'Ombassa one at a time'
FROM `pool_members` p WHERE p.`type` = 0 AND p.`poolSpawnId` = 920000205;

COMMIT;


-- ===== Everlake 2026_11_28_20_world_everlake_import_spawns_off_live.sql =====
-- Imported spawns that stand far from every live record of where their creature or object is.
-- 2026_11_28_20_world_everlake_import_spawns_off_live.sql: written by hand, not tried in game (2026-11-27).
--
-- Checked: every creature spawn of the realm (PTR) whose creature no Classic world places (the tracker's spawn audit
-- verdict "unknown": 3,216 spawns outside the VMaNGOS blocks) against three live sources in the tracker's tables:
-- Wowhead Forever's map pins and QuestieDB's Forever points and traces (zone percentages turned into world positions
-- with the client's UiMapAssignment rectangles, as tools/ft/geo.py does) and EG Link's live sightings. 2,513 have a
-- source point on their map; 77 stand more than 60 yards from every point. Fixed here, where the evidence is plain:
--
--   Eastsea Buccaneer 257901 and Eastsea Musketeer 257910 (47221001-47221016, core 2026_11_10_73): placed "around our
--     only Eastsea Raider" because no source had their spots then; they stand on a hillside (z 56-81) 200-255 yards from
--     their camp. Now 26 + 50 Wowhead pins, 40 + 32 EG Link sightings and 497 Questie points put the camp on the shore
--     around -7650 -6090. Each of the 16 moves onto a Wowhead pin of its own creature, picked to spread over the camp
--     (farthest-point picks; pins in the water left out).
--   Snargl 255906 (47221029, same file, "in the middle of our gnoll camp"): 243 yards from every point. Moves onto its
--     Wowhead pin on open ground (-8789.3 -2671.2); the other three pins are over a mine model with unclear floors.
--   Harvest Golem V000-A 212252 (47600000-47600001, core 2026_11_22_60 Karrz 0139): several hundred yards (up to 672) from its 16 Wowhead
--     pins and 146 Questie points in Westfall. Both move onto pins.
--   Hyjal (file 2026_11_18_926): five Mountain Squallclimbers 249491 and two Awakened Fel Ash Slimes 264306 stand
--     163-540 yards from every one of their points, most on mountain tops (z 1373-1401). Removed; the other 76 and 13 of
--     those creatures stand near their points and stay. (Those within 150 yards of a point are left: Hyjal's mobs roam.)
--
-- Left as they are: Kirin Tor Guard 246848 (14 spawns, the Forever Dalaran set on map 0, held by the realm owner),
-- Colossal Anubisath Warbringer 15743 (Ahn'Qiraj war; the realm keeps the war closed), and rares 60-80 yards off.
-- Heights from the server's maps and vmaps (tools/height.py, terrain at every point). Rows change only while they stand
-- where the import put them. Every change is recorded in everlake_import_rows.
-- Never edit this file once it is deployed: a later fix is a new file. Running it again changes nothing.

CREATE TEMPORARY TABLE IF NOT EXISTS `everlake_import_rows` (
  `tbl` varchar(64) NOT NULL COMMENT 'world table of the row',
  `k1` bigint NOT NULL COMMENT 'the row''s key, in the table''s primary key order',
  `k2` bigint NOT NULL DEFAULT '0',
  `k3` bigint NOT NULL DEFAULT '0',
  `k4` bigint NOT NULL DEFAULT '0',
  `file` varchar(200) NOT NULL COMMENT 'the update file that added the row',
  `note` varchar(255) NOT NULL DEFAULT '' COMMENT 'the sources that gave it',
  PRIMARY KEY (`tbl`, `k1`, `k2`, `k3`, `k4`),
  KEY `file` (`file`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Rows the Everlake world import added';
SET @EVERLAKE_FILE := '2026_11_28_20_world_everlake_import_spawns_off_live.sql';

START TRANSACTION;

DROP TEMPORARY TABLE IF EXISTS `everlake_moves`;
DROP TEMPORARY TABLE IF EXISTS `everlake_moves`;
CREATE TEMPORARY TABLE `everlake_moves` (`guid` BIGINT UNSIGNED NOT NULL PRIMARY KEY, `id` INT UNSIGNED NOT NULL,
  `old_x` FLOAT NOT NULL, `old_y` FLOAT NOT NULL, `x` FLOAT NOT NULL, `y` FLOAT NOT NULL, `z` FLOAT NOT NULL, `note` VARCHAR(160) NOT NULL);
INSERT INTO `everlake_moves` VALUES
(47221001, 257901, -7337.90, -5702.95, -7601.6, -6125.7, 2.46, 'Eastsea Buccaneer onto its Wowhead Forever pin (camp on the shore)'),
(47221003, 257901, -7334.99, -5680.43, -7882.9, -5888.1, 16.48, 'Eastsea Buccaneer onto its Wowhead Forever pin (camp on the shore)'),
(47221005, 257901, -7362.94, -5671.60, -7333.2, -6198.5, 0.57, 'Eastsea Buccaneer onto its Wowhead Forever pin (camp on the shore)'),
(47221007, 257901, -7372.88, -5691.97, -7701.8, -6130.6, 1.51, 'Eastsea Buccaneer onto its Wowhead Forever pin (camp on the shore)'),
(47221009, 257901, -7399.45, -5703.30, -7721.2, -5999.6, 17.85, 'Eastsea Buccaneer onto its Wowhead Forever pin (camp on the shore)'),
(47221011, 257901, -7370.76, -5719.44, -7776.2, -6116.0, 1.89, 'Eastsea Buccaneer onto its Wowhead Forever pin (camp on the shore)'),
(47221013, 257901, -7358.87, -5729.53, -7524.0, -6135.4, 1.47, 'Eastsea Buccaneer onto its Wowhead Forever pin (camp on the shore)'),
(47221015, 257901, -7344.91, -5714.89, -7808.5, -5956.0, 15.55, 'Eastsea Buccaneer onto its Wowhead Forever pin (camp on the shore)'),
(47221002, 257910, -7333.24, -5691.32, -7608.0, -6125.7, 2.25, 'Eastsea Musketeer onto its Wowhead Forever pin (camp on the shore)'),
(47221004, 257910, -7348.09, -5665.30, -7928.1, -5926.9, 10.39, 'Eastsea Musketeer onto its Wowhead Forever pin (camp on the shore)'),
(47221006, 257910, -7367.00, -5683.54, -7391.4, -5989.9, 1.55, 'Eastsea Musketeer onto its Wowhead Forever pin (camp on the shore)'),
(47221008, 257910, -7377.19, -5693.74, -7815.0, -6213.0, 4.45, 'Eastsea Musketeer onto its Wowhead Forever pin (camp on the shore)'),
(47221010, 257910, -7397.77, -5719.15, -7753.5, -5965.7, 19.04, 'Eastsea Musketeer onto its Wowhead Forever pin (camp on the shore)'),
(47221012, 257910, -7368.86, -5724.54, -7478.7, -6004.5, 4.66, 'Eastsea Musketeer onto its Wowhead Forever pin (camp on the shore)'),
(47221014, 257910, -7344.27, -5735.20, -7410.8, -6232.4, 1.78, 'Eastsea Musketeer onto its Wowhead Forever pin (camp on the shore)'),
(47221016, 257910, -7338.67, -5717.07, -7743.8, -6086.9, 2.50, 'Eastsea Musketeer onto its Wowhead Forever pin (camp on the shore)'),
(47221029, 255906, -8472.19, -3367.48, -8789.3, -2671.2, 195.98, 'Snargl onto its Wowhead Forever pin on open ground'),
(47600000, 212252, -9922.66, 1854.65, -10368.3, 1112.7, 35.43, 'Harvest Golem V000-A onto its Wowhead Forever pin (Westfall)'),
(47600001, 212252, -10538.70, 1504.66, -10627.3, 1060.2, 34.37, 'Harvest Golem V000-A onto its Wowhead Forever pin (Westfall)');
DELETE m FROM `everlake_moves` m
WHERE NOT EXISTS (SELECT 1 FROM `creature` c WHERE c.`guid` = m.`guid` AND c.`id` = m.`id`
  AND ABS(c.`position_x` - m.`old_x`) < 1 AND ABS(c.`position_y` - m.`old_y`) < 1);
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `k2`, `k3`, `k4`, `file`, `note`)
SELECT 'creature', m.`guid`, 0, 0, 0, @EVERLAKE_FILE, m.`note` FROM `everlake_moves` m;
UPDATE `creature` c JOIN `everlake_moves` m ON m.`guid` = c.`guid`
SET c.`position_x` = m.`x`, c.`position_y` = m.`y`, c.`position_z` = m.`z`;
DROP TEMPORARY TABLE `everlake_moves`;

-- Hyjal spawns far from every point of their creature (file 2026_11_18_926)
DROP TEMPORARY TABLE IF EXISTS `everlake_drops`;
DROP TEMPORARY TABLE IF EXISTS `everlake_drops`;
CREATE TEMPORARY TABLE `everlake_drops` (`guid` BIGINT UNSIGNED NOT NULL PRIMARY KEY, `id` INT UNSIGNED NOT NULL,
  `old_x` FLOAT NOT NULL, `old_y` FLOAT NOT NULL, `note` VARCHAR(160) NOT NULL);
INSERT INTO `everlake_drops` VALUES
(920001335, 249491, 4242.80, -2483.99, 'removed: Mountain Squallclimber 540 yd from every live point'),
(920001352, 249491, 5034.62, -2164.48, 'removed: Mountain Squallclimber 277 yd from every live point'),
(920001353, 249491, 5042.72, -2111.00, 'removed: Mountain Squallclimber 294 yd from every live point'),
(920001354, 249491, 5046.88, -2260.68, 'removed: Mountain Squallclimber 297 yd from every live point'),
(920001356, 249491, 5077.21, -2172.12, 'removed: Mountain Squallclimber 319 yd from every live point'),
(920003124, 264306, 4285.39, -2688.89, 'removed: Awakened Fel Ash Slime 223 yd from every live point'),
(920003125, 264306, 4293.95, -2627.77, 'removed: Awakened Fel Ash Slime 163 yd from every live point');
DELETE d FROM `everlake_drops` d
WHERE NOT EXISTS (SELECT 1 FROM `creature` c WHERE c.`guid` = d.`guid` AND c.`id` = d.`id`
  AND ABS(c.`position_x` - d.`old_x`) < 1 AND ABS(c.`position_y` - d.`old_y`) < 1)
   OR EXISTS (SELECT 1 FROM `pool_members` p WHERE p.`type` = 0 AND p.`spawnId` = d.`guid`)
   OR EXISTS (SELECT 1 FROM `game_event_creature` e WHERE e.`guid` = d.`guid`);
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `k2`, `k3`, `k4`, `file`, `note`)
SELECT 'creature', d.`guid`, 0, 0, 0, @EVERLAKE_FILE, d.`note` FROM `everlake_drops` d;
DELETE a FROM `creature_addon` a JOIN `everlake_drops` d ON d.`guid` = a.`guid`;
DELETE g FROM `spawn_group` g JOIN `everlake_drops` d ON d.`guid` = g.`spawnId` WHERE g.`spawnType` = 0;
DELETE c FROM `creature` c JOIN `everlake_drops` d ON d.`guid` = c.`guid`;
DROP TEMPORARY TABLE `everlake_drops`;

-- Gameobjects (the same check over the 2,091 imported object spawns that are neither sniffed nor tied to an event,
-- against Wowhead Forever pins, QuestieDB object points and traces and Icy Veins' recorded points: 1,490 have a point on
-- their map, 13 stand more than 40 yards off; two are plain):
--   Orthas's Hammer 461639 (47500105, core Karrz 0139 2026_11_22_50): 448 yards from QuestieDB's and Icy Veins' point
--     (2012 -4560, Eastern Plaguelands). Moves there. INFERRED height: the point is inside a building with floors at
--     75, 79.5 and 85-86; the ground floor (74.99) is used, no source gives a height.
UPDATE `gameobject` g
SET g.`position_x` = 2012.0, g.`position_y` = -4560.0, g.`position_z` = 74.99
WHERE g.`guid` = 47500105 AND g.`id` = 461639 AND ABS(g.`position_x` - 1708.12) < 1 AND ABS(g.`position_y` + 4893.26) < 1;
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `k2`, `k3`, `k4`, `file`, `note`)
SELECT 'gameobject', 47500105, 0, 0, 0, @EVERLAKE_FILE, 'Orthas''s Hammer onto QuestieDB / Icy Veins point; ground floor INFERRED'
FROM `gameobject` g WHERE g.`guid` = 47500105 AND g.`id` = 461639 AND g.`position_x` = 2012.0;
--   Apple Bob 180523 (900000000, import slice 4): a Hallow's End tub standing all year in Razor Hill, on top of the
--     realm's own Hallow's End Apple Bob 30332855 (event 12, same spot). Removed; the event one stays.
SET @EVERLAKE_APPLE := (SELECT COUNT(*) FROM `gameobject` g WHERE g.`guid` = 900000000 AND g.`id` = 180523
  AND NOT EXISTS (SELECT 1 FROM `game_event_gameobject` e WHERE e.`guid` = 900000000)
  AND EXISTS (SELECT 1 FROM `game_event_gameobject` e JOIN `gameobject` o ON o.`guid` = e.`guid` WHERE o.`id` = 180523 AND o.`map` = 1
    AND ABS(o.`position_x` - g.`position_x`) < 5 AND ABS(o.`position_y` - g.`position_y`) < 5));
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `k2`, `k3`, `k4`, `file`, `note`)
SELECT 'gameobject', 900000000, 0, 0, 0, @EVERLAKE_FILE, 'removed: year-round Apple Bob over the Hallow''s End one (30332855)'
FROM DUAL WHERE @EVERLAKE_APPLE = 1;
DELETE FROM `gameobject` WHERE @EVERLAKE_APPLE = 1 AND `guid` = 900000000 AND `id` = 180523;
DELETE FROM `gameobject_addon` WHERE `guid` = 900000000 AND NOT EXISTS (SELECT 1 FROM `gameobject` WHERE `guid` = 900000000);
DELETE FROM `spawn_group` WHERE `spawnType` = 1 AND `spawnId` = 900000000 AND NOT EXISTS (SELECT 1 FROM `gameobject` WHERE `guid` = 900000000);

COMMIT;


-- ===== Everlake 2026_11_28_30_world_everlake_spawn_rows_keep_template_auras.sql =====
-- Spawns whose own addon row hides their creature's auras (stealth detection, stealth, armors, sleep and the rest).
-- 2026_11_28_30_world_everlake_spawn_rows_keep_template_auras.sql: written by hand, not tried in game (2026-11-27).
--
-- The core takes a spawn's creature_addon row INSTEAD of its creature's template addon (Creature::GetCreatureAddon).
-- On the realm (PTR, 2026-11-27) 476 spawn rows of 179 creatures have an addon row with no auras at all while their
-- creature's template addon has some; 368 of them carry a patrol path (PathId 800...) that the VMaNGOS waypoint import
-- wrote without copying the template's auras. Those spawns lack what every other spawn of the same creature has, e.g.:
--   Invisibility and Stealth Detection 18950: 66 rows of 19 creatures (Booty Bay, Gadgetzan, Ratchet, Everlook and
--     Steamwheedle Bruisers, Coldridge Mountaineers, Northshire Guards, Den Grunts, Deathguards Oliver and Phillip,
--     Moonglade Wardens, Shadowglen Sentinels, Cenarion Hold Infantry, Argent Sentries, Ancient Core Hounds, the
--     Thunder Bluff hunters); Infernal Sentry 8278 + 8279.
--   Armors 12544 (Dalaran Wizards and Apprentices, Defias Conjurers, Evokers, Squallshapers and others), stealth 5916 /
--   6408 (Shadowstalkers, Stalkers, Wastewander Rogues), invisibility 16380 (Eldreth Spectres), the Lazy Peons' sleep
--   17743, Stormwind Guards' 5301, and the rest.
-- No live source in the tracker records creature auras, so this goes by the realm's own templates: each such row gets
-- its template's auras; paths, emotes, mounts and stand states stay. Rows that have auras of their own are left alone.
-- Covers the rows 2026_11_27_80 fixes too (that file runs first; nothing is left for this one there).
-- Every change is recorded in everlake_import_rows. Never edit this file once it is deployed: a later fix is a new file.
-- Running it again changes nothing.

CREATE TEMPORARY TABLE IF NOT EXISTS `everlake_import_rows` (
  `tbl` varchar(64) NOT NULL COMMENT 'world table of the row',
  `k1` bigint NOT NULL COMMENT 'the row''s key, in the table''s primary key order',
  `k2` bigint NOT NULL DEFAULT '0',
  `k3` bigint NOT NULL DEFAULT '0',
  `k4` bigint NOT NULL DEFAULT '0',
  `file` varchar(200) NOT NULL COMMENT 'the update file that added the row',
  `note` varchar(255) NOT NULL DEFAULT '' COMMENT 'the sources that gave it',
  PRIMARY KEY (`tbl`, `k1`, `k2`, `k3`, `k4`),
  KEY `file` (`file`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Rows the Everlake world import added';
SET @EVERLAKE_FILE := '2026_11_28_30_world_everlake_spawn_rows_keep_template_auras.sql';

START TRANSACTION;

INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `k2`, `k3`, `k4`, `file`, `note`)
SELECT 'creature_addon', ca.`guid`, 0, 0, 0, @EVERLAKE_FILE, LEFT(CONCAT('auras empty -> template ', t.`auras`, ' (creature ', c.`id`, ')'), 255)
FROM `creature_addon` ca JOIN `creature` c ON c.`guid` = ca.`guid` JOIN `creature_template_addon` t ON t.`entry` = c.`id`
WHERE IFNULL(ca.`auras`, '') = '' AND IFNULL(t.`auras`, '') <> '';
UPDATE `creature_addon` ca JOIN `creature` c ON c.`guid` = ca.`guid` JOIN `creature_template_addon` t ON t.`entry` = c.`id`
SET ca.`auras` = t.`auras`
WHERE IFNULL(ca.`auras`, '') = '' AND IFNULL(t.`auras`, '') <> '';

COMMIT;


-- ===== Everlake 2026_11_28_40_world_everlake_paths_not_walked.sql =====
-- Three spawns that have a waypoint path but never walk it.
-- 2026_11_28_40_world_everlake_paths_not_walked.sql: written by hand, not tried in game (2026-11-28).
--
-- The core picks a creature's movement from its spawn's MovementType (CreatureAISelector::SelectMovementGenerator); a
-- creature_addon PathId is walked only with WAYPOINT_MOTION_TYPE (2). These three carry a path with nodes, but their
-- MovementType is 0 (idle), and no script of theirs starts the path, so they stand still:
--   William 2533 (20079720, path 800797200, 82 nodes), Elaadrin Evengale 253847 (21101331, path 211013310, 6 nodes,
--   from a live sniff) and a Windshaper Shaman 256618 (21101578, path 211015780, 6 nodes, from a live sniff).
-- Rows: MovementType 2, only while it is 0 and the path still has nodes. Every change is recorded in
-- everlake_import_rows. Never edit this file once it is deployed: a later fix is a new file. Running it again changes nothing.
--
-- Not changed: 45 spawns set to walk a path (MovementType 2) that have none (13 Drunken Bruisers, Moonrage worgen,
-- Brood of Nozdormu, Highperch Soarers, Soaring Razorbeaks, Blackrock Drakes and others): no source in the tracker has
-- their routes, so they stay as they are (the core leaves them standing).

CREATE TEMPORARY TABLE IF NOT EXISTS `everlake_import_rows` (
  `tbl` varchar(64) NOT NULL COMMENT 'world table of the row',
  `k1` bigint NOT NULL COMMENT 'the row''s key, in the table''s primary key order',
  `k2` bigint NOT NULL DEFAULT '0',
  `k3` bigint NOT NULL DEFAULT '0',
  `k4` bigint NOT NULL DEFAULT '0',
  `file` varchar(200) NOT NULL COMMENT 'the update file that added the row',
  `note` varchar(255) NOT NULL DEFAULT '' COMMENT 'the sources that gave it',
  PRIMARY KEY (`tbl`, `k1`, `k2`, `k3`, `k4`),
  KEY `file` (`file`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Rows the Everlake world import added';
SET @EVERLAKE_FILE := '2026_11_28_40_world_everlake_paths_not_walked.sql';

START TRANSACTION;

DROP TEMPORARY TABLE IF EXISTS `everlake_walk`;
DROP TEMPORARY TABLE IF EXISTS `everlake_walk`;
CREATE TEMPORARY TABLE `everlake_walk` (`guid` BIGINT UNSIGNED NOT NULL PRIMARY KEY, `id` INT UNSIGNED NOT NULL, `path` INT UNSIGNED NOT NULL);
INSERT INTO `everlake_walk` VALUES (20079720, 2533, 800797200), (21101331, 253847, 211013310), (21101578, 256618, 211015780);
DELETE w FROM `everlake_walk` w
WHERE NOT EXISTS (SELECT 1 FROM `creature` c JOIN `creature_addon` a ON a.`guid` = c.`guid`
    WHERE c.`guid` = w.`guid` AND c.`id` = w.`id` AND c.`MovementType` = 0 AND a.`PathId` = w.`path`)
   OR NOT EXISTS (SELECT 1 FROM `waypoint_path_node` n WHERE n.`PathId` = w.`path`);
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `k2`, `k3`, `k4`, `file`, `note`)
SELECT 'creature', w.`guid`, 0, 0, 0, @EVERLAKE_FILE, CONCAT('MovementType 0 -> 2: walks its path ', w.`path`) FROM `everlake_walk` w;
UPDATE `creature` c JOIN `everlake_walk` w ON w.`guid` = c.`guid` SET c.`MovementType` = 2;
DROP TEMPORARY TABLE `everlake_walk`;

COMMIT;


-- ===== Everlake 2026_11_28_50_world_everlake_patrol_rows_keep_template_addon.sql =====
-- Patrolling spawns whose path row hides their creature's mount, sheath, PvP flags or view distance.
-- 2026_11_28_50_world_everlake_patrol_rows_keep_template_addon.sql: written by hand, not tried in game (2026-11-28).
--
-- The core takes a spawn's creature_addon row INSTEAD of its creature's template addon (Creature::GetCreatureAddon). A
-- patrol row (PathId set) written without the template's other values leaves them at 0 for that spawn only, while the
-- creature's other spawns keep them. 2026_11_28_30 put back the auras; these are the other fields (PTR, 2026-11-28, 21
-- rows; emote and stand state lose nothing):
--   mount: Silas Darkmoon 14823 (2 of 2, both patrolling) and Peacekeeper 263930 (2 of 5) walk on foot.
--   visibilityDistanceType: Emeriss 14889 (1 of 1) is seen only from the usual range.
--   SheathState: one Dark Iron Looter 263396 (of 32).
--   PvPFlags: patrolling Stormpike, Silverwing and Defilers Emissaries (3 of 34, 3 of 34, 3 of 31), Thunder Bluff Revelers
--   (2 of 26), William 2533, Donna 2532, Miss Danna 3513, Karlee Chaddis 2330.
-- Rows: only rows with a path, only fields that are 0 there and set on the template; the rest of each row stays.
-- Left alone: creatures whose every spawn differs from the template the same way (all 14 Lazy Peons unarmed, all 86
-- Winter Revelers, the Festival Flamekeepers, Khaz Modan Rams, Tesla Coils, Guards Narrisha, Kahil and Tark): those are
-- the source's choice, not a patrol row.
-- No live source in the tracker records these fields, so this goes by the realm's own templates. Every changed row is
-- recorded in everlake_import_rows. Never edit this file once it is deployed: a later fix is a new file.
-- Running it again changes nothing.

CREATE TEMPORARY TABLE IF NOT EXISTS `everlake_import_rows` (
  `tbl` varchar(64) NOT NULL COMMENT 'world table of the row',
  `k1` bigint NOT NULL COMMENT 'the row''s key, in the table''s primary key order',
  `k2` bigint NOT NULL DEFAULT '0',
  `k3` bigint NOT NULL DEFAULT '0',
  `k4` bigint NOT NULL DEFAULT '0',
  `file` varchar(200) NOT NULL COMMENT 'the update file that added the row',
  `note` varchar(255) NOT NULL DEFAULT '' COMMENT 'the sources that gave it',
  PRIMARY KEY (`tbl`, `k1`, `k2`, `k3`, `k4`),
  KEY `file` (`file`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Rows the Everlake world import added';
SET @EVERLAKE_FILE := '2026_11_28_50_world_everlake_patrol_rows_keep_template_addon.sql';

START TRANSACTION;

-- record first (k2 = 50 keeps these apart from the auras file's rows for the same guids)
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `k2`, `k3`, `k4`, `file`, `note`)
SELECT 'creature_addon', ca.`guid`, 50, 0, 0, @EVERLAKE_FILE, LEFT(CONCAT('patrol row takes the template''s:',
    IF(ca.`mount` = 0 AND t.`mount` <> 0, CONCAT(' mount ', t.`mount`), ''),
    IF(ca.`MountCreatureID` = 0 AND t.`MountCreatureID` <> 0, CONCAT(' MountCreatureID ', t.`MountCreatureID`), ''),
    IF(ca.`SheathState` = 0 AND t.`SheathState` <> 0, CONCAT(' SheathState ', t.`SheathState`), ''),
    IF(ca.`PvPFlags` = 0 AND t.`PvPFlags` <> 0, CONCAT(' PvPFlags ', t.`PvPFlags`), ''),
    IF(ca.`visibilityDistanceType` = 0 AND t.`visibilityDistanceType` <> 0, CONCAT(' visibilityDistanceType ', t.`visibilityDistanceType`), ''),
    IF(ca.`emote` = 0 AND t.`emote` <> 0, CONCAT(' emote ', t.`emote`), ''),
    IF(ca.`StandState` = 0 AND t.`StandState` <> 0, CONCAT(' StandState ', t.`StandState`), ''),
    ' (creature ', c.`id`, ')'), 255)
FROM `creature_addon` ca JOIN `creature` c ON c.`guid` = ca.`guid` JOIN `creature_template_addon` t ON t.`entry` = c.`id`
WHERE ca.`PathId` > 0 AND (
     (ca.`mount` = 0 AND t.`mount` <> 0) OR (ca.`MountCreatureID` = 0 AND t.`MountCreatureID` <> 0)
  OR (ca.`SheathState` = 0 AND t.`SheathState` <> 0) OR (ca.`PvPFlags` = 0 AND t.`PvPFlags` <> 0)
  OR (ca.`visibilityDistanceType` = 0 AND t.`visibilityDistanceType` <> 0)
  OR (ca.`emote` = 0 AND t.`emote` <> 0) OR (ca.`StandState` = 0 AND t.`StandState` <> 0));

UPDATE `creature_addon` ca JOIN `creature` c ON c.`guid` = ca.`guid` JOIN `creature_template_addon` t ON t.`entry` = c.`id`
SET ca.`mount` = IF(ca.`mount` = 0, t.`mount`, ca.`mount`),
    ca.`MountCreatureID` = IF(ca.`MountCreatureID` = 0, t.`MountCreatureID`, ca.`MountCreatureID`),
    ca.`SheathState` = IF(ca.`SheathState` = 0, t.`SheathState`, ca.`SheathState`),
    ca.`PvPFlags` = IF(ca.`PvPFlags` = 0, t.`PvPFlags`, ca.`PvPFlags`),
    ca.`visibilityDistanceType` = IF(ca.`visibilityDistanceType` = 0, t.`visibilityDistanceType`, ca.`visibilityDistanceType`),
    ca.`emote` = IF(ca.`emote` = 0, t.`emote`, ca.`emote`),
    ca.`StandState` = IF(ca.`StandState` = 0, t.`StandState`, ca.`StandState`)
WHERE ca.`PathId` > 0 AND (
     (ca.`mount` = 0 AND t.`mount` <> 0) OR (ca.`MountCreatureID` = 0 AND t.`MountCreatureID` <> 0)
  OR (ca.`SheathState` = 0 AND t.`SheathState` <> 0) OR (ca.`PvPFlags` = 0 AND t.`PvPFlags` <> 0)
  OR (ca.`visibilityDistanceType` = 0 AND t.`visibilityDistanceType` <> 0)
  OR (ca.`emote` = 0 AND t.`emote` <> 0) OR (ca.`StandState` = 0 AND t.`StandState` <> 0));

COMMIT;


-- ===== Everlake 2026_11_28_60_world_everlake_missing_creature_loot.sql =====
-- Spawned creatures that drop nothing on the realm but drop loot on live.
-- 2026_11_28_60_world_everlake_missing_creature_loot.sql: written by hand, not tried in game (2026-11-28).
--
-- Checked: every spawned creature (9,707) whose difficulty-0 row has no LootID (5,026; most are townsfolk and critters
-- that rightly drop nothing) against Wowhead Forever's drop tabs (kills and drop counts), Icy Veins' recorded loot and
-- EG Link's loot record. Critters' "drops" there are skinning (Icy Veins spell 8613), not corpse loot, and are left out.
-- 11 creatures drop corpse loot on live with a real kill sample:
--   a) Nethergarde Soldier 5999 (56 spawns; Wowhead 745 kills, Mageweave Cloth in 73%), Nethergarde Elite 7851 (14) and
--      Nethergarde Officer 6003 (5) HAVE their Classic loot tables (38, 20 and 18 rows, entry = creature id) but their
--      difficulty row's LootID is 0, so the core never uses them. LootID set to the table.
--   b) No table at all; one is built from Wowhead Forever's kill counts (chance = drops / kills, stack sizes as Wowhead
--      shows; items seen only once left out as noise; quest items QuestRequired). LootID = the creature id (free).
--      Mindless Gorger 268300 and Saltscale Muckdweller 258849 (The Drowned City; 1,289 and 966 kills, world drops; plus
--      the dungeon's Craftsman's Writ reference 9500002 at 0.5 as its other mobs have), Brashann Grimdark 260440 (285),
--      Ur'dan 14522 (129), Mazzogore 252457 (72), Bethra'zel 263394 (39).
--   Left out: Dope'rel 9040 (Blackrock Depths' Seven) and Thane Korth'azz 16064 (Four Horsemen) loot from their shared
--   chests; Cavalry Guard 257080 (13 kills, one drop each: too thin).
-- Rows only go in while the creature still has LootID 0 and the table id is free. Every added row is recorded in
-- everlake_import_rows. Never edit this file once it is deployed: a later fix is a new file. Running it again changes nothing.

CREATE TEMPORARY TABLE IF NOT EXISTS `everlake_import_rows` (
  `tbl` varchar(64) NOT NULL COMMENT 'world table of the row',
  `k1` bigint NOT NULL COMMENT 'the row''s key, in the table''s primary key order',
  `k2` bigint NOT NULL DEFAULT '0',
  `k3` bigint NOT NULL DEFAULT '0',
  `k4` bigint NOT NULL DEFAULT '0',
  `file` varchar(200) NOT NULL COMMENT 'the update file that added the row',
  `note` varchar(255) NOT NULL DEFAULT '' COMMENT 'the sources that gave it',
  PRIMARY KEY (`tbl`, `k1`, `k2`, `k3`, `k4`),
  KEY `file` (`file`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Rows the Everlake world import added';
SET @EVERLAKE_FILE := '2026_11_28_60_world_everlake_missing_creature_loot.sql';

START TRANSACTION;

-- a) Nethergarde: link the tables they already have
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `k2`, `k3`, `k4`, `file`, `note`)
SELECT 'creature_template_difficulty', d.`Entry`, 0, 0, 0, @EVERLAKE_FILE, CONCAT('LootID 0 -> ', d.`Entry`, ': its own Classic table (Wowhead Forever: drops loot)')
FROM `creature_template_difficulty` d
WHERE d.`Entry` IN (5999, 7851, 6003) AND d.`DifficultyID` = 0 AND d.`LootID` = 0
  AND EXISTS (SELECT 1 FROM `creature_loot_template` l WHERE l.`Entry` = d.`Entry`);
UPDATE `creature_template_difficulty` d SET d.`LootID` = d.`Entry`
WHERE d.`Entry` IN (5999, 7851, 6003) AND d.`DifficultyID` = 0 AND d.`LootID` = 0
  AND EXISTS (SELECT 1 FROM `creature_loot_template` l WHERE l.`Entry` = d.`Entry`);

-- b) new tables from Wowhead Forever's kill counts
DROP TEMPORARY TABLE IF EXISTS `everlake_loot`;
DROP TEMPORARY TABLE IF EXISTS `everlake_loot`;
CREATE TEMPORARY TABLE `everlake_loot` (`entry` INT UNSIGNED NOT NULL, `item` INT UNSIGNED NOT NULL, `chance` FLOAT NOT NULL,
  `quest` TINYINT NOT NULL, `mn` TINYINT UNSIGNED NOT NULL, `mx` TINYINT UNSIGNED NOT NULL, `note` VARCHAR(120) NOT NULL, PRIMARY KEY (`entry`, `item`));
INSERT INTO `everlake_loot` VALUES
(268300,863,2.793,0,1,1,'Wowhead Forever 36/1289'),
(268300,864,1.629,0,1,1,'Wowhead Forever 21/1289'),
(268300,1207,0.543,0,1,1,'Wowhead Forever 7/1289'),
(268300,1465,2.250,0,1,1,'Wowhead Forever 29/1289'),
(268300,1625,0.543,0,1,1,'Wowhead Forever 7/1289'),
(268300,1988,0.776,0,1,1,'Wowhead Forever 10/1289'),
(268300,1990,1.086,0,1,1,'Wowhead Forever 14/1289'),
(268300,4038,1.396,0,1,1,'Wowhead Forever 18/1289'),
(268300,4041,0.543,0,1,1,'Wowhead Forever 7/1289'),
(268300,4042,0.621,0,1,1,'Wowhead Forever 8/1289'),
(268300,4043,0.853,0,1,1,'Wowhead Forever 11/1289'),
(268300,4044,0.310,0,1,1,'Wowhead Forever 4/1289'),
(268300,4057,0.388,0,1,1,'Wowhead Forever 5/1289'),
(268300,4058,0.155,0,1,1,'Wowhead Forever 2/1289'),
(268300,4059,1.164,0,1,1,'Wowhead Forever 15/1289'),
(268300,4060,0.233,0,1,1,'Wowhead Forever 3/1289'),
(268300,4066,0.155,0,1,1,'Wowhead Forever 2/1289'),
(268300,4067,0.698,0,1,1,'Wowhead Forever 9/1289'),
(268300,4070,0.233,0,1,1,'Wowhead Forever 3/1289'),
(268300,4074,0.310,0,1,1,'Wowhead Forever 4/1289'),
(268300,4078,0.388,0,1,1,'Wowhead Forever 5/1289'),
(268300,4079,0.388,0,1,1,'Wowhead Forever 5/1289'),
(268300,4087,0.465,0,1,1,'Wowhead Forever 6/1289'),
(268300,4725,0.310,0,1,1,'Wowhead Forever 4/1289'),
(268300,4726,0.388,0,1,1,'Wowhead Forever 5/1289'),
(268300,4727,0.543,0,1,1,'Wowhead Forever 7/1289'),
(268300,4729,0.853,0,1,1,'Wowhead Forever 11/1289'),
(268300,4731,0.698,0,1,1,'Wowhead Forever 9/1289'),
(268300,4732,1.164,0,1,1,'Wowhead Forever 15/1289'),
(268300,5009,0.310,0,1,1,'Wowhead Forever 4/1289'),
(268300,5011,0.388,0,1,1,'Wowhead Forever 5/1289'),
(268300,5215,0.155,0,1,1,'Wowhead Forever 2/1289'),
(268300,6402,0.853,0,1,1,'Wowhead Forever 11/1289'),
(268300,6405,0.310,0,1,1,'Wowhead Forever 4/1289'),
(268300,6411,0.155,0,1,1,'Wowhead Forever 2/1289'),
(268300,6412,0.931,0,1,1,'Wowhead Forever 12/1289'),
(268300,6413,1.009,0,1,1,'Wowhead Forever 13/1289'),
(268300,6416,0.776,0,1,1,'Wowhead Forever 10/1289'),
(268300,6417,1.396,0,1,1,'Wowhead Forever 18/1289'),
(268300,6418,1.164,0,1,1,'Wowhead Forever 15/1289'),
(268300,6419,1.319,0,1,1,'Wowhead Forever 17/1289'),
(268300,6420,0.853,0,1,1,'Wowhead Forever 11/1289'),
(268300,6421,1.552,0,1,1,'Wowhead Forever 20/1289'),
(268300,6422,0.931,0,1,1,'Wowhead Forever 12/1289'),
(268300,6432,0.310,0,1,1,'Wowhead Forever 4/1289'),
(268300,7111,0.698,0,1,1,'Wowhead Forever 9/1289'),
(268300,7429,0.233,0,1,1,'Wowhead Forever 3/1289'),
(268300,7431,0.388,0,1,1,'Wowhead Forever 5/1289'),
(268300,7432,1.396,0,1,1,'Wowhead Forever 18/1289'),
(268300,7433,1.552,0,1,1,'Wowhead Forever 20/1289'),
(268300,7434,0.931,0,1,1,'Wowhead Forever 12/1289'),
(268300,7435,0.931,0,1,1,'Wowhead Forever 12/1289'),
(268300,7437,0.233,0,1,1,'Wowhead Forever 3/1289'),
(268300,7438,0.698,0,1,1,'Wowhead Forever 9/1289'),
(268300,7440,1.086,0,1,1,'Wowhead Forever 14/1289'),
(268300,7441,0.853,0,1,1,'Wowhead Forever 11/1289'),
(268300,7443,1.009,0,1,1,'Wowhead Forever 13/1289'),
(268300,7444,1.086,0,1,1,'Wowhead Forever 14/1289'),
(268300,7445,1.009,0,1,1,'Wowhead Forever 13/1289'),
(268300,7446,0.155,0,1,1,'Wowhead Forever 2/1289'),
(268300,7447,0.465,0,1,1,'Wowhead Forever 6/1289'),
(268300,7448,0.621,0,1,1,'Wowhead Forever 8/1289'),
(268300,7454,0.155,0,1,1,'Wowhead Forever 2/1289'),
(268300,7455,0.233,0,1,1,'Wowhead Forever 3/1289'),
(268300,7456,0.698,0,1,1,'Wowhead Forever 9/1289'),
(268300,7457,0.931,0,1,1,'Wowhead Forever 12/1289'),
(268300,7458,0.931,0,1,1,'Wowhead Forever 12/1289'),
(268300,7459,0.776,0,1,1,'Wowhead Forever 10/1289'),
(268300,7461,0.388,0,1,1,'Wowhead Forever 5/1289'),
(268300,7462,0.931,0,1,1,'Wowhead Forever 12/1289'),
(268300,7463,1.009,0,1,1,'Wowhead Forever 13/1289'),
(268300,7465,0.465,0,1,1,'Wowhead Forever 6/1289'),
(268300,7474,0.465,0,1,1,'Wowhead Forever 6/1289'),
(268300,7476,0.621,0,1,1,'Wowhead Forever 8/1289'),
(268300,7483,0.388,0,1,1,'Wowhead Forever 5/1289'),
(268300,7484,0.155,0,1,1,'Wowhead Forever 2/1289'),
(268300,7489,0.155,0,1,1,'Wowhead Forever 2/1289'),
(268300,7492,0.698,0,1,1,'Wowhead Forever 9/1289'),
(268300,7493,0.776,0,1,1,'Wowhead Forever 10/1289'),
(268300,7556,0.388,0,1,1,'Wowhead Forever 5/1289'),
(268300,8188,2.172,0,1,1,'Wowhead Forever 28/1289'),
(268300,9844,0.543,0,1,1,'Wowhead Forever 7/1289'),
(268300,9848,0.310,0,1,1,'Wowhead Forever 4/1289'),
(268300,9849,0.465,0,1,1,'Wowhead Forever 6/1289'),
(268300,9850,0.698,0,1,1,'Wowhead Forever 9/1289'),
(268300,9851,0.931,0,1,1,'Wowhead Forever 12/1289'),
(268300,9852,0.388,0,1,1,'Wowhead Forever 5/1289'),
(268300,9854,1.319,0,1,1,'Wowhead Forever 17/1289'),
(268300,9856,0.621,0,1,1,'Wowhead Forever 8/1289'),
(268300,9859,0.388,0,1,1,'Wowhead Forever 5/1289'),
(268300,9862,1.319,0,1,1,'Wowhead Forever 17/1289'),
(268300,9863,0.621,0,1,1,'Wowhead Forever 8/1289'),
(268300,9864,0.233,0,1,1,'Wowhead Forever 3/1289'),
(268300,9866,0.698,0,1,1,'Wowhead Forever 9/1289'),
(268300,9870,0.465,0,1,1,'Wowhead Forever 6/1289'),
(268300,9871,1.009,0,1,1,'Wowhead Forever 13/1289'),
(268300,9872,1.086,0,1,1,'Wowhead Forever 14/1289'),
(268300,9873,0.621,0,1,1,'Wowhead Forever 8/1289'),
(268300,9875,0.465,0,1,1,'Wowhead Forever 6/1289'),
(268300,9876,0.776,0,1,1,'Wowhead Forever 10/1289'),
(268300,9877,1.319,0,1,1,'Wowhead Forever 17/1289'),
(268300,9878,0.155,0,1,1,'Wowhead Forever 2/1289'),
(268300,9879,0.388,0,1,1,'Wowhead Forever 5/1289'),
(268300,9880,0.310,0,1,1,'Wowhead Forever 4/1289'),
(268300,9881,0.155,0,1,1,'Wowhead Forever 2/1289'),
(268300,9885,0.310,0,1,1,'Wowhead Forever 4/1289'),
(268300,9886,0.310,0,1,1,'Wowhead Forever 4/1289'),
(268300,9889,0.388,0,1,1,'Wowhead Forever 5/1289'),
(268300,9890,0.698,0,1,1,'Wowhead Forever 9/1289'),
(268300,9891,0.931,0,1,1,'Wowhead Forever 12/1289'),
(268300,9892,0.388,0,1,1,'Wowhead Forever 5/1289'),
(268300,9894,0.155,0,1,1,'Wowhead Forever 2/1289'),
(268300,9895,0.388,0,1,1,'Wowhead Forever 5/1289'),
(268300,9896,0.310,0,1,1,'Wowhead Forever 4/1289'),
(268300,9898,1.086,0,1,1,'Wowhead Forever 14/1289'),
(268300,9900,0.310,0,1,1,'Wowhead Forever 4/1289'),
(268300,9901,0.310,0,1,1,'Wowhead Forever 4/1289'),
(268300,9929,0.155,0,1,1,'Wowhead Forever 2/1289'),
(268300,11971,1.086,0,1,1,'Wowhead Forever 14/1289'),
(268300,11972,0.621,0,1,1,'Wowhead Forever 8/1289'),
(268300,11986,0.698,0,1,1,'Wowhead Forever 9/1289'),
(268300,11997,0.543,0,1,1,'Wowhead Forever 7/1289'),
(268300,12010,0.621,0,1,1,'Wowhead Forever 8/1289'),
(268300,12020,0.310,0,1,1,'Wowhead Forever 4/1289'),
(268300,12022,0.233,0,1,1,'Wowhead Forever 3/1289'),
(268300,12030,0.388,0,1,1,'Wowhead Forever 5/1289'),
(268300,12040,1.164,0,1,1,'Wowhead Forever 15/1289'),
(268300,15213,0.465,0,1,1,'Wowhead Forever 6/1289'),
(268300,15214,0.621,0,1,1,'Wowhead Forever 8/1289'),
(268300,15226,2.793,0,1,1,'Wowhead Forever 36/1289'),
(268300,15233,1.164,0,1,1,'Wowhead Forever 15/1289'),
(268300,15234,0.776,0,1,1,'Wowhead Forever 10/1289'),
(268300,15243,1.319,0,1,1,'Wowhead Forever 17/1289'),
(268300,15260,1.707,0,1,1,'Wowhead Forever 22/1289'),
(268300,15261,1.009,0,1,1,'Wowhead Forever 13/1289'),
(268300,15322,1.241,0,1,1,'Wowhead Forever 16/1289'),
(268300,15918,0.465,0,1,1,'Wowhead Forever 6/1289'),
(268300,15929,0.543,0,1,1,'Wowhead Forever 7/1289'),
(268300,15935,0.155,0,1,1,'Wowhead Forever 2/1289'),
(268300,9500002,0.5,0,1,1,'REF Craftsman''s Writ dungeon drop (INFERRED), as the other Drowned City mobs'),
(258849,863,2.692,0,1,1,'Wowhead Forever 26/966'),
(258849,864,1.863,0,1,1,'Wowhead Forever 18/966'),
(258849,1207,1.035,0,1,1,'Wowhead Forever 10/966'),
(258849,1465,2.899,0,1,1,'Wowhead Forever 28/966'),
(258849,1625,0.207,0,1,1,'Wowhead Forever 2/966'),
(258849,1988,1.242,0,1,1,'Wowhead Forever 12/966'),
(258849,1990,1.035,0,1,1,'Wowhead Forever 10/966'),
(258849,4038,0.725,0,1,1,'Wowhead Forever 7/966'),
(258849,4041,0.725,0,1,1,'Wowhead Forever 7/966'),
(258849,4042,0.725,0,1,1,'Wowhead Forever 7/966'),
(258849,4043,0.828,0,1,1,'Wowhead Forever 8/966'),
(258849,4044,0.207,0,1,1,'Wowhead Forever 2/966'),
(258849,4057,0.621,0,1,1,'Wowhead Forever 6/966'),
(258849,4058,0.207,0,1,1,'Wowhead Forever 2/966'),
(258849,4059,0.828,0,1,1,'Wowhead Forever 8/966'),
(258849,4060,0.518,0,1,1,'Wowhead Forever 5/966'),
(258849,4066,0.311,0,1,1,'Wowhead Forever 3/966'),
(258849,4067,1.035,0,1,1,'Wowhead Forever 10/966'),
(258849,4070,0.207,0,1,1,'Wowhead Forever 2/966'),
(258849,4078,0.311,0,1,1,'Wowhead Forever 3/966'),
(258849,4079,0.725,0,1,1,'Wowhead Forever 7/966'),
(258849,4725,0.311,0,1,1,'Wowhead Forever 3/966'),
(258849,4729,0.414,0,1,1,'Wowhead Forever 4/966'),
(258849,4731,0.311,0,1,1,'Wowhead Forever 3/966'),
(258849,4732,0.932,0,1,1,'Wowhead Forever 9/966'),
(258849,4735,0.207,0,1,1,'Wowhead Forever 2/966'),
(258849,5009,0.621,0,1,1,'Wowhead Forever 6/966'),
(258849,5215,0.414,0,1,1,'Wowhead Forever 4/966'),
(258849,6402,0.621,0,1,1,'Wowhead Forever 6/966'),
(258849,6405,0.414,0,1,1,'Wowhead Forever 4/966'),
(258849,6412,0.414,0,1,1,'Wowhead Forever 4/966'),
(258849,6413,0.932,0,1,1,'Wowhead Forever 9/966'),
(258849,6416,1.553,0,1,1,'Wowhead Forever 15/966'),
(258849,6417,0.932,0,1,1,'Wowhead Forever 9/966'),
(258849,6418,0.621,0,1,1,'Wowhead Forever 6/966'),
(258849,6419,1.139,0,1,1,'Wowhead Forever 11/966'),
(258849,6420,0.311,0,1,1,'Wowhead Forever 3/966'),
(258849,6421,1.139,0,1,1,'Wowhead Forever 11/966'),
(258849,6422,0.621,0,1,1,'Wowhead Forever 6/966'),
(258849,6432,0.207,0,1,1,'Wowhead Forever 2/966'),
(258849,7111,0.414,0,1,1,'Wowhead Forever 4/966'),
(258849,7112,0.621,0,1,1,'Wowhead Forever 6/966'),
(258849,7429,0.207,0,1,1,'Wowhead Forever 2/966'),
(258849,7430,0.311,0,1,1,'Wowhead Forever 3/966'),
(258849,7432,1.035,0,1,1,'Wowhead Forever 10/966'),
(258849,7433,1.760,0,1,1,'Wowhead Forever 17/966'),
(258849,7434,1.346,0,1,1,'Wowhead Forever 13/966'),
(258849,7435,0.932,0,1,1,'Wowhead Forever 9/966'),
(258849,7437,0.311,0,1,1,'Wowhead Forever 3/966'),
(258849,7438,0.207,0,1,1,'Wowhead Forever 2/966'),
(258849,7439,0.518,0,1,1,'Wowhead Forever 5/966'),
(258849,7440,0.414,0,1,1,'Wowhead Forever 4/966'),
(258849,7441,0.932,0,1,1,'Wowhead Forever 9/966'),
(258849,7443,1.139,0,1,1,'Wowhead Forever 11/966'),
(258849,7444,1.449,0,1,1,'Wowhead Forever 14/966'),
(258849,7445,1.035,0,1,1,'Wowhead Forever 10/966'),
(258849,7446,0.621,0,1,1,'Wowhead Forever 6/966'),
(258849,7448,0.414,0,1,1,'Wowhead Forever 4/966'),
(258849,7454,0.518,0,1,1,'Wowhead Forever 5/966'),
(258849,7455,0.311,0,1,1,'Wowhead Forever 3/966'),
(258849,7456,0.621,0,1,1,'Wowhead Forever 6/966'),
(258849,7457,0.932,0,1,1,'Wowhead Forever 9/966'),
(258849,7458,0.932,0,1,1,'Wowhead Forever 9/966'),
(258849,7459,1.242,0,1,1,'Wowhead Forever 12/966'),
(258849,7461,0.311,0,1,1,'Wowhead Forever 3/966'),
(258849,7462,0.932,0,1,1,'Wowhead Forever 9/966'),
(258849,7463,0.518,0,1,1,'Wowhead Forever 5/966'),
(258849,7465,0.207,0,1,1,'Wowhead Forever 2/966'),
(258849,7472,0.207,0,1,1,'Wowhead Forever 2/966'),
(258849,7474,0.518,0,1,1,'Wowhead Forever 5/966'),
(258849,7476,0.414,0,1,1,'Wowhead Forever 4/966'),
(258849,7483,0.414,0,1,1,'Wowhead Forever 4/966'),
(258849,7492,0.414,0,1,1,'Wowhead Forever 4/966'),
(258849,7493,0.311,0,1,1,'Wowhead Forever 3/966'),
(258849,7494,0.207,0,1,1,'Wowhead Forever 2/966'),
(258849,7610,0.311,0,1,1,'Wowhead Forever 3/966'),
(258849,8188,1.967,0,1,1,'Wowhead Forever 19/966'),
(258849,9844,0.311,0,1,1,'Wowhead Forever 3/966'),
(258849,9848,0.311,0,1,1,'Wowhead Forever 3/966'),
(258849,9849,0.621,0,1,1,'Wowhead Forever 6/966'),
(258849,9850,0.414,0,1,1,'Wowhead Forever 4/966'),
(258849,9851,0.725,0,1,1,'Wowhead Forever 7/966'),
(258849,9852,0.725,0,1,1,'Wowhead Forever 7/966'),
(258849,9854,1.242,0,1,1,'Wowhead Forever 12/966'),
(258849,9856,0.311,0,1,1,'Wowhead Forever 3/966'),
(258849,9859,0.725,0,1,1,'Wowhead Forever 7/966'),
(258849,9862,1.242,0,1,1,'Wowhead Forever 12/966'),
(258849,9863,1.242,0,1,1,'Wowhead Forever 12/966'),
(258849,9864,0.311,0,1,1,'Wowhead Forever 3/966'),
(258849,9866,0.725,0,1,1,'Wowhead Forever 7/966'),
(258849,9871,1.035,0,1,1,'Wowhead Forever 10/966'),
(258849,9872,0.932,0,1,1,'Wowhead Forever 9/966'),
(258849,9873,0.414,0,1,1,'Wowhead Forever 4/966'),
(258849,9875,0.311,0,1,1,'Wowhead Forever 3/966'),
(258849,9876,0.207,0,1,1,'Wowhead Forever 2/966'),
(258849,9877,1.242,0,1,1,'Wowhead Forever 12/966'),
(258849,9878,0.414,0,1,1,'Wowhead Forever 4/966'),
(258849,9879,0.725,0,1,1,'Wowhead Forever 7/966'),
(258849,9880,0.311,0,1,1,'Wowhead Forever 3/966'),
(258849,9881,0.207,0,1,1,'Wowhead Forever 2/966'),
(258849,9885,0.414,0,1,1,'Wowhead Forever 4/966'),
(258849,9886,0.518,0,1,1,'Wowhead Forever 5/966'),
(258849,9889,0.621,0,1,1,'Wowhead Forever 6/966'),
(258849,9890,0.828,0,1,1,'Wowhead Forever 8/966'),
(258849,9891,0.207,0,1,1,'Wowhead Forever 2/966'),
(258849,9892,0.518,0,1,1,'Wowhead Forever 5/966'),
(258849,9895,0.621,0,1,1,'Wowhead Forever 6/966'),
(258849,9896,0.621,0,1,1,'Wowhead Forever 6/966'),
(258849,9898,0.207,0,1,1,'Wowhead Forever 2/966'),
(258849,9900,0.207,0,1,1,'Wowhead Forever 2/966'),
(258849,9901,0.311,0,1,1,'Wowhead Forever 3/966'),
(258849,11971,0.932,0,1,1,'Wowhead Forever 9/966'),
(258849,11972,0.207,0,1,1,'Wowhead Forever 2/966'),
(258849,11986,0.207,0,1,1,'Wowhead Forever 2/966'),
(258849,11997,0.311,0,1,1,'Wowhead Forever 3/966'),
(258849,12010,1.139,0,1,1,'Wowhead Forever 11/966'),
(258849,12011,0.311,0,1,1,'Wowhead Forever 3/966'),
(258849,12030,0.311,0,1,1,'Wowhead Forever 3/966'),
(258849,12040,0.207,0,1,1,'Wowhead Forever 2/966'),
(258849,15213,1.139,0,1,1,'Wowhead Forever 11/966'),
(258849,15214,1.863,0,1,1,'Wowhead Forever 18/966'),
(258849,15226,2.277,0,1,1,'Wowhead Forever 22/966'),
(258849,15233,1.760,0,1,1,'Wowhead Forever 17/966'),
(258849,15234,1.139,0,1,1,'Wowhead Forever 11/966'),
(258849,15243,1.139,0,1,1,'Wowhead Forever 11/966'),
(258849,15260,2.484,0,1,1,'Wowhead Forever 24/966'),
(258849,15261,0.828,0,1,1,'Wowhead Forever 8/966'),
(258849,15322,1.242,0,1,1,'Wowhead Forever 12/966'),
(258849,15918,0.725,0,1,1,'Wowhead Forever 7/966'),
(258849,15929,0.828,0,1,1,'Wowhead Forever 8/966'),
(258849,16883,0.518,0,1,1,'Wowhead Forever 5/966'),
(258849,9500002,0.5,0,1,1,'REF Craftsman''s Writ dungeon drop (INFERRED), as the other Drowned City mobs'),
(260440,5759,0.702,0,1,1,'Wowhead Forever 2/285'),
(260440,8766,1.404,0,1,1,'Wowhead Forever 4/285'),
(260440,8952,5.965,0,1,1,'Wowhead Forever 17/285'),
(260440,14047,37.544,0,1,3,'Wowhead Forever 107/285'),
(14522,4599,10.853,0,1,1,'Wowhead Forever 14/129'),
(14522,1645,7.752,0,1,1,'Wowhead Forever 10/129'),
(14522,13140,4.651,1,1,1,'Wowhead Forever 6/129'),
(14522,14968,3.876,0,1,1,'Wowhead Forever 5/129'),
(14522,6149,2.326,0,1,1,'Wowhead Forever 3/129'),
(252457,8948,15.278,0,2,4,'Wowhead Forever 11/72'),
(252457,12662,13.889,0,1,1,'Wowhead Forever 10/72'),
(252457,13821,2.778,0,1,1,'Wowhead Forever 2/72'),
(252457,14047,25.000,0,1,2,'Wowhead Forever 18/72'),
(252457,14256,11.111,0,1,1,'Wowhead Forever 8/72'),
(263394,8948,7.692,0,2,3,'Wowhead Forever 3/39'),
(263394,12662,25.641,0,1,1,'Wowhead Forever 10/39'),
(263394,14047,25.641,0,1,2,'Wowhead Forever 10/39'),
(263394,14256,10.256,0,1,1,'Wowhead Forever 4/39');
-- only creatures that still have LootID 0, whose id is a free loot table
DROP TEMPORARY TABLE IF EXISTS `everlake_loot_ok`;
DROP TEMPORARY TABLE IF EXISTS `everlake_loot_ok`;
CREATE TEMPORARY TABLE `everlake_loot_ok` (`entry` INT UNSIGNED NOT NULL PRIMARY KEY);
INSERT INTO `everlake_loot_ok` (`entry`)
SELECT DISTINCT l.`entry` FROM `everlake_loot` l
WHERE EXISTS (SELECT 1 FROM `creature_template_difficulty` d WHERE d.`Entry` = l.`entry` AND d.`DifficultyID` = 0 AND d.`LootID` = 0)
  AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` c WHERE c.`Entry` = l.`entry`)
  AND NOT EXISTS (SELECT 1 FROM `creature_template_difficulty` d WHERE d.`LootID` = l.`entry`);
INSERT INTO `creature_loot_template` (`Entry`, `ItemType`, `Item`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT l.`entry`, IF(l.`item` = 9500002, 1, 0), l.`item`, l.`chance`, l.`quest`, 1, 0, l.`mn`, l.`mx`, LEFT(l.`note`, 100)
FROM `everlake_loot` l JOIN `everlake_loot_ok` o ON o.`entry` = l.`entry`;
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `k2`, `k3`, `k4`, `file`, `note`)
SELECT 'creature_loot_template', l.`entry`, IF(l.`item` = 9500002, 1, 0), l.`item`, 0, @EVERLAKE_FILE, l.`note`
FROM `everlake_loot` l JOIN `everlake_loot_ok` o ON o.`entry` = l.`entry`;
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `k2`, `k3`, `k4`, `file`, `note`)
SELECT 'creature_template_difficulty', o.`entry`, 0, 0, 0, @EVERLAKE_FILE, 'LootID 0 -> its new table (Wowhead Forever kill counts)' FROM `everlake_loot_ok` o;
UPDATE `creature_template_difficulty` d JOIN `everlake_loot_ok` o ON o.`entry` = d.`Entry` SET d.`LootID` = d.`Entry` WHERE d.`DifficultyID` = 0;
DROP TEMPORARY TABLE `everlake_loot_ok`;
DROP TEMPORARY TABLE `everlake_loot`;

COMMIT;


-- ===== Everlake 2026_11_28_70_world_everlake_missing_creature_gold.sql =====
-- Spawned creatures that drop no money on the realm but do on live.
-- 2026_11_28_70_world_everlake_missing_creature_gold.sql: written by hand, not tried in game (2026-11-28).
--
-- The core drops a creature's money only from its difficulty row's GoldMin / GoldMax (Unit::... generateMoneyLoot).
-- 6,696 of the 9,707 spawned creatures have both at 0; 326 of them drop money on live (Wowhead Forever's "Worth", the
-- average money per kill, or Icy Veins' recorded average coin from players' loot windows).
-- Range: measured on the realm's own creatures that have gold and a live figure (420 with Wowhead's Worth, 357 with Icy
-- Veins'): the realm's average gold matches Wowhead's Worth (median ratio 0.996), with GoldMin 0.345x and GoldMax 1.598x
-- of it; against Icy Veins the realm runs 1.158x, GoldMin 0.444x and GoldMax 1.933x. So GoldMin / GoldMax here are those
-- medians times Wowhead's Worth, else times Icy Veins' average coin.
-- Left out: 115 beasts whose only figure is Wowhead's Worth. Classic beasts rarely drop coin (71 of the realm's 1,171
-- do) and Icy Veins' live records show none for them; the 5 beasts Icy Veins records dropping coin are in.
-- Rows change only while GoldMin and GoldMax are both 0. Every change is recorded in everlake_import_rows.
-- Never edit this file once it is deployed: a later fix is a new file. Running it again changes nothing.

CREATE TEMPORARY TABLE IF NOT EXISTS `everlake_import_rows` (
  `tbl` varchar(64) NOT NULL COMMENT 'world table of the row',
  `k1` bigint NOT NULL COMMENT 'the row''s key, in the table''s primary key order',
  `k2` bigint NOT NULL DEFAULT '0',
  `k3` bigint NOT NULL DEFAULT '0',
  `k4` bigint NOT NULL DEFAULT '0',
  `file` varchar(200) NOT NULL COMMENT 'the update file that added the row',
  `note` varchar(255) NOT NULL DEFAULT '' COMMENT 'the sources that gave it',
  PRIMARY KEY (`tbl`, `k1`, `k2`, `k3`, `k4`),
  KEY `file` (`file`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Rows the Everlake world import added';
SET @EVERLAKE_FILE := '2026_11_28_70_world_everlake_missing_creature_gold.sql';

START TRANSACTION;

DROP TEMPORARY TABLE IF EXISTS `everlake_gold`;
DROP TEMPORARY TABLE IF EXISTS `everlake_gold`;
CREATE TEMPORARY TABLE `everlake_gold` (`entry` INT UNSIGNED NOT NULL PRIMARY KEY, `gmin` INT UNSIGNED NOT NULL, `gmax` INT UNSIGNED NOT NULL, `note` VARCHAR(80) NOT NULL);
INSERT INTO `everlake_gold` VALUES
(1283,26,112,'Icy Veins live coin 58'),
(1476,12,56,'Wowhead Forever worth 35'),
(1547,1,6,'Wowhead Forever worth 4'),
(1548,2,8,'Wowhead Forever worth 5'),
(1549,2,10,'Wowhead Forever worth 6'),
(1850,197,914,'Wowhead Forever worth 572'),
(2466,16,70,'Icy Veins live coin 36'),
(2469,15,64,'Icy Veins live coin 33'),
(2524,7,29,'Icy Veins live coin 15'),
(2525,13,56,'Icy Veins live coin 29'),
(2527,24,102,'Icy Veins live coin 53'),
(3102,1,6,'Wowhead Forever worth 4'),
(3638,3,13,'Wowhead Forever worth 8'),
(3640,5,22,'Wowhead Forever worth 14'),
(3928,14,64,'Wowhead Forever worth 40'),
(4625,6,27,'Icy Veins live coin 14'),
(7056,13,56,'Icy Veins live coin 29'),
(7307,14,66,'Wowhead Forever worth 41'),
(7308,15,70,'Wowhead Forever worth 44'),
(7310,6,27,'Icy Veins live coin 14'),
(10475,94,435,'Wowhead Forever worth 272'),
(10940,85,395,'Wowhead Forever worth 247'),
(11321,2,10,'Wowhead Forever worth 6'),
(11390,384,1777,'Wowhead Forever worth 1112'),
(11600,91,422,'Wowhead Forever worth 264'),
(11602,85,393,'Wowhead Forever worth 246'),
(11604,102,471,'Wowhead Forever worth 295'),
(11605,68,313,'Wowhead Forever worth 196'),
(11677,82,382,'Wowhead Forever worth 239'),
(12047,161,748,'Wowhead Forever worth 468'),
(12239,249,1152,'Wowhead Forever worth 721'),
(12240,243,1123,'Wowhead Forever worth 703'),
(12241,257,1192,'Wowhead Forever worth 746'),
(12242,294,1363,'Wowhead Forever worth 853'),
(12243,321,1488,'Wowhead Forever worth 931'),
(13076,19,83,'Icy Veins live coin 43'),
(14690,727,3365,'Wowhead Forever worth 2106'),
(15275,275444,1275822,'Wowhead Forever worth 798387'),
(15744,16573,76766,'Wowhead Forever worth 48039'),
(16215,2323,10759,'Wowhead Forever worth 6733'),
(16216,2328,10782,'Wowhead Forever worth 6747'),
(185334,14,67,'Wowhead Forever worth 42'),
(203139,62,286,'Wowhead Forever worth 179'),
(211764,54,249,'Wowhead Forever worth 156'),
(211765,44,203,'Wowhead Forever worth 127'),
(212699,18,85,'Wowhead Forever worth 53'),
(212703,73,337,'Wowhead Forever worth 211'),
(212706,78,363,'Wowhead Forever worth 227'),
(212727,30,141,'Wowhead Forever worth 88'),
(212728,31,142,'Wowhead Forever worth 89'),
(212729,31,142,'Wowhead Forever worth 89'),
(214456,59,273,'Wowhead Forever worth 171'),
(218032,170,786,'Wowhead Forever worth 492'),
(221171,30,141,'Wowhead Forever worth 88'),
(221172,31,142,'Wowhead Forever worth 89'),
(221174,24,112,'Wowhead Forever worth 70'),
(221175,26,120,'Wowhead Forever worth 75'),
(221176,52,241,'Wowhead Forever worth 151'),
(221200,79,368,'Wowhead Forever worth 230'),
(221204,81,376,'Wowhead Forever worth 235'),
(221206,24,113,'Wowhead Forever worth 71'),
(221207,31,144,'Wowhead Forever worth 90'),
(221259,79,368,'Wowhead Forever worth 230'),
(221260,52,240,'Wowhead Forever worth 150'),
(221261,141,655,'Wowhead Forever worth 410'),
(221262,142,658,'Wowhead Forever worth 412'),
(221263,26,121,'Wowhead Forever worth 76'),
(221265,81,374,'Wowhead Forever worth 234'),
(221266,136,631,'Wowhead Forever worth 395'),
(221267,60,278,'Wowhead Forever worth 174'),
(221325,80,371,'Wowhead Forever worth 232'),
(221326,52,240,'Wowhead Forever worth 150'),
(221331,80,372,'Wowhead Forever worth 233'),
(221367,80,369,'Wowhead Forever worth 231'),
(221369,52,240,'Wowhead Forever worth 150'),
(221370,114,526,'Wowhead Forever worth 329'),
(221371,121,559,'Wowhead Forever worth 350'),
(221375,20,93,'Wowhead Forever worth 58'),
(221377,20,94,'Wowhead Forever worth 59'),
(221391,116,537,'Wowhead Forever worth 336'),
(221393,81,374,'Wowhead Forever worth 234'),
(221651,142,660,'Wowhead Forever worth 413'),
(222233,252,1165,'Wowhead Forever worth 729'),
(222286,209,968,'Wowhead Forever worth 606'),
(222789,384,1779,'Wowhead Forever worth 1113'),
(236496,147,638,'Icy Veins live coin 330'),
(236573,149,690,'Wowhead Forever worth 432'),
(236867,129,561,'Icy Veins live coin 290'),
(236874,152,663,'Icy Veins live coin 343'),
(236876,165,717,'Icy Veins live coin 371'),
(239939,133,580,'Icy Veins live coin 300'),
(239971,245,1067,'Icy Veins live coin 552'),
(246805,7,31,'Icy Veins live coin 16'),
(247006,108,470,'Icy Veins live coin 243'),
(247013,103,448,'Icy Veins live coin 232'),
(247470,127,586,'Wowhead Forever worth 367'),
(247972,166,767,'Wowhead Forever worth 480'),
(249220,173,752,'Icy Veins live coin 389'),
(249221,151,659,'Icy Veins live coin 341'),
(249222,164,715,'Icy Veins live coin 370'),
(249223,119,516,'Icy Veins live coin 267'),
(249226,264,1148,'Icy Veins live coin 594'),
(249236,398,1732,'Icy Veins live coin 896'),
(249237,198,916,'Wowhead Forever worth 573'),
(250630,16,75,'Wowhead Forever worth 47'),
(250656,17,77,'Wowhead Forever worth 48'),
(250936,5,24,'Wowhead Forever worth 15'),
(252063,83,385,'Wowhead Forever worth 241'),
(252096,82,379,'Wowhead Forever worth 237'),
(252116,83,385,'Wowhead Forever worth 241'),
(252457,171,793,'Wowhead Forever worth 496'),
(253524,22,101,'Wowhead Forever worth 63'),
(253525,21,97,'Wowhead Forever worth 61'),
(253526,21,99,'Wowhead Forever worth 62'),
(254283,47,203,'Icy Veins live coin 105'),
(254284,49,229,'Wowhead Forever worth 143'),
(255003,69,318,'Wowhead Forever worth 199'),
(255066,18,83,'Wowhead Forever worth 52'),
(255068,18,83,'Wowhead Forever worth 52'),
(255069,19,86,'Wowhead Forever worth 54'),
(255070,18,81,'Wowhead Forever worth 51'),
(255071,1,2,'Icy Veins live coin 1'),
(255072,18,81,'Wowhead Forever worth 51'),
(255238,41,189,'Wowhead Forever worth 118'),
(255560,52,240,'Wowhead Forever worth 150'),
(255770,56,260,'Wowhead Forever worth 163'),
(255772,57,262,'Wowhead Forever worth 164'),
(255774,54,251,'Wowhead Forever worth 157'),
(255849,62,288,'Wowhead Forever worth 180'),
(255850,72,332,'Wowhead Forever worth 208'),
(255851,33,155,'Wowhead Forever worth 97'),
(255899,12,58,'Wowhead Forever worth 36'),
(256383,55,252,'Wowhead Forever worth 158'),
(256410,66,286,'Icy Veins live coin 148'),
(256433,48,221,'Wowhead Forever worth 138'),
(256434,59,275,'Wowhead Forever worth 172'),
(256749,61,284,'Wowhead Forever worth 178'),
(256799,74,342,'Wowhead Forever worth 214'),
(256801,100,465,'Wowhead Forever worth 291'),
(256891,1,4,'Icy Veins live coin 2'),
(256892,50,218,'Icy Veins live coin 113'),
(256899,67,308,'Wowhead Forever worth 193'),
(257001,101,467,'Wowhead Forever worth 292'),
(257034,44,189,'Icy Veins live coin 98'),
(257079,87,377,'Icy Veins live coin 195'),
(257080,58,268,'Wowhead Forever worth 168'),
(257861,96,443,'Wowhead Forever worth 277'),
(257901,66,305,'Wowhead Forever worth 191'),
(257910,70,323,'Wowhead Forever worth 202'),
(257915,76,352,'Wowhead Forever worth 220'),
(257916,72,334,'Wowhead Forever worth 209'),
(257926,61,284,'Wowhead Forever worth 178'),
(258032,44,193,'Icy Veins live coin 100'),
(258331,1,2,'Icy Veins live coin 1'),
(258573,75,347,'Wowhead Forever worth 217'),
(258574,75,348,'Wowhead Forever worth 218'),
(258588,80,371,'Wowhead Forever worth 232'),
(258963,54,236,'Icy Veins live coin 122'),
(259023,188,871,'Wowhead Forever worth 545'),
(259052,61,284,'Wowhead Forever worth 178'),
(259056,252,1167,'Wowhead Forever worth 730'),
(259258,65,302,'Wowhead Forever worth 189'),
(259388,5,24,'Wowhead Forever worth 15'),
(259758,190,829,'Icy Veins live coin 429'),
(259801,139,607,'Icy Veins live coin 314'),
(259876,78,361,'Wowhead Forever worth 226'),
(260148,68,316,'Wowhead Forever worth 198'),
(260419,50,230,'Wowhead Forever worth 144'),
(260440,128,594,'Wowhead Forever worth 372'),
(260443,137,634,'Wowhead Forever worth 397'),
(260444,131,606,'Wowhead Forever worth 379'),
(260818,138,638,'Wowhead Forever worth 399'),
(260822,100,435,'Icy Veins live coin 225'),
(260826,103,448,'Icy Veins live coin 232'),
(260931,73,339,'Wowhead Forever worth 212'),
(260968,69,318,'Wowhead Forever worth 199'),
(260973,67,312,'Wowhead Forever worth 195'),
(260995,70,323,'Wowhead Forever worth 202'),
(260996,69,320,'Wowhead Forever worth 200'),
(261497,66,305,'Wowhead Forever worth 191'),
(261710,64,296,'Wowhead Forever worth 185'),
(261711,62,286,'Wowhead Forever worth 179'),
(262169,65,302,'Wowhead Forever worth 189'),
(262397,169,781,'Wowhead Forever worth 489'),
(262473,75,347,'Wowhead Forever worth 217'),
(262477,76,350,'Wowhead Forever worth 219'),
(263071,66,307,'Wowhead Forever worth 192'),
(263141,262,1139,'Icy Veins live coin 589'),
(263394,170,738,'Icy Veins live coin 382'),
(263749,63,273,'Icy Veins live coin 141'),
(264508,74,321,'Icy Veins live coin 166'),
(264570,139,605,'Icy Veins live coin 313'),
(266216,22,104,'Wowhead Forever worth 65'),
(266357,43,200,'Wowhead Forever worth 125'),
(268423,102,445,'Icy Veins live coin 230'),
(269134,18,85,'Wowhead Forever worth 53'),
(269213,504,2333,'Wowhead Forever worth 1460'),
(270667,62,288,'Wowhead Forever worth 180'),
(270772,3,14,'Icy Veins live coin 7'),
(271373,343,1590,'Wowhead Forever worth 995'),
(271749,4,19,'Wowhead Forever worth 12'),
(271750,8,37,'Wowhead Forever worth 23'),
(272260,23,109,'Wowhead Forever worth 68'),
(272284,24,112,'Wowhead Forever worth 70'),
(272291,24,112,'Wowhead Forever worth 70'),
(272307,339,1477,'Icy Veins live coin 764'),
(272315,5,21,'Icy Veins live coin 11'),
(275044,26,120,'Wowhead Forever worth 75'),
(275045,104,483,'Wowhead Forever worth 302'),
(275046,27,126,'Wowhead Forever worth 79'),
(275174,144,626,'Icy Veins live coin 324');
DELETE g FROM `everlake_gold` g
WHERE NOT EXISTS (SELECT 1 FROM `creature_template_difficulty` d WHERE d.`Entry` = g.`entry` AND d.`DifficultyID` = 0 AND d.`GoldMin` = 0 AND d.`GoldMax` = 0);
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `k2`, `k3`, `k4`, `file`, `note`)
SELECT 'creature_template_difficulty', g.`entry`, 70, 0, 0, @EVERLAKE_FILE, CONCAT('GoldMin/GoldMax 0 -> ', g.`gmin`, '/', g.`gmax`, ' (', g.`note`, ')') FROM `everlake_gold` g;
UPDATE `creature_template_difficulty` d JOIN `everlake_gold` g ON g.`entry` = d.`Entry`
SET d.`GoldMin` = g.`gmin`, d.`GoldMax` = g.`gmax` WHERE d.`DifficultyID` = 0;
DROP TEMPORARY TABLE `everlake_gold`;

COMMIT;


-- ===== Everlake 2026_11_28_80_world_everlake_missing_skinning_loot.sql =====
-- Creatures skinned on live that cannot be skinned on the realm.
-- 2026_11_28_80_world_everlake_missing_skinning_loot.sql: written by hand, not tried in game (2026-11-28).
--
-- The core makes a corpse skinnable when its difficulty row's SkinLootID has skinning loot (Unit::Kill:
-- LootTemplates_Skinning.HaveLootFor). 8,784 of the 9,707 spawned creatures have none. 69 of them have a skinning tab on
-- their Wowhead Forever page with a real sample (16 to 12,973 skins each): Forever beasts (Glade Viper, Wildplains
-- Patriarch, Shore Crawler, the Hyjal stags, bears, foxes and Squallclimbers, Ombassa ...), Classic ones (Shadow Charger,
-- Legion Hound, Hakkari Sapper, the Dire Maul hounds Draka and Duros, The Razza, Jade, Lethlas, Teremus the Devourer),
-- and the skinnable worgen and yeti (Pyrewood villagers, Shadowfang Wolfguard, Son of Arugal, the Wendigos).
-- Icy Veins also records a Skinning spell (8613 / 8617 / 8618 / 10768) for 281 more, many of them plain humanoids
-- (Defias, Kolkar, Riverpaw); its records name the spell only, not the items, so they are left out.
-- Tables, as the realm's own (782 of its skinning tables): one group (GroupId 1), one item per skin, each item's share
-- of Wowhead's recorded skins (items seen once left out), stack sizes as Wowhead shows. Table id = the creature id
-- (none is taken). Only while SkinLootID is still 0 and the id is free. Every added row is recorded in
-- everlake_import_rows. Never edit this file once it is deployed: a later fix is a new file. Running it again changes nothing.

CREATE TEMPORARY TABLE IF NOT EXISTS `everlake_import_rows` (
  `tbl` varchar(64) NOT NULL COMMENT 'world table of the row',
  `k1` bigint NOT NULL COMMENT 'the row''s key, in the table''s primary key order',
  `k2` bigint NOT NULL DEFAULT '0',
  `k3` bigint NOT NULL DEFAULT '0',
  `k4` bigint NOT NULL DEFAULT '0',
  `file` varchar(200) NOT NULL COMMENT 'the update file that added the row',
  `note` varchar(255) NOT NULL DEFAULT '' COMMENT 'the sources that gave it',
  PRIMARY KEY (`tbl`, `k1`, `k2`, `k3`, `k4`),
  KEY `file` (`file`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Rows the Everlake world import added';
SET @EVERLAKE_FILE := '2026_11_28_80_world_everlake_missing_skinning_loot.sql';

START TRANSACTION;

DROP TEMPORARY TABLE IF EXISTS `everlake_skin`;
DROP TEMPORARY TABLE IF EXISTS `everlake_skin`;
CREATE TEMPORARY TABLE `everlake_skin` (`entry` INT UNSIGNED NOT NULL, `item` INT UNSIGNED NOT NULL, `chance` FLOAT NOT NULL,
  `mn` TINYINT UNSIGNED NOT NULL, `mx` TINYINT UNSIGNED NOT NULL, `note` VARCHAR(80) NOT NULL, PRIMARY KEY (`entry`, `item`));
INSERT INTO `everlake_skin` VALUES
(249491,8170,47.468,1,1,'Wowhead Forever skinning 150/316'),
(249491,8171,2.848,1,1,'Wowhead Forever skinning 9/316'),
(249491,248824,2.848,1,1,'Wowhead Forever skinning 9/316'),
(249491,248825,44.304,1,1,'Wowhead Forever skinning 140/316'),
(249491,249428,2.532,2,3,'Wowhead Forever skinning 8/316'),
(263307,4234,77.390,1,1,'Wowhead Forever skinning 5189/6766'),
(263307,4235,3.177,1,1,'Wowhead Forever skinning 213/6766'),
(263307,4304,19.433,1,1,'Wowhead Forever skinning 1303/6766'),
(6071,4234,78.947,1,1,'Wowhead Forever skinning 45/230'),
(6071,4232,10.526,1,1,'Wowhead Forever skinning 6/230'),
(6071,4235,10.526,1,1,'Wowhead Forever skinning 6/230'),
(248299,783,5.780,1,1,'Wowhead Forever skinning 10/173'),
(248299,2318,73.988,1,2,'Wowhead Forever skinning 128/173'),
(248299,2934,20.231,1,1,'Wowhead Forever skinning 35/173'),
(255174,4234,43.396,1,1,'Wowhead Forever skinning 230/530'),
(255174,4235,3.585,1,1,'Wowhead Forever skinning 19/530'),
(255174,4304,48.491,1,1,'Wowhead Forever skinning 257/530'),
(255174,8169,2.642,1,1,'Wowhead Forever skinning 14/530'),
(255174,249428,1.887,2,3,'Wowhead Forever skinning 10/530'),
(1756,8170,55.158,1,2,'Wowhead Forever skinning 1278/2317'),
(1756,15416,23.694,1,1,'Wowhead Forever skinning 549/2317'),
(1756,8165,11.351,1,1,'Wowhead Forever skinning 263/2317'),
(1756,8171,5.395,1,1,'Wowhead Forever skinning 125/2317'),
(1756,4304,4.402,1,2,'Wowhead Forever skinning 102/2317'),
(1894,2318,60.000,1,1,'Wowhead Forever skinning 9/16'),
(1894,2934,40.000,1,1,'Wowhead Forever skinning 6/16'),
(259054,4234,76.338,1,1,'Wowhead Forever skinning 3181/4167'),
(259054,4235,3.192,1,1,'Wowhead Forever skinning 133/4167'),
(259054,4304,19.270,1,1,'Wowhead Forever skinning 803/4167'),
(259054,249428,1.200,2,3,'Wowhead Forever skinning 50/4167'),
(1891,2318,68.041,1,1,'Wowhead Forever skinning 66/97'),
(1891,2934,29.897,1,1,'Wowhead Forever skinning 29/97'),
(1891,783,2.062,1,1,'Wowhead Forever skinning 2/97'),
(271334,2319,71.571,1,1,'Wowhead Forever skinning 1717/2399'),
(271334,4232,4.710,1,1,'Wowhead Forever skinning 113/2399'),
(271334,4234,19.675,1,1,'Wowhead Forever skinning 472/2399'),
(271334,4235,2.293,1,1,'Wowhead Forever skinning 55/2399'),
(271334,249428,1.751,2,3,'Wowhead Forever skinning 42/2399'),
(1895,783,15.000,1,1,'Wowhead Forever skinning 3/20'),
(1895,2318,70.000,1,1,'Wowhead Forever skinning 14/20'),
(1895,2934,15.000,1,1,'Wowhead Forever skinning 3/20'),
(271530,2318,40.014,1,1,'Wowhead Forever skinning 5191/12973'),
(271530,2934,59.986,1,1,'Wowhead Forever skinning 7782/12973'),
(255901,4234,77.423,1,1,'Wowhead Forever skinning 2812/3672'),
(255901,4235,2.946,1,1,'Wowhead Forever skinning 107/3672'),
(255901,4304,19.631,1,1,'Wowhead Forever skinning 713/3672'),
(258331,4234,75.979,1,1,'Wowhead Forever skinning 737/978'),
(258331,4235,2.062,1,1,'Wowhead Forever skinning 20/978'),
(258331,4304,21.959,1,1,'Wowhead Forever skinning 213/978'),
(263615,4234,31.132,1,1,'Wowhead Forever skinning 66/142'),
(263615,4235,1.887,1,1,'Wowhead Forever skinning 4/142'),
(263615,4304,27.358,1,1,'Wowhead Forever skinning 58/142'),
(263615,8167,37.264,1,1,'Wowhead Forever skinning 79/142'),
(263615,8169,0.943,1,1,'Wowhead Forever skinning 2/142'),
(263615,249428,1.415,2,3,'Wowhead Forever skinning 3/142'),
(244530,8170,68.182,1,1,'Wowhead Forever skinning 15/24'),
(244530,248825,31.818,1,1,'Wowhead Forever skinning 7/24'),
(8336,4304,70.390,1,2,'Wowhead Forever skinning 1481/2104'),
(8336,8170,23.764,1,2,'Wowhead Forever skinning 500/2104'),
(8336,8169,5.846,1,1,'Wowhead Forever skinning 123/2104'),
(263315,4234,74.814,1,1,'Wowhead Forever skinning 704/941'),
(263315,4235,3.507,1,1,'Wowhead Forever skinning 33/941'),
(263315,4304,20.191,1,1,'Wowhead Forever skinning 190/941'),
(263315,249428,1.488,2,3,'Wowhead Forever skinning 14/941'),
(268558,2318,41.782,1,1,'Wowhead Forever skinning 361/864'),
(268558,2934,58.218,1,1,'Wowhead Forever skinning 503/864'),
(250927,2318,41.253,1,1,'Wowhead Forever skinning 316/766'),
(250927,2934,58.747,1,1,'Wowhead Forever skinning 450/766'),
(259897,2319,33.333,1,1,'Wowhead Forever skinning 5/15'),
(259897,4234,66.667,1,1,'Wowhead Forever skinning 10/15'),
(262037,4234,78.989,1,1,'Wowhead Forever skinning 906/1155'),
(262037,4235,3.051,1,1,'Wowhead Forever skinning 35/1155'),
(262037,4304,17.960,1,1,'Wowhead Forever skinning 206/1155'),
(271707,2934,100.000,1,1,'Wowhead Forever skinning 44/44'),
(271710,2934,100.000,1,1,'Wowhead Forever skinning 16/16'),
(248042,8170,40.000,1,1,'Wowhead Forever skinning 6/16'),
(248042,248825,60.000,1,1,'Wowhead Forever skinning 9/16'),
(249493,8170,62.500,1,1,'Wowhead Forever skinning 20/35'),
(249493,248825,37.500,1,1,'Wowhead Forever skinning 12/35'),
(3865,2318,65.768,1,2,'Wowhead Forever skinning 976/1484'),
(3865,2319,23.652,1,2,'Wowhead Forever skinning 351/1484'),
(3865,783,7.615,1,1,'Wowhead Forever skinning 113/1484'),
(3865,4232,2.965,1,1,'Wowhead Forever skinning 44/1484'),
(249224,8170,46.228,1,1,'Wowhead Forever skinning 717/1551'),
(249224,8171,2.772,1,1,'Wowhead Forever skinning 43/1551'),
(249224,248824,2.386,1,1,'Wowhead Forever skinning 37/1551'),
(249224,248825,46.937,1,1,'Wowhead Forever skinning 728/1551'),
(249224,249428,1.676,2,3,'Wowhead Forever skinning 26/1551'),
(271080,2318,42.969,1,1,'Wowhead Forever skinning 55/128'),
(271080,2934,57.031,1,1,'Wowhead Forever skinning 73/128'),
(3854,2318,63.628,1,2,'Wowhead Forever skinning 712/1119'),
(3854,2319,24.397,1,2,'Wowhead Forever skinning 273/1119'),
(3854,783,8.400,1,1,'Wowhead Forever skinning 94/1119'),
(3854,4232,3.575,1,1,'Wowhead Forever skinning 40/1119'),
(203139,783,6.897,1,1,'Wowhead Forever skinning 6/87'),
(203139,2318,35.632,1,2,'Wowhead Forever skinning 31/87'),
(203139,2319,57.471,1,2,'Wowhead Forever skinning 50/87'),
(222580,4304,80.000,1,1,'Wowhead Forever skinning 16/20'),
(222580,8170,20.000,1,1,'Wowhead Forever skinning 4/20'),
(244525,8170,46.552,1,1,'Wowhead Forever skinning 27/60'),
(244525,248825,50.000,1,1,'Wowhead Forever skinning 29/60'),
(244525,249428,3.448,2,3,'Wowhead Forever skinning 2/60'),
(248041,8170,45.973,1,1,'Wowhead Forever skinning 137/298'),
(248041,8171,2.685,1,1,'Wowhead Forever skinning 8/298'),
(248041,248824,4.027,1,1,'Wowhead Forever skinning 12/298'),
(248041,248825,45.638,1,1,'Wowhead Forever skinning 136/298'),
(248041,249428,1.678,3,3,'Wowhead Forever skinning 5/298'),
(268831,4234,40.951,1,1,'Wowhead Forever skinning 353/863'),
(268831,4235,4.292,1,1,'Wowhead Forever skinning 37/863'),
(268831,4304,47.912,1,1,'Wowhead Forever skinning 413/863'),
(268831,8169,3.712,1,1,'Wowhead Forever skinning 32/863'),
(268831,8368,1.392,1,1,'Wowhead Forever skinning 12/863'),
(268831,249428,1.740,2,3,'Wowhead Forever skinning 15/863'),
(1063,4304,64.407,1,1,'Wowhead Forever skinning 38/59'),
(1063,15412,15.254,1,1,'Wowhead Forever skinning 9/59'),
(1063,8170,10.169,1,1,'Wowhead Forever skinning 6/59'),
(1063,8165,6.780,1,1,'Wowhead Forever skinning 4/59'),
(1063,8169,3.390,1,1,'Wowhead Forever skinning 2/59'),
(3530,2318,84.211,1,1,'Wowhead Forever skinning 16/20'),
(3530,2934,15.789,1,1,'Wowhead Forever skinning 3/20'),
(3532,2318,85.714,1,1,'Wowhead Forever skinning 12/15'),
(3532,2934,14.286,1,1,'Wowhead Forever skinning 2/15'),
(3652,2318,78.571,1,2,'Wowhead Forever skinning 22/30'),
(3652,2319,21.429,1,2,'Wowhead Forever skinning 6/30'),
(5312,8170,66.667,1,2,'Wowhead Forever skinning 28/42'),
(5312,15412,14.286,1,1,'Wowhead Forever skinning 6/42'),
(5312,8171,9.524,1,1,'Wowhead Forever skinning 4/42'),
(5312,4304,4.762,2,2,'Wowhead Forever skinning 2/42'),
(5312,8165,4.762,1,1,'Wowhead Forever skinning 2/42'),
(7846,8170,53.125,1,2,'Wowhead Forever skinning 34/65'),
(7846,15416,25.000,1,1,'Wowhead Forever skinning 16/65'),
(7846,8165,10.938,1,1,'Wowhead Forever skinning 7/65'),
(7846,8171,10.938,1,1,'Wowhead Forever skinning 7/65'),
(11497,15423,60.440,1,1,'Wowhead Forever skinning 55/91'),
(11497,8170,30.769,1,1,'Wowhead Forever skinning 28/91'),
(11497,8171,6.593,1,1,'Wowhead Forever skinning 6/91'),
(11497,4304,2.198,1,1,'Wowhead Forever skinning 2/91'),
(12121,8170,80.447,1,2,'Wowhead Forever skinning 144/179'),
(12121,4304,11.732,1,2,'Wowhead Forever skinning 21/179'),
(12121,8171,5.028,1,1,'Wowhead Forever skinning 9/179'),
(12121,8368,2.793,1,1,'Wowhead Forever skinning 5/179'),
(12122,8170,77.297,1,2,'Wowhead Forever skinning 143/185'),
(12122,4304,9.730,1,2,'Wowhead Forever skinning 18/185'),
(12122,8368,8.649,1,1,'Wowhead Forever skinning 16/185'),
(12122,8171,4.324,1,1,'Wowhead Forever skinning 8/185'),
(217836,17057,100.000,1,1,'Wowhead Forever skinning 16/16'),
(249225,8170,25.000,1,1,'Wowhead Forever skinning 7/31'),
(249225,8368,10.714,1,1,'Wowhead Forever skinning 3/31'),
(249225,248825,64.286,1,1,'Wowhead Forever skinning 18/31'),
(249474,8170,48.188,1,1,'Wowhead Forever skinning 226/469'),
(249474,8171,2.559,1,1,'Wowhead Forever skinning 12/469'),
(249474,248824,2.132,1,1,'Wowhead Forever skinning 10/469'),
(249474,248825,45.842,1,1,'Wowhead Forever skinning 215/469'),
(249474,249428,1.279,2,3,'Wowhead Forever skinning 6/469'),
(249490,8170,43.793,1,2,'Wowhead Forever skinning 127/290'),
(249490,8171,3.103,1,2,'Wowhead Forever skinning 9/290'),
(249490,248824,4.483,1,2,'Wowhead Forever skinning 13/290'),
(249490,248825,45.172,1,2,'Wowhead Forever skinning 131/290'),
(249490,249428,3.448,2,3,'Wowhead Forever skinning 10/290'),
(251199,8170,33.333,1,2,'Wowhead Forever skinning 6/18'),
(251199,248825,55.556,1,2,'Wowhead Forever skinning 10/18'),
(251199,249428,11.111,3,3,'Wowhead Forever skinning 2/18'),
(255887,2318,38.372,1,1,'Wowhead Forever skinning 33/86'),
(255887,2934,61.628,1,1,'Wowhead Forever skinning 53/86'),
(256028,2318,27.500,1,1,'Wowhead Forever skinning 22/80'),
(256028,2934,72.500,1,1,'Wowhead Forever skinning 58/80'),
(256492,2318,55.357,1,1,'Wowhead Forever skinning 31/56'),
(256492,2934,44.643,1,1,'Wowhead Forever skinning 25/56'),
(256807,4234,76.574,1,1,'Wowhead Forever skinning 3308/4380'),
(256807,4235,3.009,1,1,'Wowhead Forever skinning 130/4380'),
(256807,4304,20.417,1,1,'Wowhead Forever skinning 882/4380'),
(256809,8170,41.250,1,1,'Wowhead Forever skinning 33/80'),
(256809,8171,5.000,1,1,'Wowhead Forever skinning 4/80'),
(256809,248824,2.500,1,1,'Wowhead Forever skinning 2/80'),
(256809,248825,51.250,1,1,'Wowhead Forever skinning 41/80'),
(258522,4234,40.483,1,1,'Wowhead Forever skinning 151/374'),
(258522,4235,4.021,1,1,'Wowhead Forever skinning 15/374'),
(258522,4304,48.794,1,1,'Wowhead Forever skinning 182/374'),
(258522,8169,4.826,1,1,'Wowhead Forever skinning 18/374'),
(258522,8368,1.877,1,1,'Wowhead Forever skinning 7/374'),
(259388,2318,34.146,1,2,'Wowhead Forever skinning 14/42'),
(259388,2934,60.976,1,1,'Wowhead Forever skinning 25/42'),
(259388,249427,4.878,2,2,'Wowhead Forever skinning 2/42'),
(259394,2318,34.667,1,1,'Wowhead Forever skinning 26/75'),
(259394,2934,65.333,1,1,'Wowhead Forever skinning 49/75'),
(260235,4234,77.316,1,1,'Wowhead Forever skinning 242/316'),
(260235,4235,2.875,1,1,'Wowhead Forever skinning 9/316'),
(260235,4304,19.808,1,1,'Wowhead Forever skinning 62/316'),
(260244,4234,46.694,1,1,'Wowhead Forever skinning 113/242'),
(260244,4235,1.653,1,1,'Wowhead Forever skinning 4/242'),
(260244,4304,45.455,1,1,'Wowhead Forever skinning 110/242'),
(260244,8169,4.545,1,1,'Wowhead Forever skinning 11/242'),
(260244,249428,1.653,2,3,'Wowhead Forever skinning 4/242'),
(263141,4234,36.364,1,2,'Wowhead Forever skinning 8/22'),
(263141,4304,54.545,1,2,'Wowhead Forever skinning 12/22'),
(263141,8169,9.091,1,1,'Wowhead Forever skinning 2/22'),
(269057,4304,77.419,1,1,'Wowhead Forever skinning 24/31'),
(269057,8169,6.452,1,1,'Wowhead Forever skinning 2/31'),
(269057,8170,16.129,1,1,'Wowhead Forever skinning 5/31'),
(269075,2318,39.433,1,1,'Wowhead Forever skinning 946/2399'),
(269075,2934,60.567,1,1,'Wowhead Forever skinning 1453/2399'),
(270310,2319,63.158,1,1,'Wowhead Forever skinning 12/19'),
(270310,4234,36.842,1,1,'Wowhead Forever skinning 7/19'),
(271336,2319,75.972,1,1,'Wowhead Forever skinning 215/283'),
(271336,4232,2.120,1,1,'Wowhead Forever skinning 6/283'),
(271336,4234,17.314,1,1,'Wowhead Forever skinning 49/283'),
(271336,4235,2.827,1,1,'Wowhead Forever skinning 8/283'),
(271336,249428,1.767,2,3,'Wowhead Forever skinning 5/283'),
(271373,4234,25.773,1,2,'Wowhead Forever skinning 25/97'),
(271373,4235,2.062,1,1,'Wowhead Forever skinning 2/97'),
(271373,4304,60.825,1,2,'Wowhead Forever skinning 59/97'),
(271373,8165,8.247,1,2,'Wowhead Forever skinning 8/97'),
(271373,8169,3.093,1,1,'Wowhead Forever skinning 3/97'),
(271486,2318,39.541,1,1,'Wowhead Forever skinning 1792/4532'),
(271486,2934,60.459,1,1,'Wowhead Forever skinning 2740/4532'),
(271587,2318,39.623,1,1,'Wowhead Forever skinning 315/795'),
(271587,2934,60.377,1,1,'Wowhead Forever skinning 480/795'),
(276111,2318,35.897,1,1,'Wowhead Forever skinning 28/78'),
(276111,2934,64.103,1,1,'Wowhead Forever skinning 50/78'),
(276198,2318,39.752,1,1,'Wowhead Forever skinning 64/161'),
(276198,2934,60.248,1,1,'Wowhead Forever skinning 97/161');
DROP TEMPORARY TABLE IF EXISTS `everlake_skin_ok`;
DROP TEMPORARY TABLE IF EXISTS `everlake_skin_ok`;
CREATE TEMPORARY TABLE `everlake_skin_ok` (`entry` INT UNSIGNED NOT NULL PRIMARY KEY);
INSERT INTO `everlake_skin_ok` (`entry`)
SELECT DISTINCT s.`entry` FROM `everlake_skin` s
WHERE EXISTS (SELECT 1 FROM `creature_template_difficulty` d WHERE d.`Entry` = s.`entry` AND d.`DifficultyID` = 0 AND d.`SkinLootID` = 0)
  AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` l WHERE l.`Entry` = s.`entry`)
  AND NOT EXISTS (SELECT 1 FROM `creature_template_difficulty` d WHERE d.`SkinLootID` = s.`entry`);
INSERT INTO `skinning_loot_template` (`Entry`, `ItemType`, `Item`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`entry`, 0, s.`item`, s.`chance`, 0, 1, 1, s.`mn`, s.`mx`, s.`note`
FROM `everlake_skin` s JOIN `everlake_skin_ok` o ON o.`entry` = s.`entry`;
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `k2`, `k3`, `k4`, `file`, `note`)
SELECT 'skinning_loot_template', s.`entry`, 0, s.`item`, 0, @EVERLAKE_FILE, s.`note`
FROM `everlake_skin` s JOIN `everlake_skin_ok` o ON o.`entry` = s.`entry`;
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `k2`, `k3`, `k4`, `file`, `note`)
SELECT 'creature_template_difficulty', o.`entry`, 80, 0, 0, @EVERLAKE_FILE, 'SkinLootID 0 -> its new skinning table (Wowhead Forever skins)' FROM `everlake_skin_ok` o;
UPDATE `creature_template_difficulty` d JOIN `everlake_skin_ok` o ON o.`entry` = d.`Entry` SET d.`SkinLootID` = d.`Entry` WHERE d.`DifficultyID` = 0;
DROP TEMPORARY TABLE `everlake_skin_ok`;
DROP TEMPORARY TABLE `everlake_skin`;

COMMIT;


-- ===== Everlake 2026_11_28_90_world_everlake_missing_quest_drops.sql =====
-- Creatures that drop a quest item on live but not on the realm.
-- 2026_11_28_90_world_everlake_missing_quest_drops.sql: written by hand, not tried in game (2026-11-28).
--
-- Checked: every quest item (Questie's Forever item data, class 12 or a realm quest objective) and every quest-class
-- item on Wowhead Forever's drop tabs, for each spawned creature, against that creature's loot on the PTR (its LootID
-- table and the reference tables it points to). Questie's droppers are all in place but Nethergarde's, which
-- 2026_11_28_60 links. Wowhead lists 821 more pairs; most are strays (a Tough Wolf Meat in 10,000 boar kills),
-- pickpocketed Heavy Junkboxes, Darkmoon cards, world drops on dungeon bosses, items the realm gives from an object,
-- pickpocketing or skinning (Patch of Tainted Skin, Rocket Car Parts, Silixiz's Tower Key, Of Love and Family) and Alterac
-- Valley's commander drops, whose two sides Wowhead mixes. Left: 13 creatures that clearly drop the item on live.
--   Forever creatures without the drop their kin have: Eastgrotto Gorilla 262299 and Silverback 262301 (Gorilla Fang;
--   262300 has it), Sootfur 258522 (Soft Bushy Tail), Mountain Squallclimber 249491 (Vibrant Plume; 249220-249223 have
--   it), Brinescale Skirmisher 262397 (none of the 15 Green Hills of Stranglethorn pages Stranglethorn's other mobs drop) and
--   Mazzogore 252457 (Scrap of Horde Heraldry; its table comes from 2026_11_28_60, so this row waits for that file).
--   Classic creatures: Simone the Inconspicuous 14527 (Un'Goro Soil), Akubar the Seer 8298 (Imperfect Draenethyst
--   Fragment, 8 of 8 kills), Primal Ooze 6557 (Merged Ooze Sample), Southsea Kidnapper 15685, Chief Ukorz Sandscalp 7267,
--   Witch Doctor Zum'rah 7271 and Antu'sul 8127 (OOX-17/TN Distress Beacon), Ysondre 14887 (A Torn Letter, which starts
--   Letter from the Front and has no source at all on the realm).
-- Chance = Wowhead Forever drops / kills, which is what the realm's other rows for these items show (Gorilla Fang 40.55
-- on 1557, live 41.8%). QuestRequired follows the item's other rows. Items seen once, and creatures with three kills or
-- fewer, are left out.
-- Rows only go into a creature's own table (LootID = its entry, used by no other creature) and only while the item is not
-- there. Every added row is recorded in everlake_import_rows. Never edit this file once it is deployed: a later fix is a
-- new file. Running it again changes nothing.

CREATE TEMPORARY TABLE IF NOT EXISTS `everlake_import_rows` (
  `tbl` varchar(64) NOT NULL COMMENT 'world table of the row',
  `k1` bigint NOT NULL COMMENT 'the row''s key, in the table''s primary key order',
  `k2` bigint NOT NULL DEFAULT '0',
  `k3` bigint NOT NULL DEFAULT '0',
  `k4` bigint NOT NULL DEFAULT '0',
  `file` varchar(200) NOT NULL COMMENT 'the update file that added the row',
  `note` varchar(255) NOT NULL DEFAULT '' COMMENT 'the sources that gave it',
  PRIMARY KEY (`tbl`, `k1`, `k2`, `k3`, `k4`),
  KEY `file` (`file`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Rows the Everlake world import added';
SET @EVERLAKE_FILE := '2026_11_28_90_world_everlake_missing_quest_drops.sql';

START TRANSACTION;

DROP TEMPORARY TABLE IF EXISTS `everlake_qdrop`;
DROP TEMPORARY TABLE IF EXISTS `everlake_qdrop`;
CREATE TEMPORARY TABLE `everlake_qdrop` (`entry` INT UNSIGNED NOT NULL, `item` INT UNSIGNED NOT NULL, `chance` FLOAT NOT NULL,
  `quest` TINYINT NOT NULL, `note` VARCHAR(120) NOT NULL, PRIMARY KEY (`entry`, `item`));
INSERT INTO `everlake_qdrop` VALUES
(262299,2799,13.983,1,'Gorilla Fang: Wowhead Forever 33/236'),
(262301,2799,11.765,1,'Gorilla Fang: Wowhead Forever 18/153'),
(258522,4582,16.147,0,'Soft Bushy Tail: Wowhead Forever 88/545'),
(249491,5117,5.576,1,'Vibrant Plume: Wowhead Forever 31/556'),
(14527,11018,39.195,0,'Un''Goro Soil: Wowhead Forever 185/472'),
(8298,10593,100,0,'Imperfect Draenethyst Fragment: Wowhead Forever 8/8'),
(15685,8623,0.606,0,'OOX-17/TN Distress Beacon: Wowhead Forever 21/3463'),
(7267,8623,0.258,0,'OOX-17/TN Distress Beacon: Wowhead Forever 3/1162'),
(7271,8623,0.416,0,'OOX-17/TN Distress Beacon: Wowhead Forever 4/962'),
(8127,8623,0.305,0,'OOX-17/TN Distress Beacon: Wowhead Forever 3/984'),
(6557,12291,2.041,1,'Merged Ooze Sample: Wowhead Forever 36/1764'),
(14887,22932,2.558,0,'A Torn Letter: Wowhead Forever 11/430'),
(252457,274949,1.376,1,'Scrap of Horde Heraldry: Wowhead Forever 3/218'),
(262397,2725,0.601,0,'Green Hills of Stranglethorn - Page 1: Wowhead Forever 91/15148'),
(262397,2728,0.687,0,'Green Hills of Stranglethorn - Page 4: Wowhead Forever 104/15148'),
(262397,2730,0.673,0,'Green Hills of Stranglethorn - Page 6: Wowhead Forever 102/15148'),
(262397,2732,0.726,0,'Green Hills of Stranglethorn - Page 8: Wowhead Forever 110/15148'),
(262397,2734,0.66,0,'Green Hills of Stranglethorn - Page 10: Wowhead Forever 100/15148'),
(262397,2735,0.528,0,'Green Hills of Stranglethorn - Page 11: Wowhead Forever 80/15148'),
(262397,2738,0.733,0,'Green Hills of Stranglethorn - Page 14: Wowhead Forever 111/15148'),
(262397,2740,0.588,0,'Green Hills of Stranglethorn - Page 16: Wowhead Forever 89/15148'),
(262397,2742,0.607,0,'Green Hills of Stranglethorn - Page 18: Wowhead Forever 92/15148'),
(262397,2744,0.687,0,'Green Hills of Stranglethorn - Page 20: Wowhead Forever 104/15148'),
(262397,2745,0.766,0,'Green Hills of Stranglethorn - Page 21: Wowhead Forever 116/15148'),
(262397,2748,0.654,0,'Green Hills of Stranglethorn - Page 24: Wowhead Forever 99/15148'),
(262397,2749,0.667,0,'Green Hills of Stranglethorn - Page 25: Wowhead Forever 101/15148'),
(262397,2750,0.739,0,'Green Hills of Stranglethorn - Page 26: Wowhead Forever 112/15148'),
(262397,2751,0.594,0,'Green Hills of Stranglethorn - Page 27: Wowhead Forever 90/15148');

-- only into the creature's own table, used by no other creature, while the item is not in it
DROP TEMPORARY TABLE IF EXISTS `everlake_qdrop_ok`;
DROP TEMPORARY TABLE IF EXISTS `everlake_qdrop_ok`;
CREATE TEMPORARY TABLE `everlake_qdrop_ok` (`entry` INT UNSIGNED NOT NULL, `item` INT UNSIGNED NOT NULL, PRIMARY KEY (`entry`, `item`));
INSERT INTO `everlake_qdrop_ok` (`entry`, `item`)
SELECT q.`entry`, q.`item` FROM `everlake_qdrop` q
WHERE EXISTS (SELECT 1 FROM `creature_template_difficulty` d WHERE d.`Entry` = q.`entry` AND d.`DifficultyID` = 0 AND d.`LootID` = q.`entry`)
  AND NOT EXISTS (SELECT 1 FROM `creature_template_difficulty` d WHERE d.`LootID` = q.`entry` AND d.`Entry` <> q.`entry`)
  AND EXISTS (SELECT 1 FROM `creature_loot_template` l WHERE l.`Entry` = q.`entry`)
  AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` l WHERE l.`Entry` = q.`entry` AND l.`ItemType` = 0 AND l.`Item` = q.`item`);

INSERT INTO `creature_loot_template` (`Entry`, `ItemType`, `Item`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT q.`entry`, 0, q.`item`, q.`chance`, q.`quest`, 1, 0, 1, 1, LEFT(q.`note`, 100)
FROM `everlake_qdrop` q JOIN `everlake_qdrop_ok` o ON o.`entry` = q.`entry` AND o.`item` = q.`item`;
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `k2`, `k3`, `k4`, `file`, `note`)
SELECT 'creature_loot_template', q.`entry`, 0, q.`item`, 0, @EVERLAKE_FILE, q.`note`
FROM `everlake_qdrop` q JOIN `everlake_qdrop_ok` o ON o.`entry` = q.`entry` AND o.`item` = q.`item`;

DROP TEMPORARY TABLE `everlake_qdrop_ok`;
DROP TEMPORARY TABLE `everlake_qdrop`;

COMMIT;


-- ===== Everlake 2026_11_28_95_world_everlake_missing_pickpocket_loot.sql =====
-- Spawned creatures that can be pickpocketed on live but have no pickpocket loot on the realm.
-- 2026_11_28_95_world_everlake_missing_pickpocket_loot.sql: written by hand, not tried in game (2026-11-28).
--
-- Checked: every spawned creature (9,706) whose difficulty-0 row has no pickpocket table with rows, against Wowhead
-- Forever's pickpocketing tabs. 306 are picked on live; 204 with at least 10 recorded picks get a table here, among them:
--   Alterac Valley's Irondeep and Whitewhisker troggs and kobolds, Frostwolf and Stormpike guards, captains and
--   lieutenants (Irondeep Trogg alone 1,851 picks); Stratholme's and Scholomance's ghouls and bosses (Ghoul Ravener,
--   Fleshflayer Ghoul, Ravaged Cadaver, Maleki the Pallid, Rattlegore, Jandice Barov, Ras Frostwhisper); Blackrock's
--   Blackhand Incarcerators, Dark Iron Sentries and Quartermaster Zigris; Zul'Gurub's Gurubashi and the high priests;
--   Forever's Dark Enforcers and Neophytes, Shadowvale Lurchers and Mystics, Razormane Raiders, Paletusks and others;
--   Duskwood's Moonrage worgen, Teldrassil's sprites, Timberlings, Greymist murlocs, and Barton 266357 (Barton's
--   Scouting Report, 71 of 71 picks; he also drops it from his corpse).
-- Live picks non-humanoids too (undead, sprites, beasts), as the realm's own tables already do (252 undead).
-- Rows as the realm's other pickpocket tables: one row per item, chance = picks with the item / picks (Wowhead's own
-- count for that row), stack sizes as Wowhead shows; items seen once, and rows from a sample under 10 picks, left out.
-- Tables only go in while the creature has no pickpocket rows, under its PickPocketLootID when that is set and used by no
-- other creature, else under its own entry when that id is free. Every added row is recorded in everlake_import_rows.
-- Never edit this file once it is deployed: a later fix is a new file. Running it again changes nothing.

CREATE TEMPORARY TABLE IF NOT EXISTS `everlake_import_rows` (
  `tbl` varchar(64) NOT NULL COMMENT 'world table of the row',
  `k1` bigint NOT NULL COMMENT 'the row''s key, in the table''s primary key order',
  `k2` bigint NOT NULL DEFAULT '0',
  `k3` bigint NOT NULL DEFAULT '0',
  `k4` bigint NOT NULL DEFAULT '0',
  `file` varchar(200) NOT NULL COMMENT 'the update file that added the row',
  `note` varchar(255) NOT NULL DEFAULT '' COMMENT 'the sources that gave it',
  PRIMARY KEY (`tbl`, `k1`, `k2`, `k3`, `k4`),
  KEY `file` (`file`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Rows the Everlake world import added';
SET @EVERLAKE_FILE := '2026_11_28_95_world_everlake_missing_pickpocket_loot.sql';

START TRANSACTION;

DROP TEMPORARY TABLE IF EXISTS `everlake_pp`;
DROP TEMPORARY TABLE IF EXISTS `everlake_pp`;
CREATE TEMPORARY TABLE `everlake_pp` (`entry` INT UNSIGNED NOT NULL, `item` INT UNSIGNED NOT NULL, `chance` FLOAT NOT NULL,
  `mn` TINYINT UNSIGNED NOT NULL, `mx` TINYINT UNSIGNED NOT NULL, `note` VARCHAR(120) NOT NULL, PRIMARY KEY (`entry`, `item`));
INSERT INTO `everlake_pp` VALUES
(10987,3928,11.399,1,1,'Wowhead Forever 211/1851'),
(10987,5430,42.68,1,1,'Wowhead Forever 790/1851'),
(10987,7910,1.297,1,1,'Wowhead Forever 24/1851'),
(10987,8952,33.712,1,1,'Wowhead Forever 624/1851'),
(10987,16885,20.8,1,1,'Wowhead Forever 385/1851'),
(11600,3928,10.843,1,1,'Wowhead Forever 63/581'),
(11600,5430,43.89,1,1,'Wowhead Forever 255/581'),
(11600,7910,1.033,1,1,'Wowhead Forever 6/581'),
(11600,8952,34.768,1,1,'Wowhead Forever 202/581'),
(11600,16885,20.998,1,1,'Wowhead Forever 122/581'),
(11602,3928,9.964,1,1,'Wowhead Forever 56/562'),
(11602,5430,45.018,1,1,'Wowhead Forever 253/562'),
(11602,7910,0.89,1,1,'Wowhead Forever 5/562'),
(11602,8952,30.783,1,1,'Wowhead Forever 173/562'),
(11602,16885,22.954,1,1,'Wowhead Forever 129/562'),
(10406,3419,45.908,1,1,'Wowhead Forever 230/501'),
(10406,3928,10.18,1,1,'Wowhead Forever 51/501'),
(10406,7910,1.796,1,1,'Wowhead Forever 9/501'),
(10406,8948,32.934,1,1,'Wowhead Forever 165/501'),
(10406,16885,18.363,1,1,'Wowhead Forever 92/501'),
(4360,1529,0.968,1,1,'Wowhead Forever 3/310'),
(10398,3928,7.581,1,1,'Wowhead Forever 21/277'),
(10398,5432,46.57,1,1,'Wowhead Forever 129/277'),
(10398,7910,1.083,1,1,'Wowhead Forever 3/277'),
(10398,8932,11.552,1,1,'Wowhead Forever 32/277'),
(10398,8950,12.274,1,1,'Wowhead Forever 34/277'),
(10398,8953,10.469,1,1,'Wowhead Forever 29/277'),
(10398,16885,21.661,1,1,'Wowhead Forever 60/277'),
(10407,3419,42.647,1,1,'Wowhead Forever 116/272'),
(10407,3928,15.074,1,1,'Wowhead Forever 41/272'),
(10407,7910,1.471,1,1,'Wowhead Forever 4/272'),
(10407,8948,33.088,1,1,'Wowhead Forever 90/272'),
(10407,16885,16.912,1,1,'Wowhead Forever 46/272'),
(10381,3419,35.683,1,1,'Wowhead Forever 81/227'),
(10381,3928,9.251,1,1,'Wowhead Forever 21/227'),
(10381,7910,0.881,1,1,'Wowhead Forever 2/227'),
(10381,8948,32.599,1,1,'Wowhead Forever 74/227'),
(10381,16885,29.515,1,1,'Wowhead Forever 67/227'),
(275437,414,2.347,1,1,'Wowhead Forever 5/213'),
(275437,858,3.756,1,1,'Wowhead Forever 8/213'),
(275437,4537,3.286,1,1,'Wowhead Forever 7/213'),
(275437,4541,3.756,1,1,'Wowhead Forever 8/213'),
(275437,5368,10.798,1,1,'Wowhead Forever 23/213'),
(8504,3927,7.5,1,1,'Wowhead Forever 15/200'),
(8504,3928,10.5,1,1,'Wowhead Forever 21/200'),
(8504,4601,9.524,1,1,'Wowhead Forever 2/21'),
(8504,4602,9,1,1,'Wowhead Forever 18/200'),
(8504,5432,9.524,1,1,'Wowhead Forever 2/21'),
(8504,7909,1.5,1,1,'Wowhead Forever 3/200'),
(8504,7910,3,1,1,'Wowhead Forever 6/200'),
(8504,16884,14.286,1,1,'Wowhead Forever 3/21'),
(267006,414,1.538,1,1,'Wowhead Forever 3/195'),
(267006,858,3.59,1,1,'Wowhead Forever 7/195'),
(267006,4537,3.077,1,1,'Wowhead Forever 6/195'),
(267006,4541,3.59,1,1,'Wowhead Forever 7/195'),
(267006,5368,10.256,1,1,'Wowhead Forever 20/195'),
(260428,118,1.554,1,1,'Wowhead Forever 3/193'),
(260428,774,1.036,1,1,'Wowhead Forever 2/193'),
(260428,4604,8.808,1,1,'Wowhead Forever 17/193'),
(260428,5362,13.472,1,1,'Wowhead Forever 26/193'),
(10316,3928,9.189,1,1,'Wowhead Forever 17/185'),
(10316,5428,44.865,1,1,'Wowhead Forever 83/185'),
(10316,7910,1.081,1,1,'Wowhead Forever 2/185'),
(10316,8950,12.973,1,1,'Wowhead Forever 24/185'),
(10316,8952,20,1,1,'Wowhead Forever 37/185'),
(10316,16885,22.162,1,1,'Wowhead Forever 41/185'),
(268624,858,1.266,1,1,'Wowhead Forever 2/158'),
(268624,2287,6.329,1,1,'Wowhead Forever 10/158'),
(268624,5369,6.329,1,1,'Wowhead Forever 10/158'),
(11352,3928,12.5,1,1,'Wowhead Forever 17/136'),
(11352,5428,43.382,1,1,'Wowhead Forever 59/136'),
(11352,8950,12.5,1,1,'Wowhead Forever 17/136'),
(11352,8952,22.059,1,1,'Wowhead Forever 30/136'),
(11352,16885,19.853,1,1,'Wowhead Forever 27/136'),
(267314,2287,6.923,1,1,'Wowhead Forever 9/130'),
(267314,5369,9.231,1,1,'Wowhead Forever 12/130'),
(13397,3928,8.475,1,1,'Wowhead Forever 10/118'),
(13397,5428,46.61,1,1,'Wowhead Forever 55/118'),
(13397,8950,16.102,1,1,'Wowhead Forever 19/118'),
(13397,8952,18.644,1,1,'Wowhead Forever 22/118'),
(13397,16885,19.492,1,1,'Wowhead Forever 23/118'),
(267308,858,4.31,1,1,'Wowhead Forever 5/116'),
(267308,2287,6.034,1,1,'Wowhead Forever 7/116'),
(267308,5369,12.069,1,1,'Wowhead Forever 14/116'),
(12053,3928,12.174,1,1,'Wowhead Forever 14/115'),
(12053,5428,40.87,1,1,'Wowhead Forever 47/115'),
(12053,8950,18.261,1,1,'Wowhead Forever 21/115'),
(12053,8952,15.652,1,1,'Wowhead Forever 18/115'),
(12053,16885,25.217,1,1,'Wowhead Forever 29/115'),
(10481,3419,49.558,1,1,'Wowhead Forever 56/113'),
(10481,3928,12.389,1,1,'Wowhead Forever 14/113'),
(10481,7910,1.77,1,1,'Wowhead Forever 2/113'),
(10481,8948,24.779,1,1,'Wowhead Forever 28/113'),
(10481,16885,19.469,1,1,'Wowhead Forever 22/113'),
(2002,117,11.215,1,1,'Wowhead Forever 12/107'),
(2002,118,3.738,1,1,'Wowhead Forever 4/107'),
(2002,5364,16.822,1,1,'Wowhead Forever 18/107'),
(255899,6362,4.673,1,2,'Wowhead Forever 5/107'),
(255899,10457,4.673,1,1,'Wowhead Forever 5/107'),
(10438,3928,14.423,1,1,'Wowhead Forever 15/104'),
(10438,5432,45.192,1,1,'Wowhead Forever 47/104'),
(10438,7910,1.923,1,1,'Wowhead Forever 2/104'),
(10438,8932,9.615,1,1,'Wowhead Forever 10/104'),
(10438,8950,8.654,1,1,'Wowhead Forever 9/104'),
(10438,8953,6.731,1,1,'Wowhead Forever 7/104'),
(10438,16885,25,1,1,'Wowhead Forever 26/104'),
(3384,414,2.941,1,1,'Wowhead Forever 3/102'),
(3384,858,1.961,1,1,'Wowhead Forever 2/102'),
(3384,4537,1.961,1,1,'Wowhead Forever 2/102'),
(3384,4541,4.902,1,1,'Wowhead Forever 5/102'),
(3384,5368,11.765,1,1,'Wowhead Forever 12/102'),
(260430,118,3.297,1,1,'Wowhead Forever 3/91'),
(260430,4604,6.593,1,1,'Wowhead Forever 6/91'),
(260430,5362,8.791,1,1,'Wowhead Forever 8/91'),
(1913,858,3.371,1,1,'Wowhead Forever 3/89'),
(1913,4537,4.494,1,1,'Wowhead Forever 4/89'),
(1913,5368,7.865,1,1,'Wowhead Forever 7/89'),
(2003,117,7.955,1,1,'Wowhead Forever 7/88'),
(2003,118,3.409,1,1,'Wowhead Forever 3/88'),
(2003,774,3.409,1,1,'Wowhead Forever 3/88'),
(2003,5364,9.091,1,1,'Wowhead Forever 8/88'),
(3799,422,12.791,1,1,'Wowhead Forever 11/86'),
(3799,929,8.14,1,1,'Wowhead Forever 7/86'),
(3799,4542,8.696,1,1,'Wowhead Forever 2/23'),
(3799,5374,8.696,1,1,'Wowhead Forever 2/23'),
(3799,16882,30.435,1,1,'Wowhead Forever 7/23'),
(11603,3928,11.905,1,1,'Wowhead Forever 10/84'),
(11603,5430,41.667,1,1,'Wowhead Forever 35/84'),
(11603,7910,4.762,1,1,'Wowhead Forever 4/84'),
(11603,8952,32.143,1,1,'Wowhead Forever 27/84'),
(11603,16885,17.857,1,1,'Wowhead Forever 15/84'),
(11622,3419,36.25,1,1,'Wowhead Forever 29/80'),
(11622,3928,16.25,1,1,'Wowhead Forever 13/80'),
(11622,8948,32.5,1,1,'Wowhead Forever 26/80'),
(11622,16885,20,1,1,'Wowhead Forever 16/80'),
(2005,117,11.538,1,1,'Wowhead Forever 9/78'),
(2005,118,5.128,1,1,'Wowhead Forever 4/78'),
(2005,5364,8.974,1,1,'Wowhead Forever 7/78'),
(2004,117,3.896,1,1,'Wowhead Forever 3/77'),
(2004,118,3.896,1,1,'Wowhead Forever 3/77'),
(2004,5364,16.883,1,1,'Wowhead Forever 13/77'),
(11552,3928,14.286,1,1,'Wowhead Forever 11/77'),
(11552,5430,35.065,1,1,'Wowhead Forever 27/77'),
(11552,7910,2.597,1,1,'Wowhead Forever 2/77'),
(11552,8952,37.662,1,1,'Wowhead Forever 29/77'),
(11552,16885,22.078,1,1,'Wowhead Forever 17/77'),
(11657,3928,7.895,1,1,'Wowhead Forever 6/76'),
(11657,5430,35.526,1,1,'Wowhead Forever 27/76'),
(11657,7910,6.579,1,1,'Wowhead Forever 5/76'),
(11657,8952,32.895,1,1,'Wowhead Forever 25/76'),
(11657,16885,22.368,1,1,'Wowhead Forever 17/76'),
(11445,3928,14.085,1,1,'Wowhead Forever 10/71'),
(11445,5428,53.521,1,1,'Wowhead Forever 38/71'),
(11445,7910,4.225,1,1,'Wowhead Forever 3/71'),
(11445,8950,8.451,1,1,'Wowhead Forever 6/71'),
(11445,8952,15.493,1,1,'Wowhead Forever 11/71'),
(11445,16885,12.676,1,1,'Wowhead Forever 9/71'),
(266357,275482,100,1,1,'Wowhead Forever 71/71'),
(255851,3771,5.714,1,1,'Wowhead Forever 4/70'),
(255851,5429,12.857,1,1,'Wowhead Forever 9/70'),
(255851,16883,15.714,1,1,'Wowhead Forever 11/70'),
(1892,1210,2.899,1,1,'Wowhead Forever 2/69'),
(1892,2287,4.348,1,1,'Wowhead Forever 3/69'),
(1892,4292,2.899,1,1,'Wowhead Forever 2/69'),
(1892,5369,10.145,1,1,'Wowhead Forever 7/69'),
(9736,3928,4.688,1,1,'Wowhead Forever 3/64'),
(9736,5428,35.938,1,1,'Wowhead Forever 23/64'),
(9736,7910,4.688,1,1,'Wowhead Forever 3/64'),
(9736,8950,25,1,1,'Wowhead Forever 16/64'),
(9736,8952,12.5,1,1,'Wowhead Forever 8/64'),
(9736,16885,26.563,1,1,'Wowhead Forever 17/64'),
(12459,3928,14.516,1,1,'Wowhead Forever 9/62'),
(12459,5432,32.258,1,1,'Wowhead Forever 20/62'),
(12459,8932,11.29,1,1,'Wowhead Forever 7/62'),
(12459,8950,11.29,1,1,'Wowhead Forever 7/62'),
(12459,8953,12.903,1,1,'Wowhead Forever 8/62'),
(12459,16885,24.194,1,1,'Wowhead Forever 15/62'),
(1893,818,3.333,1,1,'Wowhead Forever 2/60'),
(1893,2287,13.333,1,1,'Wowhead Forever 8/60'),
(1893,5369,15,1,1,'Wowhead Forever 9/60'),
(10508,3419,43.333,1,1,'Wowhead Forever 26/60'),
(10508,3928,8.333,1,1,'Wowhead Forever 5/60'),
(10508,8948,31.667,1,1,'Wowhead Forever 19/60'),
(10508,16885,28.333,1,1,'Wowhead Forever 17/60'),
(513,1210,3.448,1,1,'Wowhead Forever 2/58'),
(513,5371,8.621,1,1,'Wowhead Forever 5/58'),
(513,6289,5.172,2,2,'Wowhead Forever 3/58'),
(11605,3928,8.621,1,1,'Wowhead Forever 5/58'),
(11605,5430,39.655,1,1,'Wowhead Forever 23/58'),
(11605,8952,36.207,1,1,'Wowhead Forever 21/58'),
(11605,16885,22.414,1,1,'Wowhead Forever 13/58'),
(260431,118,3.448,1,1,'Wowhead Forever 2/58'),
(260431,4604,15.517,1,1,'Wowhead Forever 9/58'),
(260431,5362,10.345,1,1,'Wowhead Forever 6/58'),
(10503,3928,12.5,1,1,'Wowhead Forever 7/56'),
(10503,5432,42.857,1,1,'Wowhead Forever 24/56'),
(10503,7910,3.571,1,1,'Wowhead Forever 2/56'),
(10503,8932,12.5,1,1,'Wowhead Forever 7/56'),
(10503,8950,7.143,1,1,'Wowhead Forever 4/56'),
(10503,8953,8.929,1,1,'Wowhead Forever 5/56'),
(10503,16885,23.214,1,1,'Wowhead Forever 13/56'),
(1896,2287,7.547,1,1,'Wowhead Forever 4/53'),
(1896,5369,3.774,1,1,'Wowhead Forever 2/53'),
(1180,858,7.143,1,1,'Wowhead Forever 2/28'),
(1180,5379,7.143,1,1,'Wowhead Forever 2/28'),
(8717,3419,54.902,1,1,'Wowhead Forever 28/51'),
(8717,3928,11.765,1,1,'Wowhead Forever 6/51'),
(8717,8948,21.569,1,1,'Wowhead Forever 11/51'),
(8717,16885,19.608,1,1,'Wowhead Forever 10/51'),
(10509,3928,11.765,1,1,'Wowhead Forever 6/51'),
(10509,5428,47.059,1,1,'Wowhead Forever 24/51'),
(10509,8950,7.843,1,1,'Wowhead Forever 4/51'),
(10509,8952,17.647,1,1,'Wowhead Forever 9/51'),
(10509,16885,29.412,1,1,'Wowhead Forever 15/51'),
(10991,3928,7.843,1,1,'Wowhead Forever 4/51'),
(10991,5430,52.941,1,1,'Wowhead Forever 27/51'),
(10991,8952,27.451,1,1,'Wowhead Forever 14/51'),
(10991,16885,19.608,1,1,'Wowhead Forever 10/51'),
(11339,3928,7.843,1,1,'Wowhead Forever 4/51'),
(11339,5428,54.902,1,1,'Wowhead Forever 28/51'),
(11339,8950,11.765,1,1,'Wowhead Forever 6/51'),
(11339,8952,9.804,1,1,'Wowhead Forever 5/51'),
(11339,16885,25.49,1,1,'Wowhead Forever 13/51'),
(10043,3927,4.167,1,1,'Wowhead Forever 2/48'),
(10043,3928,12.5,1,1,'Wowhead Forever 6/48'),
(10043,4601,12.5,1,1,'Wowhead Forever 6/48'),
(10043,4602,12.5,1,1,'Wowhead Forever 6/48'),
(10043,5432,43.75,1,1,'Wowhead Forever 21/48'),
(10043,16884,16.667,1,1,'Wowhead Forever 8/48'),
(1545,5361,7.547,1,1,'Wowhead Forever 4/53'),
(1545,6303,5.66,1,2,'Wowhead Forever 3/53'),
(2207,818,12.766,1,1,'Wowhead Forever 6/47'),
(2207,858,9.091,1,1,'Wowhead Forever 2/22'),
(2207,5371,18.182,1,1,'Wowhead Forever 4/22'),
(2207,6289,9.091,1,1,'Wowhead Forever 2/22'),
(13359,3928,10.638,1,1,'Wowhead Forever 5/47'),
(13359,5428,42.553,1,1,'Wowhead Forever 20/47'),
(13359,8950,12.766,1,1,'Wowhead Forever 6/47'),
(13359,8952,19.149,1,1,'Wowhead Forever 9/47'),
(13359,16885,23.404,1,1,'Wowhead Forever 11/47'),
(248362,5364,12.766,1,1,'Wowhead Forever 6/47'),
(3727,858,4.348,1,1,'Wowhead Forever 2/46'),
(3727,4541,5,1,1,'Wowhead Forever 2/40'),
(3727,5368,13.043,1,1,'Wowhead Forever 6/46'),
(11947,3928,10.87,1,1,'Wowhead Forever 5/46'),
(11947,5428,45.652,1,1,'Wowhead Forever 21/46'),
(11947,8950,19.565,1,1,'Wowhead Forever 9/46'),
(11947,8952,17.391,1,1,'Wowhead Forever 8/46'),
(11947,16885,13.043,1,1,'Wowhead Forever 6/46'),
(2202,818,4.444,1,1,'Wowhead Forever 2/45'),
(2202,858,13.333,1,1,'Wowhead Forever 6/45'),
(2202,1210,6.667,1,1,'Wowhead Forever 3/45'),
(2202,5371,27.778,1,1,'Wowhead Forever 5/18'),
(4405,3928,9.091,1,1,'Wowhead Forever 4/44'),
(4405,4603,29.545,1,1,'Wowhead Forever 13/44'),
(4405,5435,45.455,1,1,'Wowhead Forever 20/44'),
(4405,16884,18.182,1,1,'Wowhead Forever 8/44'),
(259433,4604,9.091,1,1,'Wowhead Forever 4/44'),
(259433,5362,11.364,1,1,'Wowhead Forever 5/44'),
(271530,117,6.818,1,1,'Wowhead Forever 3/44'),
(271530,5364,11.364,1,1,'Wowhead Forever 5/44'),
(1124,5367,12.195,1,1,'Wowhead Forever 5/41'),
(5981,3928,14.634,1,1,'Wowhead Forever 6/41'),
(5981,5430,31.707,1,1,'Wowhead Forever 13/41'),
(5981,8952,43.902,1,1,'Wowhead Forever 18/41'),
(5981,16885,21.951,1,1,'Wowhead Forever 9/41'),
(13147,3419,43.902,1,1,'Wowhead Forever 18/41'),
(13147,3928,9.756,1,1,'Wowhead Forever 4/41'),
(13147,7910,4.878,1,1,'Wowhead Forever 2/41'),
(13147,8948,39.024,1,1,'Wowhead Forever 16/41'),
(13147,16885,12.195,1,1,'Wowhead Forever 5/41'),
(623,4605,18.421,1,1,'Wowhead Forever 7/38'),
(623,5370,13.158,1,1,'Wowhead Forever 5/38'),
(1726,414,5.405,1,1,'Wowhead Forever 2/37'),
(1726,5368,21.622,1,1,'Wowhead Forever 8/37'),
(259434,4604,10.811,1,1,'Wowhead Forever 4/37'),
(259434,5362,18.919,1,1,'Wowhead Forever 7/37'),
(1772,5370,8.333,1,1,'Wowhead Forever 3/36'),
(14882,3928,5.556,1,1,'Wowhead Forever 2/36'),
(14882,5428,47.222,1,1,'Wowhead Forever 17/36'),
(14882,8950,11.111,1,1,'Wowhead Forever 4/36'),
(14882,8952,13.889,1,1,'Wowhead Forever 5/36'),
(14882,16885,30.556,1,1,'Wowhead Forever 11/36'),
(260432,4604,5.556,1,1,'Wowhead Forever 2/36'),
(260432,5362,5.556,1,1,'Wowhead Forever 2/36'),
(261368,5368,14.286,1,1,'Wowhead Forever 5/35'),
(11839,3928,17.647,1,1,'Wowhead Forever 6/34'),
(11839,5430,52.941,1,1,'Wowhead Forever 18/34'),
(11839,8952,38.235,1,1,'Wowhead Forever 13/34'),
(11839,16885,14.706,1,1,'Wowhead Forever 5/34'),
(249221,5430,17.647,1,1,'Wowhead Forever 6/34'),
(249221,16885,5.882,1,1,'Wowhead Forever 2/34'),
(3471,2287,6.061,1,1,'Wowhead Forever 2/33'),
(3471,4541,9.091,1,1,'Wowhead Forever 3/33'),
(3471,5379,6.061,1,1,'Wowhead Forever 2/33'),
(6927,774,8,1,1,'Wowhead Forever 2/25'),
(6927,2070,8,1,1,'Wowhead Forever 2/25'),
(6927,6150,6.061,1,1,'Wowhead Forever 2/33'),
(8127,3928,15.152,1,1,'Wowhead Forever 5/33'),
(8127,4599,21.212,1,1,'Wowhead Forever 7/33'),
(8127,4601,15.152,1,1,'Wowhead Forever 5/33'),
(8127,5428,36.364,1,1,'Wowhead Forever 12/33'),
(8127,16884,21.212,1,1,'Wowhead Forever 7/33'),
(11948,3928,15.152,1,1,'Wowhead Forever 5/33'),
(11948,5432,33.333,1,1,'Wowhead Forever 11/33'),
(11948,8932,9.091,1,1,'Wowhead Forever 3/33'),
(11948,8950,12.121,1,1,'Wowhead Forever 4/33'),
(11948,8953,15.152,1,1,'Wowhead Forever 5/33'),
(11948,16885,27.273,1,1,'Wowhead Forever 9/33'),
(13144,3928,6.061,1,1,'Wowhead Forever 2/33'),
(13144,5428,45.455,1,1,'Wowhead Forever 15/33'),
(13144,8950,18.182,1,1,'Wowhead Forever 6/33'),
(13144,8952,21.212,1,1,'Wowhead Forever 7/33'),
(13144,16885,18.182,1,1,'Wowhead Forever 6/33'),
(2204,5371,16.667,1,1,'Wowhead Forever 3/18'),
(11340,3928,12.5,1,1,'Wowhead Forever 4/32'),
(11340,5428,46.875,1,1,'Wowhead Forever 15/32'),
(11340,8950,9.375,1,1,'Wowhead Forever 3/32'),
(11340,8952,12.5,1,1,'Wowhead Forever 4/32'),
(11340,16885,28.125,1,1,'Wowhead Forever 9/32'),
(11380,3928,25,1,1,'Wowhead Forever 8/32'),
(11380,5428,31.25,1,1,'Wowhead Forever 10/32'),
(11380,8950,12.5,1,1,'Wowhead Forever 4/32'),
(11380,8952,31.25,1,1,'Wowhead Forever 10/32'),
(11380,16885,6.25,1,1,'Wowhead Forever 2/32'),
(13358,3928,12.5,1,1,'Wowhead Forever 4/32'),
(13358,5432,43.75,1,1,'Wowhead Forever 14/32'),
(13358,8950,9.375,1,1,'Wowhead Forever 3/32'),
(13358,8953,12.5,1,1,'Wowhead Forever 4/32'),
(13358,16885,21.875,1,1,'Wowhead Forever 7/32'),
(1222,858,14.286,1,1,'Wowhead Forever 2/14'),
(1222,4541,20,1,1,'Wowhead Forever 6/30'),
(1222,5368,21.429,1,1,'Wowhead Forever 3/14'),
(11837,3928,13.333,1,1,'Wowhead Forever 4/30'),
(11837,5430,43.333,1,1,'Wowhead Forever 13/30'),
(11837,8952,36.667,1,1,'Wowhead Forever 11/30'),
(11837,16885,16.667,1,1,'Wowhead Forever 5/30'),
(258331,3771,6.667,1,1,'Wowhead Forever 2/30'),
(258331,5429,10,1,1,'Wowhead Forever 3/30'),
(258331,16883,10,1,1,'Wowhead Forever 3/30'),
(10433,3419,41.379,1,1,'Wowhead Forever 12/29'),
(10433,3928,13.793,1,1,'Wowhead Forever 4/29'),
(10433,8948,27.586,1,1,'Wowhead Forever 8/29'),
(10433,16885,17.241,1,1,'Wowhead Forever 5/29'),
(11949,3928,20.69,1,1,'Wowhead Forever 6/29'),
(11949,5432,41.379,1,1,'Wowhead Forever 12/29'),
(11949,8932,6.897,1,1,'Wowhead Forever 2/29'),
(11949,8950,10.345,1,1,'Wowhead Forever 3/29'),
(11949,8953,6.897,1,1,'Wowhead Forever 2/29'),
(11949,16885,20.69,1,1,'Wowhead Forever 6/29'),
(13332,3928,10.345,1,1,'Wowhead Forever 3/29'),
(13332,5428,31.034,1,1,'Wowhead Forever 9/29'),
(13332,8950,27.586,1,1,'Wowhead Forever 8/29'),
(13332,8952,37.931,1,1,'Wowhead Forever 11/29'),
(13332,16885,6.897,1,1,'Wowhead Forever 2/29'),
(2025,4604,10.714,1,1,'Wowhead Forever 3/28'),
(3192,2070,7.143,1,1,'Wowhead Forever 2/28'),
(9543,5428,57.143,1,1,'Wowhead Forever 16/28'),
(9543,8950,32.143,1,1,'Wowhead Forever 9/28'),
(9543,8952,7.143,1,1,'Wowhead Forever 2/28'),
(13317,3928,10.714,1,1,'Wowhead Forever 3/28'),
(13317,5432,35.714,1,1,'Wowhead Forever 10/28'),
(13317,8932,7.143,1,1,'Wowhead Forever 2/28'),
(13317,8953,17.857,1,1,'Wowhead Forever 5/28'),
(13317,16885,39.286,1,1,'Wowhead Forever 11/28'),
(248474,117,10.714,1,1,'Wowhead Forever 3/28'),
(13145,3419,51.852,1,1,'Wowhead Forever 14/27'),
(13145,3928,18.519,1,1,'Wowhead Forever 5/27'),
(13145,8948,33.333,1,1,'Wowhead Forever 9/27'),
(13145,16885,7.407,1,1,'Wowhead Forever 2/27'),
(248464,117,7.407,1,1,'Wowhead Forever 2/27'),
(1183,5379,26.923,1,1,'Wowhead Forever 7/26'),
(11838,3928,23.077,1,1,'Wowhead Forever 6/26'),
(11838,5430,34.615,1,1,'Wowhead Forever 9/26'),
(11838,8952,26.923,1,1,'Wowhead Forever 7/26'),
(11838,16885,19.231,1,1,'Wowhead Forever 5/26'),
(13316,3928,11.538,1,1,'Wowhead Forever 3/26'),
(13316,5428,46.154,1,1,'Wowhead Forever 12/26'),
(13316,8950,11.538,1,1,'Wowhead Forever 3/26'),
(13316,8952,11.538,1,1,'Wowhead Forever 3/26'),
(13316,16885,26.923,1,1,'Wowhead Forever 7/26'),
(9219,3928,8,1,1,'Wowhead Forever 2/25'),
(9219,5428,20,1,1,'Wowhead Forever 5/25'),
(9219,8950,36,1,1,'Wowhead Forever 9/25'),
(9219,8952,28,1,1,'Wowhead Forever 7/25'),
(9219,16885,8,1,1,'Wowhead Forever 2/25'),
(10082,4599,16,1,1,'Wowhead Forever 4/25'),
(10082,4601,8,1,1,'Wowhead Forever 2/25'),
(10082,5428,56,1,1,'Wowhead Forever 14/25'),
(10082,7910,8,1,1,'Wowhead Forever 2/25'),
(10082,16884,20,1,1,'Wowhead Forever 5/25'),
(11604,3928,28,1,1,'Wowhead Forever 7/25'),
(11604,5430,40,1,1,'Wowhead Forever 10/25'),
(11604,8952,28,1,1,'Wowhead Forever 7/25'),
(11604,16885,8,1,1,'Wowhead Forever 2/25'),
(185333,4538,12,1,1,'Wowhead Forever 3/25'),
(185333,4542,8,1,1,'Wowhead Forever 2/25'),
(185333,16882,12,1,1,'Wowhead Forever 3/25'),
(7605,3927,20.833,1,1,'Wowhead Forever 5/24'),
(7605,3928,12.5,1,1,'Wowhead Forever 3/24'),
(7605,4601,8.333,1,1,'Wowhead Forever 2/24'),
(7605,4602,8.333,1,1,'Wowhead Forever 2/24'),
(7605,5432,37.5,1,1,'Wowhead Forever 9/24'),
(7605,16884,20.833,1,1,'Wowhead Forever 5/24'),
(11677,3928,16.667,1,1,'Wowhead Forever 4/24'),
(11677,5430,54.167,1,1,'Wowhead Forever 13/24'),
(11677,8952,16.667,1,1,'Wowhead Forever 4/24'),
(11677,16885,25,1,1,'Wowhead Forever 6/24'),
(272044,117,12.5,1,1,'Wowhead Forever 3/24'),
(272044,5364,12.5,1,1,'Wowhead Forever 3/24'),
(12051,5428,39.13,1,1,'Wowhead Forever 9/23'),
(12051,8950,17.391,1,1,'Wowhead Forever 4/23'),
(12051,8952,13.043,1,1,'Wowhead Forever 3/23'),
(12051,16885,34.783,1,1,'Wowhead Forever 8/23'),
(13143,3928,13.043,1,1,'Wowhead Forever 3/23'),
(13143,5428,60.87,1,1,'Wowhead Forever 14/23'),
(13143,8950,17.391,1,1,'Wowhead Forever 4/23'),
(13143,8952,13.043,1,1,'Wowhead Forever 3/23'),
(13143,16885,8.696,1,1,'Wowhead Forever 2/23'),
(13328,3928,13.043,1,1,'Wowhead Forever 3/23'),
(13328,5428,43.478,1,1,'Wowhead Forever 10/23'),
(13328,8950,21.739,1,1,'Wowhead Forever 5/23'),
(13328,8952,8.696,1,1,'Wowhead Forever 2/23'),
(13328,16885,17.391,1,1,'Wowhead Forever 4/23'),
(10432,3419,27.273,1,1,'Wowhead Forever 6/22'),
(10432,3928,9.091,1,1,'Wowhead Forever 2/22'),
(10432,8948,59.091,1,1,'Wowhead Forever 13/22'),
(10432,16885,18.182,1,1,'Wowhead Forever 4/22'),
(11946,3928,9.091,1,1,'Wowhead Forever 2/22'),
(11946,5428,40.909,1,1,'Wowhead Forever 9/22'),
(11946,8950,22.727,1,1,'Wowhead Forever 5/22'),
(11946,8952,9.091,1,1,'Wowhead Forever 2/22'),
(11946,16885,27.273,1,1,'Wowhead Forever 6/22'),
(1118,4540,28.571,1,1,'Wowhead Forever 6/21'),
(1118,5367,9.524,1,1,'Wowhead Forever 2/21'),
(3577,858,9.524,1,1,'Wowhead Forever 2/21'),
(3577,5368,14.286,1,1,'Wowhead Forever 3/21'),
(12127,3928,19.048,1,1,'Wowhead Forever 4/21'),
(12127,5432,38.095,1,1,'Wowhead Forever 8/21'),
(12127,8932,9.524,1,1,'Wowhead Forever 2/21'),
(12127,8950,9.524,1,1,'Wowhead Forever 2/21'),
(12127,16885,38.095,1,1,'Wowhead Forever 8/21'),
(14517,3928,14.286,1,1,'Wowhead Forever 3/21'),
(14517,5428,38.095,1,1,'Wowhead Forever 8/21'),
(14517,8950,14.286,1,1,'Wowhead Forever 3/21'),
(14517,8952,33.333,1,1,'Wowhead Forever 7/21'),
(14517,16885,9.524,1,1,'Wowhead Forever 2/21'),
(252063,5430,14.286,1,1,'Wowhead Forever 3/21'),
(252063,8952,9.524,1,1,'Wowhead Forever 2/21'),
(2949,117,25,1,1,'Wowhead Forever 5/20'),
(2949,118,25,1,1,'Wowhead Forever 5/20'),
(2949,5364,60,1,1,'Wowhead Forever 12/20'),
(10899,5428,45,1,1,'Wowhead Forever 9/20'),
(10899,8952,30,1,1,'Wowhead Forever 6/20'),
(10899,16885,20,1,1,'Wowhead Forever 4/20'),
(12457,3928,10,1,1,'Wowhead Forever 2/20'),
(12457,5432,30,1,1,'Wowhead Forever 6/20'),
(12457,8950,15,1,1,'Wowhead Forever 3/20'),
(12457,8953,15,1,1,'Wowhead Forever 3/20'),
(12457,16885,40,1,1,'Wowhead Forever 8/20'),
(262119,2598,10,1,1,'Wowhead Forever 2/20'),
(262119,6150,25,1,1,'Wowhead Forever 5/20'),
(873,1710,21.053,1,1,'Wowhead Forever 4/19'),
(9680,5432,26.316,1,1,'Wowhead Forever 5/19'),
(9680,8950,31.579,1,1,'Wowhead Forever 6/19'),
(9680,8953,15.789,1,1,'Wowhead Forever 3/19'),
(9680,16885,26.316,1,1,'Wowhead Forever 5/19'),
(253526,4599,10.526,1,1,'Wowhead Forever 2/19'),
(255560,3771,10.526,1,1,'Wowhead Forever 2/19'),
(255560,5429,15.789,1,1,'Wowhead Forever 3/19'),
(256996,5363,10.526,1,1,'Wowhead Forever 2/19'),
(271486,117,10.526,1,1,'Wowhead Forever 2/19'),
(271486,5364,10.526,1,1,'Wowhead Forever 2/19'),
(473,118,16.667,1,1,'Wowhead Forever 3/18'),
(473,2070,16.667,1,1,'Wowhead Forever 3/18'),
(473,4536,16.667,1,1,'Wowhead Forever 3/18'),
(473,5363,16.667,1,1,'Wowhead Forever 3/18'),
(1662,414,5,1,1,'Wowhead Forever 2/40'),
(1662,1210,5,1,1,'Wowhead Forever 2/40'),
(1662,5368,5,1,1,'Wowhead Forever 2/40'),
(2208,858,16.667,1,1,'Wowhead Forever 3/18'),
(4113,3770,16.667,1,1,'Wowhead Forever 3/18'),
(4113,5375,11.111,1,1,'Wowhead Forever 2/18'),
(9336,4541,11.111,1,1,'Wowhead Forever 2/18'),
(10982,3928,27.778,1,1,'Wowhead Forever 5/18'),
(10982,4599,22.222,1,1,'Wowhead Forever 4/18'),
(10982,5430,38.889,1,1,'Wowhead Forever 7/18'),
(10982,16884,27.778,1,1,'Wowhead Forever 5/18'),
(272034,5364,16.667,1,1,'Wowhead Forever 3/18'),
(1013,929,11.765,1,1,'Wowhead Forever 2/17'),
(2030,118,17.647,1,1,'Wowhead Forever 3/17'),
(3232,117,35.294,1,1,'Wowhead Forever 6/17'),
(3232,774,11.765,1,1,'Wowhead Forever 2/17'),
(3232,5364,52.941,1,1,'Wowhead Forever 9/17'),
(11840,3928,11.765,1,1,'Wowhead Forever 2/17'),
(11840,5430,35.294,1,1,'Wowhead Forever 6/17'),
(11840,8952,35.294,1,1,'Wowhead Forever 6/17'),
(11840,16885,23.529,1,1,'Wowhead Forever 4/17'),
(1720,929,12.5,1,1,'Wowhead Forever 2/16'),
(1720,4542,18.75,1,1,'Wowhead Forever 3/16'),
(1720,5374,43.75,1,1,'Wowhead Forever 7/16'),
(1720,16882,43.75,1,1,'Wowhead Forever 7/16'),
(1754,1707,12.5,1,1,'Wowhead Forever 2/16'),
(1754,1710,12.5,1,1,'Wowhead Forever 2/16'),
(1754,4539,18.75,1,1,'Wowhead Forever 3/16'),
(1754,4544,25,1,1,'Wowhead Forever 4/16'),
(2091,3771,25,1,1,'Wowhead Forever 4/16'),
(2091,5427,31.25,1,1,'Wowhead Forever 5/16'),
(12050,5432,25,1,1,'Wowhead Forever 4/16'),
(12050,8953,12.5,1,1,'Wowhead Forever 2/16'),
(12050,16885,56.25,1,1,'Wowhead Forever 9/16'),
(12052,3928,18.75,1,1,'Wowhead Forever 3/16'),
(12052,5428,43.75,1,1,'Wowhead Forever 7/16'),
(12052,16885,37.5,1,1,'Wowhead Forever 6/16'),
(13137,5428,62.5,1,1,'Wowhead Forever 10/16'),
(13137,8952,18.75,1,1,'Wowhead Forever 3/16'),
(13137,16885,12.5,1,1,'Wowhead Forever 2/16'),
(13140,3928,25,1,1,'Wowhead Forever 4/16'),
(13140,5428,50,1,1,'Wowhead Forever 8/16'),
(13140,8950,12.5,1,1,'Wowhead Forever 2/16'),
(13140,16885,18.75,1,1,'Wowhead Forever 3/16'),
(13146,3419,43.75,1,1,'Wowhead Forever 7/16'),
(13146,3928,18.75,1,1,'Wowhead Forever 3/16'),
(13146,8948,37.5,1,1,'Wowhead Forever 6/16'),
(13146,16885,18.75,1,1,'Wowhead Forever 3/16'),
(875,1710,13.333,1,1,'Wowhead Forever 2/15'),
(875,6362,53.333,1,2,'Wowhead Forever 8/15'),
(875,10457,20,1,1,'Wowhead Forever 3/15'),
(2952,117,26.667,1,1,'Wowhead Forever 4/15'),
(2952,5364,66.667,1,1,'Wowhead Forever 10/15'),
(14509,5428,20,1,1,'Wowhead Forever 3/15'),
(14509,7910,13.333,1,1,'Wowhead Forever 2/15'),
(14509,8952,40,1,1,'Wowhead Forever 6/15'),
(14509,16885,33.333,1,1,'Wowhead Forever 5/15'),
(263749,5428,20,1,1,'Wowhead Forever 3/15'),
(2577,1707,14.286,1,1,'Wowhead Forever 2/14'),
(2577,4544,14.286,1,1,'Wowhead Forever 2/14'),
(6488,1710,35.714,1,1,'Wowhead Forever 5/14'),
(6488,4607,35.714,1,1,'Wowhead Forever 5/14'),
(6488,5433,28.571,1,1,'Wowhead Forever 4/14'),
(6488,16883,35.714,1,1,'Wowhead Forever 5/14'),
(7666,5432,78.571,1,1,'Wowhead Forever 11/14'),
(7666,8950,14.286,1,1,'Wowhead Forever 2/14'),
(9678,5432,28.571,1,1,'Wowhead Forever 4/14'),
(9678,8932,21.429,1,1,'Wowhead Forever 3/14'),
(9678,8950,28.571,1,1,'Wowhead Forever 4/14'),
(9678,8953,35.714,1,1,'Wowhead Forever 5/14'),
(11082,3419,42.857,1,1,'Wowhead Forever 6/14'),
(11082,3928,14.286,1,1,'Wowhead Forever 2/14'),
(11082,8948,21.429,1,1,'Wowhead Forever 3/14'),
(11082,16885,28.571,1,1,'Wowhead Forever 4/14'),
(13296,3928,14.286,1,1,'Wowhead Forever 2/14'),
(13296,5432,14.286,1,1,'Wowhead Forever 2/14'),
(13296,8950,14.286,1,1,'Wowhead Forever 2/14'),
(13296,8953,28.571,1,1,'Wowhead Forever 4/14'),
(13296,16885,42.857,1,1,'Wowhead Forever 6/14'),
(14510,5428,50,1,1,'Wowhead Forever 7/14'),
(14510,8952,28.571,1,1,'Wowhead Forever 4/14'),
(14510,16885,14.286,1,1,'Wowhead Forever 2/14'),
(260973,5428,28.571,1,1,'Wowhead Forever 4/14'),
(272116,117,14.286,1,1,'Wowhead Forever 2/14'),
(703,1206,15.385,1,1,'Wowhead Forever 2/13'),
(703,5375,30.769,1,1,'Wowhead Forever 4/13'),
(2171,858,23.077,1,1,'Wowhead Forever 3/13'),
(2171,2287,23.077,1,1,'Wowhead Forever 3/13'),
(2332,5374,23.077,1,1,'Wowhead Forever 3/13'),
(2332,16882,23.077,1,1,'Wowhead Forever 3/13'),
(4402,1710,30.769,1,1,'Wowhead Forever 4/13'),
(4402,6362,15.385,1,1,'Wowhead Forever 2/13'),
(4402,10457,38.462,1,1,'Wowhead Forever 5/13'),
(4402,16883,30.769,1,1,'Wowhead Forever 4/13'),
(7291,3927,15.385,1,1,'Wowhead Forever 2/13'),
(7291,4601,23.077,1,1,'Wowhead Forever 3/13'),
(7291,4602,23.077,1,1,'Wowhead Forever 3/13'),
(7291,5432,61.538,1,1,'Wowhead Forever 8/13'),
(13396,5432,61.538,1,1,'Wowhead Forever 8/13'),
(13396,8950,15.385,1,1,'Wowhead Forever 2/13'),
(2962,117,16.667,1,1,'Wowhead Forever 2/12'),
(2962,118,16.667,1,1,'Wowhead Forever 2/12'),
(2962,5364,83.333,1,1,'Wowhead Forever 10/12'),
(3203,4541,14.286,1,1,'Wowhead Forever 2/14'),
(3203,5379,14.286,1,1,'Wowhead Forever 2/14'),
(5799,16882,41.667,1,1,'Wowhead Forever 5/12'),
(5800,16882,16.667,1,1,'Wowhead Forever 2/12'),
(6490,1710,16.667,1,1,'Wowhead Forever 2/12'),
(6490,5433,58.333,1,1,'Wowhead Forever 7/12'),
(6490,16883,33.333,1,1,'Wowhead Forever 4/12'),
(10081,3928,16.667,1,1,'Wowhead Forever 2/12'),
(10081,4599,16.667,1,1,'Wowhead Forever 2/12'),
(10081,5428,58.333,1,1,'Wowhead Forever 7/12'),
(10081,16884,25,1,1,'Wowhead Forever 3/12'),
(13152,3928,16.667,1,1,'Wowhead Forever 2/12'),
(13152,5428,16.667,1,1,'Wowhead Forever 2/12'),
(13152,8950,16.667,1,1,'Wowhead Forever 2/12'),
(13152,8952,25,1,1,'Wowhead Forever 3/12'),
(13152,16885,33.333,1,1,'Wowhead Forever 4/12'),
(13153,5428,66.667,1,1,'Wowhead Forever 8/12'),
(13153,8952,16.667,1,1,'Wowhead Forever 2/12'),
(13153,16885,25,1,1,'Wowhead Forever 3/12'),
(260440,16885,25,1,1,'Wowhead Forever 3/12'),
(2764,1710,36.364,1,1,'Wowhead Forever 4/11'),
(2764,3771,18.182,1,1,'Wowhead Forever 2/11'),
(2764,5429,18.182,1,1,'Wowhead Forever 2/11'),
(2764,16883,36.364,1,1,'Wowhead Forever 4/11'),
(2950,117,36.364,1,1,'Wowhead Forever 4/11'),
(2967,5364,18.182,1,1,'Wowhead Forever 2/11'),
(3103,118,27.273,1,1,'Wowhead Forever 3/11'),
(3103,5361,54.545,1,1,'Wowhead Forever 6/11'),
(3204,4541,18.182,1,1,'Wowhead Forever 2/11'),
(3204,5379,18.182,1,1,'Wowhead Forever 2/11'),
(4063,3771,27.273,1,1,'Wowhead Forever 3/11'),
(4063,5429,36.364,1,1,'Wowhead Forever 4/11'),
(4063,16883,36.364,1,1,'Wowhead Forever 4/11'),
(4358,5498,1.351,1,1,'Wowhead Forever 2/148'),
(4358,16883,18.182,1,1,'Wowhead Forever 2/11'),
(13078,5432,63.636,1,1,'Wowhead Forever 7/11'),
(13078,8953,18.182,1,1,'Wowhead Forever 2/11'),
(13099,5428,27.273,1,1,'Wowhead Forever 3/11'),
(13099,7910,18.182,1,1,'Wowhead Forever 2/11'),
(13099,8952,27.273,1,1,'Wowhead Forever 3/11'),
(13099,16885,27.273,1,1,'Wowhead Forever 3/11'),
(397,4542,20,1,1,'Wowhead Forever 2/10'),
(814,1707,20,1,1,'Wowhead Forever 2/10'),
(814,5431,60,1,1,'Wowhead Forever 6/10'),
(1177,2287,50,1,1,'Wowhead Forever 5/10'),
(1177,5369,30,1,1,'Wowhead Forever 3/10'),
(1421,5431,70,1,1,'Wowhead Forever 7/10'),
(1421,16883,20,1,1,'Wowhead Forever 2/10'),
(2781,3927,30,1,1,'Wowhead Forever 3/10'),
(2781,5432,40,1,1,'Wowhead Forever 4/10'),
(2781,7910,20,1,1,'Wowhead Forever 2/10'),
(2963,117,30,1,1,'Wowhead Forever 3/10'),
(2963,5364,80,1,1,'Wowhead Forever 8/10'),
(4625,858,30,1,1,'Wowhead Forever 3/10'),
(4625,5369,70,1,1,'Wowhead Forever 7/10'),
(5822,5379,90,1,1,'Wowhead Forever 9/10'),
(6370,5435,50,1,1,'Wowhead Forever 5/10'),
(6370,8959,30,1,1,'Wowhead Forever 3/10'),
(6489,1710,20,1,1,'Wowhead Forever 2/10'),
(6489,4607,30,1,1,'Wowhead Forever 3/10'),
(6489,5433,50,1,1,'Wowhead Forever 5/10'),
(6489,16883,30,1,1,'Wowhead Forever 3/10'),
(8282,3928,30,1,1,'Wowhead Forever 3/10'),
(8282,5432,40,1,1,'Wowhead Forever 4/10'),
(8282,16885,30,1,1,'Wowhead Forever 3/10'),
(9677,5428,60,1,1,'Wowhead Forever 6/10'),
(9677,16885,30,1,1,'Wowhead Forever 3/10'),
(10080,4599,20,1,1,'Wowhead Forever 2/10'),
(10080,4601,30,1,1,'Wowhead Forever 3/10'),
(10080,5428,50,1,1,'Wowhead Forever 5/10'),
(10393,3419,50,1,1,'Wowhead Forever 5/10'),
(10393,8948,20,1,1,'Wowhead Forever 2/10'),
(10393,16885,30,1,1,'Wowhead Forever 3/10'),
(10440,3419,60,1,1,'Wowhead Forever 6/10'),
(10440,8948,50,1,1,'Wowhead Forever 5/10'),
(10440,16885,20,1,1,'Wowhead Forever 2/10'),
(10919,5428,40,1,1,'Wowhead Forever 4/10'),
(10919,16885,60,1,1,'Wowhead Forever 6/10'),
(11391,5428,80,1,1,'Wowhead Forever 8/10'),
(11391,16885,30,1,1,'Wowhead Forever 3/10'),
(13097,5428,50,1,1,'Wowhead Forever 5/10'),
(13097,8950,30,1,1,'Wowhead Forever 3/10'),
(13097,16885,20,1,1,'Wowhead Forever 2/10'),
(13154,3419,40,1,1,'Wowhead Forever 4/10'),
(13154,8948,40,1,1,'Wowhead Forever 4/10'),
(13154,16885,20,1,1,'Wowhead Forever 2/10'),
(13546,5432,60,1,1,'Wowhead Forever 6/10'),
(13546,8950,20,1,1,'Wowhead Forever 2/10'),
(13546,16885,20,1,1,'Wowhead Forever 2/10'),
(272046,5364,20,1,1,'Wowhead Forever 2/10');

-- the table id: PickPocketLootID when set and unshared, else the entry when free; only while it has no rows
DROP TEMPORARY TABLE IF EXISTS `everlake_pp_ok`;
DROP TEMPORARY TABLE IF EXISTS `everlake_pp_ok`;
CREATE TEMPORARY TABLE `everlake_pp_ok` (`entry` INT UNSIGNED NOT NULL PRIMARY KEY, `tid` INT UNSIGNED NOT NULL, `setid` TINYINT NOT NULL);
INSERT INTO `everlake_pp_ok` (`entry`, `tid`, `setid`)
SELECT d.`Entry`, IF(d.`PickPocketLootID` > 0, d.`PickPocketLootID`, d.`Entry`), IF(d.`PickPocketLootID` > 0, 0, 1)
FROM `creature_template_difficulty` d
WHERE d.`DifficultyID` = 0 AND d.`Entry` IN (SELECT DISTINCT p.`entry` FROM `everlake_pp` p)
  AND NOT EXISTS (SELECT 1 FROM `pickpocketing_loot_template` l WHERE l.`Entry` = IF(d.`PickPocketLootID` > 0, d.`PickPocketLootID`, d.`Entry`))
  AND NOT EXISTS (SELECT 1 FROM `creature_template_difficulty` d2 WHERE d2.`PickPocketLootID` = IF(d.`PickPocketLootID` > 0, d.`PickPocketLootID`, d.`Entry`)
                    AND d2.`Entry` <> d.`Entry`);

INSERT INTO `pickpocketing_loot_template` (`Entry`, `ItemType`, `Item`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT o.`tid`, 0, p.`item`, p.`chance`, 0, 1, 0, p.`mn`, p.`mx`, LEFT(p.`note`, 100)
FROM `everlake_pp` p JOIN `everlake_pp_ok` o ON o.`entry` = p.`entry`;
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `k2`, `k3`, `k4`, `file`, `note`)
SELECT 'pickpocketing_loot_template', o.`tid`, 0, p.`item`, 0, @EVERLAKE_FILE, CONCAT(p.`note`, ' (creature ', p.`entry`, ')')
FROM `everlake_pp` p JOIN `everlake_pp_ok` o ON o.`entry` = p.`entry`;
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `k2`, `k3`, `k4`, `file`, `note`)
SELECT 'creature_template_difficulty', o.`entry`, 0, 0, 1, @EVERLAKE_FILE, 'PickPocketLootID 0 -> its new table (Wowhead Forever picks)'
FROM `everlake_pp_ok` o WHERE o.`setid` = 1;
UPDATE `creature_template_difficulty` d JOIN `everlake_pp_ok` o ON o.`entry` = d.`Entry`
SET d.`PickPocketLootID` = o.`tid` WHERE d.`DifficultyID` = 0 AND o.`setid` = 1;
DROP TEMPORARY TABLE `everlake_pp_ok`;
DROP TEMPORARY TABLE `everlake_pp`;

COMMIT;


-- ===== Everlake 2026_11_28_96_world_everlake_missing_vendor_items.sql =====
-- Vendors that sell an item on live but not on the realm.
-- 2026_11_28_96_world_everlake_missing_vendor_items.sql: written by hand, not tried in game (2026-11-28).
--
-- Checked: every spawned NPC with a Wowhead Forever "sells" tab (1,138) against its npc_vendor rows on the PTR. 391
-- items at 83 NPCs are missing. Left out:
--   NPCs without the vendor flag (Moonrage Tailor and Leatherworker, quest givers such as Linken, Keeper Marandis, the
--   Commendation Officers): Wowhead lists their quest rewards as wares.
--   Season of Discovery runes and goods at the SoD vendors (Elaine Compton, Jornah, Rix and Pix Xizzix, Mai'zin and
--   others), as Pix's were removed in 2026_11_27 (wd #340), and the Love is in the Air tokens, which are event wares.
--   Items costing honor, marks or tokens that no realm vendor sells yet, so no ExtendedCost to copy (Lokhtos's
--   essences, Jang), and Premier PvP pieces whose only realm rows sell them for gold (Captain Dirgehammer, Blazik
--   Fireclaw): adding more of those would hand out more free PvP gear.
-- Left: 201 items at 54 vendors, among them the limited raw fish (Spotted Yellowtail, Longjaw Mud Snapper and four
-- more, 5 each) at 15 innkeepers and cooking vendors, Crystal Vials at 10 trade vendors, Dala Fairmaw's 15 trade goods,
-- Nixi Fireclaw's 22 and Blazik Fireclaw's 16 PvP pieces, Tink Sprocketwhistle's and Super-Seller 680's limited plans and
-- parts, Plans: Dawnbringer Shoulders at three Argent quartermasters, and single items at 20 more.
-- Each row copies the stock, restock time, ExtendedCost and PlayerConditionID of the realm's most common row for that
-- item at another vendor; the stock follows live where Wowhead shows a different one. Items no other vendor sells cost
-- gold only (Wowhead shows no other cost) and limited ones restock every 2 hours. Slots go after the vendor's last.
-- Rows only go in while the vendor does not sell the item. Every added row is recorded in everlake_import_rows. Never edit
-- this file once it is deployed: a later fix is a new file. Running it again changes nothing.

CREATE TEMPORARY TABLE IF NOT EXISTS `everlake_import_rows` (
  `tbl` varchar(64) NOT NULL COMMENT 'world table of the row',
  `k1` bigint NOT NULL COMMENT 'the row''s key, in the table''s primary key order',
  `k2` bigint NOT NULL DEFAULT '0',
  `k3` bigint NOT NULL DEFAULT '0',
  `k4` bigint NOT NULL DEFAULT '0',
  `file` varchar(200) NOT NULL COMMENT 'the update file that added the row',
  `note` varchar(255) NOT NULL DEFAULT '' COMMENT 'the sources that gave it',
  PRIMARY KEY (`tbl`, `k1`, `k2`, `k3`, `k4`),
  KEY `file` (`file`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Rows the Everlake world import added';
SET @EVERLAKE_FILE := '2026_11_28_96_world_everlake_missing_vendor_items.sql';

START TRANSACTION;

DROP TEMPORARY TABLE IF EXISTS `everlake_vend`;
DROP TEMPORARY TABLE IF EXISTS `everlake_vend`;
CREATE TEMPORARY TABLE `everlake_vend` (`entry` INT UNSIGNED NOT NULL, `slot` SMALLINT NOT NULL, `item` INT NOT NULL,
  `maxcount` INT UNSIGNED NOT NULL, `incrtime` INT UNSIGNED NOT NULL, `ext` INT UNSIGNED NOT NULL, `cond` INT NOT NULL,
  `ignf` TINYINT NOT NULL, PRIMARY KEY (`entry`, `item`));
INSERT INTO `everlake_vend` VALUES
(960,21,8925,0,0,0,0,0),
(1456,21,8925,0,0,0,0,0),
(1678,316,4603,5,3600,0,0,0),
(1678,317,6289,5,3600,0,0,0),
(1678,318,6303,5,3600,0,0,0),
(1678,319,6308,5,3600,0,0,0),
(1678,320,6362,5,3600,0,0,0),
(1678,321,8959,5,3600,0,0,0),
(1684,194,4603,5,3600,0,0,0),
(1684,195,6289,5,3600,0,0,0),
(1684,196,6303,5,3600,0,0,0),
(1684,197,6308,5,3600,0,0,0),
(1684,198,6362,5,3600,0,0,0),
(1684,199,8959,5,3600,0,0,0),
(2381,855,8925,0,0,0,0,0),
(2393,452,8925,0,0,0,0,0),
(2805,24,5431,1,7200,0,0,0),
(2805,25,13362,1,7200,0,0,0),
(2805,26,16747,1,7200,0,0,0),
(2842,7,4603,5,3600,0,0,0),
(2842,8,6289,5,3600,0,0,0),
(2842,9,6303,5,3600,0,0,0),
(2842,10,6308,5,3600,0,0,0),
(2842,11,6362,5,3600,0,0,0),
(2842,12,8959,5,3600,0,0,0),
(3086,19,4603,5,3600,0,0,0),
(3086,20,6289,5,3600,0,0,0),
(3086,21,6303,5,3600,0,0,0),
(3086,22,6308,5,3600,0,0,0),
(3086,23,6362,5,3600,0,0,0),
(3086,24,8959,5,3600,0,0,0),
(3168,18,277716,0,0,0,0,0),
(3178,182,4603,5,3600,0,0,0),
(3178,183,6289,5,3600,0,0,0),
(3178,184,6303,5,3600,0,0,0),
(3178,185,6308,5,3600,0,0,0),
(3178,186,6362,5,3600,0,0,0),
(3178,187,8959,5,3600,0,0,0),
(3362,7,1041,0,0,0,0,0),
(3410,129,11306,1,43200,0,0,0),
(3410,130,11307,1,10800,0,0,0),
(3540,7,4603,5,3600,0,0,0),
(3540,8,6289,5,3600,0,0,0),
(3540,9,6303,5,3600,0,0,0),
(3540,10,6308,5,3600,0,0,0),
(3540,11,6362,5,3600,0,0,0),
(3540,12,8959,5,3600,0,0,0),
(4305,11,4603,5,3600,0,0,0),
(4305,12,6289,5,3600,0,0,0),
(4305,13,6303,5,3600,0,0,0),
(4305,14,6308,5,3600,0,0,0),
(4305,15,6362,5,3600,0,0,0),
(4305,16,8959,5,3600,0,0,0),
(4307,11,4603,5,3600,0,0,0),
(4307,12,6289,5,3600,0,0,0),
(4307,13,6303,5,3600,0,0,0),
(4307,14,6308,5,3600,0,0,0),
(4307,15,6362,5,3600,0,0,0),
(4307,16,8959,5,3600,0,0,0),
(4775,114,8925,0,0,0,0,0),
(4877,21,8925,0,0,0,0,0),
(4899,15,1710,3,7200,0,0,0),
(5100,21,8925,0,0,0,0,0),
(5122,49,287063,1,7200,0,0,0),
(5163,21,8925,0,0,0,0,0),
(5814,101,4603,5,3600,0,0,0),
(5814,102,6289,5,3600,0,0,0),
(5814,103,6303,5,3600,0,0,0),
(5814,104,6308,5,3600,0,0,0),
(5814,105,6362,5,3600,0,0,0),
(5814,106,8959,5,3600,0,0,0),
(6727,225,6289,5,3600,0,0,0),
(6738,16,787,0,0,0,0,0),
(6738,17,4592,0,0,0,0,0),
(6738,18,4593,0,0,0,0,0),
(6738,19,4594,0,0,0,0,0),
(6738,20,4603,5,3600,0,0,0),
(6738,21,6289,5,3600,0,0,0),
(6738,22,6303,5,3600,0,0,0),
(6738,23,6308,5,3600,0,0,0),
(6738,24,6362,5,3600,0,0,0),
(6738,25,8957,0,0,0,0,0),
(6738,26,8959,5,3600,0,0,0),
(6738,27,21552,0,0,0,0,0),
(6791,225,6303,5,3600,0,0,0),
(6807,105,8959,5,3600,0,0,0),
(7943,13,4603,5,3600,0,0,0),
(7943,14,6289,5,3600,0,0,0),
(7943,15,6303,5,3600,0,0,0),
(7943,16,6308,5,3600,0,0,0),
(7943,17,6362,5,3600,0,0,0),
(7943,18,8959,5,3600,0,0,0),
(8137,17,4603,5,3600,0,0,0),
(8137,18,6289,5,3600,0,0,0),
(8137,19,6303,5,3600,0,0,0),
(8137,20,6308,5,3600,0,0,0),
(8137,21,6362,5,3600,0,0,0),
(8137,22,8959,5,3600,0,0,0),
(8160,17,252783,0,0,0,0,0),
(8160,18,252784,0,0,0,0,0),
(8160,19,252811,0,0,0,0,0),
(8160,20,252812,0,0,0,0,0),
(8160,21,252942,0,0,0,0,0),
(9676,11,4361,2,10800,0,0,0),
(9676,12,4363,2,10800,0,0,0),
(9676,13,4371,2,10800,0,0,0),
(9676,14,4389,1,9000,0,0,0),
(9676,15,4404,3,10800,0,0,0),
(10364,8,2930,0,0,0,0,0),
(10364,9,5140,0,0,0,0,0),
(10364,10,5173,0,0,0,0,0),
(10364,11,8923,0,0,0,0,0),
(10364,12,8924,0,0,0,0,0),
(10667,1,5374,0,0,0,0,0),
(10856,2018,12698,0,0,0,0,0),
(10857,2018,12698,0,0,0,0,0),
(11187,20,4603,5,3600,0,0,0),
(11187,21,6289,5,3600,0,0,0),
(11187,22,6303,5,3600,0,0,0),
(11187,23,6308,5,3600,0,0,0),
(11187,24,6362,5,3600,0,0,0),
(11187,25,8959,5,3600,0,0,0),
(11536,2020,12698,0,0,0,0,0),
(11555,1,11291,0,0,0,0,0),
(11557,101,253665,0,0,0,0,0),
(11557,102,253668,0,0,0,0,0),
(12245,43,14635,1,3600,0,0,0),
(12246,36,6401,1,7200,0,0,0),
(12246,37,7087,1,10800,0,0,0),
(12246,38,7561,1,3600,0,0,0),
(12246,39,13310,1,7200,0,0,0),
(12246,40,14630,1,10800,0,0,0),
(12784,101,17030,0,0,0,0,0),
(12944,7,20754,0,0,0,0,0),
(12944,8,20755,0,0,0,0,0),
(12944,9,22308,0,0,0,0,0),
(15127,70,17348,0,0,0,0,0),
(15127,71,17351,0,0,0,0,0),
(15174,32,11291,0,0,0,0,0),
(29049,17,159,0,0,0,0,0),
(29537,1,3385,3,7200,0,0,0),
(29537,2,3827,3,7200,0,0,0),
(30885,1,272704,0,0,11583,0,0),
(30885,2,272706,0,0,11579,0,0),
(30885,3,272708,0,0,11580,0,0),
(30885,4,272710,0,0,11581,0,0),
(30885,5,272726,0,0,11578,0,0),
(30885,6,272727,0,0,11575,0,0),
(30885,7,272728,0,0,11582,0,0),
(30885,8,272729,0,0,11576,0,0),
(30885,9,275229,0,0,11585,156250,0),
(30885,10,275238,0,0,11587,156251,0),
(30885,11,275239,0,0,11589,156248,0),
(30885,12,275240,0,0,11588,156246,0),
(30885,13,275241,0,0,11584,156251,0),
(30885,14,275242,0,0,11591,156250,0),
(30885,15,275243,0,0,11592,156247,0),
(30885,16,275244,0,0,11590,156246,0),
(32334,0,272693,0,0,11593,156252,0),
(32334,1,272838,0,0,11706,156252,0),
(32334,2,272839,0,0,11593,156252,0),
(32334,3,272840,0,0,11594,156252,0),
(32334,4,272841,0,0,11593,156252,0),
(32334,5,272842,0,0,11593,156252,0),
(32334,6,272843,0,0,11593,156252,0),
(32334,7,272844,0,0,11593,156252,0),
(32334,8,272845,0,0,11593,156252,0),
(32334,9,272846,0,0,11593,156252,0),
(32334,10,272847,0,0,11593,156252,0),
(32334,11,272848,0,0,11594,156252,0),
(32334,12,272849,0,0,11594,156252,0),
(32334,13,272850,0,0,11594,156252,0),
(32334,14,272851,0,0,11594,156252,0),
(32334,15,272856,0,0,11593,156252,0),
(32334,16,272857,0,0,11593,156252,0),
(32334,17,272858,0,0,11594,156252,0),
(32334,18,272859,0,0,11593,156252,0),
(32334,19,278157,0,0,11706,156252,0),
(32334,20,278158,0,0,11706,156252,0),
(32334,21,278468,0,0,11706,156252,0),
(43411,40,159,0,0,0,0,0),
(255705,1,260631,0,0,0,0,0),
(256629,1,2130,0,0,0,0,0),
(256629,2,2320,0,0,0,0,0),
(256629,3,2321,0,0,0,0,0),
(256629,4,2678,0,0,0,0,0),
(256629,5,2901,0,0,0,0,0),
(256629,6,3371,0,0,0,0,0),
(256629,7,3372,0,0,0,0,0),
(256629,8,3713,0,0,0,0,0),
(256629,9,4289,0,0,0,0,0),
(256629,10,4291,0,0,0,0,0),
(256629,11,4399,0,0,0,0,0),
(256629,12,4400,0,0,0,0,0),
(256629,13,6530,0,0,0,0,0),
(256629,14,6532,0,0,0,0,0),
(256629,15,256036,0,0,0,0,0),
(257008,6,6365,1,7200,0,0,0),
(269152,1,15277,0,0,0,0,0),
(269152,2,15290,0,0,0,0,0),
(269152,3,275993,0,0,0,0,0);

-- only while the vendor does not sell the item at any cost
DROP TEMPORARY TABLE IF EXISTS `everlake_vend_ok`;
DROP TEMPORARY TABLE IF EXISTS `everlake_vend_ok`;
CREATE TEMPORARY TABLE `everlake_vend_ok` (`entry` INT UNSIGNED NOT NULL, `item` INT NOT NULL, PRIMARY KEY (`entry`, `item`));
INSERT INTO `everlake_vend_ok` (`entry`, `item`)
SELECT v.`entry`, v.`item` FROM `everlake_vend` v
WHERE NOT EXISTS (SELECT 1 FROM `npc_vendor` n WHERE n.`entry` = v.`entry` AND n.`item` = v.`item` AND n.`type` = 1);

INSERT INTO `npc_vendor` (`entry`, `slot`, `item`, `maxcount`, `incrtime`, `ExtendedCost`, `type`, `BonusListIDs`, `PlayerConditionID`, `IgnoreFiltering`, `VerifiedBuild`)
SELECT v.`entry`, v.`slot`, v.`item`, v.`maxcount`, v.`incrtime`, v.`ext`, 1, '', v.`cond`, v.`ignf`, 0
FROM `everlake_vend` v JOIN `everlake_vend_ok` o ON o.`entry` = v.`entry` AND o.`item` = v.`item`;
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `k2`, `k3`, `k4`, `file`, `note`)
SELECT 'npc_vendor', v.`entry`, v.`item`, v.`ext`, 1, @EVERLAKE_FILE, 'Wowhead Forever: sold on live'
FROM `everlake_vend` v JOIN `everlake_vend_ok` o ON o.`entry` = v.`entry` AND o.`item` = v.`item`;

DROP TEMPORARY TABLE `everlake_vend_ok`;
DROP TEMPORARY TABLE `everlake_vend`;

COMMIT;


-- ===== Everlake 2026_11_28_97_world_everlake_vendor_costs_on_live.sql =====
-- Vendor wares that cost honor, marks or tokens on live but only gold on the realm.
-- 2026_11_28_97_world_everlake_vendor_costs_on_live.sql: written by hand, not tried in game (2026-11-28).
--
-- Checked: every realm npc_vendor row with ExtendedCost 0 against Wowhead Forever's price for that vendor and item.
-- 139 rows at 12 NPCs cost more than gold on live, so the realm hands them out for their gold price:
--   Aisarra Nightmeadow 264797 (72 pieces, 6 or 8 of item 274030 each), Captain Dirgehammer 12777 (32 Premier PvP
--   pieces), Blazik Fireclaw 30885 (14), Lady Palanseer 12792 (12) (honor plus Warsong Gulch, Arathi Basin or Alterac
--   Valley marks, or item 274895), Fizzlefuse 240654 (2, a 100-for-100 swap), the three Argent quartermasters (Plans:
--   Dawnbringer Shoulders for 15 Necrotic Runes), Warug 5398, Chromie 10667, Kurvelk Shadowhoof 256672 and Dianne
--   Softstep 256742 (15 of currency 3402).
-- Each gets the client's ItemExtendedCost id with exactly that price (ItemExtendedCost.db2: same items, counts and
-- currencies, nothing else); where the client has two identical ids, the one the realm already uses (11583, 11047) or the
-- lower one (10390, 10420). The 60 Premier rows match the ids the realm's other Premier rows use.
-- Also: 46 Premier pieces 2026_11_28_96 left out at Dirgehammer and Blazik Fireclaw (their only realm price was gold)
-- are added here at their live price, as each sells them on live.
-- Rows only change while they still cost gold only and the vendor has no row for the item at that cost; rows only go in
-- while the vendor does not sell the item. Every changed or added row is recorded in everlake_import_rows. Never edit
-- this file once it is deployed: a later fix is a new file. Running it again changes nothing.

CREATE TEMPORARY TABLE IF NOT EXISTS `everlake_import_rows` (
  `tbl` varchar(64) NOT NULL COMMENT 'world table of the row',
  `k1` bigint NOT NULL COMMENT 'the row''s key, in the table''s primary key order',
  `k2` bigint NOT NULL DEFAULT '0',
  `k3` bigint NOT NULL DEFAULT '0',
  `k4` bigint NOT NULL DEFAULT '0',
  `file` varchar(200) NOT NULL COMMENT 'the update file that added the row',
  `note` varchar(255) NOT NULL DEFAULT '' COMMENT 'the sources that gave it',
  PRIMARY KEY (`tbl`, `k1`, `k2`, `k3`, `k4`),
  KEY `file` (`file`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Rows the Everlake world import added';
SET @EVERLAKE_FILE := '2026_11_28_97_world_everlake_vendor_costs_on_live.sql';

START TRANSACTION;

-- a) gold-only rows get their live price
DROP TEMPORARY TABLE IF EXISTS `everlake_vcost`;
DROP TEMPORARY TABLE IF EXISTS `everlake_vcost`;
CREATE TEMPORARY TABLE `everlake_vcost` (`entry` INT UNSIGNED NOT NULL, `item` INT NOT NULL, `ext` INT UNSIGNED NOT NULL, PRIMARY KEY (`entry`, `item`));
INSERT INTO `everlake_vcost` VALUES
(5398,254840,10807),
(10667,184937,10132),
(10856,12844,10123),
(10857,12844,10123),
(11536,12844,10123),
(12777,272716,11583),
(12777,272717,11580),
(12777,272738,11575),
(12777,272739,11578),
(12777,272740,11582),
(12777,272741,11576),
(12777,272828,11579),
(12777,273325,11581),
(12777,274176,11583),
(12777,274177,11580),
(12777,274178,11575),
(12777,274179,11578),
(12777,274180,11582),
(12777,274181,11576),
(12777,274182,11579),
(12777,274192,11583),
(12777,274193,11580),
(12777,274194,11578),
(12777,274195,11582),
(12777,274196,11575),
(12777,274197,11576),
(12777,274214,11581),
(12777,274215,11579),
(12777,274217,11583),
(12777,274218,11575),
(12777,274219,11578),
(12777,274220,11580),
(12777,274221,11582),
(12777,274222,11576),
(12777,274223,11579),
(12777,274224,11581),
(12777,274225,11581),
(12792,272465,11579),
(12792,272467,11580),
(12792,272468,11581),
(12792,272473,11578),
(12792,272474,11575),
(12792,272475,11576),
(12792,272476,11582),
(12792,272608,11583),
(12792,274226,11583),
(12792,274231,11575),
(12792,274246,11575),
(12792,274258,11583),
(30885,272656,11582),
(30885,272669,11575),
(30885,272707,11579),
(30885,272709,11580),
(30885,272731,11582),
(30885,272733,11575),
(30885,272743,11575),
(30885,272834,11579),
(30885,272835,11579),
(30885,272854,11575),
(30885,273368,11580),
(30885,273373,11582),
(30885,273374,11575),
(30885,273377,11580),
(240654,15997,10420),
(240654,18042,10390),
(256672,262896,11047),
(256742,262896,11047),
(264797,273952,11548),
(264797,273953,11549),
(264797,273954,11549),
(264797,273955,11549),
(264797,273956,11548),
(264797,273957,11549),
(264797,273958,11549),
(264797,273959,11549),
(264797,273960,11548),
(264797,273961,11549),
(264797,273962,11549),
(264797,273963,11549),
(264797,273964,11548),
(264797,273965,11549),
(264797,273966,11549),
(264797,273967,11549),
(264797,273968,11548),
(264797,273969,11549),
(264797,273970,11549),
(264797,273971,11549),
(264797,273972,11548),
(264797,273973,11549),
(264797,273974,11549),
(264797,273975,11549),
(264797,273976,11548),
(264797,273977,11549),
(264797,273978,11549),
(264797,273979,11549),
(264797,273980,11548),
(264797,273981,11549),
(264797,273982,11549),
(264797,273983,11549),
(264797,273984,11548),
(264797,273985,11549),
(264797,273986,11549),
(264797,273987,11549),
(264797,273988,11548),
(264797,273989,11549),
(264797,273990,11549),
(264797,273991,11549),
(264797,273992,11548),
(264797,273993,11549),
(264797,273994,11549),
(264797,273995,11549),
(264797,273996,11548),
(264797,273997,11549),
(264797,273998,11549),
(264797,273999,11549),
(264797,274000,11548),
(264797,274001,11549),
(264797,274002,11549),
(264797,274003,11549),
(264797,274004,11548),
(264797,274005,11549),
(264797,274006,11549),
(264797,274007,11549),
(264797,274008,11548),
(264797,274009,11549),
(264797,274010,11549),
(264797,274011,11549),
(264797,274012,11548),
(264797,274013,11549),
(264797,274014,11549),
(264797,274015,11549),
(264797,274016,11548),
(264797,274017,11549),
(264797,274018,11549),
(264797,274019,11549),
(264797,276542,11548),
(264797,276543,11549),
(264797,276544,11549),
(264797,276545,11549);

DROP TEMPORARY TABLE IF EXISTS `everlake_vcost_ok`;
DROP TEMPORARY TABLE IF EXISTS `everlake_vcost_ok`;
CREATE TEMPORARY TABLE `everlake_vcost_ok` (`entry` INT UNSIGNED NOT NULL, `item` INT NOT NULL, PRIMARY KEY (`entry`, `item`));
INSERT INTO `everlake_vcost_ok` (`entry`, `item`)
SELECT v.`entry`, v.`item` FROM `everlake_vcost` v
WHERE EXISTS (SELECT 1 FROM `npc_vendor` n WHERE n.`entry` = v.`entry` AND n.`item` = v.`item` AND n.`type` = 1 AND n.`ExtendedCost` = 0)
  AND NOT EXISTS (SELECT 1 FROM `npc_vendor` n WHERE n.`entry` = v.`entry` AND n.`item` = v.`item` AND n.`type` = 1 AND n.`ExtendedCost` = v.`ext`);
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `k2`, `k3`, `k4`, `file`, `note`)
SELECT 'npc_vendor', v.`entry`, v.`item`, v.`ext`, 1, @EVERLAKE_FILE, 'ExtendedCost 0 -> live price (Wowhead Forever, ItemExtendedCost.db2)'
FROM `everlake_vcost` v JOIN `everlake_vcost_ok` o ON o.`entry` = v.`entry` AND o.`item` = v.`item`;
UPDATE `npc_vendor` n
JOIN `everlake_vcost` v ON v.`entry` = n.`entry` AND v.`item` = n.`item`
JOIN `everlake_vcost_ok` o ON o.`entry` = v.`entry` AND o.`item` = v.`item`
SET n.`ExtendedCost` = v.`ext`
WHERE n.`type` = 1 AND n.`ExtendedCost` = 0;
DROP TEMPORARY TABLE `everlake_vcost_ok`;
DROP TEMPORARY TABLE `everlake_vcost`;

-- b) Premier pieces Dirgehammer and Blazik Fireclaw sell on live, at their live price
DROP TEMPORARY TABLE IF EXISTS `everlake_vadd`;
DROP TEMPORARY TABLE IF EXISTS `everlake_vadd`;
CREATE TEMPORARY TABLE `everlake_vadd` (`entry` INT UNSIGNED NOT NULL, `slot` SMALLINT NOT NULL, `item` INT NOT NULL, `ext` INT UNSIGNED NOT NULL, PRIMARY KEY (`entry`, `item`));
INSERT INTO `everlake_vadd` VALUES
(12777,356,272656,11582),
(12777,357,272669,11575),
(12777,358,272707,11579),
(12777,359,272709,11580),
(12777,360,272731,11582),
(12777,361,272733,11575),
(12777,362,272743,11575),
(12777,363,272834,11579),
(12777,364,272835,11579),
(12777,365,272854,11575),
(12777,366,273368,11580),
(12777,367,273373,11582),
(12777,368,273374,11575),
(12777,369,273377,11580),
(30885,17,272716,11583),
(30885,18,272717,11580),
(30885,19,272738,11575),
(30885,20,272739,11578),
(30885,21,272740,11582),
(30885,22,272741,11576),
(30885,23,272828,11579),
(30885,24,273325,11581),
(30885,25,274176,11583),
(30885,26,274177,11580),
(30885,27,274178,11575),
(30885,28,274179,11578),
(30885,29,274180,11582),
(30885,30,274181,11576),
(30885,31,274182,11579),
(30885,32,274192,11583),
(30885,33,274193,11580),
(30885,34,274194,11578),
(30885,35,274195,11582),
(30885,36,274196,11575),
(30885,37,274197,11576),
(30885,38,274214,11581),
(30885,39,274215,11579),
(30885,40,274217,11583),
(30885,41,274218,11575),
(30885,42,274219,11578),
(30885,43,274220,11580),
(30885,44,274221,11582),
(30885,45,274222,11576),
(30885,46,274223,11579),
(30885,47,274224,11581),
(30885,48,274225,11581);

DROP TEMPORARY TABLE IF EXISTS `everlake_vadd_ok`;
DROP TEMPORARY TABLE IF EXISTS `everlake_vadd_ok`;
CREATE TEMPORARY TABLE `everlake_vadd_ok` (`entry` INT UNSIGNED NOT NULL, `item` INT NOT NULL, PRIMARY KEY (`entry`, `item`));
INSERT INTO `everlake_vadd_ok` (`entry`, `item`)
SELECT v.`entry`, v.`item` FROM `everlake_vadd` v
WHERE NOT EXISTS (SELECT 1 FROM `npc_vendor` n WHERE n.`entry` = v.`entry` AND n.`item` = v.`item` AND n.`type` = 1);
INSERT INTO `npc_vendor` (`entry`, `slot`, `item`, `maxcount`, `incrtime`, `ExtendedCost`, `type`, `BonusListIDs`, `PlayerConditionID`, `IgnoreFiltering`, `VerifiedBuild`)
SELECT v.`entry`, v.`slot`, v.`item`, 0, 0, v.`ext`, 1, '', 0, 0, 0
FROM `everlake_vadd` v JOIN `everlake_vadd_ok` o ON o.`entry` = v.`entry` AND o.`item` = v.`item`;
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `k2`, `k3`, `k4`, `file`, `note`)
SELECT 'npc_vendor', v.`entry`, v.`item`, v.`ext`, 1, @EVERLAKE_FILE, 'Wowhead Forever: sold on live at this price'
FROM `everlake_vadd` v JOIN `everlake_vadd_ok` o ON o.`entry` = v.`entry` AND o.`item` = v.`item`;
DROP TEMPORARY TABLE `everlake_vadd_ok`;
DROP TEMPORARY TABLE `everlake_vadd`;

COMMIT;


-- ===== Everlake 2026_11_28_98_world_everlake_missing_trainer_spells.sql =====
-- Trainers that teach a spell on live but not on the realm.
-- 2026_11_28_98_world_everlake_missing_trainer_spells.sql: written by hand, not tried in game (2026-11-28).
--
-- Checked: every spawned trainer (602) against Wowhead Forever's teaches tabs (abilities, recipes, other): 369 spells at
-- 63 trainers are missing. Added here, 115 spells on 28 trainer lists:
--   The apprentice spell of the profession, missing from six shared lists, so 28 trainers could not start anyone in
--   it: Cooking on list 36 (Gremlock Pilsnor in Ironforge and nine more cooks), Blacksmithing on 293 and 376, Alchemy on
--   353, Engineering on 361, Tailoring on 388, plus single trainers (Gelman Stonehand, Thuwd, Narv Hidecrafter, Charles
--   Worth and Melanori, Linzy Blackbolt, Patricia Egan). Every trainer on each list misses it on Wowhead, so the list is
--   the gap.
--   Pet trainers' Great Stamina, Natural Armor and resistance ranks (Nalesette Wildbringer 33, Grokor 15 and eight more).
--   Recipes at Lawrence Schneider (9), Tel'Athir (3), Sylvanna Forestmoon (4), Timothy Worthington (3) and Meilosh (10),
--   and Fahrad's 399956.
-- Each row copies cost, skill and level requirements from the realm's most common row for that spell on another list.
-- Left out:
--   Abilities Wowhead puts on profession trainers (priest spells at Victor Ward, mage spells at Lawrence Schneider,
--   warrior spells and Parry at Smith Argus) and Herb Gathering at Tel'Athir: other trainers' lists, not these.
--   Cat Form, Claw, Rip and Prowl on the druid list 17: no trainer on the realm teaches them, and only 3 of the 18 druid
--   trainers' Wowhead pages list them (the other 15 list everything else), so live may grant them another way.
--   Pet family skills (Growl, Claw, Bite and others at nine pet trainers) and the racial riding skills at Jartsam and
--   Xar'Ti: no realm list teaches them, so there is no row to copy.
--   Alard Schmied's list 813, which the tracker's own Alard fix covers; one pet skill on list 273 its other trainer has.
-- Rows only go in while the list does not teach the spell. Every added row is recorded in everlake_import_rows. Never
-- edit this file once it is deployed: a later fix is a new file. Running it again changes nothing.

CREATE TEMPORARY TABLE IF NOT EXISTS `everlake_import_rows` (
  `tbl` varchar(64) NOT NULL COMMENT 'world table of the row',
  `k1` bigint NOT NULL COMMENT 'the row''s key, in the table''s primary key order',
  `k2` bigint NOT NULL DEFAULT '0',
  `k3` bigint NOT NULL DEFAULT '0',
  `k4` bigint NOT NULL DEFAULT '0',
  `file` varchar(200) NOT NULL COMMENT 'the update file that added the row',
  `note` varchar(255) NOT NULL DEFAULT '' COMMENT 'the sources that gave it',
  PRIMARY KEY (`tbl`, `k1`, `k2`, `k3`, `k4`),
  KEY `file` (`file`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Rows the Everlake world import added';
SET @EVERLAKE_FILE := '2026_11_28_98_world_everlake_missing_trainer_spells.sql';

START TRANSACTION;

DROP TEMPORARY TABLE IF EXISTS `everlake_tspell`;
DROP TEMPORARY TABLE IF EXISTS `everlake_tspell`;
CREATE TEMPORARY TABLE `everlake_tspell` (`trainer` INT UNSIGNED NOT NULL, `spell` INT NOT NULL, `cost` INT UNSIGNED NOT NULL,
  `skill` INT UNSIGNED NOT NULL, `rank` INT UNSIGNED NOT NULL, `a1` INT UNSIGNED NOT NULL, `a2` INT UNSIGNED NOT NULL,
  `a3` INT UNSIGNED NOT NULL, `lvl` TINYINT UNSIGNED NOT NULL, PRIMARY KEY (`trainer`, `spell`));
INSERT INTO `everlake_tspell` VALUES
(36,2550,100,0,0,0,0,0,0),
(273,4188,120,0,0,0,0,0,12),
(273,24549,120,0,0,0,0,0,12),
(293,2018,9,0,0,0,0,0,5),
(353,2259,10,0,0,0,0,0,5),
(361,4036,10,0,0,0,0,0,1),
(376,2018,9,0,0,0,0,0,5),
(388,3908,10,0,0,0,0,0,5),
(1000543,4188,120,0,0,0,0,0,12),
(1000543,4189,400,0,0,0,0,0,18),
(1000543,4190,1400,0,0,0,0,0,24),
(1000543,4191,1600,0,0,0,0,0,30),
(1000543,4192,2800,0,0,0,0,0,36),
(1000543,4193,4800,0,0,0,0,0,42),
(1000543,4194,6400,0,0,0,0,0,48),
(1000543,14917,440,0,0,0,0,0,20),
(1000543,14918,1600,0,0,0,0,0,30),
(1000543,14919,3600,0,0,0,0,0,40),
(1000543,14920,7200,0,0,0,0,0,50),
(1000543,24439,1600,0,0,0,0,0,30),
(1000543,24444,3600,0,0,0,0,0,40),
(1000543,24445,7200,0,0,0,0,0,50),
(1000543,24447,1600,0,0,0,0,0,30),
(1000543,24448,3600,0,0,0,0,0,40),
(1000543,24449,7200,0,0,0,0,0,50),
(1000543,24497,1600,0,0,0,0,0,30),
(1000543,24500,3600,0,0,0,0,0,40),
(1000543,24501,7200,0,0,0,0,0,50),
(1000543,24502,1600,0,0,0,0,0,30),
(1000543,24503,3600,0,0,0,0,0,40),
(1000543,24504,7200,0,0,0,0,0,50),
(1000543,24505,1600,0,0,0,0,0,30),
(1000543,24506,3600,0,0,0,0,0,40),
(1000543,24507,7200,0,0,0,0,0,50),
(1000543,24549,120,0,0,0,0,0,12),
(1000543,24550,400,0,0,0,0,0,18),
(1000543,24551,1400,0,0,0,0,0,24),
(1000543,24552,1600,0,0,0,0,0,30),
(1000543,24553,2800,0,0,0,0,0,36),
(1000543,24554,4800,0,0,0,0,0,42),
(1000543,24555,6400,0,0,0,0,0,48),
(1001300,3865,900,197,175,0,0,0,0),
(1001300,3909,450,197,50,0,0,0,10),
(1001300,3910,4500,197,125,0,0,0,20),
(1001300,8489,675,197,175,0,0,0,0),
(1001300,8762,675,197,160,0,0,0,0),
(1001300,8799,2700,197,195,0,0,0,0),
(1001300,12049,3600,197,205,0,0,0,0),
(1001300,12053,4500,197,215,0,0,0,0),
(1001300,12065,4500,197,225,0,0,0,0),
(1002879,4188,120,0,0,0,0,0,12),
(1002879,4189,400,0,0,0,0,0,18),
(1002879,24549,120,0,0,0,0,0,12),
(1002879,24550,400,0,0,0,0,0,18),
(1003545,4188,120,0,0,0,0,0,12),
(1003545,24549,120,0,0,0,0,0,12),
(1003622,4188,120,0,0,0,0,0,12),
(1003622,4189,400,0,0,0,0,0,18),
(1003622,4190,1400,0,0,0,0,0,24),
(1003622,4191,1600,0,0,0,0,0,30),
(1003622,14917,440,0,0,0,0,0,20),
(1003622,14918,1600,0,0,0,0,0,30),
(1003622,24439,1600,0,0,0,0,0,30),
(1003622,24447,1600,0,0,0,0,0,30),
(1003622,24497,1600,0,0,0,0,0,30),
(1003622,24502,1600,0,0,0,0,0,30),
(1003622,24505,1600,0,0,0,0,0,30),
(1003622,24549,120,0,0,0,0,0,12),
(1003622,24550,400,0,0,0,0,0,18),
(1003622,24551,1400,0,0,0,0,0,24),
(1003622,24552,1600,0,0,0,0,0,30),
(1003624,4188,120,0,0,0,0,0,12),
(1003624,4189,400,0,0,0,0,0,18),
(1003624,14917,440,0,0,0,0,0,20),
(1003624,24549,120,0,0,0,0,0,12),
(1003624,24550,400,0,0,0,0,0,18),
(1003698,4188,120,0,0,0,0,0,12),
(1003698,24549,120,0,0,0,0,0,12),
(1003698,24550,400,0,0,0,0,0,18),
(1004320,4188,120,0,0,0,0,0,12),
(1004320,4189,400,0,0,0,0,0,18),
(1004320,24549,120,0,0,0,0,0,12),
(1004320,24550,400,0,0,0,0,0,18),
(1005500,2368,500,182,50,0,0,0,10),
(1005500,3570,5000,182,125,0,0,0,20),
(1005500,11993,50000,182,200,0,0,0,35),
(1005513,2018,9,0,0,0,0,0,5),
(1006707,399956,10000,0,0,1310707,0,0,40),
(1007088,2108,10,0,0,0,0,0,5),
(1008153,2108,10,0,0,0,0,0,5),
(1010086,4188,120,0,0,0,0,0,12),
(1010086,24549,120,0,0,0,0,0,12),
(1010090,4188,120,0,0,0,0,0,12),
(1010090,14917,440,0,0,0,0,0,20),
(1010090,24549,120,0,0,0,0,0,12),
(1011042,3448,4500,171,165,0,0,0,0),
(1011042,3464,5000,171,125,0,0,0,20),
(1011042,11448,8100,171,205,0,0,0,0),
(1011042,11451,7200,171,205,0,0,0,0),
(1011052,1257368,526,197,35,0,0,0,0),
(1011052,1257369,526,197,35,0,0,0,0),
(1011052,1263425,100,197,20,0,0,0,0),
(1011557,1229504,100,197,20,0,0,0,0),
(1011557,1257368,526,197,35,0,0,0,0),
(1011557,1257369,526,197,35,0,0,0,0),
(1011557,1257426,1450,197,150,0,0,0,0),
(1011557,1257427,1450,197,150,0,0,0,0),
(1011557,1257428,1450,197,150,0,0,0,0),
(1011557,1257429,1450,197,150,0,0,0,0),
(1011557,1257430,1450,197,150,0,0,0,0),
(1011557,1257431,1450,197,150,0,0,0,0),
(1011557,1263425,100,197,20,0,0,0,0),
(1251972,3908,10,0,0,0,0,0,5),
(10246795,2259,10,0,0,0,0,0,5),
(10275322,2259,10,0,0,0,0,0,5);

-- only while the list does not teach the spell, and only onto lists that exist
DROP TEMPORARY TABLE IF EXISTS `everlake_tspell_ok`;
DROP TEMPORARY TABLE IF EXISTS `everlake_tspell_ok`;
CREATE TEMPORARY TABLE `everlake_tspell_ok` (`trainer` INT UNSIGNED NOT NULL, `spell` INT NOT NULL, PRIMARY KEY (`trainer`, `spell`));
INSERT INTO `everlake_tspell_ok` (`trainer`, `spell`)
SELECT s.`trainer`, s.`spell` FROM `everlake_tspell` s
WHERE EXISTS (SELECT 1 FROM `trainer` t WHERE t.`Id` = s.`trainer`)
  AND NOT EXISTS (SELECT 1 FROM `trainer_spell` x WHERE x.`TrainerId` = s.`trainer` AND x.`SpellId` = s.`spell`);

INSERT INTO `trainer_spell` (`TrainerId`, `SpellId`, `MoneyCost`, `ReqSkillLine`, `ReqSkillRank`, `ReqAbility1`, `ReqAbility2`, `ReqAbility3`, `ReqLevel`, `VerifiedBuild`)
SELECT s.`trainer`, s.`spell`, s.`cost`, s.`skill`, s.`rank`, s.`a1`, s.`a2`, s.`a3`, s.`lvl`, 0
FROM `everlake_tspell` s JOIN `everlake_tspell_ok` o ON o.`trainer` = s.`trainer` AND o.`spell` = s.`spell`;
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `k2`, `k3`, `k4`, `file`, `note`)
SELECT 'trainer_spell', s.`trainer`, s.`spell`, 0, 0, @EVERLAKE_FILE, 'Wowhead Forever: taught on live; values from the realm''s other lists'
FROM `everlake_tspell` s JOIN `everlake_tspell_ok` o ON o.`trainer` = s.`trainer` AND o.`spell` = s.`spell`;
DROP TEMPORARY TABLE `everlake_tspell_ok`;
DROP TEMPORARY TABLE `everlake_tspell`;

COMMIT;


-- ===== Everlake 2026_11_28_99_world_everlake_service_npc_gossip.sql =====
-- Gossip NPCs whose trainer, vendor, flight or bank window could not be opened: no menu, or no option for the service.
-- 2026_11_28_99_world_everlake_service_npc_gossip.sql: written by hand, not tried in game (2026-11-28).
--
-- A creature with the gossip flag opens only its gossip menu (WorldSession::HandleGossipHelloOpcode), and its options
-- come only from gossip_menu_option (Player::PrepareGossipMenu). With no menu it shows an empty window, so a trainer,
-- vendor, flight master or banker with the gossip flag and no option for it cannot be used at all.
-- Checked: every spawned creature with the gossip flag and a service flag (959): 61 lack an option for a service.
-- Fixed here, 49 creatures:
--   40 get a menu of their own (2998001-2998040): Gorg, Gur'dok, Krix, Pa'zula, Melanie Sable, High Priestess Mims,
--   Garen Largo, Farseer Maret Firetend and 14 more trainers (Paige also sells), 13 vendors (Deliana, Nina Surefire, Stondry Darkhammer,
--   Alynsia, Mivin Shadowweave, Lieutenant General Andorov, the Argent Quartermaster and others), the flight masters
--   Sulhasa, Grakna, Gretchen Mayberry and Bluebell, and the banker Teller Gee. The text is the realm's npc_text for the
--   NPC's live line where Icy Veins' recording matches exactly one (Abra Cadabra, Gur'dok, Mivin Shadowweave, Garen
--   Largo), else the realm's usual greeting 68. Alanndarian Nightsong leaves menu 361, which an NPC without a trainer
--   shares, for her own copy of it.
--   10 menus get the missing option: browse goods at Nadyia Maneweaver, Vance Undergloom, Duke Hydraxis, Anachronos,
--   Darkcaller Yanka, Aurel Goldleaf, Mokvar and Kurvelk Shadowhoof (the core hides it from a creature that sells
--   nothing, so menus shared with other NPCs stay as they were for them); train me at Hilda the Breaker and on the menu
--   Windshaper Boro and Aarnor Galestrike share (both trainers).
-- Options are the realm's usual ones (Train me. 3266, I want to browse your goods. 3370, Show me where I can fly. 12271,
-- I would like to check my deposit box. 3398). A "Train me." option opens the creature's own trainer list
-- (Player::OnGossipSelect). New options' GossipOptionID: MenuID * 100 + OptionID (as 2026_11_26_80); added ones:
-- -(MenuID * 256 + OptionID), the realm's rule.
-- Only where the realm has something to offer (vendor items, a trainer list) and live agrees: Icy Veins' recorded
-- gossip shows the option, or records none. Left out: Myizz Luckycatch (nothing to sell), Edward and Patricia Egan
-- 246792/246793 (no trainer list), Chromie and Jang (their live options are scripted, not a vendor window), Doctors
-- Gregory Victor and Gustaf VanHowzen and Henry Stern (their scripted lessons are their training), Gritta Chumwater's
-- and Walton's trainer option (live offers none), Ortak Lomgok (an innkeeper menu 16 NPCs share).
-- Rows only go in while the creature has no menu, or the menu has no option of that kind. Every added row is recorded
-- in everlake_import_rows. Never edit this file once it is deployed: a later fix is a new file. Running it again changes
-- nothing.

CREATE TEMPORARY TABLE IF NOT EXISTS `everlake_import_rows` (
  `tbl` varchar(64) NOT NULL COMMENT 'world table of the row',
  `k1` bigint NOT NULL COMMENT 'the row''s key, in the table''s primary key order',
  `k2` bigint NOT NULL DEFAULT '0',
  `k3` bigint NOT NULL DEFAULT '0',
  `k4` bigint NOT NULL DEFAULT '0',
  `file` varchar(200) NOT NULL COMMENT 'the update file that added the row',
  `note` varchar(255) NOT NULL DEFAULT '' COMMENT 'the sources that gave it',
  PRIMARY KEY (`tbl`, `k1`, `k2`, `k3`, `k4`),
  KEY `file` (`file`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Rows the Everlake world import added';
SET @EVERLAKE_FILE := '2026_11_28_99_world_everlake_service_npc_gossip.sql';

START TRANSACTION;

-- a) creatures that get a menu of their own: creature, new menu, its text, the menu it leaves (0 = none)
DROP TEMPORARY TABLE IF EXISTS `everlake_gnew`;
DROP TEMPORARY TABLE IF EXISTS `everlake_gnew`;
CREATE TEMPORARY TABLE `everlake_gnew` (`entry` INT UNSIGNED NOT NULL PRIMARY KEY, `menu` INT UNSIGNED NOT NULL, `text` INT UNSIGNED NOT NULL,
  `old` INT UNSIGNED NOT NULL, `ok` TINYINT NOT NULL DEFAULT 0);
INSERT INTO `everlake_gnew` (`entry`, `menu`, `text`, `old`) VALUES
(3702,2998001,838,361),
(14242,2998002,68,0),
(15471,2998003,68,0),
(16786,2998004,68,0),
(205729,2998005,68,0),
(230319,2998006,68,0),
(246795,2998007,68,0),
(246797,2998008,68,0),
(251981,2998009,68,0),
(252019,2998010,20298,0),
(252382,2998011,68,0),
(255891,2998012,68,0),
(255993,2998013,68,0),
(256655,2998014,68,0),
(256658,2998015,3414,0),
(256729,2998016,68,0),
(256730,2998017,68,0),
(256732,2998018,68,0),
(256735,2998019,690001,0),
(257087,2998020,68,0),
(258568,2998021,68,0),
(258785,2998022,68,0),
(259250,2998023,68,0),
(259287,2998024,68,0),
(260093,2998025,5673,0),
(260487,2998026,68,0),
(260558,2998027,68,0),
(260562,2998028,68,0),
(260626,2998029,68,0),
(262558,2998030,68,0),
(266881,2998031,68,0),
(266901,2998032,68,0),
(267000,2998033,68,0),
(267335,2998034,68,0),
(270263,2998035,68,0),
(270459,2998036,68,0),
(272045,2998037,68,0),
(275243,2998038,68,0),
(275321,2998039,68,0),
(275322,2998040,68,0);

-- only creatures still on the menu they had (none, or 361 for Alanndarian), new menus and their text free/present
UPDATE `everlake_gnew` n SET n.`ok` = 1
WHERE NOT EXISTS (SELECT 1 FROM `gossip_menu` m WHERE m.`MenuID` = n.`menu`)
  AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` o WHERE o.`MenuID` = n.`menu`)
  AND EXISTS (SELECT 1 FROM `npc_text` t WHERE t.`ID` = n.`text`)
  AND EXISTS (SELECT 1 FROM `creature_template` c WHERE c.`entry` = n.`entry`)
  AND ((n.`old` = 0 AND NOT EXISTS (SELECT 1 FROM `creature_template_gossip` g WHERE g.`CreatureID` = n.`entry`))
    OR (n.`old` > 0 AND EXISTS (SELECT 1 FROM `creature_template_gossip` g WHERE g.`CreatureID` = n.`entry` AND g.`MenuID` = n.`old`)
        AND (SELECT COUNT(*) FROM `creature_template_gossip` g WHERE g.`CreatureID` = n.`entry`) = 1));

INSERT INTO `gossip_menu` (`MenuID`, `TextID`, `VerifiedBuild`)
SELECT n.`menu`, n.`text`, 0 FROM `everlake_gnew` n WHERE n.`ok` = 1;
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `k2`, `k3`, `k4`, `file`, `note`)
SELECT 'gossip_menu', n.`menu`, n.`text`, 0, 0, @EVERLAKE_FILE, CONCAT('own service menu for creature ', n.`entry`) FROM `everlake_gnew` n WHERE n.`ok` = 1;
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `k2`, `k3`, `k4`, `file`, `note`)
SELECT 'creature_template_gossip', n.`entry`, n.`old`, 0, 9, @EVERLAKE_FILE, CONCAT('removed: menu ', n.`old`, ' (shared with a creature without a trainer)')
FROM `everlake_gnew` n WHERE n.`ok` = 1 AND n.`old` > 0;
DELETE g FROM `creature_template_gossip` g JOIN `everlake_gnew` n ON n.`entry` = g.`CreatureID` AND n.`old` = g.`MenuID` WHERE n.`ok` = 1 AND n.`old` > 0;
INSERT INTO `creature_template_gossip` (`CreatureID`, `MenuID`, `VerifiedBuild`)
SELECT n.`entry`, n.`menu`, 0 FROM `everlake_gnew` n WHERE n.`ok` = 1;
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `k2`, `k3`, `k4`, `file`, `note`)
SELECT 'creature_template_gossip', n.`entry`, n.`menu`, 0, 0, @EVERLAKE_FILE, 'creature gets its own service menu' FROM `everlake_gnew` n WHERE n.`ok` = 1;

-- b) options: on the new menus (only where a) went in) and on existing menus (only while they have no option of that kind)
DROP TEMPORARY TABLE IF EXISTS `everlake_gopt`;
DROP TEMPORARY TABLE IF EXISTS `everlake_gopt`;
CREATE TEMPORARY TABLE `everlake_gopt` (`menu` INT UNSIGNED NOT NULL, `gid` INT NOT NULL, `oid` INT UNSIGNED NOT NULL, `npc` TINYINT UNSIGNED NOT NULL,
  `txt` VARCHAR(80) NOT NULL, `bt` INT UNSIGNED NOT NULL, `ok` TINYINT NOT NULL DEFAULT 0, PRIMARY KEY (`menu`, `oid`));
INSERT INTO `everlake_gopt` (`menu`, `gid`, `oid`, `npc`, `txt`, `bt`) VALUES
(2998001,299800100,0,3,'Train me.',3266),
(2998002,299800200,0,2,'Show me where I can fly.',12271),
(2998003,299800300,0,1,'I want to browse your goods.',3370),
(2998004,299800400,0,1,'I want to browse your goods.',3370),
(2998005,299800500,0,3,'Train me.',3266),
(2998006,299800600,0,1,'I want to browse your goods.',3370),
(2998007,299800700,0,3,'Train me.',3266),
(2998008,299800800,0,3,'Train me.',3266),
(2998009,299800900,0,1,'I want to browse your goods.',3370),
(2998010,299801000,0,1,'I want to browse your goods.',3370),
(2998011,299801100,0,3,'Train me.',3266),
(2998012,299801200,0,3,'Train me.',3266),
(2998013,299801300,0,2,'Show me where I can fly.',12271),
(2998014,299801400,0,3,'Train me.',3266),
(2998015,299801500,0,3,'Train me.',3266),
(2998016,299801600,0,1,'I want to browse your goods.',3370),
(2998017,299801700,0,1,'I want to browse your goods.',3370),
(2998018,299801800,0,1,'I want to browse your goods.',3370),
(2998019,299801900,0,1,'I want to browse your goods.',3370),
(2998020,299802000,0,2,'Show me where I can fly.',12271),
(2998021,299802100,0,1,'I want to browse your goods.',3370),
(2998022,299802200,0,3,'Train me.',3266),
(2998023,299802300,0,3,'Train me.',3266),
(2998024,299802400,0,3,'Train me.',3266),
(2998025,299802500,0,3,'Train me.',3266),
(2998026,299802600,0,1,'I want to browse your goods.',3370),
(2998027,299802700,0,3,'Train me.',3266),
(2998028,299802800,0,3,'Train me.',3266),
(2998029,299802900,0,2,'Show me where I can fly.',12271),
(2998030,299803000,0,3,'Train me.',3266),
(2998031,299803100,0,3,'Train me.',3266),
(2998032,299803200,0,1,'I want to browse your goods.',3370),
(2998033,299803300,0,3,'Train me.',3266),
(2998033,299803301,1,1,'I want to browse your goods.',3370),
(2998034,299803400,0,3,'Train me.',3266),
(2998035,299803500,0,3,'Train me.',3266),
(2998036,299803600,0,3,'Train me.',3266),
(2998037,299803700,0,1,'I want to browse your goods.',3370),
(2998038,299803800,0,6,'I would like to check my deposit box.',3398),
(2998039,299803900,0,3,'Train me.',3266),
(2998040,299804000,0,3,'Train me.',3266),
(4174,-1068545,1,1,'I want to browse your goods.',3370),
(4202,-1075713,1,1,'I want to browse your goods.',3370),
(5065,-1296642,2,1,'I want to browse your goods.',3370),
(6539,-1673999,15,1,'I want to browse your goods.',3370),
(6537,-1673472,0,1,'I want to browse your goods.',3370),
(6567,-1681152,0,1,'I want to browse your goods.',3370),
(7070,-1809920,0,1,'I want to browse your goods.',3370),
(39691,-10160897,1,3,'Train me.',3266),
(41125,-10528000,0,3,'Train me.',3266),
(44771,-11461376,0,1,'I want to browse your goods.',3370);

UPDATE `everlake_gopt` p SET p.`ok` = 1
WHERE EXISTS (SELECT 1 FROM `gossip_menu` m WHERE m.`MenuID` = p.`menu`)
  AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` o WHERE o.`MenuID` = p.`menu` AND (o.`OptionID` = p.`oid` OR o.`OptionNpc` = p.`npc`))
  AND NOT EXISTS (SELECT 1 FROM `gossip_menu_option` o WHERE o.`GossipOptionID` = p.`gid`);

INSERT INTO `gossip_menu_option` (`MenuID`, `GossipOptionID`, `OptionID`, `OptionNpc`, `OptionText`, `OptionBroadcastTextID`, `Language`, `Flags`,
    `ActionMenuID`, `ActionPoiID`, `GossipNpcOptionID`, `BoxCoded`, `BoxMoney`, `BoxText`, `BoxBroadcastTextID`, `SpellID`, `OverrideIconID`, `VerifiedBuild`)
SELECT p.`menu`, p.`gid`, p.`oid`, p.`npc`, p.`txt`, p.`bt`, 0, 0, 0, 0, NULL, 0, 0, '', 0, NULL, NULL, 0 FROM `everlake_gopt` p WHERE p.`ok` = 1;
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `k2`, `k3`, `k4`, `file`, `note`)
SELECT 'gossip_menu_option', p.`menu`, p.`oid`, p.`gid`, 0, @EVERLAKE_FILE, CONCAT('service option (OptionNpc ', p.`npc`, ', broadcast text ', p.`bt`, ')')
FROM `everlake_gopt` p WHERE p.`ok` = 1;

DROP TEMPORARY TABLE `everlake_gopt`;
DROP TEMPORARY TABLE `everlake_gnew`;

COMMIT;


-- ===== Everlake 2026_11_28_100_world_everlake_missing_quest_givers.sql =====
-- Quests that a creature gives or takes on live but not on the realm.
-- 2026_11_28_100_world_everlake_missing_quest_givers.sql: written by hand, not tried in game (2026-11-28).
--
-- Checked: every quest on the realm against Wowhead Forever's quest pages (Start / End) and Icy Veins' recorded NPC quest
-- lists (starts / ends), for spawned creatures, against creature_queststarter, game_event_creature_quest and
-- creature_questender. 44 starter and 34 ender pairs are missing. Added here, 32 starters and 7 enders:
--   No starter at all on the realm: Anthion Harmon 16016's thirteen "Anthion's Parting Words" (Dungeon Set 2's last
--   step, one per class), Bath'rah the Windwatcher 6176 (Grant's Shield 79362), Theocritus 313 (Looking Further 248),
--   Captain Stoutfist 2104 (Defeat Nek'rosh 474). No ender: the Sin'dorei Tome of Summoning 247449 (Betrayed 3505).
--   Also given on live by another creature than the realm's: class trainers' quests (Terenthis, Mathrengyl Bearwalker,
--   Turak Runetotem, Alodan the Hopeful, High Priestess Laurena, Austil de Mon, Krang Stonehoof, Tarshaw Jaggedscar,
--   Torm Ragetotem, Baltus Fowler), Frostwolf Quartermaster (Capture a Mine), Rau Cliffrunner, Melithar Staghelm,
--   Sentinel Shayla Nightbreeze, Garion Wendell, Breton Samuels; enders Dunston Willis, Archmage Celindra, Syriel
--   Nightrain and High Priest Rohan (Desperate Prayer). The realm's own giver stays.
-- Left out: the commendation and officer quests 8811-8841 (Wowhead names one of the realm's two givers each), Praise
-- from the Emerald Circle 7741 (disabled, never finished), Goblin Engineering 3629/4181 (live has the two swapped
-- between Lilliam Sparkspindle and Springspindle Fizzlegear; adding both would give each NPC two copies), the
-- Craftsman's Writ 94316 (starts from its item), Nyoma 4265 (no quest-giver flag), Squire Rowe for Stormwind
-- Rendezvous 6402 (his C++ gossip shows no quest list; the realm ends it at Marshal Windsor).
-- Rows only go in while the creature exists and the quest is on the realm. Every added row is recorded in
-- everlake_import_rows. Never edit this file once it is deployed: a later fix is a new file. Running it again changes
-- nothing.

CREATE TEMPORARY TABLE IF NOT EXISTS `everlake_import_rows` (
  `tbl` varchar(64) NOT NULL COMMENT 'world table of the row',
  `k1` bigint NOT NULL COMMENT 'the row''s key, in the table''s primary key order',
  `k2` bigint NOT NULL DEFAULT '0',
  `k3` bigint NOT NULL DEFAULT '0',
  `k4` bigint NOT NULL DEFAULT '0',
  `file` varchar(200) NOT NULL COMMENT 'the update file that added the row',
  `note` varchar(255) NOT NULL DEFAULT '' COMMENT 'the sources that gave it',
  PRIMARY KEY (`tbl`, `k1`, `k2`, `k3`, `k4`),
  KEY `file` (`file`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Rows the Everlake world import added';
SET @EVERLAKE_FILE := '2026_11_28_100_world_everlake_missing_quest_givers.sql';

START TRANSACTION;

DROP TEMPORARY TABLE IF EXISTS `everlake_qgive`;
DROP TEMPORARY TABLE IF EXISTS `everlake_qgive`;
CREATE TEMPORARY TABLE `everlake_qgive` (`kind` CHAR(1) NOT NULL, `npc` INT UNSIGNED NOT NULL, `quest` INT UNSIGNED NOT NULL,
  `src` VARCHAR(20) NOT NULL, `ok` TINYINT NOT NULL DEFAULT 0, PRIMARY KEY (`kind`, `npc`, `quest`));
INSERT INTO `everlake_qgive` (`kind`, `npc`, `quest`, `src`) VALUES
('s',3693,6072,'Wowhead'),('s',4217,6121,'Wowhead, Icy Veins'),('s',3033,6126,'Wowhead, Icy Veins'),
('s',12097,7124,'Wowhead'),('s',16016,8951,'Wowhead'),('s',16016,8953,'Wowhead'),('s',16016,8954,'Wowhead'),
('s',16016,8956,'Wowhead'),('s',16016,8957,'Wowhead'),('s',16016,8958,'Wowhead'),('s',16016,8959,'Wowhead'),
('s',16016,9016,'Wowhead'),('s',16016,9017,'Wowhead'),('s',16016,9018,'Wowhead'),('s',16016,9019,'Wowhead'),
('s',16016,9020,'Wowhead'),('s',16016,9022,'Wowhead'),('s',4722,79360,'Wowhead'),('s',6176,79362,'Wowhead'),
('s',246344,97174,'Wowhead, Icy Veins'),('s',313,248,'Icy Veins'),('s',376,5631,'Icy Veins'),('s',2077,920,'Icy Veins'),
('s',2104,474,'Icy Veins'),('s',2131,1823,'Icy Veins'),('s',2155,489,'Icy Veins'),('s',3041,1505,'Icy Veins'),
('s',3063,1823,'Icy Veins'),('s',3169,1823,'Icy Veins'),('s',4595,1818,'Icy Veins'),('s',211033,79094,'Icy Veins'),
('s',246349,91282,'Icy Veins'),
('e',247449,3505,'Wowhead, Icy Veins'),('e',259057,96125,'Wowhead, Icy Veins'),('e',252085,97287,'Wowhead'),
('e',254345,97968,'Wowhead, Icy Veins'),('e',11406,5634,'Icy Veins'),('e',11406,5637,'Icy Veins'),('e',11406,5639,'Icy Veins');

UPDATE `everlake_qgive` g SET g.`ok` = 1
WHERE EXISTS (SELECT 1 FROM `creature_template` c WHERE c.`entry` = g.`npc`)
  AND EXISTS (SELECT 1 FROM `quest_template` q WHERE q.`ID` = g.`quest`)
  AND ((g.`kind` = 's' AND NOT EXISTS (SELECT 1 FROM `creature_queststarter` s WHERE s.`id` = g.`npc` AND s.`quest` = g.`quest`))
    OR (g.`kind` = 'e' AND NOT EXISTS (SELECT 1 FROM `creature_questender` e WHERE e.`id` = g.`npc` AND e.`quest` = g.`quest`)));

INSERT INTO `creature_queststarter` (`id`, `quest`, `VerifiedBuild`)
SELECT g.`npc`, g.`quest`, 0 FROM `everlake_qgive` g WHERE g.`ok` = 1 AND g.`kind` = 's';
INSERT INTO `creature_questender` (`id`, `quest`, `VerifiedBuild`)
SELECT g.`npc`, g.`quest`, 0 FROM `everlake_qgive` g WHERE g.`ok` = 1 AND g.`kind` = 'e';
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `k2`, `k3`, `k4`, `file`, `note`)
SELECT IF(g.`kind` = 's', 'creature_queststarter', 'creature_questender'), g.`npc`, g.`quest`, 0, 0, @EVERLAKE_FILE,
       CONCAT('live ', IF(g.`kind` = 's', 'giver', 'ender'), ': ', g.`src`)
FROM `everlake_qgive` g WHERE g.`ok` = 1;
DROP TEMPORARY TABLE `everlake_qgive`;

COMMIT;


-- ===== Everlake 2026_11_28_101_world_everlake_missing_quest_objectives.sql =====
-- Quest objectives the client has on live that the realm's quests lack, so those quests finish without them.
-- 2026_11_28_101_world_everlake_missing_quest_objectives.sql: written by hand, not tried in game (2026-11-28).
--
-- Checked: every quest objective in Icy Veins' Forever quest records (6,368, from the client's QuestObjective data, with
-- their ids) against quest_objectives on the PTR, by id and by quest + type + object. 85 are missing on 80 quests: a quest
-- without them is complete as soon as it is taken (no gold paid, no reputation needed, no item or talk needed).
-- Added, 61 objectives on 58 quests, with the client's ids, types, amounts and flags:
--   Gold (37): An Earnest Proposition (16 class quests, 20 gold each), the five Librams of the Burning Steppes (30 gold),
--   Emphasis on Sacrifice and Collection of Goods (150 gold), Manna-Enriched Horse Feed (50 gold), The Ectoplasmic
--   Distiller, The Dread Citadel - Naxxramas (60 and 30 gold), The Ice Guard and The Shadow Guard, Membership Card
--   Renewal (4), More Sparklematic Action (3), Mold Rhymes With...
--   Reputation (13): Avast Ye, Scallywag and Avast Ye, Admiral! (Bloodsail Buccaneers 3000 and below -6001 with Booty
--   Bay), Mantles of the Dawn and Chromatic Mantle of the Dawn (Argent Dawn), Paragons of Power (Zandalar Tribe), The Root
--   of All Evil and The Brokering of Peace (Timbermaw Hold), The Dread Citadel - Naxxramas (Argent Dawn).
--   Talking to an NPC (3), which the core credits as the gossip opens (WorldSession::HandleGossipHelloOpcode): Ragged
--   John's Story (The True Masters 4224), Speak with Squire Rowe (Stormwind Rendezvous 6402: Rowe's script still sees the
--   quest complete and calls Windsor), Speak with Lumina Windsinger (The Debt 95034).
--   Items (8) the realm hands out or drops: Water of the Seers for Rite of Vision (given at the start), Three Kings of
--   Flame's 279415, and the Season of Discovery book quests' items (gameobject loot).
-- Gold and reputation rows use StorageIndex -1, as the realm's others. Where the realm already fills a quest's Order or
-- StorageIndex slot, the new row takes the next free one.
-- Left out: quests marked unused or NYI; objectives with no way to earn them on the realm (How Big a Threat?'s furbolg
-- camp, Meet at the Grave, Lady Prestor's advice, Kerlonian's escort, the Deadmines detonator, Rapid Escape's item, the
-- 274895 honor items for For Great Honor / Concerted Efforts, Dragonslayer's Helm and Shield); Saving Sharpbeak (the
-- realm builds it differently); quests no one gives; Blood in the Streets' type 19 objective.
-- Rows only go in while the quest exists and neither the id nor an objective of that type and object is there. Every
-- added row is recorded in everlake_import_rows. Never edit this file once it is deployed: a later fix is a new file.
-- Running it again changes nothing.

CREATE TEMPORARY TABLE IF NOT EXISTS `everlake_import_rows` (
  `tbl` varchar(64) NOT NULL COMMENT 'world table of the row',
  `k1` bigint NOT NULL COMMENT 'the row''s key, in the table''s primary key order',
  `k2` bigint NOT NULL DEFAULT '0',
  `k3` bigint NOT NULL DEFAULT '0',
  `k4` bigint NOT NULL DEFAULT '0',
  `file` varchar(200) NOT NULL COMMENT 'the update file that added the row',
  `note` varchar(255) NOT NULL DEFAULT '' COMMENT 'the sources that gave it',
  PRIMARY KEY (`tbl`, `k1`, `k2`, `k3`, `k4`),
  KEY `file` (`file`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Rows the Everlake world import added';
SET @EVERLAKE_FILE := '2026_11_28_101_world_everlake_missing_quest_objectives.sql';

START TRANSACTION;

DROP TEMPORARY TABLE IF EXISTS `everlake_qobj`;
DROP TEMPORARY TABLE IF EXISTS `everlake_qobj`;
CREATE TEMPORARY TABLE `everlake_qobj` (`id` INT UNSIGNED NOT NULL PRIMARY KEY, `quest` INT UNSIGNED NOT NULL, `type` TINYINT UNSIGNED NOT NULL,
  `ord` TINYINT UNSIGNED NOT NULL, `si` TINYINT NOT NULL, `obj` INT NOT NULL, `amount` INT NOT NULL, `flags` INT UNSIGNED NOT NULL,
  `flags2` INT UNSIGNED NOT NULL, `weight` FLOAT NOT NULL, `parent` INT UNSIGNED NOT NULL, `descr` TEXT NULL, `ok` TINYINT NOT NULL DEFAULT 0);
INSERT INTO `everlake_qobj` (`id`, `quest`, `type`, `ord`, `si`, `obj`, `amount`, `flags`, `flags2`, `weight`, `parent`, `descr`) VALUES
(480587,772,1,0,0,4823,1,36,1,0,0,NULL),
(381105,1036,6,0,-1,87,3000,32,0,0,0,NULL),
(381106,1036,7,1,-1,21,-6001,40,0,0,0,NULL),
(390878,2953,8,1,-1,0,300,32,0,0,0,NULL),
(390890,3644,8,0,-1,0,20000,32,0,0,0,NULL),
(390891,3645,8,0,-1,0,20000,32,0,0,0,NULL),
(390901,3646,8,0,-1,0,20000,32,0,0,0,NULL),
(390900,3647,8,0,-1,0,20000,32,0,0,0,NULL),
(476336,4224,0,0,0,9563,1,32,0,0,0,'Ragged John''s Story'),
(390868,4463,8,8,-1,0,300000,32,0,0,0,NULL),
(390871,4481,8,8,-1,0,300000,32,0,0,0,NULL),
(390884,4482,8,8,-1,0,300000,32,0,0,0,NULL),
(390885,4483,8,8,-1,0,300000,32,0,0,0,NULL),
(390881,4484,8,8,-1,0,300000,32,0,0,0,NULL),
(390914,4603,8,1,-1,0,300,32,0,0,0,NULL),
(390912,4604,8,1,-1,0,300,32,0,0,0,NULL),
(383676,4621,6,2,-1,87,3000,32,0,0,0,NULL),
(383677,4621,7,3,-1,21,-6001,40,0,0,0,NULL),
(381749,5504,6,1,-1,529,21000,32,0,0,0,NULL),
(390902,5514,8,1,-1,0,150000,32,0,0,0,NULL),
(381631,5517,6,1,-1,529,42000,32,0,0,0,NULL),
(381638,5521,6,1,-1,529,42000,32,0,0,0,NULL),
(476346,6402,0,0,0,17804,1,32,0,0,0,'Speak with Squire Rowe'),
(390920,7637,8,0,-1,0,1500000,32,0,0,0,NULL),
(390921,7642,8,8,-1,0,1500000,32,0,0,0,NULL),
(390922,7645,8,1,-1,0,500000,32,0,0,0,NULL),
(382925,8059,6,1,-1,270,3000,32,0,0,0,NULL),
(383147,8077,6,1,-1,270,21000,32,0,0,0,NULL),
(381714,8481,6,2,-1,576,42000,32,0,0,0,NULL),
(382071,8484,6,1,-1,576,42000,32,0,0,0,NULL),
(382143,8485,6,1,-1,576,42000,32,0,0,0,NULL),
(390867,8905,8,2,-1,0,200000,32,0,0,0,NULL),
(390869,8906,8,2,-1,0,200000,32,0,0,0,NULL),
(390873,8907,8,2,-1,0,200000,32,0,0,0,NULL),
(390875,8908,8,2,-1,0,200000,32,0,0,0,NULL),
(390893,8909,8,2,-1,0,200000,32,0,0,0,NULL),
(390872,8910,8,2,-1,0,200000,32,0,0,0,NULL),
(390879,8911,8,2,-1,0,200000,32,0,0,0,NULL),
(390876,8912,8,2,-1,0,200000,32,0,0,0,NULL),
(390889,8913,8,2,-1,0,200000,32,0,0,0,NULL),
(390896,8914,8,2,-1,0,200000,32,0,0,0,NULL),
(390894,8915,8,2,-1,0,200000,32,0,0,0,NULL),
(390888,8916,8,2,-1,0,200000,32,0,0,0,NULL),
(390886,8917,8,2,-1,0,200000,32,0,0,0,NULL),
(390895,8918,8,2,-1,0,200000,32,0,0,0,NULL),
(390917,8919,8,2,-1,0,200000,32,0,0,0,NULL),
(390918,8920,8,2,-1,0,200000,32,0,0,0,NULL),
(390915,8921,8,8,-1,0,400000,32,0,0,0,NULL),
(384644,8961,1,2,2,279415,1,32,1,0,0,NULL),
(390887,9121,8,7,-1,0,600000,32,0,0,0,NULL),
(382874,9122,6,2,-1,529,21000,32,0,0,0,NULL),
(390897,9122,8,3,-1,0,300000,32,0,0,0,NULL),
(390924,9211,8,1,-1,0,300000,32,0,0,0,NULL),
(390923,9213,8,1,-1,0,300000,32,0,0,0,NULL),
(443984,78146,1,0,0,209848,1,32,0,0,0,NULL),
(443986,78148,1,0,0,209850,1,32,0,0,0,NULL),
(446383,79535,1,0,1,213165,1,32,0,0,0,NULL),
(449022,81947,1,0,0,220345,1,32,0,0,0,NULL),
(449033,81952,1,0,0,220348,1,32,0,0,0,NULL),
(449035,81953,1,0,0,220349,1,32,0,0,0,NULL),
(469647,95034,0,1,3,259620,1,32,0,0,0,'Speak with Lumina Windsinger');

UPDATE `everlake_qobj` x SET x.`ok` = 1
WHERE EXISTS (SELECT 1 FROM `quest_template` q WHERE q.`ID` = x.`quest`)
  AND NOT EXISTS (SELECT 1 FROM `quest_objectives` o WHERE o.`ID` = x.`id`)
  AND NOT EXISTS (SELECT 1 FROM `quest_objectives` o WHERE o.`QuestID` = x.`quest` AND o.`Type` = x.`type` AND o.`ObjectID` = x.`obj`)
  AND NOT EXISTS (SELECT 1 FROM `quest_objectives` o WHERE o.`QuestID` = x.`quest` AND (o.`Order` = x.`ord` OR (x.`si` >= 0 AND o.`StorageIndex` = x.`si`)));

INSERT INTO `quest_objectives` (`ID`, `QuestID`, `Type`, `Order`, `StorageIndex`, `ObjectID`, `Amount`, `ConditionalAmount`, `Flags`, `Flags2`,
    `ProgressBarWeight`, `ParentObjectiveID`, `Visible`, `Description`, `VerifiedBuild`)
SELECT x.`id`, x.`quest`, x.`type`, x.`ord`, x.`si`, x.`obj`, x.`amount`, 0, x.`flags`, x.`flags2`, x.`weight`, x.`parent`, 1, x.`descr`, 0
FROM `everlake_qobj` x WHERE x.`ok` = 1;
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `k2`, `k3`, `k4`, `file`, `note`)
SELECT 'quest_objectives', x.`id`, 0, 0, 0, @EVERLAKE_FILE, CONCAT('quest ', x.`quest`, ' type ', x.`type`, ' object ', x.`obj`, ' x', x.`amount`, ' (client data via Icy Veins)')
FROM `everlake_qobj` x WHERE x.`ok` = 1;
DROP TEMPORARY TABLE `everlake_qobj`;

COMMIT;


-- ===== Everlake 2026_11_28_102_world_everlake_missing_mob_spells.sql =====
-- Spawned creatures that cast spells on live but have no AI on the realm, so they only melee.
-- 2026_11_28_102_world_everlake_missing_mob_spells.sql: written by hand, not tried in game (2026-11-28).
--
-- A creature with no AIName and no ScriptName gets AggressorAI (CreatureAISelector), which only attacks in melee.
-- Checked: every spawned creature (9,706) against Wowhead Forever's abilities tab: 1,231 cast on live but have no AI.
-- Left out of their lists: the Dazed spells the core applies itself (1604, 5101, 13496, 15571), pet skills a hunter
-- learns by taming (classic_pet_tame_spell), two Forever townsfolk ids on hundreds of NPCs (1229741, 1229451), and every
-- id over 1,000,000. What is left is cast by other creatures' SmartAI on the realm; each spell gets the realm's most used
-- row for it (event, timers, chance, flags, target), when at least two creatures use that row and it needs no phase or
-- link. Critters and companion pets are left out, and creatures with more than four spells (Grimtooth, Donal Osgood, the
-- Alterac Valley Seasoned Warrior and Champion Sentinel, the Booty Bay Elite: Wowhead folds several creatures' casts into
-- one page there).
-- Here: 229 creatures, 317 rows. Most: Shoot (22 riflemen and archers), Strike (17), Poison (11), Enrage at 30% (10),
-- Shadow Bolt (10), Sneak on spawn (9), Lightning Bolt, Thrash, Frost Armor, Shield Bash on a caster. Many are Forever's own
-- creatures (Hyjal's bears and stags, the Wormwing harpies, Legashi demons, Shadowvale, Blackthorne, Razormane).
-- Rows only go in for a creature that still has no AIName, no ScriptName and no SmartAI rows of its own; a spell already
-- among its template auras is left out. The creature's AIName becomes SmartAI. Every added row and every changed
-- creature is recorded in everlake_import_rows. Never edit this file once it is deployed: a later fix is a new file.
-- Running it again changes nothing.

CREATE TEMPORARY TABLE IF NOT EXISTS `everlake_import_rows` (
  `tbl` varchar(64) NOT NULL COMMENT 'world table of the row',
  `k1` bigint NOT NULL COMMENT 'the row''s key, in the table''s primary key order',
  `k2` bigint NOT NULL DEFAULT '0',
  `k3` bigint NOT NULL DEFAULT '0',
  `k4` bigint NOT NULL DEFAULT '0',
  `file` varchar(200) NOT NULL COMMENT 'the update file that added the row',
  `note` varchar(255) NOT NULL DEFAULT '' COMMENT 'the sources that gave it',
  PRIMARY KEY (`tbl`, `k1`, `k2`, `k3`, `k4`),
  KEY `file` (`file`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Rows the Everlake world import added';
SET @EVERLAKE_FILE := '2026_11_28_102_world_everlake_missing_mob_spells.sql';

START TRANSACTION;

-- entry, row id, event type, phase mask, chance, event flags, event params 1-5, spell, cast flags, triggered flags,
-- target type, target params 1-3 (copied from the realm's most used SmartAI row for that spell)
DROP TEMPORARY TABLE IF EXISTS `everlake_msp`;
DROP TEMPORARY TABLE IF EXISTS `everlake_msp`;
CREATE TEMPORARY TABLE `everlake_msp` (`entry` INT UNSIGNED NOT NULL, `rid` SMALLINT UNSIGNED NOT NULL, `ev` TINYINT UNSIGNED NOT NULL,
  `phase` SMALLINT UNSIGNED NOT NULL, `chance` TINYINT UNSIGNED NOT NULL, `eflags` SMALLINT UNSIGNED NOT NULL, `e1` INT UNSIGNED NOT NULL,
  `e2` INT UNSIGNED NOT NULL, `e3` INT UNSIGNED NOT NULL, `e4` INT UNSIGNED NOT NULL, `e5` INT UNSIGNED NOT NULL, `spell` INT UNSIGNED NOT NULL,
  `a2` INT UNSIGNED NOT NULL, `a3` INT UNSIGNED NOT NULL, `tt` TINYINT UNSIGNED NOT NULL, `t1` INT UNSIGNED NOT NULL, `t2` INT UNSIGNED NOT NULL,
  `t3` INT UNSIGNED NOT NULL, `ok` TINYINT NOT NULL DEFAULT 0, PRIMARY KEY (`entry`, `rid`));
INSERT INTO `everlake_msp` (`entry`, `rid`, `ev`, `phase`, `chance`, `eflags`, `e1`, `e2`, `e3`, `e4`, `e5`, `spell`, `a2`, `a3`, `tt`, `t1`, `t2`, `t3`) VALUES
(826,0,0,0,100,0,5000,10000,10000,15000,0,15496,0,0,2,0,0,0),
(1713,0,63,0,100,1,0,0,0,0,0,22766,1,0,1,0,0,0),
(2156,0,0,0,100,0,5000,11000,13000,16000,0,5810,0,0,1,0,0,0),
(2522,0,63,0,100,1,0,0,0,0,0,22766,1,0,1,0,0,0),
(2658,0,9,0,100,0,0,5,15000,19000,0,3147,0,0,2,0,0,0),
(3083,0,0,0,100,0,8000,10000,14000,18000,0,6253,0,0,2,0,0,0),
(3571,0,0,0,60,0,2000,2000,2000,2000,0,11976,0,0,2,0,0,0),
(3806,0,0,0,100,0,7000,14000,120000,125000,0,744,0,0,2,0,0,0),
(5224,0,0,0,100,0,7000,14000,120000,125000,0,744,0,0,2,0,0,0),
(6136,0,0,0,100,0,4000,11000,7000,15000,0,8139,32,0,5,0,0,0),
(7410,0,0,0,100,0,5000,5000,5000,5000,0,13736,0,0,1,0,0,0),
(7975,0,0,0,100,0,8000,10000,14000,18000,0,6253,0,0,2,0,0,0),
(7975,1,0,0,60,0,2000,2000,2000,2000,0,11976,0,0,2,0,0,0),
(8055,0,0,0,100,0,0,0,2000,4000,0,6660,64,0,2,0,0,0),
(8206,0,0,0,100,0,8000,8000,14000,19000,0,5568,0,0,1,0,0,0),
(9680,0,0,0,100,0,8000,10000,14000,18000,0,6253,0,0,2,0,0,0),
(11723,0,63,0,100,1,0,0,0,0,0,22766,1,0,1,0,0,0),
(12125,0,0,0,100,0,8000,12000,15000,20000,0,3391,0,0,1,0,0,0),
(12125,1,25,0,100,0,0,0,0,0,0,3417,0,0,1,0,0,0),
(14457,0,0,0,100,0,6000,10000,10000,12000,0,14907,0,0,2,0,0,0),
(14457,1,0,0,100,0,8000,12000,13000,16000,0,22746,0,0,1,0,0,0),
(14462,0,0,0,100,0,10900,28200,12100,22900,0,11428,0,0,2,0,0,0),
(14464,0,0,0,100,0,8000,8000,14000,19000,0,5568,0,0,1,0,0,0),
(15067,0,63,0,100,1,0,0,0,0,0,22766,1,0,1,0,0,0),
(16112,0,0,0,60,0,2000,2000,2000,2000,0,11976,0,0,2,0,0,0),
(185333,0,0,0,100,0,8000,12000,16000,20000,0,1776,2,0,2,0,0,0),
(205153,0,0,0,100,0,3000,5000,7000,11000,0,16583,0,0,2,0,0,0),
(209797,0,9,0,100,0,0,5,15000,19000,0,3147,0,0,2,0,0,0),
(209797,1,0,0,100,0,4000,4000,20000,20000,0,3604,0,0,2,0,0,0),
(211965,0,9,0,100,0,0,5,15000,21000,0,5708,0,0,2,0,0,0),
(213795,0,9,0,100,0,0,5,15000,19000,0,3147,0,0,2,0,0,0),
(214456,0,2,0,100,1,0,30,0,0,0,3019,0,0,1,0,0,0),
(214456,1,0,0,100,0,0,0,2000,2000,0,9613,64,0,2,0,0,0),
(215655,0,0,0,100,0,2000,12000,36000,46000,0,6713,0,0,2,0,0,0),
(218032,0,2,0,100,1,0,30,0,0,0,3019,0,0,1,0,0,0),
(218908,0,0,0,100,0,7000,14000,120000,125000,0,744,0,0,2,0,0,0),
(218908,1,0,0,100,0,3000,5000,7000,11000,0,7159,0,0,2,0,0,0),
(221928,0,0,0,100,0,2000,4000,10000,14000,0,13445,0,0,2,0,0,0),
(221933,0,0,0,100,0,4000,4000,20000,20000,0,3604,0,0,2,0,0,0),
(221933,1,0,0,100,0,8000,8000,20000,20000,0,13443,0,0,2,0,0,0),
(221933,2,9,0,100,0,0,5,6000,9000,0,13584,0,0,2,0,0,0),
(221935,0,0,0,100,0,6000,6000,18000,23000,0,11922,0,0,2,0,0,0),
(222233,0,0,0,100,0,0,0,2000,2000,0,9532,64,0,2,0,0,0),
(222286,0,0,0,100,0,0,0,2000,2000,0,9739,64,0,2,0,0,0),
(222286,1,0,0,100,0,7000,11000,15000,18000,0,15798,0,0,5,0,0,0),
(222286,2,74,0,100,0,0,40,35000,45000,40,16561,0,0,7,0,0,0),
(222530,0,0,0,100,0,1000,1000,240000,240000,0,7366,0,0,1,0,0,0),
(230319,0,0,0,100,0,0,0,2000,2000,0,15228,64,0,2,0,0,0),
(235892,0,2,0,100,1,0,30,0,0,0,8599,0,0,1,0,0,0),
(235892,1,0,0,100,0,0,0,21000,25000,0,11639,0,0,5,0,0,0),
(235906,0,4,0,100,1,0,0,0,0,0,6535,0,0,2,0,0,0),
(235906,1,2,0,100,0,10,90,7500,20100,0,11986,0,0,1,0,0,0),
(236028,0,0,0,100,0,7000,14000,120000,125000,0,744,0,0,2,0,0,0),
(236573,0,9,0,100,0,0,5,6000,9000,0,13584,0,0,2,0,0,0),
(236867,0,0,0,100,0,0,0,2000,2000,0,9613,64,0,2,0,0,0),
(236867,1,1,0,100,1,1000,1000,0,0,0,11939,0,0,1,0,0,0),
(236867,2,2,0,100,0,0,50,14000,18000,0,17173,0,0,2,0,0,0),
(236874,0,0,0,100,0,1000,11000,14000,36000,0,11977,0,0,2,0,0,0),
(236876,0,63,0,100,1,0,0,0,0,0,22766,1,0,1,0,0,0),
(239831,0,9,0,100,0,0,8,11000,15000,0,8281,0,0,1,0,0,0),
(239939,0,0,0,100,0,0,0,2000,2000,0,9672,64,0,2,0,0,0),
(239939,1,9,0,100,0,0,5,120000,120000,0,11831,0,0,2,0,0,0),
(239939,2,1,0,100,0,1000,1000,1800000,1800000,0,12544,1,0,1,0,0,0),
(239971,0,0,0,100,0,8000,12000,15000,20000,0,3391,0,0,1,0,0,0),
(244425,0,2,0,100,0,10,90,7500,20100,0,11986,0,0,1,0,0,0),
(244525,0,9,0,100,0,0,5,7000,10000,0,3242,0,0,2,0,0,0),
(244525,1,2,0,100,1,0,30,0,0,0,8599,0,0,1,0,0,0),
(244530,0,9,0,100,0,0,5,7000,10000,0,3242,0,0,2,0,0,0),
(244530,1,2,0,100,1,0,30,0,0,0,8599,0,0,1,0,0,0),
(246805,0,0,0,100,0,0,0,2000,2000,0,20793,64,0,2,0,0,0),
(247006,0,0,0,100,0,3000,8000,17000,20000,0,11981,0,0,2,0,0,0),
(247013,0,0,0,100,0,4000,9000,18000,34000,0,6533,0,0,2,0,0,0),
(247013,1,0,0,100,0,0,0,2000,4000,0,6660,64,0,2,0,0,0),
(247015,0,0,0,100,0,4000,4000,14000,14000,0,15548,0,0,1,0,0,0),
(247015,1,0,0,95,0,1000,1000,4000,4000,0,15754,0,0,2,0,0,0),
(247264,0,1,0,100,0,1000,1000,1800000,1800000,0,12544,1,0,1,0,0,0),
(247470,0,0,0,100,0,4000,4000,20000,20000,0,3604,0,0,2,0,0,0),
(247972,0,0,0,100,0,4000,8000,3000,10000,0,11427,0,0,2,0,0,0),
(247972,1,0,0,100,0,10000,10000,60000,63000,0,16099,0,0,2,0,0,0),
(248042,0,2,0,100,1,0,30,0,0,0,8599,0,0,1,0,0,0),
(248395,0,0,0,100,0,8000,8000,20000,20000,0,6607,0,0,2,0,0,0),
(249052,0,0,0,100,0,6000,6000,18000,23000,0,11922,0,0,2,0,0,0),
(249053,0,9,0,100,0,0,10,13000,16000,0,3589,0,0,2,0,0,0),
(249220,0,9,0,100,0,0,10,13000,16000,0,3589,0,0,2,0,0,0),
(249220,1,0,0,100,0,4000,4000,6000,6000,0,30285,0,0,2,0,0,0),
(249221,0,0,0,100,0,10000,14000,18000,25000,0,6728,0,0,6,0,0,0),
(249221,1,0,0,100,0,0,0,2000,2000,0,9532,64,0,2,0,0,0),
(249222,0,0,0,100,0,3000,5000,7000,11000,0,7159,0,0,2,0,0,0),
(249225,0,0,0,100,0,8000,12000,15000,20000,0,3391,0,0,1,0,0,0),
(249229,0,0,0,100,0,5000,8000,9000,13000,0,13737,0,0,2,0,0,0),
(249229,1,0,0,95,0,1000,1000,4000,4000,0,15754,0,0,2,0,0,0),
(249234,0,0,0,100,0,4000,7000,9000,12000,0,10966,0,0,2,0,0,0),
(249237,0,0,0,100,0,2000,4000,10000,14000,0,13445,0,0,2,0,0,0),
(249247,0,0,0,100,0,0,0,30000,30000,0,7160,0,0,2,0,0,0),
(249247,1,0,0,100,0,4000,6000,7000,9000,0,12057,0,0,2,0,0,0),
(249490,0,0,0,100,0,8000,8000,20000,20000,0,13443,0,0,2,0,0,0),
(249491,0,4,0,100,1,0,0,0,0,0,6535,0,0,2,0,0,0),
(249491,1,9,0,100,0,0,20,8000,12000,0,12553,0,0,2,0,0,0),
(249493,0,0,0,100,0,8000,12000,15000,20000,0,3391,0,0,1,0,0,0),
(249493,1,63,0,100,1,0,0,0,0,0,22766,1,0,1,0,0,0),
(249551,0,0,0,60,0,2000,2000,2000,2000,0,11976,0,0,2,0,0,0),
(249974,0,0,0,100,0,4000,4000,6000,6000,0,30285,0,0,2,0,0,0),
(250936,0,9,0,100,0,0,5,7000,10000,0,3242,0,0,2,0,0,0),
(250936,1,0,0,100,0,15000,18000,18000,21000,0,19134,0,0,5,0,0,0),
(252063,0,4,0,100,1,0,0,0,0,0,9128,0,0,1,0,0,0),
(252063,1,0,0,100,0,4000,6000,7000,9000,0,12057,0,0,2,0,0,0),
(252096,0,4,0,100,1,0,0,0,0,0,6535,0,0,2,0,0,0),
(252096,1,2,0,100,0,10,90,7500,20100,0,11986,0,0,1,0,0,0),
(252457,0,0,0,100,0,5000,8000,9000,13000,0,13737,0,0,2,0,0,0),
(253272,0,0,0,100,0,0,0,2000,2000,0,20298,64,0,2,0,0,0),
(253274,0,0,0,100,0,0,0,2000,2000,0,20298,64,0,2,0,0,0),
(253394,0,0,0,100,0,4000,8000,3000,10000,0,11427,0,0,2,0,0,0),
(253394,1,0,0,100,0,2000,4000,10000,14000,0,13445,0,0,2,0,0,0),
(253524,0,0,0,100,0,0,0,2000,4000,0,6660,64,0,2,0,0,0),
(253524,1,9,0,100,0,5,30,8000,11000,0,14443,0,0,2,0,0,0),
(253525,0,0,0,100,0,0,0,2000,2000,0,9739,64,0,2,0,0,0),
(253525,1,0,0,100,0,6000,6000,18000,23000,0,11922,0,0,2,0,0,0),
(253526,0,0,0,100,0,4000,4000,14000,14000,0,15548,0,0,1,0,0,0),
(254283,0,0,0,100,0,0,0,2000,4000,0,6660,64,0,2,0,0,0),
(254284,0,0,0,100,0,1000,1000,240000,240000,0,7366,0,0,1,0,0,0),
(254567,0,0,0,100,0,6000,6000,18000,23000,0,11922,0,0,2,0,0,0),
(255003,0,0,0,100,0,0,0,2000,2000,0,9613,64,0,2,0,0,0),
(255003,1,1,0,100,1,1000,1000,0,0,0,12746,0,0,1,0,0,0),
(255174,0,9,0,100,0,0,10,13000,16000,0,3589,0,0,2,0,0,0),
(255174,1,9,0,100,0,0,5,15000,21000,0,5708,0,0,2,0,0,0),
(255207,0,0,0,100,0,4000,4000,20000,20000,0,3604,0,0,2,0,0,0),
(255560,0,0,0,100,0,1000,11000,14000,36000,0,11977,0,0,2,0,0,0),
(255560,1,0,0,100,0,3000,6000,12000,15000,0,15284,0,0,2,0,0,0),
(255685,0,63,0,100,1,0,0,0,0,0,22766,1,0,1,0,0,0),
(255691,0,0,0,100,0,0,0,2000,2000,0,9672,64,0,2,0,0,0),
(255759,0,0,0,100,0,2000,4000,14000,18000,0,9080,0,0,2,0,0,0),
(255759,1,0,0,100,0,4000,4000,14000,14000,0,15548,0,0,1,0,0,0),
(255769,0,63,0,100,1,0,0,0,0,0,7165,0,0,1,0,0,0),
(255770,0,0,0,100,0,0,0,2000,2000,0,20802,64,0,2,0,0,0),
(255771,0,63,0,100,1,0,0,0,0,0,22766,1,0,1,0,0,0),
(255772,0,0,0,100,0,0,0,2000,4000,0,6660,64,0,2,0,0,0),
(255772,1,9,0,100,0,0,20,9000,11000,0,12024,0,0,2,0,0,0),
(255829,0,4,0,100,1,0,0,0,0,0,9128,0,0,1,0,0,0),
(255829,1,0,0,100,0,12000,15000,40000,58000,0,21049,0,0,1,0,0,0),
(255849,0,0,0,100,0,0,0,2000,2000,0,20298,64,0,2,0,0,0),
(255850,0,63,0,100,1,0,0,0,0,0,7165,0,0,1,0,0,0),
(255850,1,9,0,100,0,0,5,7000,10000,0,25710,0,0,2,0,0,0),
(255851,0,4,0,100,1,0,0,0,0,0,6268,0,0,1,0,0,0),
(255898,0,0,0,100,0,0,0,2000,2000,0,9532,64,0,2,0,0,0),
(255898,1,2,0,100,0,10,90,7500,20100,0,11986,0,0,1,0,0,0),
(255899,0,0,0,100,0,5000,5000,8000,8000,0,15503,0,0,1,0,0,0),
(256383,0,0,0,60,0,2000,2000,2000,2000,0,11976,0,0,2,0,0,0),
(256410,0,0,0,100,0,1000,11000,14000,36000,0,11977,0,0,2,0,0,0),
(256629,0,2,0,100,0,10,90,7500,20100,0,11986,0,0,1,0,0,0),
(256646,0,2,0,100,0,10,90,7500,20100,0,11986,0,0,1,0,0,0),
(256650,0,2,0,100,0,10,90,7500,20100,0,11986,0,0,1,0,0,0),
(256749,0,2,0,100,1,0,30,0,0,0,8599,0,0,1,0,0,0),
(256797,0,0,0,100,0,0,0,2000,2000,0,9613,64,0,2,0,0,0),
(256799,0,0,0,100,0,5000,8000,9000,13000,0,16856,0,0,2,0,0,0),
(256799,1,0,0,100,0,9000,15000,14000,18000,0,23600,0,0,1,0,0,0),
(256840,0,0,0,100,0,0,0,2000,4000,0,6660,64,0,2,0,0,0),
(256840,1,9,0,100,0,0,5,7000,10000,0,25710,0,0,2,0,0,0),
(256899,0,0,0,100,0,0,0,2000,2000,0,9613,64,0,2,0,0,0),
(256899,1,0,0,60,0,2000,2000,2000,2000,0,11976,0,0,2,0,0,0),
(256952,0,9,0,100,0,0,20,9000,11000,0,12024,0,0,2,0,0,0),
(256952,1,0,0,100,0,9000,15000,14000,18000,0,23600,0,0,1,0,0,0),
(257034,0,0,0,100,0,0,0,2000,2000,0,9613,64,0,2,0,0,0),
(257055,0,0,0,100,0,12000,15000,40000,58000,0,21049,0,0,1,0,0,0),
(257057,0,0,0,100,0,12000,15000,40000,58000,0,21049,0,0,1,0,0,0),
(257058,0,63,0,100,1,0,0,0,0,0,7165,0,0,1,0,0,0),
(257059,0,0,0,100,0,12000,15000,40000,58000,0,21049,0,0,1,0,0,0),
(257079,0,0,0,100,0,9000,12000,21000,26000,0,12054,0,0,2,0,0,0),
(257079,1,0,0,100,0,2000,4000,7000,11000,0,12169,1,0,1,0,0,0),
(257080,0,0,0,100,0,2000,4000,7000,11000,0,12169,1,0,1,0,0,0),
(257080,1,9,0,100,0,0,5,7000,10000,0,25710,0,0,2,0,0,0),
(257808,0,0,0,100,0,4000,10000,10000,16000,0,15663,0,0,2,0,0,0),
(257861,0,0,0,60,0,2000,2000,2000,2000,0,11976,0,0,2,0,0,0),
(257861,1,0,0,100,0,1000,11000,14000,36000,0,11977,0,0,2,0,0,0),
(257901,0,0,0,60,0,2000,2000,2000,2000,0,11976,0,0,2,0,0,0),
(257910,0,0,0,100,0,0,0,2000,4000,0,6660,64,0,2,0,0,0),
(257910,1,9,0,100,0,5,30,8000,13000,0,17174,0,0,2,0,0,0),
(258032,0,0,0,100,0,20000,20000,30000,30000,0,15128,0,0,2,0,0,0),
(258043,0,0,0,100,0,4000,10000,10000,16000,0,15663,0,0,2,0,0,0),
(258048,0,4,0,100,1,0,0,0,0,0,9128,0,0,1,0,0,0),
(258048,1,0,0,100,0,12000,15000,40000,58000,0,21049,0,0,1,0,0,0),
(258573,0,0,0,100,0,0,0,2000,2000,0,9532,64,0,2,0,0,0),
(258574,0,0,0,100,0,2000,4000,14000,18000,0,9080,0,0,2,0,0,0),
(259052,0,0,0,100,0,0,0,2000,4000,0,6660,64,0,2,0,0,0),
(259052,1,9,0,100,0,0,20,9000,11000,0,12024,0,0,2,0,0,0),
(259056,0,0,0,60,0,2000,2000,2000,2000,0,11976,0,0,2,0,0,0),
(259056,1,0,0,100,0,9000,12000,12000,18000,0,13730,0,0,1,0,0,0),
(259057,0,4,0,100,1,0,0,0,0,0,22120,0,0,2,0,0,0),
(259258,0,0,0,60,0,2000,2000,2000,2000,0,11976,0,0,2,0,0,0),
(259388,0,9,0,100,0,0,5,7000,10000,0,3242,0,0,2,0,0,0),
(259801,0,2,0,100,1,0,30,0,0,0,8599,0,0,1,0,0,0),
(259874,0,4,0,100,1,0,0,0,0,0,9128,0,0,1,0,0,0),
(259874,1,0,0,100,0,4000,6000,7000,9000,0,12057,0,0,2,0,0,0),
(259875,0,4,0,100,1,0,0,0,0,0,9128,0,0,1,0,0,0),
(259875,1,0,0,100,0,4000,6000,7000,9000,0,12057,0,0,2,0,0,0),
(259876,0,4,0,100,1,0,0,0,0,0,9128,0,0,1,0,0,0),
(259876,1,0,0,100,0,4000,6000,7000,9000,0,12057,0,0,2,0,0,0),
(260047,0,0,0,100,0,0,0,2000,4000,0,6660,64,0,2,0,0,0),
(260048,0,0,0,100,0,0,0,2000,4000,0,6660,64,0,2,0,0,0),
(260048,1,9,0,100,0,0,5,7000,10000,0,25710,0,0,2,0,0,0),
(260051,0,0,0,100,0,0,0,2000,4000,0,6660,64,0,2,0,0,0),
(260052,0,0,0,100,0,0,0,2000,4000,0,6660,64,0,2,0,0,0),
(260060,0,0,0,100,0,0,0,2000,4000,0,6660,64,0,2,0,0,0),
(260060,1,9,0,100,0,0,5,7000,10000,0,25710,0,0,2,0,0,0),
(260061,0,0,0,100,0,0,0,2000,4000,0,6660,64,0,2,0,0,0),
(260061,1,9,0,100,0,0,5,7000,10000,0,25710,0,0,2,0,0,0),
(260062,0,0,0,100,0,0,0,2000,4000,0,6660,64,0,2,0,0,0),
(260066,0,0,0,100,0,0,0,2000,4000,0,6660,64,0,2,0,0,0),
(260066,1,9,0,100,0,0,5,7000,10000,0,25710,0,0,2,0,0,0),
(260067,0,0,0,100,0,0,0,2000,4000,0,6660,64,0,2,0,0,0),
(260067,1,9,0,100,0,0,5,7000,10000,0,25710,0,0,2,0,0,0),
(260068,0,0,0,100,0,0,0,2000,4000,0,6660,64,0,2,0,0,0),
(260102,0,9,0,100,0,0,20,9000,11000,0,12024,0,0,2,0,0,0),
(260211,0,0,0,100,0,0,0,2000,4000,0,6660,64,0,2,0,0,0),
(260244,0,0,0,100,0,8000,12000,15000,20000,0,3391,0,0,1,0,0,0),
(260383,0,0,0,60,0,2000,2000,2000,2000,0,11976,0,0,2,0,0,0),
(260383,1,0,0,100,0,5000,10000,10000,15000,0,15496,0,0,2,0,0,0),
(260422,0,0,0,100,0,0,0,2000,2000,0,9613,64,0,2,0,0,0),
(260440,0,0,0,100,0,0,0,2000,2000,0,20825,64,0,2,0,0,0),
(260443,0,0,0,100,0,0,0,2000,2000,0,20825,64,0,2,0,0,0),
(260444,0,0,0,100,0,0,0,2000,2000,0,20825,64,0,2,0,0,0),
(260804,0,0,0,100,0,7000,14000,120000,125000,0,744,0,0,2,0,0,0),
(260818,0,0,0,100,0,0,0,2000,2000,0,20825,64,0,2,0,0,0),
(260826,0,0,0,100,0,3000,5000,7000,11000,0,7159,0,0,2,0,0,0),
(260973,0,0,0,100,0,10900,28200,12100,22900,0,11428,0,0,2,0,0,0),
(260996,0,0,0,100,0,0,0,2000,2000,0,9613,64,0,2,0,0,0),
(260996,1,2,0,100,0,0,50,14000,18000,0,17173,0,0,2,0,0,0),
(261497,0,0,0,100,0,0,0,2000,2000,0,19816,64,0,2,0,0,0),
(261710,0,0,0,100,0,5000,5000,8000,14000,0,14102,0,0,2,0,0,0),
(262037,0,9,0,100,0,0,5,7000,10000,0,3242,0,0,2,0,0,0),
(262119,0,0,0,100,0,4000,6000,7000,9000,0,12057,0,0,2,0,0,0),
(262119,1,0,0,100,0,9000,12000,12000,18000,0,13730,0,0,1,0,0,0),
(262169,0,0,0,100,0,0,0,2000,2000,0,9613,64,0,2,0,0,0),
(262473,0,0,0,100,0,0,0,2000,2000,0,9053,64,0,2,0,0,0),
(262504,0,0,0,60,0,2000,2000,2000,2000,0,11976,0,0,2,0,0,0),
(262838,0,0,0,100,0,1000,1000,240000,240000,0,7366,0,0,1,0,0,0),
(263071,0,2,0,100,1,0,30,0,0,0,8599,0,0,1,0,0,0),
(263071,1,0,0,100,0,2000,4000,14000,18000,0,9080,0,0,2,0,0,0),
(263315,0,9,0,100,0,0,5,15000,19000,0,3147,0,0,2,0,0,0),
(263315,1,9,0,100,0,0,5,45000,45000,0,6016,0,0,2,0,0,0),
(263380,0,0,0,100,0,4000,4000,20000,20000,0,3604,0,0,2,0,0,0),
(263380,1,0,0,100,0,2000,4000,10000,14000,0,13445,0,0,2,0,0,0),
(264082,0,0,0,100,0,7000,14000,120000,125000,0,744,0,0,2,0,0,0),
(264333,0,0,0,100,0,6000,6000,18000,23000,0,11922,0,0,2,0,0,0),
(264508,0,0,0,100,0,0,0,2000,2000,0,9739,64,0,2,0,0,0),
(264570,0,0,0,100,0,0,0,2000,2000,0,9739,64,0,2,0,0,0),
(265026,0,0,0,100,0,0,0,2000,2000,0,9672,64,0,2,0,0,0),
(266216,0,0,0,100,0,7000,14000,120000,125000,0,744,0,0,2,0,0,0),
(266357,0,0,0,100,0,7000,14000,120000,125000,0,744,0,0,2,0,0,0),
(266357,1,0,0,100,0,2000,12000,36000,46000,0,6713,0,0,2,0,0,0),
(266357,2,0,0,100,0,3000,5000,7000,11000,0,7159,0,0,2,0,0,0),
(266508,0,0,0,100,0,2000,5000,12000,15000,0,3248,0,0,1,0,0,0),
(267007,0,13,0,100,0,0,0,0,0,0,11972,0,0,2,0,0,0),
(267121,0,0,0,100,0,5000,9000,8000,13000,0,5532,0,0,2,0,0,0),
(267182,0,0,0,100,0,0,0,2000,2000,0,9739,64,0,2,0,0,0),
(267439,0,0,0,100,0,4000,6000,7000,9000,0,19643,0,0,2,0,0,0),
(268623,0,0,0,80,0,32000,32000,15000,15000,0,8078,0,0,2,0,0,0),
(268623,1,0,0,100,0,1000,11000,14000,36000,0,11977,0,0,2,0,0,0),
(268623,2,0,0,100,0,3000,6000,12000,15000,0,15284,0,0,2,0,0,0),
(268623,3,4,0,100,1,0,0,0,0,0,22120,0,0,2,0,0,0),
(269213,0,0,0,100,0,5000,9000,9000,11000,0,15584,1,0,2,0,0,0),
(269254,0,0,0,100,0,8000,8000,20000,20000,0,13443,0,0,2,0,0,0),
(269275,0,0,0,100,0,5000,9000,16000,24000,0,15971,0,0,1,0,0,0),
(269276,0,0,0,100,0,5000,9000,16000,24000,0,15971,0,0,1,0,0,0),
(269454,0,13,0,100,0,0,0,0,0,0,11972,0,0,2,0,0,0),
(269756,0,0,0,100,0,4000,4000,14000,14000,0,15548,0,0,1,0,0,0),
(270094,0,0,0,100,0,4000,9000,6000,11000,0,5401,0,0,2,0,0,0),
(270294,0,0,0,50,0,0,0,3000,6000,0,15043,0,0,2,0,0,0),
(270667,0,74,0,100,0,0,20,14000,19000,0,8362,0,0,9,0,0,30),
(270667,1,0,0,100,0,0,0,2000,2000,0,9734,64,0,2,0,0,0),
(270772,0,0,0,100,0,0,0,2000,2000,0,9613,64,0,2,0,0,0),
(270772,1,0,0,100,0,7000,9000,55000,65000,0,15786,0,0,1,0,0,0),
(270892,0,0,0,100,0,5000,11000,13000,16000,0,5810,0,0,1,0,0,0),
(271007,0,1,0,100,0,1000,1000,1800000,1800000,0,12544,1,0,1,0,0,0),
(271336,0,0,0,100,0,8000,8000,20000,20000,0,6607,0,0,2,0,0,0),
(271338,0,0,0,100,0,0,0,2000,2000,0,20815,64,0,2,0,0,0),
(271346,0,0,0,100,0,7000,14000,120000,125000,0,744,0,0,2,0,0,0),
(271346,1,0,0,100,0,0,2000,2000,3000,0,14873,0,0,2,0,0,0),
(271346,2,63,0,100,1,0,0,0,0,0,22766,1,0,1,0,0,0),
(271348,0,1,0,100,1,1000,1000,0,0,0,8722,0,0,1,0,0,0),
(271348,1,0,0,100,0,0,0,2000,2000,0,20807,64,0,2,0,0,0),
(271351,0,0,0,100,0,4000,9000,18000,34000,0,6533,0,0,2,0,0,0),
(271351,1,2,0,100,1,0,30,0,0,0,8599,0,0,1,0,0,0),
(271351,2,0,0,100,0,1000,11000,14000,36000,0,11977,0,0,2,0,0,0),
(271351,3,9,0,100,0,0,5,7000,10000,0,25710,0,0,2,0,0,0),
(271373,0,0,0,100,0,2000,4000,14000,18000,0,9080,0,0,2,0,0,0),
(271373,1,0,0,100,0,4000,6000,7000,9000,0,15580,0,0,2,0,0,0),
(271458,0,1,0,100,0,1000,1000,1800000,1800000,0,12544,1,0,1,0,0,0),
(271458,1,0,0,100,0,5000,10000,5000,10000,0,12737,0,0,2,0,0,0),
(271460,0,0,0,100,0,8000,8000,14000,19000,0,5568,0,0,1,0,0,0),
(271460,1,2,0,100,1,0,30,0,0,0,8269,0,0,1,0,0,0),
(271460,2,0,0,100,0,3000,8000,9000,13000,0,12612,0,0,2,0,0,0),
(271462,0,23,0,100,0,18968,0,15000,30000,0,18968,1,0,1,0,0,0),
(271530,0,0,0,100,0,1000,7000,10000,20000,0,3131,0,0,2,0,0,0),
(272260,0,0,0,100,0,7000,14000,120000,125000,0,744,0,0,2,0,0,0),
(272273,0,0,0,100,0,0,0,2000,4000,0,6660,64,0,2,0,0,0),
(272315,0,0,0,100,0,4000,4000,20000,20000,0,3604,0,0,2,0,0,0),
(274781,0,0,0,80,0,32000,32000,15000,15000,0,8078,0,0,2,0,0,0),
(274781,1,13,0,100,0,0,0,0,0,0,11972,0,0,2,0,0,0),
(274935,0,0,0,80,0,32000,32000,15000,15000,0,8078,0,0,2,0,0,0),
(274965,0,13,0,100,0,0,0,0,0,0,11972,0,0,2,0,0,0),
(275023,0,0,0,60,0,2000,2000,2000,2000,0,11976,0,0,2,0,0,0),
(275035,0,9,0,100,0,0,20,9000,11000,0,12024,0,0,2,0,0,0),
(275102,0,0,0,100,0,8000,10000,14000,18000,0,6253,0,0,2,0,0,0),
(275102,1,0,0,60,0,2000,2000,2000,2000,0,11976,0,0,2,0,0,0),
(275164,0,0,0,100,0,8000,12000,15000,20000,0,3391,0,0,1,0,0,0),
(275174,0,0,0,100,0,0,0,2000,2000,0,9739,64,0,2,0,0,0),
(275767,0,0,0,100,0,4000,9000,18000,34000,0,6533,0,0,2,0,0,0),
(275767,1,0,0,100,0,0,0,2000,4000,0,6660,64,0,2,0,0,0),
(276009,0,1,0,100,0,1000,1000,1800000,1800000,0,12544,1,0,1,0,0,0),
(276099,0,0,0,100,0,7000,14000,120000,125000,0,744,0,0,2,0,0,0),
(276101,0,9,0,100,0,0,10,13000,16000,0,3589,0,0,2,0,0,0),
(276105,0,4,0,100,1,0,0,0,0,0,6535,0,0,2,0,0,0),
(276105,1,0,0,100,0,0,0,2000,2000,0,9532,64,0,2,0,0,0),
(276109,0,4,0,100,1,0,0,0,0,0,7164,0,0,1,0,0,0),
(276109,1,2,0,100,1,0,30,0,0,0,8599,0,0,1,0,0,0),
(276194,0,0,0,100,0,0,0,2000,2000,0,9532,64,0,2,0,0,0),
(276804,0,1,0,100,0,1000,1000,1800000,1800000,0,12544,1,0,1,0,0,0);

UPDATE `everlake_msp` m JOIN `creature_template` c ON c.`entry` = m.`entry` SET m.`ok` = 1
WHERE IFNULL(c.`AIName`, '') = '' AND IFNULL(c.`ScriptName`, '') = ''
  AND NOT EXISTS (SELECT 1 FROM `smart_scripts` s WHERE s.`entryorguid` = m.`entry` AND s.`source_type` = 0)
  AND NOT EXISTS (SELECT 1 FROM `creature_template_addon` a WHERE a.`entry` = m.`entry`
                    AND FIND_IN_SET(m.`spell`, REPLACE(TRIM(IFNULL(a.`auras`, '')), ' ', ',')) > 0);

INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `Difficulties`, `event_type`, `event_phase_mask`, `event_chance`,
    `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `event_param_string`, `action_type`,
    `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `action_param7`,
    `action_param_string`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_param4`, `target_param_string`,
    `target_x`, `target_y`, `target_z`, `target_o`, `comment`)
SELECT m.`entry`, 0, m.`rid`, 0, '', m.`ev`, m.`phase`, m.`chance`, m.`eflags`, m.`e1`, m.`e2`, m.`e3`, m.`e4`, m.`e5`, '', 11,
       m.`spell`, m.`a2`, m.`a3`, 0, 0, 0, 0, '', m.`tt`, m.`t1`, m.`t2`, m.`t3`, 0, '', 0, 0, 0, 0,
       CONCAT('Everlake: cast ', m.`spell`, ' (Wowhead Forever abilities; timing as the realm''s other casters)')
FROM `everlake_msp` m WHERE m.`ok` = 1;
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `k2`, `k3`, `k4`, `file`, `note`)
SELECT 'smart_scripts', m.`entry`, 0, m.`rid`, 0, @EVERLAKE_FILE, CONCAT('cast ', m.`spell`, ' (Wowhead Forever abilities)')
FROM `everlake_msp` m WHERE m.`ok` = 1;
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `k2`, `k3`, `k4`, `file`, `note`)
SELECT DISTINCT 'creature_template', m.`entry`, 0, 0, 102, @EVERLAKE_FILE, 'AIName '''' -> SmartAI (its live spells)'
FROM `everlake_msp` m WHERE m.`ok` = 1;
UPDATE `creature_template` c JOIN (SELECT DISTINCT `entry` FROM `everlake_msp` WHERE `ok` = 1) m ON m.`entry` = c.`entry`
SET c.`AIName` = 'SmartAI' WHERE IFNULL(c.`AIName`, '') = '' AND IFNULL(c.`ScriptName`, '') = '';
DROP TEMPORARY TABLE `everlake_msp`;

COMMIT;


-- ===== Everlake 2026_11_28_103_world_everlake_spawns_keep_equipment.sql =====
-- Spawns left unarmed while every other spawn of their creature carries its equipment.
-- 2026_11_28_103_world_everlake_spawns_keep_equipment.sql: written by hand, not tried in game (2026-11-28).
--
-- No source in the tracker records what an NPC holds on live (Wowhead's outfit tab is armour appearance, EG Link and
-- Icy Veins give only display models), so this goes by the realm's own data, as 2026_11_28_30 did for auras.
-- Checked: every creature with a creature_equip_template row: 13 have some spawns with equipment_id 0 (nothing in their
-- hands) beside spawns with equipment_id 1. The empty ones come from imports: the 9200xxx Forever block (Dark Neophyte
-- 11 of 16, Dark Enforcer 9 of 21, Dalaran Wizard 8 of 13, Earthen Ring Shaman 7 of 16, the Shadowvale Mystics 260430 and
-- 260432, Vile Fin Seer 3 of 29, Tarnished Zealot 1 of 24), 2026_11_26_80's Darkspear Islands Spirit Guides (5 + 5),
-- the Booty Bay Revelers 900000176-181 (6 of 25) and Temple Highguard 27475700 (1 of 23). They get equipment 1, as the
-- rest of their creature has.
-- Left alone: the Darkmoon Faire Carnie 14849, whose empty spawns are Blizzard's own sniffed rows (some carnies carry
-- nothing). Spawns pointing at an equipment id their creature has no row for (236 creatures, mostly the default 1)
-- change nothing in game and are left as they are.
-- Every changed spawn is recorded in everlake_import_rows. Never edit this file once it is deployed: a later fix is a
-- new file. Running it again changes nothing.

CREATE TEMPORARY TABLE IF NOT EXISTS `everlake_import_rows` (
  `tbl` varchar(64) NOT NULL COMMENT 'world table of the row',
  `k1` bigint NOT NULL COMMENT 'the row''s key, in the table''s primary key order',
  `k2` bigint NOT NULL DEFAULT '0',
  `k3` bigint NOT NULL DEFAULT '0',
  `k4` bigint NOT NULL DEFAULT '0',
  `file` varchar(200) NOT NULL COMMENT 'the update file that added the row',
  `note` varchar(255) NOT NULL DEFAULT '' COMMENT 'the sources that gave it',
  PRIMARY KEY (`tbl`, `k1`, `k2`, `k3`, `k4`),
  KEY `file` (`file`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Rows the Everlake world import added';
SET @EVERLAKE_FILE := '2026_11_28_103_world_everlake_spawns_keep_equipment.sql';

START TRANSACTION;

DROP TEMPORARY TABLE IF EXISTS `everlake_equip`;
DROP TEMPORARY TABLE IF EXISTS `everlake_equip`;
CREATE TEMPORARY TABLE `everlake_equip` (`guid` BIGINT UNSIGNED NOT NULL PRIMARY KEY, `id` INT UNSIGNED NOT NULL);
INSERT INTO `everlake_equip` (`guid`, `id`)
SELECT c.`guid`, c.`id` FROM `creature` c
WHERE c.`id` IN (267006, 275437, 256359, 262504, 15723, 260432, 13116, 13117, 260430, 250282, 259433, 274757)
  AND c.`equipment_id` = 0
  AND EXISTS (SELECT 1 FROM `creature_equip_template` e WHERE e.`CreatureID` = c.`id` AND e.`ID` = 1);

INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `k2`, `k3`, `k4`, `file`, `note`)
SELECT 'creature', x.`guid`, 0, 0, 103, @EVERLAKE_FILE, CONCAT('equipment_id 0 -> 1, as the other spawns of creature ', x.`id`)
FROM `everlake_equip` x;
UPDATE `creature` c JOIN `everlake_equip` x ON x.`guid` = c.`guid` SET c.`equipment_id` = 1 WHERE c.`equipment_id` = 0;
DROP TEMPORARY TABLE `everlake_equip`;

COMMIT;


-- ===== Everlake 2026_11_28_104_world_everlake_mob_aggro_lines.sql =====
-- Creatures that call out when attacked on live ("Guards! Help me!", "Intruders! Attack the intruders!") but say nothing
-- on the realm.
-- 2026_11_28_104_world_everlake_mob_aggro_lines.sql: written by hand, not tried in game (2026-11-28).
--
-- Checked: Wowhead Forever's Quotes for every spawned creature (877 have some) against creature_text: 405 have none. Of
-- their 1,972 lines, 229 are said by other creatures on the realm too; those creatures' SmartAI says when. Here, the
-- lines they say as combat starts (event 4, or a link from it), for 125 creatures with no script of their own:
--   "Guards! Help me!" / "Guards!" (townsfolk, Marshal Dughan, Remy "Two Times", innkeepers, the Barrens and Crossroads
--   folk), "Sentinels, come to my defense!" (Kaldorei), "Intruders! Attack the intruders!" (Scarlet, Syndicate, Dark
--   Iron and others, 30% of fights), "I'll crush you!" / "Me smash! You die!" (ogres, 10%), the Booty Bay and goblin
--   bruisers' neutral-ground lines, "For the Horde!", "Enough!", "Argh!".
-- Each line copies the realm's other creature_text row for it (text, type, broadcast text, sound, emote) with Language 0,
-- so a dwarf does not shout in Orcish where the source was a Horde NPC. A creature's lines share group 0 (one is picked).
-- The SmartAI row is a Talk on aggro, with the source's chance and once-per-fight flag; the flight masters' summoning
-- of their guard birds that goes with "Guards! Help me!" is not copied.
-- Left out: lines said only by scripts (the Scourge invasion criers, the Stormwind children, bosses), lines with no
-- realm counterpart (the other 1,743: no BroadcastText id to give them), the lost-dog child, creatures with a C++ script
-- (Gordok Brute, the Alterac warmasters), and creatures whose SmartAI already talks.
-- Rows only go in while the creature has no creature_text rows, no ScriptName, an AIName of '' or SmartAI and no Talk
-- in its SmartAI; the new row takes the creature's next free SmartAI id. Every added row is recorded in
-- everlake_import_rows. Never edit this file once it is deployed: a later fix is a new file. Running it again changes
-- nothing.

CREATE TEMPORARY TABLE IF NOT EXISTS `everlake_import_rows` (
  `tbl` varchar(64) NOT NULL COMMENT 'world table of the row',
  `k1` bigint NOT NULL COMMENT 'the row''s key, in the table''s primary key order',
  `k2` bigint NOT NULL DEFAULT '0',
  `k3` bigint NOT NULL DEFAULT '0',
  `k4` bigint NOT NULL DEFAULT '0',
  `file` varchar(200) NOT NULL COMMENT 'the update file that added the row',
  `note` varchar(255) NOT NULL DEFAULT '' COMMENT 'the sources that gave it',
  PRIMARY KEY (`tbl`, `k1`, `k2`, `k3`, `k4`),
  KEY `file` (`file`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Rows the Everlake world import added';
SET @EVERLAKE_FILE := '2026_11_28_104_world_everlake_mob_aggro_lines.sql';

START TRANSACTION;

DROP TEMPORARY TABLE IF EXISTS `everlake_say`;
DROP TEMPORARY TABLE IF EXISTS `everlake_say`;
CREATE TEMPORARY TABLE `everlake_say` (`entry` INT UNSIGNED NOT NULL, `grp` TINYINT UNSIGNED NOT NULL, `idx` TINYINT UNSIGNED NOT NULL,
  `txt` TEXT NOT NULL, `type` TINYINT UNSIGNED NOT NULL, `lang` TINYINT UNSIGNED NOT NULL, `prob` FLOAT NOT NULL, `emote` INT UNSIGNED NOT NULL,
  `dur` INT UNSIGNED NOT NULL, `sound` INT UNSIGNED NOT NULL, `bt` INT NOT NULL, `range` TINYINT UNSIGNED NOT NULL, PRIMARY KEY (`entry`, `grp`, `idx`));
INSERT INTO `everlake_say` VALUES
(66,0,0,'Guards! Help me!',12,0,100,0,0,0,4566,0),
(167,0,0,'Guards!',12,0,100,0,0,0,4561,0),
(240,0,0,'Guards! Help me!',12,0,100,0,0,0,4566,0),
(241,0,0,'Guards! Help me!',12,0,100,0,0,0,4566,0),
(382,0,0,'Guards! Help me!',12,0,100,0,0,0,4566,0),
(491,0,0,'Guards! Help me!',12,0,100,0,0,0,4566,0),
(576,0,0,'Guards! Help me!',12,0,100,0,0,0,4566,0),
(663,0,0,'Guards! Help me!',12,0,100,0,0,0,4566,0),
(790,0,0,'Guards! Help me!',12,0,100,0,0,0,4566,0),
(843,0,0,'Guards! Help me!',12,0,100,0,0,0,4566,0),
(1070,0,0,'Guards! Help me!',12,0,100,0,0,0,4566,0),
(1231,0,0,'Guards!',12,0,100,0,0,0,4561,0),
(1252,0,0,'Guards!',12,0,100,0,0,0,4561,0),
(1254,0,0,'Guards!',12,0,100,0,0,0,4561,0),
(1256,0,0,'Guards!',12,0,100,0,0,0,4561,0),
(1267,0,0,'Guards!',12,0,100,0,0,0,4561,0),
(1356,0,0,'Guards!',12,0,100,0,0,0,4561,0),
(1668,0,0,'Guards! Help me!',12,0,100,0,0,0,4566,0),
(1681,0,0,'Guards!',12,0,100,0,0,0,4561,0),
(1682,0,0,'Guards!',12,0,100,0,0,0,4561,0),
(1683,0,0,'Guards!',12,0,100,0,0,0,4561,0),
(1692,0,0,'Guards!',12,0,100,0,0,0,4561,0),
(1721,0,0,'Guards! Help me!',12,0,100,0,0,0,4566,0),
(1938,0,0,'Intruders! Attack the intruders!',12,0,100,0,0,0,4484,0),
(1952,0,0,'Intruders! Attack the intruders!',12,0,100,0,0,0,4484,0),
(1963,0,0,'Guards!',12,0,100,0,0,0,4561,0),
(1977,0,0,'Guards!',12,0,100,0,0,0,4561,0),
(2114,0,0,'Intruders! Attack the intruders!',12,0,100,0,0,0,4484,0),
(2118,0,0,'Intruders! Attack the intruders!',12,0,100,0,0,0,4484,0),
(2121,0,0,'Intruders! Attack the intruders!',12,0,100,0,0,0,4484,0),
(2132,0,0,'Intruders! Attack the intruders!',12,0,100,0,0,0,4484,0),
(2134,0,0,'Intruders! Attack the intruders!',12,0,100,0,0,0,4484,0),
(2137,0,0,'Intruders! Attack the intruders!',12,0,100,0,0,0,4484,0),
(2140,0,0,'Intruders! Attack the intruders!',12,0,100,0,0,0,4484,0),
(2215,0,0,'Intruders! Attack the intruders!',12,0,100,0,0,0,4484,0),
(2228,0,0,'Guards! Help me!',12,0,100,0,0,0,4566,0),
(2277,0,0,'Guards! Help me!',12,0,100,0,0,0,4566,0),
(2278,0,0,'Intruders! Attack the intruders!',12,0,100,0,0,0,4484,0),
(2330,0,0,'Guards! Help me!',12,0,100,0,0,0,4566,0),
(2394,0,0,'Intruders! Attack the intruders!',12,0,100,0,0,0,4484,0),
(2397,0,0,'Intruders! Attack the intruders!',12,0,100,0,0,0,4484,0),
(2401,0,0,'Intruders! Attack the intruders!',12,0,100,0,0,0,4484,0),
(2418,0,0,'Intruders! Attack the intruders!',12,0,100,0,0,0,4484,0),
(2430,0,0,'Guards! Help me!',12,0,100,0,0,0,4566,0),
(2461,0,0,'Guards!',12,0,100,0,0,0,4561,0),
(2770,0,0,'Intruders! Attack the intruders!',12,0,100,0,0,0,4484,0),
(2788,0,0,'Guards! Help me!',12,0,100,0,0,0,4566,0),
(2810,0,0,'Guards! Help me!',12,0,100,0,0,0,4566,0),
(2878,0,0,'Guards!',12,0,100,0,0,0,4561,0),
(2930,0,0,'Sentinels, come to my defense!',12,0,100,0,0,0,4562,0),
(3135,0,0,'Guards! Help me!',12,0,100,0,0,0,4566,0),
(3137,0,0,'Guards! Help me!',12,0,100,0,0,0,4566,0),
(3429,0,0,'Guards!',12,0,100,0,0,0,4561,0),
(3432,0,0,'Guards!',12,0,100,0,0,0,4561,0),
(3449,0,0,'Guards!',12,0,100,0,0,0,4561,0),
(3478,0,0,'Guards!',12,0,100,0,0,0,4561,0),
(3480,0,0,'Guards!',12,0,100,0,0,0,4561,0),
(3481,0,0,'Guards!',12,0,100,0,0,0,4561,0),
(3482,0,0,'Guards!',12,0,100,0,0,0,4561,0),
(3486,0,0,'Guards!',12,0,100,0,0,0,4561,0),
(3489,0,0,'Guards!',12,0,100,0,0,0,4561,0),
(3490,0,0,'Guards!',12,0,100,0,0,0,4561,0),
(3513,0,0,'Guards! Help me!',12,0,100,0,0,0,4566,0),
(3539,0,0,'Intruders! Attack the intruders!',12,0,100,0,0,0,4484,0),
(3544,0,0,'Intruders! Attack the intruders!',12,0,100,0,0,0,4484,0),
(3547,0,0,'Intruders! Attack the intruders!',12,0,100,0,0,0,4484,0),
(3553,0,0,'Intruders! Attack the intruders!',12,0,100,0,0,0,4484,0),
(3555,0,0,'Intruders! Attack the intruders!',12,0,100,0,0,0,4484,0),
(3556,0,0,'Intruders! Attack the intruders!',12,0,100,0,0,0,4484,0),
(3557,0,0,'Intruders! Attack the intruders!',12,0,100,0,0,0,4484,0),
(3562,0,0,'Sentinels, come to my defense!',12,0,100,0,0,0,4562,0),
(3601,0,0,'Sentinels, come to my defense!',12,0,100,0,0,0,4562,0),
(3649,0,0,'Sentinels, come to my defense!',12,0,100,0,0,0,4562,0),
(3845,0,0,'Sentinels, come to my defense!',12,0,100,0,0,0,4562,0),
(3934,0,0,'Guards!',12,0,100,0,0,0,4561,0),
(3979,0,0,'Guards!',12,0,100,0,0,0,4561,0),
(3996,0,0,'Sentinels, come to my defense!',12,0,100,0,0,0,4562,0),
(4189,0,0,'Sentinels, come to my defense!',12,0,100,0,0,0,4562,0),
(4190,0,0,'Sentinels, come to my defense!',12,0,100,0,0,0,4562,0),
(4191,0,0,'Sentinels, come to my defense!',12,0,100,0,0,0,4562,0),
(4192,0,0,'Sentinels, come to my defense!',12,0,100,0,0,0,4562,0),
(4200,0,0,'Sentinels, come to my defense!',12,0,100,0,0,0,4562,0),
(4209,0,0,'Sentinels, come to my defense!',12,0,100,0,0,0,4562,0),
(4259,0,0,'Guards!',12,0,100,0,0,0,4561,0),
(4265,0,0,'Sentinels, come to my defense!',12,0,100,0,0,0,4562,0),
(4731,0,0,'Intruders! Attack the intruders!',12,0,100,0,0,0,4484,0),
(5124,0,0,'Guards!',12,0,100,0,0,0,4561,0),
(5387,0,0,'Guards!',12,0,100,0,0,0,4561,0),
(5471,0,0,'I''ll crush you!',12,0,100,0,0,0,1925,0),
(5471,0,1,'Me smash! You die!',12,0,100,0,0,0,1926,0),
(6286,0,0,'Sentinels, come to my defense!',12,0,100,0,0,0,4562,0),
(6294,0,0,'Guards!',12,0,100,0,0,0,4561,0),
(6389,0,0,'Intruders! Attack the intruders!',12,0,100,0,0,0,4484,0),
(6670,0,0,'Guards! Help me!',12,0,100,0,0,0,4566,0),
(6736,0,0,'Sentinels, come to my defense!',12,0,100,0,0,0,4562,0),
(6737,0,0,'Sentinels, come to my defense!',12,0,100,0,0,0,4562,0),
(6739,0,0,'Intruders! Attack the intruders!',12,0,100,0,0,0,4484,0),
(7379,0,0,'I''ll crush you!',12,0,100,0,0,0,1925,0),
(7379,0,1,'Me smash! You die!',12,0,100,0,0,0,1926,0),
(7736,0,0,'Sentinels, come to my defense!',12,0,100,0,0,0,4562,0),
(7941,0,0,'Sentinels, come to my defense!',12,0,100,0,0,0,4562,0),
(7946,0,0,'Sentinels, come to my defense!',12,0,100,0,0,0,4562,0),
(8671,0,0,'Guards!',12,0,100,0,0,0,4561,0),
(8720,0,0,'Guards!',12,0,100,0,0,0,4561,0),
(9553,0,0,'Intruders! Attack the intruders!',12,0,100,0,0,0,4484,0),
(9859,0,0,'Guards!',12,0,100,0,0,0,4561,0),
(9979,0,0,'Intruders! Attack the intruders!',12,0,100,0,0,0,4484,0),
(9980,0,0,'Guards!',12,0,100,0,0,0,4561,0),
(10052,0,0,'Sentinels, come to my defense!',12,0,100,0,0,0,4562,0),
(10055,0,0,'Intruders! Attack the intruders!',12,0,100,0,0,0,4484,0),
(10276,0,0,'Guards!',12,0,100,0,0,0,4561,0),
(12656,0,0,'Sentinels, come to my defense!',12,0,100,0,0,0,4562,0),
(12716,0,0,'Guards! Help me!',12,0,100,0,0,0,4566,0),
(15616,0,0,'For the Horde!',12,0,100,0,0,0,4921,0),
(15961,0,0,'As if we don''t have enough problems, you go and create more!',12,0,100,0,0,0,10953,0),
(15961,0,1,'Taste blade, mongrel!',12,0,100,0,0,0,10950,0),
(15961,0,2,'You dare spill blood on neutral ground? OUT! OUT, I SAY!',12,0,100,0,0,0,10948,0),
(16002,0,0,'Guards! Help me!',12,0,100,0,0,0,4566,0),
(205153,0,0,'Enough!',12,0,100,0,0,0,7381,0),
(213077,0,0,'Guards! Help me!',12,0,100,0,0,0,4566,0),
(221206,0,0,'I''ll crush you!',12,0,100,0,0,0,1925,0),
(221206,0,1,'Me smash! You die!',12,0,100,0,0,0,1926,0),
(246152,0,0,'Intruders! Attack the intruders!',12,0,100,0,0,0,4484,0),
(253092,0,0,'Sentinels, come to my defense!',12,0,100,0,0,0,4562,0),
(253279,0,0,'Sentinels, come to my defense!',12,0,100,0,0,0,4562,0),
(255849,0,0,'I''ll crush you!',12,0,100,0,0,0,1925,0),
(255849,0,1,'Me smash! You die!',12,0,100,0,0,0,1926,0),
(255850,0,0,'I''ll crush you!',12,0,100,0,0,0,1925,0),
(255850,0,1,'Me smash! You die!',12,0,100,0,0,0,1926,0),
(256418,0,0,'Guards!',12,0,100,0,0,0,4561,0),
(258935,0,0,'Argh!',12,0,100,0,0,0,989,0),
(259611,0,0,'Intruders! Attack the intruders!',12,0,100,0,0,0,4484,0);

-- the aggro Talk: creature, chance, event flags (1 = once per fight), target type
DROP TEMPORARY TABLE IF EXISTS `everlake_sayai`;
DROP TEMPORARY TABLE IF EXISTS `everlake_sayai`;
CREATE TEMPORARY TABLE `everlake_sayai` (`entry` INT UNSIGNED NOT NULL PRIMARY KEY, `chance` TINYINT UNSIGNED NOT NULL, `eflags` SMALLINT UNSIGNED NOT NULL,
  `tt` TINYINT UNSIGNED NOT NULL, `rid` SMALLINT UNSIGNED NOT NULL DEFAULT 0, `ok` TINYINT NOT NULL DEFAULT 0);
INSERT INTO `everlake_sayai` (`entry`, `chance`, `eflags`, `tt`) VALUES
(66,100,1,1),
(167,100,0,1),
(240,100,1,1),
(241,100,1,1),
(382,100,1,1),
(491,100,1,1),
(576,100,1,1),
(663,100,1,1),
(790,100,1,1),
(843,100,1,1),
(1070,100,1,1),
(1231,100,0,1),
(1252,100,0,1),
(1254,100,0,1),
(1256,100,0,1),
(1267,100,0,1),
(1356,100,0,1),
(1668,100,1,1),
(1681,100,0,1),
(1682,100,0,1),
(1683,100,0,1),
(1692,100,0,1),
(1721,100,1,1),
(1938,30,1,1),
(1952,30,1,1),
(1963,100,0,1),
(1977,100,0,1),
(2114,30,1,1),
(2118,30,1,1),
(2121,30,1,1),
(2132,30,1,1),
(2134,30,1,1),
(2137,30,1,1),
(2140,30,1,1),
(2215,30,1,1),
(2228,100,1,1),
(2277,100,1,1),
(2278,30,1,1),
(2330,100,1,1),
(2394,30,1,1),
(2397,30,1,1),
(2401,30,1,1),
(2418,30,1,1),
(2430,100,1,1),
(2461,100,0,1),
(2770,30,1,1),
(2788,100,1,1),
(2810,100,1,1),
(2878,100,0,1),
(2930,100,1,1),
(3135,100,1,1),
(3137,100,1,1),
(3429,100,0,1),
(3432,100,0,1),
(3449,100,0,1),
(3478,100,0,1),
(3480,100,0,1),
(3481,100,0,1),
(3482,100,0,1),
(3486,100,0,1),
(3489,100,0,1),
(3490,100,0,1),
(3513,100,1,1),
(3539,30,1,1),
(3544,30,1,1),
(3547,30,1,1),
(3553,30,1,1),
(3555,30,1,1),
(3556,30,1,1),
(3557,30,1,1),
(3562,100,1,1),
(3601,100,1,1),
(3649,100,1,1),
(3845,100,1,1),
(3934,100,0,1),
(3979,100,0,1),
(3996,100,1,1),
(4189,100,1,1),
(4190,100,1,1),
(4191,100,1,1),
(4192,100,1,1),
(4200,100,1,1),
(4209,100,1,1),
(4259,100,0,1),
(4265,100,1,1),
(4731,30,1,1),
(5124,100,0,1),
(5387,100,0,1),
(5471,10,1,1),
(6286,100,1,1),
(6294,100,0,1),
(6389,30,1,1),
(6670,100,1,1),
(6736,100,1,1),
(6737,100,1,1),
(6739,30,1,1),
(7379,10,1,1),
(7736,100,1,1),
(7941,100,1,1),
(7946,100,1,1),
(8671,100,0,1),
(8720,100,0,1),
(9553,30,1,1),
(9859,100,0,1),
(9979,30,1,1),
(9980,100,0,1),
(10052,100,1,1),
(10055,30,1,1),
(10276,100,0,1),
(12656,100,1,1),
(12716,100,1,1),
(15616,50,0,1),
(15961,100,0,1),
(16002,100,1,1),
(205153,100,1,1),
(213077,100,1,1),
(221206,10,1,1),
(246152,30,1,1),
(253092,100,1,1),
(253279,100,1,1),
(255849,10,1,1),
(255850,10,1,1),
(256418,100,0,1),
(258935,100,1,1),
(259611,30,1,1);

UPDATE `everlake_sayai` a JOIN `creature_template` c ON c.`entry` = a.`entry`
SET a.`ok` = 1,
    a.`rid` = IFNULL((SELECT MAX(s.`id`) + 1 FROM `smart_scripts` s WHERE s.`entryorguid` = a.`entry` AND s.`source_type` = 0), 0)
WHERE IFNULL(c.`ScriptName`, '') = '' AND IFNULL(c.`AIName`, '') IN ('', 'SmartAI')
  AND NOT EXISTS (SELECT 1 FROM `creature_text` t WHERE t.`CreatureID` = a.`entry`)
  AND NOT EXISTS (SELECT 1 FROM `smart_scripts` s WHERE s.`entryorguid` = a.`entry` AND s.`source_type` = 0 AND s.`action_type` = 1);

INSERT INTO `creature_text` (`CreatureID`, `GroupID`, `ID`, `Text`, `Type`, `Language`, `Probability`, `Emote`, `Duration`, `Sound`,
    `SoundPlayType`, `BroadcastTextId`, `TextRange`, `comment`)
SELECT x.`entry`, x.`grp`, x.`idx`, x.`txt`, x.`type`, x.`lang`, x.`prob`, x.`emote`, x.`dur`, x.`sound`, 0, x.`bt`, x.`range`,
       'Everlake: aggro line (Wowhead Forever quotes)'
FROM `everlake_say` x JOIN `everlake_sayai` a ON a.`entry` = x.`entry` WHERE a.`ok` = 1;
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `k2`, `k3`, `k4`, `file`, `note`)
SELECT 'creature_text', x.`entry`, x.`grp`, x.`idx`, 0, @EVERLAKE_FILE, CONCAT('aggro line, broadcast text ', x.`bt`)
FROM `everlake_say` x JOIN `everlake_sayai` a ON a.`entry` = x.`entry` WHERE a.`ok` = 1;

INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `Difficulties`, `event_type`, `event_phase_mask`, `event_chance`,
    `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `event_param_string`, `action_type`,
    `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `action_param7`,
    `action_param_string`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_param4`, `target_param_string`,
    `target_x`, `target_y`, `target_z`, `target_o`, `comment`)
SELECT a.`entry`, 0, a.`rid`, 0, '', 4, 0, a.`chance`, a.`eflags`, 0, 0, 0, 0, 0, '', 1, 0, 0, 0, 0, 0, 0, 0, '', a.`tt`, 0, 0, 0, 0, '',
       0, 0, 0, 0, 'Everlake: on aggro - say line (Wowhead Forever quotes)'
FROM `everlake_sayai` a WHERE a.`ok` = 1;
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `k2`, `k3`, `k4`, `file`, `note`)
SELECT 'smart_scripts', a.`entry`, 0, a.`rid`, 0, @EVERLAKE_FILE, 'on aggro: say group 0' FROM `everlake_sayai` a WHERE a.`ok` = 1;
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `k2`, `k3`, `k4`, `file`, `note`)
SELECT 'creature_template', c.`entry`, 0, 0, 104, @EVERLAKE_FILE, 'AIName '''' -> SmartAI (aggro line)'
FROM `everlake_sayai` a JOIN `creature_template` c ON c.`entry` = a.`entry` WHERE a.`ok` = 1 AND IFNULL(c.`AIName`, '') = '';
UPDATE `creature_template` c JOIN `everlake_sayai` a ON a.`entry` = c.`entry` SET c.`AIName` = 'SmartAI'
WHERE a.`ok` = 1 AND IFNULL(c.`AIName`, '') = '';

DROP TEMPORARY TABLE `everlake_sayai`;
DROP TEMPORARY TABLE `everlake_say`;

COMMIT;


-- ===== Everlake 2026_11_28_105_world_everlake_creature_factions_on_live.sql =====
-- Creatures whose faction makes them friendly where live has them hostile, or the other way round.
-- 2026_11_28_105_world_everlake_creature_factions_on_live.sql: written by hand, not tried in game (2026-11-28).
--
-- Sources: NorgannonDB's npcs.lua (the faction template live Forever gave each NPC, 10,121 NPCs), Wowhead's "React" line
-- and EG Link's reaction counts. The realm differs from NorgannonDB on 1,178 creatures, but most differences do not change
-- how the creature treats players (totems, companion pets and player summons carry their owner's faction on live), so each
-- faction was turned into its reaction to an Alliance and a Horde player with FactionTemplate.db2 and Faction.db2 (build
-- 70399). A creature changes only when the realm's reaction differs from Wowhead's and NorgannonDB's template gives
-- Wowhead's reaction; where Wowhead has no React line, EG Link's reaction counts (80% or more of sightings) stand in for it.
-- 23 creatures passed. Changed here (20):
--   the six Lunar Festival city Revelers 15694/15719/15905-15908 (city factions -> 35, friendly to both, as on live),
--   The Abominable Greench 13602 (69 -> 14, hostile), Balos Jacken 5089 (84 -> 14; his own script turns him friendly
--   when he gives up), Gazban 2624 (14 -> 35), Lathoric the Black 8391 (120 -> 54; Dorius becomes him and took his
--   friendly faction), the Urok Enforcer 10601 and Urok Ogre Magus 10602 (7 -> 40), the Theramore Skirmisher 5044,
--   Private Hallan 5045 and Lieutenant Caldwell 5046 (35 -> 151), Ward of Laze 2667 (7 -> 45), Force of Nature 4795
--   (90 -> 84), Crawler 6250 (7 -> 18), and the Elemental Protection Totem 6016 (7 -> 74) and Lava Spout Totem 6017
--   (7 -> 59), these two by EG Link alone.
-- Left alone: Anachronos 15192 (both sources show him hostile, but he gives 26 quests), the Summoned Voidwalker 5676 (the
-- warlock quest fight; Wowhead's friendly is wrong) and the Affray Challenger 6240 (its C++ script sets its faction).
-- Each row changes only while it still has the realm's old faction. Every changed creature is recorded in
-- everlake_import_rows. Never edit this file once it is deployed: a later fix is a new file. Running it again changes
-- nothing.

CREATE TEMPORARY TABLE IF NOT EXISTS `everlake_import_rows` (
  `tbl` varchar(64) NOT NULL COMMENT 'world table of the row',
  `k1` bigint NOT NULL COMMENT 'the row''s key, in the table''s primary key order',
  `k2` bigint NOT NULL DEFAULT '0',
  `k3` bigint NOT NULL DEFAULT '0',
  `k4` bigint NOT NULL DEFAULT '0',
  `file` varchar(200) NOT NULL COMMENT 'the update file that added the row',
  `note` varchar(255) NOT NULL DEFAULT '' COMMENT 'the sources that gave it',
  PRIMARY KEY (`tbl`, `k1`, `k2`, `k3`, `k4`),
  KEY `file` (`file`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Rows the Everlake world import added';
SET @EVERLAKE_FILE := '2026_11_28_105_world_everlake_creature_factions_on_live.sql';

START TRANSACTION;

DROP TEMPORARY TABLE IF EXISTS `everlake_faction`;
DROP TEMPORARY TABLE IF EXISTS `everlake_faction`;
CREATE TEMPORARY TABLE `everlake_faction` (
  `entry` INT UNSIGNED NOT NULL PRIMARY KEY,
  `old_faction` INT UNSIGNED NOT NULL,
  `new_faction` INT UNSIGNED NOT NULL,
  `src` TINYINT UNSIGNED NOT NULL COMMENT '1 NorgannonDB + Wowhead, 2 NorgannonDB + EG Link'
);
INSERT INTO `everlake_faction` (`entry`, `old_faction`, `new_faction`, `src`) VALUES
(2624, 14, 35, 1),     -- Gazban
(2667, 7, 45, 1),      -- Ward of Laze
(4795, 90, 84, 1),     -- Force of Nature
(5044, 35, 151, 1),    -- Theramore Skirmisher
(5045, 35, 151, 1),    -- Private Hallan
(5046, 35, 151, 1),    -- Lieutenant Caldwell
(5089, 84, 14, 1),     -- Balos Jacken
(6016, 7, 74, 2),      -- Elemental Protection Totem
(6017, 7, 59, 2),      -- Lava Spout Totem
(6250, 7, 18, 1),      -- Crawler
(8391, 120, 54, 1),    -- Lathoric the Black
(10601, 7, 40, 1),     -- Urok Enforcer
(10602, 7, 40, 1),     -- Urok Ogre Magus
(13602, 69, 14, 1),    -- The Abominable Greench
(15694, 774, 35, 1),   -- Stormwind Reveler
(15719, 775, 35, 1),   -- Thunder Bluff Reveler
(15905, 774, 35, 1),   -- Darnassus Reveler
(15906, 774, 35, 1),   -- Ironforge Reveler
(15907, 775, 35, 1),   -- Undercity Reveler
(15908, 775, 35, 1);   -- Orgrimmar Reveler

INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `k2`, `k3`, `k4`, `file`, `note`)
SELECT 'creature_template', x.`entry`, 0, 0, 105, @EVERLAKE_FILE,
       CONCAT('faction ', x.`old_faction`, ' -> ', x.`new_faction`,
              IF(x.`src` = 1, ' (NorgannonDB + Wowhead React)', ' (NorgannonDB + EG Link reactions)'))
FROM `everlake_faction` x JOIN `creature_template` t ON t.`entry` = x.`entry` AND t.`faction` = x.`old_faction`;
UPDATE `creature_template` t JOIN `everlake_faction` x ON x.`entry` = t.`entry` AND t.`faction` = x.`old_faction`
SET t.`faction` = x.`new_faction`;
DROP TEMPORARY TABLE `everlake_faction`;

COMMIT;


-- ===== Everlake 2026_11_28_106_world_everlake_creature_loot_items_on_live.sql =====
-- Creatures whose loot table lacks an item they drop often on live.
-- 2026_11_28_106_world_everlake_creature_loot_items_on_live.sql: written by hand, not tried in game (2026-11-28).
--
-- 2026_11_28_60 gave loot to spawned creatures with none. This checks the rest: every spawned creature with a loot table
-- (4,689; none points at an empty table) against Wowhead Forever's drop tabs. An item counts as missing when live drops it
-- in at least 10% of 50 or more kills and the realm's table cannot give it, directly or through its reference tables
-- (5 levels deep). That leaves 336 items on 199 creatures, kept only where a second source agrees:
--   a) Icy Veins has the creature with 30 or more kills: the item must drop there at no less than 40% of Wowhead's rate.
--      51 items on 21 creatures pass. Of the rest, 59 fail: mostly leather (Light, Medium, Heavy) on Wailing Caverns,
--      Shadowfang Keep and Razorfen beasts, which Icy Veins drops in 0.1% of kills: Wowhead counts it from skinning.
--   b) Icy Veins has too few kills: Wowhead alone, with 100 or more kills, no leather and no quest items (those were
--      2026_11_28_90's). 112 items on 64 creatures.
-- What goes in (163 rows on 85 creatures): the small bags Forever's rares drop (Small Red Pouch 805, Small Blue Pouch 828,
-- Small Black Pouch 5571 and Small Green Pouch 5572, 10% to 25% each, on 27 rares such as Bjarn, Morgaine the Sly,
-- Matriarch Bristlefur and the 2761xx rares), cloth (Linen on the Scarlet Converts and Rattlecage Skeletons, about 28%
-- of 66,000 kills; Silk, Mageweave and Runecloth on Forever's Dreamfire, Legashi, Deadwood and Eastgrotto mobs), beast
-- parts and meat, Dreamscale on the Nightmare dragons, Blue Dragonscale on Azuregos, Pattern: Core Felcloth Bag on Lord
-- Kazzak, Pusillin's four blues, Dustwraith's Mutilator and Ruuzlu's Embrace of the Lycan.
-- Left out: Sentinel's Lamellar Legguards 22753, which Wowhead shows on Alterac Valley's officers at 16% to 37% with
-- nothing to confirm it. Leather and quest items as above.
-- Rows as the realm's own: GroupId 0, chance = drops / kills, stack sizes as Wowhead shows. A row goes in only while the
-- creature still uses that loot table, no other creature uses it, and the item is not in it yet. Every added row is
-- recorded in everlake_import_rows. Never edit this file once it is deployed: a later fix is a new file. Running it again
-- changes nothing.

CREATE TEMPORARY TABLE IF NOT EXISTS `everlake_import_rows` (
  `tbl` varchar(64) NOT NULL COMMENT 'world table of the row',
  `k1` bigint NOT NULL COMMENT 'the row''s key, in the table''s primary key order',
  `k2` bigint NOT NULL DEFAULT '0',
  `k3` bigint NOT NULL DEFAULT '0',
  `k4` bigint NOT NULL DEFAULT '0',
  `file` varchar(200) NOT NULL COMMENT 'the update file that added the row',
  `note` varchar(255) NOT NULL DEFAULT '' COMMENT 'the sources that gave it',
  PRIMARY KEY (`tbl`, `k1`, `k2`, `k3`, `k4`),
  KEY `file` (`file`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Rows the Everlake world import added';
SET @EVERLAKE_FILE := '2026_11_28_106_world_everlake_creature_loot_items_on_live.sql';

START TRANSACTION;

DROP TEMPORARY TABLE IF EXISTS `everlake_li`;
DROP TEMPORARY TABLE IF EXISTS `everlake_li`;
CREATE TEMPORARY TABLE `everlake_li` (`creature` INT UNSIGNED NOT NULL, `loot` INT UNSIGNED NOT NULL, `item` INT UNSIGNED NOT NULL,
  `chance` FLOAT NOT NULL, `mn` TINYINT UNSIGNED NOT NULL, `mx` TINYINT UNSIGNED NOT NULL, `note` VARCHAR(120) NOT NULL,
  PRIMARY KEY (`creature`, `item`));
INSERT INTO `everlake_li` (`creature`, `loot`, `item`, `chance`, `mn`, `mx`, `note`) VALUES
(61,61,805,14.554,1,1,'Wowhead Forever 31/213, Icy Veins 14.2%'),
(61,61,828,12.676,1,1,'Wowhead Forever 27/213, Icy Veins 12.8%'),
(61,61,5571,10.329,1,1,'Wowhead Forever 22/213, Icy Veins 11.3%'),
(99,99,5572,15.743,1,1,'Wowhead Forever 54/343, Icy Veins 15.9%'),
(100,100,3233,62.295,1,1,'Wowhead Forever 190/305, Icy Veins 57.3%'),
(1130,1130,805,15.385,1,1,'Wowhead Forever 22/143'),
(1130,1130,828,18.881,1,1,'Wowhead Forever 27/143'),
(1130,1130,5571,13.986,1,1,'Wowhead Forever 20/143'),
(1130,1130,5572,24.476,1,1,'Wowhead Forever 35/143'),
(1132,1132,5571,13.816,1,1,'Wowhead Forever 21/152'),
(1137,1137,5571,11.333,1,1,'Wowhead Forever 17/150, Icy Veins 13.2%'),
(1260,1260,805,10.49,1,1,'Wowhead Forever 15/143'),
(1260,1260,828,13.986,1,1,'Wowhead Forever 20/143'),
(1260,1260,5571,10.49,1,1,'Wowhead Forever 15/143'),
(1260,1260,5572,14.685,1,1,'Wowhead Forever 21/143'),
(1506,1506,2589,28.294,1,1,'Wowhead Forever 9968/35230, Icy Veins 27.0%'),
(1533,1533,828,15.385,1,1,'Wowhead Forever 44/286, Icy Veins 15.4%'),
(1890,1890,2589,29.63,1,1,'Wowhead Forever 9280/31320, Icy Veins 29.1%'),
(1936,1936,5571,13.679,1,1,'Wowhead Forever 29/212, Icy Veins 12.0%'),
(1936,1936,5572,13.679,1,1,'Wowhead Forever 29/212, Icy Veins 12.7%'),
(3535,3535,805,14.103,1,1,'Wowhead Forever 33/234'),
(3535,3535,828,13.248,1,1,'Wowhead Forever 31/234'),
(3535,3535,5571,14.957,1,1,'Wowhead Forever 35/234'),
(3535,3535,5572,17.094,1,1,'Wowhead Forever 40/234'),
(5720,5720,8165,16.438,1,2,'Wowhead Forever 36/219'),
(5722,5722,8165,11.837,1,2,'Wowhead Forever 29/245'),
(5785,5785,805,13.542,1,1,'Wowhead Forever 13/96, Icy Veins 18.9%'),
(5785,5785,828,16.667,1,1,'Wowhead Forever 16/96, Icy Veins 13.5%'),
(5785,5785,5571,13.542,1,1,'Wowhead Forever 13/96, Icy Veins 17.6%'),
(5785,5785,5572,15.625,1,1,'Wowhead Forever 15/96, Icy Veins 20.3%'),
(5786,5786,3233,91.346,1,1,'Wowhead Forever 95/104'),
(5807,5807,805,21.359,1,1,'Wowhead Forever 22/103'),
(5822,5822,805,11.111,1,1,'Wowhead Forever 24/216, Icy Veins 12.2%'),
(5822,5822,828,16.204,1,1,'Wowhead Forever 35/216, Icy Veins 9.1%'),
(5822,5822,5571,12.037,1,1,'Wowhead Forever 26/216, Icy Veins 16.2%'),
(5822,5822,5572,11.574,1,1,'Wowhead Forever 25/216, Icy Veins 7.6%'),
(5824,5824,805,10.938,1,1,'Wowhead Forever 14/128, Icy Veins 11.5%'),
(5824,5824,828,12.5,1,1,'Wowhead Forever 16/128, Icy Veins 12.5%'),
(5824,5824,5571,18.75,1,1,'Wowhead Forever 24/128, Icy Veins 15.4%'),
(5824,5824,5572,12.5,1,1,'Wowhead Forever 16/128, Icy Veins 14.4%'),
(6109,6109,15415,76.331,1,1,'Wowhead Forever 1032/1352'),
(6907,6907,4306,17.802,1,1,'Wowhead Forever 81/455'),
(6907,6907,7453,12.747,1,1,'Wowhead Forever 58/455'),
(6908,6908,4306,22.222,1,1,'Wowhead Forever 72/324'),
(7797,7797,9479,32.086,1,1,'Wowhead Forever 952/2967, Icy Veins 29.4%'),
(8503,8503,805,12.23,1,1,'Wowhead Forever 17/139'),
(8503,8503,828,15.827,1,1,'Wowhead Forever 22/139'),
(10081,10081,12469,51.829,1,1,'Wowhead Forever 85/164'),
(12397,12397,21371,21.441,1,1,'Wowhead Forever 363/1693'),
(14354,14354,18303,21.429,1,1,'Wowhead Forever 57/266'),
(14354,14354,18304,21.429,1,1,'Wowhead Forever 57/266'),
(14354,14354,18316,22.556,1,1,'Wowhead Forever 60/266'),
(14354,14354,18320,16.917,1,1,'Wowhead Forever 45/266'),
(14431,14431,5571,14.458,1,1,'Wowhead Forever 24/166, Icy Veins 20.3%'),
(14432,14432,828,16.176,1,1,'Wowhead Forever 22/136'),
(14457,14457,7091,38.65,1,1,'Wowhead Forever 63/163'),
(14888,14888,20381,15.046,1,1,'Wowhead Forever 82/545'),
(14889,14889,20381,15.676,1,1,'Wowhead Forever 58/370'),
(14890,14890,20381,14.591,1,1,'Wowhead Forever 82/562'),
(221174,221174,4306,24.64,1,3,'Wowhead Forever 668/2711'),
(221175,221175,4306,24.655,1,3,'Wowhead Forever 697/2827'),
(221176,221176,3175,11.52,1,1,'Wowhead Forever 460/3993'),
(221176,221176,4402,15.202,1,1,'Wowhead Forever 607/3993'),
(221259,221259,4599,12.291,1,1,'Wowhead Forever 763/6208'),
(221260,221260,4460,26.37,1,1,'Wowhead Forever 1482/5620'),
(221260,221260,6444,16.619,1,1,'Wowhead Forever 934/5620'),
(221261,221261,4306,18.582,1,2,'Wowhead Forever 2935/15795'),
(221261,221261,4338,43.71,1,2,'Wowhead Forever 6904/15795'),
(221262,221262,4306,17.34,1,2,'Wowhead Forever 2473/14262'),
(221262,221262,4338,46.319,1,2,'Wowhead Forever 6606/14262'),
(221263,221263,4608,13.189,1,1,'Wowhead Forever 770/5838'),
(221266,221266,4338,32.806,1,2,'Wowhead Forever 477/1454'),
(221267,221267,4306,14.455,1,4,'Wowhead Forever 183/1266'),
(221267,221267,4338,15.64,1,4,'Wowhead Forever 198/1266'),
(221328,221328,3712,37.286,1,1,'Wowhead Forever 3399/9116'),
(221328,221328,4555,50.976,1,1,'Wowhead Forever 4647/9116'),
(221328,221328,4556,47.016,1,1,'Wowhead Forever 4286/9116'),
(221328,221328,7973,31.176,1,1,'Wowhead Forever 2842/9116'),
(222233,222233,4338,17.872,1,4,'Wowhead Forever 42/235'),
(222286,222286,4338,15.385,1,4,'Wowhead Forever 24/156'),
(236496,236496,14047,19.231,1,2,'Wowhead Forever 25/130'),
(236867,236867,14047,23.044,1,2,'Wowhead Forever 324/1406'),
(236874,236874,14047,27.348,1,2,'Wowhead Forever 431/1576'),
(236876,236876,14047,25.273,1,2,'Wowhead Forever 278/1100'),
(249224,249224,3712,39.6,1,1,'Wowhead Forever 594/1500'),
(249224,249224,4555,65.133,1,1,'Wowhead Forever 977/1500'),
(249224,249224,4556,17.267,1,1,'Wowhead Forever 259/1500'),
(249224,249224,7973,17.067,1,1,'Wowhead Forever 256/1500'),
(249229,249229,8948,11.447,2,4,'Wowhead Forever 121/1057'),
(249236,249236,14047,22.628,1,2,'Wowhead Forever 31/137'),
(249474,249474,4584,16.706,1,1,'Wowhead Forever 70/419'),
(255174,255174,5637,15.918,1,1,'Wowhead Forever 124/779, Icy Veins 16.7%'),
(255174,255174,8146,13.094,1,1,'Wowhead Forever 102/779, Icy Veins 12.7%'),
(255174,255174,11393,12.709,1,1,'Wowhead Forever 99/779, Icy Veins 13.7%'),
(255174,255174,11394,15.148,1,1,'Wowhead Forever 118/779, Icy Veins 9.8%'),
(255906,255906,3402,12.642,1,1,'Wowhead Forever 111/878'),
(257915,257915,4306,10.202,1,2,'Wowhead Forever 819/8028, Icy Veins 9.8%'),
(259874,259874,14047,26.642,1,3,'Wowhead Forever 73/274'),
(259875,259875,14047,16.667,1,3,'Wowhead Forever 30/180'),
(259876,259876,14047,23.684,1,3,'Wowhead Forever 27/114'),
(260235,260235,3010,10.341,1,1,'Wowhead Forever 103/996, Icy Veins 7.4%'),
(260443,260443,14047,30.159,1,3,'Wowhead Forever 38/126'),
(260444,260444,14047,28.8,1,3,'Wowhead Forever 36/125'),
(260818,260818,14047,30.841,1,3,'Wowhead Forever 33/107'),
(261771,261771,5128,16.667,1,1,'Wowhead Forever 23/138'),
(261771,261771,5133,21.014,1,1,'Wowhead Forever 29/138'),
(261783,261783,5133,20,1,1,'Wowhead Forever 21/105'),
(261898,261898,4587,14.348,1,2,'Wowhead Forever 33/230'),
(261898,261898,4588,10.87,1,1,'Wowhead Forever 25/230'),
(261898,261898,20015,20,1,1,'Wowhead Forever 46/230'),
(261934,261934,20015,12.316,1,1,'Wowhead Forever 67/544'),
(262117,262117,5128,10.236,1,1,'Wowhead Forever 13/127'),
(262300,262300,14047,12.121,2,4,'Wowhead Forever 20/165'),
(262301,262301,14047,13.725,2,4,'Wowhead Forever 21/153'),
(267182,267182,14047,33.636,1,3,'Wowhead Forever 37/110'),
(271080,271080,805,19.13,1,1,'Wowhead Forever 66/345, Icy Veins 16.5%'),
(271080,271080,828,17.101,1,1,'Wowhead Forever 59/345, Icy Veins 20.4%'),
(271080,271080,5571,14.493,1,1,'Wowhead Forever 50/345, Icy Veins 15.7%'),
(271080,271080,5572,13.333,1,1,'Wowhead Forever 46/345, Icy Veins 16.2%'),
(272307,272307,274964,19.337,1,1,'Wowhead Forever 35/181'),
(272389,272389,11418,14.052,1,1,'Wowhead Forever 343/2441'),
(274300,274300,805,18,1,1,'Wowhead Forever 18/100'),
(274300,274300,828,24,1,1,'Wowhead Forever 24/100'),
(274300,274300,3299,12,1,1,'Wowhead Forever 12/100'),
(274300,274300,5571,23,1,1,'Wowhead Forever 23/100'),
(274300,274300,5572,26,1,1,'Wowhead Forever 26/100'),
(276089,276089,805,17.703,1,1,'Wowhead Forever 37/209'),
(276089,276089,828,18.182,1,1,'Wowhead Forever 38/209'),
(276089,276089,5571,20.574,1,1,'Wowhead Forever 43/209'),
(276089,276089,5572,19.617,1,1,'Wowhead Forever 41/209'),
(276099,276099,805,17.514,1,1,'Wowhead Forever 31/177'),
(276099,276099,828,18.079,1,1,'Wowhead Forever 32/177'),
(276099,276099,5571,17.514,1,1,'Wowhead Forever 31/177'),
(276099,276099,5572,15.819,1,1,'Wowhead Forever 28/177'),
(276105,276105,117,11.765,1,1,'Wowhead Forever 12/102'),
(276105,276105,805,19.608,1,1,'Wowhead Forever 20/102'),
(276105,276105,828,24.51,1,1,'Wowhead Forever 25/102'),
(276105,276105,5571,15.686,1,1,'Wowhead Forever 16/102'),
(276105,276105,5572,16.667,1,1,'Wowhead Forever 17/102'),
(276109,276109,805,16.346,1,1,'Wowhead Forever 17/104'),
(276109,276109,828,13.462,1,1,'Wowhead Forever 14/104'),
(276109,276109,5571,15.385,1,1,'Wowhead Forever 16/104'),
(276109,276109,5572,23.077,1,1,'Wowhead Forever 24/104'),
(276111,276111,805,20.94,1,1,'Wowhead Forever 49/234'),
(276111,276111,828,18.376,1,1,'Wowhead Forever 43/234'),
(276111,276111,5571,17.949,1,1,'Wowhead Forever 42/234'),
(276111,276111,5572,18.376,1,1,'Wowhead Forever 43/234'),
(276180,276180,805,24.852,1,1,'Wowhead Forever 42/169, Icy Veins 21.5%'),
(276180,276180,828,21.302,1,1,'Wowhead Forever 36/169, Icy Veins 26.4%'),
(276180,276180,5571,21.302,1,1,'Wowhead Forever 36/169, Icy Veins 23.9%'),
(276180,276180,5572,17.751,1,1,'Wowhead Forever 30/169, Icy Veins 21.5%'),
(276189,276189,805,15.458,1,1,'Wowhead Forever 81/524, Icy Veins 18.4%'),
(276189,276189,828,22.137,1,1,'Wowhead Forever 116/524, Icy Veins 17.1%'),
(276189,276189,5571,16.412,1,1,'Wowhead Forever 86/524, Icy Veins 14.9%'),
(276189,276189,5572,15.649,1,1,'Wowhead Forever 82/524, Icy Veins 22.7%'),
(276194,276194,805,15.023,1,1,'Wowhead Forever 32/213, Icy Veins 15.4%'),
(276194,276194,828,12.676,1,1,'Wowhead Forever 27/213, Icy Veins 16.0%'),
(276194,276194,5571,14.554,1,1,'Wowhead Forever 31/213, Icy Veins 14.8%'),
(276194,276194,5572,13.615,1,1,'Wowhead Forever 29/213, Icy Veins 13.6%'),
(276198,276198,805,17.838,1,1,'Wowhead Forever 66/370, Icy Veins 21.4%'),
(276198,276198,828,16.486,1,1,'Wowhead Forever 61/370, Icy Veins 12.4%'),
(276198,276198,5571,21.622,1,1,'Wowhead Forever 80/370, Icy Veins 19.9%'),
(276198,276198,5572,16.486,1,1,'Wowhead Forever 61/370, Icy Veins 15.1%');

-- only while the creature still uses that table, no other creature uses it, and the item is not in it yet
DELETE l FROM `everlake_li` l
WHERE NOT EXISTS (SELECT 1 FROM `creature_template_difficulty` d WHERE d.`Entry` = l.`creature` AND d.`DifficultyID` = 0 AND d.`LootID` = l.`loot`)
   OR EXISTS (SELECT 1 FROM `creature_template_difficulty` d WHERE d.`LootID` = l.`loot` AND d.`Entry` <> l.`creature`)
   OR EXISTS (SELECT 1 FROM `creature_loot_template` c WHERE c.`Entry` = l.`loot` AND c.`ItemType` = 0 AND c.`Item` = l.`item`);

INSERT INTO `creature_loot_template` (`Entry`, `ItemType`, `Item`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT l.`loot`, 0, l.`item`, l.`chance`, 0, 1, 0, l.`mn`, l.`mx`, LEFT(l.`note`, 100) FROM `everlake_li` l;
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `k2`, `k3`, `k4`, `file`, `note`)
SELECT 'creature_loot_template', l.`loot`, 0, l.`item`, 0, @EVERLAKE_FILE, l.`note` FROM `everlake_li` l;
DROP TEMPORARY TABLE `everlake_li`;

COMMIT;


-- ===== Everlake 2026_11_28_107_world_everlake_skinning_items_on_live.sql =====
-- Skinnable creatures whose skinning table lacks a hide or leather they give often on live.
-- 2026_11_28_107_world_everlake_skinning_items_on_live.sql: written by hand, not tried in game (2026-11-28).
--
-- 2026_11_28_80 gave skinning loot to creatures with none. This checks the rest: every spawned creature with a
-- SkinLootID (990; none points at an empty table) against Wowhead Forever's skinning tabs (917 have one). An item counts
-- as missing when live gives it in at least 10% of 50 or more skins and the realm's table cannot give it, directly or
-- through reference tables. 10 items on 9 creatures, all fixed here:
--   a) Gray Forest Wolf 1922: Rough Wolf Pelt 247877 in 2,112 of 12,377 skins, on top of the leather (live's items add up
--      to more than its skins), so it goes in as its own roll (GroupId 0). Prowler 118 also gives it on live (617 of
--      14,428), but its table is shared by 20 creatures and is left as it is.
--   b) Tables shared with creatures live skins differently: Jademir Oracle 5317, Verdantine Oracle 12478 and Dreamroarer
--      12497 (table 15412: Green Dragonscale only, live gives mostly Rugged Leather), Stanley 2274 (table 100006, no
--      Light Leather), Blighthound 11885 (table 100003, no Thick Leather) and Sorrow Wing 5928 (table 4015, no Heavy
--      Leather). Each gets a table of its own, id = its entry (free), and the others keep the shared one.
--   c) Tables only they use: The Beast 10430 (Rugged Leather 4-6 only; live gives Thick Leather in 58% of 2,623 skins)
--      and Emeraldon Oracle 12476 (no Worn Dragonscale; 14% on live). Their rows are replaced by live's.
-- New and replaced tables as the realm's own: one group (GroupId 1), one item per skin, each item's share of Wowhead's
-- recorded skins (items seen once left out), stack sizes as Wowhead shows.
-- Left alone: Rothos 5718 skins like the other green dragons, but with 42 skins on record.
-- A creature changes only while it still points at its old table, a new table id is still free, and a replaced table
-- still lacks the missing item. Every added row is recorded in everlake_import_rows. Never edit this file once it is
-- deployed: a later fix is a new file. Running it again changes nothing.

CREATE TEMPORARY TABLE IF NOT EXISTS `everlake_import_rows` (
  `tbl` varchar(64) NOT NULL COMMENT 'world table of the row',
  `k1` bigint NOT NULL COMMENT 'the row''s key, in the table''s primary key order',
  `k2` bigint NOT NULL DEFAULT '0',
  `k3` bigint NOT NULL DEFAULT '0',
  `k4` bigint NOT NULL DEFAULT '0',
  `file` varchar(200) NOT NULL COMMENT 'the update file that added the row',
  `note` varchar(255) NOT NULL DEFAULT '' COMMENT 'the sources that gave it',
  PRIMARY KEY (`tbl`, `k1`, `k2`, `k3`, `k4`),
  KEY `file` (`file`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Rows the Everlake world import added';
SET @EVERLAKE_FILE := '2026_11_28_107_world_everlake_skinning_items_on_live.sql';

START TRANSACTION;

-- a) Gray Forest Wolf: Rough Wolf Pelt as its own roll
INSERT INTO `skinning_loot_template` (`Entry`, `ItemType`, `Item`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT 1922, 0, 247877, 17.064, 0, 1, 0, 1, 1, 'Wowhead Forever 2112/12377 skins'
FROM `creature_template_difficulty` d
WHERE d.`Entry` = 1922 AND d.`DifficultyID` = 0 AND d.`SkinLootID` = 1922
  AND NOT EXISTS (SELECT 1 FROM `creature_template_difficulty` o WHERE o.`SkinLootID` = 1922 AND o.`Entry` <> 1922)
  AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` s WHERE s.`Entry` = 1922 AND s.`ItemType` = 0 AND s.`Item` = 247877);
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `k2`, `k3`, `k4`, `file`, `note`)
SELECT 'skinning_loot_template', 1922, 0, 247877, 0, @EVERLAKE_FILE, 'Wowhead Forever 2112/12377 skins'
FROM `skinning_loot_template` s WHERE s.`Entry` = 1922 AND s.`ItemType` = 0 AND s.`Item` = 247877 AND s.`GroupId` = 0;

-- b) and c) tables from Wowhead Forever's skin counts
DROP TEMPORARY TABLE IF EXISTS `everlake_sk`;
DROP TEMPORARY TABLE IF EXISTS `everlake_sk`;
CREATE TEMPORARY TABLE `everlake_sk` (`creature` INT UNSIGNED NOT NULL, `old_loot` INT UNSIGNED NOT NULL, `item` INT UNSIGNED NOT NULL,
  `chance` FLOAT NOT NULL, `mn` TINYINT UNSIGNED NOT NULL, `mx` TINYINT UNSIGNED NOT NULL, `note` VARCHAR(120) NOT NULL,
  PRIMARY KEY (`creature`, `item`));
INSERT INTO `everlake_sk` (`creature`, `old_loot`, `item`, `chance`, `mn`, `mx`, `note`) VALUES
(5317,15412,8170,64.373,1,2,'Wowhead Forever 421/654 skins'),
(5317,15412,15412,16.514,1,1,'Wowhead Forever 108/654 skins'),
(5317,15412,8165,8.563,1,1,'Wowhead Forever 56/654 skins'),
(5317,15412,4304,5.81,1,2,'Wowhead Forever 38/654 skins'),
(5317,15412,8171,4.74,1,1,'Wowhead Forever 31/654 skins'),
(12478,15412,8170,62.705,1,2,'Wowhead Forever 306/488 skins'),
(12478,15412,15412,18.033,1,1,'Wowhead Forever 88/488 skins'),
(12478,15412,8165,8.607,1,1,'Wowhead Forever 42/488 skins'),
(12478,15412,8171,6.352,1,1,'Wowhead Forever 31/488 skins'),
(12478,15412,4304,4.303,1,2,'Wowhead Forever 21/488 skins'),
(12497,15412,8170,62.069,1,2,'Wowhead Forever 36/58 skins'),
(12497,15412,8165,17.241,1,1,'Wowhead Forever 10/58 skins'),
(12497,15412,15412,13.793,1,1,'Wowhead Forever 8/58 skins'),
(12497,15412,4304,3.448,2,2,'Wowhead Forever 2/58 skins'),
(12497,15412,8171,3.448,1,1,'Wowhead Forever 2/58 skins'),
(2274,100006,2319,53.136,1,1,'Wowhead Forever 305/574 skins'),
(2274,100006,2318,38.502,1,2,'Wowhead Forever 221/574 skins'),
(2274,100006,4232,5.575,1,1,'Wowhead Forever 32/574 skins'),
(2274,100006,783,2.787,1,1,'Wowhead Forever 16/574 skins'),
(11885,100003,8170,82.828,1,2,'Wowhead Forever 82/99 skins'),
(11885,100003,4304,10.101,1,2,'Wowhead Forever 10/99 skins'),
(11885,100003,8171,4.04,1,1,'Wowhead Forever 4/99 skins'),
(11885,100003,8368,3.03,1,1,'Wowhead Forever 3/99 skins'),
(5928,4015,2319,58.228,1,2,'Wowhead Forever 46/79 skins'),
(5928,4015,4234,31.646,1,2,'Wowhead Forever 25/79 skins'),
(5928,4015,4232,5.063,1,1,'Wowhead Forever 4/79 skins'),
(5928,4015,4235,3.797,1,1,'Wowhead Forever 3/79 skins'),
(10430,10430,4304,58.216,1,2,'Wowhead Forever 1527/2623 skins'),
(10430,10430,8170,34.121,1,6,'Wowhead Forever 895/2623 skins'),
(10430,10430,8171,2.897,1,2,'Wowhead Forever 76/2623 skins'),
(10430,10430,8169,2.135,1,1,'Wowhead Forever 56/2623 skins'),
(12476,12476,8170,64.009,1,2,'Wowhead Forever 297/464 skins'),
(12476,12476,15412,14.009,1,1,'Wowhead Forever 65/464 skins'),
(12476,12476,8165,13.578,1,1,'Wowhead Forever 63/464 skins'),
(12476,12476,8171,4.31,1,1,'Wowhead Forever 20/464 skins'),
(12476,12476,4304,4.095,1,2,'Wowhead Forever 19/464 skins');

-- the item each table is missing today
DROP TEMPORARY TABLE IF EXISTS `everlake_sk_ok`;
DROP TEMPORARY TABLE IF EXISTS `everlake_sk_ok`;
CREATE TEMPORARY TABLE `everlake_sk_ok` (`creature` INT UNSIGNED NOT NULL PRIMARY KEY, `old_loot` INT UNSIGNED NOT NULL,
  `missing` INT UNSIGNED NOT NULL);
INSERT INTO `everlake_sk_ok` (`creature`, `old_loot`, `missing`) VALUES
(5317,15412,8170), (12478,15412,8170), (12497,15412,8170), (2274,100006,2318), (11885,100003,4304), (5928,4015,4234),
(10430,10430,4304), (12476,12476,8165);
DELETE o FROM `everlake_sk_ok` o
WHERE NOT EXISTS (SELECT 1 FROM `creature_template_difficulty` d WHERE d.`Entry` = o.`creature` AND d.`DifficultyID` = 0 AND d.`SkinLootID` = o.`old_loot`)
   OR (o.`old_loot` <> o.`creature` AND (EXISTS (SELECT 1 FROM `skinning_loot_template` s WHERE s.`Entry` = o.`creature`)
       OR EXISTS (SELECT 1 FROM `creature_template_difficulty` d WHERE d.`SkinLootID` = o.`creature`)))
   OR (o.`old_loot` = o.`creature` AND (EXISTS (SELECT 1 FROM `creature_template_difficulty` d WHERE d.`SkinLootID` = o.`creature` AND d.`Entry` <> o.`creature`)
       OR EXISTS (SELECT 1 FROM `skinning_loot_template` s WHERE s.`Entry` = o.`creature` AND s.`ItemType` = 0 AND s.`Item` = o.`missing`)));

-- c) replaced tables: their old rows go
DELETE s FROM `skinning_loot_template` s JOIN `everlake_sk_ok` o ON o.`creature` = s.`Entry` AND o.`old_loot` = o.`creature`;
INSERT INTO `skinning_loot_template` (`Entry`, `ItemType`, `Item`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT k.`creature`, 0, k.`item`, k.`chance`, 0, 1, 1, k.`mn`, k.`mx`, LEFT(k.`note`, 100)
FROM `everlake_sk` k JOIN `everlake_sk_ok` o ON o.`creature` = k.`creature`;
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `k2`, `k3`, `k4`, `file`, `note`)
SELECT 'skinning_loot_template', k.`creature`, 0, k.`item`, 0, @EVERLAKE_FILE, k.`note`
FROM `everlake_sk` k JOIN `everlake_sk_ok` o ON o.`creature` = k.`creature`;
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `k2`, `k3`, `k4`, `file`, `note`)
SELECT 'creature_template_difficulty', o.`creature`, 0, 0, 107, @EVERLAKE_FILE, CONCAT('SkinLootID ', o.`old_loot`, ' -> its own table (Wowhead Forever skin counts)')
FROM `everlake_sk_ok` o WHERE o.`old_loot` <> o.`creature`;
UPDATE `creature_template_difficulty` d JOIN `everlake_sk_ok` o ON o.`creature` = d.`Entry` AND o.`old_loot` <> o.`creature`
SET d.`SkinLootID` = o.`creature` WHERE d.`DifficultyID` = 0 AND d.`SkinLootID` = o.`old_loot`;
DROP TEMPORARY TABLE `everlake_sk_ok`;
DROP TEMPORARY TABLE `everlake_sk`;

COMMIT;


-- ===== Everlake 2026_11_28_108_world_everlake_creature_gold_on_live.sql =====
-- Creatures whose money drop is missing or far from what they drop on live.
-- 2026_11_28_108_world_everlake_creature_gold_on_live.sql: written by hand, not tried in game (2026-11-28).
--
-- Rechecked after 2026_11_28_70 (which gave money to 211 creatures with none) against Wowhead Forever's "Worth" (the
-- average money per kill) and Icy Veins' recorded average coin from players' loot windows.
--   a) Still at 0 with a live figure: 117 spawned creatures. 115 are beasts with only Wowhead's Worth, left out as in
--      2026_11_28_70 (Icy Veins records no coin for beasts). Tunk 259256 is left out too: Icy Veins records his loot
--      with no coin. Chieftain Deeproar 259875 (Wowhead 2s 44c, no Icy Veins record) gets money here.
--   b) Gold more than 5x off from Wowhead's Worth: 18 creatures. 7 of them have Icy Veins' coin too, and it agrees with
--      Wowhead: Corrosive Lurker 6219 (realm 1s 64c-2s 19c, live about 30c), Ragglesnout 7354 (25g-127g, live 1g-4s),
--      Necromancer 8553 (1s-1s 36c, live 6s-7s), Croaky 248278 (24c-64c, live 6c-8c), and the Blackmaw Hold Swarming
--      Imp 255247, Blackmaw Champion 255394 and Blackmaw Devotee 277474 (gold inferred when imported, 40c-4s 50c; live
--      9s-15s).
--      Left alone: Warchief Rend Blackhand 10429 and Sewer Fiend 255071, where Icy Veins disagrees with Wowhead, and the
--      9 with Wowhead alone (Lumberjack, Westfall Woodworker, Teremus the Devourer, Flamekin Torcher, Witherbark Speaker,
--      Frostwolf Warrior, Blackwing Technician, Lord Kri, Plagued Gargoyle).
-- Range as 2026_11_28_70: GoldMin 0.345x and GoldMax 1.598x Wowhead's Worth, the realm's own median ratios.
-- Rows change only while their gold is still what this file expects. Every change is recorded in everlake_import_rows.
-- Never edit this file once it is deployed: a later fix is a new file. Running it again changes nothing.

CREATE TEMPORARY TABLE IF NOT EXISTS `everlake_import_rows` (
  `tbl` varchar(64) NOT NULL COMMENT 'world table of the row',
  `k1` bigint NOT NULL COMMENT 'the row''s key, in the table''s primary key order',
  `k2` bigint NOT NULL DEFAULT '0',
  `k3` bigint NOT NULL DEFAULT '0',
  `k4` bigint NOT NULL DEFAULT '0',
  `file` varchar(200) NOT NULL COMMENT 'the update file that added the row',
  `note` varchar(255) NOT NULL DEFAULT '' COMMENT 'the sources that gave it',
  PRIMARY KEY (`tbl`, `k1`, `k2`, `k3`, `k4`),
  KEY `file` (`file`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Rows the Everlake world import added';
SET @EVERLAKE_FILE := '2026_11_28_108_world_everlake_creature_gold_on_live.sql';

START TRANSACTION;

DROP TEMPORARY TABLE IF EXISTS `everlake_gold`;
DROP TEMPORARY TABLE IF EXISTS `everlake_gold`;
CREATE TEMPORARY TABLE `everlake_gold` (`entry` INT UNSIGNED NOT NULL PRIMARY KEY, `old_min` INT UNSIGNED NOT NULL,
  `old_max` INT UNSIGNED NOT NULL, `gmin` INT UNSIGNED NOT NULL, `gmax` INT UNSIGNED NOT NULL, `note` VARCHAR(80) NOT NULL);
INSERT INTO `everlake_gold` VALUES
(259875, 0, 0, 84, 390, 'Wowhead Forever Worth 244'),
(6219, 164, 219, 12, 54, 'Wowhead Forever Worth 34, Icy Veins coin 26'),
(7354, 2544, 12720, 148, 687, 'Wowhead Forever Worth 430, Icy Veins coin 102'),
(8553, 100, 136, 237, 1098, 'Wowhead Forever Worth 687, Icy Veins coin 620'),
(248278, 24, 64, 3, 13, 'Wowhead Forever Worth 8, Icy Veins coin 6'),
(255247, 40, 120, 347, 1606, 'Wowhead Forever Worth 1005, Icy Veins coin 850'),
(255394, 150, 450, 524, 2426, 'Wowhead Forever Worth 1518, Icy Veins coin 910'),
(277474, 40, 120, 491, 2274, 'Wowhead Forever Worth 1423, Icy Veins coin 950');
DELETE g FROM `everlake_gold` g
WHERE NOT EXISTS (SELECT 1 FROM `creature_template_difficulty` d WHERE d.`Entry` = g.`entry` AND d.`DifficultyID` = 0
                  AND d.`GoldMin` = g.`old_min` AND d.`GoldMax` = g.`old_max`);
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `k2`, `k3`, `k4`, `file`, `note`)
SELECT 'creature_template_difficulty', g.`entry`, 108, 0, 0, @EVERLAKE_FILE,
       CONCAT('GoldMin/GoldMax ', g.`old_min`, '/', g.`old_max`, ' -> ', g.`gmin`, '/', g.`gmax`, ' (', g.`note`, ')') FROM `everlake_gold` g;
UPDATE `creature_template_difficulty` d JOIN `everlake_gold` g ON g.`entry` = d.`Entry`
SET d.`GoldMin` = g.`gmin`, d.`GoldMax` = g.`gmax` WHERE d.`DifficultyID` = 0;
DROP TEMPORARY TABLE `everlake_gold`;

COMMIT;


-- ===== Everlake 2026_11_28_109_world_everlake_tame_abilities_on_live.sql =====
-- Tameable beasts that teach a pet ability on live but not on the realm.
-- 2026_11_28_109_world_everlake_tame_abilities_on_live.sql: written by hand, not tried in game (2026-11-28).
--
-- A tamed beast keeps the abilities its classic_pet_tame_spell rows list (Pet::LearnTameSpells), and the hunter learns
-- them from it. Checked: every spawned beast Wowhead Forever marks Tameable and whose "teaches-ability" tab lists pet
-- abilities (pet trainers, which list every rank, left out). 311 match the realm already; 35 lack 41 abilities, added here:
--   Forever's own ranks: Savage Rend (Young Jungle Stalker, Young Lashtail Raptor, the Bloodfen raptors, Venomhide
--   Ravasaur), Web (Carrion Recluse, Carrion Lurker, Venom Mist Lurker, Darkfang Venomspitter, Searing Lava Spider,
--   Highland Lurker), Tendon Rip (Galak Packhound, Blisterpaw Hyena), Dismember (Young Sawtooth Crocolisk), Sonic Blast
--   (Plaguebat, Blind Screecher), Swipe (Ursius, the Hyjal bears, Head Scratcher), Mine! (Carrodin, Hyjal Owl, Marsh
--   Owl), Dust Cloud (Moonstrider) and Trickster's Dance (Rustleaf Fox);
--   Classic ranks: Claw 8 (Ursius), Bite 4/5/7/8, Furious Howl 1 and 4 (Gorefang, Ghostfang Alpha, Old Rusthowl), Shell
--   Shield (Child of Tortolla), Demoralizing Screech 2 (Gharrik), Dash 2 and Prowl 2 (Nightsaber Guardian, Ombassa),
--   Cower 4 (the Wildplains striders).
-- Every spell is in the client's SpellName.db2. Rows the realm already has are kept; every added row is recorded in
-- everlake_import_rows. Never edit this file once it is deployed: a later fix is a new file. Running it again changes nothing.

CREATE TEMPORARY TABLE IF NOT EXISTS `everlake_import_rows` (
  `tbl` varchar(64) NOT NULL COMMENT 'world table of the row',
  `k1` bigint NOT NULL COMMENT 'the row''s key, in the table''s primary key order',
  `k2` bigint NOT NULL DEFAULT '0',
  `k3` bigint NOT NULL DEFAULT '0',
  `k4` bigint NOT NULL DEFAULT '0',
  `file` varchar(200) NOT NULL COMMENT 'the update file that added the row',
  `note` varchar(255) NOT NULL DEFAULT '' COMMENT 'the sources that gave it',
  PRIMARY KEY (`tbl`, `k1`, `k2`, `k3`, `k4`),
  KEY `file` (`file`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Rows the Everlake world import added';
SET @EVERLAKE_FILE := '2026_11_28_109_world_everlake_tame_abilities_on_live.sql';

START TRANSACTION;

DROP TEMPORARY TABLE IF EXISTS `everlake_tame`;
DROP TEMPORARY TABLE IF EXISTS `everlake_tame`;
CREATE TEMPORARY TABLE `everlake_tame` (`creature` INT UNSIGNED NOT NULL, `spell` INT UNSIGNED NOT NULL, PRIMARY KEY (`creature`, `spell`));
INSERT INTO `everlake_tame` (`creature`, `spell`) VALUES
(854, 1265067),
(856, 1265066),
(949, 1265878),
(1084, 1264927),
(1821, 1265881),
(1822, 1265881),
(4250, 1265039),
(4352, 1265067),
(4355, 1265067),
(4414, 1265880),
(5426, 1265040),
(5858, 1265881),
(6508, 1265069),
(8600, 1264481),
(10806, 3009),
(10806, 1264502),
(12431, 24604),
(211965, 1265055),
(213795, 24577),
(244525, 1264501),
(244530, 1264501),
(249053, 1265058),
(249224, 17260),
(249224, 26064),
(249225, 17261),
(249225, 24597),
(249474, 1310612),
(249493, 23109),
(249493, 24452),
(251199, 1264502),
(255174, 1264481),
(258522, 17258),
(259054, 1755),
(259055, 1755),
(260804, 17257),
(260804, 1265878),
(263315, 23109),
(263935, 17261),
(263935, 24597),
(272389, 1265056),
(272391, 1265903);
DELETE x FROM `everlake_tame` x
WHERE EXISTS (SELECT 1 FROM `classic_pet_tame_spell` s WHERE s.`CreatureEntry` = x.`creature` AND s.`SpellId` = x.`spell`);

INSERT INTO `classic_pet_tame_spell` (`CreatureEntry`, `SpellId`) SELECT x.`creature`, x.`spell` FROM `everlake_tame` x;
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `k2`, `k3`, `k4`, `file`, `note`)
SELECT 'classic_pet_tame_spell', x.`creature`, x.`spell`, 0, 0, @EVERLAKE_FILE, 'Wowhead Forever teaches-ability tab' FROM `everlake_tame` x;
DROP TEMPORARY TABLE `everlake_tame`;

COMMIT;


-- ===== Everlake 2026_11_28_110_world_everlake_ambient_spawns_on_live.sql =====
-- Forever creatures live shows in the world that have a template on the realm but no spawn at all.
-- 2026_11_28_110_world_everlake_ambient_spawns_on_live.sql: written by hand, not tried in game (2026-11-28).
--
-- Found: 489 creatures with a template, Wowhead Forever map points and Icy Veins sightings, but no spawn row. 339 are
-- brought in by a script, a spell or an event (VMaNGOS never spawns them, the core's C++ scripts or SmartAI summon them,
-- or Wowhead lists them as summoned) and are left alone. Of the other 150, only plain wildlife and hostile camps are
-- spawned here, where Wowhead's React line matches the realm's faction: 15 creatures, 353 spawns.
--   Critters (faction 7): Arbor Tarantula 217588 (Stranglethorn), Hay Weevil 217589 (Arathi farms), Flesh Picker 217590
--   (Desolace). Hostile: Noxious Slime 243509 (Hyjal), Rumbler 248463 (Elwynn), Bristleback Snortsnout 253529, Desolace
--   Bone Worm 254490, Bear 263681 and Outcast Necrokhan 253275 (Desolace), Venomweb Spitter 270664 and Coyote Prowler
--   259263 (Forever's zone 16591), Bloodwing Bat 277881 (Hillsbrad), Syndicate Smuggler 267065 (Arathi), Twilight
--   Laborer 276078 (Searing Gorge), Methuselah Crab 272377 (Swamp of Sorrows coast).
-- Left for later: friendly NPCs whose template has a placeholder hostile faction (Dockhand, the Dalaran service NPCs,
-- sentries, scouts), event or phase groups (the Ravaging elementals, Furious and Enraged guards, Farholde, Rog'mar and
-- Twilight war camps, mana rifts, Plague Zombies) and named rares.
-- Positions: Wowhead Forever's map points turned into world coordinates and ground heights by the tracker's
-- tools/height.py from the server's maps and vmaps (the nearest realm spawn within 20 yards as height hint; a roof
-- more than 15 yards over the ground falls back to the ground). Points within 6 yards are one spawn. Each wanders 5
-- yards, respawns in 5 minutes.
-- Loot: Venomweb Spitter, Twilight Laborer and Bloodwing Bat had none; tables from Wowhead Forever's kill counts (items in
-- 1% of kills or more). Money: Noxious Slime, Syndicate Smuggler and Twilight Laborer, where Wowhead's Worth and Icy
-- Veins' coin agree, ranged as 2026_11_28_70.
-- Spawns go in only while the creature still has no spawn and the guid is free (guids 920095000-920095352). Every
-- added row is recorded in everlake_import_rows. Never edit this file once it is deployed: a later fix is a new file.
-- Running it again changes nothing.

CREATE TEMPORARY TABLE IF NOT EXISTS `everlake_import_rows` (
  `tbl` varchar(64) NOT NULL COMMENT 'world table of the row',
  `k1` bigint NOT NULL COMMENT 'the row''s key, in the table''s primary key order',
  `k2` bigint NOT NULL DEFAULT '0',
  `k3` bigint NOT NULL DEFAULT '0',
  `k4` bigint NOT NULL DEFAULT '0',
  `file` varchar(200) NOT NULL COMMENT 'the update file that added the row',
  `note` varchar(255) NOT NULL DEFAULT '' COMMENT 'the sources that gave it',
  PRIMARY KEY (`tbl`, `k1`, `k2`, `k3`, `k4`),
  KEY `file` (`file`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Rows the Everlake world import added';
SET @EVERLAKE_FILE := '2026_11_28_110_world_everlake_ambient_spawns_on_live.sql';

START TRANSACTION;

-- spawns
DROP TEMPORARY TABLE IF EXISTS `everlake_sp`;
DROP TEMPORARY TABLE IF EXISTS `everlake_sp`;
CREATE TEMPORARY TABLE `everlake_sp` (`guid` BIGINT UNSIGNED NOT NULL PRIMARY KEY, `id` INT UNSIGNED NOT NULL, `map` SMALLINT UNSIGNED NOT NULL,
  `x` FLOAT NOT NULL, `y` FLOAT NOT NULL, `z` FLOAT NOT NULL, `o` FLOAT NOT NULL);
INSERT INTO `everlake_sp` (`guid`, `id`, `map`, `x`, `y`, `z`, `o`) VALUES
(920095000, 217588, 0, -11951.52, -561.39, 15.69, 0.0),
(920095001, 217588, 0, -11960.02, -574.15, 16.98, 2.4),
(920095002, 217588, 0, -12104.67, -599.68, 15.08, 4.7999),
(920095003, 217588, 0, -11994.06, -650.73, 20.23, 0.9167),
(920095004, 217588, 0, -12002.57, -663.49, 20.03, 3.3167),
(920095005, 217588, 0, -12113.17, -676.25, 17.83, 5.7166),
(920095006, 217588, 0, -12113.17, -689.02, 19.64, 1.8334),
(920095007, 217588, 0, -12147.21, -689.02, 15.65, 4.2333),
(920095008, 217589, 0, -814.93, -1968.27, 34.14, 0.3501),
(920095009, 217589, 0, -819.73, -1975.47, 34.13, 2.7501),
(920095010, 217589, 0, -762.13, -1982.67, 34.59, 5.15),
(920095011, 217589, 0, -877.33, -2025.87, 34.49, 1.2668),
(920095012, 217589, 0, -1059.73, -2810.67, 43.38, 3.6668),
(920095013, 217589, 0, -1054.93, -2817.87, 42.12, 6.0667),
(920095014, 217589, 0, -1088.53, -2918.67, 42.8, 2.1835),
(920095015, 217589, 0, -1501.33, -3012.27, 12.82, 4.5835),
(920095016, 217589, 0, -1458.13, -3069.87, 12.79, 0.7002),
(920095017, 217589, 0, -1467.73, -3069.87, 13.12, 3.1002),
(920095018, 217589, 0, -1472.53, -3113.07, 14.04, 5.5002),
(920095019, 217589, 0, -1477.33, -3120.27, 14.09, 1.6169),
(920095020, 217590, 1, -1298.7, 2030.37, 51.11, 4.0169),
(920095021, 217590, 1, -1220.75, 1985.42, 50.21, 0.1337),
(920095022, 217590, 1, -1322.68, 1985.42, 50.15, 2.5336),
(920095023, 217590, 1, -1286.71, 1931.47, 51.1, 4.9336),
(920095024, 217590, 1, -1340.67, 1922.47, 50.14, 1.0504),
(920095025, 217590, 1, -1340.67, 1913.48, 50.19, 3.4503),
(920095026, 217590, 1, -1262.72, 1895.5, 50.14, 5.8503),
(920095027, 217590, 1, -1292.7, 1886.51, 50.93, 1.9671),
(920095028, 217590, 1, -1304.7, 1877.52, 50.17, 4.367),
(920095029, 217590, 1, -1286.71, 1868.52, 50.32, 0.4838),
(920095030, 217590, 1, -1238.74, 1859.53, 57.24, 2.8838),
(920095031, 217590, 1, -1250.73, 1859.53, 50.14, 5.2837),
(920095032, 217590, 1, -1322.68, 1850.54, 51.08, 1.4005),
(920095033, 217590, 1, -1400.63, 1823.57, 54.09, 3.8005),
(920095034, 217590, 1, -1424.61, 1805.58, 50.14, 6.2004),
(920095035, 243509, 1, 4443.24, -2305.14, 1118.65, 2.3172),
(920095036, 243509, 1, 4440.93, -2378.07, 1079.56, 4.7172),
(920095037, 243509, 1, 4554.34, -2398.91, 1100.17, 0.8339),
(920095038, 243509, 1, 4422.41, -2412.8, 1091.4, 3.2339),
(920095039, 243509, 1, 4565.91, -2423.22, 1099.09, 5.6338),
(920095040, 243509, 1, 4417.78, -2423.22, 1091.4, 1.7506),
(920095041, 243509, 1, 4549.71, -2440.58, 1100.11, 4.1506),
(920095042, 243509, 1, 4399.26, -2444.05, 1060.86, 0.2674),
(920095043, 243509, 1, 4561.29, -2454.47, 1099.93, 2.6673),
(920095044, 243509, 1, 4373.8, -2454.47, 1091.4, 5.0673),
(920095045, 243509, 1, 4424.72, -2457.95, 1060.55, 1.184),
(920095046, 243509, 1, 4343.71, -2464.89, 1081.55, 3.584),
(920095047, 243509, 1, 4350.66, -2475.31, 1087.33, 5.984),
(920095048, 243509, 1, 4582.12, -2485.73, 1103.3, 2.1007),
(920095049, 243509, 1, 4329.83, -2496.15, 1094.51, 4.5007),
(920095050, 243509, 1, 4600.63, -2510.04, 1103.39, 0.6175),
(920095051, 243509, 1, 4332.14, -2513.51, 1096.19, 3.0174),
(920095052, 243509, 1, 4575.17, -2516.99, 1100.75, 5.4174),
(920095053, 243509, 1, 4589.06, -2537.82, 1095.51, 1.5342),
(920095054, 243509, 1, 4577.49, -2548.24, 1095.51, 3.9341),
(920095055, 243509, 1, 4366.86, -2555.19, 1111.53, 0.0509),
(920095056, 243509, 1, 4401.58, -2562.13, 1096.28, 2.4509),
(920095057, 243509, 1, 4394.64, -2562.13, 1097.14, 4.8508),
(920095058, 243509, 1, 4498.79, -2565.61, 1096.28, 0.9676),
(920095059, 243509, 1, 4471.02, -2565.61, 1108.05, 3.3676),
(920095060, 243509, 1, 4558.97, -2572.55, 1095.51, 5.7675),
(920095061, 243509, 1, 4535.82, -2572.55, 1095.51, 1.8843),
(920095062, 243509, 1, 4468.7, -2572.55, 1108.56, 4.2843),
(920095063, 243509, 1, 4521.94, -2579.5, 1095.51, 0.401),
(920095064, 243509, 1, 4362.23, -2579.5, 1116.73, 2.801),
(920095065, 243509, 1, 4510.36, -2589.92, 1095.51, 5.201),
(920095066, 243509, 1, 4390.01, -2589.92, 1096.37, 1.3177),
(920095067, 243509, 1, 4431.67, -2593.39, 1096.12, 3.7177),
(920095068, 243509, 1, 4443.24, -2596.86, 1096.82, 6.1176),
(920095069, 243509, 1, 4417.78, -2600.34, 1096.46, 2.2344),
(920095070, 243509, 1, 4445.56, -2607.28, 1096.06, 4.6344),
(920095071, 243509, 1, 4584.43, -2610.75, 1129.2, 0.7512),
(920095072, 243509, 1, 4480.27, -2617.7, 1106.46, 3.1511),
(920095073, 243509, 1, 4433.98, -2631.59, 1110.84, 5.5511),
(920095074, 243509, 1, 4517.31, -2635.06, 1122.48, 1.6679),
(920095075, 243509, 1, 4433.98, -2642.01, 1117.53, 4.0678),
(920095076, 243509, 1, 4512.68, -2645.48, 1121.72, 0.1846),
(920095077, 243509, 1, 4498.79, -2652.43, 1122.71, 2.5845),
(920095078, 243509, 1, 4593.69, -3121.27, 995.8, 4.9845),
(920095079, 248463, 0, -9761.16, 154.02, 52.94, 1.1013),
(920095080, 248463, 0, -9795.88, 133.2, 50.75, 3.5012),
(920095081, 248463, 0, -9740.33, 112.37, 47.14, 5.9012),
(920095082, 248463, 0, -9802.82, 108.9, 45.35, 2.018),
(920095083, 248463, 0, -9791.25, 91.55, 42.95, 4.4179),
(920095084, 248463, 0, -9066.78, -543.61, 163.8, 0.5347),
(920095085, 248463, 0, -9057.53, -547.08, 188.89, 2.9347),
(920095086, 248463, 0, -9089.93, -567.91, 156.1, 5.3346),
(920095087, 248463, 0, -9027.44, -578.32, 253.11, 1.4514),
(920095088, 248463, 0, -9124.65, -581.79, 120.73, 3.8514),
(920095089, 248463, 0, -9073.73, -592.2, 170.51, 6.2513),
(920095090, 248463, 0, -9152.42, -592.2, 82.35, 2.3681),
(920095091, 248463, 0, -9055.21, -595.67, 197.68, 4.7681),
(920095092, 248463, 0, -9170.94, -599.15, 62.73, 0.8848),
(920095093, 248463, 0, -9191.77, -609.56, 61.12, 3.2848),
(920095094, 248463, 0, -9201.03, -613.03, 60.55, 5.6848),
(920095095, 253275, 1, -3001.53, 1442.8, 80.28, 1.8015),
(920095096, 253275, 1, -2968.73, 1434.6, 68.35, 4.2015),
(920095097, 253275, 1, -2922.27, 1410.0, 65.32, 0.3183),
(920095098, 253275, 1, -2881.27, 1393.6, 63.93, 2.7182),
(920095099, 253275, 1, -2948.23, 1391.55, 59.4, 5.1182),
(920095100, 253275, 1, -3094.47, 1319.8, 115.86, 1.235),
(920095101, 253275, 1, -3089.0, 1307.5, 109.78, 3.6349),
(920095102, 253275, 1, -3017.93, 1221.4, 73.54, 6.0349),
(920095103, 253275, 1, -3058.93, 1172.2, 91.86, 2.1517),
(920095104, 253275, 1, -3080.8, 1151.7, 114.34, 4.5516),
(920095105, 253275, 1, -2998.8, 1131.2, 92.74, 0.6684),
(920095106, 253275, 1, -3064.4, 1125.05, 129.82, 3.0683),
(920095107, 253275, 1, -3042.53, 1106.6, 111.49, 5.4683),
(920095108, 253275, 1, -3042.53, 1045.1, 112.18, 1.5851),
(920095109, 253275, 1, -3039.8, 1032.8, 107.97, 3.985),
(920095110, 253529, 1, -2146.0, 790.9, 149.61, 0.1018),
(920095111, 253529, 1, -2143.27, 784.75, 148.78, 2.5018),
(920095112, 253529, 1, -2238.93, 780.65, 142.0, 4.9017),
(920095113, 253529, 1, -2189.73, 725.3, 143.58, 1.0185),
(920095114, 253529, 1, -2189.73, 719.15, 143.15, 3.4185),
(920095115, 253529, 1, -2207.5, 715.05, 144.88, 5.8184),
(920095116, 253529, 1, -2208.87, 686.35, 144.95, 1.9352),
(920095117, 253529, 1, -2214.33, 682.25, 145.07, 4.3352),
(920095118, 253529, 1, -2204.77, 659.7, 148.17, 0.4519),
(920095119, 253529, 1, -2221.17, 653.55, 149.51, 2.8519),
(920095120, 253529, 1, -2219.8, 647.4, 150.5, 5.2519),
(920095121, 253529, 1, -2236.2, 645.35, 151.02, 1.3686),
(920095122, 253529, 1, -2215.7, 633.05, 153.41, 3.7686),
(920095123, 253529, 1, -2314.1, 628.95, 148.7, 6.1686),
(920095124, 253529, 1, -2221.17, 620.75, 156.56, 2.2853),
(920095125, 253529, 1, -2329.13, 616.65, 141.5, 4.6853),
(920095126, 253529, 1, -2215.7, 610.5, 159.71, 0.8021),
(920095127, 253529, 1, -2334.6, 610.5, 138.88, 3.202),
(920095128, 253529, 1, -2301.8, 608.45, 145.5, 5.602),
(920095129, 253529, 1, -2376.97, 606.4, 137.54, 1.7188),
(920095130, 253529, 1, -2392.0, 606.4, 138.6, 4.1187),
(920095131, 253529, 1, -2274.47, 602.3, 153.57, 0.2355),
(920095132, 253529, 1, -2267.63, 600.25, 154.82, 2.6355),
(920095133, 253529, 1, -2294.97, 600.25, 147.88, 5.0354),
(920095134, 253529, 1, -2314.1, 600.25, 141.87, 1.1522),
(920095135, 253529, 1, -2286.77, 598.2, 150.81, 3.5521),
(920095136, 253529, 1, -2359.2, 598.2, 136.38, 5.9521),
(920095137, 253529, 1, -2253.97, 596.15, 158.03, 2.0689),
(920095138, 253529, 1, -2230.73, 594.1, 162.18, 4.4688),
(920095139, 253529, 1, -2212.97, 592.05, 164.15, 0.5856),
(920095140, 253529, 1, -2245.77, 590.0, 160.67, 2.9856),
(920095141, 253529, 1, -2199.3, 581.8, 166.47, 5.3855),
(920095142, 253529, 1, -2214.33, 579.75, 165.45, 1.5023),
(920095143, 253529, 1, -2189.73, 569.5, 167.09, 3.9023),
(920095144, 253529, 1, -2370.13, 561.3, 162.17, 0.019),
(920095145, 253529, 1, -2371.5, 553.1, 161.95, 2.419),
(920095146, 253529, 1, -2212.97, 549.0, 167.47, 4.819),
(920095147, 253529, 1, -2174.7, 544.9, 170.4, 0.9357),
(920095148, 253529, 1, -2222.53, 540.8, 173.61, 3.3357),
(920095149, 253529, 1, -2361.93, 532.6, 170.33, 5.7357),
(920095150, 253529, 1, -2173.33, 528.5, 174.34, 1.8524),
(920095151, 253529, 1, -2212.97, 524.4, 174.22, 4.2524),
(920095152, 253529, 1, -2334.6, 522.35, 171.59, 0.3692),
(920095153, 253529, 1, -2180.17, 514.15, 175.42, 2.7691),
(920095154, 253529, 1, -2331.87, 514.15, 176.91, 5.1691),
(920095155, 254490, 1, -2290.87, 1118.9, 105.26, 1.2859),
(920095156, 254490, 1, -2323.67, 1090.2, 108.75, 3.6858),
(920095157, 254490, 1, -2338.7, 1077.9, 110.2, 6.0858),
(920095158, 254490, 1, -2344.17, 1073.8, 111.74, 2.2026),
(920095159, 254490, 1, -2229.37, 995.9, 99.5, 4.6025),
(920095160, 254490, 1, -2236.2, 975.4, 98.79, 0.7193),
(920095161, 254490, 1, -2218.43, 973.35, 99.82, 3.1193),
(920095162, 254490, 1, -2217.07, 967.2, 100.08, 5.5192),
(920095163, 254490, 1, -2234.83, 950.8, 104.77, 1.636),
(920095164, 254490, 1, -2212.97, 895.45, 111.07, 4.036),
(920095165, 254490, 1, -2225.27, 877.0, 115.24, 0.1527),
(920095166, 254490, 1, -2211.6, 870.85, 116.8, 2.5527),
(920095167, 254490, 1, -2212.97, 862.65, 119.39, 4.9526),
(920095168, 254490, 1, -2215.7, 838.05, 125.46, 1.0694),
(920095169, 254490, 1, -2229.37, 811.4, 130.65, 3.4694),
(920095170, 254490, 1, -2240.3, 811.4, 129.9, 5.8693),
(920095171, 254490, 1, -2535.5, 807.3, 98.14, 1.9861),
(920095172, 254490, 1, -2238.93, 799.1, 134.45, 4.3861),
(920095173, 254490, 1, -2523.2, 799.1, 103.59, 0.5028),
(920095174, 254490, 1, -2517.73, 795.0, 106.06, 2.9028),
(920095175, 254490, 1, -2505.43, 782.7, 110.04, 5.3028),
(920095176, 254490, 1, -2482.2, 772.45, 117.65, 1.4195),
(920095177, 254490, 1, -2419.33, 768.35, 125.29, 3.8195),
(920095178, 254490, 1, -2461.7, 766.3, 120.38, 6.2195),
(920095179, 254490, 1, -2419.33, 762.2, 125.33, 2.3362),
(920095180, 254490, 1, -2472.63, 758.1, 122.06, 4.7362),
(920095181, 254490, 1, -2461.7, 754.0, 122.81, 0.853),
(920095182, 254490, 1, -2232.1, 731.45, 149.07, 3.2529),
(920095183, 259263, 0, -8639.47, -4525.22, 13.11, 5.6529),
(920095184, 259263, 0, -8652.4, -4530.07, 13.32, 1.7697),
(920095185, 259263, 0, -8739.7, -4530.07, 12.26, 4.1696),
(920095186, 259263, 0, -8642.7, -4534.92, 13.68, 0.2864),
(920095187, 259263, 0, -8668.57, -4534.92, 13.19, 2.6864),
(920095188, 259263, 0, -8742.93, -4559.17, 13.8, 5.0863),
(920095189, 259263, 0, -8765.57, -4588.27, 19.63, 1.2031),
(920095190, 263681, 1, -2769.2, 1120.95, 93.37, 3.6031),
(920095191, 263681, 1, -2762.37, 1112.75, 94.25, 6.003),
(920095192, 263681, 1, -2741.87, 1096.35, 96.69, 2.1198),
(920095193, 263681, 1, -2747.33, 1065.6, 102.48, 4.5198),
(920095194, 263681, 1, -2761.0, 1065.6, 116.45, 0.6365),
(920095195, 263681, 1, -2777.4, 1063.55, 106.25, 3.0365),
(920095196, 263681, 1, -2655.77, 1061.5, 97.18, 5.4364),
(920095197, 263681, 1, -2717.27, 1061.5, 97.94, 1.5532),
(920095198, 263681, 1, -2807.47, 1061.5, 132.4, 3.9532),
(920095199, 263681, 1, -2584.7, 1057.4, 111.45, 0.07),
(920095200, 263681, 1, -2732.3, 1057.4, 101.28, 2.4699),
(920095201, 263681, 1, -2791.07, 1057.4, 129.08, 4.8699),
(920095202, 263681, 1, -2812.93, 1057.4, 132.4, 0.9867),
(920095203, 263681, 1, -2579.23, 1047.15, 113.65, 3.3866),
(920095204, 263681, 1, -2710.43, 1043.05, 97.75, 5.7866),
(920095205, 263681, 1, -2732.3, 1036.9, 100.66, 1.9033),
(920095206, 263681, 1, -2721.37, 1032.8, 99.32, 4.3033),
(920095207, 263681, 1, -2687.2, 1030.75, 93.39, 0.4201),
(920095208, 263681, 1, -2629.8, 1026.65, 98.56, 2.82),
(920095209, 263681, 1, -2654.4, 1022.55, 93.37, 5.22),
(920095210, 263681, 1, -2638.0, 1014.35, 94.93, 1.3368),
(920095211, 263681, 1, -2754.17, 1010.25, 102.9, 3.7367),
(920095212, 263681, 1, -2711.8, 1008.2, 95.37, 6.1367),
(920095213, 263681, 1, -2601.1, 1002.05, 113.8, 2.2535),
(920095214, 263681, 1, -2674.9, 1002.05, 87.1, 4.6534),
(920095215, 263681, 1, -2730.93, 1002.05, 98.61, 0.7702),
(920095216, 263681, 1, -2648.93, 995.9, 91.43, 3.1702),
(920095217, 263681, 1, -2659.87, 995.9, 88.18, 5.5701),
(920095218, 263681, 1, -2720.0, 993.85, 94.09, 1.6869),
(920095219, 263681, 1, -2658.5, 989.75, 88.79, 4.0869),
(920095220, 263681, 1, -2676.27, 985.65, 86.22, 0.2036),
(920095221, 263681, 1, -2584.7, 965.15, 134.57, 2.6036),
(920095222, 263681, 1, -2674.9, 963.1, 82.5, 5.0036),
(920095223, 263681, 1, -2666.7, 950.8, 83.54, 1.1203),
(920095224, 263681, 1, -2713.17, 948.75, 87.19, 3.5203),
(920095225, 263681, 1, -2685.83, 942.6, 81.89, 5.9202),
(920095226, 263681, 1, -2672.17, 938.5, 80.27, 2.037),
(920095227, 263681, 1, -2706.33, 938.5, 84.4, 4.437),
(920095228, 263681, 1, -2735.03, 934.4, 87.99, 0.5538),
(920095229, 263681, 1, -2666.7, 926.2, 79.92, 2.9537),
(920095230, 263681, 1, -2711.8, 926.2, 83.1, 5.3537),
(920095231, 263681, 1, -2691.3, 924.15, 80.39, 1.4705),
(920095232, 263681, 1, -2730.93, 920.05, 83.93, 3.8704),
(920095233, 263681, 1, -2576.5, 915.95, 110.28, 6.2704),
(920095234, 263681, 1, -2743.23, 915.95, 84.26, 2.3871),
(920095235, 263681, 1, -2706.33, 903.65, 77.92, 4.7871),
(920095236, 263681, 1, -2747.33, 903.65, 85.09, 0.9039),
(920095237, 263681, 1, -2666.7, 899.55, 79.38, 3.3038),
(920095238, 263681, 1, -2648.93, 893.4, 82.68, 5.7038),
(920095239, 263681, 1, -2756.9, 893.4, 86.14, 1.8206),
(920095240, 263681, 1, -2714.53, 891.35, 76.54, 4.2205),
(920095241, 263681, 1, -2651.67, 885.2, 81.09, 0.3373),
(920095242, 263681, 1, -2763.73, 885.2, 86.86, 2.7373),
(920095243, 263681, 1, -2715.9, 883.15, 76.58, 5.1372),
(920095244, 263681, 1, -2950.97, 883.15, 124.74, 1.254),
(920095245, 263681, 1, -2669.43, 881.1, 79.55, 3.654),
(920095246, 263681, 1, -2934.57, 881.1, 120.74, 6.0539),
(920095247, 263681, 1, -2767.83, 877.0, 85.76, 2.1707),
(920095248, 263681, 1, -2800.63, 872.9, 86.85, 4.5707),
(920095249, 263681, 1, -2726.83, 870.85, 76.43, 0.6874),
(920095250, 263681, 1, -2707.7, 868.8, 76.7, 3.0874),
(920095251, 263681, 1, -2777.4, 862.65, 83.01, 5.4874),
(920095252, 263681, 1, -2653.03, 860.6, 76.81, 1.6041),
(920095253, 263681, 1, -2695.4, 860.6, 77.76, 4.0041),
(920095254, 263681, 1, -2827.97, 860.6, 89.92, 0.1209),
(920095255, 263681, 1, -2788.33, 854.45, 82.24, 2.5208),
(920095256, 263681, 1, -2642.1, 852.4, 77.6, 4.9208),
(920095257, 263681, 1, -2950.97, 848.3, 110.81, 1.0376),
(920095258, 263681, 1, -2633.9, 842.15, 77.34, 3.4375),
(920095259, 263681, 1, -2747.33, 836.0, 83.99, 5.8375),
(920095260, 263681, 1, -2756.9, 831.9, 83.94, 1.9543),
(920095261, 263681, 1, -2743.23, 825.75, 85.92, 4.3542),
(920095262, 263681, 1, -2859.4, 758.1, 107.71, 0.471),
(920095263, 263681, 1, -2881.27, 758.1, 106.3, 2.8709),
(920095264, 263681, 1, -2978.3, 756.05, 119.23, 5.2709),
(920095265, 263681, 1, -2888.1, 737.6, 111.37, 1.3877),
(920095266, 267065, 0, -1150.93, -1421.07, 58.15, 3.7876),
(920095267, 267065, 0, -1160.53, -1421.07, 59.31, 6.1876),
(920095268, 267065, 0, -1196.53, -1421.07, 62.7, 2.3044),
(920095269, 267065, 0, -1117.33, -1428.27, 56.4, 4.7043),
(920095270, 267065, 0, -1150.93, -1428.27, 57.48, 0.8211),
(920095271, 267065, 0, -1102.93, -1435.47, 56.04, 3.2211),
(920095272, 267065, 0, -1203.73, -1442.67, 60.48, 5.621),
(920095273, 267065, 0, -1078.93, -1457.07, 54.92, 1.7378),
(920095274, 267065, 0, -1054.93, -1464.27, 53.65, 4.1378),
(920095275, 267065, 0, -1150.93, -1464.27, 54.43, 0.2545),
(920095276, 267065, 0, -1174.93, -1464.27, 55.41, 2.6545),
(920095277, 270664, 0, -8474.57, -3676.47, 44.72, 5.0545),
(920095278, 270664, 0, -8523.07, -3686.17, 41.18, 1.1712),
(920095279, 270664, 0, -8503.67, -3705.57, 39.25, 3.5712),
(920095280, 270664, 0, -8571.57, -3705.57, 36.05, 5.9712),
(920095281, 270664, 0, -8548.93, -3715.27, 37.39, 2.0879),
(920095282, 270664, 0, -8561.87, -3715.27, 35.09, 4.4879),
(920095283, 270664, 0, -8584.5, -3715.27, 35.66, 0.6047),
(920095284, 270664, 0, -8354.93, -3734.67, 45.83, 3.0046),
(920095285, 270664, 0, -8374.33, -3744.37, 44.12, 5.4046),
(920095286, 270664, 0, -8432.53, -3749.22, 42.65, 1.5214),
(920095287, 270664, 0, -8616.83, -3749.22, 38.23, 3.9213),
(920095288, 270664, 0, -8361.4, -3763.77, 42.23, 0.0381),
(920095289, 270664, 0, -8484.27, -3763.77, 38.38, 2.4381),
(920095290, 270664, 0, -8493.97, -3763.77, 36.34, 4.838),
(920095291, 270664, 0, -8351.7, -3773.47, 41.54, 0.9548),
(920095292, 270664, 0, -8403.43, -3783.17, 45.05, 3.3548),
(920095293, 270664, 0, -8542.47, -3783.17, 33.38, 5.7547),
(920095294, 270664, 0, -8416.37, -3812.27, 44.7, 1.8715),
(920095295, 270664, 0, -8335.53, -3821.97, 44.25, 4.2714),
(920095296, 270664, 0, -8422.83, -3821.97, 45.97, 0.3882),
(920095297, 272377, 0, -10981.79, -3934.05, 32.88, 2.7882),
(920095298, 272377, 0, -11073.54, -3934.05, 10.22, 5.1881),
(920095299, 272377, 0, -11082.72, -3961.58, 0.53, 1.3049),
(920095300, 272377, 0, -11006.26, -4016.63, 25.54, 3.7049),
(920095301, 272377, 0, -11102.6, -4016.63, -7.73, 6.1048),
(920095302, 272377, 0, -11122.47, -4018.92, -10.51, 2.2216),
(920095303, 272377, 0, -11085.77, -4023.51, 0.0, 4.6216),
(920095304, 272377, 0, -11075.07, -4028.1, 3.46, 0.7383),
(920095305, 272377, 0, -11018.49, -4030.39, 17.83, 3.1383),
(920095306, 272377, 0, -11027.67, -4044.15, 9.54, 5.5383),
(920095307, 272377, 0, -11036.84, -4044.15, 7.84, 1.655),
(920095308, 272377, 0, -11052.13, -4048.74, 4.57, 4.055),
(920095309, 272377, 0, -11030.72, -4053.33, 5.03, 0.1718),
(920095310, 272377, 0, -11058.25, -4076.27, -0.9, 2.5717),
(920095311, 272377, 0, -11127.06, -4131.32, -6.2, 4.9717),
(920095312, 272377, 0, -11134.71, -4142.79, 0.0, 1.0885),
(920095313, 272377, 0, -11122.47, -4246.0, 0.0, 3.4884),
(920095314, 276078, 0, -7260.25, -791.48, 294.47, 5.8884),
(920095315, 276078, 0, -7287.02, -791.48, 294.8, 2.0052),
(920095316, 276078, 0, -7278.1, -795.94, 294.44, 4.4051),
(920095317, 276078, 0, -7236.45, -862.88, 292.81, 0.5219),
(920095318, 276078, 0, -7230.5, -880.73, 297.08, 2.9219),
(920095319, 276078, 0, -7272.15, -898.58, 271.94, 5.3218),
(920095320, 276078, 0, -7251.32, -987.83, 242.12, 1.4386),
(920095321, 276078, 0, -7072.82, -996.75, 244.66, 3.8386),
(920095322, 276078, 0, -6451.05, -1121.7, 308.95, 6.2385),
(920095323, 276078, 0, -6703.92, -1251.12, 240.39, 2.3553),
(920095324, 277881, 0, -624.0, 631.47, 87.68, 4.7552),
(920095325, 277881, 0, -690.13, 615.47, 91.26, 0.872),
(920095326, 277881, 0, -653.87, 612.27, 89.99, 3.272),
(920095327, 277881, 0, -743.47, 612.27, 110.03, 5.6719),
(920095328, 277881, 0, -713.6, 605.87, 95.68, 1.7887),
(920095329, 277881, 0, -726.4, 605.87, 97.5, 4.1887),
(920095330, 277881, 0, -675.2, 599.47, 90.27, 0.3055),
(920095331, 277881, 0, -717.87, 599.47, 96.39, 2.7054),
(920095332, 277881, 0, -628.27, 593.07, 86.5, 5.1054),
(920095333, 277881, 0, -739.2, 573.87, 98.83, 1.2221),
(920095334, 277881, 0, -619.73, 567.47, 85.76, 3.6221),
(920095335, 277881, 0, -743.47, 567.47, 98.81, 6.0221),
(920095336, 277881, 0, -743.47, 525.87, 88.46, 2.1388),
(920095337, 277881, 0, -794.67, 516.27, 98.93, 4.5388),
(920095338, 277881, 0, -737.07, 513.07, 82.27, 0.6556),
(920095339, 277881, 0, -764.8, 509.87, 90.45, 3.0555),
(920095340, 277881, 0, -769.07, 503.47, 94.17, 5.4555),
(920095341, 277881, 0, -709.33, 490.67, 86.07, 1.5723),
(920095342, 277881, 0, -747.73, 490.67, 78.71, 3.9722),
(920095343, 277881, 0, -739.2, 484.27, 78.28, 0.089),
(920095344, 277881, 0, -794.67, 484.27, 109.89, 2.489),
(920095345, 277881, 0, -756.27, 465.07, 76.22, 4.8889),
(920095346, 277881, 0, -713.6, 458.67, 75.65, 1.0057),
(920095347, 277881, 0, -769.07, 458.67, 81.43, 3.4057),
(920095348, 277881, 0, -683.73, 455.47, 73.25, 5.8056),
(920095349, 277881, 0, -730.67, 452.27, 77.41, 1.9224),
(920095350, 277881, 0, -636.8, 433.07, 79.32, 4.3224),
(920095351, 277881, 0, -747.73, 426.67, 74.83, 0.4391),
(920095352, 277881, 0, -769.07, 413.87, 70.12, 2.8391);
DELETE s FROM `everlake_sp` s WHERE EXISTS (SELECT 1 FROM `creature` c WHERE c.`guid` = s.`guid`);
DROP TEMPORARY TABLE IF EXISTS `everlake_sp_ok`;
DROP TEMPORARY TABLE IF EXISTS `everlake_sp_ok`;
CREATE TEMPORARY TABLE `everlake_sp_ok` (`id` INT UNSIGNED NOT NULL PRIMARY KEY);
INSERT INTO `everlake_sp_ok` (`id`) SELECT DISTINCT s.`id` FROM `everlake_sp` s
WHERE NOT EXISTS (SELECT 1 FROM `creature` c WHERE c.`id` = s.`id`)
  AND EXISTS (SELECT 1 FROM `creature_template` t WHERE t.`entry` = s.`id`);
INSERT INTO `creature` (`guid`, `id`, `map`, `zoneId`, `areaId`, `spawnDifficulties`, `phaseUseFlags`, `PhaseId`, `PhaseGroup`, `terrainSwapMap`, `modelid`, `equipment_id`, `position_x`, `position_y`, `position_z`, `orientation`, `spawntimesecs`, `wander_distance`, `currentwaypoint`, `curHealthPct`, `MovementType`, `npcflag`, `unit_flags`, `unit_flags2`, `unit_flags3`, `ScriptName`, `StringId`, `VerifiedBuild`)
SELECT s.`guid`, s.`id`, s.`map`, 0, 0, '0', 0, 0, 0, -1, 0, 0, s.`x`, s.`y`, s.`z`, s.`o`, 300, 5, 0, 100, 1, NULL, NULL, NULL, NULL, '', NULL, 0
FROM `everlake_sp` s JOIN `everlake_sp_ok` k ON k.`id` = s.`id`;
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `k2`, `k3`, `k4`, `file`, `note`)
SELECT 'creature', s.`guid`, 0, 0, 0, @EVERLAKE_FILE, CONCAT('creature ', s.`id`, ': Wowhead Forever map point, height from maps/vmaps')
FROM `everlake_sp` s JOIN `everlake_sp_ok` k ON k.`id` = s.`id`;
DROP TEMPORARY TABLE `everlake_sp_ok`;
DROP TEMPORARY TABLE `everlake_sp`;

-- loot for the three with none
DROP TEMPORARY TABLE IF EXISTS `everlake_al`;
DROP TEMPORARY TABLE IF EXISTS `everlake_al`;
CREATE TEMPORARY TABLE `everlake_al` (`entry` INT UNSIGNED NOT NULL, `item` INT UNSIGNED NOT NULL, `chance` FLOAT NOT NULL,
  `mn` TINYINT UNSIGNED NOT NULL, `mx` TINYINT UNSIGNED NOT NULL, `note` VARCHAR(80) NOT NULL, PRIMARY KEY (`entry`, `item`));
INSERT INTO `everlake_al` (`entry`, `item`, `chance`, `mn`, `mx`, `note`) VALUES
(270664, 1074, 16.029, 1, 1, 'Wowhead Forever 197/1229'),
(270664, 4337, 10.496, 1, 1, 'Wowhead Forever 129/1229'),
(270664, 4585, 49.39, 1, 1, 'Wowhead Forever 607/1229'),
(270664, 5637, 11.635, 1, 1, 'Wowhead Forever 143/1229'),
(270664, 10285, 11.798, 1, 1, 'Wowhead Forever 145/1229'),
(270664, 12205, 23.678, 1, 1, 'Wowhead Forever 291/1229'),
(276078, 4306, 29.688, 1, 4, 'Wowhead Forever 19/64'),
(276078, 4338, 4.688, 1, 2, 'Wowhead Forever 3/64'),
(277881, 5635, 6.25, 1, 1, 'Wowhead Forever 7/112'),
(277881, 11391, 50.893, 1, 1, 'Wowhead Forever 57/112'),
(277881, 11392, 42.857, 1, 1, 'Wowhead Forever 48/112');
DELETE l FROM `everlake_al` l
WHERE NOT EXISTS (SELECT 1 FROM `creature_template_difficulty` d WHERE d.`Entry` = l.`entry` AND d.`DifficultyID` = 0 AND d.`LootID` = 0)
   OR EXISTS (SELECT 1 FROM `creature_loot_template` c WHERE c.`Entry` = l.`entry`)
   OR EXISTS (SELECT 1 FROM `creature_template_difficulty` d WHERE d.`LootID` = l.`entry`);
INSERT INTO `creature_loot_template` (`Entry`, `ItemType`, `Item`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT l.`entry`, 0, l.`item`, l.`chance`, 0, 1, 0, l.`mn`, l.`mx`, l.`note` FROM `everlake_al` l;
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `k2`, `k3`, `k4`, `file`, `note`)
SELECT 'creature_loot_template', l.`entry`, 0, l.`item`, 0, @EVERLAKE_FILE, l.`note` FROM `everlake_al` l;
DROP TEMPORARY TABLE IF EXISTS `everlake_al_e`;
DROP TEMPORARY TABLE IF EXISTS `everlake_al_e`;
CREATE TEMPORARY TABLE `everlake_al_e` (`entry` INT UNSIGNED NOT NULL PRIMARY KEY);
INSERT INTO `everlake_al_e` (`entry`) SELECT DISTINCT l.`entry` FROM `everlake_al` l;
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `k2`, `k3`, `k4`, `file`, `note`)
SELECT 'creature_template_difficulty', e.`entry`, 110, 0, 0, @EVERLAKE_FILE, 'LootID 0 -> its new table (Wowhead Forever kill counts)' FROM `everlake_al_e` e;
UPDATE `creature_template_difficulty` d JOIN `everlake_al_e` e ON e.`entry` = d.`Entry` SET d.`LootID` = d.`Entry` WHERE d.`DifficultyID` = 0;
DROP TEMPORARY TABLE `everlake_al_e`;
DROP TEMPORARY TABLE `everlake_al`;

-- money where Wowhead's Worth and Icy Veins' coin agree
DROP TEMPORARY TABLE IF EXISTS `everlake_ag`;
DROP TEMPORARY TABLE IF EXISTS `everlake_ag`;
CREATE TEMPORARY TABLE `everlake_ag` (`entry` INT UNSIGNED NOT NULL PRIMARY KEY, `gmin` INT UNSIGNED NOT NULL, `gmax` INT UNSIGNED NOT NULL, `note` VARCHAR(80) NOT NULL);
INSERT INTO `everlake_ag` VALUES
(243509, 137, 634, 'Wowhead Forever Worth 397, Icy Veins coin 345'),
(267065, 38, 176, 'Wowhead Forever Worth 110, Icy Veins coin 99'),
(276078, 108, 502, 'Wowhead Forever Worth 314, Icy Veins coin 299');
DELETE g FROM `everlake_ag` g
WHERE NOT EXISTS (SELECT 1 FROM `creature_template_difficulty` d WHERE d.`Entry` = g.`entry` AND d.`DifficultyID` = 0 AND d.`GoldMin` = 0 AND d.`GoldMax` = 0);
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `k2`, `k3`, `k4`, `file`, `note`)
SELECT 'creature_template_difficulty', g.`entry`, 1100, 0, 0, @EVERLAKE_FILE, CONCAT('GoldMin/GoldMax 0 -> ', g.`gmin`, '/', g.`gmax`, ' (', g.`note`, ')') FROM `everlake_ag` g;
UPDATE `creature_template_difficulty` d JOIN `everlake_ag` g ON g.`entry` = d.`Entry`
SET d.`GoldMin` = g.`gmin`, d.`GoldMax` = g.`gmax` WHERE d.`DifficultyID` = 0;
DROP TEMPORARY TABLE `everlake_ag`;

COMMIT;


-- ===== Everlake 2026_11_28_111_world_everlake_missing_skinning_tables_2.sql =====
-- Skinnable creatures on live that still have no skinning table on the realm.
-- 2026_11_28_111_world_everlake_missing_skinning_tables_2.sql: written by hand, not tried in game (2026-11-28).
--
-- Rechecked after 2026_11_28_80. 24 spawned creatures (and 3 that 2026_11_28_110 spawns) have a skinning tab on their
-- Wowhead Forever page but no skinning table:
--   Draka 12121 and Duros 12122 were in 2026_11_28_80 but left out by its "table id is free" guard: their unspawned
--   TBC/Wrath copies (22540, 22546, 31964, 31970) already point at that empty id. Here an id only unspawned creatures
--   point at counts as free (those copies then skin the same, and nobody meets them).
--   The others had no tab when 2026_11_28_80 was written: Forever's Emerald Dream creatures (Nightmare Runner and
--   Weaver, the Wyrmkin Terrorwalkers, Nightstalkers, Starhunters and Berserkers, the Terror, Nightterror, Wrath and
--   Frenzied Whelps, Dreamwater Vicejaw and the Dream rares Ylanthrius, Amokarok, Larsera, Florius, Ghamoo-Raja,
--   Tyrannikus and Ceruleos; Wyrmkin Nightstalker alone 13,533 skins), Battlescarred Steelbeak, Famished Blackworg, and
--   2026_11_28_110's Coyote Prowler, Bear and Bloodwing Bat.
-- Tables as 2026_11_28_80: one group (GroupId 1), one item per skin, each item's share of Wowhead's recorded skins (items
-- seen once left out), stack sizes as Wowhead shows; Starshell 219487, which live gives on top of the leather (the
-- items add up to more than the skins), as its own roll (GroupId 0). Table id = the creature id.
-- Left out: Kuroma 269275 and Kamuro 269276 (15 and 17 skins).
-- Only while SkinLootID is still 0, the id has no skinning rows, and every other creature pointing at it is unspawned.
-- Every added row is recorded in everlake_import_rows. Never edit this file once it is deployed: a later fix is a new
-- file. Running it again changes nothing.

CREATE TEMPORARY TABLE IF NOT EXISTS `everlake_import_rows` (
  `tbl` varchar(64) NOT NULL COMMENT 'world table of the row',
  `k1` bigint NOT NULL COMMENT 'the row''s key, in the table''s primary key order',
  `k2` bigint NOT NULL DEFAULT '0',
  `k3` bigint NOT NULL DEFAULT '0',
  `k4` bigint NOT NULL DEFAULT '0',
  `file` varchar(200) NOT NULL COMMENT 'the update file that added the row',
  `note` varchar(255) NOT NULL DEFAULT '' COMMENT 'the sources that gave it',
  PRIMARY KEY (`tbl`, `k1`, `k2`, `k3`, `k4`),
  KEY `file` (`file`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Rows the Everlake world import added';
SET @EVERLAKE_FILE := '2026_11_28_111_world_everlake_missing_skinning_tables_2.sql';

START TRANSACTION;

DROP TEMPORARY TABLE IF EXISTS `everlake_skin`;
DROP TEMPORARY TABLE IF EXISTS `everlake_skin`;
CREATE TEMPORARY TABLE `everlake_skin` (`entry` INT UNSIGNED NOT NULL, `item` INT UNSIGNED NOT NULL, `chance` FLOAT NOT NULL,
  `grp` TINYINT UNSIGNED NOT NULL, `mn` TINYINT UNSIGNED NOT NULL, `mx` TINYINT UNSIGNED NOT NULL, `note` VARCHAR(80) NOT NULL,
  PRIMARY KEY (`entry`, `item`));
INSERT INTO `everlake_skin` (`entry`, `item`, `chance`, `grp`, `mn`, `mx`, `note`) VALUES
(12121,8170,80.447,1,1,2,'Wowhead Forever skinning 144/179'),
(12121,4304,11.732,1,1,2,'Wowhead Forever skinning 21/179'),
(12121,8171,5.028,1,1,1,'Wowhead Forever skinning 9/179'),
(12121,8368,2.793,1,1,1,'Wowhead Forever skinning 5/179'),
(12122,8170,77.297,1,1,2,'Wowhead Forever skinning 143/185'),
(12122,4304,9.73,1,1,2,'Wowhead Forever skinning 18/185'),
(12122,8368,8.649,1,1,1,'Wowhead Forever skinning 16/185'),
(12122,8171,4.324,1,1,1,'Wowhead Forever skinning 8/185'),
(221171,2319,73.748,1,1,1,'Wowhead Forever skinning 913/1238'),
(221171,4232,5.412,1,1,1,'Wowhead Forever skinning 67/1238'),
(221171,4234,19.144,1,1,1,'Wowhead Forever skinning 237/1238'),
(221171,4235,1.696,1,1,1,'Wowhead Forever skinning 21/1238'),
(221172,2319,72.911,1,1,1,'Wowhead Forever skinning 829/1137'),
(221172,4232,4.837,1,1,1,'Wowhead Forever skinning 55/1137'),
(221172,4234,20.229,1,1,1,'Wowhead Forever skinning 230/1137'),
(221172,4235,2.023,1,1,1,'Wowhead Forever skinning 23/1137'),
(221176,2319,68.734,1,1,1,'Wowhead Forever skinning 1640/2386'),
(221176,4232,4.694,1,1,1,'Wowhead Forever skinning 112/2386'),
(221176,4234,19.656,1,1,1,'Wowhead Forever skinning 469/2386'),
(221176,4235,1.509,1,1,1,'Wowhead Forever skinning 36/2386'),
(221176,219402,5.407,1,4,6,'Wowhead Forever skinning 129/2386'),
(221200,2319,34.218,1,1,2,'Wowhead Forever skinning 374/1093'),
(221200,4232,2.104,1,1,1,'Wowhead Forever skinning 23/1093'),
(221200,4234,11.162,1,1,2,'Wowhead Forever skinning 122/1093'),
(221200,4235,1.738,1,1,1,'Wowhead Forever skinning 19/1093'),
(221200,219402,50.778,1,4,6,'Wowhead Forever skinning 555/1093'),
(221204,2319,35.185,1,1,2,'Wowhead Forever skinning 19/54'),
(221204,4232,3.704,1,1,1,'Wowhead Forever skinning 2/54'),
(221204,4234,11.111,1,1,2,'Wowhead Forever skinning 6/54'),
(221204,219402,48.148,1,4,6,'Wowhead Forever skinning 26/54'),
(221207,2319,69.048,1,1,2,'Wowhead Forever skinning 58/84'),
(221207,4232,9.524,1,1,1,'Wowhead Forever skinning 8/84'),
(221207,4234,16.667,1,1,2,'Wowhead Forever skinning 14/84'),
(221207,4235,4.762,1,1,1,'Wowhead Forever skinning 4/84'),
(221259,4234,20.505,1,1,2,'Wowhead Forever skinning 2775/13533'),
(221259,4235,2.66,1,1,1,'Wowhead Forever skinning 360/13533'),
(221259,4304,23.919,1,1,2,'Wowhead Forever skinning 3237/13533'),
(221259,8169,2.409,1,1,1,'Wowhead Forever skinning 326/13533'),
(221259,219446,50.506,1,4,6,'Wowhead Forever skinning 6835/13533'),
(221260,4234,21.304,1,1,1,'Wowhead Forever skinning 3319/15579'),
(221260,4235,1.425,1,1,1,'Wowhead Forever skinning 222/15579'),
(221260,4304,25.316,1,1,1,'Wowhead Forever skinning 3944/15579'),
(221260,8169,2.009,1,1,1,'Wowhead Forever skinning 313/15579'),
(221260,219446,49.945,1,4,6,'Wowhead Forever skinning 7781/15579'),
(221265,4234,20.615,1,1,2,'Wowhead Forever skinning 114/553'),
(221265,4235,2.17,1,1,1,'Wowhead Forever skinning 12/553'),
(221265,4304,23.146,1,1,2,'Wowhead Forever skinning 128/553'),
(221265,8169,2.351,1,1,1,'Wowhead Forever skinning 13/553'),
(221265,219446,51.718,1,4,6,'Wowhead Forever skinning 286/553'),
(221325,4304,22.368,1,1,2,'Wowhead Forever skinning 136/608'),
(221325,8165,8.882,1,1,1,'Wowhead Forever skinning 54/608'),
(221325,8169,3.289,1,1,1,'Wowhead Forever skinning 20/608'),
(221325,8170,28.783,1,1,2,'Wowhead Forever skinning 175/608'),
(221325,8171,4.441,1,1,1,'Wowhead Forever skinning 27/608'),
(221325,15412,32.237,1,1,1,'Wowhead Forever skinning 196/608'),
(221326,4304,38.167,1,1,1,'Wowhead Forever skinning 279/731'),
(221326,8165,3.694,1,1,1,'Wowhead Forever skinning 27/731'),
(221326,8169,3.967,1,1,1,'Wowhead Forever skinning 29/731'),
(221326,8170,49.658,1,1,1,'Wowhead Forever skinning 363/731'),
(221326,8171,4.514,1,1,1,'Wowhead Forever skinning 33/731'),
(221328,4304,41.265,1,1,1,'Wowhead Forever skinning 1351/3274'),
(221328,8169,2.779,1,1,1,'Wowhead Forever skinning 91/3274'),
(221328,8170,50.153,1,1,1,'Wowhead Forever skinning 1642/3274'),
(221328,8171,3.971,1,1,1,'Wowhead Forever skinning 130/3274'),
(221328,219487,52.352,0,4,6,'Wowhead Forever skinning 1714/3274'),
(221331,4304,28.846,1,1,2,'Wowhead Forever skinning 15/52'),
(221331,8165,13.462,1,1,1,'Wowhead Forever skinning 7/52'),
(221331,8170,17.308,1,1,2,'Wowhead Forever skinning 9/52'),
(221331,8171,9.615,1,1,1,'Wowhead Forever skinning 5/52'),
(221331,15412,28.846,1,1,1,'Wowhead Forever skinning 15/52'),
(221334,4304,36.449,1,1,2,'Wowhead Forever skinning 39/107'),
(221334,8169,4.673,1,1,1,'Wowhead Forever skinning 5/107'),
(221334,8170,54.206,1,1,2,'Wowhead Forever skinning 58/107'),
(221334,219487,62.617,0,4,6,'Wowhead Forever skinning 67/107'),
(221367,4304,11.379,1,1,2,'Wowhead Forever skinning 137/1204'),
(221367,8165,4.9,1,1,1,'Wowhead Forever skinning 59/1204'),
(221367,8169,0.914,1,1,1,'Wowhead Forever skinning 11/1204'),
(221367,8170,16.528,1,1,2,'Wowhead Forever skinning 199/1204'),
(221367,8171,1.578,1,1,1,'Wowhead Forever skinning 19/1204'),
(221367,15412,16.196,1,1,1,'Wowhead Forever skinning 195/1204'),
(221367,219517,48.505,1,4,6,'Wowhead Forever skinning 584/1204'),
(221369,4304,19.424,1,1,1,'Wowhead Forever skinning 519/2672'),
(221369,8165,2.058,1,1,1,'Wowhead Forever skinning 55/2672'),
(221369,8169,1.46,1,1,1,'Wowhead Forever skinning 39/2672'),
(221369,8170,24.925,1,1,1,'Wowhead Forever skinning 666/2672'),
(221369,8171,2.208,1,1,1,'Wowhead Forever skinning 59/2672'),
(221369,219517,49.925,1,1,1,'Wowhead Forever skinning 1334/2672'),
(221393,4304,12.857,1,1,2,'Wowhead Forever skinning 9/70'),
(221393,8170,17.143,1,1,2,'Wowhead Forever skinning 12/70'),
(221393,15412,25.714,1,1,1,'Wowhead Forever skinning 18/70'),
(221393,219517,42.857,1,4,6,'Wowhead Forever skinning 30/70'),
(221651,4304,25.714,1,1,1,'Wowhead Forever skinning 9/35'),
(221651,8165,5.714,1,1,1,'Wowhead Forever skinning 2/35'),
(221651,8170,51.429,1,1,1,'Wowhead Forever skinning 18/35'),
(221651,8171,17.143,1,1,1,'Wowhead Forever skinning 6/35'),
(249974,8170,38.889,1,1,1,'Wowhead Forever skinning 14/36'),
(249974,248825,52.778,1,1,1,'Wowhead Forever skinning 19/36'),
(259263,4234,38.618,1,1,1,'Wowhead Forever skinning 285/738'),
(259263,4235,3.794,1,1,1,'Wowhead Forever skinning 28/738'),
(259263,4304,50,1,1,1,'Wowhead Forever skinning 369/738'),
(259263,8169,4.336,1,1,1,'Wowhead Forever skinning 32/738'),
(259263,8368,1.355,1,1,1,'Wowhead Forever skinning 10/738'),
(259263,249428,1.897,1,2,3,'Wowhead Forever skinning 14/738'),
(263681,4234,42.298,1,1,1,'Wowhead Forever skinning 173/409'),
(263681,4235,1.956,1,1,1,'Wowhead Forever skinning 8/409'),
(263681,4304,51.1,1,1,1,'Wowhead Forever skinning 209/409'),
(263681,8169,3.667,1,1,1,'Wowhead Forever skinning 15/409'),
(263681,249428,0.978,1,2,3,'Wowhead Forever skinning 4/409'),
(269254,4304,71.212,1,1,1,'Wowhead Forever skinning 94/132'),
(269254,8169,8.333,1,1,1,'Wowhead Forever skinning 11/132'),
(269254,8170,15.909,1,1,1,'Wowhead Forever skinning 21/132'),
(269254,249428,3.788,1,2,3,'Wowhead Forever skinning 5/132'),
(277881,2318,37.5,1,1,2,'Wowhead Forever skinning 9/24'),
(277881,2319,62.5,1,1,2,'Wowhead Forever skinning 15/24');

-- only creatures that still have SkinLootID 0, whose id has no skinning rows and no spawned creature pointing at it
DROP TEMPORARY TABLE IF EXISTS `everlake_skin_ok`;
DROP TEMPORARY TABLE IF EXISTS `everlake_skin_ok`;
CREATE TEMPORARY TABLE `everlake_skin_ok` (`entry` INT UNSIGNED NOT NULL PRIMARY KEY);
INSERT INTO `everlake_skin_ok` (`entry`)
SELECT DISTINCT s.`entry` FROM `everlake_skin` s
WHERE EXISTS (SELECT 1 FROM `creature_template_difficulty` d WHERE d.`Entry` = s.`entry` AND d.`DifficultyID` = 0 AND d.`SkinLootID` = 0)
  AND NOT EXISTS (SELECT 1 FROM `skinning_loot_template` l WHERE l.`Entry` = s.`entry`)
  AND NOT EXISTS (SELECT 1 FROM `creature_template_difficulty` d WHERE d.`SkinLootID` = s.`entry` AND d.`Entry` <> s.`entry`
                  AND EXISTS (SELECT 1 FROM `creature` c WHERE c.`id` = d.`Entry`));
INSERT INTO `skinning_loot_template` (`Entry`, `ItemType`, `Item`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`entry`, 0, s.`item`, s.`chance`, 0, 1, s.`grp`, s.`mn`, s.`mx`, s.`note`
FROM `everlake_skin` s JOIN `everlake_skin_ok` o ON o.`entry` = s.`entry`;
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `k2`, `k3`, `k4`, `file`, `note`)
SELECT 'skinning_loot_template', s.`entry`, 0, s.`item`, 0, @EVERLAKE_FILE, s.`note`
FROM `everlake_skin` s JOIN `everlake_skin_ok` o ON o.`entry` = s.`entry`;
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `k2`, `k3`, `k4`, `file`, `note`)
SELECT 'creature_template_difficulty', o.`entry`, 111, 0, 0, @EVERLAKE_FILE, 'SkinLootID 0 -> its new skinning table (Wowhead Forever skins)' FROM `everlake_skin_ok` o;
UPDATE `creature_template_difficulty` d JOIN `everlake_skin_ok` o ON o.`entry` = d.`Entry` SET d.`SkinLootID` = d.`Entry` WHERE d.`DifficultyID` = 0;
DROP TEMPORARY TABLE `everlake_skin_ok`;
DROP TEMPORARY TABLE `everlake_skin`;

COMMIT;


-- ===== Everlake 2026_11_28_112_world_everlake_pickpocket_items_on_live.sql =====
-- Creatures whose pickpocket table lacks an item live rogues pick from them often.
-- 2026_11_28_112_world_everlake_pickpocket_items_on_live.sql: written by hand, not tried in game (2026-11-28).
--
-- 2026_11_28_95 gave pickpocket loot to creatures with none. This checks the rest: every spawned creature with a
-- pickpocket table (1,885) against Wowhead Forever's pickpocketing tabs (1,810 have one). An item counts as missing when
-- live gives it in at least 10% of 50 or more picks and the realm's table cannot give it, directly or through reference
-- tables. 197 items on 151 creatures (none on a shared table); Icy Veins records no pickpocketing, so Wowhead's own
-- counts are the source, as in 2026_11_28_95. Mostly the Classic pickpocket food, drink and potions of their level
-- (Superior and Greater Healing Potion, Homemade Cherry Pie, Roasted Quail, Soft Banana Bread), Heavy and Sturdy
-- Junkboxes, the Boot Knife off Venture Co., Stonesplinter and Searing Blade humanoids, and Forever's grey pickpocket
-- items on its own camps (Twilight, Rog'mar, Eastsea, Mudfin).
-- Left out: Compound Cage Key 216616 on Kurzen Elite, a quest item. Existing rows keep their chances.
-- Rows as the realm's own: GroupId 0, chance = picks with the item / picks, stack sizes as Wowhead shows. A row goes in
-- only while the creature still uses that table, no other creature uses it, and the item is not in it yet. Every added
-- row is recorded in everlake_import_rows. Never edit this file once it is deployed: a later fix is a new file. Running
-- it again changes nothing.

CREATE TEMPORARY TABLE IF NOT EXISTS `everlake_import_rows` (
  `tbl` varchar(64) NOT NULL COMMENT 'world table of the row',
  `k1` bigint NOT NULL COMMENT 'the row''s key, in the table''s primary key order',
  `k2` bigint NOT NULL DEFAULT '0',
  `k3` bigint NOT NULL DEFAULT '0',
  `k4` bigint NOT NULL DEFAULT '0',
  `file` varchar(200) NOT NULL COMMENT 'the update file that added the row',
  `note` varchar(255) NOT NULL DEFAULT '' COMMENT 'the sources that gave it',
  PRIMARY KEY (`tbl`, `k1`, `k2`, `k3`, `k4`),
  KEY `file` (`file`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Rows the Everlake world import added';
SET @EVERLAKE_FILE := '2026_11_28_112_world_everlake_pickpocket_items_on_live.sql';

START TRANSACTION;

DROP TEMPORARY TABLE IF EXISTS `everlake_pi`;
DROP TEMPORARY TABLE IF EXISTS `everlake_pi`;
CREATE TEMPORARY TABLE `everlake_pi` (`creature` INT UNSIGNED NOT NULL, `loot` INT UNSIGNED NOT NULL, `item` INT UNSIGNED NOT NULL,
  `chance` FLOAT NOT NULL, `mn` TINYINT UNSIGNED NOT NULL, `mx` TINYINT UNSIGNED NOT NULL, `note` VARCHAR(80) NOT NULL,
  PRIMARY KEY (`creature`, `item`));
INSERT INTO `everlake_pi` (`creature`, `loot`, `item`, `chance`, `mn`, `mx`, `note`) VALUES
(456,456,6289,16.418,1,2,'Wowhead Forever 22/134 picks'),
(481,481,5368,16,1,1,'Wowhead Forever 12/75 picks'),
(485,485,5379,10.388,1,1,'Wowhead Forever 67/645 picks'),
(545,545,5371,10,1,1,'Wowhead Forever 5/50 picks'),
(598,598,4537,14.286,1,1,'Wowhead Forever 45/315 picks'),
(625,625,5370,11.594,1,1,'Wowhead Forever 8/69 picks'),
(634,634,858,10.294,1,1,'Wowhead Forever 7/68 picks'),
(634,634,4537,14.706,1,1,'Wowhead Forever 10/68 picks'),
(641,641,5379,49.738,1,1,'Wowhead Forever 95/191 picks'),
(657,657,4537,16.541,1,1,'Wowhead Forever 44/266 picks'),
(1116,1116,5367,18.11,1,1,'Wowhead Forever 23/127 picks'),
(1161,1161,5379,12.8,1,1,'Wowhead Forever 32/250 picks'),
(1163,1163,5379,12.75,1,1,'Wowhead Forever 51/400 picks'),
(1164,1164,5379,10.227,1,1,'Wowhead Forever 18/176 picks'),
(1165,1165,5379,14.451,1,1,'Wowhead Forever 25/173 picks'),
(1176,1176,5369,14.085,1,1,'Wowhead Forever 10/71 picks'),
(1178,1178,5379,15.385,1,1,'Wowhead Forever 8/52 picks'),
(1181,1181,5379,14.925,1,1,'Wowhead Forever 10/67 picks'),
(1527,1527,5362,15.625,1,1,'Wowhead Forever 10/64 picks'),
(1717,1717,3770,19.118,1,1,'Wowhead Forever 13/68 picks'),
(1729,1729,4537,11.94,1,1,'Wowhead Forever 8/67 picks'),
(1731,1731,5379,50.4,1,1,'Wowhead Forever 63/125 picks'),
(1732,1732,4537,13.934,1,1,'Wowhead Forever 17/122 picks'),
(1767,1767,5371,11.94,1,1,'Wowhead Forever 8/67 picks'),
(1788,1788,3928,10.345,1,1,'Wowhead Forever 15/145 picks'),
(1805,1805,3928,10.169,1,1,'Wowhead Forever 6/59 picks'),
(1831,1831,8950,10.976,1,1,'Wowhead Forever 9/82 picks'),
(1915,1915,5368,10.169,1,1,'Wowhead Forever 6/59 picks'),
(2338,2338,5379,14.583,1,1,'Wowhead Forever 14/96 picks'),
(2339,2339,5379,15.556,1,1,'Wowhead Forever 14/90 picks'),
(2417,2417,3771,24.074,1,1,'Wowhead Forever 13/54 picks'),
(2558,2558,1710,10.169,1,1,'Wowhead Forever 6/59 picks'),
(2892,2892,4544,17.647,1,1,'Wowhead Forever 15/85 picks'),
(2906,2906,1710,10.648,1,1,'Wowhead Forever 23/216 picks'),
(3282,3282,5379,16.766,1,1,'Wowhead Forever 28/167 picks'),
(3283,3283,5379,10.599,1,1,'Wowhead Forever 46/434 picks'),
(3285,3285,5379,16.071,1,1,'Wowhead Forever 18/112 picks'),
(3296,3296,3928,15.517,1,1,'Wowhead Forever 9/58 picks'),
(3296,3296,8950,13.793,1,1,'Wowhead Forever 8/58 picks'),
(3296,3296,8952,20.69,1,1,'Wowhead Forever 12/58 picks'),
(3296,3296,16885,25.862,1,1,'Wowhead Forever 15/58 picks'),
(3804,3804,929,10,1,1,'Wowhead Forever 6/60 picks'),
(3840,3840,4537,10.256,1,1,'Wowhead Forever 44/429 picks'),
(3947,3947,4541,25.714,1,1,'Wowhead Forever 27/105 picks'),
(3947,3947,5379,56.19,1,1,'Wowhead Forever 59/105 picks'),
(3988,3988,5379,12.796,1,1,'Wowhead Forever 27/211 picks'),
(3989,3989,5379,11.093,1,1,'Wowhead Forever 69/622 picks'),
(3991,3991,5379,11.565,1,1,'Wowhead Forever 34/294 picks'),
(4064,4064,5379,16.901,1,1,'Wowhead Forever 12/71 picks'),
(4531,4531,3770,21.127,1,1,'Wowhead Forever 15/71 picks'),
(4543,4543,1710,12.048,1,1,'Wowhead Forever 10/83 picks'),
(4624,4624,8950,14.535,1,1,'Wowhead Forever 25/172 picks'),
(4652,4652,3771,19.718,1,1,'Wowhead Forever 14/71 picks'),
(4653,4653,3771,29.545,1,1,'Wowhead Forever 26/88 picks'),
(4668,4668,1710,17.188,1,1,'Wowhead Forever 11/64 picks'),
(4668,4668,5427,35.938,1,1,'Wowhead Forever 23/64 picks'),
(4684,4684,1710,12.162,1,1,'Wowhead Forever 18/148 picks'),
(4711,4711,1710,10.363,1,1,'Wowhead Forever 20/193 picks'),
(4815,4815,929,11.224,1,1,'Wowhead Forever 11/98 picks'),
(4850,4850,1710,10.031,1,1,'Wowhead Forever 32/319 picks'),
(5228,5228,3928,14.085,1,1,'Wowhead Forever 10/71 picks'),
(5976,5976,3928,18.421,1,1,'Wowhead Forever 21/114 picks'),
(6008,6008,3928,10.227,1,1,'Wowhead Forever 9/88 picks'),
(6137,6137,8959,27.753,1,1,'Wowhead Forever 63/227 picks'),
(6222,6222,4538,11.111,1,1,'Wowhead Forever 7/63 picks'),
(6556,6556,3928,20.968,1,1,'Wowhead Forever 13/62 picks'),
(6733,6733,1710,10,1,1,'Wowhead Forever 9/90 picks'),
(6733,6733,4544,10,1,1,'Wowhead Forever 9/90 picks'),
(7030,7030,1710,10.714,1,1,'Wowhead Forever 6/56 picks'),
(7267,7267,3928,17.308,1,1,'Wowhead Forever 9/52 picks'),
(7271,7271,4599,18.462,1,1,'Wowhead Forever 12/65 picks'),
(7272,7272,4601,13.333,1,1,'Wowhead Forever 10/75 picks'),
(7396,7396,4601,11.852,1,1,'Wowhead Forever 16/135 picks'),
(7397,7397,4601,12,1,1,'Wowhead Forever 9/75 picks'),
(7671,7671,8950,17.647,1,1,'Wowhead Forever 9/51 picks'),
(7671,7671,8952,15.686,1,1,'Wowhead Forever 8/51 picks'),
(7795,7795,4601,18.182,1,1,'Wowhead Forever 10/55 picks'),
(7795,7795,16884,14.545,1,1,'Wowhead Forever 8/55 picks'),
(7797,7797,3928,13.208,1,1,'Wowhead Forever 7/53 picks'),
(7797,7797,4601,16.981,1,1,'Wowhead Forever 9/53 picks'),
(7797,7797,16884,20.755,1,1,'Wowhead Forever 11/53 picks'),
(8419,8419,3927,14.103,1,1,'Wowhead Forever 11/78 picks'),
(8419,8419,3928,14.103,1,1,'Wowhead Forever 11/78 picks'),
(8548,8548,8953,11.377,1,1,'Wowhead Forever 19/167 picks'),
(8551,8551,8953,11.702,1,1,'Wowhead Forever 22/188 picks'),
(8562,8562,3928,12.258,1,1,'Wowhead Forever 19/155 picks'),
(8564,8564,8953,12.5,1,1,'Wowhead Forever 15/120 picks'),
(8898,8898,3928,10.607,1,1,'Wowhead Forever 697/6571 picks'),
(8898,8898,8950,11.064,1,1,'Wowhead Forever 727/6571 picks'),
(8900,8900,8953,10.662,1,1,'Wowhead Forever 414/3883 picks'),
(8915,8915,3928,11.765,1,1,'Wowhead Forever 28/238 picks'),
(8983,8983,3928,13.462,1,1,'Wowhead Forever 7/52 picks'),
(8983,8983,8932,11.538,1,1,'Wowhead Forever 6/52 picks'),
(8983,8983,8950,13.462,1,1,'Wowhead Forever 7/52 picks'),
(9033,9033,5432,41.818,1,1,'Wowhead Forever 115/275 picks'),
(9033,9033,8950,13.091,1,1,'Wowhead Forever 36/275 picks'),
(9033,9033,8953,12.364,1,1,'Wowhead Forever 34/275 picks'),
(9041,9041,3928,10.204,1,1,'Wowhead Forever 15/147 picks'),
(9041,9041,8932,12.245,1,1,'Wowhead Forever 18/147 picks'),
(9041,9041,8950,16.327,1,1,'Wowhead Forever 24/147 picks'),
(9041,9041,8953,13.605,1,1,'Wowhead Forever 20/147 picks'),
(9046,9046,3928,10.87,1,1,'Wowhead Forever 10/92 picks'),
(9056,9056,3928,15.972,1,1,'Wowhead Forever 23/144 picks'),
(9056,9056,8932,16.667,1,1,'Wowhead Forever 24/144 picks'),
(9056,9056,8953,10.417,1,1,'Wowhead Forever 15/144 picks'),
(9056,9056,16885,17.361,1,1,'Wowhead Forever 25/144 picks'),
(9236,9236,3928,14.754,1,1,'Wowhead Forever 9/61 picks'),
(9264,9264,8950,14.828,1,1,'Wowhead Forever 43/290 picks'),
(9268,9268,8952,16.484,1,1,'Wowhead Forever 60/364 picks'),
(9717,9717,16885,19.838,1,1,'Wowhead Forever 49/247 picks'),
(10318,10318,8950,16.368,1,1,'Wowhead Forever 73/446 picks'),
(10318,10318,8952,17.713,1,1,'Wowhead Forever 79/446 picks'),
(10382,10382,3419,41.048,1,1,'Wowhead Forever 94/229 picks'),
(10382,10382,8948,36.245,1,1,'Wowhead Forever 83/229 picks'),
(10399,10399,3928,13.131,1,1,'Wowhead Forever 52/396 picks'),
(10399,10399,8950,10.859,1,1,'Wowhead Forever 43/396 picks'),
(10414,10414,3419,43.478,1,1,'Wowhead Forever 40/92 picks'),
(10414,10414,3928,18.478,1,1,'Wowhead Forever 17/92 picks'),
(10414,10414,16885,14.13,1,1,'Wowhead Forever 13/92 picks'),
(10416,10416,3928,11.667,1,1,'Wowhead Forever 28/240 picks'),
(10416,10416,8948,31.25,1,1,'Wowhead Forever 75/240 picks'),
(10416,10416,16885,20,1,1,'Wowhead Forever 48/240 picks'),
(10417,10417,3928,13.812,1,1,'Wowhead Forever 75/543 picks'),
(10417,10417,8948,31.86,1,1,'Wowhead Forever 173/543 picks'),
(10421,10421,8950,10.204,1,1,'Wowhead Forever 30/294 picks'),
(10426,10426,8932,17.617,1,1,'Wowhead Forever 34/193 picks'),
(10472,10472,8953,10.769,1,1,'Wowhead Forever 35/325 picks'),
(10475,10475,8950,11.111,1,1,'Wowhead Forever 31/279 picks'),
(10475,10475,8953,13.62,1,1,'Wowhead Forever 38/279 picks'),
(10475,10475,16885,26.165,1,1,'Wowhead Forever 73/279 picks'),
(10485,10485,3928,11.458,1,1,'Wowhead Forever 22/192 picks'),
(10485,10485,8948,35.417,1,1,'Wowhead Forever 68/192 picks'),
(10485,10485,16885,19.271,1,1,'Wowhead Forever 37/192 picks'),
(10486,10486,3928,18.898,1,1,'Wowhead Forever 24/127 picks'),
(10491,10491,3419,42.182,1,1,'Wowhead Forever 116/275 picks'),
(10491,10491,3928,12.727,1,1,'Wowhead Forever 35/275 picks'),
(10495,10495,3928,13.824,1,1,'Wowhead Forever 47/340 picks'),
(10505,10505,8950,10.309,1,1,'Wowhead Forever 10/97 picks'),
(10507,10507,16885,22.222,1,1,'Wowhead Forever 18/81 picks'),
(10605,10605,3928,11.667,1,1,'Wowhead Forever 14/120 picks'),
(10828,10828,3928,12.245,1,1,'Wowhead Forever 12/98 picks'),
(10828,10828,8932,13.265,1,1,'Wowhead Forever 13/98 picks'),
(10828,10828,8950,16.327,1,1,'Wowhead Forever 16/98 picks'),
(10901,10901,3928,12.069,1,1,'Wowhead Forever 7/58 picks'),
(10997,10997,8950,13.158,1,1,'Wowhead Forever 10/76 picks'),
(11261,11261,3928,10.256,1,1,'Wowhead Forever 12/117 picks'),
(11322,11322,5379,45.818,1,1,'Wowhead Forever 126/275 picks'),
(11323,11323,5379,53.886,1,1,'Wowhead Forever 104/193 picks'),
(11324,11324,5379,54.286,1,1,'Wowhead Forever 38/70 picks'),
(11356,11356,8950,12.121,1,1,'Wowhead Forever 12/99 picks'),
(11356,11356,8952,20.202,1,1,'Wowhead Forever 20/99 picks'),
(11356,11356,16885,17.172,1,1,'Wowhead Forever 17/99 picks'),
(11441,11441,3928,12.795,1,1,'Wowhead Forever 65/508 picks'),
(11444,11444,16885,25.581,1,1,'Wowhead Forever 44/172 picks'),
(11448,11448,8950,12.048,1,1,'Wowhead Forever 10/83 picks'),
(11448,11448,16885,24.096,1,1,'Wowhead Forever 20/83 picks'),
(11450,11450,3928,12.745,1,1,'Wowhead Forever 39/306 picks'),
(11450,11450,8952,17.974,1,1,'Wowhead Forever 55/306 picks'),
(11791,11791,3928,11.268,1,1,'Wowhead Forever 16/142 picks'),
(11793,11793,3927,10.588,1,1,'Wowhead Forever 9/85 picks'),
(11794,11794,3927,18.033,1,1,'Wowhead Forever 11/61 picks'),
(11794,11794,4602,11.475,1,1,'Wowhead Forever 7/61 picks'),
(11794,11794,5432,40.984,1,1,'Wowhead Forever 25/61 picks'),
(11830,11830,8952,13.768,1,1,'Wowhead Forever 19/138 picks'),
(11831,11831,3928,11.538,1,1,'Wowhead Forever 6/52 picks'),
(11831,11831,8952,25,1,1,'Wowhead Forever 13/52 picks'),
(11898,11898,3928,10.106,1,1,'Wowhead Forever 19/188 picks'),
(11912,11912,5379,13.433,1,1,'Wowhead Forever 9/67 picks'),
(11913,11913,5379,18.033,1,1,'Wowhead Forever 11/61 picks'),
(12046,12046,4601,13.158,1,1,'Wowhead Forever 10/76 picks'),
(13019,13019,3771,16.981,1,1,'Wowhead Forever 9/53 picks'),
(13601,13601,4599,22.642,1,1,'Wowhead Forever 12/53 picks'),
(13601,13601,5428,52.83,1,1,'Wowhead Forever 28/53 picks'),
(15201,15201,3928,12.698,1,1,'Wowhead Forever 16/126 picks'),
(252767,252767,252022,18.919,1,1,'Wowhead Forever 14/74 picks'),
(254560,254560,5427,10.513,1,1,'Wowhead Forever 41/390 picks'),
(255769,255769,5429,10.891,1,1,'Wowhead Forever 22/202 picks'),
(255770,255770,5429,11.284,1,1,'Wowhead Forever 29/257 picks'),
(255849,255849,5428,20.29,1,1,'Wowhead Forever 14/69 picks'),
(256383,256383,5431,10.748,1,1,'Wowhead Forever 23/214 picks'),
(256749,256749,5427,15.247,1,1,'Wowhead Forever 34/223 picks'),
(256795,256795,5428,11.258,1,1,'Wowhead Forever 17/151 picks'),
(256797,256797,5428,12.551,1,1,'Wowhead Forever 31/247 picks'),
(257910,257910,5432,12.351,1,1,'Wowhead Forever 83/672 picks'),
(257916,257916,5428,12.136,1,1,'Wowhead Forever 25/206 picks'),
(257926,257926,5431,10.989,1,1,'Wowhead Forever 30/273 picks'),
(258573,258573,10457,10.377,1,1,'Wowhead Forever 22/212 picks'),
(258574,258574,10457,13.333,1,1,'Wowhead Forever 20/150 picks'),
(259052,259052,5427,17.766,1,1,'Wowhead Forever 35/197 picks'),
(260968,260968,5428,11.468,1,1,'Wowhead Forever 25/218 picks'),
(260995,260995,5428,21.212,1,1,'Wowhead Forever 14/66 picks'),
(260996,260996,5432,11.538,1,1,'Wowhead Forever 12/104 picks'),
(261497,261497,5428,10.294,1,1,'Wowhead Forever 14/136 picks'),
(261711,261711,5427,12.033,1,1,'Wowhead Forever 29/241 picks'),
(262169,262169,5427,14.634,1,1,'Wowhead Forever 48/328 picks'),
(270667,270667,5431,11.29,1,1,'Wowhead Forever 7/62 picks');

-- only while the creature still uses that table, no other creature uses it, and the item is not in it yet
DELETE p FROM `everlake_pi` p
WHERE NOT EXISTS (SELECT 1 FROM `creature_template_difficulty` d WHERE d.`Entry` = p.`creature` AND d.`DifficultyID` = 0 AND d.`PickPocketLootID` = p.`loot`)
   OR EXISTS (SELECT 1 FROM `creature_template_difficulty` d WHERE d.`PickPocketLootID` = p.`loot` AND d.`Entry` <> p.`creature`)
   OR EXISTS (SELECT 1 FROM `pickpocketing_loot_template` l WHERE l.`Entry` = p.`loot` AND l.`ItemType` = 0 AND l.`Item` = p.`item`);

INSERT INTO `pickpocketing_loot_template` (`Entry`, `ItemType`, `Item`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT p.`loot`, 0, p.`item`, p.`chance`, 0, 1, 0, p.`mn`, p.`mx`, p.`note` FROM `everlake_pi` p;
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `k2`, `k3`, `k4`, `file`, `note`)
SELECT 'pickpocketing_loot_template', p.`loot`, 0, p.`item`, 0, @EVERLAKE_FILE, p.`note` FROM `everlake_pi` p;
DROP TEMPORARY TABLE `everlake_pi`;

COMMIT;


-- ===== Everlake 2026_11_28_113_world_everlake_quest_items_on_live_2.sql =====
-- Quest items creatures give on live (corpse or pickpocket) that the realm still lacks.
-- 2026_11_28_113_world_everlake_quest_items_on_live_2.sql: written by hand, not tried in game (2026-11-28).
--
-- Rechecked after 2026_11_28_90 (corpse quest drops) on the creatures that have tables or spawns since, and on
-- pickpocketing, which 2026_11_28_90 did not cover. Wowhead Forever's quest-class items in 10% or more of a creature's
-- kills or picks, missing from its table (directly or through reference tables): 68, mostly Heavy Junkboxes from small
-- pick samples (2026_11_28_112 has the ones with 50 or more picks) and the cases 2026_11_28_90 already left out
-- (Silixiz's Tower Key, Alterac Valley's Storm Crystals, the Four Horsemen's chest). Added here:
--   a) corpse loot: Imperfect Draenethyst Fragment 10593 on Mojo the Twisted 8296 (9 of 13 kills), Soft Bushy Tail 4582
--      on Coyote Prowler 259263 (290 of 483; spawned by 2026_11_28_110).
--   b) pickpocket: Compound Cage Key 216616 on Kurzen Elite 939 (31 of 301 picks), Syndicate Emblem 17124 on Syndicate
--      Smuggler 267065 (72 of 76).
--   c) Dreamspring Roguefeather 221370, Dreamspring Stormcaller 221371 and Slirena 221391 drop nothing on the realm (no
--      LootID); their whole table from Wowhead Forever's kill counts (items in 1% of kills or more), Vibrant Plume 5117
--      among them, as 2026_11_28_60 built tables.
-- Left out: the Silverwing Sentinel Charm and Warsong Outrider Mark (they start quests 79098 / 79090, which the realm does
-- not have), Tarnished Undermine Real (now a currency), Nathanos's Rotten Apples.
-- QuestRequired 0, as the realm's other rows for these items. Chance = drops / kills (or picks). Rows go only into the
-- creature's own table (used by no other creature) and only while the item is not there; new tables only while LootID is
-- 0 and the id is free. Every added row is recorded in everlake_import_rows. Never edit this file once it is deployed: a
-- later fix is a new file. Running it again changes nothing.

CREATE TEMPORARY TABLE IF NOT EXISTS `everlake_import_rows` (
  `tbl` varchar(64) NOT NULL COMMENT 'world table of the row',
  `k1` bigint NOT NULL COMMENT 'the row''s key, in the table''s primary key order',
  `k2` bigint NOT NULL DEFAULT '0',
  `k3` bigint NOT NULL DEFAULT '0',
  `k4` bigint NOT NULL DEFAULT '0',
  `file` varchar(200) NOT NULL COMMENT 'the update file that added the row',
  `note` varchar(255) NOT NULL DEFAULT '' COMMENT 'the sources that gave it',
  PRIMARY KEY (`tbl`, `k1`, `k2`, `k3`, `k4`),
  KEY `file` (`file`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Rows the Everlake world import added';
SET @EVERLAKE_FILE := '2026_11_28_113_world_everlake_quest_items_on_live_2.sql';

START TRANSACTION;

-- a) corpse loot into the creature's own table
DROP TEMPORARY TABLE IF EXISTS `everlake_qa`;
DROP TEMPORARY TABLE IF EXISTS `everlake_qa`;
CREATE TEMPORARY TABLE `everlake_qa` (`creature` INT UNSIGNED NOT NULL, `item` INT UNSIGNED NOT NULL, `chance` FLOAT NOT NULL,
  `note` VARCHAR(80) NOT NULL, PRIMARY KEY (`creature`, `item`));
INSERT INTO `everlake_qa` VALUES
(8296, 10593, 69.231, 'Wowhead Forever 9/13 kills'),
(259263, 4582, 60.041, 'Wowhead Forever 290/483 kills');
DELETE q FROM `everlake_qa` q
WHERE NOT EXISTS (SELECT 1 FROM `creature_template_difficulty` d WHERE d.`Entry` = q.`creature` AND d.`DifficultyID` = 0 AND d.`LootID` = q.`creature`)
   OR EXISTS (SELECT 1 FROM `creature_template_difficulty` d WHERE d.`LootID` = q.`creature` AND d.`Entry` <> q.`creature`)
   OR EXISTS (SELECT 1 FROM `creature_loot_template` l WHERE l.`Entry` = q.`creature` AND l.`ItemType` = 0 AND l.`Item` = q.`item`);
INSERT INTO `creature_loot_template` (`Entry`, `ItemType`, `Item`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT q.`creature`, 0, q.`item`, q.`chance`, 0, 1, 0, 1, 1, q.`note` FROM `everlake_qa` q;
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `k2`, `k3`, `k4`, `file`, `note`)
SELECT 'creature_loot_template', q.`creature`, 0, q.`item`, 0, @EVERLAKE_FILE, q.`note` FROM `everlake_qa` q;
DROP TEMPORARY TABLE `everlake_qa`;

-- b) pickpocket into the creature's own table
DROP TEMPORARY TABLE IF EXISTS `everlake_qp`;
DROP TEMPORARY TABLE IF EXISTS `everlake_qp`;
CREATE TEMPORARY TABLE `everlake_qp` (`creature` INT UNSIGNED NOT NULL, `item` INT UNSIGNED NOT NULL, `chance` FLOAT NOT NULL,
  `note` VARCHAR(80) NOT NULL, PRIMARY KEY (`creature`, `item`));
INSERT INTO `everlake_qp` VALUES
(939, 216616, 10.299, 'Wowhead Forever 31/301 picks'),
(267065, 17124, 94.737, 'Wowhead Forever 72/76 picks');
DELETE q FROM `everlake_qp` q
WHERE NOT EXISTS (SELECT 1 FROM `creature_template_difficulty` d WHERE d.`Entry` = q.`creature` AND d.`DifficultyID` = 0 AND d.`PickPocketLootID` = q.`creature`)
   OR EXISTS (SELECT 1 FROM `creature_template_difficulty` d WHERE d.`PickPocketLootID` = q.`creature` AND d.`Entry` <> q.`creature`)
   OR EXISTS (SELECT 1 FROM `pickpocketing_loot_template` l WHERE l.`Entry` = q.`creature` AND l.`ItemType` = 0 AND l.`Item` = q.`item`);
INSERT INTO `pickpocketing_loot_template` (`Entry`, `ItemType`, `Item`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT q.`creature`, 0, q.`item`, q.`chance`, 0, 1, 0, 1, 1, q.`note` FROM `everlake_qp` q;
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `k2`, `k3`, `k4`, `file`, `note`)
SELECT 'pickpocketing_loot_template', q.`creature`, 0, q.`item`, 0, @EVERLAKE_FILE, q.`note` FROM `everlake_qp` q;
DROP TEMPORARY TABLE `everlake_qp`;

-- c) new tables for the Dreamspring owlkin
DROP TEMPORARY TABLE IF EXISTS `everlake_qt`;
DROP TEMPORARY TABLE IF EXISTS `everlake_qt`;
CREATE TEMPORARY TABLE `everlake_qt` (`entry` INT UNSIGNED NOT NULL, `item` INT UNSIGNED NOT NULL, `chance` FLOAT NOT NULL,
  `mn` TINYINT UNSIGNED NOT NULL, `mx` TINYINT UNSIGNED NOT NULL, `note` VARCHAR(80) NOT NULL, PRIMARY KEY (`entry`, `item`));
INSERT INTO `everlake_qt` VALUES
(221370, 5116, 4.009, 1, 1, 'Wowhead Forever 357/8905 kills'),
(221370, 5117, 31.421, 1, 1, 'Wowhead Forever 2798/8905 kills'),
(221370, 8146, 8.804, 1, 1, 'Wowhead Forever 784/8905 kills'),
(221370, 8766, 3.953, 1, 1, 'Wowhead Forever 352/8905 kills'),
(221370, 8952, 8.49, 1, 1, 'Wowhead Forever 756/8905 kills'),
(221370, 13443, 1.168, 1, 1, 'Wowhead Forever 104/8905 kills'),
(221370, 13446, 2.628, 1, 1, 'Wowhead Forever 234/8905 kills'),
(221370, 14047, 44.458, 1, 2, 'Wowhead Forever 3959/8905 kills'),
(221371, 5116, 4.521, 1, 1, 'Wowhead Forever 231/5109 kills'),
(221371, 5117, 30.084, 1, 1, 'Wowhead Forever 1537/5109 kills'),
(221371, 8146, 8.73, 1, 1, 'Wowhead Forever 446/5109 kills'),
(221371, 8766, 3.993, 1, 1, 'Wowhead Forever 204/5109 kills'),
(221371, 8952, 8.182, 1, 1, 'Wowhead Forever 418/5109 kills'),
(221371, 13443, 1.135, 1, 1, 'Wowhead Forever 58/5109 kills'),
(221371, 13446, 2.27, 1, 1, 'Wowhead Forever 116/5109 kills'),
(221371, 14047, 42.044, 1, 2, 'Wowhead Forever 2148/5109 kills'),
(221391, 4425, 1.303, 1, 1, 'Wowhead Forever 4/307 kills'),
(221391, 5116, 1.954, 1, 1, 'Wowhead Forever 6/307 kills'),
(221391, 5117, 19.544, 1, 1, 'Wowhead Forever 60/307 kills'),
(221391, 8146, 8.795, 1, 1, 'Wowhead Forever 27/307 kills'),
(221391, 8755, 1.303, 1, 1, 'Wowhead Forever 4/307 kills'),
(221391, 8766, 1.954, 1, 1, 'Wowhead Forever 6/307 kills'),
(221391, 8952, 2.932, 1, 1, 'Wowhead Forever 9/307 kills'),
(221391, 13446, 1.629, 1, 1, 'Wowhead Forever 5/307 kills'),
(221391, 13820, 1.303, 1, 1, 'Wowhead Forever 4/307 kills'),
(221391, 13825, 1.629, 1, 1, 'Wowhead Forever 5/307 kills'),
(221391, 14047, 39.739, 1, 4, 'Wowhead Forever 122/307 kills');
DROP TEMPORARY TABLE IF EXISTS `everlake_qt_ok`;
DROP TEMPORARY TABLE IF EXISTS `everlake_qt_ok`;
CREATE TEMPORARY TABLE `everlake_qt_ok` (`entry` INT UNSIGNED NOT NULL PRIMARY KEY);
INSERT INTO `everlake_qt_ok` (`entry`) SELECT DISTINCT q.`entry` FROM `everlake_qt` q
WHERE EXISTS (SELECT 1 FROM `creature_template_difficulty` d WHERE d.`Entry` = q.`entry` AND d.`DifficultyID` = 0 AND d.`LootID` = 0)
  AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` l WHERE l.`Entry` = q.`entry`)
  AND NOT EXISTS (SELECT 1 FROM `creature_template_difficulty` d WHERE d.`LootID` = q.`entry`);
INSERT INTO `creature_loot_template` (`Entry`, `ItemType`, `Item`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT q.`entry`, 0, q.`item`, q.`chance`, 0, 1, 0, q.`mn`, q.`mx`, q.`note` FROM `everlake_qt` q JOIN `everlake_qt_ok` o ON o.`entry` = q.`entry`;
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `k2`, `k3`, `k4`, `file`, `note`)
SELECT 'creature_loot_template', q.`entry`, 0, q.`item`, 0, @EVERLAKE_FILE, q.`note` FROM `everlake_qt` q JOIN `everlake_qt_ok` o ON o.`entry` = q.`entry`;
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `k2`, `k3`, `k4`, `file`, `note`)
SELECT 'creature_template_difficulty', o.`entry`, 113, 0, 0, @EVERLAKE_FILE, 'LootID 0 -> its new table (Wowhead Forever kill counts)' FROM `everlake_qt_ok` o;
UPDATE `creature_template_difficulty` d JOIN `everlake_qt_ok` o ON o.`entry` = d.`Entry` SET d.`LootID` = d.`Entry` WHERE d.`DifficultyID` = 0;
DROP TEMPORARY TABLE `everlake_qt_ok`;
DROP TEMPORARY TABLE `everlake_qt`;

COMMIT;


-- ===== Everlake 2026_11_28_114_world_everlake_vendor_items_on_live_2.sql =====
-- Vendors that sell an item on live but not on the realm, second pass.
-- 2026_11_28_114_world_everlake_vendor_items_on_live_2.sql: written by hand, not tried in game (2026-11-28).
--
-- Rechecked after 2026_11_28_96 and 2026_11_28_97: every spawned NPC with a Wowhead Forever "sells" tab against its
-- npc_vendor rows on the PTR. 558 items are missing, 456 of them at NPCs without the vendor flag (quest givers such as
-- the Argent Dawn and Cenarion Circle tier-set NPCs, whose rewards Wowhead lists as wares). Of the 102 at vendors, all but
-- one are what 2026_11_28_96 left out on purpose: Season of Discovery runes and goods (Rix and Pix Xizzix, Elaine Compton,
-- Jornah, Dokimi, Gishah, Tamelyn Aldridge, Marcy Baker, Mai'zin), Love is in the Air wares, Lokhtos Darkbargainer's and
-- Jang's goods with no cost to copy, and items the client does not have (Duke Hydraxis's 227915-233213, Enkles's and
-- Apothecary Quinard's 235497 and 235825).
-- Added: Recipe: Alchemist's Stone 13517 at Dala Fairmaw 256629, for 10 Deadwood Tribal Beads as on live: ExtendedCost
-- 11562, which she already uses for her other 10-bead wares; unlimited stock, the slot after her last.
-- Only while she does not sell it. The row is recorded in everlake_import_rows. Never edit this file once it is deployed:
-- a later fix is a new file. Running it again changes nothing.

CREATE TEMPORARY TABLE IF NOT EXISTS `everlake_import_rows` (
  `tbl` varchar(64) NOT NULL COMMENT 'world table of the row',
  `k1` bigint NOT NULL COMMENT 'the row''s key, in the table''s primary key order',
  `k2` bigint NOT NULL DEFAULT '0',
  `k3` bigint NOT NULL DEFAULT '0',
  `k4` bigint NOT NULL DEFAULT '0',
  `file` varchar(200) NOT NULL COMMENT 'the update file that added the row',
  `note` varchar(255) NOT NULL DEFAULT '' COMMENT 'the sources that gave it',
  PRIMARY KEY (`tbl`, `k1`, `k2`, `k3`, `k4`),
  KEY `file` (`file`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Rows the Everlake world import added';
SET @EVERLAKE_FILE := '2026_11_28_114_world_everlake_vendor_items_on_live_2.sql';

START TRANSACTION;

SET @DALA_SLOT := (SELECT COALESCE(MAX(`slot`), -1) + 1 FROM `npc_vendor` WHERE `entry` = 256629);
SET @DALA_NEW := (SELECT IF(EXISTS (SELECT 1 FROM `npc_vendor` WHERE `entry` = 256629 AND `item` = 13517), 0, 1));
INSERT INTO `npc_vendor` (`entry`, `slot`, `item`, `maxcount`, `incrtime`, `ExtendedCost`, `type`, `BonusListIDs`, `PlayerConditionID`, `IgnoreFiltering`, `VerifiedBuild`)
SELECT 256629, @DALA_SLOT, 13517, 0, 0, 11562, 1, '', 0, 0, 0 FROM DUAL WHERE @DALA_NEW = 1;
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `k2`, `k3`, `k4`, `file`, `note`)
SELECT 'npc_vendor', 256629, 13517, 11562, 1, @EVERLAKE_FILE, 'Wowhead Forever sells: 10 Deadwood Tribal Beads' FROM DUAL WHERE @DALA_NEW = 1;

COMMIT;


-- ===== Everlake 2026_11_28_115_world_everlake_gossip_text_on_live.sql =====
-- Gossip NPCs that open an empty window on the realm but greet the player on live.
-- 2026_11_28_115_world_everlake_gossip_text_on_live.sql: written by hand, not tried in game (2026-11-28).
--
-- A creature with the gossip flag shows only its gossip menu; with none it opens an empty window (2026_11_28_99 fixed
-- the service NPCs among them). Checked: every spawned creature with the gossip flag (1,853): 155 have no menu, 91 of them
-- with a greeting on Icy Veins' recorded live gossip, 87 with no C++ script or SmartAI gossip event to answer instead.
-- The text needs a BroadcastText id the server knows (its BroadcastText store: the hotfix table). 9 NPCs' greeting
-- matches exactly one such id (found through EG Link's broadcast text files and the hotfix table), or a realm npc_text:
--   Dalaran's Arcanist Ginsberg, Rimblat Earthshatter (the realm's npc_text 8357 has his line), Bainham, the spellweavers
--   Spellweaver Thaldris, Fyrenz Vishonar and Mon'ye, the Swift White and Yellow Mechanostriders and Swift Gray Wolf
--   (Forever's mount showcases).
-- Left for later: 10 whose live line has a client BroadcastText id that the hotfix table lacks (King Magni Bronzebeard,
-- Archmage Celindra, Arcanist Laurain, Walton, Mazu'kon, Hadric Harlson, the Night Elf Courier, Bob McNaught, the barbers
-- Jelinek Sharpshear and Donovan Steelbeard), 59 whose lines have no id in the tracker (High Tinker Mekkatorque, Tyrande
-- Whisperwind and most riding mounts), 7 with tied lines, and lines that are conditional refusals.
-- Each gets a menu of its own (2998102-2998117) with one text: the realm's npc_text where one has the line, else a new
-- npc_text (same id as its menu). Only while the creature has no menu and the ids are free. Every added row is recorded in
-- everlake_import_rows. Never edit this file once it is deployed: a later fix is a new file. Running it again changes
-- nothing.

CREATE TEMPORARY TABLE IF NOT EXISTS `everlake_import_rows` (
  `tbl` varchar(64) NOT NULL COMMENT 'world table of the row',
  `k1` bigint NOT NULL COMMENT 'the row''s key, in the table''s primary key order',
  `k2` bigint NOT NULL DEFAULT '0',
  `k3` bigint NOT NULL DEFAULT '0',
  `k4` bigint NOT NULL DEFAULT '0',
  `file` varchar(200) NOT NULL COMMENT 'the update file that added the row',
  `note` varchar(255) NOT NULL DEFAULT '' COMMENT 'the sources that gave it',
  PRIMARY KEY (`tbl`, `k1`, `k2`, `k3`, `k4`),
  KEY `file` (`file`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Rows the Everlake world import added';
SET @EVERLAKE_FILE := '2026_11_28_115_world_everlake_gossip_text_on_live.sql';

START TRANSACTION;

-- creature, its new menu, the menu's text, and the BroadcastText of a new text (0 = the realm's text is used)
DROP TEMPORARY TABLE IF EXISTS `everlake_gt`;
DROP TEMPORARY TABLE IF EXISTS `everlake_gt`;
CREATE TEMPORARY TABLE `everlake_gt` (`creature` INT UNSIGNED NOT NULL PRIMARY KEY, `menu` INT UNSIGNED NOT NULL,
  `text` INT UNSIGNED NOT NULL, `bt` INT UNSIGNED NOT NULL);
INSERT INTO `everlake_gt` (`creature`, `menu`, `text`, `bt`) VALUES
(246752, 2998102, 2998102, 299703), -- Arcanist Ginsberg
(262492, 2998106, 8357, 0),         -- Rimblat Earthshatter
(267309, 2998109, 2998109, 108625), -- Bainham
(270513, 2998111, 2998111, 321055), -- Spellweaver Thaldris
(270581, 2998112, 2998112, 321055), -- Fyrenz Vishonar
(270582, 2998113, 2998113, 321055), -- Mon'ye
(276734, 2998115, 2998115, 327781), -- Swift White Mechanostrider
(276735, 2998116, 2998116, 327783), -- Swift Yellow Mechanostrider
(276805, 2998117, 2998117, 327805); -- Swift Gray Wolf
DELETE g FROM `everlake_gt` g
WHERE EXISTS (SELECT 1 FROM `creature_template_gossip` c WHERE c.`CreatureID` = g.`creature`)
   OR EXISTS (SELECT 1 FROM `gossip_menu` m WHERE m.`MenuID` = g.`menu`)
   OR NOT EXISTS (SELECT 1 FROM `creature_template` t WHERE t.`entry` = g.`creature`)
   OR (g.`bt` = 0 AND NOT EXISTS (SELECT 1 FROM `npc_text` n WHERE n.`ID` = g.`text`))
   OR (g.`bt` <> 0 AND EXISTS (SELECT 1 FROM `npc_text` n WHERE n.`ID` = g.`text`));

INSERT INTO `npc_text` (`ID`, `Probability0`, `Probability1`, `Probability2`, `Probability3`, `Probability4`, `Probability5`, `Probability6`, `Probability7`,
  `BroadcastTextID0`, `BroadcastTextID1`, `BroadcastTextID2`, `BroadcastTextID3`, `BroadcastTextID4`, `BroadcastTextID5`, `BroadcastTextID6`, `BroadcastTextID7`, `VerifiedBuild`)
SELECT g.`text`, 1, 0, 0, 0, 0, 0, 0, 0, g.`bt`, 0, 0, 0, 0, 0, 0, 0, 0 FROM `everlake_gt` g WHERE g.`bt` <> 0;
INSERT INTO `gossip_menu` (`MenuID`, `TextID`, `VerifiedBuild`) SELECT g.`menu`, g.`text`, 0 FROM `everlake_gt` g;
INSERT INTO `creature_template_gossip` (`CreatureID`, `MenuID`, `VerifiedBuild`) SELECT g.`creature`, g.`menu`, 0 FROM `everlake_gt` g;
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `k2`, `k3`, `k4`, `file`, `note`)
SELECT 'npc_text', g.`text`, 0, 0, 0, @EVERLAKE_FILE, CONCAT('BroadcastText ', g.`bt`, ' (Icy Veins live gossip, EG Link broadcast text)') FROM `everlake_gt` g WHERE g.`bt` <> 0;
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `k2`, `k3`, `k4`, `file`, `note`)
SELECT 'gossip_menu', g.`menu`, g.`text`, 0, 0, @EVERLAKE_FILE, 'menu for a gossip NPC that had none' FROM `everlake_gt` g;
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `k2`, `k3`, `k4`, `file`, `note`)
SELECT 'creature_template_gossip', g.`creature`, g.`menu`, 0, 0, @EVERLAKE_FILE, 'Icy Veins live gossip greeting' FROM `everlake_gt` g;
DROP TEMPORARY TABLE `everlake_gt`;

COMMIT;


-- ===== Everlake 2026_11_28_116_world_everlake_mob_lines_on_live_2.sql =====
-- Creatures that speak a line on live but say nothing on the realm, second pass.
-- 2026_11_28_116_world_everlake_mob_lines_on_live_2.sql: written by hand, not tried in game (2026-11-28).
--
-- Rechecked after 2026_11_28_104 against Wowhead Forever's Quotes: 333 spawned creatures with live quotes have no
-- creature_text. 49 of their lines are said by other creatures on the realm too, whose SmartAI says when. Here, the 25
-- whose line the realm says on aggro, or on an out-of-combat timer, and that have no C++ script and no Talk of their own:
--   on aggro: Zzarc' Vul, Mosh'Ogg Witch Doctor, Splinter Fist Enslaver, Hamhock, Mug'thol, Ohk'zi and the Dreadmaul
--   Ogre Mage and Warlock ("I'll crush you!" / "Me smash! You die!"), the Shadowhide gnolls, Yowler, Lieutenant Fangore
--   and Rot Hide Plague Weaver ("Grrrr... fresh meat!"), Defias Renegade Mage, Fedfennel, Morgan the Collector, Frostmane
--   Novice, the Dragonmaw Shadowwarder and Bonewarder, the Grom'gol Grunt, Stonesplinter Bonesnapper, Dro'zem the
--   Blasphemous, and Dockmaster Baren ("Guards! Help me!");
--   out of combat: the Venture Co. Surveyor and Tinkerer ("Work you dogs! Put your back into it!", every 30-45 seconds).
-- Left out: lines the realm says only from scripts or events (the Scourge invasion criers, Greatfather Winter's Helper,
-- Lady Dena Kennedy's emote reply, Ahab Wheathoof, Novice Warrior), creatures with a C++ script (Ras Frostwhisper,
-- Gordok Brute, Highlord Mograine, the Alterac warmasters), and the other lines with no realm counterpart.
-- As 2026_11_28_104: each line copies the realm's other creature_text row for it (text, type, broadcast text, sound,
-- emote) with Language 0; a creature's lines share group 0. The Talk copies the trigger the realm's speakers of that
-- line use most (event, chance, flags, timers, target).
-- Rows only go in while the creature has no creature_text rows, no ScriptName, an AIName of '' or SmartAI and no Talk in
-- its SmartAI; the new row takes the creature's next free SmartAI id. Every added row is recorded in
-- everlake_import_rows. Never edit this file once it is deployed: a later fix is a new file. Running it again changes
-- nothing.

CREATE TEMPORARY TABLE IF NOT EXISTS `everlake_import_rows` (
  `tbl` varchar(64) NOT NULL COMMENT 'world table of the row',
  `k1` bigint NOT NULL COMMENT 'the row''s key, in the table''s primary key order',
  `k2` bigint NOT NULL DEFAULT '0',
  `k3` bigint NOT NULL DEFAULT '0',
  `k4` bigint NOT NULL DEFAULT '0',
  `file` varchar(200) NOT NULL COMMENT 'the update file that added the row',
  `note` varchar(255) NOT NULL DEFAULT '' COMMENT 'the sources that gave it',
  PRIMARY KEY (`tbl`, `k1`, `k2`, `k3`, `k4`),
  KEY `file` (`file`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Rows the Everlake world import added';
SET @EVERLAKE_FILE := '2026_11_28_116_world_everlake_mob_lines_on_live_2.sql';

START TRANSACTION;

DROP TEMPORARY TABLE IF EXISTS `everlake_say`;
DROP TEMPORARY TABLE IF EXISTS `everlake_say`;
CREATE TEMPORARY TABLE `everlake_say` (`entry` INT UNSIGNED NOT NULL, `grp` TINYINT UNSIGNED NOT NULL, `idx` TINYINT UNSIGNED NOT NULL,
  `txt` TEXT NOT NULL, `type` TINYINT UNSIGNED NOT NULL, `lang` TINYINT UNSIGNED NOT NULL, `prob` FLOAT NOT NULL, `emote` INT UNSIGNED NOT NULL,
  `dur` INT UNSIGNED NOT NULL, `sound` INT UNSIGNED NOT NULL, `bt` INT NOT NULL, `range` TINYINT UNSIGNED NOT NULL, PRIMARY KEY (`entry`, `grp`, `idx`));
INSERT INTO `everlake_say` VALUES
(300, 0, 0, 'I''ll crush you!', 12, 0, 0, 0, 0, 0, 1925, 0),
(381, 0, 0, 'Guards! Help me!', 12, 0, 100, 0, 0, 0, 4566, 0),
(431, 0, 0, 'Grrrr... fresh meat!', 12, 0, 0, 0, 0, 0, 1870, 0),
(450, 0, 0, 'Feel the power of the Brotherhood!', 12, 0, 0, 0, 0, 0, 1867, 0),
(472, 0, 0, 'More bones to gnaw on...', 12, 0, 0, 0, 0, 0, 1871, 0),
(473, 0, 0, 'Ah, a chance to use this freshly sharpened blade.', 12, 0, 0, 0, 0, 0, 1865, 0),
(518, 0, 0, 'Grrrr... fresh meat!', 12, 0, 0, 0, 0, 0, 1870, 0),
(579, 0, 0, 'Grrrr... fresh meat!', 12, 0, 0, 0, 0, 0, 1870, 0),
(676, 0, 0, 'Work you dogs! Put your back into it!', 12, 0, 0, 0, 0, 0, 306, 0),
(677, 0, 0, 'Work you dogs! Put your back into it!', 12, 0, 0, 0, 0, 0, 306, 0),
(703, 0, 0, 'Grrrr... fresh meat!', 12, 0, 0, 0, 0, 0, 1870, 0),
(946, 0, 0, 'Killing you be easy.', 12, 0, 0, 0, 0, 0, 1909, 0),
(1038, 0, 0, 'For the Dragonmaw!', 12, 0, 0, 0, 0, 0, 1937, 0),
(1057, 0, 0, 'For the Dragonmaw!', 12, 0, 0, 0, 0, 0, 1937, 0),
(1064, 0, 0, 'For the Warchief!', 12, 0, 0, 0, 0, 0, 8891, 0),
(1144, 0, 0, 'I''ll crush you!', 12, 0, 0, 0, 0, 0, 1925, 0),
(1164, 0, 0, 'Crush!', 12, 0, 100, 0, 0, 0, 1913, 0),
(1487, 0, 0, 'I''ll crush you!', 12, 0, 0, 0, 0, 0, 1925, 0),
(1717, 0, 0, 'I''ll crush you!', 12, 0, 0, 0, 0, 0, 1925, 0),
(1940, 0, 0, 'Grrrr... fresh meat!', 12, 0, 0, 0, 0, 0, 1870, 0),
(2257, 0, 0, 'Me smash! You die!', 12, 0, 0, 0, 0, 0, 1926, 0),
(5975, 0, 0, 'I''ll crush you!', 12, 0, 0, 0, 0, 0, 1925, 0),
(5978, 0, 0, 'I''ll crush you!', 12, 0, 0, 0, 0, 0, 1925, 0),
(214456, 0, 0, 'You are no match for the Blackrock Orcs!', 12, 0, 0, 0, 0, 0, 1875, 0),
(222233, 0, 0, 'Me smash! You die!', 12, 0, 0, 0, 0, 0, 1926, 0);

-- the Talk: creature, event, chance, event flags, event params 1-4, target type
DROP TEMPORARY TABLE IF EXISTS `everlake_sayai`;
DROP TEMPORARY TABLE IF EXISTS `everlake_sayai`;
CREATE TEMPORARY TABLE `everlake_sayai` (`entry` INT UNSIGNED NOT NULL PRIMARY KEY, `ev` TINYINT UNSIGNED NOT NULL, `chance` TINYINT UNSIGNED NOT NULL,
  `eflags` SMALLINT UNSIGNED NOT NULL, `p1` INT UNSIGNED NOT NULL, `p2` INT UNSIGNED NOT NULL, `p3` INT UNSIGNED NOT NULL, `p4` INT UNSIGNED NOT NULL,
  `tt` TINYINT UNSIGNED NOT NULL, `rid` SMALLINT UNSIGNED NOT NULL DEFAULT 0, `ok` TINYINT NOT NULL DEFAULT 0);
INSERT INTO `everlake_sayai` (`entry`, `ev`, `chance`, `eflags`, `p1`, `p2`, `p3`, `p4`, `tt`) VALUES
(300, 4, 10, 1, 0, 0, 0, 0, 2),
(381, 4, 100, 1, 0, 0, 0, 0, 1),
(431, 4, 15, 1, 0, 0, 0, 0, 2),
(450, 4, 15, 1, 0, 0, 0, 0, 2),
(472, 4, 15, 1, 0, 0, 0, 0, 2),
(473, 4, 5, 1, 0, 0, 0, 0, 2),
(518, 4, 15, 1, 0, 0, 0, 0, 2),
(579, 4, 15, 1, 0, 0, 0, 0, 2),
(676, 1, 100, 0, 10000, 30000, 30000, 45000, 1),
(677, 1, 100, 0, 10000, 30000, 30000, 45000, 1),
(703, 4, 15, 1, 0, 0, 0, 0, 2),
(946, 4, 10, 1, 0, 0, 0, 0, 2),
(1038, 4, 15, 1, 0, 0, 0, 0, 2),
(1057, 4, 15, 1, 0, 0, 0, 0, 2),
(1064, 4, 10, 1, 0, 0, 0, 0, 2),
(1144, 4, 10, 1, 0, 0, 0, 0, 2),
(1164, 4, 10, 1, 0, 0, 0, 0, 2),
(1487, 4, 10, 1, 0, 0, 0, 0, 2),
(1717, 4, 10, 1, 0, 0, 0, 0, 2),
(1940, 4, 15, 1, 0, 0, 0, 0, 2),
(2257, 4, 10, 1, 0, 0, 0, 0, 2),
(5975, 4, 10, 1, 0, 0, 0, 0, 2),
(5978, 4, 10, 1, 0, 0, 0, 0, 2),
(214456, 4, 10, 1, 0, 0, 0, 0, 2),
(222233, 4, 10, 1, 0, 0, 0, 0, 2);

UPDATE `everlake_sayai` a JOIN `creature_template` c ON c.`entry` = a.`entry`
SET a.`ok` = 1,
    a.`rid` = IFNULL((SELECT MAX(s.`id`) + 1 FROM `smart_scripts` s WHERE s.`entryorguid` = a.`entry` AND s.`source_type` = 0), 0)
WHERE IFNULL(c.`ScriptName`, '') = '' AND IFNULL(c.`AIName`, '') IN ('', 'SmartAI')
  AND NOT EXISTS (SELECT 1 FROM `creature_text` t WHERE t.`CreatureID` = a.`entry`)
  AND NOT EXISTS (SELECT 1 FROM `smart_scripts` s WHERE s.`entryorguid` = a.`entry` AND s.`source_type` = 0 AND s.`action_type` = 1);

INSERT INTO `creature_text` (`CreatureID`, `GroupID`, `ID`, `Text`, `Type`, `Language`, `Probability`, `Emote`, `Duration`, `Sound`,
    `SoundPlayType`, `BroadcastTextId`, `TextRange`, `comment`)
SELECT x.`entry`, x.`grp`, x.`idx`, x.`txt`, x.`type`, x.`lang`, x.`prob`, x.`emote`, x.`dur`, x.`sound`, 0, x.`bt`, x.`range`,
       'Everlake: line said on live (Wowhead Forever quotes)'
FROM `everlake_say` x JOIN `everlake_sayai` a ON a.`entry` = x.`entry` WHERE a.`ok` = 1;
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `k2`, `k3`, `k4`, `file`, `note`)
SELECT 'creature_text', x.`entry`, x.`grp`, x.`idx`, 0, @EVERLAKE_FILE, CONCAT('line said on live, broadcast text ', x.`bt`)
FROM `everlake_say` x JOIN `everlake_sayai` a ON a.`entry` = x.`entry` WHERE a.`ok` = 1;

INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `Difficulties`, `event_type`, `event_phase_mask`, `event_chance`,
    `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `event_param_string`, `action_type`,
    `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `action_param7`,
    `action_param_string`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_param4`, `target_param_string`,
    `target_x`, `target_y`, `target_z`, `target_o`, `comment`)
SELECT a.`entry`, 0, a.`rid`, 0, '', a.`ev`, 0, a.`chance`, a.`eflags`, a.`p1`, a.`p2`, a.`p3`, a.`p4`, 0, '', 1, 0, 0, 0, 0, 0, 0, 0, '', a.`tt`, 0, 0, 0, 0, '',
       0, 0, 0, 0, IF(a.`ev` = 4, 'Everlake: on aggro - say line (Wowhead Forever quotes)', 'Everlake: out of combat - say line (Wowhead Forever quotes)')
FROM `everlake_sayai` a WHERE a.`ok` = 1;
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `k2`, `k3`, `k4`, `file`, `note`)
SELECT 'smart_scripts', a.`entry`, 0, a.`rid`, 0, @EVERLAKE_FILE, CONCAT('event ', a.`ev`, ': say group 0') FROM `everlake_sayai` a WHERE a.`ok` = 1;
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `k2`, `k3`, `k4`, `file`, `note`)
SELECT 'creature_template', c.`entry`, 0, 0, 116, @EVERLAKE_FILE, 'AIName '''' -> SmartAI (line said on live)'
FROM `everlake_sayai` a JOIN `creature_template` c ON c.`entry` = a.`entry` WHERE a.`ok` = 1 AND IFNULL(c.`AIName`, '') = '';
UPDATE `creature_template` c JOIN `everlake_sayai` a ON a.`entry` = c.`entry` SET c.`AIName` = 'SmartAI'
WHERE a.`ok` = 1 AND IFNULL(c.`AIName`, '') = '';

DROP TEMPORARY TABLE `everlake_sayai`;
DROP TEMPORARY TABLE `everlake_say`;

COMMIT;


-- ===== Everlake 2026_11_28_117_world_everlake_mob_spells_on_live_2.sql =====
-- Spawned creatures that cast spells on live but only melee on the realm, second pass.
-- 2026_11_28_117_world_everlake_mob_spells_on_live_2.sql: written by hand, not tried in game (2026-11-28).
--
-- Rechecked after 2026_11_28_102 with its rules: spawned creatures with no AIName, no ScriptName and no SmartAI rows,
-- against Wowhead Forever's abilities tab (core-applied Dazed spells, tame skills, Forever townsfolk ids and ids over
-- 1,000,000 left out; critters and companions left out; creatures with more than four spells left out). 329 cast on live:
-- 149 only spells no realm SmartAI casts, 31 with more than four spells. A spell gets the realm's most used SmartAI row for
-- it (event, timers, chance, flags, target) only when at least two creatures use that row and it needs no phase or link,
-- and a creature only gets rows when every spell it has a realm row for meets that. 25 creatures, 39 rows, most of them
-- creatures whose pages, spawns or tables came after 2026_11_28_102: the Emerald Dream's Nightmare Weaver, Deranged Ogre,
-- Nightterror and Terror Whelps, Wyrmkin Nightstalker, Shredder 9000, Ghamoo-Raja, the Dreamspring owlkin and Slirena,
-- Vengeful Son, Elrick, Ceruleos and Vengeful Spirit; the Argent Dawn's Deze Snowbane and Sir Malory Wheeler, Glordrum
-- Steelbeard, the Coldridge mountaineers, Ragged Scavenger, Servant of the Hand and Orthas, Stuart, the Warsong Raider and
-- Old Rusthowl.
-- Left out: Grimtooth (Wowhead folds several creatures' casts into his page, as 2026_11_28_102 found), spells already among a
-- creature's template auras (Zulian Stalker, Legashi Blackguard, Solstice, Whisperfur and Deelio's Sneak or buff), and the
-- 130 creatures whose spells only one realm creature's row times.
-- Rows only go in for a creature that still has no AIName, no ScriptName and no SmartAI rows of its own; a spell already
-- among its template auras is left out. The creature's AIName becomes SmartAI. Every added row and every changed
-- creature is recorded in everlake_import_rows. Never edit this file once it is deployed: a later fix is a new file.
-- Running it again changes nothing.

CREATE TEMPORARY TABLE IF NOT EXISTS `everlake_import_rows` (
  `tbl` varchar(64) NOT NULL COMMENT 'world table of the row',
  `k1` bigint NOT NULL COMMENT 'the row''s key, in the table''s primary key order',
  `k2` bigint NOT NULL DEFAULT '0',
  `k3` bigint NOT NULL DEFAULT '0',
  `k4` bigint NOT NULL DEFAULT '0',
  `file` varchar(200) NOT NULL COMMENT 'the update file that added the row',
  `note` varchar(255) NOT NULL DEFAULT '' COMMENT 'the sources that gave it',
  PRIMARY KEY (`tbl`, `k1`, `k2`, `k3`, `k4`),
  KEY `file` (`file`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Rows the Everlake world import added';
SET @EVERLAKE_FILE := '2026_11_28_117_world_everlake_mob_spells_on_live_2.sql';

START TRANSACTION;

-- entry, row id, event type, phase mask, chance, event flags, event params 1-5, spell, cast flags, triggered flags,
-- target type, target params 1-3 (copied from the realm's most used SmartAI row for that spell)
DROP TEMPORARY TABLE IF EXISTS `everlake_msp`;
DROP TEMPORARY TABLE IF EXISTS `everlake_msp`;
CREATE TEMPORARY TABLE `everlake_msp` (`entry` INT UNSIGNED NOT NULL, `rid` SMALLINT UNSIGNED NOT NULL, `ev` TINYINT UNSIGNED NOT NULL,
  `phase` SMALLINT UNSIGNED NOT NULL, `chance` TINYINT UNSIGNED NOT NULL, `eflags` SMALLINT UNSIGNED NOT NULL, `e1` INT UNSIGNED NOT NULL,
  `e2` INT UNSIGNED NOT NULL, `e3` INT UNSIGNED NOT NULL, `e4` INT UNSIGNED NOT NULL, `e5` INT UNSIGNED NOT NULL, `spell` INT UNSIGNED NOT NULL,
  `a2` INT UNSIGNED NOT NULL, `a3` INT UNSIGNED NOT NULL, `tt` TINYINT UNSIGNED NOT NULL, `t1` INT UNSIGNED NOT NULL, `t2` INT UNSIGNED NOT NULL,
  `t3` INT UNSIGNED NOT NULL, `ok` TINYINT NOT NULL DEFAULT 0, PRIMARY KEY (`entry`, `rid`));
INSERT INTO `everlake_msp` (`entry`, `rid`, `ev`, `phase`, `chance`, `eflags`, `e1`, `e2`, `e3`, `e4`, `e5`, `spell`, `a2`, `a3`, `tt`, `t1`, `t2`, `t3`) VALUES
(853, 0, 9, 0, 100, 0, 0, 5, 7000, 11000, 0, 11971, 0, 0, 2, 0, 0, 0),             -- Coldridge Mountaineer
(1509, 0, 0, 0, 100, 0, 3000, 3000, 4000, 4000, 0, 17253, 0, 0, 2, 0, 0, 0),       -- Ragged Scavenger
(2468, 0, 9, 0, 100, 0, 0, 5, 7000, 11000, 0, 11971, 0, 0, 2, 0, 0, 0),            -- Mountaineer Thar
(12197, 0, 0, 0, 100, 0, 5000, 5000, 5000, 5000, 0, 13736, 0, 0, 1, 0, 0, 0),      -- Glordrum Steelbeard
(15006, 0, 0, 0, 100, 0, 5000, 5000, 5000, 5000, 0, 13736, 0, 0, 1, 0, 0, 0),      -- Deze Snowbane
(15006, 1, 0, 0, 95, 0, 1000, 1000, 4000, 4000, 0, 15754, 0, 0, 2, 0, 0, 0),
(15006, 2, 0, 0, 100, 0, 5000, 8000, 9000, 13000, 0, 16856, 0, 0, 2, 0, 0, 0),
(15007, 0, 0, 0, 100, 0, 5000, 5000, 5000, 5000, 0, 13736, 0, 0, 1, 0, 0, 0),      -- Sir Malory Wheeler
(15007, 1, 0, 0, 95, 0, 1000, 1000, 4000, 4000, 0, 15754, 0, 0, 2, 0, 0, 0),
(15007, 2, 0, 0, 100, 0, 5000, 8000, 9000, 13000, 0, 16856, 0, 0, 2, 0, 0, 0),
(15080, 0, 54, 0, 100, 0, 0, 0, 0, 0, 0, 17321, 0, 0, 1, 0, 0, 0),                 -- Servant of the Hand
(203478, 0, 0, 0, 100, 0, 8000, 10000, 14000, 18000, 0, 6253, 0, 0, 2, 0, 0, 0),   -- Stuart
(212728, 0, 2, 0, 100, 1, 0, 30, 0, 0, 0, 8599, 0, 0, 1, 0, 0, 0),                 -- Warsong Raider
(221172, 0, 0, 0, 100, 0, 0, 0, 2000, 2000, 0, 9613, 64, 0, 2, 0, 0, 0),           -- Nightmare Weaver
(221174, 0, 63, 0, 100, 1, 0, 0, 0, 0, 0, 7165, 0, 0, 1, 0, 0, 0),                 -- Deranged Ogre
(221174, 1, 0, 0, 100, 0, 4000, 7000, 9000, 12000, 0, 10966, 0, 0, 2, 0, 0, 0),
(221176, 0, 0, 0, 100, 0, 0, 0, 2000, 2000, 0, 20821, 64, 0, 2, 0, 0, 0),          -- Nightterror Whelp
(221259, 0, 74, 0, 100, 0, 0, 40, 18000, 30000, 40, 15981, 0, 0, 7, 0, 0, 0),      -- Wyrmkin Nightstalker
(221259, 1, 74, 0, 100, 0, 0, 40, 35000, 45000, 40, 16561, 0, 0, 7, 0, 0, 0),
(221260, 0, 0, 0, 100, 0, 0, 0, 2000, 2000, 0, 20821, 64, 0, 2, 0, 0, 0),          -- Terror Whelp
(221267, 0, 0, 0, 100, 0, 5000, 9000, 9000, 11000, 0, 15584, 1, 0, 2, 0, 0, 0),    -- Shredder 9000
(221334, 0, 9, 0, 100, 0, 0, 5, 45000, 45000, 0, 6016, 0, 0, 2, 0, 0, 0),          -- Ghamoo-Raja
(221370, 0, 0, 0, 100, 0, 8000, 12000, 15000, 20000, 0, 3391, 0, 0, 1, 0, 0, 0),   -- Dreamspring Roguefeather
(221370, 1, 74, 0, 100, 0, 0, 20, 15000, 20000, 0, 11014, 0, 0, 9, 0, 0, 30),
(221371, 0, 0, 0, 100, 0, 10000, 14000, 18000, 25000, 0, 6728, 0, 0, 6, 0, 0, 0),  -- Dreamspring Stormcaller
(221371, 1, 74, 0, 100, 0, 0, 20, 15000, 20000, 0, 11014, 0, 0, 9, 0, 0, 30),
(221371, 2, 0, 0, 100, 0, 8000, 9000, 20000, 22000, 0, 12058, 0, 0, 2, 0, 0, 0),
(221377, 0, 0, 0, 100, 0, 2000, 4000, 14000, 18000, 0, 9080, 0, 0, 2, 0, 0, 0),    -- Vengeful Son
(221377, 1, 0, 0, 100, 0, 1000, 11000, 14000, 36000, 0, 11977, 0, 0, 2, 0, 0, 0),
(221391, 0, 0, 0, 100, 0, 10000, 14000, 18000, 25000, 0, 6728, 0, 0, 6, 0, 0, 0),  -- Slirena
(221391, 1, 74, 0, 100, 0, 0, 20, 15000, 20000, 0, 11014, 0, 0, 9, 0, 0, 30),
(221391, 2, 0, 0, 100, 0, 8000, 9000, 20000, 22000, 0, 12058, 0, 0, 2, 0, 0, 0),
(221575, 0, 0, 0, 100, 0, 5000, 8000, 9000, 13000, 0, 16856, 0, 0, 2, 0, 0, 0),    -- Elrick
(221651, 0, 0, 0, 100, 0, 8000, 8000, 20000, 20000, 0, 13443, 0, 0, 2, 0, 0, 0),   -- Ceruleos
(221651, 1, 0, 0, 100, 0, 1000, 5000, 8000, 9000, 0, 15089, 0, 0, 2, 0, 0, 0),
(221828, 0, 9, 0, 100, 0, 0, 8, 12000, 21000, 0, 7713, 0, 0, 1, 0, 0, 0),          -- Vengeful Spirit
(228619, 0, 54, 0, 100, 0, 0, 0, 0, 0, 0, 17321, 0, 0, 1, 0, 0, 0),                -- Orthas
(263935, 0, 9, 0, 100, 0, 0, 5, 45000, 45000, 0, 5781, 0, 0, 2, 0, 0, 0),          -- Old Rusthowl
(263935, 1, 0, 0, 100, 0, 8000, 8000, 20000, 20000, 0, 13443, 0, 0, 2, 0, 0, 0);
UPDATE `everlake_msp` m JOIN `creature_template` c ON c.`entry` = m.`entry` SET m.`ok` = 1
WHERE IFNULL(c.`AIName`, '') = '' AND IFNULL(c.`ScriptName`, '') = ''
  AND NOT EXISTS (SELECT 1 FROM `smart_scripts` s WHERE s.`entryorguid` = m.`entry` AND s.`source_type` = 0)
  AND NOT EXISTS (SELECT 1 FROM `creature_template_addon` a WHERE a.`entry` = m.`entry`
                    AND FIND_IN_SET(m.`spell`, REPLACE(TRIM(IFNULL(a.`auras`, '')), ' ', ',')) > 0);

INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `Difficulties`, `event_type`, `event_phase_mask`, `event_chance`,
    `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `event_param_string`, `action_type`,
    `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `action_param7`,
    `action_param_string`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_param4`, `target_param_string`,
    `target_x`, `target_y`, `target_z`, `target_o`, `comment`)
SELECT m.`entry`, 0, m.`rid`, 0, '', m.`ev`, m.`phase`, m.`chance`, m.`eflags`, m.`e1`, m.`e2`, m.`e3`, m.`e4`, m.`e5`, '', 11,
       m.`spell`, m.`a2`, m.`a3`, 0, 0, 0, 0, '', m.`tt`, m.`t1`, m.`t2`, m.`t3`, 0, '', 0, 0, 0, 0,
       CONCAT('Everlake: cast ', m.`spell`, ' (Wowhead Forever abilities; timing as the realm''s other casters)')
FROM `everlake_msp` m WHERE m.`ok` = 1;
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `k2`, `k3`, `k4`, `file`, `note`)
SELECT 'smart_scripts', m.`entry`, 0, m.`rid`, 0, @EVERLAKE_FILE, CONCAT('cast ', m.`spell`, ' (Wowhead Forever abilities)')
FROM `everlake_msp` m WHERE m.`ok` = 1;
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `k2`, `k3`, `k4`, `file`, `note`)
SELECT DISTINCT 'creature_template', m.`entry`, 0, 0, 117, @EVERLAKE_FILE, 'AIName '''' -> SmartAI (its live spells)'
FROM `everlake_msp` m WHERE m.`ok` = 1;
UPDATE `creature_template` c JOIN (SELECT DISTINCT `entry` FROM `everlake_msp` WHERE `ok` = 1) m ON m.`entry` = c.`entry`
SET c.`AIName` = 'SmartAI' WHERE IFNULL(c.`AIName`, '') = '' AND IFNULL(c.`ScriptName`, '') = '';
DROP TEMPORARY TABLE `everlake_msp`;

COMMIT;


-- ===== Everlake 2026_11_28_118_world_everlake_creature_levels_on_live.sql =====
-- Creatures whose level is missing or far from their level on live.
-- 2026_11_28_118_world_everlake_creature_levels_on_live.sql: written by hand, not tried in game (2026-11-28).
--
-- On this core a creature's level comes from creature_classic_level (or creature_classic_level_spawn for one spawn);
-- without either it scales with its ContentTuning, and with none of that it takes its area's tuning
-- (Creature::ApplyLevelScaling). Checked: every spawned creature (9,707) against Wowhead Forever's "Level" line, with
-- Icy Veins' recorded levels (from players' addons) and EG Link's sightings as second witnesses.
--   a) No level source at all: 74 creatures; 25 have a live level both Wowhead and Icy Veins (or EG Link) give, so they
--      get a creature_classic_level row: Forever NPCs such as Liv Bradford, Stuart, Elrick, Tyrisius, Deliana, Komuk,
--      Moonstrider, Talisara Valewind, the new trainers and townsfolk of 277xxx, and the barber Donovan Steelbeard.
--   b) A level more than 2 off Wowhead's range: 82 creatures; 74 where Icy Veins (or EG Link) agree with Wowhead get
--      live's range. Most came in with an inferred level: Cenarion Warden 5 -> 62, the Slumbering Druids 5 -> 60,
--      Skylord Omnuron, Kaylaena Springwhisper, Phoebe Highfeather and Highfeather Maverick 1 -> 60/61, Prowler and
--      Outcast Marauder 60 -> 41-43, the Dalaran children and pets 38/39 -> 4-7, Forever's riding mount showcases and
--      stable horses to 1-2, Peasant and Peon 58 -> 54-55, Theramore Guard 37 -> 57, Southshore Defender 32 -> 55.
-- Left out: creatures where only Wowhead gives a level (Lunar Festival Reveler, the training dummies, Terry Lawrence,
-- one Slumbering Druid, Ghost of Olgra, Performer, Hungry Patron) and the 49 without a live level.
-- A row changes only while its level is still what this file expects (a new row only while the creature has none).
-- Every change is recorded in everlake_import_rows. Never edit this file once it is deployed: a later fix is a new file.
-- Running it again changes nothing.

CREATE TEMPORARY TABLE IF NOT EXISTS `everlake_import_rows` (
  `tbl` varchar(64) NOT NULL COMMENT 'world table of the row',
  `k1` bigint NOT NULL COMMENT 'the row''s key, in the table''s primary key order',
  `k2` bigint NOT NULL DEFAULT '0',
  `k3` bigint NOT NULL DEFAULT '0',
  `k4` bigint NOT NULL DEFAULT '0',
  `file` varchar(200) NOT NULL COMMENT 'the update file that added the row',
  `note` varchar(255) NOT NULL DEFAULT '' COMMENT 'the sources that gave it',
  PRIMARY KEY (`tbl`, `k1`, `k2`, `k3`, `k4`),
  KEY `file` (`file`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Rows the Everlake world import added';
SET @EVERLAKE_FILE := '2026_11_28_118_world_everlake_creature_levels_on_live.sql';

START TRANSACTION;

-- entry, the level it has now (0/0 = no row), live's level range
DROP TEMPORARY TABLE IF EXISTS `everlake_lv`;
DROP TEMPORARY TABLE IF EXISTS `everlake_lv`;
CREATE TEMPORARY TABLE `everlake_lv` (`entry` INT UNSIGNED NOT NULL PRIMARY KEY, `old_min` TINYINT UNSIGNED NOT NULL,
  `old_max` TINYINT UNSIGNED NOT NULL, `lmin` TINYINT UNSIGNED NOT NULL, `lmax` TINYINT UNSIGNED NOT NULL);
INSERT INTO `everlake_lv` (`entry`, `old_min`, `old_max`, `lmin`, `lmax`) VALUES
(219, 20, 20, 45, 45), -- [UNUSED] Logan Mar
(32669, 30, 30, 1, 1), -- Colin
(203475, 0, 0, 30, 30), -- Liv Bradford
(203478, 0, 0, 10, 10), -- Stuart
(217836, 0, 0, 35, 35), -- Needletooth
(221575, 0, 0, 45, 45), -- Elrick
(221985, 0, 0, 40, 40), -- Tyrisius
(230319, 0, 0, 60, 60), -- Deliana
(243090, 58, 58, 1, 1), -- Elfin Rabbit
(248419, 58, 58, 1, 3), -- Mirt
(249226, 0, 0, 61, 61), -- Death Wailer
(249235, 1, 1, 60, 60), -- Kaylaena Springwhisper
(250942, 20, 20, 50, 50), -- Toumani Dabati
(251320, 58, 58, 54, 55), -- Peasant
(251321, 58, 58, 54, 55), -- Peon
(252364, 30, 30, 5, 5), -- Pancakes
(252536, 30, 30, 5, 5), -- Lulu
(252537, 30, 30, 5, 5), -- Misifus
(254131, 1, 1, 60, 60), -- Skylord Omnuron
(254284, 60, 60, 42, 43), -- Outcast Marauder
(255207, 60, 60, 41, 43), -- Prowler
(255560, 35, 35, 39, 41), -- Magram Guardian
(255701, 0, 0, 60, 60), -- Maralus
(256433, 39, 39, 32, 33), -- Woodworker
(256658, 39, 39, 25, 25), -- Gur'dok
(257673, 57, 57, 60, 60), -- Ugkragg
(258139, 22, 22, 40, 40), -- Frothrik Saegrund
(259056, 0, 0, 45, 45), -- Komuk
(259096, 5, 5, 62, 62), -- Cenarion Warden
(259232, 5, 5, 60, 60), -- Slumbering Druid
(259234, 5, 5, 60, 60), -- Slumbering Druid
(260471, 43, 43, 39, 39), -- Thrash
(260825, 1, 1, 60, 61), -- Phoebe Highfeather
(260860, 1, 1, 40, 40), -- Sentry Childers
(260873, 57, 57, 40, 40), -- Dudd Fizzlescroll
(261485, 37, 37, 57, 57), -- Theramore Guard
(261529, 30, 30, 40, 40), -- Riding Striped Frostsaber
(261578, 30, 30, 40, 40), -- Riding Striped Nightsaber
(261579, 30, 30, 1, 2), -- Riding Spotted Frostsaber
(261961, 55, 55, 60, 60), -- Hekshi
(262016, 55, 55, 49, 49), -- Fallen Adventurer
(262033, 54, 54, 60, 60), -- Suspicious Adventurer
(262143, 42, 42, 45, 45), -- Scout Raroul
(263749, 41, 41, 44, 44), -- Gronok the Butcher
(264473, 1, 1, 61, 61), -- Highfeather Maverick
(264663, 63, 63, 55, 55), -- Dead Orc
(265346, 21, 21, 50, 50), -- Aurian Highgrove
(265347, 20, 20, 50, 50), -- Bhalir Firebrew
(265348, 20, 20, 50, 50), -- Agriel Firebrew
(268313, 25, 25, 1, 1), -- Black Stallion
(268314, 25, 25, 1, 1), -- Brown Horse
(268316, 25, 25, 1, 1), -- Chestnut Mare
(268318, 25, 25, 1, 1), -- Pinto
(269139, 40, 40, 1, 1), -- Grey Riding Kodo
(269140, 40, 40, 1, 1), -- Brown Riding Kodo
(269647, 52, 52, 42, 42), -- Mus'hale
(269682, 38, 38, 5, 5), -- Dakotah
(269683, 39, 39, 4, 4), -- Marcus
(269684, 38, 38, 5, 5), -- Selene
(269685, 38, 38, 7, 7), -- Matthew
(269687, 38, 38, 5, 5), -- Katrixa
(269691, 39, 39, 5, 5), -- Horse
(269697, 39, 39, 5, 5), -- Luna
(269698, 39, 39, 5, 5), -- Aedamas
(270570, 39, 39, 55, 55), -- Justine Kai
(271736, 38, 38, 4, 4), -- Josh
(272260, 20, 20, 24, 24), -- Lost Stalker
(272284, 29, 29, 24, 24), -- Lost Defender
(272391, 0, 0, 56, 57), -- Moonstrider
(272641, 37, 37, 1, 1), -- Samantha Wheeler
(272914, 20, 20, 1, 1), -- Cat
(272944, 20, 20, 1, 1), -- Dog
(272957, 55, 55, 45, 45), -- Adelbert Edmunds
(272958, 55, 55, 45, 45), -- Rickard Hardee
(273264, 0, 0, 12, 12), -- Talisara Valewind
(274905, 55, 55, 1, 1), -- Seajay the Oar-Fetcher
(274921, 0, 0, 20, 20), -- Caretaker Kalvan
(274926, 0, 0, 1, 1), -- Buddy
(274965, 58, 58, 55, 55), -- Elderwild Alliance Defender
(275023, 16, 16, 40, 40), -- Furious Auberdine Sentinel
(275086, 32, 32, 55, 55), -- Southshore Defender
(276591, 0, 0, 26, 26), -- Spoogledorf
(276734, 6, 6, 1, 2), -- Swift White Mechanostrider
(276735, 6, 6, 1, 2), -- Swift Yellow Mechanostrider
(276736, 6, 6, 1, 2), -- Swift Green Mechanostrider
(276785, 8, 8, 1, 2), -- Swift Brown Steed
(276787, 9, 9, 1, 2), -- Swift White Steed
(276802, 0, 0, 41, 41), -- Shiro Hobblespark
(276808, 20, 20, 52, 52), -- Traveling Adventurer
(277037, 0, 0, 35, 35), -- Donovan Steelbeard
(277062, 0, 0, 25, 25), -- Ancelina
(277067, 0, 0, 11, 11), -- Vela El'wyth
(277285, 0, 0, 27, 27), -- Jamis Nulink
(277402, 0, 0, 11, 11), -- Xephos Lehparsi
(277723, 0, 0, 10, 10), -- Jaekal Galeshot
(277728, 0, 0, 9, 9), -- Gelia Shardsong
(277766, 0, 0, 12, 12), -- Angie Cilas
(278105, 0, 0, 5, 5), -- Morty
(278116, 0, 0, 9, 9); -- Adem Spiresong

-- only while the level is still what this file expects
DELETE x FROM `everlake_lv` x
WHERE (x.`old_min` = 0 AND EXISTS (SELECT 1 FROM `creature_classic_level` l WHERE l.`entry` = x.`entry`))
   OR (x.`old_min` <> 0 AND NOT EXISTS (SELECT 1 FROM `creature_classic_level` l WHERE l.`entry` = x.`entry`
                                        AND l.`level_min` = x.`old_min` AND l.`level_max` = x.`old_max`))
   OR NOT EXISTS (SELECT 1 FROM `creature_template` t WHERE t.`entry` = x.`entry`);
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `k2`, `k3`, `k4`, `file`, `note`)
SELECT 'creature_classic_level', x.`entry`, 0, 0, 118, @EVERLAKE_FILE,
       CONCAT(IF(x.`old_min` = 0, 'new row', CONCAT('level ', x.`old_min`, '-', x.`old_max`)), ' -> ', x.`lmin`, '-', x.`lmax`,
              ' (Wowhead Forever level, Icy Veins / EG Link recorded levels)')
FROM `everlake_lv` x;
INSERT INTO `creature_classic_level` (`entry`, `level_min`, `level_max`)
SELECT x.`entry`, x.`lmin`, x.`lmax` FROM `everlake_lv` x
ON DUPLICATE KEY UPDATE `level_min` = VALUES(`level_min`), `level_max` = VALUES(`level_max`);
DROP TEMPORARY TABLE `everlake_lv`;

COMMIT;


-- ===== Everlake 2026_11_28_119_world_everlake_creature_health_on_live.sql =====
-- Forever creatures whose health multiplier is the import default (1.0) where live has another.
-- 2026_11_28_119_world_everlake_creature_health_on_live.sql: written by hand, not tried in game (2026-11-28).
--
-- Vanilla creatures (those in creature_classic_stats) take their health from the class-and-level base times their own
-- multiplier; checked against EG Link's recorded live max health (849 creature-levels), they match (median 1.00). The
-- creatures Forever added take it from the client's expected stats times creature_template_difficulty.HealthModifier.
-- Checked: Icy Veins' live health multiplier for each spawned one (2,010 compared): 1,558 equal the realm's, so the two
-- are the same value. Of the other 452, 368 have the realm at exactly 1.0, the default their import gave, and a different
-- multiplier on live: 254 between 1 and 3 (the Silverwing and Warsong troops, Wyrmkin, Legashi, Shadowvale, Blackthorne),
-- 69 between 3 and 10, 28 at 10 or more (the Emerald Dream rares Ylanthrius, Larsera, Florius, Slirena, Tyrannikus and
-- Shredder 9000 at 25, Vvarc' Zul, Amokarok and Zalius at 15, The Giant, Executor Asharell, Pherry Leftee), and 17 below 1
-- (critters and pets at 0.01, minor adds at 0.1 to 0.8). 366 of them get live's multiplier.
-- Left out: the training dummies 176443 and 177469 (live's 10000 keeps them standing; here they stay killable), and the 84
-- whose realm value is not 1.0, set on purpose (Blackmaw Hold's tuned bosses, the Archmages of Dalaran).
-- Rows change only while HealthModifier is still 1. Every change is recorded in everlake_import_rows. Never edit this file
-- once it is deployed: a later fix is a new file. Running it again changes nothing.

CREATE TEMPORARY TABLE IF NOT EXISTS `everlake_import_rows` (
  `tbl` varchar(64) NOT NULL COMMENT 'world table of the row',
  `k1` bigint NOT NULL COMMENT 'the row''s key, in the table''s primary key order',
  `k2` bigint NOT NULL DEFAULT '0',
  `k3` bigint NOT NULL DEFAULT '0',
  `k4` bigint NOT NULL DEFAULT '0',
  `file` varchar(200) NOT NULL COMMENT 'the update file that added the row',
  `note` varchar(255) NOT NULL DEFAULT '' COMMENT 'the sources that gave it',
  PRIMARY KEY (`tbl`, `k1`, `k2`, `k3`, `k4`),
  KEY `file` (`file`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Rows the Everlake world import added';
SET @EVERLAKE_FILE := '2026_11_28_119_world_everlake_creature_health_on_live.sql';

START TRANSACTION;

DROP TEMPORARY TABLE IF EXISTS `everlake_hm`;
DROP TEMPORARY TABLE IF EXISTS `everlake_hm`;
CREATE TEMPORARY TABLE `everlake_hm` (`entry` INT UNSIGNED NOT NULL PRIMARY KEY, `hm` FLOAT NOT NULL);
INSERT INTO `everlake_hm` (`entry`, `hm`) VALUES
(185333, 1.02),
(205153, 3),
(210995, 1.3),
(212252, 50),
(212699, 2.02),
(212703, 5),
(212706, 3),
(212727, 2),
(212728, 3),
(212729, 5),
(215655, 1.2),
(217305, 1.15),
(218032, 3),
(218160, 1.25),
(221204, 25),
(221206, 15),
(221207, 15),
(221259, 3),
(221263, 3),
(221265, 25),
(221266, 15),
(221267, 25),
(221325, 3),
(221331, 25),
(221334, 20),
(221367, 3),
(221391, 25),
(221393, 25),
(221587, 1.25),
(221651, 1.3),
(221740, 4.5),
(221928, 1.25),
(221933, 1.2),
(221935, 1.2),
(222478, 1.2),
(222789, 25),
(227853, 1.02),
(228216, 1.25),
(228619, 1.35),
(228956, 3),
(229018, 1.35),
(235892, 4),
(235903, 1.3),
(235906, 1.25),
(235909, 1.3),
(236028, 1.3),
(236496, 1.3),
(236770, 1.3),
(236874, 1.2),
(236876, 1.1),
(237007, 1.3),
(239822, 1.2),
(239831, 1.25),
(239939, 1.3),
(239971, 1.3),
(240482, 1.2),
(243090, 0.01),
(243855, 1.05),
(244511, 1.1),
(244512, 1.1),
(244517, 1.3),
(244525, 1.425),
(244949, 0.01),
(247006, 1.3),
(247013, 1.3),
(247015, 4.5),
(247470, 1.3),
(247473, 1.25),
(247972, 6),
(248041, 1.225),
(248042, 1.175),
(248266, 1.1),
(248278, 3),
(248299, 3),
(248366, 10),
(248367, 1.05),
(248464, 3),
(248755, 1.3),
(248779, 1.05),
(249051, 3.5),
(249052, 10),
(249053, 1.25),
(249220, 1.25),
(249221, 1.3),
(249222, 1.3),
(249223, 0.8),
(249228, 1.35),
(249229, 1.45),
(249230, 1.3),
(249234, 10),
(249235, 3.05),
(249236, 10.1),
(249247, 1.21),
(249474, 1.25),
(249476, 0.01),
(249490, 1.76),
(249491, 1.3),
(249493, 1.2),
(249549, 1.05),
(249551, 1.4),
(249853, 1.25),
(249855, 1.25),
(250936, 2),
(250942, 2.5),
(251199, 3.5),
(251488, 8),
(252063, 1.25),
(252096, 1.4),
(252116, 1.25),
(252364, 0.01),
(252536, 0.01),
(252537, 0.01),
(253274, 4),
(253279, 1.02),
(253280, 1.05),
(253306, 2),
(253310, 0.5),
(253360, 0.9),
(253446, 0.5),
(254131, 1.35),
(254284, 1.15),
(254357, 1.15),
(254501, 0.1),
(254572, 0.1),
(254644, 5.05),
(255009, 3),
(255038, 3),
(255151, 2),
(255191, 3),
(255238, 1.1),
(255247, 0.8),
(255305, 3),
(255560, 1.15),
(255683, 1.2),
(255685, 1.2),
(255759, 3),
(255771, 1.2),
(255773, 1.2),
(255775, 1.35),
(255829, 10),
(255849, 1.2),
(255850, 1.4),
(255887, 1.25),
(255890, 2),
(255891, 1.15),
(255894, 1.05),
(255895, 1.15),
(255897, 1.05),
(255993, 3),
(255996, 2),
(256222, 1.2),
(256418, 1.4),
(256492, 1.1),
(256626, 1.5),
(256627, 1.5),
(256629, 1.5),
(256646, 1.5),
(256650, 1.5),
(256655, 1.1),
(256657, 1.25),
(256658, 1.02),
(256660, 1.5),
(256673, 1.05),
(256710, 1.1),
(256714, 0.2),
(256809, 1.25),
(256978, 1.3),
(257001, 3),
(257055, 1.5),
(257057, 1.5),
(257059, 7),
(257062, 1.4),
(257292, 3),
(257294, 3),
(257753, 5),
(257808, 1.3),
(257915, 1.2),
(258031, 1.2),
(258043, 1.3),
(258139, 1.3),
(258203, 1.3),
(258380, 1.35),
(258697, 1.02),
(259096, 4),
(259254, 1.15),
(259385, 1.1),
(259585, 1.35),
(259620, 1.3),
(259695, 1.25),
(259766, 1.1),
(259874, 1.25),
(259875, 1.5),
(259876, 1.25),
(259897, 2),
(259901, 1.35),
(259961, 1.05),
(259962, 1.05),
(260148, 1.2),
(260211, 3),
(260231, 1.05),
(260235, 1.75),
(260271, 1.25),
(260343, 1.1),
(260359, 1.15),
(260405, 1.05),
(260419, 1.35),
(260422, 1.1),
(260440, 1.4),
(260443, 1.4),
(260444, 1.4),
(260471, 1.15),
(260487, 1.02),
(260494, 2),
(260525, 1.05),
(260540, 1.15),
(260543, 3),
(260558, 1.2),
(260559, 1.15),
(260560, 1.15),
(260561, 1.15),
(260562, 1.25),
(260563, 1.15),
(260564, 1.15),
(260565, 1.15),
(260566, 1.15),
(260568, 1.15),
(260569, 1.15),
(260570, 1.15),
(260626, 10),
(260661, 1.5),
(260818, 1.4),
(260822, 1.1),
(260825, 1.25),
(260826, 1.3),
(260857, 1.05),
(261366, 2),
(261371, 1.25),
(261898, 1.5),
(262119, 1.3),
(262167, 1.5),
(262397, 1.2),
(262469, 1.1),
(262471, 1.02),
(262504, 2),
(262838, 1.15),
(263071, 1.75),
(263120, 1.15),
(263190, 1.2),
(263230, 1.5),
(263326, 1.02),
(263367, 1.05),
(263384, 1.02),
(263569, 20),
(263570, 20),
(263644, 50),
(263749, 1.5),
(264079, 0.75),
(264082, 2.3),
(264089, 1.1),
(264306, 3.3),
(264333, 10),
(264473, 1.3),
(264508, 4),
(264521, 1.3),
(264570, 1.35),
(264663, 2),
(264867, 5),
(265026, 3.2),
(265346, 1.2),
(265347, 1.3),
(265348, 1.05),
(265375, 3),
(265586, 1.1),
(265788, 1.1),
(265809, 1.02),
(265810, 1.02),
(265811, 1.02),
(265866, 1.35),
(265883, 1.35),
(265895, 1.1),
(265962, 1.35),
(266216, 1.25),
(266357, 1.15),
(266508, 1.25),
(266524, 1.25),
(266593, 1.25),
(266802, 2),
(266851, 3),
(266852, 3.1),
(267008, 1.35),
(267097, 2),
(267109, 1.1),
(267113, 5),
(267121, 2),
(267125, 1.35),
(267158, 5),
(267182, 4),
(267214, 1.1),
(267307, 8),
(267308, 2),
(267314, 2),
(267439, 8),
(268044, 7),
(268168, 1.25),
(268511, 1.05),
(268605, 10),
(269152, 1.2),
(269153, 2),
(269213, 7),
(269275, 1.6),
(269276, 1.6),
(269577, 2),
(269756, 2.5),
(270054, 1.25),
(270094, 3),
(270196, 1.5),
(270294, 3.5),
(270451, 20),
(270693, 1.5),
(270723, 1.15),
(270727, 1.15),
(270772, 2.5),
(271322, 1.02),
(271336, 3.5),
(271338, 5),
(271373, 5),
(271446, 8),
(271458, 5),
(271460, 5),
(271481, 3),
(271698, 3),
(271866, 2),
(272116, 3),
(272173, 3),
(272260, 1.15),
(272273, 1.2),
(272284, 1.2),
(272291, 1.5),
(272307, 3),
(272315, 1.3),
(272612, 1.05),
(272692, 1.05),
(272914, 0.01),
(272957, 1.35),
(272958, 1.35),
(274257, 13),
(274258, 15),
(274905, 1.1),
(274911, 1.1),
(274935, 2),
(274965, 2),
(274974, 2),
(274978, 2),
(275023, 2),
(275035, 2),
(275086, 2),
(275102, 2),
(275174, 3.9),
(275273, 3),
(275276, 3),
(275744, 1.1),
(276246, 6.5),
(276808, 1.05),
(276810, 1.05),
(277474, 0.7),
(277730, 1.25);
DELETE x FROM `everlake_hm` x
WHERE NOT EXISTS (SELECT 1 FROM `creature_template_difficulty` d WHERE d.`Entry` = x.`entry` AND d.`DifficultyID` = 0 AND d.`HealthModifier` = 1)
   OR EXISTS (SELECT 1 FROM `creature_classic_stats` s WHERE s.`entry` = x.`entry`);
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `k2`, `k3`, `k4`, `file`, `note`)
SELECT 'creature_template_difficulty', x.`entry`, 119, 0, 0, @EVERLAKE_FILE, CONCAT('HealthModifier 1 -> ', x.`hm`, ' (Icy Veins live health multiplier)')
FROM `everlake_hm` x;
UPDATE `creature_template_difficulty` d JOIN `everlake_hm` x ON x.`entry` = d.`Entry`
SET d.`HealthModifier` = x.`hm` WHERE d.`DifficultyID` = 0;
DROP TEMPORARY TABLE `everlake_hm`;

COMMIT;


-- ===== Everlake 2026_11_28_120_world_everlake_creature_mana_on_live.sql =====
-- Forever creatures whose mana multiplier is the import default (1.0) where live has another.
-- 2026_11_28_120_world_everlake_creature_mana_on_live.sql: written by hand, not tried in game (2026-11-28).
--
-- Vanilla creatures (creature_classic_stats) take their mana from the class-and-level base times their own multiplier;
-- checked against Wowhead Forever's "Mana" line, 1,216 of 1,224 are within 10%. The creatures Forever added take it from
-- the client's expected stats times creature_template_difficulty.ManaModifier. Checked against Icy Veins' live power
-- multiplier (2,010 compared): 1,919 equal the realm's. 91 differ, 89 of them with the realm at exactly 1.0, the default
-- their import gave; 78 get live's multiplier here, among them the Emerald Dream rares (Ylanthrius, Larsera, Florius,
-- Tyrannikus and Amokarok at 10, Vvarc' Zul and The Giant at 15), the Wyrmkin Nightstalker and Starhunter, the Silverwing
-- Dryad and Warsong Shaman, the Legashi casters, and Forever's other caster mobs and rares.
-- Left out: the Odd Totems (100) and Barkskin Matriarch (701), whose live values look like a data slip, and the
-- creatures whose realm value is not 1.0, set on purpose (the Archmages of Dalaran).
-- Rows change only while ManaModifier is still 1. Every change is recorded in everlake_import_rows. Never edit this file
-- once it is deployed: a later fix is a new file. Running it again changes nothing.

CREATE TEMPORARY TABLE IF NOT EXISTS `everlake_import_rows` (
  `tbl` varchar(64) NOT NULL COMMENT 'world table of the row',
  `k1` bigint NOT NULL COMMENT 'the row''s key, in the table''s primary key order',
  `k2` bigint NOT NULL DEFAULT '0',
  `k3` bigint NOT NULL DEFAULT '0',
  `k4` bigint NOT NULL DEFAULT '0',
  `file` varchar(200) NOT NULL COMMENT 'the update file that added the row',
  `note` varchar(255) NOT NULL DEFAULT '' COMMENT 'the sources that gave it',
  PRIMARY KEY (`tbl`, `k1`, `k2`, `k3`, `k4`),
  KEY `file` (`file`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Rows the Everlake world import added';
SET @EVERLAKE_FILE := '2026_11_28_120_world_everlake_creature_mana_on_live.sql';

START TRANSACTION;

DROP TEMPORARY TABLE IF EXISTS `everlake_mm`;
DROP TEMPORARY TABLE IF EXISTS `everlake_mm`;
CREATE TEMPORARY TABLE `everlake_mm` (`entry` INT UNSIGNED NOT NULL PRIMARY KEY, `mm` FLOAT NOT NULL);
INSERT INTO `everlake_mm` (`entry`, `mm`) VALUES
(212703, 2),
(212729, 2),
(221172, 3),
(221204, 10),
(221206, 15),
(221207, 10),
(221259, 3),
(221265, 10),
(221325, 5),
(221331, 10),
(221393, 10),
(222789, 15),
(235892, 3),
(247015, 3),
(247195, 2),
(247209, 3),
(247235, 3),
(247248, 3),
(247972, 2),
(248278, 1.5),
(249230, 2),
(249235, 6),
(249236, 5),
(250621, 2),
(250942, 2),
(251488, 5),
(253201, 2),
(255262, 2.5),
(255271, 2.5),
(255276, 2.5),
(255309, 2.5),
(255364, 2.5),
(255373, 3),
(255377, 2.5),
(255702, 5),
(255849, 1.15),
(255850, 1.1),
(255993, 3),
(255995, 2.5),
(255997, 4),
(256222, 1.5),
(256236, 3),
(257016, 10),
(257087, 3),
(257753, 5),
(258668, 2.5),
(260148, 1.3),
(260626, 2),
(261812, 2),
(261813, 2),
(261968, 3),
(262127, 2),
(262684, 1.5),
(263071, 1.15),
(264306, 2),
(267113, 5),
(267182, 1.2),
(267307, 1.33),
(267439, 5),
(268044, 7),
(268605, 3),
(268864, 3),
(269695, 2),
(269756, 5),
(270451, 5),
(270571, 2.5),
(270892, 2),
(271338, 2),
(271373, 2),
(271458, 2),
(271460, 2),
(271462, 2),
(271742, 2),
(271780, 2.5),
(271784, 2.5),
(272307, 3),
(275174, 2),
(276246, 2);
DELETE x FROM `everlake_mm` x
WHERE NOT EXISTS (SELECT 1 FROM `creature_template_difficulty` d WHERE d.`Entry` = x.`entry` AND d.`DifficultyID` = 0 AND d.`ManaModifier` = 1)
   OR EXISTS (SELECT 1 FROM `creature_classic_stats` s WHERE s.`entry` = x.`entry`);
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `k2`, `k3`, `k4`, `file`, `note`)
SELECT 'creature_template_difficulty', x.`entry`, 120, 0, 0, @EVERLAKE_FILE, CONCAT('ManaModifier 1 -> ', x.`mm`, ' (Icy Veins live power multiplier)')
FROM `everlake_mm` x;
UPDATE `creature_template_difficulty` d JOIN `everlake_mm` x ON x.`entry` = d.`Entry`
SET d.`ManaModifier` = x.`mm` WHERE d.`DifficultyID` = 0;
DROP TEMPORARY TABLE `everlake_mm`;

COMMIT;


-- ===== Everlake 2026_11_28_121_world_everlake_beast_attack_speed_on_live.sql =====
-- Tameable beasts that swing at 2.0 seconds on the realm but faster or slower on live.
-- 2026_11_28_121_world_everlake_beast_attack_speed_on_live.sql: written by hand, not tried in game (2026-11-28).
--
-- Wowhead Forever shows "Attack Speed" for tameable beasts. Checked: every spawned creature that has one (575) against its
-- BaseAttackTime: 549 match. The 26 that do not are mostly Forever's own beasts left at the default 2000 ms. The realm's
-- other beasts keep their live speed in both places: BaseAttackTime (the wild beast's swing) and a Faster or Slower
-- Attack passive in classic_pet_tame_spell (what a tamed one keeps, Pet::SyncTameAttackSpeed): 31 of the 36 Faster Attack
-- III beasts swing at 1500 ms, 23 of the 26 Faster Attack V ones at 1300.
--   a) BaseAttackTime to live's speed, 26 beasts: 1.3 (Gorefang, Ghostfang Alpha, Ornery Galestrider, Fernfeather, the
--      Wildplains Patriarch and Huntress, Old Rusthowl, Shal'ma), 1.4 (Prideclaw), 1.5 (Giggler, Nightsaber Guardian, the
--      Galestriders, Vulgara the Insatiable, Slydris, Broodmother Valraxx, Coldrasp), 1.6 (Mystmane, Ombassa), 2.2 (Hyjal
--      Bear), 2.5 (the Urserae, Urs'anah, Matriarch Bristlefur), and Gharrik 1.3 -> 2.0.
--   b) The passive for a tamed one, for the 8 that lack it: Faster Attack V (1263107, 1.3 s) for Gorefang, Ghostfang Alpha,
--      the Wildplains Patriarch and Huntress and Old Rusthowl; Faster Attack III (1263102, 1.5 s) for the Nightsaber
--      Guardian and Broodmother Valraxx; Faster Attack II (1263100, 1.6 s) for Ombassa. The Hyjal Bear's 2.2 s has no rank.
-- Rows change only while BaseAttackTime is still what this file expects; a passive goes in only while the beast has no
-- attack-speed passive. Every change is recorded in everlake_import_rows. Never edit this file once it is deployed: a later
-- fix is a new file. Running it again changes nothing.

CREATE TEMPORARY TABLE IF NOT EXISTS `everlake_import_rows` (
  `tbl` varchar(64) NOT NULL COMMENT 'world table of the row',
  `k1` bigint NOT NULL COMMENT 'the row''s key, in the table''s primary key order',
  `k2` bigint NOT NULL DEFAULT '0',
  `k3` bigint NOT NULL DEFAULT '0',
  `k4` bigint NOT NULL DEFAULT '0',
  `file` varchar(200) NOT NULL COMMENT 'the update file that added the row',
  `note` varchar(255) NOT NULL DEFAULT '' COMMENT 'the sources that gave it',
  PRIMARY KEY (`tbl`, `k1`, `k2`, `k3`, `k4`),
  KEY `file` (`file`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Rows the Everlake world import added';
SET @EVERLAKE_FILE := '2026_11_28_121_world_everlake_beast_attack_speed_on_live.sql';

START TRANSACTION;

-- a) creature, BaseAttackTime now, live's
DROP TEMPORARY TABLE IF EXISTS `everlake_bat`;
DROP TEMPORARY TABLE IF EXISTS `everlake_bat`;
CREATE TEMPORARY TABLE `everlake_bat` (`entry` INT UNSIGNED NOT NULL PRIMARY KEY, `old` INT UNSIGNED NOT NULL, `new` INT UNSIGNED NOT NULL);
INSERT INTO `everlake_bat` (`entry`, `old`, `new`) VALUES
(12431, 2000, 1300), (14228, 2000, 1500), (213795, 1300, 2000), (244525, 2000, 2200), (249225, 2000, 1300),
(249493, 2000, 1500), (250926, 2000, 2500), (250928, 2000, 2500), (250937, 2000, 2500), (251115, 2000, 2500),
(251245, 2000, 1400), (251661, 2000, 1500), (251707, 2000, 1300), (254589, 2000, 1500), (255887, 2000, 1500),
(256492, 2000, 1300), (259054, 2000, 1300), (259055, 2000, 1300), (259388, 2000, 1600), (262523, 2000, 1500),
(263315, 2000, 1600), (263935, 2000, 1300), (264082, 2000, 1500), (274300, 2000, 1500), (276189, 2000, 2500),
(276198, 2000, 1300);
DELETE b FROM `everlake_bat` b
WHERE NOT EXISTS (SELECT 1 FROM `creature_template` t WHERE t.`entry` = b.`entry` AND t.`BaseAttackTime` = b.`old`);
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `k2`, `k3`, `k4`, `file`, `note`)
SELECT 'creature_template', b.`entry`, 0, 0, 121, @EVERLAKE_FILE, CONCAT('BaseAttackTime ', b.`old`, ' -> ', b.`new`, ' (Wowhead Forever attack speed)')
FROM `everlake_bat` b;
UPDATE `creature_template` t JOIN `everlake_bat` b ON b.`entry` = t.`entry` SET t.`BaseAttackTime` = b.`new`;
DROP TEMPORARY TABLE `everlake_bat`;

-- b) the attack-speed passive a tamed one keeps
DROP TEMPORARY TABLE IF EXISTS `everlake_bap`;
DROP TEMPORARY TABLE IF EXISTS `everlake_bap`;
CREATE TEMPORARY TABLE `everlake_bap` (`creature` INT UNSIGNED NOT NULL PRIMARY KEY, `spell` INT UNSIGNED NOT NULL);
INSERT INTO `everlake_bap` (`creature`, `spell`) VALUES
(12431, 1263107), (249225, 1263107), (249493, 1263102), (259054, 1263107), (259055, 1263107), (263315, 1263100),
(263935, 1263107), (264082, 1263102);
DELETE p FROM `everlake_bap` p
WHERE NOT EXISTS (SELECT 1 FROM `creature_template` t WHERE t.`entry` = p.`creature`)
   OR EXISTS (SELECT 1 FROM `classic_pet_tame_spell` s WHERE s.`CreatureEntry` = p.`creature`
              AND s.`SpellId` IN (1263099, 1263100, 1263102, 1263104, 1263107, 1263109, 1263110, 1263111, 1263113, 1263114));
INSERT INTO `classic_pet_tame_spell` (`CreatureEntry`, `SpellId`) SELECT p.`creature`, p.`spell` FROM `everlake_bap` p;
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `k2`, `k3`, `k4`, `file`, `note`)
SELECT 'classic_pet_tame_spell', p.`creature`, p.`spell`, 0, 0, @EVERLAKE_FILE, 'attack-speed passive for live''s attack speed (Wowhead Forever)'
FROM `everlake_bap` p;
DROP TEMPORARY TABLE `everlake_bap`;

COMMIT;


-- ===== Everlake 2026_11_28_122_world_everlake_loot_rates_on_live_3.sql =====
-- Loot chances far from live where both live sources agree.
-- 2026_11_28_122_world_everlake_loot_rates_on_live_3.sql: written by hand, not tried in game (2026-11-28).
--
-- After 2026_11_25_24 and 2026_11_25_25: every spawned creature's own loot rows (GroupId 0, not QuestRequired, on a table
-- no other creature uses) against Wowhead Forever's drop counts, where the item dropped 20 or more times in 200 or more
-- kills: 32,140 rows compared, 28,324 within half to twice live. Of the rest, 864 are confirmed by Icy Veins' recorded
-- chance (within 0.6 to 1.6 of Wowhead's). Here the 335 of them that are at least half a percentage point off; the
-- others differ by less (a 0.32% crate where live gives 0.1%) and are left for now.
-- Most: Sealed Expert's and Journeyman's Writs (262889, 262888) at 0.01-0.04% where live drops them in 0.5 to 3% of
-- kills, on 39 creatures (Scarlet Monastery, Razorfen, Zul'Farrak, the Plaguelands, Forever's own camps); the Scarlet
-- Monastery's Forever scrolls 215374-215376 at 0.01% (live 0.5 to 0.9%); items Forever's own creatures came in with at a
-- flat 3% or an inferred 1 to 7%, where live gives far more (Shadowgale and Highlands Ursera 4775/6889: 53 to 70%) or
-- far less (the Mana Fiend, the Remnants, the Suffused Treant and the 2506xx/2634xx camps: 0.3 to 2.5%); and a few dozen
-- other items at 1 to 86% that live gives at other rates.
-- Left out: the Blackmaw Hold items (249695, 273050), whose rates come from its own loot design, and rows Icy Veins
-- does not confirm.
-- A row changes only while its chance is still what this file expects. Every change is recorded in everlake_import_rows.
-- Never edit this file once it is deployed: a later fix is a new file. Running it again changes nothing.

CREATE TEMPORARY TABLE IF NOT EXISTS `everlake_import_rows` (
  `tbl` varchar(64) NOT NULL COMMENT 'world table of the row',
  `k1` bigint NOT NULL COMMENT 'the row''s key, in the table''s primary key order',
  `k2` bigint NOT NULL DEFAULT '0',
  `k3` bigint NOT NULL DEFAULT '0',
  `k4` bigint NOT NULL DEFAULT '0',
  `file` varchar(200) NOT NULL COMMENT 'the update file that added the row',
  `note` varchar(255) NOT NULL DEFAULT '' COMMENT 'the sources that gave it',
  PRIMARY KEY (`tbl`, `k1`, `k2`, `k3`, `k4`),
  KEY `file` (`file`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Rows the Everlake world import added';
SET @EVERLAKE_FILE := '2026_11_28_122_world_everlake_loot_rates_on_live_3.sql';

START TRANSACTION;

-- loot table, item, chance now, live's, drops, kills
DROP TEMPORARY TABLE IF EXISTS `everlake_lr`;
DROP TEMPORARY TABLE IF EXISTS `everlake_lr`;
CREATE TEMPORARY TABLE `everlake_lr` (`loot` INT UNSIGNED NOT NULL, `item` INT UNSIGNED NOT NULL, `old` FLOAT NOT NULL, `new` FLOAT NOT NULL,
  `drops` INT UNSIGNED NOT NULL, `kills` INT UNSIGNED NOT NULL, PRIMARY KEY (`loot`, `item`));
INSERT INTO `everlake_lr` (`loot`, `item`, `old`, `new`, `drops`, `kills`) VALUES
(644, 2287, 5.28, 1.181, 70, 5927),
(1019, 211854, 1.02, 0.258, 24, 9296),
(1023, 211784, 1.49, 0.545, 48, 8814),
(1023, 211853, 1.05, 0.374, 33, 8814),
(1023, 211854, 1.02, 0.499, 44, 8814),
(1051, 211853, 1.05, 0.446, 33, 7407),
(1052, 211854, 1.02, 0.323, 20, 6184),
(1052, 248689, 0.88, 0.323, 20, 6184),
(1053, 211853, 1.05, 0.365, 22, 6022),
(1053, 248689, 0.88, 0.332, 20, 6022),
(1711, 262888, 0.04, 0.671, 64, 9534),
(2069, 248685, 1.03, 0.306, 38, 12411),
(2254, 262889, 0.01, 0.584, 30, 5138),
(2344, 248689, 0.88, 0.236, 20, 8483),
(3632, 248685, 1.03, 0.305, 27, 8865),
(3861, 248685, 1.03, 0.395, 36, 9119),
(3863, 248705, 1.01, 0.379, 20, 5276),
(4279, 253940, 1.38, 0.476, 21, 4411),
(4286, 215374, 0.01, 0.642, 35, 5450),
(4286, 215375, 0.01, 0.881, 48, 5450),
(4286, 215376, 0.02, 0.55, 30, 5450),
(4286, 262889, 0.01, 0.807, 44, 5450),
(4287, 215374, 0.002, 0.508, 55, 10836),
(4287, 262889, 0.01, 0.517, 56, 10836),
(4290, 215375, 0.01, 0.895, 37, 4133),
(4290, 215376, 0.02, 0.581, 24, 4133),
(4290, 262889, 0.01, 0.992, 41, 4133),
(4291, 215374, 0.01, 0.665, 40, 6016),
(4291, 215375, 0.01, 0.698, 42, 6016),
(4291, 262889, 0.01, 0.731, 44, 6016),
(4292, 215375, 0.01, 0.62, 25, 4035),
(4292, 215376, 0.02, 0.545, 22, 4035),
(4292, 262889, 0.01, 0.892, 36, 4035),
(4295, 215374, 0.01, 0.685, 55, 8025),
(4295, 215375, 0.01, 0.598, 48, 8025),
(4295, 262889, 0.01, 1.084, 87, 8025),
(4298, 215374, 0.01, 0.571, 46, 8062),
(4298, 215375, 0.01, 0.695, 56, 8062),
(4298, 215376, 0.02, 0.558, 45, 8062),
(4298, 262889, 0.01, 0.744, 60, 8062),
(4299, 215374, 0.01, 0.632, 52, 8225),
(4299, 215375, 0.01, 0.657, 54, 8225),
(4299, 215376, 0.02, 0.584, 48, 8225),
(4299, 262889, 0.01, 0.729, 60, 8225),
(4300, 215374, 0.01, 0.759, 26, 3425),
(4300, 215375, 0.01, 0.73, 25, 3425),
(4300, 215376, 0.02, 0.759, 26, 3425),
(4300, 262889, 0.01, 1.109, 38, 3425),
(4301, 262889, 0.01, 0.752, 48, 6385),
(4302, 262889, 0.01, 0.881, 31, 3519),
(4306, 215376, 0.012, 0.529, 26, 4914),
(4514, 248705, 1.01, 0.334, 41, 12258),
(4540, 215374, 0.01, 0.66, 85, 12876),
(4540, 215375, 0.01, 0.575, 74, 12876),
(4540, 215376, 0.02, 0.722, 93, 12876),
(4540, 262889, 0.01, 0.645, 83, 12876),
(4623, 248705, 1.01, 0.327, 23, 7043),
(4825, 248705, 1.01, 0.307, 26, 8460),
(4832, 253976, 0.82, 0.243, 24, 9863),
(4832, 253978, 0.89, 0.233, 23, 9863),
(4852, 262889, 0.01, 0.877, 25, 2850),
(4855, 262889, 0.01, 0.731, 21, 2871),
(5648, 262889, 0.01, 0.744, 25, 3358),
(5649, 262889, 0.01, 0.606, 58, 9566),
(5650, 262889, 0.01, 0.555, 92, 16591),
(6206, 248689, 0.88, 0.282, 26, 9217),
(6206, 248705, 1.01, 0.358, 33, 9217),
(6224, 211854, 1.02, 0.384, 21, 5463),
(6233, 211853, 1.05, 0.295, 28, 9497),
(6233, 248705, 1.01, 0.432, 41, 9497),
(6243, 252816, 1.02, 0.485, 21, 4330),
(6243, 252817, 1.04, 0.485, 21, 4330),
(6329, 248689, 0.88, 0.253, 24, 9471),
(7328, 262889, 0.01, 1.263, 33, 2612),
(7329, 262889, 0.01, 1.006, 60, 5966),
(7335, 262889, 0.01, 0.82, 21, 2560),
(7337, 262889, 0.01, 0.855, 20, 2340),
(7346, 262889, 0.01, 0.598, 24, 4013),
(7347, 262889, 0.01, 0.912, 21, 2302),
(7348, 262889, 0.01, 1.142, 30, 2626),
(7603, 211853, 1.05, 0.382, 72, 18853),
(12220, 248709, 1.03, 0.421, 43, 10208),
(13141, 262889, 0.01, 3.093, 21, 679),
(246602, 1756, 1.9802, 0.922, 23, 2494),
(246602, 1760, 2.9703, 0.922, 23, 2494),
(246602, 1785, 2.9703, 1.443, 36, 2494),
(246602, 1805, 3.9604, 1.243, 31, 2494),
(246602, 1809, 4.9505, 1.724, 43, 2494),
(246602, 1827, 6.9307, 2.526, 63, 2494),
(246602, 2222, 2.9703, 1.323, 33, 2494),
(246602, 2786, 0.9901, 2.366, 59, 2494),
(246664, 6617, 0.8989, 0.386, 61, 15813),
(246993, 262888, 0.04, 1.172, 26, 2218),
(247001, 1705, 3.4722, 1.698, 91, 5360),
(247001, 1780, 1.3889, 0.56, 30, 5360),
(247001, 1803, 1.3889, 0.448, 24, 5360),
(247001, 1806, 1.3889, 0.373, 20, 5360),
(247001, 1809, 1.3889, 0.41, 22, 5360),
(247001, 1831, 1.3889, 0.597, 32, 5360),
(247001, 3380, 1.3889, 0.448, 24, 5360),
(247001, 7415, 1.3889, 0.485, 26, 5360),
(247001, 9827, 1.3889, 0.429, 23, 5360),
(247001, 248705, 1.01, 0.448, 24, 5360),
(247003, 1206, 1.1364, 0.334, 25, 7474),
(247003, 1705, 2.2727, 1.017, 76, 7474),
(247003, 1784, 1.1364, 0.268, 20, 7474),
(247003, 1785, 1.1364, 0.321, 24, 7474),
(247003, 1826, 1.1364, 0.442, 33, 7474),
(247003, 1830, 1.7045, 0.428, 32, 7474),
(247003, 2786, 1.1364, 0.535, 40, 7474),
(247003, 9831, 1.1364, 0.361, 27, 7474),
(247003, 248705, 1.01, 0.348, 26, 7474),
(247016, 1478, 1.4706, 0.453, 20, 4417),
(247016, 1754, 1.4706, 0.543, 24, 4417),
(247016, 1755, 1.4706, 0.475, 21, 4417),
(247016, 1803, 1.4706, 0.657, 29, 4417),
(247016, 1829, 1.4706, 0.679, 30, 4417),
(247016, 2786, 2.2059, 0.86, 38, 4417),
(247016, 3056, 2.2059, 0.792, 35, 4417),
(247016, 4633, 0.7353, 1.902, 84, 4417),
(247016, 8183, 2.2059, 0.838, 37, 4417),
(247016, 9799, 2.9412, 0.702, 31, 4417),
(247016, 9803, 2.2059, 1.019, 45, 4417),
(247016, 9810, 1.4706, 0.589, 26, 4417),
(247016, 248686, 1.32, 0.611, 27, 4417),
(247016, 248707, 0.15, 0.815, 36, 4417),
(248278, 6303, 2.062, 6.91, 72, 1042),
(248299, 2940, 9.804, 3.986, 23, 577),
(248362, 755, 29.79, 78.356, 2002, 2555),
(248464, 1412, 2.632, 1.29, 21, 1628),
(248464, 1413, 0.439, 1.351, 22, 1628),
(248464, 1416, 0.439, 1.474, 24, 1628),
(248474, 4536, 15.61, 7.332, 97, 1323),
(250187, 262889, 0.01, 1.631, 40, 2453),
(250282, 6303, 18.75, 8.077, 449, 5559),
(250484, 1812, 0.804, 0.255, 35, 13719),
(250484, 2217, 0.804, 0.248, 34, 13719),
(250484, 2764, 0.804, 0.299, 41, 13719),
(250484, 3036, 0.402, 1.079, 148, 13719),
(250484, 6537, 0.201, 0.933, 128, 13719),
(250488, 1074, 6.25, 13.774, 73, 530),
(250488, 10285, 6.25, 18.113, 96, 530),
(250618, 6543, 0.941, 0.361, 83, 23002),
(250620, 286980, 8, 1.864, 36, 1931),
(250622, 1814, 0.791, 0.265, 59, 22285),
(250622, 286978, 2.91, 1.216, 271, 22285),
(250623, 1210, 3.182, 1.527, 42, 2751),
(250623, 4605, 1.818, 3.671, 101, 2751),
(250623, 286978, 2.91, 1.091, 30, 2751),
(250624, 858, 0.601, 1.457, 146, 10020),
(250624, 1788, 1.201, 0.259, 26, 10020),
(250624, 1813, 1.201, 0.409, 41, 10020),
(250624, 3645, 0.901, 0.369, 37, 10020),
(250624, 4571, 0.15, 0.659, 66, 10020),
(250624, 211853, 1.051, 0.269, 27, 10020),
(250624, 211855, 0.901, 0.319, 32, 10020),
(250624, 286978, 2.91, 1.248, 125, 10020),
(250625, 1504, 1.21, 0.545, 49, 8986),
(250625, 1514, 2.118, 0.935, 84, 8986),
(250625, 2214, 1.513, 0.59, 53, 8986),
(250625, 5071, 0.605, 1.469, 132, 8986),
(250625, 9764, 1.059, 0.479, 43, 8986),
(250626, 9747, 1.038, 0.492, 125, 25385),
(250626, 286978, 2.91, 1.186, 301, 25385),
(250627, 2780, 1.303, 0.59, 114, 19307),
(250627, 286978, 2.91, 1.196, 231, 19307),
(250629, 1179, 7.059, 3.024, 46, 1521),
(250629, 1210, 1.176, 5.654, 86, 1521),
(250629, 286979, 5.882, 2.367, 36, 1521),
(250630, 1206, 0.238, 0.834, 42, 5037),
(250630, 1815, 1.9, 0.774, 39, 5037),
(250630, 1817, 1.425, 0.635, 32, 5037),
(250630, 2589, 0.238, 1.032, 52, 5037),
(250630, 286978, 2.91, 1.171, 59, 5037),
(250650, 1210, 1.818, 3.846, 33, 858),
(250654, 1514, 2.128, 0.98, 27, 2754),
(250654, 2763, 2.128, 0.944, 26, 2754),
(250654, 2778, 2.837, 0.944, 26, 2754),
(250689, 858, 4.348, 1.848, 35, 1894),
(250689, 1210, 5.797, 2.693, 51, 1894),
(250735, 1817, 1.648, 0.628, 32, 5093),
(250735, 2764, 0.275, 0.942, 48, 5093),
(250735, 2970, 3.022, 1.237, 63, 5093),
(250735, 6539, 0.549, 1.139, 58, 5093),
(250735, 6548, 1.923, 0.864, 44, 5093),
(250735, 6557, 0.275, 0.884, 45, 5093),
(250735, 15210, 0.549, 1.158, 59, 5093),
(250873, 1369, 3, 1.33, 421, 31657),
(250927, 6889, 3, 53.731, 756, 1407),
(250928, 4775, 3, 70.025, 556, 794),
(250928, 6889, 3, 55.038, 437, 794),
(250937, 1366, 3.9, 1.303, 320, 24564),
(250937, 1367, 3.85, 1.299, 319, 24564),
(250937, 1377, 4.82, 1.661, 408, 24564),
(250937, 1378, 4.39, 1.657, 407, 24564),
(250937, 2656, 3.43, 1.001, 246, 24564),
(251143, 1367, 3.85, 1.35, 233, 17258),
(251143, 1378, 4.39, 1.692, 292, 17258),
(251145, 1367, 3.85, 1.485, 214, 14407),
(251145, 1368, 3.98, 1.215, 175, 14407),
(251145, 1377, 4.82, 1.596, 230, 14407),
(251145, 1378, 4.39, 1.374, 198, 14407),
(251145, 2653, 3, 1.076, 155, 14407),
(251160, 2650, 3.33, 1.16, 228, 19652),
(251169, 1368, 3.98, 1.21, 285, 23554),
(251169, 1378, 4.39, 1.681, 396, 23554),
(251169, 2210, 4.28, 1.545, 364, 23554),
(251402, 1367, 3.85, 1.453, 85, 5850),
(251402, 1377, 4.82, 1.846, 108, 5850),
(251402, 1378, 4.39, 1.402, 82, 5850),
(251402, 2650, 3.33, 1.094, 64, 5850),
(251402, 2656, 3, 1.162, 68, 5850),
(251448, 1366, 3.9, 1.269, 127, 10011),
(251448, 2650, 3.33, 1.069, 107, 10011),
(251451, 1364, 4.55, 1.054, 28, 2657),
(251451, 1366, 3.9, 1.355, 36, 2657),
(251451, 1368, 3.98, 1.054, 28, 2657),
(251451, 1372, 4.13, 1.129, 30, 2657),
(251451, 1374, 5.24, 1.882, 50, 2657),
(251451, 1380, 5.2, 1.543, 41, 2657),
(251451, 2651, 3.86, 0.828, 22, 2657),
(251451, 2652, 3.97, 1.054, 28, 2657),
(251451, 2653, 3.33, 1.091, 29, 2657),
(253622, 252030, 3, 8.198, 207, 2525),
(254626, 252030, 3, 10.828, 1753, 16190),
(255066, 1705, 2.551, 0.94, 78, 8297),
(255066, 1786, 1.5306, 0.374, 31, 8297),
(255066, 1810, 1.0204, 0.241, 20, 8297),
(255066, 1825, 1.0204, 0.446, 37, 8297),
(255066, 3380, 1.0204, 0.398, 33, 8297),
(255066, 4633, 0.5102, 1.024, 85, 8297),
(255066, 6387, 1.0204, 0.35, 29, 8297),
(255066, 6592, 1.0204, 0.325, 27, 8297),
(255069, 1529, 1.3575, 0.406, 30, 7381),
(255069, 1826, 0.905, 0.393, 29, 7381),
(255069, 1829, 1.3575, 0.461, 34, 7381),
(255069, 9831, 1.3575, 0.379, 28, 7381),
(255069, 248705, 1.01, 0.339, 25, 7381),
(255072, 2592, 1.7857, 5.084, 217, 4268),
(255072, 4306, 3.5714, 1.265, 54, 4268),
(255072, 6614, 1.7857, 0.539, 23, 4268),
(255072, 248705, 1.01, 0.492, 21, 4268),
(255109, 4570, 0.242, 0.806, 38, 4712),
(255109, 6542, 0.242, 0.743, 35, 4712),
(255534, 252022, 23.08, 9.962, 132, 1325),
(255534, 252030, 28.57, 9.208, 122, 1325),
(255964, 858, 0.481, 1.274, 92, 7220),
(255964, 1210, 0.721, 1.662, 120, 7220),
(255964, 2589, 0.24, 0.762, 55, 7220),
(255964, 9786, 0.962, 0.416, 30, 7220),
(255964, 15210, 0.962, 0.388, 28, 7220),
(255964, 15268, 1.202, 0.388, 28, 7220),
(255964, 286978, 2.91, 1.025, 74, 7220),
(256040, 1502, 1.092, 0.327, 22, 6723),
(256040, 1814, 1.092, 0.372, 25, 6723),
(256040, 2781, 0.873, 0.342, 23, 6723),
(256040, 2980, 1.31, 0.625, 42, 6723),
(256040, 4570, 0.437, 0.997, 67, 6723),
(256040, 6541, 0.437, 0.937, 63, 6723),
(256040, 6543, 0.437, 0.982, 66, 6723),
(256040, 6548, 1.31, 0.64, 43, 6723),
(256040, 9757, 0.437, 0.982, 66, 6723),
(256935, 1380, 5.2, 1.479, 29, 1961),
(256935, 2210, 4.28, 1.632, 32, 1961),
(256935, 2653, 3.33, 1.122, 22, 1961),
(256935, 2656, 3.43, 1.377, 27, 1961),
(256966, 252030, 28.57, 9.606, 166, 1728),
(258792, 262889, 0.01, 1.588, 233, 14670),
(258797, 262889, 0.01, 1.586, 105, 6621),
(258799, 262889, 0.01, 1.485, 233, 15692),
(258804, 262889, 0.01, 1.19, 101, 8487),
(258818, 262889, 0.01, 1.473, 74, 5023),
(258897, 262889, 0.01, 2.258, 32, 1417),
(259979, 262889, 0.01, 0.733, 111, 15146),
(259981, 262889, 0.01, 0.649, 38, 5852),
(260157, 2959, 0.86, 0.333, 42, 12624),
(260235, 17057, 53.33, 20.984, 209, 996),
(260799, 1809, 0.9288, 0.275, 21, 7625),
(260799, 1830, 0.9288, 0.354, 27, 7625),
(260799, 3212, 0.9288, 0.262, 20, 7625),
(260799, 15241, 1.0836, 0.525, 40, 7625),
(260800, 248689, 0.88, 0.222, 31, 13969),
(260801, 248705, 1.01, 0.361, 41, 11354),
(260810, 4555, 20, 9.875, 134, 1357),
(263196, 262889, 0.01, 1.32, 94, 7119),
(263389, 1510, 0.359, 0.9, 157, 17439),
(263389, 15933, 1.006, 0.482, 84, 17439),
(263390, 4564, 0.553, 1.383, 217, 15696),
(263397, 1515, 1.603, 0.702, 57, 8117),
(263397, 2073, 0.321, 0.887, 72, 8117),
(263397, 2777, 0.321, 0.875, 71, 8117),
(263397, 9765, 1.442, 0.419, 34, 8117),
(263438, 1498, 1.577, 0.707, 57, 8057),
(263438, 1515, 1.893, 0.881, 71, 8057),
(263438, 2215, 0.158, 0.807, 65, 8057),
(263438, 2777, 0.315, 0.894, 72, 8057),
(263438, 4567, 1.104, 0.534, 43, 8057),
(263438, 6542, 0.158, 0.683, 55, 8057),
(263438, 6550, 1.262, 0.447, 36, 8057),
(263438, 211780, 1.104, 0.484, 39, 8057),
(263466, 1504, 0.241, 1.015, 52, 5123),
(263466, 1506, 0.241, 1.074, 55, 5123),
(263466, 1509, 0.482, 0.996, 51, 5123),
(263466, 2763, 0.241, 1.093, 56, 5123),
(263466, 4701, 1.205, 0.508, 26, 5123),
(263466, 6537, 0.241, 1.093, 56, 5123),
(263466, 6541, 1.205, 0.547, 28, 5123),
(263466, 9764, 1.687, 0.644, 33, 5123),
(263466, 9765, 0.241, 0.82, 42, 5123),
(263466, 9786, 1.446, 0.468, 24, 5123),
(263466, 15268, 0.241, 0.937, 48, 5123),
(263470, 1515, 0.401, 0.923, 160, 17331),
(263470, 1735, 0.962, 0.415, 72, 17331),
(263470, 2778, 0.24, 0.825, 143, 17331),
(263899, 262889, 0.33, 0.92, 29, 3153),
(264081, 211854, 1.02, 0.343, 22, 6415),
(266216, 2589, 20, 5.389, 27, 501),
(267308, 248685, 1.03, 0.422, 22, 5213),
(268622, 422, 1.887, 11.51, 157, 1364),
(268622, 2589, 1.887, 6.158, 84, 1364),
(268624, 211784, 0.678, 0.167, 24, 14408),
(269134, 1705, 0.4444, 0.953, 77, 8081),
(269134, 1757, 0.8889, 0.309, 25, 8081),
(269134, 1827, 1.3333, 0.619, 50, 8081),
(269134, 3380, 0.8889, 0.334, 27, 8081),
(269134, 6611, 1.3333, 0.52, 42, 8081),
(269134, 9829, 0.8889, 0.285, 23, 8081),
(269134, 248705, 1.01, 0.421, 34, 8081),
(271080, 6303, 18.75, 41.739, 144, 345),
(271712, 6889, 3, 20.954, 145, 692),
(271712, 7097, 3, 14.306, 99, 692),
(271903, 5523, 85.92, 34.32, 174, 507),
(271903, 17057, 53.33, 25.838, 131, 507),
(272046, 5114, 49.41, 18.072, 210, 1162),
(276189, 4865, 13.514, 28.244, 148, 524);
DELETE x FROM `everlake_lr` x
WHERE NOT EXISTS (SELECT 1 FROM `creature_loot_template` l WHERE l.`Entry` = x.`loot` AND l.`ItemType` = 0 AND l.`Item` = x.`item`
                  AND l.`GroupId` = 0 AND l.`QuestRequired` = 0 AND ABS(l.`Chance` - x.`old`) < 0.001)
   OR EXISTS (SELECT 1 FROM `creature_template_difficulty` d WHERE d.`LootID` = x.`loot` AND d.`Entry` <> x.`loot`);
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `k2`, `k3`, `k4`, `file`, `note`)
SELECT 'creature_loot_template', x.`loot`, 0, x.`item`, 122, @EVERLAKE_FILE,
       CONCAT('Chance ', x.`old`, ' -> ', x.`new`, ' (Wowhead Forever ', x.`drops`, '/', x.`kills`, ', Icy Veins agrees)')
FROM `everlake_lr` x;
UPDATE `creature_loot_template` l JOIN `everlake_lr` x ON x.`loot` = l.`Entry` AND x.`item` = l.`Item`
SET l.`Chance` = x.`new`
WHERE l.`ItemType` = 0 AND l.`GroupId` = 0 AND l.`QuestRequired` = 0 AND ABS(l.`Chance` - x.`old`) < 0.001;
DROP TEMPORARY TABLE `everlake_lr`;

COMMIT;


-- ===== Everlake 2026_11_28_150_world_everlake_city_of_dalaran_exit.sql =====
-- WoW Forever: City of Dalaran (map 2959, levels 28-33): the way out. 2026_11_28_150_world_everlake_city_of_dalaran_exit.sql.
-- Safe to run again.
--
-- A player reported that the dungeon has no working exit. The way in is the core fork's Sewer Grate script (656283 on
-- map 0, classic_go_cod_sewer_grate), which teleports into the sewers; nothing on map 2959 leads back out: no area
-- trigger (server or client: the client's AreaTrigger table has no row on map 2959), no world_safe_locs row and no
-- exit portal. Every other new Forever dungeon (Drowned City, Excavation Site, Ruins of Lordaeron, Krol'dok, Hall of
-- Thanes, Blackmaw Hold, Alcaz Prison, Shaper's Terrace) has a server area trigger for its exit; this one is built the
-- same way as Blackmaw Hold's (2026_11_18_960).
--
-- What is real data and what is a guess:
--  * real: the Sewer Grate's spot and facing on map 0 (388.85, 537.44, 45.85, facing 0.76: open ground lies in front
--    of it, the sewer model behind it), the landing spot inside (the core's CodSewerLanding, 309.8, 384.0, 67.5,
--    facing 3.90), heights from Everlake's own maps and vmaps (ForeverTracker tools/height.py).
--  * INFERRED: the exit trigger 7 yards behind the landing, on the same sewer floor (67.8), so a player who turns
--    round where they arrived walks into it; the spot outside, 5 yards in front of the grate on the terrain (38.27),
--    facing away from it. Replace them when someone records a live run.
--
-- Ids: world_safe_locs 1104148 (after Shaper's Terrace's 1104147); custom area trigger template, properties and spawn
-- 2959 (free: the others are 2974-2977, 2994-2995, 3001-3002 and the fork's).

DELETE FROM `world_safe_locs` WHERE `ID` = 1104148;
INSERT INTO `world_safe_locs` (`ID`,`MapID`,`LocX`,`LocY`,`LocZ`,`Facing`,`Comment`) VALUES
(1104148,0,392.5,540.9,38.27,0.759,'City of Dalaran (dungeon) - exit outside, in front of the Sewer Grate (INFERRED spot)');

-- a server area trigger, a sphere of 2.5 yards, behind the landing spot in the sewers; difficulties 1 and 201, as the
-- dungeon's creatures
DELETE FROM `areatrigger_template` WHERE `IsCustom` = 1 AND `Id` = 2959;
INSERT INTO `areatrigger_template` (`Id`,`IsCustom`,`Flags`,`ActionSetId`,`ActionSetFlags`,`VerifiedBuild`) VALUES
(2959,1,0,0,0,0);
DELETE FROM `areatrigger_template_actions` WHERE `IsCustom` = 1 AND `AreaTriggerId` = 2959;
INSERT INTO `areatrigger_template_actions` (`AreaTriggerId`,`IsCustom`,`ActionType`,`ActionParam`,`TargetType`) VALUES
(2959,1,2,1104148,5);
DELETE FROM `areatrigger_create_properties` WHERE `IsCustom` = 1 AND `Id` = 2959;
INSERT INTO `areatrigger_create_properties` (`Id`,`IsCustom`,`AreaTriggerId`,`IsAreatriggerCustom`,`Shape`,`ShapeData0`,`ShapeData1`) VALUES
(2959,1,2959,1,0,2.5,2.5);
DELETE FROM `areatrigger` WHERE `SpawnId` = 2959;
INSERT INTO `areatrigger` (`SpawnId`,`AreaTriggerCreatePropertiesId`,`IsCustom`,`MapId`,`SpawnDifficulties`,`PosX`,`PosY`,`PosZ`,`Orientation`,`PhaseUseFlags`,`PhaseId`,`PhaseGroup`,`ScriptName`,`Comment`,`VerifiedBuild`) VALUES
(2959,2959,1,2959,'1,201',315.0,388.9,67.81,0,1,0,0,'','City of Dalaran (dungeon) - exit (the sewers, behind the landing spot)',0);


-- ===== Everlake 2026_11_28_151_world_everlake_city_of_dalaran_graveyard.sql =====
-- WoW Forever: City of Dalaran (map 2959): where ghosts go. 2026_11_28_151_world_everlake_city_of_dalaran_graveyard.sql.
-- Safe to run again.
--
-- The dungeon had no graveyard_zone row, so a player who died inside was sent to the server's default graveyard and
-- the worldserver logged "graveyard_zone incomplete". The dungeon is entered through the Sewer Grate in the ruins of
-- old Dalaran, in Alterac Mountains, so it uses Alterac Mountains' own graveyards and team split: Horde to Tarren Mill
-- (98), Alliance to Southshore (149), with the same team conditions (67 Horde, 469 Alliance).
--
-- Zones: the client's Map row for 2959 names AreaTable 16544 as the map's area (as 16550 for The Drowned City and
-- 16554 for Blackmaw Hold, which have graveyard rows). The realm's map files for 2959 also mark areas 16558 (a child
-- of 16544), 16560 and 16562 (both without a parent in the client's AreaTable, so the core takes each as its own zone),
-- so 16560 and 16562 get the same rows. INFERRED: which graveyard live uses (no record of a death inside).

DELETE FROM `graveyard_zone` WHERE `GhostZone` IN (16544,16560,16562) AND `ID` IN (98,149);
INSERT INTO `graveyard_zone` (`ID`,`GhostZone`,`Comment`) VALUES
(98,16544,'City of Dalaran (dungeon) - Hillsbrad Foothills, Tarren Mill'),
(149,16544,'City of Dalaran (dungeon) - Hillsbrad Foothills, Southshore'),
(98,16560,'City of Dalaran (dungeon, area 16560) - Hillsbrad Foothills, Tarren Mill'),
(149,16560,'City of Dalaran (dungeon, area 16560) - Hillsbrad Foothills, Southshore'),
(98,16562,'City of Dalaran (dungeon, area 16562) - Hillsbrad Foothills, Tarren Mill'),
(149,16562,'City of Dalaran (dungeon, area 16562) - Hillsbrad Foothills, Southshore');

DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId` = 27 AND `SourceGroup` IN (16544,16560,16562) AND `SourceEntry` IN (98,149);
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`ConditionStringValue1`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(27,16544,98,0,0,6,0,67,0,0,'',0,0,0,'','Graveyard 98 (City of Dalaran) - Horde only'),
(27,16544,149,0,0,6,0,469,0,0,'',0,0,0,'','Graveyard 149 (City of Dalaran) - Alliance only'),
(27,16560,98,0,0,6,0,67,0,0,'',0,0,0,'','Graveyard 98 (City of Dalaran, area 16560) - Horde only'),
(27,16560,149,0,0,6,0,469,0,0,'',0,0,0,'','Graveyard 149 (City of Dalaran, area 16560) - Alliance only'),
(27,16562,98,0,0,6,0,67,0,0,'',0,0,0,'','Graveyard 98 (City of Dalaran, area 16562) - Horde only'),
(27,16562,149,0,0,6,0,469,0,0,'',0,0,0,'','Graveyard 149 (City of Dalaran, area 16562) - Alliance only');


-- ===== Everlake 2026_11_29_10_world_everlake_drowned_city_tablets.sql =====
-- The Drowned City (map 2970): the four Tablets of I'lalai, which the realm had templates and loot for but never
-- spawned, so "The Drowned City" (95775) and "Take Two With Water" (95787) could not be finished.
-- 2026_11_29_10_world_everlake_drowned_city_tablets.sql: written by hand, not tried in game.
--
-- What the sources give:
--   - EG Link object_details 642943-642946: The First/Second/Third/Fourth Tablet of I'lalai, type 3, quest items
--     270308/270309/270310/270311; the realm's templates and loot 140217-140220 already match.
--   - EG Link loot: live players looted each tablet 2-3 times, so they are spawned on live. The records have no
--     position (EG Link keeps loot positions only on maps 0, 1 and 2991).
--   - Quest 95775 text (EG Link): "the ruins on the other side of the cavern the naga are guarding ... Enter the ruins
--     and gather etchings of any tablets you find there".
--   - No core script or SQL spawns them (wow-trinitycore-everlake classic_instance_the_drowned_city has none).
-- No source the tracker has gives a position (Wowhead's pages have no pins; Questie, NorgannonDB and Icy Veins have no
-- spawn points). INFERRED: one tablet in each of the four groups of the drowned troll ruins past the Brinescale naga
-- (Risen Sentries, Profane Necromancers, Champions of the Deep), a few yards from the pack, on the navmesh floor there.
-- Which tablet goes where, orientation 0, rotation 0 and a 30 s respawn are INFERRED. A look in game should move them
-- where live has them.
--
-- Own guid block 920027900-920027909 (920027900-920027903 used). Each spawn is added only while its guid is free and
-- the object has no spawn yet, and recorded in everlake_import_rows. Never edit this file once it is deployed: a later
-- fix is a new file. Running it again changes nothing.

CREATE TEMPORARY TABLE IF NOT EXISTS `everlake_import_rows` (
  `tbl` varchar(64) NOT NULL COMMENT 'world table of the row',
  `k1` bigint NOT NULL COMMENT 'the row''s key, in the table''s primary key order',
  `k2` bigint NOT NULL DEFAULT '0',
  `k3` bigint NOT NULL DEFAULT '0',
  `k4` bigint NOT NULL DEFAULT '0',
  `file` varchar(200) NOT NULL COMMENT 'the update file that added the row',
  `note` varchar(255) NOT NULL DEFAULT '' COMMENT 'the sources that gave it',
  PRIMARY KEY (`tbl`, `k1`, `k2`, `k3`, `k4`),
  KEY `file` (`file`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Rows the Everlake world import added';
SET @EVERLAKE_FILE := '2026_11_29_10_world_everlake_drowned_city_tablets.sql';

START TRANSACTION;

DROP TEMPORARY TABLE IF EXISTS `everlake_tdc_tablets`;
DROP TEMPORARY TABLE IF EXISTS `everlake_tdc_tablets`;
CREATE TEMPORARY TABLE `everlake_tdc_tablets` (
  `guid` bigint unsigned NOT NULL PRIMARY KEY, `id` int unsigned NOT NULL, `map` smallint unsigned NOT NULL,
  `diff` varchar(100) NOT NULL, `x` float NOT NULL, `y` float NOT NULL, `z` float NOT NULL, `respawn` int NOT NULL,
  `note` varchar(255) NOT NULL, `ok` tinyint NOT NULL DEFAULT 0);
INSERT INTO `everlake_tdc_tablets` (`guid`, `id`, `map`, `diff`, `x`, `y`, `z`, `respawn`, `note`) VALUES
(920027900, 642943, 2970, '1,201', -13422.0, 2648.0, -31.52, 30, 'INFERRED: First Tablet by the south ruin pack (EG Link loot, no position); navmesh floor'),
(920027901, 642944, 2970, '1,201', -13428.0, 2765.0, -31.37, 30, 'INFERRED: Second Tablet by the middle ruin pack (EG Link loot, no position); navmesh floor'),
(920027902, 642945, 2970, '1,201', -13385.0, 2905.0, -30.55, 30, 'INFERRED: Third Tablet by the north ruin pack (EG Link loot, no position); navmesh floor'),
(920027903, 642946, 2970, '1,201', -13185.0, 2915.0, -32.76, 30, 'INFERRED: Fourth Tablet by the far east ruin pack (EG Link loot, no position); navmesh floor');
-- a spawn goes in while its guid is free, the template exists and the object has no spawn but this file's own
UPDATE `everlake_tdc_tablets` s SET s.`ok` = 1
WHERE EXISTS (SELECT 1 FROM `gameobject_template` t WHERE t.`entry` = s.`id`)
  AND NOT EXISTS (SELECT 1 FROM `gameobject` g WHERE g.`guid` = s.`guid`)
  AND NOT EXISTS (SELECT 1 FROM `gameobject` g WHERE g.`id` = s.`id` AND (g.`guid` < 920027900 OR g.`guid` > 920027909));
INSERT INTO `gameobject` (`guid`, `id`, `map`, `zoneId`, `areaId`, `spawnDifficulties`, `phaseUseFlags`, `PhaseId`, `PhaseGroup`, `terrainSwapMap`, `position_x`, `position_y`, `position_z`, `orientation`, `rotation0`, `rotation1`, `rotation2`, `rotation3`, `spawntimesecs`, `animprogress`, `state`, `ScriptName`, `StringId`, `VerifiedBuild`)
SELECT s.`guid`, s.`id`, s.`map`, 0, 0, s.`diff`, 0, 0, 0, -1, s.`x`, s.`y`, s.`z`, 0, 0, 0, 0, 1, s.`respawn`, 255, 1, '', NULL, 0
FROM `everlake_tdc_tablets` s WHERE s.`ok` = 1 ORDER BY s.`guid`;
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `k2`, `k3`, `k4`, `file`, `note`)
SELECT 'gameobject', s.`guid`, 0, 0, 0, @EVERLAKE_FILE, s.`note` FROM `everlake_tdc_tablets` s WHERE s.`ok` = 1;
DROP TEMPORARY TABLE `everlake_tdc_tablets`;

COMMIT;


-- ===== Everlake 2026_11_29_20_world_everlake_black_tome_leyline_focus.sql =====
-- The Lyn the Ignored chain: the Black Tome in Shadowfang Keep (map 33) and the Leyline Focus at Ambermill in Silverpine
-- Forest (map 0). The realm had both templates (and the tome's loot 141991 -> item 276561) but spawned neither.
-- 2026_11_29_20_world_everlake_black_tome_leyline_focus.sql: written by hand, not tried in game.
--
-- What the sources give:
--   - ForeverDB.net SpecialQuests "lyn-the-ignored": "Kill Arugal in Shadowfang Keep and take the Black Tome from the
--     room behind him", then "Use the Black Tome at the Ambermill Leyline Focus in Silverpine Forest" (uiMap 1421,
--     63.4, 64.3), where it becomes the Tome of Dalaran (275989), which calls Lyn the Ignored in City of Dalaran.
--   - ForeverDB.net Loot: item 276561 in Archmage Arugal's (4275) loot at 22% of 27 looted kills.
--   - EG Link: live players looted Black Tome 659376 (item 276561), no position recorded; Leyline Focus 672323 is a
--     spell focus (type 8, focus 2327).
--   - No core script or SQL spawns either object.
-- Black Tome, INFERRED: 6 yards behind Arugal (his spawn faces 2.5 rad) at (-71.94, 2148.82), on the navmesh floor of
-- his platform (155.76). The walkable floor ends about 8 yards behind him, so no room past him is reachable there.
-- Leyline Focus: ForeverDB's map point is (-133.73, 787.2) in world terms, 0.7 yards from Archmage Ataeric (-133.0, 787.2,
-- 67.5) inside the Ambermill building. Of the four floors there (61.1 ground, 67.4, 79.3, 91.2) it takes 67.38, Ataeric's
-- floor (INFERRED). Orientation, rotation and respawn times are INFERRED. Lyn the Ignored (247032) is a standing spawn on
-- this realm, so the chain is optional here.
--
-- Own guid block 920027910-920027919 (920027910-920027911 used). Each spawn is added only while its guid is free and
-- the object has no spawn yet, and recorded in everlake_import_rows. Never edit this file once it is deployed: a later
-- fix is a new file. Running it again changes nothing.

CREATE TEMPORARY TABLE IF NOT EXISTS `everlake_import_rows` (
  `tbl` varchar(64) NOT NULL COMMENT 'world table of the row',
  `k1` bigint NOT NULL COMMENT 'the row''s key, in the table''s primary key order',
  `k2` bigint NOT NULL DEFAULT '0',
  `k3` bigint NOT NULL DEFAULT '0',
  `k4` bigint NOT NULL DEFAULT '0',
  `file` varchar(200) NOT NULL COMMENT 'the update file that added the row',
  `note` varchar(255) NOT NULL DEFAULT '' COMMENT 'the sources that gave it',
  PRIMARY KEY (`tbl`, `k1`, `k2`, `k3`, `k4`),
  KEY `file` (`file`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Rows the Everlake world import added';
SET @EVERLAKE_FILE := '2026_11_29_20_world_everlake_black_tome_leyline_focus.sql';

START TRANSACTION;

DROP TEMPORARY TABLE IF EXISTS `everlake_lyn_chain`;
DROP TEMPORARY TABLE IF EXISTS `everlake_lyn_chain`;
CREATE TEMPORARY TABLE `everlake_lyn_chain` (
  `guid` bigint unsigned NOT NULL PRIMARY KEY, `id` int unsigned NOT NULL, `map` smallint unsigned NOT NULL,
  `diff` varchar(100) NOT NULL, `x` float NOT NULL, `y` float NOT NULL, `z` float NOT NULL, `o` float NOT NULL,
  `respawn` int NOT NULL, `note` varchar(255) NOT NULL, `ok` tinyint NOT NULL DEFAULT 0);
INSERT INTO `everlake_lyn_chain` (`guid`, `id`, `map`, `diff`, `x`, `y`, `z`, `o`, `respawn`, `note`) VALUES
(920027910, 659376, 33, '1', -71.94, 2148.82, 155.76, 2.5, 7200, 'INFERRED: Black Tome 6 yd behind Arugal (ForeverDB SpecialQuests "room behind him"); navmesh floor'),
(920027911, 672323, 0, '0', -133.73, 787.2, 67.38, 0, 300, 'Leyline Focus at ForeverDB SpecialQuests point uiMap 1421 63.4,64.3; floor 67.38 INFERRED');
-- a spawn goes in while its guid is free, the template exists and the object has no spawn but this file's own
UPDATE `everlake_lyn_chain` s SET s.`ok` = 1
WHERE EXISTS (SELECT 1 FROM `gameobject_template` t WHERE t.`entry` = s.`id`)
  AND NOT EXISTS (SELECT 1 FROM `gameobject` g WHERE g.`guid` = s.`guid`)
  AND NOT EXISTS (SELECT 1 FROM `gameobject` g WHERE g.`id` = s.`id` AND (g.`guid` < 920027910 OR g.`guid` > 920027919));
INSERT INTO `gameobject` (`guid`, `id`, `map`, `zoneId`, `areaId`, `spawnDifficulties`, `phaseUseFlags`, `PhaseId`, `PhaseGroup`, `terrainSwapMap`, `position_x`, `position_y`, `position_z`, `orientation`, `rotation0`, `rotation1`, `rotation2`, `rotation3`, `spawntimesecs`, `animprogress`, `state`, `ScriptName`, `StringId`, `VerifiedBuild`)
SELECT s.`guid`, s.`id`, s.`map`, 0, 0, s.`diff`, 0, 0, 0, -1, s.`x`, s.`y`, s.`z`, s.`o`, 0, 0, SIN(s.`o` / 2), COS(s.`o` / 2), s.`respawn`, 255, 1, '', NULL, 0
FROM `everlake_lyn_chain` s WHERE s.`ok` = 1 ORDER BY s.`guid`;
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `k2`, `k3`, `k4`, `file`, `note`)
SELECT 'gameobject', s.`guid`, 0, 0, 0, @EVERLAKE_FILE, s.`note` FROM `everlake_lyn_chain` s WHERE s.`ok` = 1;
DROP TEMPORARY TABLE `everlake_lyn_chain`;

COMMIT;


-- ===== Everlake 2026_11_29_30_world_everlake_unfinished_masterwork_sword.sql =====
-- The Unfinished Masterwork Sword chest (613223, map 1) opens on its sword.
-- 2026_11_29_30_world_everlake_unfinished_masterwork_sword.sql: written by hand, not tried in game.
--
-- The realm spawns the chest (type 3) but its loot id (Data1) is 0 and it has no loot, so opening it gives nothing.
-- What the sources give:
--   - Wowhead Forever: object 613223 contains item 258734 Unfinished Masterwork Sword; the item's page shows it
--     contained in 613223 in 237 of 237 opens.
--   - Icy Veins: players' addons record the sword gathered from object 613223 on live; it is the quest item of
--     "Phantasmal Problems" (93450, Vindael 254717).
-- The chest gets loot 613223 -> 258734 at 100% (quest item: QuestRequired 1), and Data1 becomes the entry, only while
-- Data1 is still 0 and the loot is this file's. The quest's objective, 258735, is a second item nothing in the
-- client creates: that step is not in here.
--
-- Never edit this file once it is deployed: a later fix is a new file. Running it again changes nothing.

CREATE TEMPORARY TABLE IF NOT EXISTS `everlake_import_rows` (
  `tbl` varchar(64) NOT NULL COMMENT 'world table of the row',
  `k1` bigint NOT NULL COMMENT 'the row''s key, in the table''s primary key order',
  `k2` bigint NOT NULL DEFAULT '0',
  `k3` bigint NOT NULL DEFAULT '0',
  `k4` bigint NOT NULL DEFAULT '0',
  `file` varchar(200) NOT NULL COMMENT 'the update file that added the row',
  `note` varchar(255) NOT NULL DEFAULT '' COMMENT 'the sources that gave it',
  PRIMARY KEY (`tbl`, `k1`, `k2`, `k3`, `k4`),
  KEY `file` (`file`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Rows the Everlake world import added';
SET @EVERLAKE_FILE := '2026_11_29_30_world_everlake_unfinished_masterwork_sword.sql';

START TRANSACTION;

-- the loot row goes in while the chest exists with no loot of its own and the row is not there yet
SET @add := (SELECT COUNT(*) FROM `gameobject_template` t WHERE t.`entry` = 613223 AND t.`type` = 3 AND t.`Data1` = 0)
  AND NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` l WHERE l.`Entry` = 613223);
INSERT INTO `gameobject_loot_template` (`Entry`, `ItemType`, `Item`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT 613223, 0, 258734, 100, 1, 1, 0, 1, 1, 'Unfinished Masterwork Sword (Wowhead Forever 237/237)' FROM DUAL WHERE @add;
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `k2`, `k3`, `k4`, `file`, `note`)
SELECT 'gameobject_loot_template', 613223, 0, 258734, 0, @EVERLAKE_FILE, 'Wowhead Forever contains 237/237; Icy Veins addons gathered from 613223' FROM DUAL WHERE @add;

UPDATE `gameobject_template` t
SET t.`Data1` = t.`entry`
WHERE t.`entry` = 613223 AND t.`type` = 3 AND t.`Data1` = 0
  AND EXISTS (SELECT 1 FROM `everlake_import_rows` r WHERE r.`tbl` = 'gameobject_loot_template' AND r.`k1` = 613223 AND r.`k2` = 0 AND r.`k3` = 258734);

COMMIT;


-- ===== Everlake 2026_11_29_40_world_everlake_harvest_golem_defensive.sql =====
-- Harvest Golem V000-A 212252 (Westfall): spawns defensive as on live, and its second spawn leaves Sentinel Hill.
-- 2026_11_29_40_world_everlake_harvest_golem_defensive.sql: written by hand, not tried in game (2026-11-28).
--
-- Reported 11-28: the golem stood at the Sentinel Hill flight point and killed the guards, the flight master and players.
-- It is a level 60 elite (live addon levels 60-60; the kill target of quest 84213, level 62), so nothing in town lasts.
--
--   1. Live client data (EG Link creature_details, builds 70959-71139) gives it creature flags [0, 0x04000000, 0]:
--      static flags 2 = 0x04000000, Spawn Defensive. It walks its route and fights only when attacked. Our row came from
--      Karrz 0139 (core 2026_11_22_60) with no static flags, so it aggroed on everything in range. Set here; the core
--      starts creatures with that flag defensive (core Creature::InitializeReactState, same day). No other creature on
--      the realm carries the flag.
--   2. Spawn 47600001 was moved onto a pin 23 yards from the flight point (file 2026_11_28_20). The live sightings
--      (Icy Veins addon points, 40 in Westfall) trace one route leaving Sentinel Hill north-east; the town guards attack
--      any monster near them, so a spawn in town still ends in a fight. Moves onto the route sighting 188 yards from the
--      flight point (-10442.1 1064.0, terrain z 50.70 from tools/height.py). Spawn 47600000 (289 yards out) stays.
--
-- Rows change only while they are as the earlier files left them. Every change is recorded in everlake_import_rows.
-- Never edit this file once it is deployed: a later fix is a new file. Running it again changes nothing.

CREATE TEMPORARY TABLE IF NOT EXISTS `everlake_import_rows` (
  `tbl` varchar(64) NOT NULL COMMENT 'world table of the row',
  `k1` bigint NOT NULL COMMENT 'the row''s key, in the table''s primary key order',
  `k2` bigint NOT NULL DEFAULT '0',
  `k3` bigint NOT NULL DEFAULT '0',
  `k4` bigint NOT NULL DEFAULT '0',
  `file` varchar(200) NOT NULL COMMENT 'the update file that added the row',
  `note` varchar(255) NOT NULL DEFAULT '' COMMENT 'the sources that gave it',
  PRIMARY KEY (`tbl`, `k1`, `k2`, `k3`, `k4`),
  KEY `file` (`file`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Rows the Everlake world import added';
SET @EVERLAKE_FILE := '2026_11_29_40_world_everlake_harvest_golem_defensive.sql';

START TRANSACTION;

-- 1. Spawn Defensive (static flags 2 = 0x04000000), only while the row still has no static flags 2
INSERT INTO `everlake_import_rows` (`tbl`, `k1`, `k2`, `k3`, `k4`, `file`, `note`)
SELECT 'creature_template_difficulty', d.`Entry`, d.`DifficultyID`, 0, 0, @EVERLAKE_FILE,
  'Harvest Golem V000-A StaticFlags2 0x04000000 Spawn Defensive (EG Link live creature flags)'
FROM `creature_template_difficulty` d WHERE d.`Entry` = 212252 AND d.`DifficultyID` = 0 AND d.`StaticFlags2` = 0
ON DUPLICATE KEY UPDATE `file` = VALUES(`file`), `note` = VALUES(`note`);
UPDATE `creature_template_difficulty` SET `StaticFlags2` = 0x04000000
WHERE `Entry` = 212252 AND `DifficultyID` = 0 AND `StaticFlags2` = 0;

-- 2. Spawn 47600001 out of Sentinel Hill, only while it stands where file 2026_11_28_20 put it
INSERT INTO `everlake_import_rows` (`tbl`, `k1`, `k2`, `k3`, `k4`, `file`, `note`)
SELECT 'creature', c.`guid`, 0, 0, 0, @EVERLAKE_FILE,
  'Harvest Golem V000-A off the Sentinel Hill flight point onto its live route (188 yd out)'
FROM `creature` c WHERE c.`guid` = 47600001 AND c.`id` = 212252
  AND ABS(c.`position_x` - -10627.3) < 1 AND ABS(c.`position_y` - 1060.2) < 1
ON DUPLICATE KEY UPDATE `file` = VALUES(`file`), `note` = VALUES(`note`);
UPDATE `creature` SET `position_x` = -10442.1, `position_y` = 1064.0, `position_z` = 50.70
WHERE `guid` = 47600001 AND `id` = 212252
  AND ABS(`position_x` - -10627.3) < 1 AND ABS(`position_y` - 1060.2) < 1;

COMMIT;


-- ===== Everlake 2026_11_29_50_world_everlake_dead_writs_out_of_letters.sql =====
-- Craftsman's Writs nobody can hand in: out of the sealed writs.
-- 2026_11_29_50_world_everlake_dead_writs_out_of_letters.sql: written by hand.
--
-- Nine Artisan writ quests have no turn-in on the realm: 94330 Darkrune Gauntlets, 94331 Huge Thorium Battleaxe,
-- 94332 Arcanite Skeleton Key, 94339 Field Repair Bot 74A, 94342 Tranquil Mechanical Yeti, 94344 Gordok Ogre Suit,
-- 94345 Volcanic Breastplate, 94349 Heavy Scorpid Helm, 94357 Cenarion Herb Bag. No source records where they go
-- (2026_11_27_40 says the same, live included): Wowhead Forever's quest pages name no ender and no NPC page lists them,
-- EG Link's quest records hold no turn-in, and the client has no map point for any writ quest (the server sends it).
--
-- 2026_11_27_40 kept them out of the direct world-drop lists, but the sealed writs still gave them: Open Letter 1269675
-- (Sealed Artisan's Writ, 45 writs) and 1247526 (150 writs), so about one Artisan letter in five gave a writ the
-- player could accept and never finish. Their rows go from both letters; every other writ of the group keeps its equal
-- share. When a source records a writ's turn-in, add its ender and put its two rows back (Chance 0, GroupId 1, as the
-- other writs of the letter).
--
-- Only these items' rows of these two letters are removed; a run on a realm that no longer has them changes nothing.

DELETE FROM `spell_loot_template`
WHERE `Entry` IN (1247526, 1269675)
  AND `ItemType` = 0
  AND `Item` IN (264130, 264131, 264132, 264139, 264142, 264144, 264145, 264149, 264157)
  AND NOT EXISTS (SELECT 1 FROM `creature_questender` e WHERE e.`quest` = `Item` - 169800)
  AND NOT EXISTS (SELECT 1 FROM `gameobject_questender` e WHERE e.`quest` = `Item` - 169800);


-- ===== Everlake 2026_11_29_60_world_everlake_field_of_honor_week_4.sql =====
-- Field of Honor: Week 4 (96915), the fourth PvP Season Journey quest, was not on the realm; Weeks 1-3 (96912-96914) are.
-- 2026_11_29_60_world_everlake_field_of_honor_week_4.sql: written by hand.
--
-- From EG Link's live quest records (title, texts, flags, objective 475013, rewards 300 of currency 1792 and 75,000 of
-- currency 3468), QuestieDB's Forever fixes and player traces (giver and ender 267525, as for Weeks 1-3) and ForeverDB.net
-- (giver and ender). Its objective is the client's criteria tree 229468 "Complete Arathi Basin Battlegrounds" (3).
-- Everything else is written as Week 3 has it: level 60 (Weeks 1-3's quest_classic_level and
-- quest_template_classic_level rows), sound kits 890 / 878, Expansion -2. Zone: Arathi Basin (3358), EG Link's area.
-- No turn-in texts: no source records them. Weeks 5-10 (96916-96921) are in the client but nobody has seen them on live yet.
-- Game names and text belong to Blizzard Entertainment.
--
-- Each row is recorded in `everlake_import_rows`. Never edit this file once it is deployed: a later fix is a new file.
-- Running it again changes nothing.
CREATE TEMPORARY TABLE IF NOT EXISTS `everlake_import_rows` (
  `tbl` varchar(64) NOT NULL COMMENT 'world table of the row',
  `k1` bigint NOT NULL COMMENT 'the row''s key, in the table''s primary key order',
  `k2` bigint NOT NULL DEFAULT '0',
  `k3` bigint NOT NULL DEFAULT '0',
  `k4` bigint NOT NULL DEFAULT '0',
  `file` varchar(200) NOT NULL COMMENT 'the update file that added the row',
  `note` varchar(255) NOT NULL DEFAULT '' COMMENT 'the sources that gave it',
  PRIMARY KEY (`tbl`, `k1`, `k2`, `k3`, `k4`),
  KEY `file` (`file`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Rows the Everlake world import added';
START TRANSACTION;
SET @everlake_add := (
    NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `ID` = 96915)
    AND NOT EXISTS (SELECT 1 FROM `quest_objectives` WHERE `ID` = 475013 OR `QuestID` = 96915)
    AND NOT EXISTS (SELECT 1 FROM `everlake_import_rows` WHERE `tbl` = 'quest_template' AND `k1` = 96915)
    AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 267525)
);

INSERT INTO `quest_template` (`ID`, `QuestType`, `QuestSortID`, `RewardXPMultiplier`, `RewardMoneyMultiplier`,
    `RewardArtifactXPMultiplier`, `Flags`, `RewardCurrencyID1`, `RewardCurrencyQty1`, `RewardCurrencyID2`, `RewardCurrencyQty2`,
    `AcceptedSoundKitID`, `CompleteSoundKitID`, `AllowableRaces`, `Expansion`, `LogTitle`, `LogDescription`, `QuestDescription`,
    `VerifiedBuild`)
SELECT 96915, 2, 3358, 1, 1, 1, 36700160, 1792, 300, 3468, 75000, 890, 878, 18446744073709551615, -2,
    'Field of Honor: Week 4', 'Complete 3 Arathi Basin battles.',
    'How hard you can swing a blade or hurl a spell isn''t the only measure of a fighter. Their ability to take in the battlefield and change tactics on the fly is just as important.$B$BYou''ll need that and more for this next challenge. Do you have that in you?',
    0
WHERE @everlake_add;
INSERT INTO `quest_objectives` (`ID`, `QuestID`, `Type`, `Order`, `StorageIndex`, `ObjectID`, `Amount`, `Flags`, `Visible`,
    `Description`, `VerifiedBuild`)
SELECT 475013, 96915, 14, 0, 0, 229468, 1, 32, 1, 'Complete 3 Arathi Basin Battlegrounds', 0 WHERE @everlake_add;
INSERT INTO `quest_classic_level` (`ID`, `QuestLevel`, `MinLevel`, `MaxLevel`)
SELECT 96915, 60, 60, 0 WHERE @everlake_add AND NOT EXISTS (SELECT 1 FROM `quest_classic_level` WHERE `ID` = 96915);
INSERT INTO `quest_template_classic_level` (`ID`, `LevelType`, `QuestLevel`)
SELECT 96915, 2, 60 WHERE @everlake_add AND NOT EXISTS (SELECT 1 FROM `quest_template_classic_level` WHERE `ID` = 96915);
INSERT INTO `creature_queststarter` (`id`, `quest`, `VerifiedBuild`)
SELECT 267525, 96915, 0 WHERE @everlake_add AND NOT EXISTS (SELECT 1 FROM `creature_queststarter` WHERE `id` = 267525 AND `quest` = 96915);
INSERT INTO `creature_questender` (`id`, `quest`, `VerifiedBuild`)
SELECT 267525, 96915, 0 WHERE @everlake_add AND NOT EXISTS (SELECT 1 FROM `creature_questender` WHERE `id` = 267525 AND `quest` = 96915);

INSERT INTO `everlake_import_rows` (`tbl`, `k1`, `k2`, `file`, `note`)
SELECT x.`tbl`, x.`k1`, x.`k2`, '2026_11_29_60_world_everlake_field_of_honor_week_4.sql', x.`note`
FROM (
    SELECT 'quest_template' `tbl`, 96915 `k1`, 0 `k2`, 'seen-live: eglink' `note`
    UNION ALL SELECT 'quest_objectives', 475013, 0, 'seen-live: eglink'
    UNION ALL SELECT 'quest_classic_level', 96915, 0, 'as Weeks 1-3'
    UNION ALL SELECT 'quest_template_classic_level', 96915, 2, 'as Weeks 1-3'
    UNION ALL SELECT 'creature_queststarter', 267525, 96915, 'seen-live: questie traces, foreverdb'
    UNION ALL SELECT 'creature_questender', 267525, 96915, 'seen-live: questie traces, foreverdb'
) x
WHERE @everlake_add;
COMMIT;


-- ===== Everlake 2026_11_29_70_world_everlake_lapress_unleashed_swarm.sql =====
-- The toy Unleashed Swarm (286573), new in WoW Forever, drops from Lapress (14473), the Silithus rare elite.
-- 2026_11_29_70_world_everlake_lapress_unleashed_swarm.sql: written by hand from the tracker's kept facts (2026-11-29).
--
-- Wowhead Forever's item page names one dropper, Lapress, with 1 drop in 5 recorded kills (the item came in build
-- 70888, so few kills are counted since). No other source places it (Icy Veins and ForeverChanges list no source).
-- Lapress is spawned on the realm, has its own loot table (no other creature uses loot id 14473), and that table lacks
-- the toy. Rate: Wowhead's drops over kills, 20%, the rule the realm owner chose for rares under the 10-kill bar
-- (2026_11_19_944, decided 2026-11-19).
--
-- Every row is recorded in everlake_import_rows. Never edit this file once it is deployed: a later fix is a new file.
-- Running it again changes nothing. Not checked in game.

CREATE TEMPORARY TABLE IF NOT EXISTS `everlake_import_rows` (
  `tbl` varchar(64) NOT NULL COMMENT 'world table of the row',
  `k1` bigint NOT NULL COMMENT 'the row''s key, in the table''s primary key order',
  `k2` bigint NOT NULL DEFAULT '0',
  `k3` bigint NOT NULL DEFAULT '0',
  `k4` bigint NOT NULL DEFAULT '0',
  `file` varchar(200) NOT NULL COMMENT 'the update file that added the row',
  `note` varchar(255) NOT NULL DEFAULT '' COMMENT 'the sources that gave it',
  PRIMARY KEY (`tbl`, `k1`, `k2`, `k3`, `k4`),
  KEY `file` (`file`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Rows the Everlake world import added (docs/forever-import.md)';

SET @EVERLAKE_FILE := '2026_11_29_70_world_everlake_lapress_unleashed_swarm.sql';
START TRANSACTION;

DROP TEMPORARY TABLE IF EXISTS `everlake_rare_drops`;
DROP TEMPORARY TABLE IF EXISTS `everlake_rare_drops`;
CREATE TEMPORARY TABLE `everlake_rare_drops` (`entry` int unsigned NOT NULL, `item` int unsigned NOT NULL, `chance` float NOT NULL, `comment` varchar(100) NOT NULL, `note` varchar(255) NOT NULL, `lid` int unsigned NOT NULL DEFAULT 0, `missing` tinyint NOT NULL DEFAULT 0, PRIMARY KEY (`entry`, `item`)) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
INSERT INTO `everlake_rare_drops` (`entry`, `item`, `chance`, `comment`, `note`) VALUES
(14473, 286573, 20, 'Lapress: Unleashed Swarm', 'Wowhead Forever item page: 14473 drops 286573, 1 of 5 kills; rate as 2026_11_19_944');

-- the creature's own loot id, while the creature stands somewhere and its table lacks the item
UPDATE `everlake_rare_drops` s SET s.`lid` = COALESCE((SELECT d.`LootID` FROM `creature_template_difficulty` d WHERE d.`Entry` = s.`entry` AND d.`DifficultyID` = 0 AND d.`LootID` > 0), 0);
UPDATE `everlake_rare_drops` s SET s.`missing` = 1 WHERE s.`lid` > 0
  AND EXISTS (SELECT 1 FROM `creature` c WHERE c.`id` = s.`entry`)
  AND NOT EXISTS (SELECT 1 FROM `creature_loot_template` l WHERE l.`Entry` = s.`lid` AND l.`ItemType` = 0 AND l.`Item` = s.`item`)
  AND NOT EXISTS (SELECT 1 FROM `everlake_import_rows` r WHERE r.`tbl` = 'creature_loot_template' AND r.`k1` = s.`lid` AND r.`k2` = 0 AND r.`k3` = s.`item`);
INSERT INTO `creature_loot_template` (`Entry`, `ItemType`, `Item`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT s.`lid`, 0, s.`item`, s.`chance`, 0, 1, 0, 1, 1, s.`comment` FROM `everlake_rare_drops` s WHERE s.`missing` = 1;
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `k2`, `k3`, `k4`, `file`, `note`)
SELECT 'creature_loot_template', s.`lid`, 0, s.`item`, 0, @EVERLAKE_FILE, s.`note` FROM `everlake_rare_drops` s WHERE s.`missing` = 1;
DROP TEMPORARY TABLE `everlake_rare_drops`;

COMMIT;


-- ===== Everlake 2026_11_29_80_world_everlake_anthion_old_parting_words.sql =====
-- Anthion Harmon (16016) stops offering the thirteen old "Anthion's Parting Words" (8951, 8953, 8954, 8956-8959,
-- 9016-9020, 9022) that 2026_11_28_100 gave him.
-- 2026_11_29_80_world_everlake_anthion_old_parting_words.sql: written by hand (2026-11-29).
--
-- 2026_11_28_100 read Anthion as their giver from Wowhead Forever's quest pages, but those pages inherit the Classic
-- giver: live replaced the old Mokvar (16012) and Deliana (16013), who take these quests, with its own Mokvar (230317) and
-- Deliana (230319), and they take only live's copies of the chain, 84179-84194, which Anthion already gives. The old
-- Mokvar and Deliana stand nowhere on the realm, so every one of the thirteen could be accepted and never handed in, next
-- to the working copy of the same name. Before 2026_11_28_100 nobody gave them, and the tracker counted them as not given
-- on WoW: Forever (ft.rules: only givers live replaced take them).
--
-- Only rows 2026_11_28_100 added go (each is in everlake_import_rows), with their ledger rows. Running it again changes
-- nothing. Never edit this file once it is deployed: a later fix is a new file.

START TRANSACTION;

DELETE s FROM `creature_queststarter` s
JOIN `everlake_import_rows` r ON r.`tbl` = 'creature_queststarter' AND r.`k1` = s.`id` AND r.`k2` = s.`quest` AND r.`k3` = 0 AND r.`k4` = 0
WHERE s.`id` = 16016 AND s.`quest` IN (8951, 8953, 8954, 8956, 8957, 8958, 8959, 9016, 9017, 9018, 9019, 9020, 9022)
  AND NOT EXISTS (SELECT 1 FROM `creature` c WHERE c.`id` IN (16012, 16013));

DELETE r FROM `everlake_import_rows` r
WHERE r.`tbl` = 'creature_queststarter' AND r.`k1` = 16016
  AND r.`k2` IN (8951, 8953, 8954, 8956, 8957, 8958, 8959, 9016, 9017, 9018, 9019, 9020, 9022)
  AND NOT EXISTS (SELECT 1 FROM `creature_queststarter` s WHERE s.`id` = r.`k1` AND s.`quest` = r.`k2`);

COMMIT;


-- ===== Everlake 2026_11_29_90_world_everlake_hyjal_silphium.sql =====
-- Hyjal Silphium (object 654624) in Mount Hyjal: the herb that Herbs for the Bruised and Weary (96616) asks for twelve of
-- (item 274979, quest item). The realm had no template for the object, so nothing gave the item and the quest could not
-- be finished.
-- 2026_11_29_90_world_everlake_hyjal_silphium.sql: written by hand, not tried in game (2026-11-29).
--
-- What the sources give:
--   - Template: EG Link's object records of live (the client's own query data) and Icy Veins' gameobject record agree:
--     type 3 (chest), display 125683, size 0.3, Data0 lock 259 (herbalism, any skill: Wowhead "Requires Herbalism (1)"),
--     Data1 loot 141343, Data20 4097, content tuning 5841, quest item 274979. The same shape as the realm's Tomb Weed
--     694732, another Forever quest herb.
--   - Loot: EG Link's live loot windows: 274979 in all 7 windows, 13 in all (quest only). MinCount 1, MaxCount 3 are
--     INFERRED from that average of 1.9.
--   - Spawns: Wowhead Forever's object map has 15 points in Mount Hyjal (uiMap 2482), QuestieDB's traces 10, EG Link
--     6 with world X/Y; Wowhead's points converted by tools/height.py fall within 0.2 yards of EG Link's. Four of
--     Wowhead's points are the same herb recorded twice (3.5 yards apart); one of each pair is kept, so 11 spawns. Heights
--     are terrain from tools/height.py, except the spot at 37.3, 46.2, which stands on a model 1.7 yards above it.
--     Orientation 0 and a 300 s respawn (Tomb Weed's) are INFERRED.
--
-- Own guid block 920027920-920027939 (920027920-920027930 used). Each row is added only while missing and recorded in
-- everlake_import_rows. Never edit this file once it is deployed: a later fix is a new file. Running it again changes
-- nothing.

CREATE TEMPORARY TABLE IF NOT EXISTS `everlake_import_rows` (
  `tbl` varchar(64) NOT NULL COMMENT 'world table of the row',
  `k1` bigint NOT NULL COMMENT 'the row''s key, in the table''s primary key order',
  `k2` bigint NOT NULL DEFAULT '0',
  `k3` bigint NOT NULL DEFAULT '0',
  `k4` bigint NOT NULL DEFAULT '0',
  `file` varchar(200) NOT NULL COMMENT 'the update file that added the row',
  `note` varchar(255) NOT NULL DEFAULT '' COMMENT 'the sources that gave it',
  PRIMARY KEY (`tbl`, `k1`, `k2`, `k3`, `k4`),
  KEY `file` (`file`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Rows the Everlake world import added';
SET @EVERLAKE_FILE := '2026_11_29_90_world_everlake_hyjal_silphium.sql';

START TRANSACTION;

-- 1. Template
SET @everlake_add := NOT EXISTS (SELECT 1 FROM `gameobject_template` WHERE `entry` = 654624);
INSERT INTO `gameobject_template` (`entry`, `type`, `displayId`, `name`, `IconName`, `castBarCaption`, `unk1`, `size`, `Data0`, `Data1`, `Data2`, `Data3`, `Data4`, `Data5`, `Data6`, `Data7`, `Data8`, `Data9`, `Data10`, `Data11`, `Data12`, `Data13`, `Data14`, `Data15`, `Data16`, `Data17`, `Data18`, `Data19`, `Data20`, `Data21`, `Data22`, `Data23`, `Data24`, `Data25`, `Data26`, `Data27`, `Data28`, `Data29`, `Data30`, `Data31`, `Data32`, `Data33`, `Data34`, `ContentTuningId`, `RequiredLevel`, `AIName`, `ScriptName`, `StringId`, `VerifiedBuild`)
SELECT 654624, 3, 125683, 'Hyjal Silphium', '', '', '', 0.3, 259, 141343, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4097, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 5841, 1, '', '', NULL, 0
FROM DUAL WHERE @everlake_add;
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `file`, `note`)
SELECT 'gameobject_template', 654624, @EVERLAKE_FILE, 'EG Link object_details + Icy Veins gameobject=654624' FROM DUAL WHERE @everlake_add;

-- 2. Quest item and loot
INSERT INTO `gameobject_questitem` (`GameObjectEntry`, `Idx`, `ItemId`, `VerifiedBuild`)
SELECT 654624, 0, 274979, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `gameobject_questitem` WHERE `GameObjectEntry` = 654624)
  AND EXISTS (SELECT 1 FROM `gameobject_template` WHERE `entry` = 654624 AND `Data1` = 141343);
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `k2`, `file`, `note`)
SELECT 'gameobject_questitem', 654624, 0, @EVERLAKE_FILE, 'Icy Veins gameobject_quest_item'
FROM `gameobject_questitem` WHERE `GameObjectEntry` = 654624 AND `Idx` = 0 AND `ItemId` = 274979 AND `VerifiedBuild` = 0;

SET @everlake_loot := NOT EXISTS (SELECT 1 FROM `gameobject_loot_template` WHERE `Entry` = 141343)
  AND EXISTS (SELECT 1 FROM `gameobject_template` WHERE `entry` = 654624 AND `Data1` = 141343);
INSERT INTO `gameobject_loot_template` (`Entry`, `ItemType`, `Item`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT 141343, 0, 274979, 100, 1, 1, 0, 1, 3, 'Hyjal Silphium (EG Link: 7 of 7 loots, 13 items)' FROM DUAL WHERE @everlake_loot;
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `k2`, `k3`, `file`, `note`)
SELECT 'gameobject_loot_template', 141343, 0, 274979, @EVERLAKE_FILE, 'EG Link loot 654624: 7 of 7, 13 items; counts INFERRED' FROM DUAL WHERE @everlake_loot;

-- 3. Spawns (map 1, Mount Hyjal)
DROP TEMPORARY TABLE IF EXISTS `everlake_silphium`;
DROP TEMPORARY TABLE IF EXISTS `everlake_silphium`;
CREATE TEMPORARY TABLE `everlake_silphium` (`guid` bigint unsigned NOT NULL PRIMARY KEY, `x` float NOT NULL, `y` float NOT NULL, `z` float NOT NULL, `point` varchar(20) NOT NULL);
INSERT INTO `everlake_silphium` (`guid`, `x`, `y`, `z`, `point`) VALUES
(920027920, 5290.38, -1874.50, 1355.15, '27.4 43.8'),
(920027921, 5288.06, -1943.95, 1330.85, '29.4 43.9'),
(920027922, 5292.69, -1954.37, 1326.41, '29.7 43.7'),
(920027923, 5313.52, -1957.85, 1321.69, '29.8 42.8'),
(920027924, 5255.66, -2013.41, 1285.55, '31.4 45.3'),
(920027925, 5352.87, -2048.14, 1290.65, '32.4 41.1'),
(920027926, 5144.56, -2082.87, 1298.42, '33.4 50.1'),
(920027927, 5278.81, -2110.65, 1265.31, '34.2 44.3'),
(920027928, 5146.87, -2128.02, 1296.04, '34.7 50.0'),
(920027929, 5234.83, -2218.31, 1264.92, '37.3 46.2'),
(920027930, 5188.54, -2266.94, 1267.99, '38.7 48.2');
INSERT INTO `gameobject` (`guid`, `id`, `map`, `zoneId`, `areaId`, `spawnDifficulties`, `phaseUseFlags`, `PhaseId`, `PhaseGroup`, `terrainSwapMap`, `position_x`, `position_y`, `position_z`, `orientation`, `rotation0`, `rotation1`, `rotation2`, `rotation3`, `spawntimesecs`, `animprogress`, `state`, `ScriptName`, `StringId`, `VerifiedBuild`)
SELECT s.`guid`, 654624, 1, 0, 0, '0', 0, 0, 0, -1, s.`x`, s.`y`, s.`z`, 0, 0, 0, 0, 1, 300, 255, 1, '', NULL, 0
FROM `everlake_silphium` s
WHERE EXISTS (SELECT 1 FROM `gameobject_template` t WHERE t.`entry` = 654624)
  AND NOT EXISTS (SELECT 1 FROM `gameobject` g WHERE g.`guid` = s.`guid`)
  AND NOT EXISTS (SELECT 1 FROM `everlake_import_rows` r WHERE r.`tbl` = 'gameobject' AND r.`k1` = s.`guid`);
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `file`, `note`)
SELECT 'gameobject', s.`guid`, @EVERLAKE_FILE, CONCAT('Wowhead Forever object map ', s.`point`, '; height.py; orientation and respawn INFERRED')
FROM `everlake_silphium` s JOIN `gameobject` g ON g.`guid` = s.`guid` AND g.`id` = 654624;
DROP TEMPORARY TABLE `everlake_silphium`;

COMMIT;


-- ===== Everlake 2026_11_29_95_world_everlake_dungeon_chest_pools.sql =====
-- Deadmines and Wailing Caverns: treasure chests spread over the dungeon again, as in the vanilla world.
-- 2026_11_29_95_world_everlake_dungeon_chest_pools.sql: written by hand, not tried in game (2026-11-28).
--
-- Reported in game: no chests in the back half of the Deadmines. The realm's chest spots are the VMaNGOS ones (guid +
-- 30,000,000, from the core's forever baseline), but they sit in TrinityCore's flat pools, not in VMaNGOS' pools:
--   Deadmines: pool 253 holds 6 Large Battered Chest (75293) spots and keeps 2 out, drawn from anywhere, so a run can
--     find both in the Mast Room and none on the way to the ship (1 run in 5). VMaNGOS splits the spots in three
--     pools of one chest each (Mast Room 1, Goblin Foundry 57, Ironclad Cove 105) under mother pool 253 that keeps 2 of
--     the 3 out. The Ironclad Cove pool also has a fourth spot (VMaNGOS guid 1164, under the cliff at -155 -914) that
--     the realm lacks, and the Box of Assorted Parts (19019) set lacks VMaNGOS guid 1161 at the cove's entrance.
--   Wailing Caverns: pool 254 holds 8 spots and keeps 2 out. VMaNGOS keeps 3 of its 6 southern spots (pool 254) and 1
--     of its 2 northern ones (pool 419) out: 4 chests a run.
-- Fixed here: the realm gets VMaNGOS' pool layout (pool ids 920096000 to 920096003 for the new pools, a block of their
-- own) and the two missing spots, at VMaNGOS' positions and rotations, with the realm's 7 day respawn of the
-- neighbouring spots (VMaNGOS gives the box 5 minutes; the realm's other boxes have 7 days).
--
-- Checked the same way and left alone (VMaNGOS 1.12 db 6a1409d and AzerothCore's base world against the PTR): every
-- other chest, coffer, cache, strongbox, crate and barrel spot in the 24 classic dungeons and raids is on the realm,
-- and the open-world chest pools keep as many out as VMaNGOS' (Small Lockbox 9, Troll Chest 10, Battered and Tattered
-- Chests per zone). Forever's own dungeons have no reference world and are not covered.
-- Pools are changed only while they stand as the import left them. Every row added or changed is recorded in
-- everlake_import_rows.
-- Never edit this file once it is deployed: a later fix is a new file. Running it again changes nothing.

CREATE TEMPORARY TABLE IF NOT EXISTS `everlake_import_rows` (
  `tbl` varchar(64) NOT NULL COMMENT 'world table of the row',
  `k1` bigint NOT NULL COMMENT 'the row''s key, in the table''s primary key order',
  `k2` bigint NOT NULL DEFAULT '0',
  `k3` bigint NOT NULL DEFAULT '0',
  `k4` bigint NOT NULL DEFAULT '0',
  `file` varchar(200) NOT NULL COMMENT 'the update file that added the row',
  `note` varchar(255) NOT NULL DEFAULT '' COMMENT 'the sources that gave it',
  PRIMARY KEY (`tbl`, `k1`, `k2`, `k3`, `k4`),
  KEY `file` (`file`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Rows the Everlake world import added';

SET @EVERLAKE_FILE := '2026_11_29_95_world_everlake_dungeon_chest_pools.sql';
SET @EVERLAKE_NOTE := 'VMaNGOS 1.12 pools 1/57/105/253/254/419, guids 1161/1164 (db 6a1409d)';

START TRANSACTION;

-- The two missing spots, where their guid is free and nothing of the same object stands within 5 yards.
INSERT INTO `gameobject` (`guid`, `id`, `map`, `zoneId`, `areaId`, `spawnDifficulties`, `PhaseId`, `PhaseGroup`,
  `position_x`, `position_y`, `position_z`, `orientation`, `rotation0`, `rotation1`, `rotation2`, `rotation3`,
  `spawntimesecs`, `animprogress`, `state`, `ScriptName`, `StringId`, `VerifiedBuild`)
SELECT s.`guid`, s.`id`, 36, 0, 0, '1', 0, 0, s.`x`, s.`y`, s.`z`, s.`o`, 0, 0, s.`r2`, s.`r3`, 604800, 100, 1, '', NULL, 0
FROM (
  SELECT 30001164 AS `guid`, 75293 AS `id`, -155.3 AS `x`, -913.896 AS `y`, 10.2809 AS `z`, 0.90757 AS `o`,
         0.438371 AS `r2`, 0.898794 AS `r3`                                          -- Large Battered Chest, Ironclad Cove
  UNION ALL SELECT 30001161, 19019, -43.0481, -691.144, 4.21301, 2.94959, 0.995396, 0.095851  -- Box of Assorted Parts
) s
WHERE NOT EXISTS (SELECT 1 FROM `gameobject` g WHERE g.`guid` = s.`guid`)
  AND NOT EXISTS (SELECT 1 FROM `gameobject` g WHERE g.`map` = 36 AND g.`id` = s.`id`
                  AND POW(g.`position_x` - s.`x`, 2) + POW(g.`position_y` - s.`y`, 2) < 25);
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `k2`, `k3`, `k4`, `file`, `note`)
SELECT 'gameobject', g.`guid`, 0, 0, 0, @EVERLAKE_FILE, @EVERLAKE_NOTE FROM `gameobject` g
WHERE (g.`guid` = 30001164 AND g.`id` = 75293 AND g.`map` = 36) OR (g.`guid` = 30001161 AND g.`id` = 19019 AND g.`map` = 36);

-- Deadmines: three section pools of one chest each under pool 253 (2 of the 3 out), while 253 is still the flat pool
-- of the 6 imported spots.
SET @EVERLAKE_DM := (SELECT COUNT(*) = 1 FROM `pool_template` WHERE `entry` = 253 AND `max_limit` = 2)
  AND (SELECT COUNT(*) FROM `pool_members` WHERE `poolSpawnId` = 253 AND `type` = 1
       AND `spawnId` IN (30025445, 30026198, 30030538, 30000899, 30026210, 30030540)) = 6
  AND (SELECT COUNT(*) FROM `pool_members` WHERE `poolSpawnId` = 253 AND NOT (`type` = 1
       AND `spawnId` IN (30025445, 30026198, 30030538, 30000899, 30026210, 30030540))) = 0
  AND (SELECT COUNT(*) FROM `pool_template` WHERE `entry` BETWEEN 920096000 AND 920096002) = 0;

INSERT INTO `pool_template` (`entry`, `max_limit`, `description`)
SELECT p.`entry`, 1, p.`description` FROM (
  SELECT 920096000 AS `entry`, 'Deadmines - Large Battered Chest (Mast Room)' AS `description`
  UNION ALL SELECT 920096001, 'Deadmines - Large Battered Chest (Goblin Foundry)'
  UNION ALL SELECT 920096002, 'Deadmines - Large Battered Chest (Ironclad Cove)'
) p WHERE @EVERLAKE_DM = 1;
UPDATE `pool_members` m
SET m.`poolSpawnId` = CASE WHEN m.`spawnId` IN (30025445, 30026198) THEN 920096000
                           WHEN m.`spawnId` = 30030538 THEN 920096001 ELSE 920096002 END,
    m.`description` = 'Deadmines - Large Battered Chest'
WHERE @EVERLAKE_DM = 1 AND m.`type` = 1 AND m.`poolSpawnId` = 253;
INSERT INTO `pool_members` (`type`, `spawnId`, `poolSpawnId`, `chance`, `description`)
SELECT 1, 30001164, 920096002, 0, 'Deadmines - Large Battered Chest' FROM DUAL
WHERE @EVERLAKE_DM = 1 AND EXISTS (SELECT 1 FROM `gameobject` WHERE `guid` = 30001164 AND `id` = 75293)
  AND NOT EXISTS (SELECT 1 FROM `pool_members` WHERE `type` = 1 AND `spawnId` = 30001164);
INSERT INTO `pool_members` (`type`, `spawnId`, `poolSpawnId`, `chance`, `description`)
SELECT 2, p.`entry`, 253, 0, p.`description` FROM `pool_template` p
WHERE @EVERLAKE_DM = 1 AND p.`entry` BETWEEN 920096000 AND 920096002;

INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `k2`, `k3`, `k4`, `file`, `note`)
SELECT 'pool_template', p.`entry`, 0, 0, 0, @EVERLAKE_FILE, @EVERLAKE_NOTE FROM `pool_template` p
WHERE @EVERLAKE_DM = 1 AND p.`entry` BETWEEN 920096000 AND 920096002;
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `k2`, `k3`, `k4`, `file`, `note`)
SELECT 'pool_members', m.`type`, m.`spawnId`, 0, 0, @EVERLAKE_FILE,
       IF(m.`type` = 2, 'section pool under Deadmines pool 253', 'moved from pool 253 to its section pool')
FROM `pool_members` m WHERE @EVERLAKE_DM = 1 AND m.`poolSpawnId` IN (253, 920096000, 920096001, 920096002);

-- Wailing Caverns: the two northern spots get a pool of their own (1 out), the six southern ones keep pool 254 with 3
-- out, while 254 is still the flat pool of the 8 imported spots.
SET @EVERLAKE_WC := (SELECT COUNT(*) = 1 FROM `pool_template` WHERE `entry` = 254 AND `max_limit` = 2)
  AND (SELECT COUNT(*) FROM `pool_members` WHERE `poolSpawnId` = 254 AND `type` = 1) = 8
  AND (SELECT COUNT(*) FROM `pool_members` WHERE `poolSpawnId` = 254 AND `type` = 1
       AND `spawnId` IN (30000286, 30000287, 30025446, 30035621, 30035647, 30035652, 30000288, 30031999)) = 8
  AND (SELECT COUNT(*) FROM `pool_template` WHERE `entry` = 920096003) = 0;

INSERT INTO `pool_template` (`entry`, `max_limit`, `description`)
SELECT 920096003, 1, 'Wailing Caverns - Large Battered Chest (North)' FROM DUAL WHERE @EVERLAKE_WC = 1;
UPDATE `pool_members` SET `poolSpawnId` = 920096003
WHERE @EVERLAKE_WC = 1 AND `type` = 1 AND `poolSpawnId` = 254 AND `spawnId` IN (30000288, 30031999);
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `k2`, `k3`, `k4`, `file`, `note`)
SELECT 'pool_template', 254, 0, 0, 0, @EVERLAKE_FILE, 'max_limit 2 -> 3, the southern spots only' FROM DUAL WHERE @EVERLAKE_WC = 1;
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `k2`, `k3`, `k4`, `file`, `note`)
SELECT 'pool_template', 920096003, 0, 0, 0, @EVERLAKE_FILE, @EVERLAKE_NOTE FROM DUAL WHERE @EVERLAKE_WC = 1;
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `k2`, `k3`, `k4`, `file`, `note`)
SELECT 'pool_members', 1, m.`spawnId`, 0, 0, @EVERLAKE_FILE, 'moved from pool 254 to the northern pool'
FROM `pool_members` m WHERE @EVERLAKE_WC = 1 AND m.`type` = 1 AND m.`poolSpawnId` = 920096003;
UPDATE `pool_template` SET `max_limit` = 3, `description` = 'Wailing Caverns - Large Battered Chest (South)'
WHERE @EVERLAKE_WC = 1 AND `entry` = 254;

COMMIT;


-- ===== Everlake 2026_11_29_100_world_everlake_wooden_figurine.sql =====
-- The Wooden Figurine (object 375544) in Ashenvale: the warlock quest What Is Love? (65602, Takar the Seer 6244 to Gakin
-- the Darkbinder 6122, then The Binding 65603) asks for the Wooden Figurine item (190309). Using the object casts Create
-- Artifact (367069), which makes the item. The realm had the template but no spawn, so the quest could not be finished.
-- 2026_11_29_100_world_everlake_wooden_figurine.sql: written by hand, not tried in game (2026-11-29).
--
-- What the sources give:
--   - Live: EG Link recorded the object's template on live (type 10, spell 367069), and QuestieDB's player traces record
--     the quest given by Takar and taken by Gakin on WoW: Forever.
--   - Spot: Wowhead Forever's object map, Ashenvale (uiMap 1440) 26.5, 22.1; NorgannonDB 26.61, 22.03. The quest text:
--     "past Maestra's Post. You will see a house nestled amongst the trees." tools/height.py puts the point in that house
--     (3823.45, 171.83): terrain 7.07, a floor at 9.47, another at 17.51, the roof above 29.9.
--   - INFERRED: the floor (the ground floor, 9.47; nothing says which floor live uses), orientation 0 and a 120 s respawn.
--
-- Own guid block 920027940-920027949 (920027940 used). The spawn is added only while its guid is free and the object has
-- no spawn yet, and recorded in everlake_import_rows. Never edit this file once it is deployed: a later fix is a new file.
-- Running it again changes nothing.

CREATE TEMPORARY TABLE IF NOT EXISTS `everlake_import_rows` (
  `tbl` varchar(64) NOT NULL COMMENT 'world table of the row',
  `k1` bigint NOT NULL COMMENT 'the row''s key, in the table''s primary key order',
  `k2` bigint NOT NULL DEFAULT '0',
  `k3` bigint NOT NULL DEFAULT '0',
  `k4` bigint NOT NULL DEFAULT '0',
  `file` varchar(200) NOT NULL COMMENT 'the update file that added the row',
  `note` varchar(255) NOT NULL DEFAULT '' COMMENT 'the sources that gave it',
  PRIMARY KEY (`tbl`, `k1`, `k2`, `k3`, `k4`),
  KEY `file` (`file`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Rows the Everlake world import added';
SET @EVERLAKE_FILE := '2026_11_29_100_world_everlake_wooden_figurine.sql';

START TRANSACTION;

SET @everlake_add := EXISTS (SELECT 1 FROM `gameobject_template` WHERE `entry` = 375544 AND `type` = 10 AND `Data10` = 367069)
  AND NOT EXISTS (SELECT 1 FROM `gameobject` WHERE `guid` = 920027940)
  AND NOT EXISTS (SELECT 1 FROM `gameobject` WHERE `id` = 375544);
INSERT INTO `gameobject` (`guid`, `id`, `map`, `zoneId`, `areaId`, `spawnDifficulties`, `phaseUseFlags`, `PhaseId`, `PhaseGroup`, `terrainSwapMap`, `position_x`, `position_y`, `position_z`, `orientation`, `rotation0`, `rotation1`, `rotation2`, `rotation3`, `spawntimesecs`, `animprogress`, `state`, `ScriptName`, `StringId`, `VerifiedBuild`)
SELECT 920027940, 375544, 1, 0, 0, '0', 0, 0, 0, -1, 3823.45, 171.83, 9.47, 0, 0, 0, 0, 1, 120, 255, 1, '', NULL, 0
FROM DUAL WHERE @everlake_add;
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `file`, `note`)
SELECT 'gameobject', 920027940, @EVERLAKE_FILE, 'Wowhead Forever object map 26.5 22.1 + NorgannonDB; height.py; floor, orientation and respawn INFERRED'
FROM DUAL WHERE @everlake_add;

COMMIT;
