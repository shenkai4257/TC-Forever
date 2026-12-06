-- Riverglades (WoW Forever): 95982 Not My Circus, Jasper Geartoggle 260540 in Powderfuse Port. Ours had no such quest, so Jasper stood
-- there with nothing to give (2026_11_08_96 and 2026_11_11_74 left it out: "item 274971: nobody we have drops it"). The item is not a
-- drop: Briny Seafood Stew is cooked (Recipe: Briny Seafood Stew 274972, sold by 259962 since 2026_11_21_55 and rewarded by 95121
-- A Taste of the Sea), and the quest text says "If you can't make it yourself, someone might be willin' to sell you some".
-- Quest record: Data from Efficient Games (https://efficient.games), licensed under CC BY 4.0
-- (https://creativecommons.org/licenses/by/4.0/). Source: github.com/JIVESCORP/eg-link-output-wowf quests.enUS (71037, 71139),
-- npcs (Jasper offers it in 71037/71139 and takes it in 71091) and turn_ins (71091: Steamwheedle Port 2827 rep). Changed: converted
-- to our tables. Recipe source: Wowhead Forever item=274971 and item=274972.
-- Reward text is not in the data: none is set. Safe to run again.

-- 95982 Not My Circus (level 38, min 36, live build 1.60.1.71139)
DELETE FROM `quest_template` WHERE `ID`=95982;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,
    `RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardFactionID1`,`RewardFactionValue1`,
    `RewardFactionOverride1`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES
(95982,2,16591,0,0,5,1.0,0,1.0,0,0,3145736,0,0,0,18446744073709551615,2827,5,0,'Not My Circus',
'Bring $1oa Briny Seafood Stew to Jasper Geartoggle in Powderfuse Port.',
'Folks keep dumpin'' their furry friends here like I know what I''m doin''. And then they blame me if they come back and their horse or wolf or... whatever they brought is dead or ran off. What do I look like, I''m runnin'' a charity?

You look like you know your way around a trough. Mind whippin'' me up some grub I can use to keep these beasties in check?

If you can''t make it yourself, someone might be willin'' to sell you some. And hurry! Last thing I need is a stampede of hungry animals.','','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=95982;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES
(471736,95982,1,0,1,274971,10,0,1,NULL,71139);
DELETE FROM `quest_template_addon` WHERE `ID`=95982;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`) VALUES (95982,0,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=95982;
DELETE FROM `quest_classic_level` WHERE `ID`=95982;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (95982,38,36,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=95982;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (95982,2,38);
DELETE FROM `creature_queststarter` WHERE `quest`=95982;
DELETE FROM `creature_questender` WHERE `quest`=95982;
DELETE FROM `gameobject_queststarter` WHERE `quest`=95982;
DELETE FROM `gameobject_questender` WHERE `quest`=95982;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (260540,95982,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (260540,95982,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry`=260540;
