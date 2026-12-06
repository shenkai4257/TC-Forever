-- WoW Forever: levelling quests kit 2. Live quests (build 1.60.1.71139) our world did not have, for levels 40-60:
-- Winterspring (Shardtooth Pulling, Two-Headed Ravagers), Mirrorscale, the Skyborne cloth donations, Nuara Tremorhoof's
-- motes, Fahrad's junkboxes, the Eastern Plaguelands Argent Medic chain to Adon and its two endings, and Orthas's armor.
-- Quest records: Data from Efficient Games (https://efficient.games), licensed under CC BY 4.0
-- (https://creativecommons.org/licenses/by/4.0/). Source: github.com/JIVESCORP/eg-link-output-wowf quests.enUS, texts.enUS.
-- Changed: picked and converted to our tables.
-- Givers, turn-ins, class locks and quest chains: Wowhead WoW Forever quest pages (read 2026-12-03).
-- Every giver, turn-in, kill target and quest item drop here exists and is spawned in our world.
-- Held (not here): Too Bad to Bear 97404 (Kuroma and Kamuro are not in our world), A Wee Bit O' Necromancy 84330 and later
-- (Rotting Dwarf Corpse step unknown), State Secrets 96376/96377/96379 (Mason Connery's Treasure has no source here).
-- Safe to run again: every row is replaced by key.

-- 97264 Shardtooth Pulling: Winterspring, Sarna Brownhorn gives and takes it (Wowhead Forever); Elder Shardtooth kills
DELETE FROM `quest_template` WHERE `ID`=97264;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardDisplaySpell1`,`RewardSpell`,`StartItem`,`Flags`,`AllowableRaces`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`RewardFactionID2`,`RewardFactionValue2`,`RewardFactionOverride2`,`RewardFactionID3`,`RewardFactionValue3`,`RewardFactionOverride3`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (97264,2,618,0,0,5,1.0,0,1.0,0,0,0,8,12261800583900083122,0,0,0,0,0,0,0,0,0,0,0,0,0,0,81,3,0,0,0,0,0,0,0,'Shardtooth Pulling','Remove $1oa Elder Shardtooth from nearby areas, then return to Sarna Brownhorn.','The Shardtooth are becoming more rabid every season. They compete with each other and the predators of the wilds for what limited food sources they can reach.\n\nMore often, they attack us, hunger driving their aggression in the bitter cold.\n\nThe bears are numerous and strong-willed. With their numbers reduced, the families that remain will grow stronger than ever.\n\nHelp them on their way. Cull the eldest of them.','','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=97264;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES (475661,97264,0,0,0,7445,12,0,1,NULL,71139);
DELETE FROM `quest_template_addon` WHERE `ID`=97264;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`NextQuestID`,`ExclusiveGroup`,`RequiredSkillID`,`RequiredSkillPoints`,`SpecialFlags`) VALUES (97264,0,0,0,0,0,0,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=97264;
INSERT INTO `quest_classic_money` (`ID`,`RewardMoney`,`RewardMoneyMaxLevel`) VALUES (97264,17050,0);
DELETE FROM `quest_classic_level` WHERE `ID`=97264;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (97264,58,55,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=97264;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (97264,2,58);
DELETE FROM `creature_queststarter` WHERE `quest`=97264;
DELETE FROM `gameobject_queststarter` WHERE `quest`=97264;
DELETE FROM `creature_questender` WHERE `quest`=97264;
DELETE FROM `gameobject_questender` WHERE `quest`=97264;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (11718,97264,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (11718,97264,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (11718);

-- 97403 Two-Headed Ravagers: Winterspring, Rilan Howard gives and takes it (Wowhead Forever); Chillwind Ravager kills
DELETE FROM `quest_template` WHERE `ID`=97403;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardDisplaySpell1`,`RewardSpell`,`StartItem`,`Flags`,`AllowableRaces`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`RewardFactionID2`,`RewardFactionValue2`,`RewardFactionOverride2`,`RewardFactionID3`,`RewardFactionValue3`,`RewardFactionOverride3`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (97403,2,618,0,0,5,1.0,0,1.0,0,0,0,8,12261800583900083122,0,0,0,0,0,0,0,0,0,0,0,0,0,0,68,3,0,0,0,0,0,0,0,'Two-Headed Ravagers','Kill $1oa Chillwind Ravagers and return to Rilan Howard in northern Winterspring.','These chimaeras are a cruel joke. Two tongues, both foul, snarling frost and hunger. As if this wasteland needed more teeth.\n\nThis clearing is all we have, constantly overcome by storms before we can settle further. The two-headed Chillwind Ravagers circle us, testing our resolve, bleeding our time.\n\nWe spend more hours driving them back than building anything of worth.\n\nCull them. Break their presence here. With fewer prowling beasts, we may yet carve something lasting from this frozen waste.','','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=97403;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES (475865,97403,0,0,1,7449,15,0,1,NULL,71139);
DELETE FROM `quest_template_addon` WHERE `ID`=97403;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`NextQuestID`,`ExclusiveGroup`,`RequiredSkillID`,`RequiredSkillPoints`,`SpecialFlags`) VALUES (97403,0,0,0,0,0,0,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=97403;
INSERT INTO `quest_classic_money` (`ID`,`RewardMoney`,`RewardMoneyMaxLevel`) VALUES (97403,18400,0);
DELETE FROM `quest_classic_level` WHERE `ID`=97403;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (97403,59,55,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=97403;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (97403,2,59);
DELETE FROM `creature_queststarter` WHERE `quest`=97403;
DELETE FROM `gameobject_queststarter` WHERE `quest`=97403;
DELETE FROM `creature_questender` WHERE `quest`=97403;
DELETE FROM `gameobject_questender` WHERE `quest`=97403;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (11751,97403,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (11751,97403,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (11751);

-- 97378 Mirrorscale: Melor Stonehoof gives and takes it (Wowhead Forever); offered after Deadmire 1205 (Wowhead players); wing drops from Mirrorscale 269057
DELETE FROM `quest_template` WHERE `ID`=97378;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardDisplaySpell1`,`RewardSpell`,`StartItem`,`Flags`,`AllowableRaces`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`RewardFactionID2`,`RewardFactionValue2`,`RewardFactionOverride2`,`RewardFactionID3`,`RewardFactionValue3`,`RewardFactionOverride3`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (97378,2,357,0,0,5,1.0,0,1.0,0,0,0,8,18446744073709551615,0,0,0,0,0,0,281275,1,281276,1,281277,1,281278,1,81,5,0,0,0,0,0,0,0,'Mirrorscale','Bring Mirrorscale''s Wing to Melor Stonehoof in Thunder Bluff.','$n, you have proven you are a strong and dutiful hunter and I am impressed by your bravery. It is only because of this I offer you this hunt.\n\nA wind serpent hunts along a road off the coast of Feralas and has been ambushing travelers, and leaving their corpses strewn about the road. It is clear she does not hunt out of necessity. This is a creature that no longer shares the Earthmother''s blessing.\n\nThe windserpent Mirrorscale makes her lair at the bottom of the waterfall along the coast of Feralas.','','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=97378;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES (475829,97378,1,0,1,277972,1,0,1,NULL,71139);
DELETE FROM `quest_template_addon` WHERE `ID`=97378;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`NextQuestID`,`ExclusiveGroup`,`RequiredSkillID`,`RequiredSkillPoints`,`SpecialFlags`) VALUES (97378,0,0,1205,0,0,0,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=97378;
DELETE FROM `quest_classic_level` WHERE `ID`=97378;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (97378,50,45,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=97378;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (97378,2,50);
DELETE FROM `creature_queststarter` WHERE `quest`=97378;
DELETE FROM `gameobject_queststarter` WHERE `quest`=97378;
DELETE FROM `creature_questender` WHERE `quest`=97378;
DELETE FROM `gameobject_questender` WHERE `quest`=97378;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (3441,97378,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (3441,97378,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (3441);

-- 99198 A Donation of Mageweave: Oura Stormspinner gives and takes it (Wowhead Forever); Horde cloth donation like 99196/99197
DELETE FROM `quest_template` WHERE `ID`=99198;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardDisplaySpell1`,`RewardSpell`,`StartItem`,`Flags`,`AllowableRaces`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`RewardFactionID2`,`RewardFactionValue2`,`RewardFactionOverride2`,`RewardFactionID3`,`RewardFactionValue3`,`RewardFactionOverride3`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (99198,0,215,0,0,3,1.0,0,1.0,0,0,0,0,12261800583900083122,0,0,0,0,0,0,0,0,0,0,0,0,0,0,2778,6,0,0,0,0,0,0,0,'A Donation of Mageweave','','','','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=99198;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES (479601,99198,1,0,0,4338,60,0,1,NULL,71139);
DELETE FROM `quest_template_addon` WHERE `ID`=99198;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`NextQuestID`,`ExclusiveGroup`,`RequiredSkillID`,`RequiredSkillPoints`,`SpecialFlags`) VALUES (99198,0,0,0,0,0,0,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=99198;
DELETE FROM `quest_classic_level` WHERE `ID`=99198;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (99198,60,40,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=99198;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (99198,2,60);
DELETE FROM `creature_queststarter` WHERE `quest`=99198;
DELETE FROM `gameobject_queststarter` WHERE `quest`=99198;
DELETE FROM `creature_questender` WHERE `quest`=99198;
DELETE FROM `gameobject_questender` WHERE `quest`=99198;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (276171,99198,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (276171,99198,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (276171);

-- 99199 A Donation of Runecloth: Oura Stormspinner gives and takes it (Wowhead Forever); Horde cloth donation
DELETE FROM `quest_template` WHERE `ID`=99199;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardDisplaySpell1`,`RewardSpell`,`StartItem`,`Flags`,`AllowableRaces`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`RewardFactionID2`,`RewardFactionValue2`,`RewardFactionOverride2`,`RewardFactionID3`,`RewardFactionValue3`,`RewardFactionOverride3`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (99199,0,215,0,0,5,1.0,0,1.0,0,0,0,0,12261800583900083122,0,0,0,0,0,0,0,0,0,0,0,0,0,0,2778,6,0,0,0,0,0,0,0,'A Donation of Runecloth','','','','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=99199;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES (479602,99199,1,0,0,14047,60,0,1,NULL,71139);
DELETE FROM `quest_template_addon` WHERE `ID`=99199;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`NextQuestID`,`ExclusiveGroup`,`RequiredSkillID`,`RequiredSkillPoints`,`SpecialFlags`) VALUES (99199,0,0,0,0,0,0,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=99199;
INSERT INTO `quest_classic_money` (`ID`,`RewardMoney`,`RewardMoneyMaxLevel`) VALUES (99199,19800,0);
DELETE FROM `quest_classic_level` WHERE `ID`=99199;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (99199,60,50,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=99199;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (99199,2,60);
DELETE FROM `creature_queststarter` WHERE `quest`=99199;
DELETE FROM `gameobject_queststarter` WHERE `quest`=99199;
DELETE FROM `creature_questender` WHERE `quest`=99199;
DELETE FROM `gameobject_questender` WHERE `quest`=99199;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (276171,99199,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (276171,99199,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (276171);

-- 99200 Additional Runecloth: Oura Stormspinner gives and takes it (Wowhead Forever); repeatable after A Donation of Runecloth 99199, like the classic Additional Runecloth quests
DELETE FROM `quest_template` WHERE `ID`=99200;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardDisplaySpell1`,`RewardSpell`,`StartItem`,`Flags`,`AllowableRaces`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`RewardFactionID2`,`RewardFactionValue2`,`RewardFactionOverride2`,`RewardFactionID3`,`RewardFactionValue3`,`RewardFactionOverride3`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (99200,0,215,0,0,0,1.0,0,1.0,0,0,0,0,12261800583900083122,0,0,0,0,0,0,0,0,0,0,0,0,0,0,2778,3,0,0,0,0,0,0,0,'Additional Runecloth','','','','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=99200;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES (479603,99200,1,0,0,14047,20,0,1,NULL,71139);
DELETE FROM `quest_template_addon` WHERE `ID`=99200;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`NextQuestID`,`ExclusiveGroup`,`RequiredSkillID`,`RequiredSkillPoints`,`SpecialFlags`) VALUES (99200,0,0,99199,0,0,0,0,1);
DELETE FROM `quest_classic_money` WHERE `ID`=99200;
DELETE FROM `quest_classic_level` WHERE `ID`=99200;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (99200,60,50,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=99200;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (99200,2,60);
DELETE FROM `creature_queststarter` WHERE `quest`=99200;
DELETE FROM `gameobject_queststarter` WHERE `quest`=99200;
DELETE FROM `creature_questender` WHERE `quest`=99200;
DELETE FROM `gameobject_questender` WHERE `quest`=99200;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (276171,99200,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (276171,99200,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (276171);

-- 99195 Additional Runecloth: Belanaa Windveil gives and takes it (Wowhead Forever); repeatable after A Donation of Runecloth 99194, like the classic Additional Runecloth quests
DELETE FROM `quest_template` WHERE `ID`=99195;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardDisplaySpell1`,`RewardSpell`,`StartItem`,`Flags`,`AllowableRaces`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`RewardFactionID2`,`RewardFactionValue2`,`RewardFactionOverride2`,`RewardFactionID3`,`RewardFactionValue3`,`RewardFactionOverride3`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (99195,0,279,0,0,0,1.0,0,1.0,0,0,0,0,6130900294268439629,0,0,0,0,0,0,0,0,0,0,0,0,0,0,2779,3,0,0,0,0,0,0,0,'Additional Runecloth','','','','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=99195;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES (479598,99195,1,0,0,14047,20,0,1,NULL,71139);
DELETE FROM `quest_template_addon` WHERE `ID`=99195;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`NextQuestID`,`ExclusiveGroup`,`RequiredSkillID`,`RequiredSkillPoints`,`SpecialFlags`) VALUES (99195,0,0,99194,0,0,0,0,1);
DELETE FROM `quest_classic_money` WHERE `ID`=99195;
DELETE FROM `quest_classic_level` WHERE `ID`=99195;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (99195,60,50,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=99195;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (99195,2,60);
DELETE FROM `creature_queststarter` WHERE `quest`=99195;
DELETE FROM `gameobject_queststarter` WHERE `quest`=99195;
DELETE FROM `creature_questender` WHERE `quest`=99195;
DELETE FROM `gameobject_questender` WHERE `quest`=99195;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (276170,99195,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (276170,99195,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (276170);

-- 98529 Junkboxes Needed: Fahrad gives and takes it, rogues only (Wowhead Forever); repeatable like the classic Junkboxes Needed 8249
DELETE FROM `quest_template` WHERE `ID`=98529;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardDisplaySpell1`,`RewardSpell`,`StartItem`,`Flags`,`AllowableRaces`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`RewardFactionID2`,`RewardFactionValue2`,`RewardFactionOverride2`,`RewardFactionID3`,`RewardFactionValue3`,`RewardFactionOverride3`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (98529,0,36,0,0,0,1.0,0,1.0,0,0,0,8,18446744073709551615,0,0,0,0,0,0,0,0,0,0,0,0,0,0,349,3,0,70,-3,0,0,0,0,'Junkboxes Needed','','','','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=98529;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES (477999,98529,1,0,0,16885,5,0,1,NULL,71139);
DELETE FROM `quest_template_addon` WHERE `ID`=98529;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`NextQuestID`,`ExclusiveGroup`,`RequiredSkillID`,`RequiredSkillPoints`,`SpecialFlags`) VALUES (98529,0,8,0,0,0,0,0,1);
DELETE FROM `quest_classic_money` WHERE `ID`=98529;
DELETE FROM `quest_classic_level` WHERE `ID`=98529;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (98529,60,50,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=98529;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (98529,2,60);
DELETE FROM `creature_queststarter` WHERE `quest`=98529;
DELETE FROM `gameobject_queststarter` WHERE `quest`=98529;
DELETE FROM `creature_questender` WHERE `quest`=98529;
DELETE FROM `gameobject_questender` WHERE `quest`=98529;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (6707,98529,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (6707,98529,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (6707);

-- 98476 More Unstable Magic: Nuara Tremorhoof gives and takes it (Wowhead Forever); repeatable after Unstable Magic 98477, turn-in stops at Honored (Wowhead players)
DELETE FROM `quest_template` WHERE `ID`=98476;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardDisplaySpell1`,`RewardSpell`,`StartItem`,`Flags`,`AllowableRaces`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`RewardFactionID2`,`RewardFactionValue2`,`RewardFactionOverride2`,`RewardFactionID3`,`RewardFactionValue3`,`RewardFactionOverride3`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (98476,0,215,0,0,0,1.0,0,1.0,0,0,0,0,12261800583900083122,0,0,0,0,0,0,0,0,0,0,0,0,0,0,2787,6,15000,0,0,0,0,0,0,'More Unstable Magic','','','','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=98476;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES (477856,98476,1,0,0,274964,5,0,1,NULL,71139);
DELETE FROM `quest_template_addon` WHERE `ID`=98476;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`NextQuestID`,`ExclusiveGroup`,`RequiredSkillID`,`RequiredSkillPoints`,`SpecialFlags`) VALUES (98476,0,0,98477,0,0,0,0,1);
DELETE FROM `quest_classic_money` WHERE `ID`=98476;
INSERT INTO `quest_classic_money` (`ID`,`RewardMoney`,`RewardMoneyMaxLevel`) VALUES (98476,6500,0);
DELETE FROM `quest_classic_level` WHERE `ID`=98476;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (98476,58,48,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=98476;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (98476,2,58);
DELETE FROM `creature_queststarter` WHERE `quest`=98476;
DELETE FROM `gameobject_queststarter` WHERE `quest`=98476;
DELETE FROM `creature_questender` WHERE `quest`=98476;
DELETE FROM `gameobject_questender` WHERE `quest`=98476;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (272633,98476,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (272633,98476,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (272633);
UPDATE `quest_template_addon` SET `RequiredMaxRepFaction`=2787, `RequiredMaxRepValue`=9000 WHERE `ID`=98476;
DELETE FROM `quest_request_items` WHERE `ID`=98476;
INSERT INTO `quest_request_items` (`ID`,`EmoteOnComplete`,`EmoteOnIncomplete`,`EmoteOnCompleteDelay`,`EmoteOnIncompleteDelay`,`CompletionText`,`VerifiedBuild`) VALUES (98476,0,0,0,0,'Bring me any additional motes of unstable magic you encounter in your travels. The fabric of reality itself seems to be fraying, and the Earthen Ring needs more raw material for study.',71037);

-- 97986 Argent Arbiter: Argent Medic (Light's Hope) to Argent Medic (Wowhead Forever); chain River Ends 7790, Rapid Escape 8152, Argent Arbiter, Bleeding Edge, then the side's ending
DELETE FROM `quest_template` WHERE `ID`=97986;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardDisplaySpell1`,`RewardSpell`,`StartItem`,`Flags`,`AllowableRaces`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`RewardFactionID2`,`RewardFactionValue2`,`RewardFactionOverride2`,`RewardFactionID3`,`RewardFactionValue3`,`RewardFactionOverride3`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (97986,2,139,0,98109,1,1.0,0,1.0,0,0,0,8,18446744073709551615,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Argent Arbiter','Speak with the medic at the other Argent Dawn field camp northwest of Blackwood Lake in Eastern Plaguelands.','One of our argent scouts, Hailen, is assigned to the outskirts and highlands. She tends to come back to camp every fortnight.\n\nJudging by your description, it''s possible it was her remains you found. But we haven''t seen any other skyborne like you saw at the river bank.\n\nWe have another field camp, northwest of Blackwood Lake. The medic there may know something about this as well. Quite a bit more to see on the front lines.','','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=97986;
DELETE FROM `quest_template_addon` WHERE `ID`=97986;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`NextQuestID`,`ExclusiveGroup`,`RequiredSkillID`,`RequiredSkillPoints`,`SpecialFlags`) VALUES (97986,0,0,8152,0,0,0,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=97986;
DELETE FROM `quest_classic_level` WHERE `ID`=97986;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (97986,57,53,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=97986;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (97986,2,57);
DELETE FROM `creature_queststarter` WHERE `quest`=97986;
DELETE FROM `gameobject_queststarter` WHERE `quest`=97986;
DELETE FROM `creature_questender` WHERE `quest`=97986;
DELETE FROM `gameobject_questender` WHERE `quest`=97986;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (16284,97986,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (2614,97986,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (2614,16284);

-- 98109 Bleeding Edge: Argent Medic to Adon (Wowhead Forever)
DELETE FROM `quest_template` WHERE `ID`=98109;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardDisplaySpell1`,`RewardSpell`,`StartItem`,`Flags`,`AllowableRaces`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`RewardFactionID2`,`RewardFactionValue2`,`RewardFactionOverride2`,`RewardFactionID3`,`RewardFactionValue3`,`RewardFactionOverride3`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (98109,2,139,0,0,1,1.0,0,1.0,0,0,0,8,18446744073709551615,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Bleeding Edge','Speak with Adon the high elf northwest of the ruins of Northdale, on the road to Quel''Thalas.','Hailen last said she was only going to survey the north reaches, so if it was her you found, there must be more to the story. Her last report contained useful intelligence regarding the stalwart ranger redoubt of Quel''Lithien Lodge.\n\nThere is a high elf, Adon, that resides northwest of the ruins of Northdale, near the road to Quel''Thalas. He might have a better understanding of the elven movements through these territories.\n\nI''ll ensure we have a burial for this soul, whomever it may be.','','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=98109;
DELETE FROM `quest_template_addon` WHERE `ID`=98109;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`NextQuestID`,`ExclusiveGroup`,`RequiredSkillID`,`RequiredSkillPoints`,`SpecialFlags`) VALUES (98109,0,0,97986,0,0,0,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=98109;
DELETE FROM `quest_classic_level` WHERE `ID`=98109;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (98109,57,53,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=98109;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (98109,2,57);
DELETE FROM `creature_queststarter` WHERE `quest`=98109;
DELETE FROM `gameobject_queststarter` WHERE `quest`=98109;
DELETE FROM `creature_questender` WHERE `quest`=98109;
DELETE FROM `gameobject_questender` WHERE `quest`=98109;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (2614,98109,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (11706,98109,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (2614,11706);

-- 97987 Stormwind's High Order: Alliance ending: Adon to Saera Wirraway in Stormwind (Wowhead Forever)
DELETE FROM `quest_template` WHERE `ID`=97987;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardDisplaySpell1`,`RewardSpell`,`StartItem`,`Flags`,`AllowableRaces`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`RewardFactionID2`,`RewardFactionValue2`,`RewardFactionOverride2`,`RewardFactionID3`,`RewardFactionValue3`,`RewardFactionOverride3`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (97987,2,139,0,0,5,1.0,0,1.0,0,0,0,0,6130900294268439629,0,0,0,0,0,0,281286,1,281288,1,0,0,0,0,0,0,0,0,0,0,0,0,0,'Stormwind''s High Order','Speak with Saera Wirraway in Stormwind in The Park.','Around the time these cliffs collapsed, I heard elvish ballistae firing. Bolts struck dangerously close to my home along the road to Quel''Thalas.\n\nI fled, leaving the avalanche of trees and rubble behind. I heard shouts in what could only have been shen''dorei! It was harsh even to my ear. I caught only a few words: "traitor," "blood," "enemy."\n\nMy suggestion: take this knowledge to Saera Wirraway, a high order skyborne in Stormwind''s Park. Though not of one line, we once shared a heart for answers.','','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=97987;
DELETE FROM `quest_template_addon` WHERE `ID`=97987;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`NextQuestID`,`ExclusiveGroup`,`RequiredSkillID`,`RequiredSkillPoints`,`SpecialFlags`) VALUES (97987,0,0,98109,0,0,0,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=97987;
DELETE FROM `quest_classic_level` WHERE `ID`=97987;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (97987,57,53,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=97987;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (97987,2,57);
DELETE FROM `creature_queststarter` WHERE `quest`=97987;
DELETE FROM `gameobject_queststarter` WHERE `quest`=97987;
DELETE FROM `creature_questender` WHERE `quest`=97987;
DELETE FROM `gameobject_questender` WHERE `quest`=97987;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (11706,97987,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (270112,97987,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (11706,270112);

-- 97988 Orgrimmar's Windshapers: Horde ending: Adon to Corswyn Aseril in Orgrimmar (Wowhead Forever)
DELETE FROM `quest_template` WHERE `ID`=97988;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardDisplaySpell1`,`RewardSpell`,`StartItem`,`Flags`,`AllowableRaces`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`RewardFactionID2`,`RewardFactionValue2`,`RewardFactionOverride2`,`RewardFactionID3`,`RewardFactionValue3`,`RewardFactionOverride3`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (97988,2,139,0,0,5,1.0,0,1.0,0,0,0,8,12261800583900083122,0,0,0,0,0,0,281287,1,281288,1,0,0,0,0,0,0,0,0,0,0,0,0,0,'Orgrimmar''s Windshapers','Speak with Corswyn Aseril in Orgrimmar''s Valley of Wisdom.','Around the time these cliffs collapsed, I heard elvish ballistae firing. Bolts struck dangerously close to my home along the road to Quel''Thalas.\n\nI fled, leaving the avalanche of trees and rubble behind. I heard shouts in what could only have been shen''dorei! It was harsh even to my ear. I caught only a few words: "traitor," "blood," "enemy."\n\nTake this knowledge to Corswyn Aseril, a windshaper skyborne in Orgrimmar''s Valley of Wisdom. Though not of one line, our hearts once sought the same truth.','','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=97988;
DELETE FROM `quest_template_addon` WHERE `ID`=97988;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`NextQuestID`,`ExclusiveGroup`,`RequiredSkillID`,`RequiredSkillPoints`,`SpecialFlags`) VALUES (97988,0,0,98109,0,0,0,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=97988;
DELETE FROM `quest_classic_level` WHERE `ID`=97988;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (97988,57,53,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=97988;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (97988,2,57);
DELETE FROM `creature_queststarter` WHERE `quest`=97988;
DELETE FROM `gameobject_queststarter` WHERE `quest`=97988;
DELETE FROM `creature_questender` WHERE `quest`=97988;
DELETE FROM `gameobject_questender` WHERE `quest`=97988;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (11706,97988,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (255679,97988,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (11706,255679);

-- 84319 Oh No Ye Don't!: Orthas gives and takes it, paladins only (Wowhead Forever); after Oi! 84318; the next step A Wee Bit O' Necromancy 84330 waits (corpse step unknown)
DELETE FROM `quest_template` WHERE `ID`=84319;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardDisplaySpell1`,`RewardSpell`,`StartItem`,`Flags`,`AllowableRaces`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`RewardFactionID2`,`RewardFactionValue2`,`RewardFactionOverride2`,`RewardFactionID3`,`RewardFactionValue3`,`RewardFactionOverride3`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (84319,2,139,0,0,5,1.0,0,1.0,0,0,0,0,18446744073709551615,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Oh No Ye Don''t!','Orthas needs you to recover his missing armor from the corpse of an Abomination somewhere in Plaguewood.','Great job with the hammer, $c. Next up is me armor. Definitely need that back to move on to the great beyond.\n\nOnly problem is it''s in the eh... innards o'' one of them abominations. I know, I know, it''s askin'' a lot, but ye gotta understand I was once a mighty thane under the mountain! I simply can''t move on knowin'' that the ancestral armor of me clan is dissolving in the gutjuice of a giant rotting mountain o'' meat!','','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=84319;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES (452329,84319,1,0,1,227689,1,0,1,NULL,71139);
DELETE FROM `quest_template_addon` WHERE `ID`=84319;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`NextQuestID`,`ExclusiveGroup`,`RequiredSkillID`,`RequiredSkillPoints`,`SpecialFlags`) VALUES (84319,0,2,84318,0,0,0,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=84319;
INSERT INTO `quest_classic_money` (`ID`,`RewardMoney`,`RewardMoneyMaxLevel`) VALUES (84319,17050,0);
DELETE FROM `quest_classic_level` WHERE `ID`=84319;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (84319,58,54,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=84319;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (84319,2,58);
DELETE FROM `creature_queststarter` WHERE `quest`=84319;
DELETE FROM `gameobject_queststarter` WHERE `quest`=84319;
DELETE FROM `creature_questender` WHERE `quest`=84319;
DELETE FROM `gameobject_questender` WHERE `quest`=84319;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (228619,84319,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (228619,84319,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (228619);
