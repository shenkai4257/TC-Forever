-- WoW Forever: levelling quests kit 3. Two live quests (build 1.60.1.71139) our world did not have: Blackmaw Pouches 96246,
-- the repeatable turn-in at Ekkal after 97327, and Show Me the Money! 83934 at Pix Xizzix in Booty Bay.
-- Quest records: Data from Efficient Games (https://efficient.games), licensed under CC BY 4.0
-- (https://creativecommons.org/licenses/by/4.0/). Source: github.com/JIVESCORP/eg-link-output-wowf quests.enUS.
-- Changed: picked and converted to our tables.
-- Givers, turn-ins and the repeat: Wowhead WoW Forever quest pages (read 2026-12-05).
-- Every giver, turn-in and objective source here exists in our world (pouch drops in Blackmaw Hold; currency 3469 drops from
-- 2026_11_27_00). Safe to run again: every row is replaced by key.

-- 96246 Blackmaw Pouches: Ekkal gives and takes it (Wowhead Forever); the repeatable version after Blackmaw Pouches 97327 (Wowhead players); pouches drop in Blackmaw Hold
DELETE FROM `quest_template` WHERE `ID`=96246;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardDisplaySpell1`,`RewardSpell`,`StartItem`,`Flags`,`AllowableRaces`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`RewardFactionID2`,`RewardFactionValue2`,`RewardFactionOverride2`,`RewardFactionID3`,`RewardFactionValue3`,`RewardFactionOverride3`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (96246,0,16554,0,0,0,1.0,0,1.0,0,0,0,256,18446744073709551615,0,0,0,0,0,0,0,0,0,0,0,0,0,0,576,5,0,0,0,0,0,0,0,'Blackmaw Pouches','','','','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=96246;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES (472593,96246,1,0,1,273050,5,0,1,NULL,71139);
DELETE FROM `quest_template_addon` WHERE `ID`=96246;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`NextQuestID`,`ExclusiveGroup`,`RequiredSkillID`,`RequiredSkillPoints`,`SpecialFlags`) VALUES (96246,0,0,97327,0,0,0,0,1);
DELETE FROM `quest_classic_money` WHERE `ID`=96246;
DELETE FROM `quest_classic_level` WHERE `ID`=96246;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (96246,60,55,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=96246;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (96246,2,60);
DELETE FROM `creature_queststarter` WHERE `quest`=96246;
DELETE FROM `gameobject_queststarter` WHERE `quest`=96246;
DELETE FROM `creature_questender` WHERE `quest`=96246;
DELETE FROM `gameobject_questender` WHERE `quest`=96246;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (235903,96246,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (235903,96246,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (235903);

-- 83934 Show Me the Money!: Pix Xizzix in Booty Bay gives and takes it (Wowhead Forever); obtain-currency objective on the Tarnished Undermine Real 3469, which only counts a coin looted after the quest is taken (Wowhead players), as the core does for obtain-currency
DELETE FROM `quest_template` WHERE `ID`=83934;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardDisplaySpell1`,`RewardSpell`,`StartItem`,`Flags`,`AllowableRaces`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`RewardFactionID2`,`RewardFactionValue2`,`RewardFactionOverride2`,`RewardFactionID3`,`RewardFactionValue3`,`RewardFactionOverride3`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (83934,2,33,0,0,6,1.0,0,1.0,0,0,0,256,18446744073709551615,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Show Me the Money!','Bring a Tarnished Undermine Real to Pix Xizzix in Booty Bay.','Heya! You look like the "resourceful adventurer" type so maybe you can help me out. See, my brothers and I came from Kezan looking to start up a new business venture but we ran afoul of some pirates who stole our startup money. The people who are funding our operation back home aren''t exactly what I''d call understanding, so we''d make it worth your while if are able to find any of the coin and return it. It''s no ordinary gold but you should know it when you see it.','','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=83934;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES (451624,83934,17,0,0,3469,1,0,1,NULL,71139);
DELETE FROM `quest_template_addon` WHERE `ID`=83934;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`NextQuestID`,`ExclusiveGroup`,`RequiredSkillID`,`RequiredSkillPoints`,`SpecialFlags`) VALUES (83934,0,0,0,0,0,0,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=83934;
INSERT INTO `quest_classic_money` (`ID`,`RewardMoney`,`RewardMoneyMaxLevel`) VALUES (83934,24900,0);
DELETE FROM `quest_classic_level` WHERE `ID`=83934;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (83934,60,55,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=83934;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (83934,2,60);
DELETE FROM `creature_queststarter` WHERE `quest`=83934;
DELETE FROM `gameobject_queststarter` WHERE `quest`=83934;
DELETE FROM `creature_questender` WHERE `quest`=83934;
DELETE FROM `gameobject_questender` WHERE `quest`=83934;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (227853,83934,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (227853,83934,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (227853);
