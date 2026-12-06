-- WoW Forever world data from Everlake, 29 November evening (buildthehomelab/wow-everlake-world-data, files 2026_11_29_96 to
-- 2026_11_29_110 there, GPL-3.0, used with credit and thanks). Facts from Wowhead Forever, Icy Veins, EG Link (CC BY 4.0),
-- QuestieDB (GPL-3.0) and VMaNGOS (immunities, resistances). Follows our 2026_11_29_50.
--   Live values: creature factions, unit class (casters get mana), kill reputation and caps, 19 more loot chances, creature
--   and pickpocket loot items, skinning tables, rare drops, mob spells and aggro lines, gossip greetings, Liv Bradford's
--   drinks, Deathspeaker Selendre's money; Tier 0.5 chain rewards and the Alliance warlock quest; VMaNGOS immunities and
--   resistances. Their row log and work tables are temporary here. Each part only changes what is still missing or wrong.


-- ===== Everlake 2026_11_29_96_world_everlake_selendre_gold.sql =====
-- Deathspeaker Selendre's money drop, far below what she drops on live.
-- 2026_11_29_96_world_everlake_selendre_gold.sql: written by hand, not tried in game (2026-11-29).
--
-- Second realm-wide pass after 2026_11_28_108, against Wowhead Forever's "Worth" (the average money per kill) and
-- Icy Veins' recorded average coin from players' loot windows.
--   a) Still at 0 with a live figure: the same 115 beasts and Tunk 259256 that 2026_11_28_108 left out. The 42 spawned
--      non-beasts with no source at all are friendly custom and quest NPCs.
--   b) Gold more than 5x off from Wowhead's Worth: 12 creatures. Deathspeaker Selendre 10827 is the one new one, and
--      Icy Veins agrees with Wowhead: realm 1s-1s 35c, Wowhead 7s 1c, Icy Veins 4s 32c. The other 11 are the ones
--      2026_11_28_108 left alone.
-- Range as 2026_11_28_70: GoldMin 0.345x and GoldMax 1.598x Wowhead's Worth, the realm's own median ratios.
-- Rows change only while their gold is still what this file expects. Every change is recorded in everlake_import_rows.
-- Never edit this file once it is deployed: a later fix is a new file. Running it again changes nothing.

DROP TEMPORARY TABLE IF EXISTS `IF`;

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
SET @EVERLAKE_FILE := '2026_11_29_96_world_everlake_selendre_gold.sql';

START TRANSACTION;

DROP TEMPORARY TABLE IF EXISTS `everlake_gold`;
DROP TEMPORARY TABLE IF EXISTS `everlake_gold`;
CREATE TEMPORARY TABLE `everlake_gold` (`entry` INT UNSIGNED NOT NULL PRIMARY KEY, `old_min` INT UNSIGNED NOT NULL,
  `old_max` INT UNSIGNED NOT NULL, `gmin` INT UNSIGNED NOT NULL, `gmax` INT UNSIGNED NOT NULL, `note` VARCHAR(80) NOT NULL);
INSERT INTO `everlake_gold` VALUES
(10827, 100, 135, 242, 1120, 'Wowhead Forever Worth 701, Icy Veins coin 432');
DELETE g FROM `everlake_gold` g
WHERE NOT EXISTS (SELECT 1 FROM `creature_template_difficulty` d WHERE d.`Entry` = g.`entry` AND d.`DifficultyID` = 0
                  AND d.`GoldMin` = g.`old_min` AND d.`GoldMax` = g.`old_max`);
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `k2`, `k3`, `k4`, `file`, `note`)
SELECT 'creature_template_difficulty', g.`entry`, 96, 0, 0, @EVERLAKE_FILE,
       CONCAT('GoldMin/GoldMax ', g.`old_min`, '/', g.`old_max`, ' -> ', g.`gmin`, '/', g.`gmax`, ' (', g.`note`, ')') FROM `everlake_gold` g;
UPDATE `creature_template_difficulty` d JOIN `everlake_gold` g ON g.`entry` = d.`Entry`
SET d.`GoldMin` = g.`gmin`, d.`GoldMax` = g.`gmax` WHERE d.`DifficultyID` = 0;
DROP TEMPORARY TABLE `everlake_gold`;

COMMIT;


-- ===== Everlake 2026_11_29_97_world_everlake_creature_loot_items_on_live_2.sql =====
-- Creatures whose loot table lacks an item they drop often on live: second pass.
-- 2026_11_29_97_world_everlake_creature_loot_items_on_live_2.sql: written by hand, not tried in game (2026-11-29).
--
-- Rechecked after 2026_11_28_106 with the same rule: every spawned creature (9,708) against Wowhead Forever's drop tabs.
-- An item counts as missing when live drops it in at least 10% of 50 or more kills and the realm's table cannot give it,
-- directly or through its reference tables. That leaves 182 items on 128 creatures:
--   - 107 are leather (Light, Medium, Heavy, Thick, Rugged and the like): Wowhead counts it from skinning.
--   - 15 pass Icy Veins (30 or more kills, the item at no less than 40% of Wowhead's rate). Their Wowhead pages were
--     crawled after 2026_11_28_106 ran. 12 go in, on 4 creatures: the small pouches (Small Red Pouch 805, Small Blue
--     Pouch 828, Small Black Pouch 5571, Small Green Pouch 5572) on Hammerspine 1119, Nightscreech 276101 and
--     Thornstarter Igleg 276108, and Demonic Rune 12662 on Pimgib 14349. Hammerspine's Small Black Pouch drops in 6% of
--     kills, under the 10% bar, so it stays out.
--   - 4 fail Icy Veins, where it drops them in 0% to 3% of thousands of kills: Gatekeeper Kordurus's Linen Cloth,
--     Warlord Kolkanis's and Geolord Mottle's armor, and the Redridge Prisoner's Linen Cloth.
--   - Left out as in 2026_11_28_60 and 2026_11_28_106: Dope'rel 9040 (his loot comes from the Seven's chest) and
--     Sentinel's Lamellar Legguards 22753 on Alterac Valley's officers. Also left out: the rest, which Wowhead alone shows
--     from 50 to 99 kills (Cho'Rush the Observer, Kuroma, Kamuro, Ghostfang Alpha and others) or which are quest items.
-- Rows as the realm's own: GroupId 0, chance = drops / kills, stack sizes as Wowhead shows. A row goes in only while the
-- creature still uses that loot table, no other creature uses it, and the item is not in it yet. Every added row is
-- recorded in everlake_import_rows. Never edit this file once it is deployed: a later fix is a new file. Running it again
-- changes nothing.

DROP TEMPORARY TABLE IF EXISTS `IF`;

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
SET @EVERLAKE_FILE := '2026_11_29_97_world_everlake_creature_loot_items_on_live_2.sql';

START TRANSACTION;

DROP TEMPORARY TABLE IF EXISTS `everlake_li`;
DROP TEMPORARY TABLE IF EXISTS `everlake_li`;
CREATE TEMPORARY TABLE `everlake_li` (`creature` INT UNSIGNED NOT NULL, `loot` INT UNSIGNED NOT NULL, `item` INT UNSIGNED NOT NULL,
  `chance` FLOAT NOT NULL, `mn` TINYINT UNSIGNED NOT NULL, `mx` TINYINT UNSIGNED NOT NULL, `note` VARCHAR(120) NOT NULL,
  PRIMARY KEY (`creature`, `item`));
INSERT INTO `everlake_li` (`creature`, `loot`, `item`, `chance`, `mn`, `mx`, `note`) VALUES
(1119,1119,805,16.216,1,1,'Wowhead Forever 24/148, Icy Veins 11.4%'),
(1119,1119,828,13.514,1,1,'Wowhead Forever 20/148, Icy Veins 13.9%'),
(1119,1119,5572,12.838,1,1,'Wowhead Forever 19/148, Icy Veins 11.4%'),
(14349,14349,12662,22.642,1,1,'Wowhead Forever 12/53, Icy Veins 32.1%'),
(276101,276101,805,23.404,1,1,'Wowhead Forever 22/94, Icy Veins 21.1%'),
(276101,276101,828,20.213,1,1,'Wowhead Forever 19/94, Icy Veins 26.8%'),
(276101,276101,5571,19.149,1,1,'Wowhead Forever 18/94, Icy Veins 19.7%'),
(276101,276101,5572,15.957,1,1,'Wowhead Forever 15/94, Icy Veins 15.5%'),
(276108,276108,805,10.000,1,1,'Wowhead Forever 9/90, Icy Veins 15.3%'),
(276108,276108,828,24.444,1,1,'Wowhead Forever 22/90, Icy Veins 16.7%'),
(276108,276108,5571,20.000,1,1,'Wowhead Forever 18/90, Icy Veins 25%'),
(276108,276108,5572,18.889,1,1,'Wowhead Forever 17/90, Icy Veins 16.7%');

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


-- ===== Everlake 2026_11_29_97_world_everlake_tier05_rewards_and_warlock.sql =====
-- Tier 0.5 (Dungeon Set 2) quest chain matched to live: no doubled rewards, the Alliance warlock's "Anthion's Parting
-- Words", and Bodley's Unfortunate Fate given by live's Deliana and Mokvar.
-- 2026_11_29_97_world_everlake_tier05_rewards_and_warlock.sql: written by hand from the tracker's kept facts, not tried
-- in game (2026-11-29).
--
-- a) Doubled rewards. For the single-set classes (hunter, rogue, warlock) live's 841xx quests hand the armour pieces
--    over directly: EG Link's 71139 quest records give "items" and no "choices" for 84164, 84168, 84169, 84175, 84177,
--    84180, 84184, 84188, 84191, 84196, 84200, 84209 (Icy Veins' Forever records agree). The realm gives those pieces
--    AND a choice of the set box that holds the same pieces (227341, 227348, 227354, 227366, 227373, 227379, 227388,
--    227395, 227401; filled by 2026_11_23_16), so each turn-in paid out twice. The box choice goes, here and on the
--    three twins EG Link has no 71139 record for (84172, 84193, 84201: the other faction's copy of the same quest gives
--    items only). Classes with several sets (druid, paladin, priest, shaman, warrior) keep their box choices: EG Link
--    lists those boxes as choices. Mage quests never had a box.
-- b) 84185, the Alliance warlock's "Anthion's Parting Words" (Anthion Harmon 16016 -> Deliana 230319), was missing,
--    so Alliance warlocks could not upgrade their Dreadmist Sandals, Leggings and Mantle. From EG Link's 70959-71091
--    records and Icy Veins' Forever record (the same fields): objectives 451988-451990 (16704, 16699, 16701), rewards
--    226908, 226910, 226912, start item 22047, level 60 (min 58), zone Ironforge 1537, Alliance races, XP difficulty 7
--    with multiplier 2, next quest 8960; Wowhead Forever names 16016 as giver and 230319 as ender. Other columns are
--    copied from the Horde copy 84193 (INFERRED). Class (warlock) and chain (after The Challenge 9015) as 84193.
--    Request and reward texts are those of the Alliance rogue copy 84184 (Icy Veins' dialog record for 84184; none
--    exists for 84185, INFERRED).
-- c) Bodley's Unfortunate Fate 8960 (to Bodley) was given only by the old Deliana 16013, who stands nowhere on the
--    realm. Wowhead Forever, Icy Veins and QuestieDB all name live's Deliana 230319 and Mokvar 230317 as its givers.
-- d) Every live "Anthion's Parting Words" leads to 8960 (EG Link nextQuestId, both factions). The Horde copies 84187-
--    84194 and 97413 pointed at 9032 instead, so a Horde player who finished them could never take 8960 (it requires one
--    of the quests that name it as next). They now point at 8960. The old copies 8957 and 9016-9022 are left alone.
--
-- Rows change only while they still hold what this file expects. Every added row and every change is recorded in
-- everlake_import_rows. Never edit this file once it is deployed: a later fix is a new file. Running it again changes
-- nothing. Game text belongs to Blizzard Entertainment.

DROP TEMPORARY TABLE IF EXISTS `IF`;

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
SET @EVERLAKE_FILE := '2026_11_29_97_world_everlake_tier05_rewards_and_warlock.sql';

START TRANSACTION;

-- a) doubled rewards: drop the box choice where the quest already gives the box's pieces
DROP TEMPORARY TABLE IF EXISTS `everlake_t05_box`;
DROP TEMPORARY TABLE IF EXISTS `everlake_t05_box`;
CREATE TEMPORARY TABLE `everlake_t05_box` (`quest` INT UNSIGNED NOT NULL PRIMARY KEY, `box` INT UNSIGNED NOT NULL,
  `note` VARCHAR(60) NOT NULL);
INSERT INTO `everlake_t05_box` VALUES
(84164, 227341, 'EG Link 71139 items only'), (84172, 227341, 'twin 84164 items only'),
(84168, 227348, 'EG Link 71139 items only'), (84175, 227348, 'EG Link 71139 items only'),
(84169, 227354, 'EG Link 71139 items only'), (84177, 227354, 'EG Link 71139 items only'),
(84180, 227366, 'EG Link 71139 items only'), (84188, 227366, 'EG Link 71139 items only'),
(84184, 227373, 'EG Link 71139 items only'), (84191, 227373, 'EG Link 71139 items only'),
(84193, 227379, 'twin 84185 items only'),
(84196, 227388, 'EG Link 71139 items only'),
(84200, 227395, 'EG Link 71139 items only'),
(84201, 227401, 'twin 84209 items only'), (84209, 227401, 'EG Link 71139 items only');
DELETE b FROM `everlake_t05_box` b
WHERE NOT EXISTS (SELECT 1 FROM `quest_template` q WHERE q.`ID` = b.`quest` AND q.`RewardChoiceItemID1` = b.`box`
                  AND q.`RewardItem1` <> 0 AND q.`RewardChoiceItemID2` = 0);
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `k2`, `k3`, `k4`, `file`, `note`)
SELECT 'quest_template', b.`quest`, 97, 0, 0, @EVERLAKE_FILE,
       CONCAT('RewardChoiceItemID1 ', b.`box`, ' -> 0 (', b.`note`, ')') FROM `everlake_t05_box` b;
UPDATE `quest_template` q JOIN `everlake_t05_box` b ON b.`quest` = q.`ID`
SET q.`RewardChoiceItemID1` = 0, q.`RewardChoiceItemQuantity1` = 0, q.`RewardChoiceItemDisplayID1` = 0;
DROP TEMPORARY TABLE `everlake_t05_box`;

-- b) 84185 Anthion's Parting Words (Alliance warlock)
SET @NOTE := 'EG Link 70959-71091 + Icy Veins quest 84185; giver/ender Wowhead Forever';
SET @MISSING := (SELECT COUNT(*) = 0 FROM `quest_template` WHERE `ID` = 84185)
            AND (SELECT COUNT(*) = 1 FROM `quest_template` WHERE `ID` = 84193);

DROP TEMPORARY TABLE IF EXISTS `everlake_t05_quest`;
DROP TEMPORARY TABLE IF EXISTS `everlake_t05_quest`;
CREATE TEMPORARY TABLE `everlake_t05_quest` SELECT * FROM `quest_template` WHERE `ID` = 84193 AND @MISSING;
UPDATE `everlake_t05_quest` SET `ID` = 84185, `QuestSortID` = 1537, `RewardXPDifficulty` = 7, `RewardXPMultiplier` = 2,
  `StartItem` = 22047, `Flags` = 0, `RewardItem1` = 226908, `RewardAmount1` = 1, `RewardItem2` = 226910, `RewardAmount2` = 1,
  `RewardItem3` = 226912, `RewardAmount3` = 1, `RewardChoiceItemID1` = 0, `RewardChoiceItemQuantity1` = 0,
  `RewardChoiceItemDisplayID1` = 0, `AllowableRaces` = 6130900294268439629,
  `LogDescription` = 'Return to Deliana in Ironforge with a set of Dreadmist Sandals, Dreadmist Leggings and Dreadmist Mantle.',
  `QuestDescription` = 'Valthalak''s soul was stored in this amulet.  In our greed we foolishly split it into three parts, not knowing the curse that would await us.$B$BThe only way to stop Valthalak''s spell is to put the medallion back together.  Return to Deliana and tell her that Bodley is her only hope for finding the remaining pieces.  Speak to her about any rewards you''ve arranged for.$B$BI, for once, shall rest in peace.  I wish you the best of luck; you shall need every bit of it!',
  `VerifiedBuild` = 0;
INSERT INTO `quest_template` SELECT * FROM `everlake_t05_quest`;
DROP TEMPORARY TABLE `everlake_t05_quest`;
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `file`, `note`)
SELECT 'quest_template', 84185, @EVERLAKE_FILE, CONCAT(@NOTE, '; other columns INFERRED from 84193') FROM DUAL WHERE @MISSING;

INSERT INTO `quest_objectives` (`ID`, `QuestID`, `Type`, `Order`, `StorageIndex`, `ObjectID`, `Amount`, `Flags`, `Description`, `VerifiedBuild`)
SELECT 451988, 84185, 1, 0, 0, 16704, 1, 32, '', 0 FROM DUAL WHERE @MISSING AND NOT EXISTS (SELECT 1 FROM `quest_objectives` WHERE `ID` = 451988)
UNION ALL
SELECT 451989, 84185, 1, 1, 1, 16699, 1, 32, '', 0 FROM DUAL WHERE @MISSING AND NOT EXISTS (SELECT 1 FROM `quest_objectives` WHERE `ID` = 451989)
UNION ALL
SELECT 451990, 84185, 1, 2, 2, 16701, 1, 32, '', 0 FROM DUAL WHERE @MISSING AND NOT EXISTS (SELECT 1 FROM `quest_objectives` WHERE `ID` = 451990);
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `file`, `note`)
SELECT 'quest_objectives', o.`ID`, @EVERLAKE_FILE, @NOTE FROM `quest_objectives` o WHERE @MISSING AND o.`QuestID` = 84185;

INSERT INTO `quest_classic_level` (`ID`, `QuestLevel`, `MinLevel`, `MaxLevel`)
SELECT 84185, 60, 58, 0 FROM DUAL WHERE @MISSING AND NOT EXISTS (SELECT 1 FROM `quest_classic_level` WHERE `ID` = 84185);
INSERT INTO `quest_template_classic_level` (`ID`, `LevelType`, `QuestLevel`)
SELECT 84185, 2, 60 FROM DUAL WHERE @MISSING AND NOT EXISTS (SELECT 1 FROM `quest_template_classic_level` WHERE `ID` = 84185);
INSERT INTO `quest_template_addon` (`ID`, `AllowableClasses`, `PrevQuestID`, `NextQuestID`)
SELECT 84185, 256, 9015, 8960 FROM DUAL WHERE @MISSING AND NOT EXISTS (SELECT 1 FROM `quest_template_addon` WHERE `ID` = 84185);
INSERT INTO `quest_request_items` (`ID`, `CompletionText`, `VerifiedBuild`)
SELECT 84185, 'You''re back, $N.  You must tell me all about what you''ve found out.  But first let us arrange for your reward.', 0
FROM DUAL WHERE @MISSING AND NOT EXISTS (SELECT 1 FROM `quest_request_items` WHERE `ID` = 84185);
INSERT INTO `quest_offer_reward` (`ID`, `RewardText`, `VerifiedBuild`)
SELECT 84185, 'I can''t believe our lives are all but forfeit all because of a stupid medallion!  And you''re sure Anthion mentioned Bodley?$B$BWell, you''ve done your job so let''s get your reward out of the way.', 0
FROM DUAL WHERE @MISSING AND NOT EXISTS (SELECT 1 FROM `quest_offer_reward` WHERE `ID` = 84185);
INSERT INTO `creature_queststarter` (`id`, `quest`, `VerifiedBuild`)
SELECT 16016, 84185, 0 FROM DUAL WHERE @MISSING AND NOT EXISTS (SELECT 1 FROM `creature_queststarter` WHERE `id` = 16016 AND `quest` = 84185);
INSERT INTO `creature_questender` (`id`, `quest`, `VerifiedBuild`)
SELECT 230319, 84185, 0 FROM DUAL WHERE @MISSING AND NOT EXISTS (SELECT 1 FROM `creature_questender` WHERE `id` = 230319 AND `quest` = 84185);
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `k2`, `file`, `note`)
SELECT 'quest_classic_level', 84185, 0, @EVERLAKE_FILE, @NOTE FROM DUAL WHERE @MISSING
UNION ALL
SELECT 'quest_template_classic_level', 84185, 2, @EVERLAKE_FILE, @NOTE FROM DUAL WHERE @MISSING
UNION ALL
SELECT 'quest_template_addon', 84185, 0, @EVERLAKE_FILE, 'INFERRED: warlock class and chain of the Horde copy 84193; next 8960 EG Link' FROM DUAL WHERE @MISSING
UNION ALL
SELECT 'quest_request_items', 84185, 0, @EVERLAKE_FILE, 'INFERRED: Icy Veins dialog of the Alliance rogue copy 84184' FROM DUAL WHERE @MISSING
UNION ALL
SELECT 'quest_offer_reward', 84185, 0, @EVERLAKE_FILE, 'INFERRED: Icy Veins dialog of the Alliance rogue copy 84184' FROM DUAL WHERE @MISSING
UNION ALL
SELECT 'creature_queststarter', 16016, 84185, @EVERLAKE_FILE, 'Wowhead Forever giver' FROM DUAL WHERE @MISSING
UNION ALL
SELECT 'creature_questender', 230319, 84185, @EVERLAKE_FILE, 'Wowhead Forever ender' FROM DUAL WHERE @MISSING;

-- c) Bodley's Unfortunate Fate from live's Deliana and Mokvar
SET @NEW_DELIANA := (SELECT COUNT(*) = 0 FROM `creature_queststarter` WHERE `id` = 230319 AND `quest` = 8960)
                AND (SELECT COUNT(*) = 1 FROM `quest_template` WHERE `ID` = 8960);
SET @NEW_MOKVAR := (SELECT COUNT(*) = 0 FROM `creature_queststarter` WHERE `id` = 230317 AND `quest` = 8960)
               AND (SELECT COUNT(*) = 1 FROM `quest_template` WHERE `ID` = 8960);
INSERT INTO `creature_queststarter` (`id`, `quest`, `VerifiedBuild`)
SELECT 230319, 8960, 0 FROM DUAL WHERE @NEW_DELIANA
UNION ALL
SELECT 230317, 8960, 0 FROM DUAL WHERE @NEW_MOKVAR;
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `k2`, `file`, `note`)
SELECT 'creature_queststarter', 230319, 8960, @EVERLAKE_FILE, 'Wowhead Forever + Icy Veins + QuestieDB giver' FROM DUAL WHERE @NEW_DELIANA
UNION ALL
SELECT 'creature_queststarter', 230317, 8960, @EVERLAKE_FILE, 'Wowhead Forever + Icy Veins + QuestieDB giver' FROM DUAL WHERE @NEW_MOKVAR;

-- d) Horde Anthion's Parting Words lead to 8960, as live's do
DROP TEMPORARY TABLE IF EXISTS `everlake_t05_next`;
DROP TEMPORARY TABLE IF EXISTS `everlake_t05_next`;
CREATE TEMPORARY TABLE `everlake_t05_next` (`quest` INT UNSIGNED NOT NULL PRIMARY KEY);
INSERT INTO `everlake_t05_next` VALUES (84187), (84188), (84189), (84190), (84191), (84192), (84193), (84194), (97413);
DELETE n FROM `everlake_t05_next` n
WHERE NOT EXISTS (SELECT 1 FROM `quest_template_addon` a WHERE a.`ID` = n.`quest` AND a.`NextQuestID` = 9032);
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `k2`, `k3`, `k4`, `file`, `note`)
SELECT 'quest_template_addon', n.`quest`, 97, 0, 0, @EVERLAKE_FILE, 'NextQuestID 9032 -> 8960 (EG Link nextQuestId)'
FROM `everlake_t05_next` n;
UPDATE `quest_template_addon` a JOIN `everlake_t05_next` n ON n.`quest` = a.`ID` SET a.`NextQuestID` = 8960;
DROP TEMPORARY TABLE `everlake_t05_next`;

COMMIT;


-- ===== Everlake 2026_11_29_98_world_everlake_missing_skinning_tables_3.sql =====
-- Skinnable creatures on live that still have no skinning table on the realm: third pass.
-- 2026_11_29_98_world_everlake_missing_skinning_tables_3.sql: written by hand, not tried in game (2026-11-29).
--
-- Rechecked after 2026_11_28_107 and 2026_11_28_111. Against Wowhead Forever's skinning tabs (925 spawned creatures have
-- one) nothing is missing: no table lacks an item live gives in 10% of 50 or more skins, and the only creatures with a
-- tab and no table are Kuroma 269275 and Kamuro 269276 (15 and 17 skins, left out as before).
-- Three spawned beasts have no skinning tab on Wowhead, but both sources show live skins them:
--   Bloodhound Runt 263470 (20 spawns; Wowhead's drop tab counts 4,725 hides and leathers in 17,331 kills),
--   Slavering Hound 255267 (3; 1,126 in 2,385) and Riding Wolf 262065 (3; 664 in 1,628). Icy Veins records the same
--   items from its skinning spells, in shares within a few points of Wowhead's.
-- Tables as 2026_11_28_111: one group (GroupId 1), one item per skin, each item's share of the hides and leathers on
-- Wowhead's drop tab, stack sizes as Wowhead shows. Table id = the creature id.
-- Only while SkinLootID is still 0, the id has no skinning rows, and every other creature pointing at it is unspawned.
-- Every added row is recorded in everlake_import_rows. Never edit this file once it is deployed: a later fix is a new
-- file. Running it again changes nothing.

DROP TEMPORARY TABLE IF EXISTS `IF`;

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
SET @EVERLAKE_FILE := '2026_11_29_98_world_everlake_missing_skinning_tables_3.sql';

START TRANSACTION;

DROP TEMPORARY TABLE IF EXISTS `everlake_skin`;
DROP TEMPORARY TABLE IF EXISTS `everlake_skin`;
CREATE TEMPORARY TABLE `everlake_skin` (`entry` INT UNSIGNED NOT NULL, `item` INT UNSIGNED NOT NULL, `chance` FLOAT NOT NULL,
  `grp` TINYINT UNSIGNED NOT NULL, `mn` TINYINT UNSIGNED NOT NULL, `mx` TINYINT UNSIGNED NOT NULL, `note` VARCHAR(80) NOT NULL,
  PRIMARY KEY (`entry`, `item`));
INSERT INTO `everlake_skin` (`entry`, `item`, `chance`, `grp`, `mn`, `mx`, `note`) VALUES
(263470,2318,63.238,1,1,2,'Wowhead Forever drops 2988 of 4725 leather, Icy Veins 61.9%'),
(263470,2319,25.143,1,1,2,'Wowhead Forever drops 1188 of 4725 leather, Icy Veins 25.3%'),
(263470,783,7.513,1,1,1,'Wowhead Forever drops 355 of 4725 leather, Icy Veins 7.1%'),
(263470,4232,2.857,1,1,1,'Wowhead Forever drops 135 of 4725 leather, Icy Veins 3.3%'),
(263470,249427,1.249,1,2,3,'Wowhead Forever drops 59 of 4725 leather, Icy Veins 1.2%'),
(255267,4304,76.11,1,1,1,'Wowhead Forever drops 857 of 1126 leather, Icy Veins 67.9%'),
(255267,8170,18.384,1,1,1,'Wowhead Forever drops 207 of 1126 leather, Icy Veins 25.6%'),
(255267,8169,2.842,1,1,1,'Wowhead Forever drops 32 of 1126 leather, Icy Veins 3.8%'),
(255267,249428,2.664,1,2,3,'Wowhead Forever drops 30 of 1126 leather, Icy Veins 2.6%'),
(262065,4304,46.988,1,1,1,'Wowhead Forever drops 312 of 664 leather, Icy Veins 56.4%'),
(262065,4234,38.554,1,1,1,'Wowhead Forever drops 256 of 664 leather, Icy Veins 25.5%'),
(262065,4235,4.819,1,1,1,'Wowhead Forever drops 32 of 664 leather, Icy Veins 7.3%'),
(262065,8169,4.367,1,1,1,'Wowhead Forever drops 29 of 664 leather, Icy Veins 3.6%'),
(262065,8368,2.861,1,1,1,'Wowhead Forever drops 19 of 664 leather, Icy Veins 3.6%'),
(262065,249428,2.41,1,2,3,'Wowhead Forever drops 16 of 664 leather, Icy Veins 3.6%');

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
SELECT 'creature_template_difficulty', o.`entry`, 98, 0, 0, @EVERLAKE_FILE, 'SkinLootID 0 -> its new skinning table (Wowhead Forever leather, Icy Veins skins)' FROM `everlake_skin_ok` o;
UPDATE `creature_template_difficulty` d JOIN `everlake_skin_ok` o ON o.`entry` = d.`Entry` SET d.`SkinLootID` = d.`Entry` WHERE d.`DifficultyID` = 0;
DROP TEMPORARY TABLE `everlake_skin_ok`;
DROP TEMPORARY TABLE `everlake_skin`;

COMMIT;


-- ===== Everlake 2026_11_29_99_world_everlake_pickpocket_on_live_2.sql =====
-- Creatures that live rogues pick from but the realm gives nothing, or not the item: second pass.
-- 2026_11_29_99_world_everlake_pickpocket_on_live_2.sql: written by hand, not tried in game (2026-11-29).
--
-- Rechecked after 2026_11_28_95 and 2026_11_28_112 with their rules, against Wowhead Forever's pickpocketing tabs
-- (1,931 spawned creatures have one; Icy Veins records no pickpocketing).
--   a) No pickpocket table, 10 or more recorded picks: 29 creatures. Most had no tab when 2026_11_28_95 was written
--      (Timberling 2022 alone 142 picks). Mature Paletusk 255851 and Young Paletusk 258331 were in it, but
--      2026_11_23_08 had already put a Worn Junkbox row under their ids without pointing them at it, and 2026_11_28_95
--      only fills empty tables. Here those two adopt that table and get the rest of their rows.
--      18 of the 29 get a table: Timberling, Fleshflay Ravener, Blackthorne Adept and Cultist, both Paletusks, Wormwing
--      Harpy, Forgotten Soldier, Archmage Ataeric, Admiral Lamora, Mosshide Alpha, Magram Marauder, Hurley, Executioner
--      Morg, Foreman Thistlenettle, Burning Blade Invoker, Outcast Scout and Legashi Soulstealer. The other 11 have only
--      items seen once, or rows from under 10 picks.
--   b) A pickpocket table that lacks an item live gives in at least 10% of 50 or more picks: 9 items on 5 creatures, all
--      added. Grand Crusader Dathrohan 10812 (Hickory Pipe, Heavy Junkbox, Deep Fried Plantains, Alterac Swiss,
--      Homemade Cherry Pie), Vile Fin Tidecaller 1958 (Piece of Coral), Kegan Darkmar 2414 (Rag Doll), Syndicate
--      Smuggler 267065 (Empty Hip Flask) and Dragonmaw Soulbinder 271348 (Lucky Charm).
-- Wowhead files Heavy Junkbox 16885 under quest items on some pages; it is not one (item class 15), so it goes in.
-- Rows as the realm's other pickpocket tables: GroupId 0, chance = picks with the item / picks, stack sizes as Wowhead
-- shows; items seen once left out. Table id = the creature id. A creature's rows go in only while its PickPocketLootID
-- is 0 or its own id and no other creature points at that id; each row only while the item is not in it yet.
-- Every added row is recorded in everlake_import_rows. Never edit this file once it is deployed: a later fix is a new
-- file. Running it again changes nothing.

DROP TEMPORARY TABLE IF EXISTS `IF`;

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
SET @EVERLAKE_FILE := '2026_11_29_99_world_everlake_pickpocket_on_live_2.sql';

START TRANSACTION;

DROP TEMPORARY TABLE IF EXISTS `everlake_pp`;
DROP TEMPORARY TABLE IF EXISTS `everlake_pp`;
CREATE TEMPORARY TABLE `everlake_pp` (`entry` INT UNSIGNED NOT NULL, `item` INT UNSIGNED NOT NULL, `chance` FLOAT NOT NULL,
  `mn` TINYINT UNSIGNED NOT NULL, `mx` TINYINT UNSIGNED NOT NULL, `note` VARCHAR(120) NOT NULL, PRIMARY KEY (`entry`, `item`));
INSERT INTO `everlake_pp` VALUES
(2022,785,1.408,1,1,'Wowhead Forever 2/142'),
(2022,2447,2.113,1,1,'Wowhead Forever 3/142'),
(249228,3419,9.259,1,1,'Wowhead Forever 10/108'),
(249228,3928,4.630,1,1,'Wowhead Forever 5/108'),
(249228,8948,9.259,1,1,'Wowhead Forever 10/108'),
(249228,16885,6.481,1,1,'Wowhead Forever 7/108'),
(264570,3928,3.571,1,1,'Wowhead Forever 3/84'),
(264570,5432,17.857,1,1,'Wowhead Forever 15/84'),
(264570,8950,2.381,1,1,'Wowhead Forever 2/84'),
(264570,8953,3.571,1,1,'Wowhead Forever 3/84'),
(264570,16885,5.952,1,1,'Wowhead Forever 5/84'),
(255851,3771,5.714,1,1,'Wowhead Forever 4/70'),
(255851,5429,12.857,1,1,'Wowhead Forever 9/70'),
(255851,16883,15.714,1,1,'Wowhead Forever 11/70'),
(249551,3928,3.571,1,1,'Wowhead Forever 2/56'),
(249551,5432,10.714,1,1,'Wowhead Forever 6/56'),
(249551,16885,5.357,1,1,'Wowhead Forever 3/56'),
(249220,5430,5.128,1,1,'Wowhead Forever 2/39'),
(249220,16885,5.128,1,1,'Wowhead Forever 2/39'),
(249247,3419,9.375,1,1,'Wowhead Forever 3/32'),
(249247,8948,15.625,1,1,'Wowhead Forever 5/32'),
(249247,16885,9.375,1,1,'Wowhead Forever 3/32'),
(258331,3771,6.667,1,1,'Wowhead Forever 2/30'),
(258331,5429,10.000,1,1,'Wowhead Forever 3/30'),
(258331,16883,10.000,1,1,'Wowhead Forever 3/30'),
(2120,16882,7.407,1,1,'Wowhead Forever 2/27'),
(257861,4601,9.524,1,1,'Wowhead Forever 2/21'),
(257861,5432,9.524,1,1,'Wowhead Forever 2/21'),
(1014,929,10.000,1,1,'Wowhead Forever 2/20'),
(1014,3770,15.000,1,1,'Wowhead Forever 3/20'),
(1014,16882,25.000,1,1,'Wowhead Forever 5/20'),
(262838,3771,12.500,1,1,'Wowhead Forever 2/16'),
(262838,16883,18.750,1,1,'Wowhead Forever 3/16'),
(258963,5432,26.667,1,1,'Wowhead Forever 4/15'),
(256891,5428,15.385,1,1,'Wowhead Forever 2/13'),
(626,4605,16.667,1,1,'Wowhead Forever 2/12'),
(626,5370,25.000,1,1,'Wowhead Forever 3/12'),
(4705,4544,25.000,1,1,'Wowhead Forever 3/12'),
(4705,16883,25.000,1,1,'Wowhead Forever 3/12'),
(254283,3771,16.667,1,1,'Wowhead Forever 2/12'),
(254283,5429,16.667,1,1,'Wowhead Forever 2/12'),
(236867,5430,20.000,1,1,'Wowhead Forever 2/10'),
(1958,5371,12.000,1,1,'Wowhead Forever 6/50'),
(2414,5433,17.647,1,1,'Wowhead Forever 9/51'),
(10812,5432,39.560,1,1,'Wowhead Forever 36/91'),
(10812,16885,23.077,1,1,'Wowhead Forever 21/91'),
(10812,8953,16.484,1,1,'Wowhead Forever 15/91'),
(10812,8932,13.187,1,1,'Wowhead Forever 12/91'),
(10812,8950,12.088,1,1,'Wowhead Forever 11/91'),
(267065,5431,14.474,1,1,'Wowhead Forever 11/76'),
(271348,5373,11.905,1,1,'Wowhead Forever 15/126');

-- creatures whose PickPocketLootID is 0 or their own id, with no other creature pointing at that id
DROP TEMPORARY TABLE IF EXISTS `everlake_pp_ok`;
DROP TEMPORARY TABLE IF EXISTS `everlake_pp_ok`;
CREATE TEMPORARY TABLE `everlake_pp_ok` (`entry` INT UNSIGNED NOT NULL PRIMARY KEY, `setid` TINYINT NOT NULL);
INSERT INTO `everlake_pp_ok` (`entry`, `setid`)
SELECT d.`Entry`, IF(d.`PickPocketLootID` = 0, 1, 0) FROM `creature_template_difficulty` d
WHERE d.`DifficultyID` = 0 AND d.`PickPocketLootID` IN (0, d.`Entry`)
  AND d.`Entry` IN (SELECT DISTINCT p.`entry` FROM `everlake_pp` p)
  AND NOT EXISTS (SELECT 1 FROM `creature_template_difficulty` d2 WHERE d2.`PickPocketLootID` = d.`Entry` AND d2.`Entry` <> d.`Entry`);
-- each item only while the table lacks it
DELETE p FROM `everlake_pp` p
WHERE NOT EXISTS (SELECT 1 FROM `everlake_pp_ok` o WHERE o.`entry` = p.`entry`)
   OR EXISTS (SELECT 1 FROM `pickpocketing_loot_template` l WHERE l.`Entry` = p.`entry` AND l.`ItemType` = 0 AND l.`Item` = p.`item`);

INSERT INTO `pickpocketing_loot_template` (`Entry`, `ItemType`, `Item`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`)
SELECT p.`entry`, 0, p.`item`, p.`chance`, 0, 1, 0, p.`mn`, p.`mx`, LEFT(p.`note`, 100) FROM `everlake_pp` p;
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `k2`, `k3`, `k4`, `file`, `note`)
SELECT 'pickpocketing_loot_template', p.`entry`, 0, p.`item`, 0, @EVERLAKE_FILE, p.`note` FROM `everlake_pp` p;
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `k2`, `k3`, `k4`, `file`, `note`)
SELECT 'creature_template_difficulty', o.`entry`, 99, 0, 0, @EVERLAKE_FILE, 'PickPocketLootID 0 -> its own table (Wowhead Forever picks)'
FROM `everlake_pp_ok` o WHERE o.`setid` = 1 AND EXISTS (SELECT 1 FROM `pickpocketing_loot_template` l WHERE l.`Entry` = o.`entry`);
UPDATE `creature_template_difficulty` d JOIN `everlake_pp_ok` o ON o.`entry` = d.`Entry`
SET d.`PickPocketLootID` = d.`Entry`
WHERE d.`DifficultyID` = 0 AND o.`setid` = 1 AND EXISTS (SELECT 1 FROM `pickpocketing_loot_template` l WHERE l.`Entry` = o.`entry`);
DROP TEMPORARY TABLE `everlake_pp_ok`;
DROP TEMPORARY TABLE `everlake_pp`;

COMMIT;


-- ===== Everlake 2026_11_29_100_world_everlake_liv_bradford_vendor.sql =====
-- Liv Bradford, the Stormwind bartender, sells nothing on the realm but sells drinks on live.
-- 2026_11_29_100_world_everlake_liv_bradford_vendor.sql: written by hand, not tried in game (2026-11-29).
--
-- Third pass on vendor items after 2026_11_28_96 and 2026_11_28_114: every spawned NPC with a Wowhead Forever "sells" tab
-- (18,031 items) against its npc_vendor rows on the PTR. 143 items are missing.
--   88 are at vendors, and all are what 2026_11_28_96 and 2026_11_28_114 left out: Season of Discovery runes and goods,
--   the Love is in the Air tokens (now at Nicholas Atwood and Innkeeper Karakul as well), Lokhtos Darkbargainer's and
--   Jang's goods with no cost to copy.
--   55 are at NPCs without the vendor flag. Most are quest givers whose rewards Wowhead lists as wares, or the hostile
--   Moonrage Tailor and Leatherworker. "Dapper" Danik Blackshaft 32333 is an Arena Battlemaster; arenas stay out.
--   Liv Bradford 203475 (Bartender) is a plain vendor on live: Icy Veins records her vendor service and the same 6 wares
--   as Wowhead, all for gold (Refreshing Spring Water, Ice Cold Milk, Melon Juice, Sweet Nectar, Moonberry Juice, Morning
--   Glory Dew). On the realm she has only the gossip flag and no gossip menu, so she does nothing.
-- Here she gets the vendor flag in place of the empty gossip flag (her live greeting has no broadcast text in the client
-- data, so she opens her wares directly) and her 6 wares, unlimited, slots 0 to 5.
-- Only while her npcflag is still 1 and she sells nothing. Every change is recorded in everlake_import_rows. Never edit
-- this file once it is deployed: a later fix is a new file. Running it again changes nothing.

DROP TEMPORARY TABLE IF EXISTS `IF`;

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
SET @EVERLAKE_FILE := '2026_11_29_100_world_everlake_liv_bradford_vendor.sql';

START TRANSACTION;

SET @LIV_NEW := (SELECT IF(EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 203475 AND `npcflag` = 1)
                   AND NOT EXISTS (SELECT 1 FROM `npc_vendor` WHERE `entry` = 203475), 1, 0));
DROP TEMPORARY TABLE IF EXISTS `everlake_liv`;
DROP TEMPORARY TABLE IF EXISTS `everlake_liv`;
CREATE TEMPORARY TABLE `everlake_liv` (`slot` SMALLINT NOT NULL, `item` INT UNSIGNED NOT NULL PRIMARY KEY);
INSERT INTO `everlake_liv` VALUES (0,159),(1,1179),(2,1205),(3,1708),(4,1645),(5,8766);
INSERT INTO `npc_vendor` (`entry`, `slot`, `item`, `maxcount`, `incrtime`, `ExtendedCost`, `type`, `BonusListIDs`, `PlayerConditionID`, `IgnoreFiltering`, `VerifiedBuild`)
SELECT 203475, l.`slot`, l.`item`, 0, 0, 0, 1, '', 0, 0, 0 FROM `everlake_liv` l WHERE @LIV_NEW = 1;
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `k2`, `k3`, `k4`, `file`, `note`)
SELECT 'npc_vendor', 203475, l.`item`, 0, 1, @EVERLAKE_FILE, 'Wowhead Forever sells and Icy Veins sells: for gold'
FROM `everlake_liv` l WHERE @LIV_NEW = 1;
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `k2`, `k3`, `k4`, `file`, `note`)
SELECT 'creature_template', 203475, 0, 0, 100, @EVERLAKE_FILE, 'npcflag 1 -> 128 (vendor; Icy Veins vendor service)' FROM DUAL WHERE @LIV_NEW = 1;
UPDATE `creature_template` SET `npcflag` = 128 WHERE `entry` = 203475 AND `npcflag` = 1 AND @LIV_NEW = 1;
DROP TEMPORARY TABLE `everlake_liv`;

COMMIT;


-- ===== Everlake 2026_11_29_101_world_everlake_gossip_text_on_live_2.sql =====
-- Gossip NPCs that open an empty window on the realm but greet the player on live: second pass.
-- 2026_11_29_101_world_everlake_gossip_text_on_live_2.sql: written by hand, not tried in game (2026-11-29).
--
-- Rechecked after 2026_11_28_115 with its rule: every spawned creature with the gossip flag and no menu (146), against
-- Icy Veins' recorded live gossip. 84 have a greeting there, and 82 of those have no C++ script or SmartAI gossip event
-- to answer instead. A greeting needs a BroadcastText id the server knows (the hotfix table) that matches it exactly.
-- 5 NPCs' own greeting now matches exactly one such id:
--   Emissary Jacques 247264, and four of Forever's mount showcases: Swift Mistsaber 276731, Swift Olive Raptor 276800,
--   Swift Timber Wolf 276832 and Swift Brown Wolf 276833 (as 2026_11_28_115's Swift Gray Wolf and Mechanostriders).
-- Left out: lines shared by many NPCs (the Kirin Tor Guard's "What are you looking for?", the Contemplative Bandit's
-- "What do you want?"), lines that are answers or refusals rather than greetings (Thedda, the White Riding Kodo, the
-- Swift Frostsaber's and Swift Orange Raptor's riding trainer lines, which Icy Veins records from other NPCs), Alba
-- Fairmoon's inn line (one of 7 she has, not her greeting), the Iron Kingsguard (a whole directions tree), and the rest,
-- whose greetings still have no id in the hotfix table.
-- Each gets a menu of its own (2998118-2998122) with one new npc_text (same id as its menu). Only while the creature has no
-- menu and the ids are free. Every added row is recorded in everlake_import_rows. Never edit this file once it is
-- deployed: a later fix is a new file. Running it again changes nothing.

DROP TEMPORARY TABLE IF EXISTS `IF`;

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
SET @EVERLAKE_FILE := '2026_11_29_101_world_everlake_gossip_text_on_live_2.sql';

START TRANSACTION;

-- creature, its new menu, the menu's text, and the BroadcastText of a new text (0 = the realm's text is used)
DROP TEMPORARY TABLE IF EXISTS `everlake_gt`;
DROP TEMPORARY TABLE IF EXISTS `everlake_gt`;
CREATE TEMPORARY TABLE `everlake_gt` (`creature` INT UNSIGNED NOT NULL PRIMARY KEY, `menu` INT UNSIGNED NOT NULL,
  `text` INT UNSIGNED NOT NULL, `bt` INT UNSIGNED NOT NULL);
INSERT INTO `everlake_gt` (`creature`, `menu`, `text`, `bt`) VALUES
(247264, 2998118, 2998118, 299683), -- Emissary Jacques
(276731, 2998119, 2998119, 327777), -- Swift Mistsaber
(276800, 2998120, 2998120, 327796), -- Swift Olive Raptor
(276832, 2998121, 2998121, 327806), -- Swift Timber Wolf
(276833, 2998122, 2998122, 327804); -- Swift Brown Wolf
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


-- ===== Everlake 2026_11_29_102_world_everlake_mob_lines_on_live_3.sql =====
-- Creatures that speak a line on live but say nothing on the realm, third pass.
-- 2026_11_29_102_world_everlake_mob_lines_on_live_3.sql: written by hand, not tried in game (2026-11-29).
--
-- Rechecked after 2026_11_28_104 and 2026_11_28_116 against Wowhead Forever's Quotes, many of whose pages the tracker
-- re-crawled after those files: 356 spawned creatures with live quotes have no creature_text. 171 of their lines are said
-- by other creatures on the realm too, whose SmartAI says when. Here, the 28 whose lines the realm says on aggro, with
-- no C++ script and no Talk of their own:
--   Defias Cutpurse, Redridge Thrasher, Rot Hide Mystic and the Palemane Tanner, Skinner and Poacher ("Grrrr... fresh
--   meat!"), Rockjaw Bonesnapper, First Mate Snellig, Tunnel Rat Forager, seven Scarlet Crusade mobs (Mage, Hunter,
--   Knight, Invoker, Cavalier, Judge, Interrogator: "The Scarlet Crusade shall smite the wicked..."), the ogres Muckrake,
--   Boulderfist Lord, Kovork, Dustbelcher Wyrmhunter, Or'Kalar and Boss Tho'grun ("I'll crush you!"), and Zul'Gurub's
--   Hakkari Blood Priest, Hakkari Priest, Mad Servant and Gurubashi Axe Thrower, Headhunter and Blood Drinker.
-- Left out, as before: lines the realm says only from scripts or events (the Scourge invasion criers, the Deathguards'
-- "I will double up my efforts.", the Stormwind children, Greatfather Winter's Helper, Lady Dena Kennedy, Ahab
-- Wheathoof, Pexmit, Novice Warrior, the Scarlet Cavalier's Fordring lines), Bruegal Ironknuckle (one of his 8 lines has
-- a counterpart, said by one scripted creature), creatures with a C++ script (Marshal Windsor, Ras Frostwhisper, Gordok
-- Brute, Highlord Mograine, Saurfang, the Gurubashi Bat Rider, the Alterac warmasters), and the lines with no realm
-- counterpart.
-- As 2026_11_28_104: each line copies the realm's other creature_text row for it (text, type, broadcast text, sound,
-- emote) with Language 0; a creature's lines share group 0. The Talk copies the trigger the realm's speakers of that
-- creature's lines use most (event, chance, flags, timers, target).
-- Rows only go in while the creature has no creature_text rows, no ScriptName, an AIName of '' or SmartAI and no Talk in
-- its SmartAI; the new row takes the creature's next free SmartAI id. Every added row is recorded in
-- everlake_import_rows. Never edit this file once it is deployed: a later fix is a new file. Running it again changes
-- nothing.

DROP TEMPORARY TABLE IF EXISTS `IF`;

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
SET @EVERLAKE_FILE := '2026_11_29_102_world_everlake_mob_lines_on_live_3.sql';

START TRANSACTION;

DROP TEMPORARY TABLE IF EXISTS `everlake_say`;
DROP TEMPORARY TABLE IF EXISTS `everlake_say`;
CREATE TEMPORARY TABLE `everlake_say` (`entry` INT UNSIGNED NOT NULL, `grp` TINYINT UNSIGNED NOT NULL, `idx` TINYINT UNSIGNED NOT NULL,
  `txt` TEXT NOT NULL, `type` TINYINT UNSIGNED NOT NULL, `lang` TINYINT UNSIGNED NOT NULL, `prob` FLOAT NOT NULL, `emote` INT UNSIGNED NOT NULL,
  `dur` INT UNSIGNED NOT NULL, `sound` INT UNSIGNED NOT NULL, `bt` INT NOT NULL, `range` TINYINT UNSIGNED NOT NULL, PRIMARY KEY (`entry`, `grp`, `idx`));
INSERT INTO `everlake_say` VALUES
(94, 0, 0, 'Ah, a chance to use this freshly sharpened blade.', 12, 0, 0, 0, 0, 0, 1865, 0),
(94, 0, 1, 'The Brotherhood will not tolerate your actions.', 12, 0, 0, 0, 0, 0, 1866, 0),
(712, 0, 0, 'Grrrr... fresh meat!', 12, 0, 0, 0, 0, 0, 1870, 0),
(712, 0, 1, 'More bones to gnaw on...', 12, 0, 0, 0, 0, 0, 1871, 0),
(1117, 0, 0, 'Crush!', 12, 0, 0, 0, 0, 0, 1913, 0),
(1117, 0, 1, 'Destroy!', 12, 0, 0, 0, 0, 0, 1915, 0),
(1117, 0, 2, 'Kill!', 12, 0, 0, 0, 0, 0, 1914, 0),
(1159, 0, 0, 'Brains...', 12, 0, 0, 0, 0, 0, 1940, 0),
(1176, 0, 0, 'Yip! Me kill!', 12, 0, 0, 0, 0, 0, 1920, 0),
(1773, 0, 0, 'Grrrr... fresh meat!', 12, 0, 0, 0, 0, 0, 1870, 0),
(1773, 0, 1, 'More bones to gnaw on...', 12, 0, 0, 0, 0, 0, 1871, 0),
(1826, 0, 0, 'The Scarlet Crusade shall smite the wicked and drive evil from these lands!', 12, 0, 0, 0, 0, 0, 2628, 0),
(1831, 0, 0, 'The Scarlet Crusade shall smite the wicked and drive evil from these lands!', 12, 0, 0, 0, 0, 0, 2628, 0),
(1833, 0, 0, 'The Scarlet Crusade shall smite the wicked and drive evil from these lands!', 12, 0, 0, 0, 0, 0, 2628, 0),
(1835, 0, 0, 'The Scarlet Crusade shall smite the wicked and drive evil from these lands!', 12, 0, 0, 0, 0, 0, 2628, 0),
(1836, 0, 0, 'The Scarlet Crusade shall smite the wicked and drive evil from these lands!', 12, 0, 0, 0, 0, 0, 2628, 0),
(1837, 0, 0, 'The Scarlet Crusade shall smite the wicked and drive evil from these lands!', 12, 0, 0, 0, 0, 0, 2628, 0),
(1838, 0, 0, 'The Scarlet Crusade shall smite the wicked and drive evil from these lands!', 12, 0, 0, 0, 0, 0, 2628, 0),
(2421, 0, 0, 'I''ll crush you!', 12, 0, 0, 0, 0, 0, 1925, 0),
(2421, 0, 1, 'Me smash! You die!', 12, 0, 0, 0, 0, 0, 1926, 0),
(2571, 0, 0, 'I''ll crush you!', 12, 0, 0, 0, 0, 0, 1925, 0),
(2571, 0, 1, 'Me smash! You die!', 12, 0, 0, 0, 0, 0, 1926, 0),
(2603, 0, 0, 'I''ll crush you!', 12, 0, 0, 0, 0, 0, 1925, 0),
(2716, 0, 0, 'I''ll crush you!', 12, 0, 0, 0, 0, 0, 1925, 0),
(2716, 0, 1, 'Me smash! You die!', 12, 0, 0, 0, 0, 0, 1926, 0),
(2773, 0, 0, 'I''ll crush you!', 12, 0, 0, 0, 0, 0, 1925, 0),
(2773, 0, 1, 'Me smash! You die!', 12, 0, 0, 0, 0, 0, 1926, 0),
(2944, 0, 0, 'I''ll crush you!', 12, 0, 0, 0, 0, 0, 1925, 0),
(2944, 0, 1, 'Me smash! You die!', 12, 0, 0, 0, 0, 0, 1926, 0),
(2949, 0, 0, 'Grrrr... fresh meat!', 12, 0, 0, 0, 0, 0, 1870, 0),
(2949, 0, 1, 'More bones to gnaw on...', 12, 0, 0, 0, 0, 0, 1871, 0),
(2950, 0, 0, 'Grrrr... fresh meat!', 12, 0, 0, 0, 0, 0, 1870, 0),
(2950, 0, 1, 'More bones to gnaw on...', 12, 0, 0, 0, 0, 0, 1871, 0),
(2951, 0, 0, 'Grrrr... fresh meat!', 12, 0, 0, 0, 0, 0, 1870, 0),
(2951, 0, 1, 'More bones to gnaw on...', 12, 0, 0, 0, 0, 0, 1871, 0),
(11340, 0, 0, 'Feel da big bad voodoo!', 12, 0, 0, 0, 0, 0, 10438, 0),
(11340, 0, 1, 'I gonna make you into mojo!', 12, 0, 0, 0, 0, 0, 10435, 0),
(11340, 0, 2, 'Troll mojo da strongest mojo!', 12, 0, 0, 0, 0, 0, 10437, 0),
(11340, 0, 3, 'Your skull gonna decorate our ritual altars!', 12, 0, 0, 0, 0, 0, 10436, 0),
(11350, 0, 0, 'I gonna make you into mojo!', 12, 0, 0, 0, 0, 0, 10435, 0),
(11350, 0, 1, 'Killing you be easy.', 12, 0, 0, 0, 0, 0, 1909, 0),
(11350, 0, 2, 'My weapon be thirsty!', 12, 0, 0, 0, 0, 0, 1908, 0),
(11350, 0, 3, 'You be dead soon!', 12, 0, 0, 0, 0, 0, 10434, 0),
(11351, 0, 0, 'I gonna make you into mojo!', 12, 0, 0, 0, 0, 0, 10435, 0),
(11351, 0, 1, 'Killing you be easy.', 12, 0, 0, 0, 0, 0, 1909, 0),
(11351, 0, 2, 'My weapon be thirsty!', 12, 0, 0, 0, 0, 0, 1908, 0),
(11351, 0, 3, 'You be dead soon!', 12, 0, 0, 0, 0, 0, 10434, 0),
(11353, 0, 0, 'I gonna make you into mojo!', 12, 0, 0, 0, 0, 0, 10435, 0),
(11353, 0, 1, 'Killing you be easy.', 12, 0, 0, 0, 0, 0, 1909, 0),
(11353, 0, 2, 'My weapon be thirsty!', 12, 0, 0, 0, 0, 0, 1908, 0),
(11353, 0, 3, 'You be dead soon!', 12, 0, 0, 0, 0, 0, 10434, 0),
(11830, 0, 0, 'Feel da big bad voodoo!', 12, 0, 0, 0, 0, 0, 10438, 0),
(11830, 0, 1, 'I gonna make you into mojo!', 12, 0, 0, 0, 0, 0, 10435, 0),
(11830, 0, 2, 'Troll mojo da strongest mojo!', 12, 0, 0, 0, 0, 0, 10437, 0),
(11830, 0, 3, 'Your skull gonna decorate our ritual altars!', 12, 0, 0, 0, 0, 0, 10436, 0),
(15111, 0, 0, 'Feel da big bad voodoo!', 12, 0, 0, 0, 0, 0, 10438, 0),
(15111, 0, 1, 'I gonna make you into mojo!', 12, 0, 0, 0, 0, 0, 10435, 0),
(15111, 0, 2, 'Troll mojo da strongest mojo!', 12, 0, 0, 0, 0, 0, 10437, 0),
(15111, 0, 3, 'Your skull gonna decorate our ritual altars!', 12, 0, 0, 0, 0, 0, 10436, 0);

-- the Talk: creature, event, chance, event flags, event params 1-4, target type
DROP TEMPORARY TABLE IF EXISTS `everlake_sayai`;
DROP TEMPORARY TABLE IF EXISTS `everlake_sayai`;
CREATE TEMPORARY TABLE `everlake_sayai` (`entry` INT UNSIGNED NOT NULL PRIMARY KEY, `ev` TINYINT UNSIGNED NOT NULL, `chance` TINYINT UNSIGNED NOT NULL,
  `eflags` SMALLINT UNSIGNED NOT NULL, `p1` INT UNSIGNED NOT NULL, `p2` INT UNSIGNED NOT NULL, `p3` INT UNSIGNED NOT NULL, `p4` INT UNSIGNED NOT NULL,
  `tt` TINYINT UNSIGNED NOT NULL, `rid` SMALLINT UNSIGNED NOT NULL DEFAULT 0, `ok` TINYINT NOT NULL DEFAULT 0);
INSERT INTO `everlake_sayai` (`entry`, `ev`, `chance`, `eflags`, `p1`, `p2`, `p3`, `p4`, `tt`) VALUES
(94, 4, 15, 1, 0, 0, 0, 0, 2), -- Defias Cutpurse
(712, 4, 15, 1, 0, 0, 0, 0, 2), -- Redridge Thrasher
(1117, 4, 10, 1, 0, 0, 0, 0, 2), -- Rockjaw Bonesnapper
(1159, 4, 20, 1, 0, 0, 0, 0, 2), -- First Mate Snellig
(1176, 4, 10, 1, 0, 0, 0, 0, 2), -- Tunnel Rat Forager
(1773, 4, 15, 1, 0, 0, 0, 0, 2), -- Rot Hide Mystic
(1826, 4, 100, 1, 0, 0, 0, 0, 2), -- Scarlet Mage
(1831, 4, 100, 1, 0, 0, 0, 0, 2), -- Scarlet Hunter
(1833, 4, 100, 1, 0, 0, 0, 0, 2), -- Scarlet Knight
(1835, 4, 100, 1, 0, 0, 0, 0, 2), -- Scarlet Invoker
(1836, 4, 100, 1, 0, 0, 0, 0, 2), -- Scarlet Cavalier
(1837, 4, 100, 1, 0, 0, 0, 0, 2), -- Scarlet Judge
(1838, 4, 100, 1, 0, 0, 0, 0, 2), -- Scarlet Interrogator
(2421, 4, 10, 1, 0, 0, 0, 0, 2), -- Muckrake
(2571, 4, 10, 1, 0, 0, 0, 0, 2), -- Boulderfist Lord
(2603, 4, 10, 1, 0, 0, 0, 0, 2), -- Kovork
(2716, 4, 10, 1, 0, 0, 0, 0, 2), -- Dustbelcher Wyrmhunter
(2773, 4, 10, 1, 0, 0, 0, 0, 2), -- Or'Kalar
(2944, 4, 10, 1, 0, 0, 0, 0, 2), -- Boss Tho'grun
(2949, 4, 15, 1, 0, 0, 0, 0, 2), -- Palemane Tanner
(2950, 4, 15, 1, 0, 0, 0, 0, 2), -- Palemane Skinner
(2951, 4, 15, 1, 0, 0, 0, 0, 2), -- Palemane Poacher
(11340, 4, 20, 1, 0, 0, 0, 0, 2), -- Hakkari Blood Priest
(11350, 4, 10, 1, 0, 0, 0, 0, 2), -- Gurubashi Axe Thrower
(11351, 4, 10, 1, 0, 0, 0, 0, 2), -- Gurubashi Headhunter
(11353, 4, 10, 1, 0, 0, 0, 0, 2), -- Gurubashi Blood Drinker
(11830, 4, 20, 1, 0, 0, 0, 0, 2), -- Hakkari Priest
(15111, 4, 20, 1, 0, 0, 0, 0, 2); -- Mad Servant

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
SELECT 'creature_template', c.`entry`, 0, 0, 102, @EVERLAKE_FILE, 'AIName '''' -> SmartAI (line said on live)'
FROM `everlake_sayai` a JOIN `creature_template` c ON c.`entry` = a.`entry` WHERE a.`ok` = 1 AND IFNULL(c.`AIName`, '') = '';
UPDATE `creature_template` c JOIN `everlake_sayai` a ON a.`entry` = c.`entry` SET c.`AIName` = 'SmartAI'
WHERE a.`ok` = 1 AND IFNULL(c.`AIName`, '') = '';

DROP TEMPORARY TABLE `everlake_sayai`;
DROP TEMPORARY TABLE `everlake_say`;

COMMIT;


-- ===== Everlake 2026_11_29_103_world_everlake_mob_spells_on_live_3.sql =====
-- Spawned creatures that cast spells on live but only melee on the realm, third pass.
-- 2026_11_29_103_world_everlake_mob_spells_on_live_3.sql: written by hand, not tried in game (2026-11-29).
--
-- Rechecked after 2026_11_28_102 and 2026_11_28_117 with their rules: spawned creatures with no AIName, no ScriptName
-- and no SmartAI rows (4,013), against Wowhead Forever's abilities tab (core-applied Dazed spells, tame skills, Forever
-- townsfolk ids and ids over 1,000,000 left out; critters and companions left out; creatures with more than four spells
-- left out). 262 cast on live: 142 only spells no realm SmartAI casts, 10 with more than four spells, 108 with a spell
-- whose timing only one realm creature's row gives. A spell gets the realm's most used SmartAI row for it (event, timers,
-- chance, flags, target) only when at least two creatures use that row and it needs no phase or link.
-- 2 creatures, 4 rows:
--   Booty Bay Elite 15088: Hamstring 9080, Mortal Strike 16856 and Shoot 23337 (2026_11_28_102 left it out because its
--   page then listed more than four spells; since it was re-crawled it lists these three).
--   Bear 263681 (spawned by 2026_11_28_110): Maul 15793 in melee range.
-- Rows only go in for a creature that still has no AIName, no ScriptName and no SmartAI rows of its own; a spell already
-- among its template auras is left out. The creature's AIName becomes SmartAI. Every added row and every changed
-- creature is recorded in everlake_import_rows. Never edit this file once it is deployed: a later fix is a new file.
-- Running it again changes nothing.

DROP TEMPORARY TABLE IF EXISTS `IF`;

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
SET @EVERLAKE_FILE := '2026_11_29_103_world_everlake_mob_spells_on_live_3.sql';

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
(15088, 0, 0, 0, 100, 0, 2000, 4000, 14000, 18000, 0, 9080, 0, 0, 2, 0, 0, 0),   -- Booty Bay Elite: Hamstring
(15088, 1, 0, 0, 100, 0, 5000, 8000, 9000, 13000, 0, 16856, 0, 0, 2, 0, 0, 0),   -- Booty Bay Elite: Mortal Strike
(15088, 2, 0, 0, 100, 0, 0, 0, 2300, 3900, 0, 23337, 64, 0, 2, 0, 0, 0),         -- Booty Bay Elite: Shoot
(263681, 0, 9, 0, 100, 0, 0, 5, 5000, 8000, 0, 15793, 0, 0, 2, 0, 0, 0);         -- Bear: Maul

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
SELECT DISTINCT 'creature_template', m.`entry`, 0, 0, 103, @EVERLAKE_FILE, 'AIName '''' -> SmartAI (its live spells)'
FROM `everlake_msp` m WHERE m.`ok` = 1;
UPDATE `creature_template` c JOIN (SELECT DISTINCT `entry` FROM `everlake_msp` WHERE `ok` = 1) m ON m.`entry` = c.`entry`
SET c.`AIName` = 'SmartAI' WHERE IFNULL(c.`AIName`, '') = '' AND IFNULL(c.`ScriptName`, '') = '';
DROP TEMPORARY TABLE `everlake_msp`;

COMMIT;


-- ===== Everlake 2026_11_29_104_world_everlake_missing_resistances.sql =====
-- Creatures that resist a school in Classic but have no resistances on the realm.
-- 2026_11_29_104_world_everlake_missing_resistances.sql: written by hand, not tried in game (2026-11-29).
--
-- Checked: every spawned creature (9,723) against VMaNGOS's creature resistances (its pack's resistances and
-- resists_nothing lists; no Forever source records resistances). VMaNGOS has 866 of them with resistances and 6,787 with
-- none.
--   a) 31 creatures resist on VMaNGOS but have no creature_template_resistance rows at all. They get VMaNGOS's values:
--      the Scourge cultists (Dark Adept, Death Cultist, Vile Tutor, Shadowmage, Dark
--      Summoner, Necromancer: shadow 81-91), the Cenarion Caretaker, Botanist, Druid and Mirkfallon Keeper (nature),
--      the demons (Lesser and Searing Infernal, Nether Maiden, Felhound, Jaedenar Legionnaire, Mannoroc Lasher), the
--      Shadowhide gnolls and Moonrage worgen (shadow), Vilebranch Soul Eater, the Death's Head Acolyte and Adept and
--      Servant of Ilgalar (arcane), the Mechano-Flamewalker and Frostwalker, and Deatheye.
--   b) Left alone: 6 creatures whose values differ from VMaNGOS (Argus and Wastewander Shadow Mages, the Dark Iron
--      Shadowcaster, Dragonmaw Swamprunner, Daughter of Cenarius, Devilsaur) and 163 whose realm resistances VMaNGOS does
--      not give (Kobold Miners, Dark Iron dwarves and others). Those rows come from the realm's base data, another Classic
--      source; with no live source to settle it, they stay as they are.
-- School: 1 holy, 2 fire, 3 nature, 4 frost, 5 shadow, 6 arcane. Rows go in only while the creature has no resistance
-- rows. Every added row is recorded in everlake_import_rows. Never edit this file once it is deployed: a later fix is a
-- new file. Running it again changes nothing.

DROP TEMPORARY TABLE IF EXISTS `IF`;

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
SET @EVERLAKE_FILE := '2026_11_29_104_world_everlake_missing_resistances.sql';

START TRANSACTION;

DROP TEMPORARY TABLE IF EXISTS `everlake_res`;
DROP TEMPORARY TABLE IF EXISTS `everlake_res`;
CREATE TEMPORARY TABLE `everlake_res` (`entry` INT UNSIGNED NOT NULL, `school` TINYINT UNSIGNED NOT NULL, `res` SMALLINT NOT NULL,
  PRIMARY KEY (`entry`, `school`));
INSERT INTO `everlake_res` (`entry`, `school`, `res`) VALUES
(434, 5, 50),
(568, 5, 50),
(819, 6, 75),
(1892, 5, 5),
(1893, 5, 5),
(1896, 5, 5),
(2647, 5, 250),
(3529, 5, 5),
(3531, 5, 5),
(3533, 5, 5),
(4050, 3, 52),
(4051, 3, 48),
(4052, 3, 54),
(4056, 3, 80),
(4515, 6, 45),
(4516, 6, 45),
(4676, 2, 90),
(4679, 5, 90),
(6010, 2, 75),
(6010, 3, 75),
(6010, 4, 75),
(6010, 5, 75),
(6073, 2, 45),
(6073, 5, 45),
(6226, 2, 15),
(6227, 4, 75),
(8302, 2, 100),
(8546, 5, 88),
(8547, 5, 81),
(8548, 5, 85),
(8550, 5, 90),
(8551, 5, 84),
(8553, 5, 91),
(9862, 2, 50),
(9862, 5, 50),
(11697, 5, 45);
-- only creatures that exist and still have no resistance rows
DELETE r FROM `everlake_res` r
WHERE NOT EXISTS (SELECT 1 FROM `creature_template` t WHERE t.`entry` = r.`entry`)
   OR EXISTS (SELECT 1 FROM `creature_template_resistance` x WHERE x.`CreatureID` = r.`entry`);

INSERT INTO `creature_template_resistance` (`CreatureID`, `School`, `Resistance`, `VerifiedBuild`)
SELECT r.`entry`, r.`school`, r.`res`, 0 FROM `everlake_res` r;
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `k2`, `k3`, `k4`, `file`, `note`)
SELECT 'creature_template_resistance', r.`entry`, r.`school`, 0, 0, @EVERLAKE_FILE, CONCAT('resistance ', r.`res`, ' (VMaNGOS)')
FROM `everlake_res` r;
DROP TEMPORARY TABLE `everlake_res`;

COMMIT;


-- ===== Everlake 2026_11_29_105_world_everlake_immunities_vmangos.sql =====
-- Creatures immune to a school or a mechanic in VMaNGOS that the realm leaves open.
-- 2026_11_29_105_world_everlake_immunities_vmangos.sql: written by hand, not tried in game (2026-11-29).
--
-- The core's 2026_10_11_03 gave vanilla creatures VMaNGOS's immunities (a row of their own, ID 5000000 + entry), from an
-- older VMaNGOS dump. Checked again: every spawned creature (9,723) against VMaNGOS's world database at migration
-- 20261124213711 (patch 1.12; its creature_template mechanic_immune_mask and school_immune_mask, read by the tracker; no
-- Forever source records immunities). Its mechanic bit m-1 is the realm's bit m. 1,687 creatures are immune to something:
--   a) 87 have no immunity row on the realm at all. Among them Lieutenant Fangore, Lost Whelp and Balgaras the Foul
--      (shadow), Garneg Charskull, Scorched Guardian and Immolatus (fire), the Frostmaul Giant and Preserver and
--      Kashoch the Reaver (frost): the retail rows they had say the same, and the core's 2026_10_25_28 removed them because
--      the older dump gave them nothing. Also Hematos, the Burning Blade, Hederine and Rage Talon mobs, the Emeraldon and
--      Verdantine treants, Occulus, Tick, Grethok the Controller, the Defiler and League of Arathor Elites and others. Each gets
--      its own row (ID 5000000 + entry) with VMaNGOS's masks.
--   b) 159 have their own row but it lacks some of VMaNGOS's immunities (most often interrupt, stun, bleed, snare and
--      root; schools: nature on 20, mostly Rock Elementals and other earth elementals). Those bits are added; nothing the
--      row already has is taken away.
-- Nothing is removed where the realm has more than VMaNGOS. A row is only written while the creature has no immunity row
-- (a) or still points at its own row with the masks this file expects (b). Every change is recorded in
-- everlake_import_rows. Never edit this file once it is deployed: a later fix is a new file. Running it again changes
-- nothing.

DROP TEMPORARY TABLE IF EXISTS `IF`;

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
SET @EVERLAKE_FILE := '2026_11_29_105_world_everlake_immunities_vmangos.sql';

START TRANSACTION;

-- a) creatures with no immunity row: entry, school mask, mechanics mask, name
DROP TEMPORARY TABLE IF EXISTS `everlake_imm_new`;
DROP TEMPORARY TABLE IF EXISTS `everlake_imm_new`;
CREATE TEMPORARY TABLE `everlake_imm_new` (`entry` INT UNSIGNED NOT NULL PRIMARY KEY, `school` TINYINT NOT NULL, `mech` BIGINT NOT NULL,
  `name` VARCHAR(120) NOT NULL);
INSERT INTO `everlake_imm_new` (`entry`, `school`, `mech`, `name`) VALUES
(703, 32, 0, 'Lieutenant Fangore'),
(1043, 32, 0, 'Lost Whelp'),
(1364, 32, 0, 'Balgaras the Foul'),
(2108, 4, 0, 'Garneg Charskull'),
(2215, 0, 2, 'High Executor Darthalia'),
(2726, 4, 0, 'Scorched Guardian'),
(3197, 0, 32, 'Burning Blade Fanatic'),
(3198, 0, 32, 'Burning Blade Apprentice'),
(3727, 0, 32, 'Dark Strand Enforcer'),
(3855, 32, 0, 'Shadowfang Darksoul'),
(3982, 0, 34, 'Monika Sengutz'),
(4488, 0, 32, 'Parqual Fintallas'),
(4663, 0, 32, 'Burning Blade Augur'),
(5314, 8, 67115008, 'Phantim'),
(5718, 8, 4096, 'Rothos'),
(7011, 0, 2080, 'Earthen Rocksmasher'),
(7012, 0, 2048, 'Earthen Sculptor'),
(7044, 4, 4096, 'Black Drake'),
(7045, 4, 0, 'Scalding Drake'),
(7046, 4, 4096, 'Searscale Drake'),
(7093, 8, 0, 'Vile Ooze'),
(7137, 4, 0, 'Immolatus'),
(7396, 0, 18464, 'Earthen Stonebreaker'),
(7428, 16, 0, 'Frostmaul Giant'),
(7429, 16, 0, 'Frostmaul Preserver'),
(7461, 0, 2, 'Hederine Initiate'),
(7462, 0, 2, 'Hederine Manastalker'),
(7463, 0, 2, 'Hederine Slayer'),
(7665, 20, 20482, 'Grol the Destroyer'),
(7666, 20, 20482, 'Archmage Allistarj'),
(7667, 20, 20482, 'Lady Sevine'),
(7980, 0, 32, 'Deathguard Elite'),
(8095, 0, 26752, 'Sul''lithuz Sandcrawler'),
(8120, 0, 2176, 'Sul''lithuz Abomination'),
(8196, 64, 67115040, 'Occulus'),
(8198, 64, 67115040, 'Tick'),
(8318, 0, 34, 'Atal''ai Slave'),
(8716, 0, 2, 'Dreadlord'),
(8718, 0, 2, 'Manahound'),
(8922, 0, 32, 'Bloodhound Mastiff'),
(8976, 4, 0, 'Hematos'),
(9516, 0, 2, 'Lord Banehollow'),
(10057, 0, 34, 'Theodore Mont Claire'),
(10198, 16, 0, 'Kashoch the Reaver'),
(10201, 0, 2, 'Lady Hederine'),
(10366, 0, 10404, 'Rage Talon Dragon Guard'),
(10371, 0, 10276, 'Rage Talon Captain'),
(10372, 0, 11428, 'Rage Talon Fire Tongue'),
(11785, 8, 32768, 'Ambereye Basilisk'),
(11786, 8, 32768, 'Ambereye Reaver'),
(11832, 0, 4096, 'Keeper Remulos'),
(11885, 0, 32, 'Blighthound'),
(12206, 0, 10368, 'Primordial Behemoth'),
(12396, 0, 2, 'Doomguard Commander'),
(12474, 0, 2048, 'Emeraldon Boughguard'),
(12475, 0, 2176, 'Emeraldon Tree Warder'),
(12476, 0, 2048, 'Emeraldon Oracle'),
(12477, 0, 2176, 'Verdantine Boughguard'),
(12478, 0, 2176, 'Verdantine Oracle'),
(12479, 0, 2176, 'Verdantine Tree Warder'),
(12496, 8, 6272, 'Dreamtracker'),
(12498, 8, 6272, 'Dreamstalker'),
(12557, 0, 67246208, 'Grethok the Controller'),
(13019, 0, 32, 'Burning Blade Seer'),
(13219, 0, 2, 'Jekyll Flandring'),
(13776, 0, 2, 'Corporal Teeka Bloodsnarl'),
(13817, 0, 2, 'Voggah Deathgrip'),
(13840, 0, 2, 'Warmaster Laggrond'),
(13959, 0, 135296, 'Alterac Yeti'),
(14388, 4, 0, 'Rogue Black Drake'),
(14720, 0, 20512, 'High Overlord Saurfang'),
(15126, 0, 34, 'Rutherford Twing'),
(15128, 0, 2, 'Defiler Elite'),
(15130, 0, 2, 'League of Arathor Elite'),
(15316, 0, 2176, 'Qiraji Scarab'),
(15317, 0, 2176, 'Qiraji Scorpion'),
(15471, 0, 4128, 'Lieutenant General Andorov'),
(15473, 0, 4128, 'Kaldorei Elite'),
(15591, 0, 32, 'Minion of Weavil'),
(16115, 0, 2, 'Commander Eligor Dawnbringer'),
(16241, 0, 32, 'Argent Recruiter'),
(16255, 0, 2, 'Argent Scout'),
(16285, 0, 32, 'Argent Emissary'),
(16359, 0, 2, 'Argent Messenger'),
(16378, 0, 130, 'Argent Sentry'),
(16787, 0, 2, 'Argent Outfitter'),
(17765, 0, 34, 'Alliance Silithyst Sentinel');
DELETE n FROM `everlake_imm_new` n
WHERE NOT EXISTS (SELECT 1 FROM `creature_template` t WHERE t.`entry` = n.`entry` AND t.`CreatureImmunitiesId` = 0)
   OR EXISTS (SELECT 1 FROM `creature_immunities` i WHERE i.`ID` = 5000000 + n.`entry`);
INSERT INTO `creature_immunities` (`ID`, `SchoolMask`, `DispelTypeMask`, `MechanicsMask`, `Effects`, `Auras`, `ImmuneAoE`, `ImmuneChain`, `Comment`)
SELECT 5000000 + n.`entry`, n.`school`, 0, n.`mech`, '', '', 0, 0, CONCAT('vanilla ', n.`name`, ' (VMaNGOS 20261124)') FROM `everlake_imm_new` n;
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `k2`, `k3`, `k4`, `file`, `note`)
SELECT 'creature_immunities', 5000000 + n.`entry`, 0, 0, 0, @EVERLAKE_FILE, CONCAT('school ', n.`school`, ', mechanics ', n.`mech`, ' (VMaNGOS)')
FROM `everlake_imm_new` n;
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `k2`, `k3`, `k4`, `file`, `note`)
SELECT 'creature_template', n.`entry`, 0, 0, 105, @EVERLAKE_FILE, 'CreatureImmunitiesId 0 -> its own row (VMaNGOS)' FROM `everlake_imm_new` n;
UPDATE `creature_template` t JOIN `everlake_imm_new` n ON n.`entry` = t.`entry`
SET t.`CreatureImmunitiesId` = 5000000 + n.`entry` WHERE t.`CreatureImmunitiesId` = 0;
DROP TEMPORARY TABLE `everlake_imm_new`;

-- b) own rows that lack some of VMaNGOS's immunities: entry, old school, old mechanics, new school, new mechanics, name
DROP TEMPORARY TABLE IF EXISTS `everlake_imm_add`;
DROP TEMPORARY TABLE IF EXISTS `everlake_imm_add`;
CREATE TEMPORARY TABLE `everlake_imm_add` (`entry` INT UNSIGNED NOT NULL PRIMARY KEY, `os` TINYINT NOT NULL, `om` BIGINT NOT NULL,
  `ns` TINYINT NOT NULL, `nm` BIGINT NOT NULL, `name` VARCHAR(120) NOT NULL);
INSERT INTO `everlake_imm_add` (`entry`, `os`, `om`, `ns`, `nm`, `name`) VALUES
(92, 0, 1292031550, 8, 1292031550, 'Rock Elemental'),
(114, 0, 16810016, 0, 16826400, 'Harvest Watcher'),
(1939, 0, 16777248, 0, 16778272, 'Rot Hide Brute'),
(2258, 0, 32768, 8, 32768, 'Stone Fury'),
(2359, 0, 1292033726, 8, 1292033726, 'Elemental Slave'),
(2447, 0, 16784544, 4, 16784544, 'Narillasanz'),
(2735, 0, 1292033726, 8, 1292033726, 'Lesser Rock Elemental'),
(2736, 0, 1292033726, 8, 1292033726, 'Greater Rock Elemental'),
(2748, 0, 16777248, 0, 16814112, 'Archaedas'),
(2752, 0, 32768, 8, 32768, 'Rumbler'),
(2791, 0, 1292033726, 8, 1292033726, 'Enraged Rock Elemental'),
(2851, 0, 2, 0, 34, 'Urda'),
(3305, 0, 2, 0, 34, 'Grisha'),
(3674, 0, 16777248, 8, 16777248, 'Skum'),
(3977, 0, 1234599862, 0, 1301708726, 'High Inquisitor Whitemane'),
(4275, 0, 1217817766, 0, 1217821862, 'Archmage Arugal'),
(4308, 0, 16777248, 0, 16810016, 'Unfettered Spirit'),
(4422, 0, 1217817766, 0, 1217821862, 'Agathelos the Raging'),
(4499, 0, 32768, 8, 32768, 'Rok''Alim the Pounder'),
(4543, 0, 1234599862, 0, 1234632630, 'Bloodmage Thalnos'),
(4676, 4, 0, 4, 32768, 'Lesser Infernal'),
(4860, 0, 34816, 0, 34848, 'Stone Steward'),
(5465, 0, 32768, 8, 32768, 'Land Rager'),
(5775, 0, 16810016, 0, 16814240, 'Verdan the Everliving'),
(5854, 0, 16810016, 0, 16810032, 'Heavy War Golem'),
(6232, 0, 16810016, 0, 16810032, 'Arcane Nullifier X-21'),
(6906, 0, 16777248, 0, 16908320, 'Baelog'),
(6907, 0, 16777248, 0, 16781344, 'Eric "The Swift"'),
(6908, 0, 16777248, 0, 83890336, 'Olaf'),
(6910, 0, 16777248, 0, 16779296, 'Revelosh'),
(7039, 0, 16810016, 0, 16826400, 'War Reaver'),
(7076, 0, 32768, 0, 32800, 'Earthen Guardian'),
(7291, 0, 16781344, 0, 16783392, 'Galgann Firehammer'),
(7354, 0, 16777248, 0, 16777250, 'Ragglesnout'),
(7357, 0, 16777248, 0, 16810016, 'Mordresh Fire Eye'),
(7358, 0, 16777248, 0, 16783392, 'Amnennar the Coldbringer'),
(7397, 0, 16384, 0, 18464, 'Earthen Stonecarver'),
(7728, 0, 262172, 0, 262174, 'Kirith the Damned'),
(7846, 4, 1234599606, 20, 1234632374, 'Teremus the Devourer'),
(8197, 0, 1234599350, 64, 1301708214, 'Chronalis'),
(8567, 0, 16777248, 0, 16783520, 'Glutton'),
(8905, 0, 32768, 0, 34948, 'Warbringer Construct'),
(8906, 0, 32768, 0, 34948, 'Ragereaver Golem'),
(8907, 0, 32768, 0, 16828544, 'Wrath Hammer Construct'),
(8908, 0, 32768, 0, 34960, 'Molten War Golem'),
(8983, 0, 1226211254, 0, 1293320118, 'Golem Lord Argelmach'),
(9016, 0, 1226211254, 4, 1293352886, 'Bael''Gar'),
(9017, 4, 1226244022, 4, 1293352886, 'Lord Incendius'),
(9026, 4, 50188, 4, 56364, 'Overmaster Pyron'),
(9034, 0, 1226211254, 0, 1226244022, 'Hate''rel'),
(9035, 0, 1226211254, 0, 1226244022, 'Anger''rel'),
(9036, 0, 1226211254, 0, 1226244022, 'Vile''rel'),
(9037, 0, 1226211254, 0, 1226244022, 'Gloom''rel'),
(9038, 0, 1226211254, 0, 1226244022, 'Seeth''rel'),
(9039, 0, 1226211254, 0, 1226244022, 'Doom''rel'),
(9040, 0, 1226211254, 0, 1226244022, 'Dope''rel'),
(9156, 0, 1226211254, 4, 1226244022, 'Ambassador Flamelash'),
(9938, 0, 1226211254, 4, 1226244022, 'Magmus'),
(10120, 0, 32768, 0, 67403936, 'Vault Warder'),
(10363, 0, 1226211254, 0, 1293320126, 'General Drakkisath'),
(10485, 0, 17204262, 124, 17204262, 'Risen Aberration'),
(10502, 0, 1234599862, 0, 1301708726, 'Lady Illucia Barov'),
(10811, 0, 1234599862, 0, 1301708726, 'Archivist Galford'),
(11082, 0, 16777248, 0, 25167904, 'Stratholme Courier'),
(11352, 0, 2039905974, 0, 2107014838, 'Gurubashi Berserker'),
(11380, 0, 1234599606, 0, 1301708470, 'Jin''do the Hexxer'),
(11469, 0, 16777248, 0, 16810016, 'Eldreth Seether'),
(11470, 0, 16777248, 0, 16810016, 'Eldreth Sorcerer'),
(11472, 0, 16777248, 0, 16810016, 'Eldreth Spirit'),
(11473, 0, 16777248, 0, 16810016, 'Eldreth Spectre'),
(11475, 0, 16777248, 0, 16810016, 'Eldreth Phantasm'),
(11487, 0, 1226211254, 0, 1293320118, 'Magister Kalendris'),
(11490, 0, 1226211254, 0, 1293320118, 'Zevrim Thornhoof'),
(11622, 0, 1234599862, 0, 1234632630, 'Rattlegore'),
(11777, 0, 32768, 8, 32768, 'Shadowshard Rumbler'),
(11778, 0, 32768, 8, 32768, 'Shadowshard Smasher'),
(11781, 0, 32768, 8, 32768, 'Ambershard Crusher'),
(11782, 0, 32768, 8, 32768, 'Ambershard Destroyer'),
(11783, 0, 32768, 8, 32768, 'Theradrim Shardling'),
(11784, 0, 32768, 8, 32768, 'Theradrim Guardian'),
(11983, 4, 1226211006, 4, 1293319870, 'Firemaw'),
(12056, 4, 1292303934, 4, 1292304062, 'Baron Geddon'),
(12203, 0, 1217817766, 0, 1217821862, 'Landslide'),
(12236, 0, 1217817766, 0, 1217821862, 'Lord Vyletongue'),
(12237, 0, 1217850534, 8, 1234627750, 'Meshlok the Harvester'),
(12258, 0, 1217850534, 0, 1217854630, 'Razorlash'),
(12457, 0, 1292271542, 126, 1292271542, 'Blackwing Spellbinder'),
(12459, 0, 1226211254, 0, 1293320118, 'Blackwing Warlock'),
(12460, 0, 1226211262, 0, 1293320126, 'Death Talon Wyrmguard'),
(12461, 0, 1226211254, 0, 1226211262, 'Death Talon Overseer'),
(13021, 0, 1217850534, 0, 1217854630, 'Warpwood Crusher'),
(13145, 0, 2022966272, 0, 2022966304, 'Lieutenant Grummus'),
(13282, 16, 1217850534, 16, 1217854630, 'Noxxion'),
(13596, 0, 1217817766, 0, 1217821862, 'Rotgrip'),
(13601, 0, 1217817766, 0, 1217821862, 'Tinkerer Gizlock'),
(14399, 8, 32768, 72, 32768, 'Arcane Torrent'),
(14400, 8, 32768, 72, 32768, 'Arcane Feedback'),
(14507, 0, 1234599606, 0, 1301708470, 'High Priest Venoxis'),
(14601, 4, 1226211006, 4, 1293319870, 'Ebonroc'),
(14682, 0, 16777376, 0, 25170080, 'Sever'),
(14684, 0, 16810016, 0, 16830496, 'Balzaphon'),
(14686, 0, 16810016, 0, 25202720, 'Lady Falther''ess'),
(14690, 0, 16777248, 0, 92312096, 'Revanchion'),
(14695, 0, 16777248, 0, 83925152, 'Lord Blackwood'),
(14763, 0, 2039905974, 0, 2107014838, 'Dun Baldar South Marshal'),
(14890, 8, 1300398078, 8, 1300430846, 'Taerar'),
(15246, 0, 1226211254, 0, 1293320118, 'Qiraji Mindslayer'),
(15252, 0, 1226211254, 0, 1293320118, 'Qiraji Champion'),
(15275, 0, 1234599614, 108, 1234599614, 'Emperor Vek''nilash'),
(15276, 0, 1234599614, 1, 1234599614, 'Emperor Vek''lor'),
(15335, 0, 2039905974, 0, 2107014838, 'Flesh Hunter'),
(15340, 0, 2039905974, 0, 2107047606, 'Moam'),
(15348, 0, 1234599606, 0, 1301708470, 'Kurinnaxx'),
(15511, 0, 1234599606, 0, 1301708470, 'Lord Kri'),
(15516, 0, 1234595518, 0, 1301704382, 'Battleguard Sartura'),
(15928, 0, 2039906038, 0, 2107014902, 'Thaddius'),
(15929, 0, 2039906038, 0, 2107014902, 'Stalagg'),
(15931, 0, 2039906038, 0, 2107014902, 'Grobbulus'),
(15936, 0, 2039906038, 0, 2039906046, 'Heigan the Unclean'),
(15952, 0, 2039906038, 0, 2107014902, 'Maexxna'),
(15953, 0, 2039906038, 0, 2039906046, 'Grand Widow Faerlina'),
(15974, 0, 2046782964, 0, 2046787060, 'Dread Creeper'),
(15975, 0, 2046782964, 0, 2113895924, 'Carrion Spinner'),
(15977, 0, 2046782964, 0, 2113895924, 'Infectious Skitterer'),
(15978, 0, 2046787062, 0, 2113895926, 'Crypt Reaver'),
(15980, 0, 2046782966, 0, 2046787062, 'Naxxramas Cultist'),
(15981, 0, 2046782966, 0, 2046787574, 'Naxxramas Acolyte'),
(16018, 0, 2044133348, 0, 2111242212, 'Bile Retcher'),
(16020, 0, 2031516704, 0, 2031516836, 'Mad Scientist'),
(16021, 0, 2039905446, 0, 2107014310, 'Living Monstrosity'),
(16022, 0, 2031502368, 0, 2098617508, 'Surgical Assistant'),
(16024, 0, 2031516708, 0, 2031516836, 'Embalming Slime'),
(16036, 0, 2044085282, 0, 2044091558, 'Frenzied Bat'),
(16037, 0, 2044085286, 0, 2044091558, 'Plagued Bat'),
(16056, 0, 2044085282, 0, 2044087334, 'Diseased Maggot'),
(16057, 0, 2044085282, 0, 2044087334, 'Rotting Maggot'),
(16061, 0, 2039906038, 0, 2039906046, 'Instructor Razuvious'),
(16067, 0, 2039891110, 0, 2039897254, 'Skeletal Steed'),
(16146, 0, 2039905446, 0, 2107014310, 'Deathknight'),
(16154, 0, 2013660192, 0, 2014733348, 'Risen Deathknight'),
(16156, 0, 2013660192, 0, 2014727332, 'Dark Touched Warrior'),
(16157, 0, 2013660192, 0, 2013678626, 'Doom Touched Warrior'),
(16158, 0, 2013660192, 0, 2013678758, 'Death Touched Warrior'),
(16163, 0, 2039905446, 0, 2039905454, 'Deathknight Cavalier'),
(16164, 0, 2031502372, 0, 2098650276, 'Shade of Naxxramas'),
(16165, 0, 2039905446, 0, 2107014310, 'Necro Knight'),
(16167, 0, 2031512736, 0, 2031545504, 'Bony Construct'),
(16194, 0, 2039905446, 0, 2039938222, 'Unholy Axe'),
(16215, 0, 2039905446, 0, 2039938214, 'Unholy Staff'),
(16216, 0, 2039905446, 0, 2107047086, 'Unholy Swords'),
(16297, 0, 2044085282, 0, 2044091558, 'Mutated Grub'),
(16368, 0, 2044099750, 0, 2111208614, 'Necropolis Acolyte'),
(16447, 0, 2043036704, 0, 2044087460, 'Plagued Ghoul'),
(16449, 0, 2031502372, 0, 2031535140, 'Spirit of Naxxramas'),
(16451, 0, 2039905446, 0, 2039905454, 'Deathknight Vindicator'),
(16452, 0, 2039905446, 0, 2107014310, 'Necro Knight Guardian'),
(16505, 0, 2046782964, 0, 2046782966, 'Naxxramas Follower'),
(16506, 0, 2046782964, 0, 2046787572, 'Naxxramas Worshipper'),
(16861, 0, 2039905446, 0, 2039905454, 'Death Lord');
DELETE a FROM `everlake_imm_add` a
WHERE NOT EXISTS (SELECT 1 FROM `creature_template` t WHERE t.`entry` = a.`entry` AND t.`CreatureImmunitiesId` = 5000000 + a.`entry`)
   OR NOT EXISTS (SELECT 1 FROM `creature_immunities` i WHERE i.`ID` = 5000000 + a.`entry` AND i.`SchoolMask` = a.`os` AND i.`MechanicsMask` = a.`om`)
   OR EXISTS (SELECT 1 FROM `creature_template` t WHERE t.`CreatureImmunitiesId` = 5000000 + a.`entry` AND t.`entry` <> a.`entry`);
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `k2`, `k3`, `k4`, `file`, `note`)
SELECT 'creature_immunities', 5000000 + a.`entry`, 0, 0, 105, @EVERLAKE_FILE,
       CONCAT('school ', a.`os`, ' -> ', a.`ns`, ', mechanics ', a.`om`, ' -> ', a.`nm`, ' (VMaNGOS)') FROM `everlake_imm_add` a;
UPDATE `creature_immunities` i JOIN `everlake_imm_add` a ON i.`ID` = 5000000 + a.`entry`
SET i.`SchoolMask` = a.`ns`, i.`MechanicsMask` = a.`nm`;
DROP TEMPORARY TABLE `everlake_imm_add`;

COMMIT;


-- ===== Everlake 2026_11_29_106_world_everlake_kill_reputation_on_live.sql =====
-- Creatures that give reputation when killed on live but nothing on the realm.
-- 2026_11_29_106_world_everlake_kill_reputation_on_live.sql: written by hand, not tried in game (2026-11-29).
--
-- Checked: the 415 spawned creatures whose Wowhead Forever page records kill reputation (the tracker's crawl so far)
-- against creature_onkill_reputation. 16 have no row on the realm and get Wowhead's first faction, value and cap:
--   Argent Dawn: Scarlet Hunter (5, up to Neutral), Lord Maldazzar (25, Honored), Putridius (15, Neutral), Naxxramas's
--   Patchwork Golem and Embalming Slime (25, Honored), Thane Korth'azz and Lady Blaumeux (25).
--   Wildhammer Clan: Zalas Witherbark, Retherokk the Berserker, Mith'rethis the Enchanter, Witherheart the Stalker and
--   Zul'arek Hatefowler (25, Neutral), Vilebranch Wolf Pup and Witherbark Goliath (5, Neutral).
--   Booty Bay: Compact Harvest Reaper (5, Friendly). Zandalar Tribe: Zulian Stalker (4).
-- Wowhead's cap ("until") is the realm's MaxStanding (they agree on 93 Honored, 70 Friendly and 104 uncapped rows of the
-- creatures both have); no cap is 7 (Exalted).
-- Left out: Broken Tooth (Wowhead gives Frostwolf Clan 1, which looks wrong), Wowhead's second entries for other
-- difficulties, and the 145 creatures whose realm values differ from Wowhead's (a separate pass).
-- Rows only go in while the creature has no creature_onkill_reputation row. Every added row is recorded in
-- everlake_import_rows. Never edit this file once it is deployed: a later fix is a new file. Running it again changes
-- nothing.

DROP TEMPORARY TABLE IF EXISTS `IF`;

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
SET @EVERLAKE_FILE := '2026_11_29_106_world_everlake_kill_reputation_on_live.sql';

START TRANSACTION;

-- creature, faction, value per kill, standing cap, name
DROP TEMPORARY TABLE IF EXISTS `everlake_krep`;
DROP TEMPORARY TABLE IF EXISTS `everlake_krep`;
CREATE TEMPORARY TABLE `everlake_krep` (`entry` INT UNSIGNED NOT NULL PRIMARY KEY, `faction` SMALLINT NOT NULL, `val` INT NOT NULL,
  `cap` TINYINT NOT NULL, `name` VARCHAR(100) NOT NULL);
INSERT INTO `everlake_krep` (`entry`, `faction`, `val`, `cap`, `name`) VALUES
(1831, 529, 5, 3, 'Scarlet Hunter'),
(1848, 529, 25, 5, 'Lord Maldazzar'),
(1850, 529, 15, 3, 'Putridius'),
(2605, 471, 25, 3, 'Zalas Witherbark'),
(2676, 21, 5, 4, 'Compact Harvest Reaper'),
(2680, 471, 5, 3, 'Vilebranch Wolf Pup'),
(8216, 471, 25, 3, 'Retherokk the Berserker'),
(8217, 471, 25, 3, 'Mith''rethis the Enchanter'),
(8218, 471, 25, 3, 'Witherheart the Stalker'),
(8219, 471, 25, 3, 'Zul''arek Hatefowler'),
(15067, 270, 4, 7, 'Zulian Stalker'),
(16017, 529, 25, 5, 'Patchwork Golem'),
(16024, 529, 25, 5, 'Embalming Slime'),
(16064, 529, 25, 7, 'Thane Korth''azz'),
(16065, 529, 25, 7, 'Lady Blaumeux'),
(218032, 471, 5, 3, 'Witherbark Goliath');
DELETE k FROM `everlake_krep` k
WHERE NOT EXISTS (SELECT 1 FROM `creature_template` t WHERE t.`entry` = k.`entry`)
   OR EXISTS (SELECT 1 FROM `creature_onkill_reputation` o WHERE o.`creature_id` = k.`entry`);
INSERT INTO `creature_onkill_reputation` (`creature_id`, `RewOnKillRepFaction1`, `RewOnKillRepFaction2`, `MaxStanding1`, `IsTeamAward1`,
    `RewOnKillRepValue1`, `MaxStanding2`, `IsTeamAward2`, `RewOnKillRepValue2`, `TeamDependent`)
SELECT k.`entry`, k.`faction`, 0, k.`cap`, 0, k.`val`, 0, 0, 0, 0 FROM `everlake_krep` k;
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `k2`, `k3`, `k4`, `file`, `note`)
SELECT 'creature_onkill_reputation', k.`entry`, 0, 0, 0, @EVERLAKE_FILE,
       CONCAT('faction ', k.`faction`, ' +', k.`val`, ' up to standing ', k.`cap`, ' (Wowhead Forever)') FROM `everlake_krep` k;
DROP TEMPORARY TABLE `everlake_krep`;

COMMIT;


-- ===== Everlake 2026_11_29_107_world_everlake_kill_reputation_values.sql =====
-- Kill reputation values and caps that differ from live.
-- 2026_11_29_107_world_everlake_kill_reputation_values.sql: written by hand, not tried in game (2026-11-29).
--
-- Checked: the 415 spawned creatures whose Wowhead Forever page records kill reputation (the tracker's crawl so far)
-- against creature_onkill_reputation, faction by faction (2026_11_29_106 adds the creatures with no row).
--   Values: 94 differ and are set to live's, among them Zul'Gurub's Zandalar Tribe mobs (3-5 a kill), Molten Core's
--   Hydraxian Waterlords trash (20, not 40), Ahn'Qiraj's Cenarion Circle and Brood of Nozdormu bosses and trash (Ossirian
--   100, Moam, Kurinnaxx, Ayamiss and Buru 50, Rajaxx 50, the Twin Emperors 33-34, C'Thun 500), Desolace's Magram and
--   Gelkis khans and Warug's Bodyguard, and Naxxramas's Argent Dawn mobs (Kel'Thuzad 500; the trash the realm gave 0).
--   Caps: where Wowhead lets a gain go higher than the realm (Booty Bay from the Bloodsail to Friendly, Gadgetzan from
--   the Wastewander to Friendly, Argent Dawn from the Scholomance and Stratholme mobs, Hydraxian Waterlords from Molten
--   Core's bosses and Zandalar Tribe to Exalted, and others), the cap is raised to Wowhead's.
-- Left as they are: 41 caps Wowhead puts lower than the realm (the Hinterlands trolls' Wildhammer Clan at Neutral to
--   Honored, mobs side by side differing for no clear reason), the caps of losses (the core does not cap those), the
--   Bloodsail Buccaneers caps Wowhead gives as 0, spillover factions Wowhead lists (Gadgetzan, Booty Bay and the
--   Cenarion Circle, which the core's spillover gives), and the realm's factions Wowhead does not list.
-- Wowhead's cap ("until") is the realm's MaxStanding; no cap is 7 (Exalted). A slot changes only while it still holds
-- the faction, value and cap this file expects. Every change is recorded in everlake_import_rows. Never edit this file
-- once it is deployed: a later fix is a new file. Running it again changes nothing.

DROP TEMPORARY TABLE IF EXISTS `IF`;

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
SET @EVERLAKE_FILE := '2026_11_29_107_world_everlake_kill_reputation_values.sql';

START TRANSACTION;

-- creature, faction, old value, old cap, new value, new cap, name
DROP TEMPORARY TABLE IF EXISTS `everlake_krv`;
DROP TEMPORARY TABLE IF EXISTS `everlake_krv`;
CREATE TEMPORARY TABLE `everlake_krv` (`entry` INT UNSIGNED NOT NULL, `faction` SMALLINT NOT NULL, `ov` INT NOT NULL, `oc` TINYINT NOT NULL,
  `nv` INT NOT NULL, `nc` TINYINT NOT NULL, `name` VARCHAR(100) NOT NULL, `slot` TINYINT NOT NULL DEFAULT 0, PRIMARY KEY (`entry`, `faction`));
INSERT INTO `everlake_krv` (`entry`, `faction`, `ov`, `oc`, `nv`, `nc`, `name`) VALUES
(1847, 529, 15, 4, 5, 4, 'Foulmane'),
(1852, 529, 15, 7, 25, 7, 'Araj the Summoner'),
(4662, 92, 100, 4, 20, 4, 'Magram Bonepaw'),
(4662, 93, -500, 4, -100, 4, 'Magram Bonepaw'),
(4723, 21, 25, 5, 5, 5, 'Foreman Cozzle'),
(5601, 92, 100, 4, 25, 4, 'Khan Jehn'),
(5601, 93, -500, 4, -125, 4, 'Khan Jehn'),
(5602, 92, -100, 4, -125, 4, 'Khan Shaka'),
(5602, 93, 20, 4, 25, 4, 'Khan Shaka'),
(6068, 92, 100, 4, 5, 4, 'Warug''s Bodyguard'),
(6068, 93, -500, 4, -25, 4, 'Warug''s Bodyguard'),
(7442, 576, 6, 5, 5, 5, 'Winterfall Pathfinder'),
(7847, 369, 25, 5, 15, 5, 'Caliph Scorpidsting'),
(9816, 749, 50, 5, 20, 5, 'Pyroguard Emberseer'),
(10486, 529, 5, 5, 25, 7, 'Risen Warrior'),
(10558, 529, 25, 7, 5, 7, 'Hearthsinger Forresten'),
(10821, 529, 15, 4, 25, 5, 'Hed''mush the Rotting'),
(10826, 529, 15, 4, 25, 5, 'Lord Darkscythe'),
(11338, 270, 5, 5, 4, 7, 'Hakkari Shadowcaster'),
(11339, 270, 5, 5, 3, 7, 'Hakkari Shadow Hunter'),
(11340, 270, 5, 5, 4, 7, 'Hakkari Blood Priest'),
(11350, 270, 3, 5, 4, 7, 'Gurubashi Axe Thrower'),
(11351, 270, 5, 5, 3, 7, 'Gurubashi Headhunter'),
(11352, 270, 3, 5, 5, 7, 'Gurubashi Berserker'),
(11353, 270, 5, 5, 4, 7, 'Gurubashi Blood Drinker'),
(11356, 270, 5, 5, 4, 7, 'Gurubashi Champion'),
(11359, 270, 5, 5, 4, 7, 'Soulflayer'),
(11361, 270, 3, 5, 4, 7, 'Zulian Tiger'),
(11370, 270, 5, 5, 4, 7, 'Razzashi Broodwidow'),
(11371, 270, 5, 5, 4, 7, 'Razzashi Serpent'),
(11372, 270, 5, 5, 4, 7, 'Razzashi Adder'),
(11373, 270, 5, 5, 4, 7, 'Razzashi Cobra'),
(11374, 270, 3, 5, 4, 7, 'Hooktooth Frenzy'),
(11666, 749, 40, 5, 20, 5, 'Firewalker'),
(11667, 749, 40, 5, 20, 5, 'Flameguard'),
(11830, 270, 5, 5, 3, 7, 'Hakkari Priest'),
(11831, 270, 5, 5, 3, 7, 'Hakkari Witch Doctor'),
(12076, 749, 40, 5, 20, 5, 'Lava Elemental'),
(12100, 749, 40, 5, 20, 5, 'Lava Reaver'),
(12101, 749, 20, 5, 15, 5, 'Lava Surger'),
(14532, 270, 5, 5, 4, 7, 'Razzashi Venombrood'),
(14750, 270, 3, 5, 4, 7, 'Gurubashi Bat Rider'),
(14821, 270, 5, 5, 4, 7, 'Razzashi Raptor'),
(14825, 270, 5, 5, 4, 7, 'Withered Mistress'),
(14880, 270, 5, 5, 4, 7, 'Razzashi Skitterer'),
(14882, 270, 3, 5, 4, 7, 'Atal''ai Mistress'),
(14883, 270, 5, 5, 3, 7, 'Voodoo Slave'),
(15043, 270, 3, 5, 4, 7, 'Zulian Crocolisk'),
(15111, 270, 5, 5, 4, 7, 'Mad Servant'),
(15168, 609, 3, 6, 5, 7, 'Vile Scarab'),
(15275, 910, 210, 3, 33, 7, 'Emperor Vek''nilash'),
(15276, 910, 210, 3, 34, 7, 'Emperor Vek''lor'),
(15277, 609, 0, 7, 5, 7, 'Anubisath Defender'),
(15308, 609, 5, 7, 1, 7, 'Twilight Prophet'),
(15318, 609, 3, 6, 5, 7, 'Hive''Zara Drone'),
(15319, 609, 3, 6, 5, 7, 'Hive''Zara Collector'),
(15320, 609, 3, 6, 5, 7, 'Hive''Zara Soldier'),
(15323, 609, 3, 6, 5, 7, 'Hive''Zara Sandstalker'),
(15324, 609, 3, 6, 5, 7, 'Qiraji Gladiator'),
(15325, 609, 3, 6, 5, 7, 'Hive''Zara Wasp'),
(15327, 609, 3, 6, 5, 7, 'Hive''Zara Stinger'),
(15333, 609, 3, 6, 5, 7, 'Silicate Feeder'),
(15336, 609, 3, 6, 5, 7, 'Hive''Zara Tail Lasher'),
(15338, 609, 3, 6, 5, 7, 'Obsidian Destroyer'),
(15339, 609, 300, 7, 100, 7, 'Ossirian the Unscarred'),
(15340, 609, 150, 7, 50, 7, 'Moam'),
(15341, 910, 34, 7, 50, 7, 'General Rajaxx'),
(15348, 609, 150, 7, 50, 7, 'Kurinnaxx'),
(15355, 609, 3, 6, 5, 7, 'Anubisath Guardian'),
(15369, 609, 150, 7, 50, 7, 'Ayamiss the Hunter'),
(15370, 609, 150, 7, 50, 7, 'Buru the Gorger'),
(15461, 609, 3, 6, 5, 7, 'Shrieker Scarab'),
(15462, 609, 3, 6, 5, 7, 'Spitting Scarab'),
(15541, 609, 5, 5, 1, 5, 'Twilight Marauder Morna'),
(15727, 910, 2500, 7, 500, 7, 'C''Thun'),
(15744, 910, 200, 2, 375, 3, 'Imperial Qiraji Destroyer'),
(15990, 529, 100, 7, 500, 7, 'Kel''Thuzad'),
(16018, 529, 50, 7, 25, 7, 'Bile Retcher'),
(16020, 529, 0, 7, 25, 7, 'Mad Scientist'),
(16022, 529, 0, 7, 25, 7, 'Surgical Assistant'),
(16025, 529, 50, 7, 25, 7, 'Stitched Spewer'),
(16067, 529, 0, 7, 50, 7, 'Skeletal Steed'),
(16146, 529, 0, 7, 25, 7, 'Deathknight'),
(16154, 529, 0, 7, 50, 7, 'Risen Deathknight'),
(16156, 529, 0, 7, 50, 7, 'Dark Touched Warrior'),
(16157, 529, 0, 7, 50, 7, 'Doom Touched Warrior'),
(16158, 529, 0, 7, 50, 7, 'Death Touched Warrior'),
(16167, 529, 0, 7, 5, 7, 'Bony Construct'),
(16184, 529, 15, 7, 5, 7, 'Nerubian Overseer'),
(16243, 529, 0, 7, 25, 7, 'Plague Slime'),
(16244, 529, 0, 7, 25, 7, 'Infectious Ghoul'),
(16368, 529, 25, 7, 5, 7, 'Necropolis Acolyte'),
(16447, 529, 0, 7, 25, 7, 'Plagued Ghoul'),
(16452, 529, 25, 7, 50, 7, 'Necro Knight Guardian'),
(1561, 21, 5, 3, 5, 4, 'Bloodsail Raider'),
(1562, 21, 5, 3, 5, 4, 'Bloodsail Mage'),
(1563, 21, 5, 3, 5, 4, 'Bloodsail Swashbuckler'),
(1564, 21, 5, 3, 5, 4, 'Bloodsail Warlock'),
(1565, 21, 5, 3, 5, 4, 'Bloodsail Sea Dog'),
(1653, 21, 5, 3, 5, 4, 'Bloodsail Elder Magus'),
(4505, 21, 5, 3, 5, 5, 'Bloodsail Deckhand'),
(4506, 21, 5, 3, 5, 4, 'Bloodsail Swabby'),
(4638, 92, 20, 4, 20, 5, 'Magram Scout'),
(4640, 92, 20, 4, 20, 5, 'Magram Wrangler'),
(4641, 92, 20, 4, 20, 5, 'Magram Windchaser'),
(5615, 369, 5, 3, 5, 4, 'Wastewander Rogue'),
(5616, 369, 5, 3, 5, 4, 'Wastewander Thief'),
(5617, 369, 5, 3, 5, 4, 'Wastewander Shadow Mage'),
(5618, 369, 5, 3, 5, 4, 'Wastewander Bandit'),
(5623, 369, 5, 3, 5, 4, 'Wastewander Assassin'),
(7438, 576, 5, 5, 5, 7, 'Winterfall Ursa'),
(7439, 576, 5, 5, 5, 7, 'Winterfall Shaman'),
(8550, 529, 5, 4, 5, 5, 'Shadowmage'),
(9017, 749, 15, 5, 15, 7, 'Lord Incendius'),
(10382, 529, 5, 5, 5, 7, 'Mangled Cadaver'),
(10390, 529, 5, 5, 5, 7, 'Skeletal Guardian'),
(10398, 529, 5, 5, 5, 7, 'Thuzadin Shadowcaster'),
(10400, 529, 5, 5, 5, 7, 'Thuzadin Necromancer'),
(10405, 529, 5, 5, 5, 7, 'Plague Ghoul'),
(10406, 529, 5, 5, 5, 7, 'Ghoul Ravener'),
(10475, 529, 5, 5, 5, 7, 'Scholomance Student'),
(10478, 529, 5, 5, 5, 7, 'Splintered Skeleton'),
(10488, 529, 5, 5, 5, 7, 'Risen Construct'),
(10489, 529, 5, 5, 5, 7, 'Risen Guard'),
(10491, 529, 5, 5, 5, 7, 'Risen Bonewarder'),
(10495, 529, 5, 5, 5, 7, 'Diseased Ghoul'),
(11082, 529, 5, 5, 5, 7, 'Stratholme Courier'),
(11357, 270, 3, 5, 3, 7, 'Son of Hakkar'),
(11360, 270, 4, 5, 4, 7, 'Zulian Cub'),
(11365, 270, 3, 5, 3, 7, 'Zulian Panther'),
(11368, 270, 4, 5, 4, 7, 'Bloodseeker Bat'),
(11873, 529, 5, 4, 5, 5, 'Spectral Attendant'),
(11880, 609, 1, 4, 1, 5, 'Twilight Avenger'),
(11881, 609, 1, 4, 1, 5, 'Twilight Geolord'),
(11882, 609, 1, 4, 1, 5, 'Twilight Stonecaller'),
(11982, 749, 100, 6, 100, 7, 'Magmadar'),
(12056, 749, 100, 6, 100, 7, 'Baron Geddon'),
(12057, 749, 100, 6, 100, 7, 'Garr'),
(12098, 749, 100, 6, 100, 7, 'Sulfuron Harbinger'),
(12118, 749, 100, 6, 100, 7, 'Lucifron'),
(12259, 749, 100, 6, 100, 7, 'Gehennas'),
(12262, 529, 5, 4, 5, 5, 'Ziggurat Protector'),
(12263, 529, 5, 4, 5, 5, 'Slaughterhouse Protector'),
(12264, 749, 100, 6, 100, 7, 'Shazzrah'),
(15213, 609, 1, 4, 1, 5, 'Twilight Overlord'),
(15335, 609, 3, 6, 3, 7, 'Flesh Hunter');
UPDATE `everlake_krv` k JOIN `creature_onkill_reputation` o ON o.`creature_id` = k.`entry`
SET k.`slot` = CASE WHEN o.`RewOnKillRepFaction1` = k.`faction` AND o.`RewOnKillRepValue1` = k.`ov` AND o.`MaxStanding1` = k.`oc` THEN 1
                    WHEN o.`RewOnKillRepFaction2` = k.`faction` AND o.`RewOnKillRepValue2` = k.`ov` AND o.`MaxStanding2` = k.`oc` THEN 2
                    ELSE 0 END;
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `k2`, `k3`, `k4`, `file`, `note`)
SELECT 'creature_onkill_reputation', k.`entry`, k.`faction`, 0, 107, @EVERLAKE_FILE,
       CONCAT('faction ', k.`faction`, ': ', k.`ov`, ' up to ', k.`oc`, ' -> ', k.`nv`, ' up to ', k.`nc`, ' (Wowhead Forever)')
FROM `everlake_krv` k WHERE k.`slot` > 0;
UPDATE `creature_onkill_reputation` o JOIN `everlake_krv` k ON k.`entry` = o.`creature_id` AND k.`slot` = 1
SET o.`RewOnKillRepValue1` = k.`nv`, o.`MaxStanding1` = k.`nc`;
UPDATE `creature_onkill_reputation` o JOIN `everlake_krv` k ON k.`entry` = o.`creature_id` AND k.`slot` = 2
SET o.`RewOnKillRepValue2` = k.`nv`, o.`MaxStanding2` = k.`nc`;
DROP TEMPORARY TABLE `everlake_krv`;

COMMIT;


-- ===== Everlake 2026_11_29_108_world_everlake_unit_class_on_live.sql =====
-- Forever creatures imported as warriors that are casters on live, so they have no mana on the realm.
-- 2026_11_29_108_world_everlake_unit_class_on_live.sql: written by hand, not tried in game (2026-11-29).
--
-- A creature's unit_class decides its power: warriors have none, paladins and mages have mana, rogues energy. The
-- creatures Forever added take their stats from the client's expected stats, scaled by class (ExpectedStatMod) and
-- by creature_template_difficulty's modifiers. Checked: every spawned creature against Icy Veins' live unit_class
-- (9,678 compared). 194 of Forever's own creatures (no creature_classic_stats) are warriors (1) on the realm, the
-- import's default, but not on live: 124 paladin-class (2), 60 mage-class (8) and 10 rogue-class (4). Among them the
-- Emerald Dream's casters and whelps (Nightmare Weaver, Dreamfire Hellcaller, Wyrmkin Starhunter, Vvarc' Zul, Slirena),
-- the Legashi Summoner, Subjugator, Soulstealer and Ritualist, the Blackthorne Cultist, Adept and Priest, the Wormwing
-- Windwitch, Kirin Tor Wizards, dungeon bosses (Atrexis the Grave Knight, and Blackmaw Hold's Withermaw, Elder Shaman
-- Bloodmane and Varrox Bleakhoof) and many quest NPCs. 2026_11_28_120's live ManaModifiers do nothing on them
-- while they are warriors. EG Link's combat logs have one of them: Atrexis has 2,068 mana on live, a level 29 mage's.
-- They get live's class. Icy Veins' health and power multipliers (2026_11_28_119, 2026_11_28_120) are taken with live's
-- class, so their health, damage and armor follow live too.
-- Left alone: the 5 vanilla creatures (creature_classic_stats) whose class differs, which take their stats from the
-- VMaNGOS class-and-level table.
-- Rows change only while the creature is still a warrior and has no classic stats. Every change is recorded in
-- everlake_import_rows. Never edit this file once it is deployed: a later fix is a new file. Running it again changes
-- nothing.

DROP TEMPORARY TABLE IF EXISTS `IF`;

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
SET @EVERLAKE_FILE := '2026_11_29_108_world_everlake_unit_class_on_live.sql';

START TRANSACTION;

-- creature, live unit_class, name
DROP TEMPORARY TABLE IF EXISTS `everlake_uc`;
DROP TEMPORARY TABLE IF EXISTS `everlake_uc`;
CREATE TEMPORARY TABLE `everlake_uc` (`entry` INT UNSIGNED NOT NULL PRIMARY KEY, `cls` TINYINT UNSIGNED NOT NULL, `name` VARCHAR(100) NOT NULL);
INSERT INTO `everlake_uc` (`entry`, `cls`, `name`) VALUES
(185333, 4, 'Avelina Lilly'),
(205153, 2, 'Ada Gelhardt'),
(212252, 2, 'Harvest Golem V000-A'),
(212703, 2, 'Silverwing Dryad'),
(212706, 2, 'Silverwing Druid'),
(212729, 8, 'Warsong Shaman'),
(214519, 8, 'Incinerator Gar''im'),
(217957, 2, 'Slain Scarlet Crusader'),
(221172, 2, 'Nightmare Weaver'),
(221175, 8, 'Demented Fire Weaver'),
(221176, 8, 'Nightterror Whelp'),
(221200, 2, 'Wyrmkin Terrorwalker'),
(221206, 2, 'Vvarc'' Zul'),
(221207, 2, 'Amokarok'),
(221259, 2, 'Wyrmkin Nightstalker'),
(221260, 8, 'Terror Whelp'),
(221262, 8, 'Dreamfire Hellcaller'),
(221266, 8, 'Zalius'),
(221325, 2, 'Wyrmkin Starhunter'),
(221326, 8, 'Wrath Whelp'),
(221330, 2, 'Fallen Moonkin'),
(221367, 2, 'Wyrmkin Berserker'),
(221369, 8, 'Frenzied Whelp'),
(221370, 2, 'Dreamspring Roguefeather'),
(221371, 2, 'Dreamspring Stormcaller'),
(221375, 2, 'Lost Daughter'),
(221391, 2, 'Slirena'),
(222789, 2, 'The Giant'),
(235892, 2, 'Prince Halanox'),
(235906, 8, 'Elder Bramblesnap'),
(236867, 8, 'Legashi Soulstealer'),
(236874, 2, 'Legashi Hellraiser'),
(239831, 2, 'Saria Fairmoon'),
(239939, 2, 'Lord Sarthiss'),
(243815, 2, 'Sebelia'),
(244425, 2, 'Barkskin Matriarch'),
(244512, 2, 'Ortak Lomgok'),
(244517, 2, 'Sefira Everbright'),
(246668, 8, 'Kirin Tor Wizard'),
(246704, 8, 'Grindle Firespark'),
(246756, 8, 'Timothy Jones'),
(246792, 8, 'Edward Egan'),
(246793, 8, 'Patricia Egan'),
(246794, 8, 'Dorothy Egan'),
(247006, 2, 'Lieutenant Suncrest'),
(247015, 2, 'Vek''zol'),
(247126, 8, 'Atrexis the Grave Knight'),
(247195, 2, 'Withermaw'),
(247209, 2, 'Elder Shaman Bloodmane'),
(247231, 2, 'Unbound Spirit'),
(247234, 2, 'Varrox Bleakhoof'),
(247235, 8, 'Legashi Subjugator'),
(247248, 8, 'Legashi Summoner'),
(247412, 2, 'Mopes'),
(248278, 2, 'Croaky'),
(248755, 8, 'Lumina Windsinger'),
(248765, 2, 'Elder Bramblesnap'),
(249220, 2, 'Wormwing Harpy'),
(249221, 2, 'Wormwing Windwitch'),
(249222, 4, 'Wormwing Ambusher'),
(249228, 2, 'Fleshflay Ravener'),
(249230, 2, 'Defiling Hound'),
(249235, 2, 'Kaylaena Springwhisper'),
(249236, 2, 'Doomguard'),
(249491, 2, 'Mountain Squallclimber'),
(249549, 2, 'Fenwick Togglespring'),
(249551, 2, 'Blackthorne Cultist'),
(249968, 8, 'Hnaz Blunderflame'),
(251890, 2, 'Tyrus Blackhorn'),
(252096, 8, 'Deadwood Fel-Tender'),
(252116, 2, 'Deadwood Totemic'),
(252695, 8, 'Pylon Protector'),
(253274, 8, 'Magram Necrokhan'),
(253310, 2, 'Windshaper Shaman'),
(253471, 8, 'Mordent Evenshade'),
(254131, 2, 'Skylord Omnuron'),
(254560, 8, 'Twilight Shadowmancer'),
(254644, 2, 'Personal Survival Pack'),
(254656, 8, 'Magister Kirandis'),
(255247, 8, 'Swarming Imp'),
(255262, 8, 'Alcaz Chaplain'),
(255271, 8, 'Defias Truthfinder'),
(255276, 4, 'Defias Mercenary'),
(255364, 8, 'Renegade Conjurer'),
(255366, 2, 'Molten Servitor'),
(255367, 2, 'Frozen Servitor'),
(255369, 2, 'Arcane Servitor'),
(255373, 2, 'Strashaz Enchantress'),
(255597, 8, 'Father Tuttle'),
(255702, 2, 'Blazeroar'),
(255775, 8, 'Butterfly'),
(255849, 8, 'Bolder''ok Magus'),
(255997, 2, 'Tidemistress Ca''zass'),
(256222, 2, 'Ketharas'),
(256236, 2, 'The Questioner'),
(256626, 2, 'Fennar Mossmane'),
(256627, 2, 'Elder Mistpaw'),
(256629, 2, 'Dala Fairmaw'),
(256646, 2, 'Osi Mistpaw'),
(256650, 2, 'Elder Pinespeaker'),
(256660, 2, 'Thobon Sapclaw'),
(256710, 8, 'Tran''gul'),
(256795, 4, 'Twilight Fanatic'),
(256798, 2, 'Twilight Neophyte'),
(257016, 4, 'Katerina the Cleaner'),
(257753, 2, 'Curious Crow'),
(257808, 2, 'Braldir Ashmantle'),
(258043, 2, 'Norric Lochthane'),
(258264, 2, 'Depraved Owlbeast'),
(258380, 4, 'Caitir Flinthew'),
(258508, 2, 'Blackmaw Shaman'),
(258516, 2, 'Blackmaw Druid'),
(258668, 8, 'Legashi Ritualist'),
(258908, 8, 'Noruu'),
(259096, 2, 'Cenarion Warden'),
(259287, 8, 'Melanie Sable'),
(259620, 8, 'Lumina Windsinger'),
(259695, 4, 'Renalard'),
(259897, 2, 'Old Fire-Eye'),
(260093, 2, 'Garen Largo'),
(260148, 2, 'Scourge Reanimator'),
(260422, 8, 'Ashen Acolyte'),
(260440, 2, 'Brashann Grimdark'),
(260443, 2, 'Dazka Shadowsleep'),
(260444, 2, 'Tyaeha Darkoath'),
(260661, 2, 'Suma Mossmane'),
(260818, 2, 'Frezzlie Popwhiz'),
(260825, 2, 'Phoebe Highfeather'),
(260826, 4, 'Zarrat Wormwing'),
(260873, 8, 'Dudd Fizzlescroll'),
(261770, 2, 'Azurepetal Trapper'),
(261779, 2, 'Tar Walker'),
(261781, 2, 'Tar Crawler'),
(261812, 2, 'Thunderhoof'),
(261968, 2, 'Azurepetal Sporecaller'),
(262469, 2, 'Tuu''li'),
(262473, 2, 'Cinderscale Whelp'),
(263071, 2, 'Blademaster Kaijo'),
(263406, 8, 'Elaena Moonwhisper'),
(263455, 8, 'Bal''mog'),
(264306, 2, 'Awakened Fel Ash Slime'),
(264473, 2, 'Highfeather Maverick'),
(264508, 2, 'Blackthorne Courier'),
(264521, 2, 'Daythor Brellan'),
(264570, 2, 'Blackthorne Adept'),
(264795, 8, 'Marn Euhorn'),
(265026, 2, 'Murkborn Elemental'),
(265347, 2, 'Bhalir Firebrew'),
(265348, 2, 'Agriel Firebrew'),
(265788, 8, 'Kal''tinzan'),
(265862, 8, 'Enho Runehoof'),
(266803, 8, 'Quintus Wainworth'),
(267113, 2, 'Marrosis'),
(267125, 2, 'Fleshflayer Ravener'),
(267158, 2, 'Jereman'),
(267182, 2, 'Ve''han Talongrasp'),
(267308, 2, 'Razormane Flesheater'),
(267439, 2, 'Doomguard Xarkul'),
(268044, 2, 'Loren Ravenlock'),
(268168, 2, 'Lisbael Highfeather'),
(268423, 8, 'Zalfan Moonshadow'),
(268605, 2, 'Kuramaa'),
(268705, 8, 'Aka''rai'),
(268864, 8, 'Legashi Plaguebringer'),
(269104, 2, 'Moontouched Wanderer'),
(269111, 2, 'Gortek the Apprentice'),
(269175, 8, 'Carnivorous Weed'),
(269695, 2, 'Cady Lloydriel'),
(269756, 8, 'Malevolent Mirage'),
(270191, 2, 'Fallen Skyborne'),
(270192, 2, 'Drowned Skyborne'),
(270263, 2, 'Farseer Maret Firetend'),
(270451, 2, 'Executor Asharell'),
(270571, 2, 'Donald Armstrong'),
(270667, 2, 'Farholde Priest'),
(270772, 8, 'Witch Doctor Ti''ik'),
(271007, 8, 'Interrogator Ravenwing'),
(271322, 8, 'Essene Villard'),
(271587, 2, 'Frosthowl'),
(271698, 2, 'Restless Spirit'),
(271742, 8, 'Abbot Schuncke'),
(271780, 4, 'Defias Mercenary'),
(272046, 2, 'Witchmother Arysa'),
(272116, 2, 'Xethorr the Wicked'),
(272260, 4, 'Lost Stalker'),
(272307, 8, 'Legashi Satyr'),
(272420, 8, 'Gal''nok'),
(274786, 8, 'Pollero Rene'),
(274911, 2, 'Eshka P''ari'),
(275174, 2, 'Blackthorne Priest'),
(275663, 2, 'Spitelash Attendant'),
(275811, 2, 'Pal''juh'),
(276009, 2, 'Avala'),
(277474, 2, 'Blackmaw Devotee');
DELETE u FROM `everlake_uc` u
WHERE NOT EXISTS (SELECT 1 FROM `creature_template` t WHERE t.`entry` = u.`entry` AND t.`unit_class` = 1)
   OR EXISTS (SELECT 1 FROM `creature_classic_stats` s WHERE s.`entry` = u.`entry`);
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `k2`, `k3`, `k4`, `file`, `note`)
SELECT 'creature_template', u.`entry`, 0, 0, 108, @EVERLAKE_FILE, CONCAT('unit_class 1 -> ', u.`cls`, ' (Icy Veins live class)') FROM `everlake_uc` u;
UPDATE `creature_template` t JOIN `everlake_uc` u ON u.`entry` = t.`entry` SET t.`unit_class` = u.`cls` WHERE t.`unit_class` = 1;
DROP TEMPORARY TABLE `everlake_uc`;

COMMIT;


-- ===== Everlake 2026_11_29_109_world_everlake_loot_rates_on_live_4.sql =====
-- Loot chances far from live where both live sources agree: fourth pass.
-- 2026_11_29_109_world_everlake_loot_rates_on_live_4.sql: written by hand, not tried in game (2026-11-29).
--
-- Rechecked after 2026_11_28_122 with its rule: every spawned creature's own loot rows (GroupId 0, not QuestRequired, on a
-- table no other creature uses) against Wowhead Forever's drop counts, where the item dropped 20 or more times in 200 or
-- more kills: 29,203 rows compared, 25,984 within half to twice live. Of the rest, 1,670 are at least half a percentage
-- point off, and 23 of those are confirmed by Icy Veins' recorded chance (within 0.6 to 1.6 of Wowhead's); most of them
-- on pages the tracker crawled after 2026_11_28_122. Here 19 rows on 14 creatures: the Outcast Marauder's two drops at
-- 100% (live 22% and 25%); Forever's undead camp mobs (Skeleton, Shrieking Banshee, Mangled Cadaver, Stone Watcher,
-- Plague Ghoul, Fallen Berserker, Living Monstrosity, Flesh Golem, Fallen Necromancer), 12 of whose 13 rows live gives
-- less often; the Angerclaw Bear, Mangled Cadaver 10382 and Grimmaw; and the Son of Arugal (1% where live gives 0.24%).
-- Left out: the Blackmaw Hold items (249695, 273050), whose rates come from its own loot design, and rows Icy Veins
-- does not confirm.
-- A row changes only while its chance is still what this file expects. Every change is recorded in everlake_import_rows.
-- Never edit this file once it is deployed: a later fix is a new file. Running it again changes nothing.

DROP TEMPORARY TABLE IF EXISTS `IF`;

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
SET @EVERLAKE_FILE := '2026_11_29_109_world_everlake_loot_rates_on_live_4.sql';

START TRANSACTION;

-- loot table, item, chance now, live's, drops, kills
DROP TEMPORARY TABLE IF EXISTS `everlake_lr`;
DROP TEMPORARY TABLE IF EXISTS `everlake_lr`;
CREATE TEMPORARY TABLE `everlake_lr` (`loot` INT UNSIGNED NOT NULL, `item` INT UNSIGNED NOT NULL, `old` FLOAT NOT NULL, `new` FLOAT NOT NULL,
  `drops` INT UNSIGNED NOT NULL, `kills` INT UNSIGNED NOT NULL, PRIMARY KEY (`loot`, `item`));
INSERT INTO `everlake_lr` (`loot`, `item`, `old`, `new`, `drops`, `kills`) VALUES
(2529, 248705, 1.01, 0.241, 31, 12863),
(8956, 11515, 10.43, 5.205, 85, 1633),
(10382, 8948, 6.67, 2.961, 151, 5100),
(14429, 818, 7.11, 1.299, 23, 1771),
(250618, 4567, 0.764, 0.250, 71, 28451),
(250620, 1812, 2, 0.955, 23, 2409),
(250620, 1814, 3, 0.913, 22, 2409),
(250623, 858, 0.455, 1.119, 39, 3485),
(250629, 1206, 5.882, 1.143, 21, 1838),
(250629, 1812, 2.353, 1.088, 20, 1838),
(250630, 1766, 1.188, 0.453, 29, 6405),
(250630, 6558, 0.95, 0.359, 23, 6405),
(250656, 2974, 1.695, 0.646, 21, 3252),
(250689, 286978, 2.174, 1.060, 25, 2358),
(254284, 1645, 100, 21.971, 243, 1106),
(254284, 4338, 100, 24.593, 272, 1106),
(255109, 955, 1.211, 0.557, 33, 5927),
(255109, 9786, 1.211, 0.388, 23, 5927),
(255964, 1510, 1.202, 0.221, 20, 9043);
DELETE x FROM `everlake_lr` x
WHERE NOT EXISTS (SELECT 1 FROM `creature_loot_template` l WHERE l.`Entry` = x.`loot` AND l.`ItemType` = 0 AND l.`Item` = x.`item`
                  AND l.`GroupId` = 0 AND l.`QuestRequired` = 0 AND ABS(l.`Chance` - x.`old`) < 0.001)
   OR EXISTS (SELECT 1 FROM `creature_template_difficulty` d WHERE d.`LootID` = x.`loot` AND d.`Entry` <> x.`loot`);
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `k2`, `k3`, `k4`, `file`, `note`)
SELECT 'creature_loot_template', x.`loot`, 0, x.`item`, 109, @EVERLAKE_FILE,
       CONCAT('Chance ', x.`old`, ' -> ', x.`new`, ' (Wowhead Forever ', x.`drops`, '/', x.`kills`, ', Icy Veins agrees)')
FROM `everlake_lr` x;
UPDATE `creature_loot_template` l JOIN `everlake_lr` x ON x.`loot` = l.`Entry` AND x.`item` = l.`Item`
SET l.`Chance` = x.`new`
WHERE l.`ItemType` = 0 AND l.`GroupId` = 0 AND l.`QuestRequired` = 0 AND ABS(l.`Chance` - x.`old`) < 0.001;
DROP TEMPORARY TABLE `everlake_lr`;

COMMIT;


-- ===== Everlake 2026_11_29_110_world_everlake_creature_factions_on_live_2.sql =====
-- Creatures whose faction makes them neutral where live has them hostile or friendly: second pass.
-- 2026_11_29_110_world_everlake_creature_factions_on_live_2.sql: written by hand, not tried in game (2026-11-29).
--
-- Rechecked after 2026_11_28_105 with its rule: a creature changes only when its realm faction template differs from
-- NorgannonDB's (the template live Forever gives it), the two templates react differently to an Alliance and a Horde
-- player (FactionTemplate.db2 and Faction.db2), and NorgannonDB's template reacts as Wowhead Forever's "React" line says.
-- Of 330 spawned creatures whose template differs, 133 react the same either way, 44 have no React line, 43 do not
-- match Wowhead either way, and 11 pass. Changed here (10):
--   the Scourge Invasion's Argent Dawn NPCs (Keeper of the Rolls, Argent Emissary, Argent Dawn Paladin, Crusader and
--   Champion, Argent Quartermaster and Outfitter, and Guard Didier): the realm gives them the Argent Dawn's own faction,
--   so a player who has not earned Argent Dawn reputation sees them neutral; live has them friendly to everyone (35).
--   Death's Head Ward Keeper 4625 (153 -> 154) and the Hive'Zora Tunneler 11726 (311 -> 310): neutral on the realm,
--   hostile on live.
-- Left alone: the Stone Keeper 4857, whose Uldaman script sets its faction when it wakes; Anachronos 15192, as before.
-- Each row changes only while it still has the realm's old faction. Every changed creature is recorded in
-- everlake_import_rows. Never edit this file once it is deployed: a later fix is a new file. Running it again changes
-- nothing.

DROP TEMPORARY TABLE IF EXISTS `IF`;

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
SET @EVERLAKE_FILE := '2026_11_29_110_world_everlake_creature_factions_on_live_2.sql';

START TRANSACTION;

DROP TEMPORARY TABLE IF EXISTS `everlake_faction`;
DROP TEMPORARY TABLE IF EXISTS `everlake_faction`;
CREATE TEMPORARY TABLE `everlake_faction` (
  `entry` INT UNSIGNED NOT NULL PRIMARY KEY,
  `old_faction` INT UNSIGNED NOT NULL,
  `new_faction` INT UNSIGNED NOT NULL
);
INSERT INTO `everlake_faction` (`entry`, `old_faction`, `new_faction`) VALUES
(4625, 153, 154),     -- Death's Head Ward Keeper
(11726, 311, 310),    -- Hive'Zora Tunneler
(16226, 1624, 35),    -- Guard Didier
(16281, 814, 35),     -- Keeper of the Rolls
(16285, 814, 35),     -- Argent Emissary
(16395, 814, 35),     -- Argent Dawn Paladin
(16433, 814, 35),     -- Argent Dawn Crusader
(16434, 814, 35),     -- Argent Dawn Champion
(16786, 794, 35),     -- Argent Quartermaster
(16787, 814, 35);     -- Argent Outfitter

INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `k2`, `k3`, `k4`, `file`, `note`)
SELECT 'creature_template', x.`entry`, 0, 0, 110, @EVERLAKE_FILE,
       CONCAT('faction ', x.`old_faction`, ' -> ', x.`new_faction`, ' (NorgannonDB + Wowhead React)')
FROM `everlake_faction` x JOIN `creature_template` t ON t.`entry` = x.`entry` AND t.`faction` = x.`old_faction`;
UPDATE `creature_template` t JOIN `everlake_faction` x ON x.`entry` = t.`entry` AND t.`faction` = x.`old_faction`
SET t.`faction` = x.`new_faction`;
DROP TEMPORARY TABLE `everlake_faction`;

COMMIT;
