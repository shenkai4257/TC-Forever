-- WoW Forever levelling quests our world did not have (gap search kit 1, 3 Dec 2026): Camping 101: Engineering (Horde) and
-- three Desolace centaur quests (I Need a Tailor for the Gelkis; Threat of Starvation and Return to Orgrul for the Magram).
-- Quest records: Data from Efficient Games (https://efficient.games), licensed under CC BY 4.0
-- (https://creativecommons.org/licenses/by/4.0/). Source: github.com/JIVESCORP/eg-link-output-wowf quests.enUS (players' quest
-- caches) build 1.60.1.71139. Changed: picked and converted to our tables.
-- Givers and turn-ins: ForeverDB quest data (players' captures) and Wowhead WoW Forever; Camping 101 follows its 11 Horde
-- siblings on dev (Kaga Wildhoof, after 96605, needs the profession). Return to Orgrul follows Threat of Starvation (the live
-- record's next quest). Reward text is not in the data: none is set. Safe to run again: every row is replaced by key.

-- 97930 Camping 101: Engineering (Horde, Mulgore): Kaga Wildhoof gives it like the other Horde camping quests, Twizwick Sprocketgrind takes it
DELETE FROM `quest_template` WHERE `ID`=97930;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardDisplaySpell1`,`RewardSpell`,`StartItem`,`Flags`,`AllowableRaces`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`RewardFactionID2`,`RewardFactionValue2`,`RewardFactionOverride2`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (97930,2,-666,0,0,3,1.0,0,1.0,1230656,1255261,0,0,12261800583900083122,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Camping 101: Engineering','Speak with Twizwick Sprocketgrind in the Venture Co. Mine in Mulgore to learn to craft a camping item for your profession once you have shown proficiency in your skill.','Engineers like yourself can cook up all sorts of bits, bots, and bombs for fun and profit.\n\nI reckon I know someone that can teach you how to craft a Reagent Bot for your camp. This helpful automaton can help keep you well-supplied so that you and your allies never run out of the materials needed to fuel your spells.','','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=97930;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES (476542,97930,14,0,0,231094,1,0,1,'Raise your engineering skill to 20',71139);
DELETE FROM `quest_template_addon` WHERE `ID`=97930;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`RequiredSkillID`,`RequiredSkillPoints`,`SpecialFlags`) VALUES (97930,0,0,96605,202,1,0);
DELETE FROM `quest_classic_money` WHERE `ID`=97930;
DELETE FROM `quest_classic_level` WHERE `ID`=97930;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (97930,6,4,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=97930;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (97930,2,6);
DELETE FROM `creature_queststarter` WHERE `quest`=97930;
DELETE FROM `gameobject_queststarter` WHERE `quest`=97930;
DELETE FROM `creature_questender` WHERE `quest`=97930;
DELETE FROM `gameobject_questender` WHERE `quest`=97930;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (265810,97930,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (10993,97930,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (10993,265810);

-- 92814 I Need a Tailor (Gelkis, Desolace): Molkar gives and takes it
DELETE FROM `quest_template` WHERE `ID`=92814;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardDisplaySpell1`,`RewardSpell`,`StartItem`,`Flags`,`AllowableRaces`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`RewardFactionID2`,`RewardFactionValue2`,`RewardFactionOverride2`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (92814,2,405,0,0,4,1.0,0,1.0,0,0,0,3145736,18446744073709551615,0,0,0,0,254682,1,253974,1,0,0,92,0,100000,93,0,-500000,'I Need a Tailor','Maintain your reputation with the Gelkis, and bring a White Bandit Mask to Molkar in the Gelkis Village in Desolace.','My mate, Halea, is tasked with ensuring our armaments are empowered with appropriate magical energy.\n\nThe whole concept of enchanting is far beyond my understanding, but as the centaur whose job is to keep our village well supplied and equipped, I know that Halea is often behind on her duties--to no fault of her own.\n\nI would like to gift her some simple clothes to practice her craft on. I see some adventurers wandering through sandstorms with simple facemasks. Could you get me a few of those?','','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=92814;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES (465576,92814,1,0,0,10008,1,0,1,NULL,71139),(465577,92814,6,1,-1,92,3000,0,1,NULL,71139);
DELETE FROM `quest_template_addon` WHERE `ID`=92814;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`RequiredSkillID`,`RequiredSkillPoints`,`SpecialFlags`) VALUES (92814,0,0,0,0,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=92814;
INSERT INTO `quest_classic_money` (`ID`,`RewardMoney`,`RewardMoneyMaxLevel`) VALUES (92814,1800,0);
DELETE FROM `quest_classic_level` WHERE `ID`=92814;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (92814,35,30,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=92814;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (92814,2,35);
DELETE FROM `creature_queststarter` WHERE `quest`=92814;
DELETE FROM `gameobject_queststarter` WHERE `quest`=92814;
DELETE FROM `creature_questender` WHERE `quest`=92814;
DELETE FROM `gameobject_questender` WHERE `quest`=92814;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (253140,92814,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (253140,92814,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (253140);

-- 93129 Threat of Starvation (Magram, Valley of Bones): Hagiak gives and takes it; Stolen Supplies come from object 602101 (already on dev)
DELETE FROM `quest_template` WHERE `ID`=93129;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardDisplaySpell1`,`RewardSpell`,`StartItem`,`Flags`,`AllowableRaces`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`RewardFactionID2`,`RewardFactionValue2`,`RewardFactionOverride2`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (93129,2,16651,0,0,3,1.0,0,1.0,0,0,0,36700168,18446744073709551615,0,0,0,0,0,0,0,0,0,0,93,0,50000,92,0,-250000,'Threat of Starvation','Maintain your reputation with the Magram, and bring $1oa Stolen Supplies back to Hagiak at the Magram Front.','Since you seem overly eager to help our clan, I am sure you would be willing to fetch some supplies while you are over in the Outcast Hideaway.\n\nFelling our foes should be enough motivation for a Magram, but I see no reason why we could not profit from the endeavor, too.\n\nWhen we have the exiles dealt with, we can secure this place for the Magram and raise an army to bring the other clans to their knees!','','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=93129;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES (466190,93129,1,0,0,256892,6,0,1,NULL,71139),(466191,93129,6,1,-1,93,9000,0,1,NULL,71139);
DELETE FROM `quest_template_addon` WHERE `ID`=93129;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`RequiredSkillID`,`RequiredSkillPoints`,`SpecialFlags`) VALUES (93129,0,0,0,0,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=93129;
DELETE FROM `quest_classic_level` WHERE `ID`=93129;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (93129,43,35,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=93129;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (93129,2,43);
DELETE FROM `creature_queststarter` WHERE `quest`=93129;
DELETE FROM `gameobject_queststarter` WHERE `quest`=93129;
DELETE FROM `creature_questender` WHERE `quest`=93129;
DELETE FROM `gameobject_questender` WHERE `quest`=93129;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (253851,93129,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (253851,93129,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (253851);

-- 93188 Return to Orgrul (Magram): Hagiak gives it after Threat of Starvation (live next quest), Orgrul takes it
DELETE FROM `quest_template` WHERE `ID`=93188;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardDisplaySpell1`,`RewardSpell`,`StartItem`,`Flags`,`AllowableRaces`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`RewardFactionID2`,`RewardFactionValue2`,`RewardFactionOverride2`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (93188,2,16651,0,0,1,1.0,0,1.0,0,0,0,36700168,18446744073709551615,0,0,0,0,0,0,0,0,0,0,93,0,50000,92,0,-250000,'Return to Orgrul','Maintain your reputation with the Magram, and report back to Orgrul near the northern entrance to Valley of Bones.','You have done enough on the front lines. We can handle ourselves.\n\nTell Orgrul that you have served your purpose. The Magram Front is stronger now, and we have our sights set on the outcast encampment as our next settlement when another fleet of fighters joins the fray.\n\nWell? Get going!','','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=93188;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES (473357,93188,6,0,-1,93,9000,0,1,NULL,71139);
DELETE FROM `quest_template_addon` WHERE `ID`=93188;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`RequiredSkillID`,`RequiredSkillPoints`,`SpecialFlags`) VALUES (93188,0,0,93129,0,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=93188;
DELETE FROM `quest_classic_level` WHERE `ID`=93188;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (93188,43,35,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=93188;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (93188,2,43);
DELETE FROM `creature_queststarter` WHERE `quest`=93188;
DELETE FROM `gameobject_queststarter` WHERE `quest`=93188;
DELETE FROM `creature_questender` WHERE `quest`=93188;
DELETE FROM `gameobject_questender` WHERE `quest`=93188;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (253851,93188,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (253136,93188,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (253136,253851);
