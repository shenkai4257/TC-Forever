-- Riverglades event quests, part 2. 2026_12_03_40 scripted Helping Hands 94861, Rescue Roundup 94992 and Abominable Magics 95642,
-- but the realm never had the three quests (2026_11_11_74 left them out until someone scripted them): the PC check on dev found
-- "Quest ID 95642 does not exist" and Hurley and the horse offering nothing. This adds the live records. It also lets the
-- Twilight Ritual Circle 262006 run the SmartAI of 2026_12_03_40: its C++ script (2026_11_29_43, INFERRED, written before any
-- capture: passive and rooted, for Sickening Lights 95602) kept the catalyst rows from running. Its two jobs move to SmartAI:
-- passive and rooted on every spawn. Destroying a circle still counts for Sickening Lights through KillCredit1 272603.
-- Quest record: Data from Efficient Games (https://efficient.games), licensed under CC BY 4.0
-- (https://creativecommons.org/licenses/by/4.0/). Source: github.com/JIVESCORP/eg-link-output-wowf quests.enUS (players' quest
-- caches) build 1.60.1.71139. Changed: picked and converted to our tables. Givers and turn-ins: Karrz's live capture of
-- 2 December 2026 (94861, 94992) and Wowhead WoW Forever (95642). Reward text is not in the data: none is set.
-- Safe to run again: every row is replaced by key.


-- 94861 Helping Hands (level 39, min 36, Alliance): Hurley gives it, Foreman Turner takes it
DELETE FROM `quest_template` WHERE `ID`=94861;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`RewardFactionCapIn1`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (94861,2,16591,0,0,5,1.0,0,1.0,0,36700163,0,0,0,6130900294268439629,274928,1,274929,1,2826,5,0,7,'Helping Hands','Go with Hurley to save Curly.','Well, I guess that explains why Curly didn''t come back for lunch break. Looks like I have to bail him out again -- typical. The way he makes me worry, I swear, I''ll be gray in a year.\n\nCome on, we''ll have to save him ourselves, and it sounds like we don''t have much time.','Go with Hurley to save Curly.','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=94861;
DELETE FROM `quest_template_addon` WHERE `ID`=94861;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`SpecialFlags`,`ProvidedItemCount`) VALUES (94861,0,0,0,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=94861;
DELETE FROM `quest_classic_level` WHERE `ID`=94861;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (94861,39,36,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=94861;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (94861,2,39);
DELETE FROM `creature_queststarter` WHERE `quest`=94861;
DELETE FROM `gameobject_queststarter` WHERE `quest`=94861;
DELETE FROM `creature_questender` WHERE `quest`=94861;
DELETE FROM `gameobject_questender` WHERE `quest`=94861;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (258963,94861,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (256438,94861,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (258963,256438);

-- 94992 Rescue Roundup (level 38, min 36, Alliance): the Lost Horse gives it, Benjy Wheeler takes it
DELETE FROM `quest_template` WHERE `ID`=94992;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`RewardFactionCapIn1`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (94992,2,16591,0,0,5,1.0,0,1.0,0,3145731,0,0,0,6130900294268439629,0,0,0,0,2826,5,0,7,'Rescue Roundup','Bring the lost horse back to Wheeler''s Grange.','<The horse bows its head in your direction then nudges its nose into your underarm. Wherever you go, it may follow.>','Escort the lost horse to Wheeler''s Grange.','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=94992;
DELETE FROM `quest_template_addon` WHERE `ID`=94992;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`SpecialFlags`,`ProvidedItemCount`) VALUES (94992,0,0,0,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=94992;
INSERT INTO `quest_classic_money` (`ID`,`RewardMoney`,`RewardMoneyMaxLevel`) VALUES (94992,2000,0);
DELETE FROM `quest_classic_level` WHERE `ID`=94992;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (94992,38,36,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=94992;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (94992,2,38);
DELETE FROM `creature_queststarter` WHERE `quest`=94992;
DELETE FROM `gameobject_queststarter` WHERE `quest`=94992;
DELETE FROM `creature_questender` WHERE `quest`=94992;
DELETE FROM `gameobject_questender` WHERE `quest`=94992;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (259254,94992,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (258317,94992,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (259254,258317);

-- 95642 Abominable Magics (level 40, min 36, Alliance): Apprentice Claire gives and takes it (Wowhead Forever); the catalyst comes with it
DELETE FROM `quest_template` WHERE `ID`=95642;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`RewardFactionCapIn1`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (95642,2,16591,0,0,5,1.0,0,1.0,269990,36700160,16384,0,0,6130900294268439629,0,0,0,0,2826,5,0,7,'Abominable Magics','Absorb $1oa samples into the Crystal Catalyst from Twilight''s Hammer cultists and Twilight Ritual Circles in the cave underneath Sunnyglade for Apprentice Claire.','You there! Thank the light you''ve come. Did Amberhall send you to find me?\n\nNo? Figures as much. Ashe Amberhall sent me down here to investigate the Twilight''s Hammer. As you can see, they are digging for something within the Riverglades, but I need a sample of their witchcraft to figure out what.\n\nIt''s imperative Farholde gets those samples. Please, $c. Take this catalyst. It''s enchanted to absorb the powers of the cult. Runes, cultists, it doesn''t matter. Just hold it aloft and it will do the rest.','','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=95642;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES (471122,95642,0,0,0,262006,25,0,1,'Crystal Catalyst filled',71139),(477844,95642,1,1,1,269990,1,0,1,NULL,71139);
DELETE FROM `quest_template_addon` WHERE `ID`=95642;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`SpecialFlags`,`ProvidedItemCount`) VALUES (95642,0,0,0,0,1);
DELETE FROM `quest_classic_money` WHERE `ID`=95642;
DELETE FROM `quest_classic_level` WHERE `ID`=95642;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (95642,40,36,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=95642;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (95642,2,40);
DELETE FROM `creature_queststarter` WHERE `quest`=95642;
DELETE FROM `gameobject_queststarter` WHERE `quest`=95642;
DELETE FROM `creature_questender` WHERE `quest`=95642;
DELETE FROM `gameobject_questender` WHERE `quest`=95642;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (256831,95642,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (256831,95642,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (256831,256831);

-- the Circle runs SmartAI (2026_12_03_40 rows 90-93: the catalyst); what its C++ script did becomes rows 94-95
UPDATE `creature_template` SET `ScriptName`='', `AIName`='SmartAI' WHERE `entry`=262006 AND `ScriptName` IN ('','classic_npc_forever_twilight_ritual_circle');
DELETE FROM `smart_scripts` WHERE `entryorguid`=262006 AND `source_type`=0 AND `id` IN (94,95);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,
    `event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,
    `action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,
    `target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(262006,0,94,95,'',37,0,100,0,0,0,0,0,0,'',8,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Twilight Ritual Circle - On spawn - Passive (it never fights back)'),
(262006,0,95,0,'',61,0,100,0,0,0,0,0,0,'',103,1,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Twilight Ritual Circle - Linked - Rooted');
