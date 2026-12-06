-- WoW Forever world data from Everlake, 2 December (buildthehomelab/wow-everlake-world-data 6f25490 + ab00bb9, GPL-3.0, used with
-- credit and thanks). Their sources: Wowhead Forever, ForeverDB.net, EG Link (CC BY 4.0, Efficient Games) and QuestieDB (GPL-3.0).
--  * Quest givers nobody could talk to: some Everlake NPC spawns we took (2026_11_20_96, guids 920000000-920999999) carry npcflag 0,
--    which replaces the template's quest giver flag. NULL makes the spawn use its template. Only rows still at the import's 0 change.
--  * Field of Honor: Week 5 (96916), new in client 71139: Wowhead Forever texts/rewards, objective = client criteria tree 229470
--    (Kills in Arathi Basin, as Weeks 1/3/4), giver/ender 267525 from ForeverDB.net. INFERRED: objective id 475014.
--  * One Forever item each for six rares (Wowhead Forever drop counts, few kills, so the chances are rough; Questie agrees).
--  * Money in Big Bag o' Gold and Jang's three coin bags, which opened empty (Wowhead averages; the middle bag's range INFERRED).
--  * Message in a Bottle 274974: Jang 15078 has not sold it on live since 15 November 2026 (Wowhead).
-- Left out: their Chogg'Zac spawn (ours stands in his cave since 2026_11_30_88), their Grant's Shield / Silvia's Sword change (ours
-- follows the live record, 2026_11_21_73 / 2026_11_22_60), Furze (in dec1hf-1203), their row log table, and their 2 Dec stand-in crate
-- for Lost in Transit (made up). Each part only touches rows still in the state it expects, so it is safe to run twice.

-- Quest givers nobody could talk to
UPDATE `creature` c JOIN `creature_template` t ON t.`entry` = c.`id`
SET c.`npcflag` = NULL
WHERE c.`guid` BETWEEN 920000000 AND 920999999 AND c.`npcflag` = 0 AND (t.`npcflag` & 2) <> 0 AND c.`id` IN (
  219, 205153, 214529, 217300, 217412, 218229, 218230, 221269, 221587, 222478, 222856, 222857,
  228216, 235906, 235909, 236573, 236770, 237007, 239831, 244425, 247449, 249853, 249855, 253097,
  253527, 254357, 254644, 254674, 254770, 254775, 255009, 255038, 255191, 255305, 255678, 256626,
  256627, 256629, 256646, 256650, 256660, 258048, 260271, 260383, 260390, 260391, 260661, 262024,
  262041, 262072, 262294, 262379, 263316, 265375, 266593, 266847, 268606, 268992, 270438, 270723,
  270727, 270919, 278305);

-- Captain Aransas, Nami, two Veterans of the Third War and Ugbert
UPDATE `creature` c JOIN `creature_template` t ON t.`entry` = c.`id`
SET c.`unit_flags` = NULL
WHERE c.`guid` BETWEEN 920000000 AND 920999999 AND c.`unit_flags` = 0 AND t.`unit_flags` <> 0
  AND c.`id` IN (218229, 228216, 255191, 255305, 270919);

START TRANSACTION;


-- Field of Honor: Week 5
SET @everlake_add := (
    NOT EXISTS (SELECT 1 FROM `quest_template` WHERE `ID` = 96916)
    AND NOT EXISTS (SELECT 1 FROM `quest_objectives` WHERE `ID` = 475014 OR `QuestID` = 96916)
    AND EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = 267525)
);
INSERT INTO `quest_template` (`ID`, `QuestType`, `QuestSortID`, `RewardXPMultiplier`, `RewardMoneyMultiplier`,
    `RewardArtifactXPMultiplier`, `Flags`, `RewardCurrencyID1`, `RewardCurrencyQty1`, `RewardCurrencyID2`, `RewardCurrencyQty2`,
    `AcceptedSoundKitID`, `CompleteSoundKitID`, `AllowableRaces`, `Expansion`, `LogTitle`, `LogDescription`, `QuestDescription`,
    `VerifiedBuild`)
SELECT 96916, 2, 3358, 1, 1, 1, 36700160, 1792, 300, 3468, 75000, 890, 878, 18446744073709551615, -2,
    'Field of Honor: Week 5', 'Kill 25 players of the enemy faction in Arathi Basin.',
    'Different scenery, same wetwork. Let''s test your, uh... consistency.', 0
WHERE @everlake_add;
INSERT INTO `quest_objectives` (`ID`, `QuestID`, `Type`, `Order`, `StorageIndex`, `ObjectID`, `Amount`, `Flags`, `Visible`,
    `Description`, `VerifiedBuild`)
SELECT 475014, 96916, 14, 0, 0, 229470, 1, 32, 1, 'Kill 25 players in Arathi Basin', 0 WHERE @everlake_add;
INSERT INTO `quest_classic_level` (`ID`, `QuestLevel`, `MinLevel`, `MaxLevel`)
SELECT 96916, 60, 60, 0 WHERE @everlake_add AND NOT EXISTS (SELECT 1 FROM `quest_classic_level` WHERE `ID` = 96916);
INSERT INTO `quest_template_classic_level` (`ID`, `LevelType`, `QuestLevel`)
SELECT 96916, 2, 60 WHERE @everlake_add AND NOT EXISTS (SELECT 1 FROM `quest_template_classic_level` WHERE `ID` = 96916);
INSERT INTO `creature_queststarter` (`id`, `quest`, `VerifiedBuild`)
SELECT 267525, 96916, 0 WHERE @everlake_add AND NOT EXISTS (SELECT 1 FROM `creature_queststarter` WHERE `id` = 267525 AND `quest` = 96916);
INSERT INTO `creature_questender` (`id`, `quest`, `VerifiedBuild`)
SELECT 267525, 96916, 0 WHERE @everlake_add AND NOT EXISTS (SELECT 1 FROM `creature_questender` WHERE `id` = 267525 AND `quest` = 96916);

-- One Forever item each for six rares
DROP TEMPORARY TABLE IF EXISTS `everlake_tg`;
CREATE TEMPORARY TABLE `everlake_tg` (`creature` INT UNSIGNED NOT NULL, `item` INT UNSIGNED NOT NULL, `chance` FLOAT NOT NULL,
    `note` VARCHAR(120) NOT NULL, PRIMARY KEY (`creature`)) ENGINE=InnoDB;
INSERT INTO `everlake_tg` (`creature`, `item`, `chance`, `note`) VALUES
(1838, 278570, 25, 'Scarlet Interrogator: Mardenholde Armbands, Wowhead 1 of 4'),
(2751, 282551, 11.11, 'War Golem: Golem Fist, Wowhead 1 of 9'),
(2850, 282557, 50, 'Broken Tooth: Broken Tooth''s Flayed Hide, Wowhead 1 of 2'),
(9602, 282071, 25, 'Hahk''Zor: Shin Slicers, Wowhead 1 of 4'),
(10196, 284257, 50, 'General Colbatann: Icesworn Decapitator, Wowhead 2 of 4'),
(14474, 286590, 50, 'Zora: Silithid Queen''s Husk, Wowhead 1 of 2');
DELETE g FROM `everlake_tg` g
WHERE EXISTS (SELECT 1 FROM `creature_loot_template` l WHERE l.`Entry` = g.`creature` AND l.`Item` = g.`item`)
   OR NOT EXISTS (SELECT 1 FROM `creature_template_difficulty` d
                  WHERE d.`Entry` = g.`creature` AND d.`DifficultyID` = 0 AND d.`LootID` = g.`creature`)
   OR EXISTS (SELECT 1 FROM `creature_template_difficulty` d WHERE d.`LootID` = g.`creature` AND d.`Entry` <> g.`creature`);
INSERT INTO `creature_loot_template` (`Entry`, `ItemType`, `Item`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`,
    `MaxCount`, `Comment`)
SELECT `creature`, 0, `item`, `chance`, 0, 1, 0, 1, 1, 'Wowhead 2026-12-02 (few kills)' FROM `everlake_tg`;
DROP TEMPORARY TABLE `everlake_tg`;

-- Money in the bags: Big Bag o' Gold, Handful of Coins, Small Bag of Coins, Hefty Sack of Coins
INSERT IGNORE INTO `item_template_addon` (`Id`) VALUES (243299), (276278), (276279), (276280);
UPDATE `item_template_addon` SET `MinMoneyLoot` = 50000, `MaxMoneyLoot` = 50000
WHERE `Id` = 243299 AND `MinMoneyLoot` = 0 AND `MaxMoneyLoot` = 0;
UPDATE `item_template_addon` SET `MinMoneyLoot` = 62, `MaxMoneyLoot` = 234
WHERE `Id` = 276278 AND `MinMoneyLoot` = 0 AND `MaxMoneyLoot` = 0;
UPDATE `item_template_addon` SET `MinMoneyLoot` = 658, `MaxMoneyLoot` = 864
WHERE `Id` = 276279 AND `MinMoneyLoot` = 0 AND `MaxMoneyLoot` = 0;
UPDATE `item_template_addon` SET `MinMoneyLoot` = 1316, `MaxMoneyLoot` = 1726
WHERE `Id` = 276280 AND `MinMoneyLoot` = 0 AND `MaxMoneyLoot` = 0;

-- Message in a Bottle
DELETE FROM `npc_vendor` WHERE `entry` = 15078 AND `item` = 274974 AND `ExtendedCost` = 11646;

COMMIT;
