-- An Epic Ride 99366: the human epic-mount quest at Gregor MacVince (4885, Theramore stables), the Dustwallow twin of 99213
-- (Katie Hunter, Elwynn) and 99367 (Merideth Carlson, Southshore), which the realm already has. The three armored horses it
-- asks you to inspect (276888-276890) are already spawned at his stables (2026_12_01_43).
-- Quest record (texts incl. the paladin and warlock lines, objectives with their live ids, choice of three swift horses,
-- Stormwind reputation): EG Link (Efficient Games, CC BY 4.0), live build 71139. Giver and taker Gregor MacVince: Icy Veins
-- WoW Forever (start and end) and Wowhead WoW Forever (end); reward line: Icy Veins.
-- INFERRED: all An Epic Ride quests (one per race, plus the three human stables) form one group, so a character gets one free
-- epic mount, as the first-mount quests do (group 97171).
-- Safe to run again: every row is replaced by key.

-- 99366 An Epic Ride (level 60, min 60, races 1): 4885 gives it, 4885 takes it
DELETE FROM `quest_template` WHERE `ID`=99366;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardChoiceItemID5`,`RewardChoiceItemQuantity5`,`RewardChoiceItemID6`,`RewardChoiceItemQuantity6`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardItem4`,`RewardAmount4`,`RewardSpell`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES ('99366',2,12,0,0,0,1.0,0,1.0,0,1048576,0,0,0,1,18776,1,18777,1,18778,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,72,2,0,'An Epic Ride','Inspect the armored riding horses to choose your epic mount.','Greetings, $n! I am so glad to see you''ve returned to us.\n\nIt would seem you have enough experience to ride our fastest and fiercest steeds. You won''t find a more steadfast companion for your journeys.\n\nChoosing one may be difficult as they are all excellent and trained to be steady even when in danger. Some may even recognize you from the last time you were here.\n\nGo and examine the armored horses and return to me when you have made your choice.','','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=99366;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES (480031,99366,3,0,3,276888,1,0,1,'Swift Brown Steed',71139),(480032,99366,3,1,4,276890,1,0,1,'Swift Palomino',71139),(480033,99366,3,2,5,276889,1,0,1,'Swift White Steed',71139);
DELETE FROM `quest_template_addon` WHERE `ID`=99366;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ExclusiveGroup`,`ProvidedItemCount`) VALUES (99366,0,0,0,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=99366;
DELETE FROM `quest_classic_level` WHERE `ID`=99366;
DELETE FROM `quest_template_classic_level` WHERE `ID`=99366;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (99366,60,60,0);
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (99366,2,60);
DELETE FROM `creature_queststarter` WHERE `quest`=99366;
DELETE FROM `gameobject_queststarter` WHERE `quest`=99366;
DELETE FROM `creature_questender` WHERE `quest`=99366;
DELETE FROM `gameobject_questender` WHERE `quest`=99366;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (4885,99366,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (4885,99366,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (4885,4885);
UPDATE `creature_template` SET `npcflag`=`npcflag`|1 WHERE `entry` IN (276888,276890,276889);

DELETE FROM `quest_description_conditional` WHERE `QuestId`=99366;
INSERT INTO `quest_description_conditional` (`QuestId`,`PlayerConditionId`,`QuestgiverCreatureId`,`locale`,`Text`,`OrderIndex`,`VerifiedBuild`) VALUES
(99366,158357,4885,'enUS','Greetings, paladin! I must admit I am surprised to see one of your order here at my stables.$B$BIf you are looking for a mount, you have come to the right place, though they may pale in comparison to the chargers you are accustom to.$B$BRegardless, I encourage you to peruse our steeds, should you want one. Ours are some of the finest steeds in the land. These steeds are descendants from both the historical Lordaeron stock and our own local horses. You won''t find a more steadfast companion for your journeys.$B$BGo examine the horses to see if any are to your liking and return to me when you have made your choice.',0,71139),(99366,155127,4885,'enUS','Greetings, warlock. I must admit I am surprised to see one of your talents here at my stables.$B$BIf you are looking for a mount, you have come to the right place, though they may pale in comparison to the felsteeds you are accustom to summoning.$B$BRegardless, I encourage you to peruse our steeds, should you want one. Ours are some of the finest steeds in the land, and they should still bear you as faithfully as your summoned infernal felsteed.$B$BGo examine the horses to see if any are to your liking and return to me when you have made your choice.',1,71139);
DELETE FROM `quest_offer_reward` WHERE `ID`=99366;
INSERT INTO `quest_offer_reward` (`ID`,`Emote1`,`Emote2`,`Emote3`,`Emote4`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`EmoteDelay4`,`RewardText`,`VerifiedBuild`) VALUES (99366,0,0,0,0,0,0,0,0,'Excellent, $n! I can see you''ve made a choice, and what a fine pick it is. I''m proud to be able to provide you with one of our best and swiftest horses. I must say the one you have picked seems fond of you already! I hope you will take good care of it, and it of you. Come back if you ever need new horseshoes! They''re on the house.',0);
-- one free epic mount: every An Epic Ride quest in one group
UPDATE `quest_template_addon` SET `ExclusiveGroup`=99213 WHERE `ID` IN (99210,99211,99212,99213,99214,99215,99216,99217,99218,99366,99367) AND `ExclusiveGroup`=0;
