-- The crafting-sign chain's three missing quests (gap list gapfind-1203, group C "profession"):
--   Alliance: Sign Me Up! 95816 (Elaine Compton 256391) -> Rotgath Stonebeard 95817 (Elaine gives it, Rotgath Stonebeard 10276
--   at the Great Forge takes it) -> A Quick Craft 95818 (Rotgath gives and takes it: 25 Mithril Bars, 15 Heavy Leather,
--   5 Goldthorn; Dwarven Tradeskill Signpost 270868 and a choice of six trade signs).
--   Horde: Sign Me Up! 95819 -> Karolek 95820 (both on the realm) -> A Quick Craft 95821 (Karolek 3365 gives and takes it:
--   30 Heavy Leather, 12 Mithril Bars, 5 Goldthorn; Orcish Tradeskill Signpost 270870 and the same six signs).
-- Quest records (texts, flags, objectives with their live ids, money, XP, reward items and choices, next quest): EG Link
-- (Efficient Games, CC BY 4.0), live build 71139.
-- INFERRED givers and takers (Wowhead WoW Forever shows none for these three): the NPC the quest text names takes it and gives
-- the next one, as the Horde chain already does on the realm; the same rows the Everlake file 2026_11_27_20 meant to add, which
-- it skipped because the quest records were missing. No reward text: the data has none.
-- Not added from the same group, on purpose:
--   82662/82665 The Way of the Weaponsmith and 82656/82657 Wild Leather Vest ask for items 217281, 217268 and 217270, which do
--   not exist on live (EG Link: invalid; Wowhead WoW Forever: no item page), so nobody could finish them. The realm's 5284/5302
--   and 2849/2856 (same NPCs, the real items) stay.
--   85712/85713 The Art of the Armorsmith are 5301/5283 again (same NPCs, items and reward spell, texts swapped) and 80241 The
--   Origins of Smithing is 2758 with another copy of the plans as reward: adding them would make the NPC offer the quest twice.
-- Safe to run again: every row is replaced by key.

-- 95817 Rotgath Stonebeard (level 60, min 1, races 18446744073709551615): 256391 gives it, 10276 takes it
DELETE FROM `quest_template` WHERE `ID`=95817;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardChoiceItemID5`,`RewardChoiceItemQuantity5`,`RewardChoiceItemID6`,`RewardChoiceItemQuantity6`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardItem4`,`RewardAmount4`,`RewardSpell`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES ('95817',2,1537,0,95818,1,1.0,0,1.0,0,36700160,0,0,0,18446744073709551615,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Rotgath Stonebeard','Meet Rotgath Stonebeard near the Great Forge in Ironforge.','Have you ever met Rotgath Stonebeard? He is a dwarven blacksmith in Ironforge. Not the most chatty fellow around, but always reliable. We often come to him when we need bulk crafts of simpler designs--the kind that Stondry is too proud to take on himself.\n\nHis turnaround times are excellent, particularly when it comes to helping new craftspeople get their shops established. I would trust no other to get your sign made fast. Let him know I sent you if he gives you any trouble!','','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=95817;
DELETE FROM `quest_template_addon` WHERE `ID`=95817;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ExclusiveGroup`,`ProvidedItemCount`) VALUES (95817,0,0,95816,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=95817;
DELETE FROM `quest_classic_level` WHERE `ID`=95817;
DELETE FROM `quest_template_classic_level` WHERE `ID`=95817;
INSERT INTO `quest_classic_money` (`ID`,`RewardMoney`,`RewardMoneyMaxLevel`) VALUES (95817,900,0);
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (95817,60,1,0);
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (95817,2,60);
DELETE FROM `creature_queststarter` WHERE `quest`=95817;
DELETE FROM `gameobject_queststarter` WHERE `quest`=95817;
DELETE FROM `creature_questender` WHERE `quest`=95817;
DELETE FROM `gameobject_questender` WHERE `quest`=95817;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (256391,95817,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (10276,95817,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (256391,10276);

-- 95818 A Quick Craft (level 60, min 1, races 18446744073709551615): 10276 gives it, 10276 takes it
DELETE FROM `quest_template` WHERE `ID`=95818;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardChoiceItemID5`,`RewardChoiceItemQuantity5`,`RewardChoiceItemID6`,`RewardChoiceItemQuantity6`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardItem4`,`RewardAmount4`,`RewardSpell`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES ('95818',2,1537,0,0,5,1.0,0,1.0,0,3145728,0,0,0,18446744073709551615,270877,1,270878,1,270880,1,270881,1,270882,1,270883,1,270868,1,0,0,0,0,0,0,0,0,0,0,'A Quick Craft','Bring the requested materials to Rotgath Stonebeard near the Great Forge in Ironforge.','We can get ye sorted out and out of here in no time, provided you have the materials on hand! We are going to need $1oa Mithril Bars and $2oa Heavy Leather. Normally we need some other metals and the like too, but I''ve got some scrap that''s been taking up space we can use for those extra bits.\n\nOh, as a personal favor, I am gonnae ask for $3oa Goldthorn as well. My wife knows a great recipe for tea and I''d like to surprise her. Consider this your payment!','','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=95818;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES (471442,95818,1,0,2,3860,25,0,1,NULL,71139),(471443,95818,1,1,3,4234,15,0,1,NULL,71139),(471444,95818,1,2,4,3821,5,0,1,NULL,71139);
DELETE FROM `quest_template_addon` WHERE `ID`=95818;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ExclusiveGroup`,`ProvidedItemCount`) VALUES (95818,0,0,95817,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=95818;
DELETE FROM `quest_classic_level` WHERE `ID`=95818;
DELETE FROM `quest_template_classic_level` WHERE `ID`=95818;
INSERT INTO `quest_classic_money` (`ID`,`RewardMoney`,`RewardMoneyMaxLevel`) VALUES (95818,9000,0);
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (95818,60,1,0);
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (95818,2,60);
DELETE FROM `creature_queststarter` WHERE `quest`=95818;
DELETE FROM `gameobject_queststarter` WHERE `quest`=95818;
DELETE FROM `creature_questender` WHERE `quest`=95818;
DELETE FROM `gameobject_questender` WHERE `quest`=95818;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (10276,95818,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (10276,95818,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (10276,10276);

-- 95821 A Quick Craft (level 60, min 1, races 18446744073709551615): 3365 gives it, 3365 takes it
DELETE FROM `quest_template` WHERE `ID`=95821;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardChoiceItemID5`,`RewardChoiceItemQuantity5`,`RewardChoiceItemID6`,`RewardChoiceItemQuantity6`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardItem4`,`RewardAmount4`,`RewardSpell`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES ('95821',2,1637,0,0,5,1.0,0,1.0,0,3145728,0,0,0,18446744073709551615,270877,1,270878,1,270880,1,270881,1,270882,1,270883,1,270870,1,0,0,0,0,0,0,0,0,0,0,'A Quick Craft','Bring the requested materials to Karolek in the Kodohide Leatherworkers shop in Orgrimmar.','The materials for the sign should be easy to come by as an accomplished crafter like yourself. All we will need is $1oa Heavy Leather and $2oa Mithril Bars.\n\nNormally for a rush order I would charge a few gold, but I have had a craving for homemade Goldthorn Tea lately. Don''t worry, I enjoy making it myself, but I do need $3oa Goldthorn to make it happen.\n\nIf you bring me all of these, you''ll have your first sign ready to go in no time!','','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=95821;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES (471456,95821,1,0,0,4234,30,0,1,NULL,71139),(471457,95821,1,1,1,3860,12,0,1,NULL,71139),(471458,95821,1,2,5,3821,5,0,1,NULL,71139);
DELETE FROM `quest_template_addon` WHERE `ID`=95821;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ExclusiveGroup`,`ProvidedItemCount`) VALUES (95821,0,0,95820,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=95821;
DELETE FROM `quest_classic_level` WHERE `ID`=95821;
DELETE FROM `quest_template_classic_level` WHERE `ID`=95821;
INSERT INTO `quest_classic_money` (`ID`,`RewardMoney`,`RewardMoneyMaxLevel`) VALUES (95821,9000,0);
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (95821,60,1,0);
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (95821,2,60);
DELETE FROM `creature_queststarter` WHERE `quest`=95821;
DELETE FROM `gameobject_queststarter` WHERE `quest`=95821;
DELETE FROM `creature_questender` WHERE `quest`=95821;
DELETE FROM `gameobject_questender` WHERE `quest`=95821;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (3365,95821,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (3365,95821,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (3365,3365);

