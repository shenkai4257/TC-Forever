-- WoW Forever: levelling quests kit 7 (Eastern Plaguelands): River Ends 7790 and Rapid Escape 8152, the start of the
-- Skyborne chain that goes on to Argent Arbiter 97986, Bleeding Edge 98109 and each side's ending (kit 2, 2026_12_03_62).
-- Live reuses both ids. Ours still had the old REUSE quests: 7790 with battlemaster givers and a PvP objective, and 8152 in
-- disables ("Deprecated quest: REUSE"), so no player could ever be offered Argent Arbiter (its PrevQuestID is 8152).
-- 7790 River Ends: the Fallen Skyborne (270191, already spawned by the Thondroril River) gives it; the Argent Wayfinder takes it.
-- 8152 Rapid Escape: the Argent Wayfinder gives it with the Mudsoaked Scrap (280504, start item and the objective); the Argent
-- Medic (16284) at Light's Hope takes it. Givers and enders: Wowhead Forever.
-- Argent Wayfinder 668183: quest giver object (type 2), display 128669 (Wowhead Forever), at Eastern Plaguelands 4.0 33.1
-- (Wowhead Forever map; players: "directly west of Terrorweb Tunnel"). x and y come from that map spot through the map scale
-- fitted on EG Link loot positions (the fit gives the Argent Medic 2614 and 16284 spawns to within 4 yards); the height is the
-- ground there, read on dev af179 (.gps, 55.949, area 2619 Thondroril River).
-- Not done: a Plague Eater (14711) pops up near the Wayfinder when River Ends is completed on live (players); how it is
-- triggered is not known, and it plays no part in the quests.
-- Quest records: EG Link quests.enUS (CC BY 4.0). Changed: picked and converted to our tables.
-- Safe to run again.
DELETE FROM `disables` WHERE `sourceType`=1 AND `entry` IN (7790,8152);
DELETE FROM `gameobject_template` WHERE `entry`=668183;
INSERT INTO `gameobject_template` (`entry`,`type`,`displayId`,`name`,`IconName`,`castBarCaption`,`unk1`,`size`,`Data0`,`Data1`,`Data2`,`Data3`,`Data4`,`Data5`,`Data6`,`Data7`,`Data8`,`Data9`,`Data10`,`Data11`,`Data12`,`Data13`,`Data14`,`Data15`,`Data16`,`Data17`,`Data18`,`Data19`,`Data20`,`Data21`,`Data22`,`Data23`,`Data24`,`Data25`,`Data26`,`Data27`,`Data28`,`Data29`,`Data30`,`Data31`,`Data32`,`Data33`,`Data34`,`ContentTuningId`,`RequiredLevel`,`AIName`,`ScriptName`,`StringId`,`VerifiedBuild`) VALUES
(668183,2,128669,'Argent Wayfinder','','','',1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,DEFAULT,DEFAULT,DEFAULT,71139);
DELETE FROM `gameobject` WHERE `guid`=48178000;
INSERT INTO `gameobject` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`position_x`,`position_y`,`position_z`,`orientation`,`rotation0`,`rotation1`,`rotation2`,`rotation3`,`spawntimesecs`,`animprogress`,`state`,`ScriptName`,`StringId`,`VerifiedBuild`) VALUES
(48178000,668183,0,139,2619,'0',0,0,0,-1,2742.7,-2428.5,55.949,0,0,0,0,1,120,255,1,'',NULL,71139);

-- 7790 River Ends: live reuses this old REUSE id: the Fallen Skyborne by the Thondroril River gives it, the Argent Wayfinder west of Terrorweb Tunnel takes it (Wowhead Forever); no objectives in the live record
DELETE FROM `quest_template` WHERE `ID`=7790;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardDisplaySpell1`,`RewardSpell`,`StartItem`,`Flags`,`AllowableRaces`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`RewardFactionID2`,`RewardFactionValue2`,`RewardFactionOverride2`,`RewardFactionID3`,`RewardFactionValue3`,`RewardFactionOverride3`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (7790,2,139,0,8152,1,1.0,0,1.0,0,0,0,0,18446744073709551615,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'River Ends','Look for the cause of the Skyborne struggle along Thondroril River.','A grisly scene, these two elves appear to have died locked in combat to the end. What could have brought such viciousness to their normally reserved demeanor?\n\nTheir bags and equipment are strewn along the shore. Was it a deal gone bad? A rival''s ambush?\n\nSearch the source of the river for clues to the demise that was washed downstream.','','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=7790;
DELETE FROM `quest_template_addon` WHERE `ID`=7790;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`NextQuestID`,`ExclusiveGroup`,`RequiredSkillID`,`RequiredSkillPoints`,`SpecialFlags`) VALUES (7790,0,0,0,0,0,0,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=7790;
DELETE FROM `quest_classic_level` WHERE `ID`=7790;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (7790,57,53,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=7790;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (7790,2,57);
DELETE FROM `creature_queststarter` WHERE `quest`=7790;
DELETE FROM `gameobject_queststarter` WHERE `quest`=7790;
DELETE FROM `creature_questender` WHERE `quest`=7790;
DELETE FROM `gameobject_questender` WHERE `quest`=7790;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (270191,7790,0);
INSERT INTO `gameobject_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (668183,7790,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (270191);
DELETE FROM `quest_objectives_locale` WHERE `QuestId`=7790; -- old REUSE objective text ("Defeat Warsong Mill")

-- 8152 Rapid Escape: live reuses this old REUSE id: the Argent Wayfinder gives it with the Mudsoaked Scrap (start item and objective), the Argent Medic at Light's Hope takes it and gives Argent Arbiter 97986 next (Wowhead Forever)
DELETE FROM `quest_template` WHERE `ID`=8152;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardDisplaySpell1`,`RewardSpell`,`StartItem`,`Flags`,`AllowableRaces`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`RewardFactionID2`,`RewardFactionValue2`,`RewardFactionOverride2`,`RewardFactionID3`,`RewardFactionValue3`,`RewardFactionOverride3`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (8152,2,139,0,97986,3,1.0,0,1.0,0,0,280504,0,18446744073709551615,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Rapid Escape','Travel to Light''s Hope Chapel and ask somebody about the waterlogged clues you found.','The volume of water flowing across the rocks below the falls makes it easy to lose your footing. Its source must be the violently coursing rapids pouring into the Plaguelands.\n\nDistinctly elvish regalia and equipment seem to be scattered amidst the watery death.\n\nYou take the silver-trimmed scrap of dark cloth and the broken elven weapon hilt in your pack. Somebody at Light''s Hope Chapel might know more about elf activity in these lands.','','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=8152;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES (477443,8152,1,0,0,280504,1,0,1,NULL,71139);
DELETE FROM `quest_template_addon` WHERE `ID`=8152;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`NextQuestID`,`ExclusiveGroup`,`RequiredSkillID`,`RequiredSkillPoints`,`SpecialFlags`) VALUES (8152,0,0,7790,0,0,0,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=8152;
DELETE FROM `quest_classic_level` WHERE `ID`=8152;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (8152,57,53,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=8152;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (8152,2,57);
DELETE FROM `creature_queststarter` WHERE `quest`=8152;
DELETE FROM `gameobject_queststarter` WHERE `quest`=8152;
DELETE FROM `creature_questender` WHERE `quest`=8152;
DELETE FROM `gameobject_questender` WHERE `quest`=8152;
INSERT INTO `gameobject_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (668183,8152,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (16284,8152,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (16284);
UPDATE `quest_template_addon` SET `ProvidedItemCount`=1 WHERE `ID`=8152;
