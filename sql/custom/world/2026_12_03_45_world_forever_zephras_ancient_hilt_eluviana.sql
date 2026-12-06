-- Zephras Isle hidden weapon: The Ancient Hilt 93161 and Eluvi'ana 97029 (Ealaane Nimbuswalker, Ruins of Ban'aethal). Players
-- talk about this chain (gap list gapfind-1203, section 1); our realm had the NPC, the hilt and the sword objects, the blade and
-- the sword items, but neither quest, so the hilt offered nothing and the blade never dropped (its chest needed 97029 active).
-- Quest records from EG Link (Efficient Games, CC BY 4.0, live build 71139): titles, texts, flags, objectives (ids 472389 and
-- 474836), StartItem 272313, rewards (Ancient Hilt keepsake 282315; the sword Eluvi'ana 276188). Ender of both = Ealaane
-- (Wowhead WoW Forever; 97029's own objective names her). The hilt (object 676059, a quest giver object, spawned on Zephras by
-- 2026_11_21_90) offers 93161.
-- INFERRED, a live capture should replace it:
--   * 93161 needs An Unfortunate End 98372 done: the quest text is read "in your torchlight", and that quest gives the Night
--     Watchman's Torch (item 280612, spell 1309410 makes an area trigger around the player, properties 45345, which we do not
--     have). How live hides the hilt from players without the torch is not known; the hilt stays visible here.
--   * The Ancient Sword chest 618822 gives the blade 264501 without 97029 (Wowhead comment: Eluvi'ana is offered only after the
--     sword is looted); it gives it after 93161 is done, while 97029 is not done and the blade is not already in the bags.
--   * Ealaane offers 97029 while the blade is in the bags.
-- Not added: 99267, the second An Unfortunate End: no source says who gives it or for whom (EG has its rewards only).
-- Safe to run again: every row is replaced by key.

-- 93161 The Ancient Hilt (level 60, min 1, all): the hilt in the ruins gives it, Ealaane takes it
DELETE FROM `quest_template` WHERE `ID`=93161;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardItem1`,`RewardAmount1`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (93161,2,16593,0,0,0,1.0,0,1.0,272313,2097152,0,0,0,18446744073709551615,282315,1,'The Ancient Hilt','Find someone who would be interested in the Ancient Hilt you found in the ruins of Ban''aethal.','In the faint illumination of your torchlight, you can make out a small glint of metal. Upon further inspection, it''s clear that this is the broken hilt of an ancient sword.\n\nDespite missing a blade, you can clearly see that this hilt is a product of masterful workmanship. This is a precious heirloom, and there may be those who are interested to learn more about this.','','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=93161;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES (472389,93161,1,0,0,272313,1,0,1,NULL,71139);
DELETE FROM `quest_template_addon` WHERE `ID`=93161;
DELETE FROM `quest_classic_money` WHERE `ID`=93161;
DELETE FROM `quest_classic_level` WHERE `ID`=93161;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (93161,60,1,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=93161;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (93161,2,60);
DELETE FROM `creature_queststarter` WHERE `quest`=93161;
DELETE FROM `gameobject_queststarter` WHERE `quest`=93161;
DELETE FROM `creature_questender` WHERE `quest`=93161;
DELETE FROM `gameobject_questender` WHERE `quest`=93161;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`SpecialFlags`,`ProvidedItemCount`) VALUES (93161,0,0,98372,0,1);
INSERT INTO `gameobject_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (676059,93161,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (259012,93161,0);

-- 97029 Eluvi'ana (level 60, min 1, all; live QuestType 0): Ealaane gives and takes it
DELETE FROM `quest_template` WHERE `ID`=97029;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardItem1`,`RewardAmount1`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (97029,0,16593,0,0,0,1.0,0,1.0,0,18874368,0,0,0,18446744073709551615,276188,1,'Eluvi''ana','Deliver the Ancient Skyborne Blade to Ealaane Nimbuswalker to learn more about it.','','','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=97029;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES (474836,97029,1,0,1,264501,1,0,1,NULL,71139);
DELETE FROM `quest_template_addon` WHERE `ID`=97029;
DELETE FROM `quest_classic_money` WHERE `ID`=97029;
DELETE FROM `quest_classic_level` WHERE `ID`=97029;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (97029,60,1,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=97029;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (97029,2,60);
DELETE FROM `creature_queststarter` WHERE `quest`=97029;
DELETE FROM `gameobject_queststarter` WHERE `quest`=97029;
DELETE FROM `creature_questender` WHERE `quest`=97029;
DELETE FROM `gameobject_questender` WHERE `quest`=97029;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`SpecialFlags`,`ProvidedItemCount`) VALUES (97029,0,0,93161,0,0);
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (259012,97029,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (259012,97029,0);
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=19 AND `SourceEntry`=97029;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`ConditionStringValue1`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(19,0,97029,0,0,2,0,264501,1,0,'',0,0,0,'','Eluvi''ana - offered while the Ancient Skyborne Blade is in the bags');

-- The Ancient Sword 618822: no quest needed to open it; the blade only after 93161, before 97029, not twice
UPDATE `gameobject_template` SET `Data8`=0 WHERE `entry`=618822;
UPDATE `gameobject_loot_template` SET `QuestRequired`=0 WHERE `Entry`=618822 AND `Item`=264501;
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=4 AND `SourceGroup`=618822 AND `SourceEntry`=264501;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`ConditionStringValue1`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(4,618822,264501,0,0,8,0,93161,0,0,'',0,0,0,'','Ancient Sword - blade only after The Ancient Hilt'),
(4,618822,264501,0,0,8,0,97029,0,0,'',1,0,0,'','Ancient Sword - and not after Eluvi''ana'),
(4,618822,264501,0,0,2,0,264501,1,1,'',1,0,0,'','Ancient Sword - and not while one is in the bags or bank');
