-- WoW Forever: levelling quests kit 5 (Horde). The two live quests after Sawyer's Legacy 97001 that our world did not have:
-- Notarized Claim 97006 (Abigail Sawyer to Royal Overseer Bauhaus) and Wood Remains 97007 (back to Abigail), carrying the
-- Sawyer Family Ledger 276099 as each quest's start item.
-- Quest records: Data from Efficient Games (https://efficient.games), licensed under CC BY 4.0
-- (https://creativecommons.org/licenses/by/4.0/). Source: github.com/JIVESCORP/eg-link-output-wowf quests.enUS.
-- Changed: picked and converted to our tables.
-- Givers and turn-ins: Wowhead WoW Forever quest pages (read 2026-12-05). Safe to run again: every row is replaced by key.

-- 97006 Notarized Claim: Abigail Sawyer (War Quarter) to Royal Overseer Bauhaus (Undercity) (Wowhead Forever); follows Sawyer's Legacy 97001, which Abigail takes in; she hands the ledger back as the start item
DELETE FROM `quest_template` WHERE `ID`=97006;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardDisplaySpell1`,`RewardSpell`,`StartItem`,`Flags`,`AllowableRaces`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`RewardFactionID2`,`RewardFactionValue2`,`RewardFactionOverride2`,`RewardFactionID3`,`RewardFactionValue3`,`RewardFactionOverride3`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (97006,2,616,0,0,1,1.0,0,1.0,0,0,276099,0,12261800583900083122,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Notarized Claim','Take the Sawyer Family Ledger to Royal Overseer Bauhaus in Undercity''s Trade Quarter.','I''ve added a note and my signature beside my name on the original page.\n\nTake it to Royal Overseer Bauhaus at the Undercity Census and explain where it was found. He must know how it came to me while I remained at my shop.\n\nYou can be honest and say to him that Abigail Sawyer told another stranger her sob story and you happened to actually have the means to follow up on it.\n\nAgain, thank you for doing this for my family.','','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=97006;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES (474719,97006,1,0,0,276099,1,0,1,NULL,71139);
DELETE FROM `quest_template_addon` WHERE `ID`=97006;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`NextQuestID`,`ExclusiveGroup`,`RequiredSkillID`,`RequiredSkillPoints`,`SpecialFlags`) VALUES (97006,0,0,97001,0,0,0,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=97006;
DELETE FROM `quest_classic_level` WHERE `ID`=97006;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (97006,60,54,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=97006;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (97006,2,60);
DELETE FROM `creature_queststarter` WHERE `quest`=97006;
DELETE FROM `gameobject_queststarter` WHERE `quest`=97006;
DELETE FROM `creature_questender` WHERE `quest`=97006;
DELETE FROM `gameobject_questender` WHERE `quest`=97006;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (4604,97006,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (10781,97006,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (4604,10781);
UPDATE `quest_template_addon` SET `ProvidedItemCount`=1 WHERE `ID`=97006;

-- 97007 Wood Remains: Royal Overseer Bauhaus back to Abigail Sawyer (Wowhead Forever); the notarized ledger is the start item
DELETE FROM `quest_template` WHERE `ID`=97007;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardDisplaySpell1`,`RewardSpell`,`StartItem`,`Flags`,`AllowableRaces`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`RewardFactionID2`,`RewardFactionValue2`,`RewardFactionOverride2`,`RewardFactionID3`,`RewardFactionValue3`,`RewardFactionOverride3`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (97007,2,616,0,0,4,1.0,0,1.0,0,0,276099,0,12261800583900083122,0,0,0,0,0,0,276332,1,276333,1,276334,1,0,0,68,6,0,0,0,0,0,0,0,'Wood Remains','Return the notarized Sawyer Family Ledger to Abigail Sawyer in the War Quarter.','I''ve stamped the pertinent pages for Abigail''s records and updated our own documents.\n\nAbigail will have to send a follow-up to the Royal Census when she intends to transport any of the property into Forsaken territories.\n\nYou may return her ledger and bring with it a reminder: Her contractual obligations to the War Quarter''s commissary are not yet fulfilled, so she would be prudent to wait before attempting to act on any of these pre-war ownership claims.','','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=97007;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES (474721,97007,1,0,0,276099,1,0,1,NULL,71139);
DELETE FROM `quest_template_addon` WHERE `ID`=97007;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`NextQuestID`,`ExclusiveGroup`,`RequiredSkillID`,`RequiredSkillPoints`,`SpecialFlags`) VALUES (97007,0,0,97006,0,0,0,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=97007;
DELETE FROM `quest_classic_level` WHERE `ID`=97007;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (97007,57,54,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=97007;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (97007,2,57);
DELETE FROM `creature_queststarter` WHERE `quest`=97007;
DELETE FROM `gameobject_queststarter` WHERE `quest`=97007;
DELETE FROM `creature_questender` WHERE `quest`=97007;
DELETE FROM `gameobject_questender` WHERE `quest`=97007;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (10781,97007,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (4604,97007,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (4604,10781);
UPDATE `quest_template_addon` SET `ProvidedItemCount`=1 WHERE `ID`=97007;
