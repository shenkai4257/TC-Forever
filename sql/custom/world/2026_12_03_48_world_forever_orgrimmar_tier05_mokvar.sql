-- Orgrimmar tier 0.5 quests at Mokvar (230317) that live has and our world lacked (gap list gapfind-1203, "Orgrimmar T0.5"):
--   An Earnest Proposition 84155 (druid), 84156 (hunter), 84157 (mage), 84158 (priest), 84159 (rogue), 84160 (shaman),
--   84161 (warlock), 84162 (warrior): 15 Silithus Venom Samples, the class's tier 0 bracers and 20 gold for the new bracers;
--   Saving the Best for Last 84203 (druid: Wildheart Cowl and Vest) and 84207 (rogue: Shadowcraft Cap and Tunic).
-- These are the Horde twins of the Ironforge quests at Deliana that 2026_12_01_73 added; built the same way, with the same
-- class limits (each quest takes one class's pieces, so only that class sees it).
-- Quest records (texts, flags, races, objectives with their live ids incl. the 20 gold, rewards): EG Link (Efficient Games,
-- CC BY 4.0), live build 71139. Giver and taker Mokvar: Wowhead WoW Forever and Icy Veins WoW Forever quest pages (read
-- 3 Dec 2026), except 84207, where Icy Veins shows none: Wowhead and the quest's own goal line ("Give Mokvar ...").
-- Progress and reward lines: Icy Veins (84207 has none there, so it gets none).
-- Safe to run again: every row is replaced by key.

-- 84155 An Earnest Proposition (level 60, min 58, races 12261800583900083122): 230317 gives it, 230317 takes it
DELETE FROM `quest_template` WHERE `ID`=84155;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardChoiceItemID5`,`RewardChoiceItemQuantity5`,`RewardChoiceItemID6`,`RewardChoiceItemQuantity6`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardItem4`,`RewardAmount4`,`RewardSpell`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES ('84155',2,1637,81,0,5,1.0,0,1.0,0,264,0,0,0,12261800583900083122,226775,1,226782,1,226788,1,226796,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'An Earnest Proposition','Acquire 15 Silithus Venom Samples and 20 gold and bring them along with a set of Wildheart Bracers to Mokvar in Orgrimmar.','Hail, $c!  I can tell by your demeanor that you''ve seen and done much in this world.  Yet I''m willing to wager you haven''t seen a piece of armor like this.$B$BPerform a small favor for me and I''ll be willing to trade it to you for an ordinary set of bracers.$B$BI''m in need of a sizeable sample of venom drawn from the spiders and scorpions that inhabit Silithus.  Bring this to me along with a few gold coins and I''ll perform the exchange.','','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=84155;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES (451838,84155,1,0,0,22381,15,0,1,NULL,71139),(451839,84155,1,1,1,16714,1,0,1,NULL,71139),(451840,84155,8,2,-1,0,200000,0,1,NULL,71139);
DELETE FROM `quest_template_addon` WHERE `ID`=84155;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ExclusiveGroup`,`ProvidedItemCount`) VALUES (84155,0,0,0,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=84155;
DELETE FROM `quest_classic_level` WHERE `ID`=84155;
DELETE FROM `quest_template_classic_level` WHERE `ID`=84155;
INSERT INTO `quest_classic_money` (`ID`,`RewardMoney`,`RewardMoneyMaxLevel`) VALUES (84155,-200000,0);
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (84155,60,58,0);
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (84155,2,60);
DELETE FROM `creature_queststarter` WHERE `quest`=84155;
DELETE FROM `gameobject_queststarter` WHERE `quest`=84155;
DELETE FROM `creature_questender` WHERE `quest`=84155;
DELETE FROM `gameobject_questender` WHERE `quest`=84155;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (230317,84155,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (230317,84155,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (230317,230317);

-- 84156 An Earnest Proposition (level 60, min 58, races 12261800583900083122): 230317 gives it, 230317 takes it
DELETE FROM `quest_template` WHERE `ID`=84156;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardChoiceItemID5`,`RewardChoiceItemQuantity5`,`RewardChoiceItemID6`,`RewardChoiceItemQuantity6`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardItem4`,`RewardAmount4`,`RewardSpell`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES ('84156',2,1637,81,0,5,1.0,0,1.0,0,264,0,0,0,12261800583900083122,0,0,0,0,0,0,0,0,0,0,0,0,226885,1,0,0,0,0,0,0,0,0,0,0,'An Earnest Proposition','Acquire 15 Silithus Venom Samples and 20 gold and bring them along with a set of Beaststalker''s Bindings to Mokvar in Orgrimmar.','Hail, $c!  I can tell by your demeanor that you''ve seen and done much in this world.  Yet I''m willing to wager you haven''t seen a piece of armor like this.$B$BPerform a small favor for me and I''ll be willing to trade it to you for an ordinary set of bracers.$B$BI''m in need of a sizeable sample of venom drawn from the spiders and scorpions that inhabit Silithus.  Bring this to me along with a few gold coins and I''ll perform the exchange.','','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=84156;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES (451844,84156,1,0,0,22381,15,0,1,NULL,71139),(451845,84156,1,1,1,16681,1,0,1,NULL,71139),(451846,84156,8,2,-1,0,200000,0,1,NULL,71139);
DELETE FROM `quest_template_addon` WHERE `ID`=84156;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ExclusiveGroup`,`ProvidedItemCount`) VALUES (84156,0,0,0,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=84156;
DELETE FROM `quest_classic_level` WHERE `ID`=84156;
DELETE FROM `quest_template_classic_level` WHERE `ID`=84156;
INSERT INTO `quest_classic_money` (`ID`,`RewardMoney`,`RewardMoneyMaxLevel`) VALUES (84156,-200000,0);
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (84156,60,58,0);
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (84156,2,60);
DELETE FROM `creature_queststarter` WHERE `quest`=84156;
DELETE FROM `gameobject_queststarter` WHERE `quest`=84156;
DELETE FROM `creature_questender` WHERE `quest`=84156;
DELETE FROM `gameobject_questender` WHERE `quest`=84156;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (230317,84156,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (230317,84156,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (230317,230317);

-- 84157 An Earnest Proposition (level 60, min 58, races 12261800583900083122): 230317 gives it, 230317 takes it
DELETE FROM `quest_template` WHERE `ID`=84157;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardChoiceItemID5`,`RewardChoiceItemQuantity5`,`RewardChoiceItemID6`,`RewardChoiceItemQuantity6`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardItem4`,`RewardAmount4`,`RewardSpell`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES ('84157',2,1637,81,0,5,1.0,0,1.0,0,264,0,0,0,12261800583900083122,0,0,0,0,0,0,0,0,0,0,0,0,226929,1,0,0,0,0,0,0,0,0,0,0,'An Earnest Proposition','Acquire 15 Silithus Venom Samples and 20 gold and bring them along with a set of Magister''s Bindings to Mokvar in Orgrimmar.\n','Hail, $c!  I can tell by your demeanor that you''ve seen and done much in this world.  Yet I''m willing to wager you haven''t seen a piece of armor like this.$B$BPerform a small favor for me and I''ll be willing to trade it to you for an ordinary set of bracers.$B$BI''m in need of a sizeable sample of venom drawn from the spiders and scorpions that inhabit Silithus.  Bring this to me along with a few gold coins and I''ll perform the exchange.','','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=84157;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES (451850,84157,1,0,0,22381,15,0,1,NULL,71139),(451851,84157,1,1,1,16683,1,0,1,NULL,71139),(451852,84157,8,2,-1,0,200000,0,1,NULL,71139);
DELETE FROM `quest_template_addon` WHERE `ID`=84157;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ExclusiveGroup`,`ProvidedItemCount`) VALUES (84157,0,0,0,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=84157;
DELETE FROM `quest_classic_level` WHERE `ID`=84157;
DELETE FROM `quest_template_classic_level` WHERE `ID`=84157;
INSERT INTO `quest_classic_money` (`ID`,`RewardMoney`,`RewardMoneyMaxLevel`) VALUES (84157,-200000,0);
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (84157,60,58,0);
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (84157,2,60);
DELETE FROM `creature_queststarter` WHERE `quest`=84157;
DELETE FROM `gameobject_queststarter` WHERE `quest`=84157;
DELETE FROM `creature_questender` WHERE `quest`=84157;
DELETE FROM `gameobject_questender` WHERE `quest`=84157;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (230317,84157,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (230317,84157,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (230317,230317);

-- 84158 An Earnest Proposition (level 60, min 58, races 12261800583900083122): 230317 gives it, 230317 takes it
DELETE FROM `quest_template` WHERE `ID`=84158;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardChoiceItemID5`,`RewardChoiceItemQuantity5`,`RewardChoiceItemID6`,`RewardChoiceItemQuantity6`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardItem4`,`RewardAmount4`,`RewardSpell`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES ('84158',2,1637,81,0,5,1.0,0,1.0,0,264,0,0,0,12261800583900083122,226949,1,226953,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'An Earnest Proposition','Acquire 15 Silithus Venom Samples and 20 gold and bring them along with a set of Devout Bracers to Mokvar in Orgrimmar.\n','Hail, $c!  I can tell by your demeanor that you''ve seen and done much in this world.  Yet I''m willing to wager you haven''t seen a piece of armor like this.$B$BPerform a small favor for me and I''ll be willing to trade it to you for an ordinary set of bracers.$B$BI''m in need of a sizeable sample of venom drawn from the spiders and scorpions that inhabit Silithus.  Bring this to me along with a few gold coins and I''ll perform the exchange.\n','','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=84158;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES (451856,84158,1,0,0,22381,15,0,1,NULL,71139),(451857,84158,1,1,1,16697,1,0,1,NULL,71139),(451858,84158,8,2,-1,0,200000,0,1,NULL,71139);
DELETE FROM `quest_template_addon` WHERE `ID`=84158;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ExclusiveGroup`,`ProvidedItemCount`) VALUES (84158,0,0,0,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=84158;
DELETE FROM `quest_classic_level` WHERE `ID`=84158;
DELETE FROM `quest_template_classic_level` WHERE `ID`=84158;
INSERT INTO `quest_classic_money` (`ID`,`RewardMoney`,`RewardMoneyMaxLevel`) VALUES (84158,-200000,0);
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (84158,60,58,0);
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (84158,2,60);
DELETE FROM `creature_queststarter` WHERE `quest`=84158;
DELETE FROM `gameobject_queststarter` WHERE `quest`=84158;
DELETE FROM `creature_questender` WHERE `quest`=84158;
DELETE FROM `gameobject_questender` WHERE `quest`=84158;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (230317,84158,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (230317,84158,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (230317,230317);

-- 84159 An Earnest Proposition (level 60, min 58, races 12261800583900083122): 230317 gives it, 230317 takes it
DELETE FROM `quest_template` WHERE `ID`=84159;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardChoiceItemID5`,`RewardChoiceItemQuantity5`,`RewardChoiceItemID6`,`RewardChoiceItemQuantity6`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardItem4`,`RewardAmount4`,`RewardSpell`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES ('84159',2,1637,81,0,5,1.0,0,1.0,0,264,0,0,0,12261800583900083122,0,0,0,0,0,0,0,0,0,0,0,0,226830,1,0,0,0,0,0,0,0,0,0,0,'An Earnest Proposition','Acquire 15 Silithus Venom Samples and 20 gold and bring them along with a set of Shadowcraft Bracers to Mokvar in Orgrimmar.\n','Hail, $c!  I can tell by your demeanor that you''ve seen and done much in this world.  Yet I''m willing to wager you haven''t seen a piece of armor like this.$B$BPerform a small favor for me and I''ll be willing to trade it to you for an ordinary set of bracers.$B$BI''m in need of a sizeable sample of venom drawn from the spiders and scorpions that inhabit Silithus.  Bring this to me along with a few gold coins and I''ll perform the exchange.','','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=84159;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES (451862,84159,1,0,0,22381,15,0,1,NULL,71139),(451863,84159,1,1,1,16710,1,0,1,NULL,71139),(451864,84159,8,2,-1,0,200000,0,1,NULL,71139);
DELETE FROM `quest_template_addon` WHERE `ID`=84159;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ExclusiveGroup`,`ProvidedItemCount`) VALUES (84159,0,0,0,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=84159;
DELETE FROM `quest_classic_level` WHERE `ID`=84159;
DELETE FROM `quest_template_classic_level` WHERE `ID`=84159;
INSERT INTO `quest_classic_money` (`ID`,`RewardMoney`,`RewardMoneyMaxLevel`) VALUES (84159,-200000,0);
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (84159,60,58,0);
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (84159,2,60);
DELETE FROM `creature_queststarter` WHERE `quest`=84159;
DELETE FROM `gameobject_queststarter` WHERE `quest`=84159;
DELETE FROM `creature_questender` WHERE `quest`=84159;
DELETE FROM `gameobject_questender` WHERE `quest`=84159;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (230317,84159,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (230317,84159,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (230317,230317);

-- 84160 An Earnest Proposition (level 60, min 58, races 12261800583900083122): 230317 gives it, 230317 takes it
DELETE FROM `quest_template` WHERE `ID`=84160;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardChoiceItemID5`,`RewardChoiceItemQuantity5`,`RewardChoiceItemID6`,`RewardChoiceItemQuantity6`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardItem4`,`RewardAmount4`,`RewardSpell`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES ('84160',2,1637,81,0,5,1.0,0,1.0,0,264,0,0,0,12261800583900083122,227001,1,227009,1,227017,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'An Earnest Proposition','Acquire 15 Silithus Venom Samples and 20 gold and bring them along with a set of Bindings of the Elements to Mokvar in Orgrimmar.\n','Hail, $c!  I can tell by your demeanor that you''ve seen and done much in this world.  Yet I''m willing to wager you haven''t seen a piece of armor like this.$B$BPerform a small favor for me and I''ll be willing to trade it to you for an ordinary set of bracers.$B$BI''m in need of a sizeable sample of venom drawn from the spiders and scorpions that inhabit Silithus.  Bring this to me along with a few gold coins and I''ll perform the exchange.','','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=84160;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES (451868,84160,1,0,0,22381,15,0,1,NULL,71139),(451869,84160,1,1,1,16671,1,0,1,NULL,71139),(451870,84160,8,2,-1,0,200000,0,1,NULL,71139);
DELETE FROM `quest_template_addon` WHERE `ID`=84160;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ExclusiveGroup`,`ProvidedItemCount`) VALUES (84160,0,0,0,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=84160;
DELETE FROM `quest_classic_level` WHERE `ID`=84160;
DELETE FROM `quest_template_classic_level` WHERE `ID`=84160;
INSERT INTO `quest_classic_money` (`ID`,`RewardMoney`,`RewardMoneyMaxLevel`) VALUES (84160,-200000,0);
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (84160,60,58,0);
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (84160,2,60);
DELETE FROM `creature_queststarter` WHERE `quest`=84160;
DELETE FROM `gameobject_queststarter` WHERE `quest`=84160;
DELETE FROM `creature_questender` WHERE `quest`=84160;
DELETE FROM `gameobject_questender` WHERE `quest`=84160;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (230317,84160,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (230317,84160,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (230317,230317);

-- 84161 An Earnest Proposition (level 60, min 58, races 12261800583900083122): 230317 gives it, 230317 takes it
DELETE FROM `quest_template` WHERE `ID`=84161;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardChoiceItemID5`,`RewardChoiceItemQuantity5`,`RewardChoiceItemID6`,`RewardChoiceItemQuantity6`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardItem4`,`RewardAmount4`,`RewardSpell`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES ('84161',2,1637,81,0,5,1.0,0,1.0,0,264,0,0,0,12261800583900083122,0,0,0,0,0,0,0,0,0,0,0,0,226907,1,0,0,0,0,0,0,0,0,0,0,'An Earnest Proposition','Acquire 15 Silithus Venom Samples and 20 gold and bring them along with a set of Dreadmist Bracers to Mokvar in Orgrimmar.','Hail, $c!  I can tell by your demeanor that you''ve seen and done much in this world.  Yet I''m willing to wager you haven''t seen a piece of armor like this.$B$BPerform a small favor for me and I''ll be willing to trade it to you for an ordinary set of bracers.$B$BI''m in need of a sizeable sample of venom drawn from the spiders and scorpions that inhabit Silithus.  Bring this to me along with a few gold coins and I''ll perform the exchange.','','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=84161;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES (451874,84161,1,0,0,22381,15,0,1,NULL,71139),(451875,84161,1,1,1,16703,1,0,1,NULL,71139),(451876,84161,8,2,-1,0,200000,0,1,NULL,71139);
DELETE FROM `quest_template_addon` WHERE `ID`=84161;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ExclusiveGroup`,`ProvidedItemCount`) VALUES (84161,0,0,0,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=84161;
DELETE FROM `quest_classic_level` WHERE `ID`=84161;
DELETE FROM `quest_template_classic_level` WHERE `ID`=84161;
INSERT INTO `quest_classic_money` (`ID`,`RewardMoney`,`RewardMoneyMaxLevel`) VALUES (84161,-200000,0);
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (84161,60,58,0);
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (84161,2,60);
DELETE FROM `creature_queststarter` WHERE `quest`=84161;
DELETE FROM `gameobject_queststarter` WHERE `quest`=84161;
DELETE FROM `creature_questender` WHERE `quest`=84161;
DELETE FROM `gameobject_questender` WHERE `quest`=84161;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (230317,84161,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (230317,84161,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (230317,230317);

-- 84162 An Earnest Proposition (level 60, min 58, races 12261800583900083122): 230317 gives it, 230317 takes it
DELETE FROM `quest_template` WHERE `ID`=84162;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardChoiceItemID5`,`RewardChoiceItemQuantity5`,`RewardChoiceItemID6`,`RewardChoiceItemQuantity6`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardItem4`,`RewardAmount4`,`RewardSpell`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES ('84162',2,1637,81,0,5,1.0,0,1.0,0,8,0,0,0,12261800583900083122,226863,1,226865,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'An Earnest Proposition','Acquire 15 Silithus Venom Samples and 20 gold and bring them along with a set of Bracers of Valor to Mokvar in Orgrimmar.\n','Hail, $c!  I can tell by your demeanor that you''ve seen and done much in this world.  Yet I''m willing to wager you haven''t seen a piece of armor like this.$B$BPerform a small favor for me and I''ll be willing to trade it to you for an ordinary set of bracers.$B$BI''m in need of a sizeable sample of venom drawn from the spiders and scorpions that inhabit Silithus.  Bring this to me along with a few gold coins and I''ll perform the exchange.','','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=84162;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES (451880,84162,1,0,0,22381,15,0,1,NULL,71139),(451881,84162,1,1,1,16735,1,0,1,NULL,71139),(451882,84162,8,2,-1,0,200000,0,1,NULL,71139);
DELETE FROM `quest_template_addon` WHERE `ID`=84162;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ExclusiveGroup`,`ProvidedItemCount`) VALUES (84162,0,0,0,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=84162;
DELETE FROM `quest_classic_level` WHERE `ID`=84162;
DELETE FROM `quest_template_classic_level` WHERE `ID`=84162;
INSERT INTO `quest_classic_money` (`ID`,`RewardMoney`,`RewardMoneyMaxLevel`) VALUES (84162,-200000,0);
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (84162,60,58,0);
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (84162,2,60);
DELETE FROM `creature_queststarter` WHERE `quest`=84162;
DELETE FROM `gameobject_queststarter` WHERE `quest`=84162;
DELETE FROM `creature_questender` WHERE `quest`=84162;
DELETE FROM `gameobject_questender` WHERE `quest`=84162;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (230317,84162,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (230317,84162,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (230317,230317);

-- 84203 Saving the Best for Last (level 60, min 58, races 12261800583900083122): 230317 gives it, 230317 takes it
DELETE FROM `quest_template` WHERE `ID`=84203;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardChoiceItemID5`,`RewardChoiceItemQuantity5`,`RewardChoiceItemID6`,`RewardChoiceItemQuantity6`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardItem4`,`RewardAmount4`,`RewardSpell`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES ('84203',2,1637,81,0,2,1.0,0,1.0,0,8,0,0,0,12261800583900083122,227383,1,227384,1,227385,1,227387,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Saving the Best for Last','Give Mokvar your Wildheart Cowl and Wildheart Vest.','A truly amazing story, $n! You have my thanks, and the heartfelt gratitude of all who were involved, I can assure you. Through your efforts we are delivered from the mistakes of our past.$B$BAs to your reward, I believe I have a few things that you have definitely earned and will truly enjoy.','','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=84203;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES (452079,84203,1,0,0,16720,1,0,1,NULL,71139),(452080,84203,1,1,1,16706,1,0,1,NULL,71139);
DELETE FROM `quest_template_addon` WHERE `ID`=84203;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ExclusiveGroup`,`ProvidedItemCount`) VALUES (84203,0,0,0,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=84203;
DELETE FROM `quest_classic_level` WHERE `ID`=84203;
DELETE FROM `quest_template_classic_level` WHERE `ID`=84203;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (84203,60,58,0);
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (84203,2,60);
DELETE FROM `creature_queststarter` WHERE `quest`=84203;
DELETE FROM `gameobject_queststarter` WHERE `quest`=84203;
DELETE FROM `creature_questender` WHERE `quest`=84203;
DELETE FROM `gameobject_questender` WHERE `quest`=84203;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (230317,84203,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (230317,84203,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (230317,230317);

-- 84207 Saving the Best for Last (level 60, min 58, races 12261800583900083122): 230317 gives it, 230317 takes it
DELETE FROM `quest_template` WHERE `ID`=84207;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardChoiceItemID5`,`RewardChoiceItemQuantity5`,`RewardChoiceItemID6`,`RewardChoiceItemQuantity6`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardItem4`,`RewardAmount4`,`RewardSpell`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES ('84207',2,1637,81,0,2,1.0,0,1.0,0,8,0,0,0,12261800583900083122,0,0,0,0,0,0,0,0,0,0,0,0,226829,1,226825,1,0,0,0,0,0,0,0,0,'Saving the Best for Last','Give Mokvar your Shadowcraft Cap and Shadowcraft Tunic.','A truly amazing story, $n! You have my thanks, and the heartfelt gratitude of all who were involved, I can assure you. Through your efforts we are delivered from the mistakes of our past.$B$BAs to your reward, I believe I have a few things that you have definitely earned and will truly enjoy.','','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=84207;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES (452095,84207,1,0,0,16707,1,0,1,NULL,71139),(452096,84207,1,1,1,16721,1,0,1,NULL,71139);
DELETE FROM `quest_template_addon` WHERE `ID`=84207;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ExclusiveGroup`,`ProvidedItemCount`) VALUES (84207,0,0,0,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=84207;
DELETE FROM `quest_classic_level` WHERE `ID`=84207;
DELETE FROM `quest_template_classic_level` WHERE `ID`=84207;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (84207,60,58,0);
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (84207,2,60);
DELETE FROM `creature_queststarter` WHERE `quest`=84207;
DELETE FROM `gameobject_queststarter` WHERE `quest`=84207;
DELETE FROM `creature_questender` WHERE `quest`=84207;
DELETE FROM `gameobject_questender` WHERE `quest`=84207;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (230317,84207,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (230317,84207,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (230317,230317);


-- progress and reward lines
DELETE FROM `quest_request_items` WHERE `ID`=84155;
INSERT INTO `quest_request_items` (`ID`,`EmoteOnComplete`,`EmoteOnIncomplete`,`EmoteOnCompleteDelay`,`EmoteOnIncompleteDelay`,`CompletionText`,`VerifiedBuild`) VALUES (84155,0,0,0,0,'Have you obtained the items I require, $n?',0);
DELETE FROM `quest_offer_reward` WHERE `ID`=84155;
INSERT INTO `quest_offer_reward` (`ID`,`Emote1`,`Emote2`,`Emote3`,`Emote4`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`EmoteDelay4`,`RewardText`,`VerifiedBuild`) VALUES (84155,0,0,0,0,0,0,0,0,'Ah, yes. Mux will be quite happy with this. Those bracers were part of a larger armor set. If you''re interested in providing me with further assistance, I''d be willing to consider parting with the rest of it.',0);
DELETE FROM `quest_request_items` WHERE `ID`=84156;
INSERT INTO `quest_request_items` (`ID`,`EmoteOnComplete`,`EmoteOnIncomplete`,`EmoteOnCompleteDelay`,`EmoteOnIncompleteDelay`,`CompletionText`,`VerifiedBuild`) VALUES (84156,0,0,0,0,'Have you obtained the items I require, $n?',0);
DELETE FROM `quest_offer_reward` WHERE `ID`=84156;
INSERT INTO `quest_offer_reward` (`ID`,`Emote1`,`Emote2`,`Emote3`,`Emote4`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`EmoteDelay4`,`RewardText`,`VerifiedBuild`) VALUES (84156,0,0,0,0,0,0,0,0,'Ah, yes. Mux will be quite happy with this. Those bracers were part of a larger armor set. If you''re interested in providing me with further assistance, I''d be willing to consider parting with the rest of it.',0);
DELETE FROM `quest_request_items` WHERE `ID`=84157;
INSERT INTO `quest_request_items` (`ID`,`EmoteOnComplete`,`EmoteOnIncomplete`,`EmoteOnCompleteDelay`,`EmoteOnIncompleteDelay`,`CompletionText`,`VerifiedBuild`) VALUES (84157,0,0,0,0,'Have you obtained the items I require, $n?',0);
DELETE FROM `quest_offer_reward` WHERE `ID`=84157;
INSERT INTO `quest_offer_reward` (`ID`,`Emote1`,`Emote2`,`Emote3`,`Emote4`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`EmoteDelay4`,`RewardText`,`VerifiedBuild`) VALUES (84157,0,0,0,0,0,0,0,0,'Ah, yes. Mux will be quite happy with this. Those bracers were part of a larger armor set. If you''re interested in providing me with further assistance, I''d be willing to consider parting with the rest of it.',0);
DELETE FROM `quest_request_items` WHERE `ID`=84158;
INSERT INTO `quest_request_items` (`ID`,`EmoteOnComplete`,`EmoteOnIncomplete`,`EmoteOnCompleteDelay`,`EmoteOnIncompleteDelay`,`CompletionText`,`VerifiedBuild`) VALUES (84158,0,0,0,0,'Have you obtained the items I require, $n?',0);
DELETE FROM `quest_offer_reward` WHERE `ID`=84158;
INSERT INTO `quest_offer_reward` (`ID`,`Emote1`,`Emote2`,`Emote3`,`Emote4`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`EmoteDelay4`,`RewardText`,`VerifiedBuild`) VALUES (84158,0,0,0,0,0,0,0,0,'Ah, yes. Mux will be quite happy with this. Those bracers were part of a larger armor set. If you''re interested in providing me with further assistance, I''d be willing to consider parting with the rest of it.',0);
DELETE FROM `quest_request_items` WHERE `ID`=84159;
INSERT INTO `quest_request_items` (`ID`,`EmoteOnComplete`,`EmoteOnIncomplete`,`EmoteOnCompleteDelay`,`EmoteOnIncompleteDelay`,`CompletionText`,`VerifiedBuild`) VALUES (84159,0,0,0,0,'Have you obtained the items I require, $n?',0);
DELETE FROM `quest_offer_reward` WHERE `ID`=84159;
INSERT INTO `quest_offer_reward` (`ID`,`Emote1`,`Emote2`,`Emote3`,`Emote4`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`EmoteDelay4`,`RewardText`,`VerifiedBuild`) VALUES (84159,0,0,0,0,0,0,0,0,'Ah, yes. Mux will be quite happy with this. Those bracers were part of a larger armor set. If you''re interested in providing me with further assistance, I''d be willing to consider parting with the rest of it.',0);
DELETE FROM `quest_request_items` WHERE `ID`=84160;
INSERT INTO `quest_request_items` (`ID`,`EmoteOnComplete`,`EmoteOnIncomplete`,`EmoteOnCompleteDelay`,`EmoteOnIncompleteDelay`,`CompletionText`,`VerifiedBuild`) VALUES (84160,0,0,0,0,'Have you obtained the items I require, $n?',0);
DELETE FROM `quest_offer_reward` WHERE `ID`=84160;
INSERT INTO `quest_offer_reward` (`ID`,`Emote1`,`Emote2`,`Emote3`,`Emote4`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`EmoteDelay4`,`RewardText`,`VerifiedBuild`) VALUES (84160,0,0,0,0,0,0,0,0,'Ah, yes. That old goblin shall be quite happy with this blood. Those bracers were part of a larger armor set. If you''re interested in providing me with further assistance I''d be willing to consider parting with the rest of it.',0);
DELETE FROM `quest_request_items` WHERE `ID`=84161;
INSERT INTO `quest_request_items` (`ID`,`EmoteOnComplete`,`EmoteOnIncomplete`,`EmoteOnCompleteDelay`,`EmoteOnIncompleteDelay`,`CompletionText`,`VerifiedBuild`) VALUES (84161,0,0,0,0,'Have you obtained the items I require, $n?',0);
DELETE FROM `quest_offer_reward` WHERE `ID`=84161;
INSERT INTO `quest_offer_reward` (`ID`,`Emote1`,`Emote2`,`Emote3`,`Emote4`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`EmoteDelay4`,`RewardText`,`VerifiedBuild`) VALUES (84161,0,0,0,0,0,0,0,0,'Ah, yes. Mux will be quite happy with this. Those bracers were part of a larger armor set. If you''re interested in providing me with further assistance, I''d be willing to consider parting with the rest of it.',0);
DELETE FROM `quest_request_items` WHERE `ID`=84162;
INSERT INTO `quest_request_items` (`ID`,`EmoteOnComplete`,`EmoteOnIncomplete`,`EmoteOnCompleteDelay`,`EmoteOnIncompleteDelay`,`CompletionText`,`VerifiedBuild`) VALUES (84162,0,0,0,0,'Have you obtained the items I require, $n?',0);
DELETE FROM `quest_offer_reward` WHERE `ID`=84162;
INSERT INTO `quest_offer_reward` (`ID`,`Emote1`,`Emote2`,`Emote3`,`Emote4`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`EmoteDelay4`,`RewardText`,`VerifiedBuild`) VALUES (84162,0,0,0,0,0,0,0,0,'Ah, yes. Mux will be quite happy with this. Those bracers were part of a larger armor set. If you''re interested in providing me with further assistance, I''d be willing to consider parting with the rest of it.',0);
DELETE FROM `quest_request_items` WHERE `ID`=84203;
INSERT INTO `quest_request_items` (`ID`,`EmoteOnComplete`,`EmoteOnIncomplete`,`EmoteOnCompleteDelay`,`EmoteOnIncompleteDelay`,`CompletionText`,`VerifiedBuild`) VALUES (84203,0,0,0,0,'Are you ready to give me your Wildheart pieces in exchange for your new Feralheart Cowl and Vest?',0);
DELETE FROM `quest_offer_reward` WHERE `ID`=84203;
INSERT INTO `quest_offer_reward` (`ID`,`Emote1`,`Emote2`,`Emote3`,`Emote4`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`EmoteDelay4`,`RewardText`,`VerifiedBuild`) VALUES (84203,0,0,0,0,0,0,0,0,'I will truly miss you, $n. There is a debt that I owe you, which I may never be able to repay. Enjoy your new head and chest armor. May it protect you for a long time to come, and help you to achieve even greater honor!',0);
-- each quest takes one class's tier 0 pieces: only that class sees it (as 2026_12_01_73/_75 did at Deliana and Mokvar)
UPDATE `quest_template_addon` SET `AllowableClasses`=1024 WHERE `ID` IN (84155,84203);
UPDATE `quest_template_addon` SET `AllowableClasses`=4 WHERE `ID` IN (84156);
UPDATE `quest_template_addon` SET `AllowableClasses`=128 WHERE `ID` IN (84157);
UPDATE `quest_template_addon` SET `AllowableClasses`=16 WHERE `ID` IN (84158);
UPDATE `quest_template_addon` SET `AllowableClasses`=8 WHERE `ID` IN (84159,84207);
UPDATE `quest_template_addon` SET `AllowableClasses`=64 WHERE `ID` IN (84160);
UPDATE `quest_template_addon` SET `AllowableClasses`=256 WHERE `ID` IN (84161);
UPDATE `quest_template_addon` SET `AllowableClasses`=1 WHERE `ID` IN (84162);
