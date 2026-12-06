-- Tip the Scales 97065-97067 (Stranglethorn, Flipfin 267806 under the water off Booty Bay): live offers these three; ours had none of
-- them, and Flipfin had no quest giver flag. Each takes one of the rare Stranglethorn fish (Keefer's Angelfish 19805, Brownell's
-- Blue Striped Racer 19803, Dezian Queenfish 19806, already in our fishing loot) for 3 Speckled Tastyfish 19807.
-- Quest record: Data from Efficient Games (https://efficient.games), licensed under CC BY 4.0
-- (https://creativecommons.org/licenses/by/4.0/). Source: github.com/JIVESCORP/eg-link-output-wowf quests.enUS and npcs (71037:
-- Flipfin offers all three). Changed: converted to our tables (category 101 Fishing -> QuestSortID -101).
-- INFERRED: the turn-in. One player saw the offers and none a hand-in, so Flipfin takes them too. Live's records carry no story
-- and no reward text, so none is set. Safe to run again.

-- 97065 Tip the Scales - Keefer's Angelfish (level 60, min 1, live build 1.60.1.71037)
DELETE FROM `quest_template` WHERE `ID`=97065;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,
    `RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardItem1`,`RewardAmount1`,`LogTitle`,
    `LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES
(97065,0,-101,0,0,0,1.0,0,1.0,0,0,256,0,0,0,18446744073709551615,19807,3,'Tip the Scales - Keefer''s Angelfish','','','','',71037);
DELETE FROM `quest_objectives` WHERE `QuestID`=97065;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES
(474966,97065,1,0,0,19805,1,0,1,NULL,71037);
DELETE FROM `quest_template_addon` WHERE `ID`=97065;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`) VALUES (97065,0,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=97065;
DELETE FROM `quest_classic_level` WHERE `ID`=97065;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (97065,60,1,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=97065;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (97065,2,60);
DELETE FROM `creature_queststarter` WHERE `quest`=97065;
DELETE FROM `creature_questender` WHERE `quest`=97065;
DELETE FROM `gameobject_queststarter` WHERE `quest`=97065;
DELETE FROM `gameobject_questender` WHERE `quest`=97065;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (267806,97065,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (267806,97065,0);

-- 97066 Tip the Scales - Brownell's Blue Striped Racer (level 60, min 1, live build 1.60.1.71037)
DELETE FROM `quest_template` WHERE `ID`=97066;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,
    `RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardItem1`,`RewardAmount1`,`LogTitle`,
    `LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES
(97066,0,-101,0,0,0,1.0,0,1.0,0,0,256,0,0,0,18446744073709551615,19807,3,'Tip the Scales - Brownell''s Blue Striped Racer','','','','',71037);
DELETE FROM `quest_objectives` WHERE `QuestID`=97066;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES
(474968,97066,1,0,0,19803,1,0,1,NULL,71037);
DELETE FROM `quest_template_addon` WHERE `ID`=97066;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`) VALUES (97066,0,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=97066;
DELETE FROM `quest_classic_level` WHERE `ID`=97066;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (97066,60,1,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=97066;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (97066,2,60);
DELETE FROM `creature_queststarter` WHERE `quest`=97066;
DELETE FROM `creature_questender` WHERE `quest`=97066;
DELETE FROM `gameobject_queststarter` WHERE `quest`=97066;
DELETE FROM `gameobject_questender` WHERE `quest`=97066;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (267806,97066,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (267806,97066,0);

-- 97067 Tip the Scales - Dezian Queenfish (level 60, min 1, live build 1.60.1.71037)
DELETE FROM `quest_template` WHERE `ID`=97067;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,
    `RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardItem1`,`RewardAmount1`,`LogTitle`,
    `LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES
(97067,0,-101,0,0,0,1.0,0,1.0,0,0,0,0,0,0,18446744073709551615,19807,3,'Tip the Scales - Dezian Queenfish','','','','',71037);
DELETE FROM `quest_objectives` WHERE `QuestID`=97067;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES
(474970,97067,1,0,0,19806,1,0,1,NULL,71037);
DELETE FROM `quest_template_addon` WHERE `ID`=97067;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`) VALUES (97067,0,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=97067;
DELETE FROM `quest_classic_level` WHERE `ID`=97067;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (97067,60,1,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=97067;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (97067,2,60);
DELETE FROM `creature_queststarter` WHERE `quest`=97067;
DELETE FROM `creature_questender` WHERE `quest`=97067;
DELETE FROM `gameobject_queststarter` WHERE `quest`=97067;
DELETE FROM `gameobject_questender` WHERE `quest`=97067;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (267806,97067,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (267806,97067,0);

UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry`=267806;
