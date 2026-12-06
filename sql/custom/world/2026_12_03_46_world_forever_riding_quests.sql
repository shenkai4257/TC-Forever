-- Riding quests of the 1.60 first-mount family that live has and our realm lacked (gap list gapfind-1203, group B):
--   Learning to Ride: 97018 dwarf, 97188 gnome, 97074 night elf, 97194 orc, 97200 troll, 97204 tauren, 97205 Skyborne.
--   Your first mount: 97017 ram, 97046 mechanostrider, 95511 saber, 96982 kodo, 97045 horse (Elwynn).
-- Each Learning to Ride is given by the race's riding trainer and taken by its mount vendor (the vendor names the trainer in
-- the quest text; objective: learn Apprentice Riding, the client's criteria tree); each first-mount quest is given and taken by
-- the mount vendor, who offers the choice of three or four mounts after you have looked at the riding mounts in the stable.
-- This is how the realm's own 97170 (human) and 97203 (undead) already work.
-- Quest records (texts, flags, races, objectives with their live ids, reward choices, reputation): EG Link (Efficient Games,
-- CC BY 4.0), live build 71139. Givers and takers: Wowhead WoW Forever quest pages (read 3 Dec 2026).
-- Your first mount quests join ExclusiveGroup 97171 with the realm's other first-mount quests (one free first mount; the group
-- comes from Questie, 2026_11_22_39). No reward text: the data has none for these.
-- Not added: 99366 An Epic Ride (human): no giver is known (EG and Wowhead show only the taker).
-- Riding mounts the first-mount quests ask you to look at that had no spawn: Wowhead WoW Forever map pins turned into world
-- spots with the client's UiMapAssignment; height from the spawns beside them (ESTIMATED: stable floors are flat). Where
-- Wowhead pins two mounts on one spot, they stand 3.5-4 yd apart (ESTIMATED). Each spawn is only added if the realm has
-- none of that mount yet. GUIDs 48172013-48172021 (all-bugs block 48172000-48172099).
-- Safe to run again: every row is replaced by key.

-- ===== riding mounts with no spawn =====
DELETE FROM `creature` WHERE `guid`=48172013;
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`npcflag`,`unit_flags`,`unit_flags2`,`unit_flags3`,`ScriptName`,`StringId`,`VerifiedBuild`)
  SELECT 48172013,261529,1,0,0,'0',0,0,0,-1,0,0,10128.22,2531.96,1323.98,0,300,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,0 FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `creature` WHERE `id`=261529); -- Wowhead pin
DELETE FROM `creature` WHERE `guid`=48172014;
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`npcflag`,`unit_flags`,`unit_flags2`,`unit_flags3`,`ScriptName`,`StringId`,`VerifiedBuild`)
  SELECT 48172014,261578,1,0,0,'0',0,0,0,-1,0,0,10128.22,2536.2,1323.98,0,300,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,0 FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `creature` WHERE `id`=261578); -- Wowhead pin
DELETE FROM `creature` WHERE `guid`=48172015;
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`npcflag`,`unit_flags`,`unit_flags2`,`unit_flags3`,`ScriptName`,`StringId`,`VerifiedBuild`)
  SELECT 48172015,261579,1,0,0,'0',0,0,0,-1,0,0,10126.81,2527.73,1323.98,0,300,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,0 FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `creature` WHERE `id`=261579); -- Wowhead pin
DELETE FROM `creature` WHERE `guid`=48172016;
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`npcflag`,`unit_flags`,`unit_flags2`,`unit_flags3`,`ScriptName`,`StringId`,`VerifiedBuild`)
  SELECT 48172016,267475,0,0,0,'0',0,0,0,-1,0,0,-5535.17,-1349.92,398.664,0,300,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,0 FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `creature` WHERE `id`=267475); -- Wowhead pin
DELETE FROM `creature` WHERE `guid`=48172017;
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`npcflag`,`unit_flags`,`unit_flags2`,`unit_flags3`,`ScriptName`,`StringId`,`VerifiedBuild`)
  SELECT 48172017,267677,0,0,0,'0',0,0,0,-1,0,0,-9441.75,-1400.91,46.78,0,300,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,0 FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `creature` WHERE `id`=267677); -- Wowhead pin
DELETE FROM `creature` WHERE `guid`=48172018;
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`npcflag`,`unit_flags`,`unit_flags2`,`unit_flags3`,`ScriptName`,`StringId`,`VerifiedBuild`)
  SELECT 48172018,267683,0,0,0,'0',0,0,0,-1,0,0,-5459.65,-621.02,393.293,0,300,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,0 FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `creature` WHERE `id`=267683); -- Wowhead pin
DELETE FROM `creature` WHERE `guid`=48172019;
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`npcflag`,`unit_flags`,`unit_flags2`,`unit_flags3`,`ScriptName`,`StringId`,`VerifiedBuild`)
  SELECT 48172019,267688,0,0,0,'0',0,0,0,-1,0,0,-5449.58,-611.17,393.293,0,300,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,0 FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `creature` WHERE `id`=267688); -- Wowhead pin, 3.5 yd apart from 267684 (ESTIMATED)
DELETE FROM `creature` WHERE `guid`=48172020;
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`npcflag`,`unit_flags`,`unit_flags2`,`unit_flags3`,`ScriptName`,`StringId`,`VerifiedBuild`)
  SELECT 48172020,267687,0,0,0,'0',0,0,0,-1,0,0,-5456.58,-611.17,393.293,0,300,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,0 FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `creature` WHERE `id`=267687); -- Wowhead pin, 3.5 yd apart (ESTIMATED)
DELETE FROM `creature` WHERE `guid`=48172021;
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`npcflag`,`unit_flags`,`unit_flags2`,`unit_flags3`,`ScriptName`,`StringId`,`VerifiedBuild`)
  SELECT 48172021,267227,1,0,0,'0',0,0,0,-1,0,0,-2276.62,-396.98,-9.362,0,300,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,0 FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `creature` WHERE `id`=267227); -- Wowhead pin, 4 yd from the other two (ESTIMATED)
-- the two kodos the realm has on one spot (2026_11_05_99): White Riding Kodo 4 yd to the other side of the Grey one (ESTIMATED)
UPDATE `creature` SET `position_y`=-404.98 WHERE `guid`=26721600 AND `id`=267216 AND ABS(`position_y`+400.983)<0.01;
-- the four first-mount quests added 2026_11_12_16 (raptor, wolf, galestrider, skeletal horse) join the same one-free-mount group
UPDATE `quest_template_addon` SET `ExclusiveGroup`=97171 WHERE `ID` IN (96989,96994,96996,96997) AND `ExclusiveGroup`=0;

-- 97018 Learning to Ride (level 40, min 40, races 4): 4772 gives it, 1261 takes it
DELETE FROM `quest_template` WHERE `ID`=97018;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardChoiceItemID5`,`RewardChoiceItemQuantity5`,`RewardChoiceItemID6`,`RewardChoiceItemQuantity6`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES ('97018',2,1,0,0,0,1.0,0,1.0,0,1048576,0,0,0,4,0,0,0,0,0,0,0,0,0,0,0,0,47,2,0,'Learning to Ride','Learn the Apprentice Riding skill from Ultham Ironhorn.','Hello, $c! It would seem yer now seasoned enough as an adventurer for me ta teach ye how to ride a ram, for a fee o''course.\n\nVeron will provide ye with a free mount once ye have trained with me, and after you''ll be able to purchase any additional mounts ye would like. There are many creatures out in the world, and each requires their own riding skill, but ye will have to find trainers for each.\n\nSpeak ta me when you have enough coin, and I''ll teach ye all I know about riding rams.','','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=97018;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES (474788,97018,14,0,0,231888,1,0,1,'Learn: Apprentice Riding',71139);
DELETE FROM `quest_template_addon` WHERE `ID`=97018;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ExclusiveGroup`,`ProvidedItemCount`) VALUES (97018,0,0,0,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=97018;
DELETE FROM `quest_classic_level` WHERE `ID`=97018;
DELETE FROM `quest_template_classic_level` WHERE `ID`=97018;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (97018,40,40,0);
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (97018,2,40);
DELETE FROM `creature_queststarter` WHERE `quest`=97018;
DELETE FROM `gameobject_queststarter` WHERE `quest`=97018;
DELETE FROM `creature_questender` WHERE `quest`=97018;
DELETE FROM `gameobject_questender` WHERE `quest`=97018;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (4772,97018,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (1261,97018,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (4772,1261);

-- 97017 Your First Riding Ram (level 40, min 40, races 4): 1261 gives it, 1261 takes it
DELETE FROM `quest_template` WHERE `ID`=97017;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardChoiceItemID5`,`RewardChoiceItemQuantity5`,`RewardChoiceItemID6`,`RewardChoiceItemQuantity6`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES ('97017',2,1,0,0,3,1.0,0,1.0,0,1048576,0,0,0,4,5872,1,5864,1,5873,1,0,0,0,0,0,0,47,2,0,'Your First Riding Ram','Inspect the riding rams to choose your first mount.','Ah, it''s a big day fer ya I see; here for yer first ram are ye?\n\nThese rams are the most steadfast and sturdy in all of Azeroth. They''re fiercely protective of their rider. Aye, you''ll have a hard time finding a more stalwart companion for yer journeys.\n\nSo, you have an important choice to make. You and yer ram will traverse the world together so choose wisely! Not to worry lad, whatever choice you make will be the right one.\n\nGo see the rams and return to me when you''ve made yer choice.','','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=97017;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES (474758,97017,3,0,4,267474,1,0,1,'White Ram',71139),(474759,97017,3,1,5,267473,1,0,1,'Brown Ram',71139),(474760,97017,3,2,6,267475,1,0,1,'Gray Ram',71139);
DELETE FROM `quest_template_addon` WHERE `ID`=97017;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ExclusiveGroup`,`ProvidedItemCount`) VALUES (97017,0,0,0,97171,0);
DELETE FROM `quest_classic_money` WHERE `ID`=97017;
DELETE FROM `quest_classic_level` WHERE `ID`=97017;
DELETE FROM `quest_template_classic_level` WHERE `ID`=97017;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (97017,40,40,0);
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (97017,2,40);
DELETE FROM `creature_queststarter` WHERE `quest`=97017;
DELETE FROM `gameobject_queststarter` WHERE `quest`=97017;
DELETE FROM `creature_questender` WHERE `quest`=97017;
DELETE FROM `gameobject_questender` WHERE `quest`=97017;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (1261,97017,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (1261,97017,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (1261,1261);
UPDATE `creature_template` SET `npcflag`=`npcflag`|1 WHERE `entry` IN (267474,267473,267475);

-- 97188 Learning to Ride (level 40, min 40, races 64): 7954 gives it, 7955 takes it
DELETE FROM `quest_template` WHERE `ID`=97188;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardChoiceItemID5`,`RewardChoiceItemQuantity5`,`RewardChoiceItemID6`,`RewardChoiceItemQuantity6`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES ('97188',2,1,0,0,0,1.0,0,1.0,0,1048576,0,0,0,64,0,0,0,0,0,0,0,0,0,0,0,0,54,2,0,'Learning to Ride','Learn the Apprentice Riding skill from Binjy Featherwhistle.','Greetings, $c! You are now seasoned enough as an adventurer for me to teach you how to pilot a mechanostrider, for a fee of course.\n\nMilli will provide you with a free mount once you have trained with me, and after you will be able to purchase any additional mounts you would like. There are many creatures out in the world, and each requires their own riding skill, but you will have to find trainers for each.\n\nSpeak to me when you have enough gold, and I will teach you about riding mechanostriders!','','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=97188;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES (475341,97188,14,0,0,231900,1,0,1,'Learn: Apprentice Riding',71139);
DELETE FROM `quest_template_addon` WHERE `ID`=97188;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ExclusiveGroup`,`ProvidedItemCount`) VALUES (97188,0,0,0,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=97188;
DELETE FROM `quest_classic_level` WHERE `ID`=97188;
DELETE FROM `quest_template_classic_level` WHERE `ID`=97188;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (97188,40,40,0);
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (97188,2,40);
DELETE FROM `creature_queststarter` WHERE `quest`=97188;
DELETE FROM `gameobject_queststarter` WHERE `quest`=97188;
DELETE FROM `creature_questender` WHERE `quest`=97188;
DELETE FROM `gameobject_questender` WHERE `quest`=97188;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (7954,97188,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (7955,97188,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (7954,7955);

-- 97046 Your First Mechanostrider (level 40, min 40, races 64): 7955 gives it, 7955 takes it
DELETE FROM `quest_template` WHERE `ID`=97046;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardChoiceItemID5`,`RewardChoiceItemQuantity5`,`RewardChoiceItemID6`,`RewardChoiceItemQuantity6`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES ('97046',2,1,0,0,3,1.0,0,1.0,0,1048576,0,0,0,64,8563,1,8595,1,13321,1,13322,1,0,0,0,0,54,2,0,'Your First Mechanostrider','Inspect the riding mechanostriders to choose your first mount.','Salutations! I see today is a big day indeed; today you will synchronize your biometrics to the rider detection protocol of your first mechanostrider! This protocol will help the strider distinguish you from other possible riders.\n\nAs such, you have an important choice to make. You and your strider will traverse the world together so choose wisely! Fear not, whatever choice you make will be the correct one.\n\nGo examine the mechanostriders and return to me when you have made your choice.','','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=97046;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES (474891,97046,3,0,0,267688,1,0,1,'Unpainted Mechanostrider',71139),(474892,97046,3,1,1,267684,1,0,1,'Green Mechanostrider',71139),(474893,97046,3,2,2,267687,1,0,1,'Blue Mechanostrider',71139),(474896,97046,3,3,3,267683,1,0,1,'Red Mechanostrider',71139);
DELETE FROM `quest_template_addon` WHERE `ID`=97046;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ExclusiveGroup`,`ProvidedItemCount`) VALUES (97046,0,0,0,97171,0);
DELETE FROM `quest_classic_money` WHERE `ID`=97046;
DELETE FROM `quest_classic_level` WHERE `ID`=97046;
DELETE FROM `quest_template_classic_level` WHERE `ID`=97046;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (97046,40,40,0);
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (97046,2,40);
DELETE FROM `creature_queststarter` WHERE `quest`=97046;
DELETE FROM `gameobject_queststarter` WHERE `quest`=97046;
DELETE FROM `creature_questender` WHERE `quest`=97046;
DELETE FROM `gameobject_questender` WHERE `quest`=97046;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (7955,97046,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (7955,97046,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (7955,7955);
UPDATE `creature_template` SET `npcflag`=`npcflag`|1 WHERE `entry` IN (267688,267684,267687,267683);

-- 97074 Learning to Ride (level 40, min 40, races 8): 4753 gives it, 4730 takes it
DELETE FROM `quest_template` WHERE `ID`=97074;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardChoiceItemID5`,`RewardChoiceItemQuantity5`,`RewardChoiceItemID6`,`RewardChoiceItemQuantity6`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES ('97074',2,1657,0,0,0,1.0,0,1.0,0,0,0,0,0,8,0,0,0,0,0,0,0,0,0,0,0,0,47,2,0,'Learning to Ride','Learn the Apprentice Riding skill from Jartsam.','Hello, $c! It would seem you are now seasoned enough as an adventurer for me to teach you how to ride a saber, for a fee of course.\n\nLelanai will provide you with a free mount once ye have trained with me, and after you will be able to purchase any additional mounts ye would like. There are many creatures out in the world, and each requires their own riding skill, but you will have to find trainers for each.\n\nSpeak to me when you have enough coin, and I will teach you all I know about riding sabers.','','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=97074;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES (475024,97074,14,0,0,231896,1,0,1,'Learn: Apprentice Riding',71139);
DELETE FROM `quest_template_addon` WHERE `ID`=97074;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ExclusiveGroup`,`ProvidedItemCount`) VALUES (97074,0,0,0,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=97074;
DELETE FROM `quest_classic_level` WHERE `ID`=97074;
DELETE FROM `quest_template_classic_level` WHERE `ID`=97074;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (97074,40,40,0);
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (97074,2,40);
DELETE FROM `creature_queststarter` WHERE `quest`=97074;
DELETE FROM `gameobject_queststarter` WHERE `quest`=97074;
DELETE FROM `creature_questender` WHERE `quest`=97074;
DELETE FROM `gameobject_questender` WHERE `quest`=97074;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (4753,97074,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (4730,97074,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (4753,4730);

-- 95511 Your First Feline Friend (level 40, min 40, races 8): 4730 gives it, 4730 takes it
DELETE FROM `quest_template` WHERE `ID`=95511;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardChoiceItemID5`,`RewardChoiceItemQuantity5`,`RewardChoiceItemID6`,`RewardChoiceItemQuantity6`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES ('95511',2,1657,0,0,3,1.0,0,1.0,0,1048576,0,0,0,8,8629,1,8631,1,8632,1,274706,1,0,0,0,0,69,2,0,'Your First Feline Friend','Inspect the riding sabers to choose your first mount.','Greetings, friend! I see today is a big day indeed; today you will bond with your first saber.\n\nAs you may or may not know these sabers are fiercely intelligent and extremely loyal to their bonded rider. You won''t find a more noble and steadfast companion. As such, you have an important choice to make. You and your saber will traverse the world together, so choose wisely! Fear not, whatever choice you make will be the correct one.\n\nGo, examine the sabers and return to me when you have made your choice.','','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=95511;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES (470820,95511,3,0,0,261529,1,0,1,'Inspect the Striped Frostsaber',71139),(470842,95511,3,1,1,261578,1,0,1,'Inspect the Striped Nightsaber',71139),(470844,95511,3,2,2,261579,1,0,1,'Inspect the Spotted Frostsaber',71139),(473469,95511,3,3,3,265472,1,0,1,'Inspect the Striped Dawnsaber',71139);
DELETE FROM `quest_template_addon` WHERE `ID`=95511;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ExclusiveGroup`,`ProvidedItemCount`) VALUES (95511,0,0,0,97171,0);
DELETE FROM `quest_classic_money` WHERE `ID`=95511;
DELETE FROM `quest_classic_level` WHERE `ID`=95511;
DELETE FROM `quest_template_classic_level` WHERE `ID`=95511;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (95511,40,40,0);
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (95511,2,40);
DELETE FROM `creature_queststarter` WHERE `quest`=95511;
DELETE FROM `gameobject_queststarter` WHERE `quest`=95511;
DELETE FROM `creature_questender` WHERE `quest`=95511;
DELETE FROM `gameobject_questender` WHERE `quest`=95511;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (4730,95511,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (4730,95511,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (4730,4730);
UPDATE `creature_template` SET `npcflag`=`npcflag`|1 WHERE `entry` IN (261529,261578,261579,265472);

-- 97194 Learning to Ride (level 40, min 40, races 2): 4752 gives it, 3362 takes it
DELETE FROM `quest_template` WHERE `ID`=97194;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardChoiceItemID5`,`RewardChoiceItemQuantity5`,`RewardChoiceItemID6`,`RewardChoiceItemQuantity6`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES ('97194',2,1637,0,0,0,1.0,0,1.0,0,1048576,0,0,0,2,0,0,0,0,0,0,0,0,0,0,0,0,76,2,0,'Learning to Ride','Learn the Apprentice Riding skill from Kildar.','Mok''ra, $c. You are now seasoned enough as an adventurer for me to teach you how to ride one of our wolves, for a fee of course.\n\nOgunaro will provide you with a free mount once you have trained with me, and after you will be able to purchase any additional mounts you would like. There are many creatures out in the world, and each requires their own riding skill, but you will have to find trainers for each.\n\nSpeak to me when you have enough gold, and I will teach you about wolf riding.','','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=97194;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES (475349,97194,14,0,0,231902,1,0,1,'Learn: Apprentice Riding',71139);
DELETE FROM `quest_template_addon` WHERE `ID`=97194;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ExclusiveGroup`,`ProvidedItemCount`) VALUES (97194,0,0,0,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=97194;
DELETE FROM `quest_classic_level` WHERE `ID`=97194;
DELETE FROM `quest_template_classic_level` WHERE `ID`=97194;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (97194,40,40,0);
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (97194,2,40);
DELETE FROM `creature_queststarter` WHERE `quest`=97194;
DELETE FROM `gameobject_queststarter` WHERE `quest`=97194;
DELETE FROM `creature_questender` WHERE `quest`=97194;
DELETE FROM `gameobject_questender` WHERE `quest`=97194;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (4752,97194,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (3362,97194,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (4752,3362);

-- 97200 Learning to Ride (level 40, min 40, races 128): 7953 gives it, 7952 takes it
DELETE FROM `quest_template` WHERE `ID`=97200;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardChoiceItemID5`,`RewardChoiceItemQuantity5`,`RewardChoiceItemID6`,`RewardChoiceItemQuantity6`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES ('97200',2,1637,0,0,0,1.0,0,1.0,0,1048576,0,0,0,128,0,0,0,0,0,0,0,0,0,0,0,0,530,2,0,'Learning to Ride','Learn the Apprentice Riding skill from Xar''ti.','Ey, welcome $c! Ya now be seasoned enough as an adventurer for me to teach you how to ride one of our raptors, for a fee of course.\n\nZjolnir will provide ya with a free mount once you have trained with me, and after you will be able to purchase any additional mounts ya would like. There are many creatures out in the world, and each requires their own riding skill, but ya will have to find trainers for each.\n\nSpeak to me when ya have enough gold, and I will teach ya about raptor riding.','','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=97200;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES (475358,97200,14,0,0,231904,1,0,1,'Learn: Apprentice Riding',71139);
DELETE FROM `quest_template_addon` WHERE `ID`=97200;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ExclusiveGroup`,`ProvidedItemCount`) VALUES (97200,0,0,0,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=97200;
DELETE FROM `quest_classic_level` WHERE `ID`=97200;
DELETE FROM `quest_template_classic_level` WHERE `ID`=97200;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (97200,40,40,0);
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (97200,2,40);
DELETE FROM `creature_queststarter` WHERE `quest`=97200;
DELETE FROM `gameobject_queststarter` WHERE `quest`=97200;
DELETE FROM `creature_questender` WHERE `quest`=97200;
DELETE FROM `gameobject_questender` WHERE `quest`=97200;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (7953,97200,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (7952,97200,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (7953,7952);

-- 97204 Learning to Ride (level 40, min 40, races 32): 3690 gives it, 3685 takes it
DELETE FROM `quest_template` WHERE `ID`=97204;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardChoiceItemID5`,`RewardChoiceItemQuantity5`,`RewardChoiceItemID6`,`RewardChoiceItemQuantity6`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES ('97204',2,215,0,0,0,1.0,0,1.0,0,1048576,0,0,0,32,0,0,0,0,0,0,0,0,0,0,0,0,68,2,0,'Learning to Ride','Learn the Apprentice Riding skill from Kar Stormsinger.','Greetings, $c. It would seem you are now seasoned enough as an adventurer for me to teach you how to ride a kodo, for a fee of course.\n\nHarb will provide you with a free mount once ye have trained with me, and after you will be able to purchase any additional mounts you would like. There are many creatures out in the world, and each requires their own riding skill, but you will have to find trainers for each.\n\nSpeak to me when you have enough coin, and I will teach you about riding the noble kodo.','','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=97204;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES (475374,97204,14,0,0,231908,1,0,1,'Learn: Apprentice Riding',71139);
DELETE FROM `quest_template_addon` WHERE `ID`=97204;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ExclusiveGroup`,`ProvidedItemCount`) VALUES (97204,0,0,0,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=97204;
DELETE FROM `quest_classic_level` WHERE `ID`=97204;
DELETE FROM `quest_template_classic_level` WHERE `ID`=97204;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (97204,40,40,0);
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (97204,2,40);
DELETE FROM `creature_queststarter` WHERE `quest`=97204;
DELETE FROM `gameobject_queststarter` WHERE `quest`=97204;
DELETE FROM `creature_questender` WHERE `quest`=97204;
DELETE FROM `gameobject_questender` WHERE `quest`=97204;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (3690,97204,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (3685,97204,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (3690,3685);

-- 96982 Your First Riding Kodo (level 40, min 40, races 32): 3685 gives it, 3685 takes it
DELETE FROM `quest_template` WHERE `ID`=96982;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardChoiceItemID5`,`RewardChoiceItemQuantity5`,`RewardChoiceItemID6`,`RewardChoiceItemQuantity6`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES ('96982',2,215,0,0,0,1.0,0,1.0,0,1048576,0,0,0,32,275993,1,15290,1,15277,1,0,0,0,0,0,0,81,2,0,'Your First Riding Kodo','Inspect the riding kodos to choose your first mount.','Ah, I''ve been expecting you, $c. It would seem the winds have brought you to me this day. You have come seeking a kodo, correct?\n\nThe kodo is a noble beast that is slow to anger, and you would be hard pressed to find a more dependable companion.\n\nToday you have an important choice to make. You and your kodo will travel the world together, so find which one speaks to you. Fear not, whatever choice you make will be the right one.\n\nGo examine the kodos and return to me when you have made your choice.','','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=96982;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES (474645,96982,3,0,4,267226,1,0,1,'Grey Riding Kodo',71139),(474646,96982,3,1,5,267227,1,0,1,'Brown Riding Kodo',71139),(474647,96982,3,2,6,267216,1,0,1,'White Riding Kodo',71139);
DELETE FROM `quest_template_addon` WHERE `ID`=96982;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ExclusiveGroup`,`ProvidedItemCount`) VALUES (96982,0,0,0,97171,0);
DELETE FROM `quest_classic_money` WHERE `ID`=96982;
DELETE FROM `quest_classic_level` WHERE `ID`=96982;
DELETE FROM `quest_template_classic_level` WHERE `ID`=96982;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (96982,40,40,0);
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (96982,2,40);
DELETE FROM `creature_queststarter` WHERE `quest`=96982;
DELETE FROM `gameobject_queststarter` WHERE `quest`=96982;
DELETE FROM `creature_questender` WHERE `quest`=96982;
DELETE FROM `gameobject_questender` WHERE `quest`=96982;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (3685,96982,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (3685,96982,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (3685,3685);
UPDATE `creature_template` SET `npcflag`=`npcflag`|1 WHERE `entry` IN (267226,267227,267216);

-- 97045 Your First Horse (level 40, min 40, races 1): 384 gives it, 384 takes it
DELETE FROM `quest_template` WHERE `ID`=97045;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardChoiceItemID5`,`RewardChoiceItemQuantity5`,`RewardChoiceItemID6`,`RewardChoiceItemQuantity6`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES ('97045',2,12,0,0,0,1.0,0,1.0,0,1048576,0,0,0,1,5656,1,5655,1,2414,1,0,0,0,0,0,0,72,2,0,'Your First Horse','Inspect the riding horses to choose your first mount.','Greetings! Are you here to examine our horses?\n\nThese steeds are descendants from both the historical Lordaeron stock and our own local horses. You won''t find a more steadfast companion for your journeys.\n\nChoosing one may be difficult as they are all excellent and trained to be steady even when in danger. Don''t forget, you and your horse will traverse the world together. I''m sure whatever choice you make will suit you best.\n\nGo examine the horses and return to me when you have made your choice.','','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=97045;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES (474885,97045,3,0,0,267678,1,0,1,'Pinto Horse',71139),(474886,97045,3,1,1,267674,1,0,1,'Brown Horse',71139),(474887,97045,3,2,2,267677,1,0,1,'Chestnut Mare',71139);
DELETE FROM `quest_template_addon` WHERE `ID`=97045;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ExclusiveGroup`,`ProvidedItemCount`) VALUES (97045,0,0,0,97171,0);
DELETE FROM `quest_classic_money` WHERE `ID`=97045;
DELETE FROM `quest_classic_level` WHERE `ID`=97045;
DELETE FROM `quest_template_classic_level` WHERE `ID`=97045;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (97045,40,40,0);
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (97045,2,40);
DELETE FROM `creature_queststarter` WHERE `quest`=97045;
DELETE FROM `gameobject_queststarter` WHERE `quest`=97045;
DELETE FROM `creature_questender` WHERE `quest`=97045;
DELETE FROM `gameobject_questender` WHERE `quest`=97045;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (384,97045,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (384,97045,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (384,384);
UPDATE `creature_template` SET `npcflag`=`npcflag`|1 WHERE `entry` IN (267678,267674,267677);

-- 97205 Learning to Ride (level 40, min 40, races 12884901888): 265756 gives it, 265756 takes it
DELETE FROM `quest_template` WHERE `ID`=97205;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardChoiceItemID5`,`RewardChoiceItemQuantity5`,`RewardChoiceItemID6`,`RewardChoiceItemQuantity6`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES ('97205',2,16593,0,96996,0,1.0,0,1.0,0,1048576,0,0,0,12884901888,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Learning to Ride','Learn the Apprentice Riding skill from Genn Fairweather.','Hello, $c! It would seem you are now seasoned enough as an adventurer for me to teach you how to ride a galestrider, for a fee of course.\n\nI will provide you with a free mount once ye have trained with me, and after you will be able to purchase any additional mounts you would like. There are many creatures out in the world, and each requires their own riding skill, but you will have to find trainers for each.\n\nSpeak to me when you have enough coin, and I will teach you about riding galestriders.','','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=97205;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES (475376,97205,14,0,0,231910,1,0,1,'Learn: Apprentice Riding',71139);
DELETE FROM `quest_template_addon` WHERE `ID`=97205;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ExclusiveGroup`,`ProvidedItemCount`) VALUES (97205,0,0,0,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=97205;
DELETE FROM `quest_classic_level` WHERE `ID`=97205;
DELETE FROM `quest_template_classic_level` WHERE `ID`=97205;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (97205,40,40,0);
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (97205,2,40);
DELETE FROM `creature_queststarter` WHERE `quest`=97205;
DELETE FROM `gameobject_queststarter` WHERE `quest`=97205;
DELETE FROM `creature_questender` WHERE `quest`=97205;
DELETE FROM `gameobject_questender` WHERE `quest`=97205;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (265756,97205,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (265756,97205,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (265756,265756);

