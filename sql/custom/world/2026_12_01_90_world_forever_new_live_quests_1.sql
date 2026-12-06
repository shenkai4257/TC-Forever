-- Live Forever quests our world did not have (upstream check 2026-12-01, new-quests-1201.tsv), batch 1: the two whose giver, turn-in
-- and objective all exist in our world.
-- Quest records: Data from Efficient Games (https://efficient.games), licensed under CC BY 4.0
-- (https://creativecommons.org/licenses/by/4.0/). Source: github.com/JIVESCORP/eg-link-output-wowf quests.enUS, build 1.60.1.71139.
-- Changed: picked and converted to our tables. Giver, turn-in and turn-in text: Wowhead WoW Forever quest pages (read 2026-12-01),
-- giver also in QuestieDB traces (Questie team, GPL-3.0). Safe to run again: every row is replaced by key.

-- 96914 Field of Honor: Week 3 (level 60). Wizzik Dustfizz 267525 gives and takes it, like Weeks 1, 2 and 4 (2026_11_21_91).
--   Objective: criteria tree 229466 "Kill 25 players in Warsong Gulch" (client data). Rewards as Week 2: 300 honor (1792), 50000 of 3468.
DELETE FROM `quest_template` WHERE `ID`=96914;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardFactionID1`,`RewardFactionID2`,`RewardFactionID3`,`RewardFactionID4`,`RewardFactionID5`,`RewardCurrencyID1`,`RewardCurrencyQty1`,`RewardCurrencyID2`,`RewardCurrencyQty2`,`AcceptedSoundKitID`,`CompleteSoundKitID`,`Expansion`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES
(96914,2,3277,0,0,0,1.0,0,1.0,0,0,36700160,0,0,0,18446744073709551615,7,7,7,7,7,1792,300,3468,50000,890,878,-2,'Field of Honor: Week 3','Kill 25 players of the enemy faction in Warsong Gulch.','I''m seein'' some potential here. This next challenge will require you to really get your hands dirty. Hope you''re up for it!','','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=96914;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES
(475012,96914,14,0,0,229466,1,32,1,'Kill 25 players in Warsong Gulch',71139);
DELETE FROM `quest_classic_level` WHERE `ID`=96914;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (96914,60,60,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=96914;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (96914,2,60);
DELETE FROM `quest_offer_reward` WHERE `ID`=96914;
INSERT INTO `quest_offer_reward` (`ID`,`Emote1`,`Emote2`,`Emote3`,`Emote4`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`EmoteDelay4`,`RewardText`,`VerifiedBuild`) VALUES
(96914,0,0,0,0,0,0,0,0,'Yeah okay, I was just messin'' around. I know a stone cold killer when I see one. Come on back to me soon and I''ll have another test for ya.',71139);
DELETE FROM `creature_queststarter` WHERE `quest`=96914;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (267525,96914,71139);
DELETE FROM `creature_questender` WHERE `quest`=96914;
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (267525,96914,71139);

-- 98913 Theramore Basic Care Package (level 39, min 30). Bryanna Embreeze 263569, Theramore Expeditionary Force Quartermaster in
--   Dustwallow Marsh, gives and takes it. Objective: reputation 3000 with the Theramore Expeditionary Force (faction 2799).
--   Rewards: 30 honor (1792), item 285168, League of Arathor (509) reputation tier 1. The record has no story text.
--   Bryanna had no quest giver flag: added (npcflag 128 vendor + 2).
DELETE FROM `quest_template` WHERE `ID`=98913;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardItem1`,`RewardAmount1`,`RewardFactionID1`,`RewardFactionValue1`,`RewardCurrencyID1`,`RewardCurrencyQty1`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES
(98913,0,16606,0,0,1,1.0,0,1.0,0,0,0,0,0,0,18446744073709551615,285168,1,509,1,1792,30,'Theramore Basic Care Package','','','','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=98913;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES
(478939,98913,6,0,-1,2799,3000,0,1,NULL,71139);
DELETE FROM `quest_classic_level` WHERE `ID`=98913;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (98913,39,30,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=98913;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (98913,2,39);
DELETE FROM `creature_queststarter` WHERE `quest`=98913;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (263569,98913,71139);
DELETE FROM `creature_questender` WHERE `quest`=98913;
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (263569,98913,71139);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry`=263569;
