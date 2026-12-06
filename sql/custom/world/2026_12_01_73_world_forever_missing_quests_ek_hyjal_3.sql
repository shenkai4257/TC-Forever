-- WoW Forever: Forever quests players do on the live realm (build 1.60.1.71139) that our world did not have (Eastern Kingdoms
-- and Mount Hyjal, batch 3: the Ironforge tier 0.5 quests; earlier batches 2026_11_22_80/83/91, 2026_11_25_40, 2026_11_29_90,
-- 2026_12_01_70/72). Full live record: title, story, objective line, levels, races, flags, objectives with
-- their live ids, rewards, start item, the giver's progress and reward lines, and the quest item drops they need.
-- Quest records and lines: Data from Efficient Games (https://efficient.games), licensed under CC BY 4.0
-- (https://creativecommons.org/licenses/by/4.0/). Source: github.com/JIVESCORP/eg-link-output-wowf quests.enUS, texts.enUS, npcs.
-- Changed: picked and converted to our tables.
-- Who starts and ends each quest, quest chains, story/progress/reward lines EG Link lacks, and quest item drop chances:
-- Icy Veins WoW Forever database (db.icy-veins.com/wow-forever) and Wowhead Forever quest and item pages.
-- Every giver and turn-in here is on both the Wowhead Forever quest page and the Icy Veins page (read 2026-12-01).
-- Only quests whose giver, turn-in and every objective target exist and are spawned in our world are here.
-- Previous-quest locks only where the Icy Veins quest chain and a second source agree. Safe to run again: every row is replaced by key.


-- 84147 An Earnest Proposition (level 60, min 58, live build 71139)
DELETE FROM `quest_template` WHERE `ID`=84147;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (84147,2,1537,81,0,5,2.0,0,1.0,0,0,264,0,0,0,18446744073709551615,226796,1,226788,1,226782,1,226775,1,'An Earnest Proposition','Acquire 15 Winterspring Blood Samples and 20 gold and bring them along with a set of Wildheart Bracers to Deliana in Ironforge.','Well met, $c.  I''ve something that might interest you.

I have in my possession a set of armor much like the one worn by those of your profession, but of much higher quality.  I''d be willing to trade the bracers for ordinary ones in exchange for a small favor.

The blood of the frostsabers and bears that inhabit Winterspring has properties I''m in need of at the moment.  Bring me a sizeable sample of it along with the bracers and a small amount of gold.  You shall find the effort worth your while.','','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=84147;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES (451790,84147,1,0,0,21928,15,0,1,NULL,71139),(451791,84147,1,1,1,16714,1,0,1,NULL,71139),(451792,84147,8,2,-1,0,200000,0,1,NULL,71139);
DELETE FROM `quest_template_addon` WHERE `ID`=84147;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ProvidedItemCount`) VALUES (84147,0,0,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=84147;
INSERT INTO `quest_classic_money` (`ID`,`RewardMoney`,`RewardMoneyMaxLevel`) VALUES (84147,-200000,0);
DELETE FROM `quest_classic_level` WHERE `ID`=84147;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (84147,60,58,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=84147;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (84147,2,60);
DELETE FROM `quest_offer_reward` WHERE `ID`=84147;
INSERT INTO `quest_offer_reward` (`ID`,`Emote1`,`Emote2`,`Emote3`,`Emote4`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`EmoteDelay4`,`RewardText`,`VerifiedBuild`) VALUES (84147,0,0,0,0,0,0,0,0,'Excellent!  Let''s perform the trade then.  It''s hard to part with this excellent armor, but I''m afraid I won''t be needing it any time soon.

If you''re interested in performing more work for me, I might be willing to give up the rest of the pieces.',71139);
DELETE FROM `quest_request_items` WHERE `ID`=84147;
INSERT INTO `quest_request_items` (`ID`,`EmoteOnComplete`,`EmoteOnIncomplete`,`EmoteOnCompleteDelay`,`EmoteOnIncompleteDelay`,`CompletionText`,`VerifiedBuild`) VALUES (84147,0,0,0,0,'Have you brought me what I requested of you, $n?',71139);
DELETE FROM `creature_queststarter` WHERE `quest`=84147;
DELETE FROM `gameobject_queststarter` WHERE `quest`=84147;
DELETE FROM `creature_questender` WHERE `quest`=84147;
DELETE FROM `gameobject_questender` WHERE `quest`=84147;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (230319,84147,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (230319,84147,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (230319);

-- 84148 An Earnest Proposition (level 60, min 58, live build 71139)
DELETE FROM `quest_template` WHERE `ID`=84148;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardItem1`,`RewardAmount1`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (84148,2,1537,81,0,5,2.0,0,1.0,0,0,264,0,0,0,18446744073709551615,226885,1,'An Earnest Proposition','Acquire 15 Winterspring Blood Samples and 20 gold and bring them along with a set of Beaststalker''s Bindings to Deliana in Ironforge.','Well met, $c.  I''ve something that might interest you.

I have in my possession a set of armor much like the one worn by those of your profession, but of much higher quality.  I''d be willing to trade the bracers for ordinary ones in exchange for a small favor.

The blood of the frostsabers and bears that inhabit Winterspring has properties I''m in need of at the moment.  Bring me a sizeable sample of it along with the bracers and a small amount of gold.  You shall find the effort worth your while.','','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=84148;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES (451796,84148,1,0,0,21928,15,0,1,NULL,71139),(451797,84148,1,1,1,16681,1,0,1,NULL,71139),(451798,84148,8,2,-1,0,200000,0,1,NULL,71139);
DELETE FROM `quest_template_addon` WHERE `ID`=84148;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ProvidedItemCount`) VALUES (84148,0,0,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=84148;
INSERT INTO `quest_classic_money` (`ID`,`RewardMoney`,`RewardMoneyMaxLevel`) VALUES (84148,-200000,0);
DELETE FROM `quest_classic_level` WHERE `ID`=84148;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (84148,60,58,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=84148;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (84148,2,60);
DELETE FROM `quest_offer_reward` WHERE `ID`=84148;
INSERT INTO `quest_offer_reward` (`ID`,`Emote1`,`Emote2`,`Emote3`,`Emote4`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`EmoteDelay4`,`RewardText`,`VerifiedBuild`) VALUES (84148,0,0,0,0,0,0,0,0,'Excellent!  Let''s perform the trade then.  It''s hard to part with this excellent armor, but I''m afraid I won''t be needing it any time soon.

If you''re interested in performing more work for me, I might be willing to give up the rest of the pieces.',71139);
DELETE FROM `quest_request_items` WHERE `ID`=84148;
INSERT INTO `quest_request_items` (`ID`,`EmoteOnComplete`,`EmoteOnIncomplete`,`EmoteOnCompleteDelay`,`EmoteOnIncompleteDelay`,`CompletionText`,`VerifiedBuild`) VALUES (84148,0,0,0,0,'Have you brought me what I requested of you, $n?',71139);
DELETE FROM `creature_queststarter` WHERE `quest`=84148;
DELETE FROM `gameobject_queststarter` WHERE `quest`=84148;
DELETE FROM `creature_questender` WHERE `quest`=84148;
DELETE FROM `gameobject_questender` WHERE `quest`=84148;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (230319,84148,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (230319,84148,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (230319);

-- 84149 An Earnest Proposition (level 60, min 58, live build 71139)
DELETE FROM `quest_template` WHERE `ID`=84149;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardItem1`,`RewardAmount1`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (84149,2,1537,81,0,5,2.0,0,1.0,0,0,264,0,0,0,18446744073709551615,226929,1,'An Earnest Proposition','Acquire 15 Winterspring Blood Samples and 20 gold and bring them along with a set of Magister''s Bindings to Deliana in Ironforge.','Well met, $c.  I''ve something that might interest you.

I have in my possession a set of armor much like the one worn by those of your profession, but of much higher quality.  I''d be willing to trade the bracers for ordinary ones in exchange for a small favor.

The blood of the frostsabers and bears that inhabit Winterspring has properties I''m in need of at the moment.  Bring me a sizeable sample of it along with the bracers and a small amount of gold.  You shall find the effort worth your while.','','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=84149;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES (451802,84149,1,0,0,21928,15,0,1,NULL,71139),(451803,84149,1,1,1,16683,1,0,1,NULL,71139),(451804,84149,8,2,-1,0,200000,0,1,NULL,71139);
DELETE FROM `quest_template_addon` WHERE `ID`=84149;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ProvidedItemCount`) VALUES (84149,0,0,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=84149;
INSERT INTO `quest_classic_money` (`ID`,`RewardMoney`,`RewardMoneyMaxLevel`) VALUES (84149,-200000,0);
DELETE FROM `quest_classic_level` WHERE `ID`=84149;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (84149,60,58,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=84149;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (84149,2,60);
DELETE FROM `quest_offer_reward` WHERE `ID`=84149;
INSERT INTO `quest_offer_reward` (`ID`,`Emote1`,`Emote2`,`Emote3`,`Emote4`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`EmoteDelay4`,`RewardText`,`VerifiedBuild`) VALUES (84149,0,0,0,0,0,0,0,0,'Excellent!  Let''s perform the trade then.  It''s hard to part with this excellent armor, but I''m afraid I won''t be needing it any time soon.

If you''re interested in performing more work for me, I might be willing to give up the rest of the pieces.',71139);
DELETE FROM `quest_request_items` WHERE `ID`=84149;
INSERT INTO `quest_request_items` (`ID`,`EmoteOnComplete`,`EmoteOnIncomplete`,`EmoteOnCompleteDelay`,`EmoteOnIncompleteDelay`,`CompletionText`,`VerifiedBuild`) VALUES (84149,0,0,0,0,'Have you brought me what I requested of you, $n?',71139);
DELETE FROM `creature_queststarter` WHERE `quest`=84149;
DELETE FROM `gameobject_queststarter` WHERE `quest`=84149;
DELETE FROM `creature_questender` WHERE `quest`=84149;
DELETE FROM `gameobject_questender` WHERE `quest`=84149;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (230319,84149,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (230319,84149,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (230319);

-- 84150 An Earnest Proposition (level 60, min 58, live build 71139)
DELETE FROM `quest_template` WHERE `ID`=84150;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (84150,2,1537,81,0,5,2.0,0,1.0,0,0,264,0,0,0,18446744073709551615,226985,1,226977,1,226970,1,'An Earnest Proposition','Acquire 15 Winterspring Blood Samples and 20 gold and bring them along with a set of Lightforge Bracers to Deliana in Ironforge.','Well met, $c.  I''ve something that might interest you.

I have in my possession a set of armor much like the one worn by those of your profession, but of much higher quality.  I''d be willing to trade the bracers for ordinary ones in exchange for a small favor.

The blood of the frostsabers and bears that inhabit Winterspring has properties I''m in need of at the moment.  Bring me a sizeable sample of it along with the bracers and a small amount of gold.  You shall find the effort worth your while.','','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=84150;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES (451808,84150,1,0,0,21928,15,0,1,NULL,71139),(451809,84150,1,1,1,16722,1,0,1,NULL,71139),(451810,84150,8,2,-1,0,200000,0,1,NULL,71139);
DELETE FROM `quest_template_addon` WHERE `ID`=84150;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ProvidedItemCount`) VALUES (84150,0,0,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=84150;
INSERT INTO `quest_classic_money` (`ID`,`RewardMoney`,`RewardMoneyMaxLevel`) VALUES (84150,-200000,0);
DELETE FROM `quest_classic_level` WHERE `ID`=84150;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (84150,60,58,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=84150;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (84150,2,60);
DELETE FROM `quest_offer_reward` WHERE `ID`=84150;
INSERT INTO `quest_offer_reward` (`ID`,`Emote1`,`Emote2`,`Emote3`,`Emote4`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`EmoteDelay4`,`RewardText`,`VerifiedBuild`) VALUES (84150,0,0,0,0,0,0,0,0,'Excellent!  Let''s perform the trade then.  It''s hard to part with this excellent armor, but I''m afraid I won''t be needing it any time soon.

If you''re interested in performing more work for me, I might be willing to give up the rest of the pieces.',71139);
DELETE FROM `quest_request_items` WHERE `ID`=84150;
INSERT INTO `quest_request_items` (`ID`,`EmoteOnComplete`,`EmoteOnIncomplete`,`EmoteOnCompleteDelay`,`EmoteOnIncompleteDelay`,`CompletionText`,`VerifiedBuild`) VALUES (84150,0,0,0,0,'Have you brought me what I requested of you, $n?',71139);
DELETE FROM `creature_queststarter` WHERE `quest`=84150;
DELETE FROM `gameobject_queststarter` WHERE `quest`=84150;
DELETE FROM `creature_questender` WHERE `quest`=84150;
DELETE FROM `gameobject_questender` WHERE `quest`=84150;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (230319,84150,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (230319,84150,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (230319);

-- 84154 An Earnest Proposition (level 60, min 58, live build 71139)
DELETE FROM `quest_template` WHERE `ID`=84154;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (84154,2,1537,81,0,5,2.0,0,1.0,0,0,264,0,0,0,18446744073709551615,226865,1,226863,1,'An Earnest Proposition','Acquire 15 Winterspring Blood Samples and 20 gold and bring them along with a set of Bracers of Valor to Deliana in Ironforge.','Well met, $c.  I''ve something that might interest you.

I have in my possession a set of armor much like the one worn by those of your profession, but of much higher quality.  I''d be willing to trade the bracers for ordinary ones in exchange for a small favor.

The blood of the frostsabers and bears that inhabit Winterspring has properties I''m in need of at the moment.  Bring me a sizeable sample of it along with the bracers and a small amount of gold.  You shall find the effort worth your while.
','','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=84154;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES (451832,84154,1,0,0,21928,15,0,1,NULL,71139),(451833,84154,1,1,1,16735,1,0,1,NULL,71139),(451834,84154,8,2,-1,0,200000,0,1,NULL,71139);
DELETE FROM `quest_template_addon` WHERE `ID`=84154;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ProvidedItemCount`) VALUES (84154,0,0,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=84154;
INSERT INTO `quest_classic_money` (`ID`,`RewardMoney`,`RewardMoneyMaxLevel`) VALUES (84154,-200000,0);
DELETE FROM `quest_classic_level` WHERE `ID`=84154;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (84154,60,58,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=84154;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (84154,2,60);
DELETE FROM `quest_offer_reward` WHERE `ID`=84154;
INSERT INTO `quest_offer_reward` (`ID`,`Emote1`,`Emote2`,`Emote3`,`Emote4`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`EmoteDelay4`,`RewardText`,`VerifiedBuild`) VALUES (84154,0,0,0,0,0,0,0,0,'Excellent!  Let''s perform the trade then.  It''s hard to part with this excellent armor, but I''m afraid I won''t be needing it any time soon.

If you''re interested in performing more work for me, I might be willing to give up the rest of the pieces.',71139);
DELETE FROM `quest_request_items` WHERE `ID`=84154;
INSERT INTO `quest_request_items` (`ID`,`EmoteOnComplete`,`EmoteOnIncomplete`,`EmoteOnCompleteDelay`,`EmoteOnIncompleteDelay`,`CompletionText`,`VerifiedBuild`) VALUES (84154,0,0,0,0,'Have you brought me what I requested of you, $n?',71139);
DELETE FROM `creature_queststarter` WHERE `quest`=84154;
DELETE FROM `gameobject_queststarter` WHERE `quest`=84154;
DELETE FROM `creature_questender` WHERE `quest`=84154;
DELETE FROM `gameobject_questender` WHERE `quest`=84154;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (230319,84154,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (230319,84154,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (230319);

-- 84169 Just Compensation (level 60, min 58, live build 71139)
DELETE FROM `quest_template` WHERE `ID`=84169;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (84169,2,1537,81,8929,7,2.0,0,1.0,0,0,8,0,0,0,6130900294268439629,226911,1,226905,1,'Just Compensation','Bring a Dreadmist Belt and a set of Dreadmist Wraps to Deliana in Ironforge.','You kept your word and brought the device built by Mux.  I believe a reward is in order if I''m to keep you interested in saving my skin.  Bring me the belt and set of gloves that you wish to upgrade.  I promise the ones I give you in return will be far superior.','','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=84169;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES (451911,84169,1,0,0,16702,1,0,1,NULL,71139),(451912,84169,1,1,1,16705,1,0,1,NULL,71139);
DELETE FROM `quest_template_addon` WHERE `ID`=84169;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ProvidedItemCount`) VALUES (84169,0,0,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=84169;
DELETE FROM `quest_classic_level` WHERE `ID`=84169;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (84169,60,58,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=84169;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (84169,2,60);
DELETE FROM `quest_offer_reward` WHERE `ID`=84169;
INSERT INTO `quest_offer_reward` (`ID`,`Emote1`,`Emote2`,`Emote3`,`Emote4`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`EmoteDelay4`,`RewardText`,`VerifiedBuild`) VALUES (84169,0,0,0,0,0,0,0,0,'You''ve kept your end of the bargain, I shall keep mine.

Just remember that I''m holding on to the best pieces until your work is finished.',71139);
DELETE FROM `quest_request_items` WHERE `ID`=84169;
INSERT INTO `quest_request_items` (`ID`,`EmoteOnComplete`,`EmoteOnIncomplete`,`EmoteOnCompleteDelay`,`EmoteOnIncompleteDelay`,`CompletionText`,`VerifiedBuild`) VALUES (84169,0,0,0,0,'You''re ready to perform the trade?',71139);
DELETE FROM `creature_queststarter` WHERE `quest`=84169;
DELETE FROM `gameobject_queststarter` WHERE `quest`=84169;
DELETE FROM `creature_questender` WHERE `quest`=84169;
DELETE FROM `gameobject_questender` WHERE `quest`=84169;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (230319,84169,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (230319,84169,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (230319);

-- 97447 An Earnest Proposition (level 60, min 58, live build 71139)
DELETE FROM `quest_template` WHERE `ID`=97447;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (97447,2,1537,81,0,5,1.0,0,1.0,0,0,264,0,0,0,6130900294268439629,227001,1,227009,1,227017,1,'An Earnest Proposition','Acquire 15 Winterspring Blood Samples and 20 gold and bring them along with a set of Bindings of the Elements to Deliana in Ironforge.','Well met, $c. I''ve something that might interest you.

I have in my possession a set of armor much like the one worn by those of your profession, but of much higher quality. I''d be willing to trade the bracers for ordinary ones in exchange for a small favor.

The blood of the frostsabers and bears that inhabit Winterspring has properties I''m in need of at the moment. Bring me a sizeable sample of it along with the bracers and a small amount of gold. You shall find the effort worth your while.','','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=97447;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES (475911,97447,1,0,2,21928,15,0,1,NULL,71139),(475912,97447,1,1,3,16671,1,0,1,NULL,71139),(475913,97447,8,2,-1,0,200000,0,1,NULL,71139);
DELETE FROM `quest_template_addon` WHERE `ID`=97447;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ProvidedItemCount`) VALUES (97447,0,0,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=97447;
INSERT INTO `quest_classic_money` (`ID`,`RewardMoney`,`RewardMoneyMaxLevel`) VALUES (97447,-200000,0);
DELETE FROM `quest_classic_level` WHERE `ID`=97447;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (97447,60,58,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=97447;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (97447,2,60);
DELETE FROM `quest_offer_reward` WHERE `ID`=97447;
INSERT INTO `quest_offer_reward` (`ID`,`Emote1`,`Emote2`,`Emote3`,`Emote4`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`EmoteDelay4`,`RewardText`,`VerifiedBuild`) VALUES (97447,0,0,0,0,0,0,0,0,'Excellent! Let''s perform the trade then. It''s hard to part with this excellent armor, but I''m afraid I won''t be needing it any time soon.

If you''re interested in performing more work for me, I might be willing to give up the rest of the pieces.',71139);
DELETE FROM `quest_request_items` WHERE `ID`=97447;
INSERT INTO `quest_request_items` (`ID`,`EmoteOnComplete`,`EmoteOnIncomplete`,`EmoteOnCompleteDelay`,`EmoteOnIncompleteDelay`,`CompletionText`,`VerifiedBuild`) VALUES (97447,0,0,0,0,'Have you brought me what I requested of you, $n?',71139);
DELETE FROM `creature_queststarter` WHERE `quest`=97447;
DELETE FROM `gameobject_queststarter` WHERE `quest`=97447;
DELETE FROM `creature_questender` WHERE `quest`=97447;
DELETE FROM `gameobject_questender` WHERE `quest`=97447;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (230319,97447,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (230319,97447,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (230319);

-- Class limits for the Forever tier 0.5 quests (An Earnest Proposition / Just Compensation at Deliana and Mokvar). Each one takes
-- one class's tier 0 pieces, and the matching classic quest with the same pieces (8905-8944) is limited to that class, so these are
-- too; without it every character saw all of them. 97411-97414 and 97448-97450 already had theirs. 84179 (Wildheart pieces with no
-- classic twin) is left as it is.
UPDATE `quest_template_addon` SET `AllowableClasses`=1 WHERE `ID` IN (84154,84170,84178);
UPDATE `quest_template_addon` SET `AllowableClasses`=2 WHERE `ID` IN (84150,84166);
UPDATE `quest_template_addon` SET `AllowableClasses`=4 WHERE `ID` IN (84148,84164,84172);
UPDATE `quest_template_addon` SET `AllowableClasses`=8 WHERE `ID` IN (84152,84168,84175);
UPDATE `quest_template_addon` SET `AllowableClasses`=16 WHERE `ID` IN (84151,84167,84174);
UPDATE `quest_template_addon` SET `AllowableClasses`=64 WHERE `ID` IN (84176,97447);
UPDATE `quest_template_addon` SET `AllowableClasses`=128 WHERE `ID` IN (84149,84165,84173);
UPDATE `quest_template_addon` SET `AllowableClasses`=256 WHERE `ID` IN (84153,84169,84177);
UPDATE `quest_template_addon` SET `AllowableClasses`=1024 WHERE `ID` IN (84147,84163,84171);
