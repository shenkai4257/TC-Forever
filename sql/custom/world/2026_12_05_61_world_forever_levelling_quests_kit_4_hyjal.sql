-- WoW Forever: levelling quests kit 4 (Mount Hyjal, Alliance). The first two live quests of Fenwick Togglespring's chain, which
-- our world did not have: Rocket Gnomes 92094 (Wennzut Togglespring to Fenwick) and Branch Out 92702 (the Sturdy Tree Branch).
-- Tree Free 92064 and later wait: the Tree Branch credit 254501 has no script yet.
-- Quest records: Data from Efficient Games (https://efficient.games), licensed under CC BY 4.0
-- (https://creativecommons.org/licenses/by/4.0/). Source: github.com/JIVESCORP/eg-link-output-wowf quests.enUS.
-- Changed: picked and converted to our tables.
-- Givers, turn-ins and the chain order: Wowhead WoW Forever quest pages (read 2026-12-05).
-- Safe to run again: every row is replaced by key.

-- 92094 Rocket Gnomes: Wennzut Togglespring (between Winterspring and Felwood) to his brother Fenwick in Hyjal (Wowhead Forever); first of Rocket Gnomes, Branch Out, Tree Free, Supply Drop, Contents Under Pressure
DELETE FROM `quest_template` WHERE `ID`=92094;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardDisplaySpell1`,`RewardSpell`,`StartItem`,`Flags`,`AllowableRaces`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`RewardFactionID2`,`RewardFactionValue2`,`RewardFactionOverride2`,`RewardFactionID3`,`RewardFactionValue3`,`RewardFactionOverride3`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (92094,2,616,0,0,1,1.0,0,1.0,0,0,0,8,6130900294268439629,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Rocket Gnomes','Wennzut Togglespring lost sight of his brother, Fenwick, floating in his parachute into Hyjal. Look for where he may have ended up.','My brother Fenwick and I recently finished a successful rocket test, the only problem is, he hasn''t come back yet! I lost sight of him floating off to the south after his parachute deployed.\n\nIt looks like he may have landed in Hyjal!\n\nIf you help him find his way out of where he landed, I''m sure he''d find a way to thank you. I''ll be grateful to have my brother back!','','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=92094;
DELETE FROM `quest_template_addon` WHERE `ID`=92094;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`NextQuestID`,`ExclusiveGroup`,`RequiredSkillID`,`RequiredSkillPoints`,`SpecialFlags`) VALUES (92094,0,0,0,0,0,0,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=92094;
DELETE FROM `quest_classic_level` WHERE `ID`=92094;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (92094,57,52,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=92094;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (92094,2,57);
DELETE FROM `creature_queststarter` WHERE `quest`=92094;
DELETE FROM `gameobject_queststarter` WHERE `quest`=92094;
DELETE FROM `creature_questender` WHERE `quest`=92094;
DELETE FROM `gameobject_questender` WHERE `quest`=92094;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (249550,92094,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (249549,92094,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (249549,249550);

-- 92702 Branch Out: Fenwick Togglespring gives and takes it (Wowhead Forever); the Sturdy Tree Branch behind his tree gives the branch (Wowhead players)
DELETE FROM `quest_template` WHERE `ID`=92702;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardDisplaySpell1`,`RewardSpell`,`StartItem`,`Flags`,`AllowableRaces`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`RewardFactionID2`,`RewardFactionValue2`,`RewardFactionOverride2`,`RewardFactionID3`,`RewardFactionValue3`,`RewardFactionOverride3`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (92702,2,616,0,0,1,1.0,0,1.0,0,0,0,8,6130900294268439629,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Branch Out','Locate a sturdy branch capable of reaching Fenwick Togglespring.','<Fenwick struggles to rock back and forth and gain some swaying motion.>\n\nHey! Hey you! Grab a stick and see if you can reach me, please? I''ve been stuck here so long my suspenders are chafing! I''ve got good things--GREAT things--to share with you! Fenwick Togglespring never gives false promises!\n\nIt''s my rusty brother back at the launch pad who clearly miscalculated a few things in our rocket launch capabilities! He''s mister false promises!\n\n<Fenwick fails to grab an object out of reach.>','','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=92702;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES (465428,92702,1,0,0,274617,1,0,1,'Grabbing branch retrieved',71139);
DELETE FROM `quest_template_addon` WHERE `ID`=92702;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`NextQuestID`,`ExclusiveGroup`,`RequiredSkillID`,`RequiredSkillPoints`,`SpecialFlags`) VALUES (92702,0,0,92094,0,0,0,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=92702;
DELETE FROM `quest_classic_level` WHERE `ID`=92702;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (92702,56,54,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=92702;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (92702,2,56);
DELETE FROM `creature_queststarter` WHERE `quest`=92702;
DELETE FROM `gameobject_queststarter` WHERE `quest`=92702;
DELETE FROM `creature_questender` WHERE `quest`=92702;
DELETE FROM `gameobject_questender` WHERE `quest`=92702;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (249549,92702,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (249549,92702,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (249549);
-- The Sturdy Tree Branch (653120, spawned by 2026_12_03_66) is this quest's branch: live marks 274617 as its quest item (gameobject_questitem)
-- and the quest asks for that one branch. Its loot (141192) was left empty there until a capture; this is the one quest drop.
DELETE FROM `gameobject_loot_template` WHERE `Entry`=141192 AND `ItemType`=0 AND `Item`=274617;
INSERT INTO `gameobject_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES (141192,0,274617,100,1,1,0,1,1,'Sturdy Tree Branch: Grabbing Branch (Branch Out 92702)');
