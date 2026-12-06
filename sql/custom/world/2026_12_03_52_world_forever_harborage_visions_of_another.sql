-- The Harborage draenethyst chain's two missing steps (Swamp of Sorrows), so The Found One 93684 (on the realm since
-- 2026_12_03_31, after 93679) can be reached:
--   Abridged Notes on Draenethyst 93678: Azore Aldamort (11863, Desolace) gives it after Notes on Draenethyst 93465, with
--   Azore's Transcription (260518) to carry; Magtoor (1776) takes it.
--   Visions of Another 93679: Magtoor gives and takes it after 93678. "Watch Onku's vision with Magtoor": a completion-event
--   quest with no objectives.
-- Quest records (texts, flags, levels, start item, objectives with their live ids, rewards, next quest): EG Link (Efficient
-- Games, CC BY 4.0), live build 71139. Givers, takers and the chain order: Icy Veins WoW Forever (quest chain 1389 -> 93464 ->
-- 93465 -> 93678 -> 93679 -> 93684 -> 93685) and Wowhead WoW Forever. Progress and reward lines: Icy Veins / Wowhead.
-- The vision: Wowhead's only comment says Magtoor runs to the seer and you watch, and to abandon and take it again if nothing
-- happens. No source has the vision itself, so Magtoor only walks to Seer Onku (255864) when the quest is taken, stays a
-- while and then completes it for the player who took it, and goes back. INFERRED: the 12 s wait and the walk; no words are
-- made up for him. If no Onku stands within 40 yd, he does not walk, and the quest still completes.
-- Safe to run again: every row is replaced by key.

-- 93678 Abridged Notes on Draenethyst (level 40, min 30, races 18446744073709551615): 11863 gives it, 1776 takes it
DELETE FROM `quest_template` WHERE `ID`=93678;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardChoiceItemID5`,`RewardChoiceItemQuantity5`,`RewardChoiceItemID6`,`RewardChoiceItemQuantity6`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardItem4`,`RewardAmount4`,`RewardSpell`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES ('93678',2,405,0,0,3,1.0,0,1.0,260518,0,0,0,0,18446744073709551615,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Abridged Notes on Draenethyst','Take Azore''s transcribed notes back to Magtoor at the Harborage in Swamp of Sorrows.','I''ve prepared a transcription of Gimashi''s notes on draenethyst. It appears the shards possess some degree of energy, but a pure sphere of the stuff is vastly more powerful. That seems to be what the Burning Blade was after.\n\nMany of Gimashi''s notes allude to portals and demonic summoning rituals. Portals to where, or to summon which demons, I cannot say for sure.\n\nWhile my answers are not definitive, please take these notes back to the swamp with you. I hope you''ll understand if I don''t come along.','','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=93678;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES (467139,93678,1,0,1,260518,1,0,1,NULL,71139);
DELETE FROM `quest_template_addon` WHERE `ID`=93678;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ExclusiveGroup`,`ProvidedItemCount`) VALUES (93678,0,0,93465,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=93678;
DELETE FROM `quest_classic_level` WHERE `ID`=93678;
DELETE FROM `quest_template_classic_level` WHERE `ID`=93678;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (93678,40,30,0);
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (93678,2,40);
DELETE FROM `creature_queststarter` WHERE `quest`=93678;
DELETE FROM `gameobject_queststarter` WHERE `quest`=93678;
DELETE FROM `creature_questender` WHERE `quest`=93678;
DELETE FROM `gameobject_questender` WHERE `quest`=93678;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (11863,93678,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (1776,93678,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (11863,1776);

-- 93679 Visions of Another (level 55, min 45, races 18446744073709551615): 1776 gives it, 1776 takes it
DELETE FROM `quest_template` WHERE `ID`=93679;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardChoiceItemID5`,`RewardChoiceItemQuantity5`,`RewardChoiceItemID6`,`RewardChoiceItemQuantity6`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardItem4`,`RewardAmount4`,`RewardSpell`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES ('93679',2,8,0,93684,1,1.0,0,1.0,0,11,0,0,0,18446744073709551615,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Visions of Another','Watch Onku''s vision with Magtoor.','It is good to see you again, $n. I have been reading the notes you brought to us, and speaking with Onku, our eldest seer, about the matter.\n\nHe has recently been granted a vision that may lead us to the draenethyst sphere. We would like to share the revelations of that vision with you, if you''d join us for a moment?','Watch Onku''s vision with Magtoor','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=93679;
DELETE FROM `quest_template_addon` WHERE `ID`=93679;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ExclusiveGroup`,`ProvidedItemCount`) VALUES (93679,0,0,93678,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=93679;
DELETE FROM `quest_classic_level` WHERE `ID`=93679;
DELETE FROM `quest_template_classic_level` WHERE `ID`=93679;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (93679,55,45,0);
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (93679,2,55);
DELETE FROM `creature_queststarter` WHERE `quest`=93679;
DELETE FROM `gameobject_queststarter` WHERE `quest`=93679;
DELETE FROM `creature_questender` WHERE `quest`=93679;
DELETE FROM `gameobject_questender` WHERE `quest`=93679;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (1776,93679,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (1776,93679,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (1776,1776);

UPDATE `quest_template_addon` SET `ProvidedItemCount`=1 WHERE `ID`=93678;
DELETE FROM `quest_request_items` WHERE `ID` IN (93678);
INSERT INTO `quest_request_items` (`ID`,`EmoteOnComplete`,`EmoteOnIncomplete`,`EmoteOnCompleteDelay`,`EmoteOnIncompleteDelay`,`CompletionText`,`VerifiedBuild`) VALUES (93678,0,0,0,0,'You spoke to the mage? What answers did he have for you?',0);
DELETE FROM `quest_offer_reward` WHERE `ID` IN (93678,93679);
INSERT INTO `quest_offer_reward` (`ID`,`Emote1`,`Emote2`,`Emote3`,`Emote4`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`EmoteDelay4`,`RewardText`,`VerifiedBuild`) VALUES
(93678,0,0,0,0,0,0,0,0,'<Magtoor begins poring over the notes.>$B$BThis is most enlightening. Although, this sphere of draenethyst these notes mention; I have never seen it myself. I imagine you couldn''t find one in a place like this, anyhow.$B$BIf our mere shards already do so much for us, I wonder what we could do with an object of much greater power. Perhaps in finding that sphere, we could also find salvation.$B$BThere is much to study and consider here. It may be some time until we speak again. Until then, I thank you deeply.',0),
(93679,0,0,0,0,0,0,0,0,'So, there is another of our kind who also seeks a draenethyst sphere? This is most curious...',0);

-- Magtoor and the vision: on accepting 93679 he runs his list 177600
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=1776 AND `AIName`='';
DELETE FROM `smart_scripts` WHERE `entryorguid`=1776 AND `source_type`=0 AND `id`=90;
DELETE FROM `smart_scripts` WHERE `entryorguid`=177600 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(1776,0,90,0,'',19,0,100,0,93679,0,0,0,0,'',80,177600,2,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Magtoor - On Quest Visions of Another Accepted - Run Script'),
(177600,9,0,0,'',0,0,100,0,1000,1000,0,0,0,'',69,1,0,0,3,0,0,0,'',19,255864,40,0,0,'',0,0,0,0,'Magtoor - After 1 s - Move To Closest Seer Onku'),
(177600,9,1,0,'',0,0,100,0,12000,12000,0,0,0,'',152,93679,0,0,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'Magtoor - After 12 s - Complete Visions of Another For Invoker'),
(177600,9,2,0,'',0,0,100,0,2000,2000,0,0,0,'',24,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Magtoor - After 2 s - Evade (Go Home)');
