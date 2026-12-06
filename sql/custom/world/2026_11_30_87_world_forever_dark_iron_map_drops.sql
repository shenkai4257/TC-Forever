-- Dark Iron Map 274268 (starts 96391 Underground Map) did not drop from the Dark Iron Spies (BUGS-ALL 495, whatswrongus 11-30).
-- 2026_10_24_50 let it drop only while Nip 'Em in the Bud 96390 was in the log or done (from the wiki), at a placeholder 20%, and
-- only from the spies 6123. Live (Wowhead Forever item=274268, read 2026-11-30): dropped by Captain Beld 6124 531 of 1246 kills
-- (42.6%) and the Dark Iron Spy 6123 4129 of 24993 (16.5%); comment 2026-09-25 "the map will drop regardless of whether you are on
-- that quest"; EG Link 70862 loot.json (CC BY 4.0) saw it from Beld too. So it drops for everyone, from both, at Wowhead's rates
-- (the method of 2026_11_20_81 for quest-starting items: drops / kills). The core already stops a quest-starting item dropping once
-- its quest is taken or done; the two "Underground Map not taken / not done" conditions stay, the 96390 ones go. Safe to run again.

DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=1 AND `SourceGroup`=6123 AND `SourceEntry`=274268;
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=1 AND `SourceEntry`=274268
    AND `SourceGroup` IN (SELECT `LootID` FROM `creature_template_difficulty` WHERE `Entry` IN (6123,6124) AND `DifficultyID`=0);

DELETE FROM `creature_loot_template` WHERE `ItemType`=0 AND `Item`=274268
    AND `Entry` IN (SELECT `LootID` FROM `creature_template_difficulty` WHERE `Entry` IN (6123,6124) AND `DifficultyID`=0);
DELETE FROM `creature_loot_template` WHERE `ItemType`=0 AND `Item`=274268 AND `Entry`=6123;
UPDATE `creature_template_difficulty` SET `LootID`=`Entry` WHERE `Entry` IN (6123,6124) AND `DifficultyID`=0 AND `LootID`=0;
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`)
SELECT d.`LootID`,0,274268,16.52,0,1,0,1,1,'Wowhead WoW Forever 4129/24993' FROM `creature_template_difficulty` d WHERE d.`Entry`=6123 AND d.`DifficultyID`=0;
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`)
SELECT d.`LootID`,0,274268,42.62,0,1,0,1,1,'Wowhead WoW Forever 531/1246' FROM `creature_template_difficulty` d WHERE d.`Entry`=6124 AND d.`DifficultyID`=0;

INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,
    `ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`)
SELECT 1,d.`LootID`,274268,0,0,9,0,96391,0,0,1,0,0,'','Dark Iron Map - Underground Map is not taken'
FROM `creature_template_difficulty` d WHERE d.`Entry` IN (6123,6124) AND d.`DifficultyID`=0
UNION ALL
SELECT 1,d.`LootID`,274268,0,0,8,0,96391,0,0,1,0,0,'','Dark Iron Map - Underground Map is not turned in'
FROM `creature_template_difficulty` d WHERE d.`Entry` IN (6123,6124) AND d.`DifficultyID`=0;
