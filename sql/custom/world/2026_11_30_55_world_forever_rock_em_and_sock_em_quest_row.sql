-- Rock 'em and Sock 'em 96067 (Riverglades, BUGS-ALL 470), the quest row itself. 2026_11_30_54 only UPDATEd quest_template and
-- added its starter, ender, previous quest and reward text with INSERT ... SELECT FROM quest_template, but dev has no 96067 row at
-- all (dev dump questfarm-1129: not in quest_template; 2026_11_08_96 left it out for want of a giver), so _54 changed nothing there.
-- This adds the row and redoes those inserts; _54's fight script stays as it is.
-- Quest record: Data from Efficient Games (https://efficient.games), licensed under CC BY 4.0
-- (https://creativecommons.org/licenses/by/4.0/). Source: github.com/JIVESCORP/eg-link-output-wowf quests.enUS (71139), npcs (Sleebo
-- 263367 offers and takes it), quest_prerequisites (Gaseous Gold 96063). Changed: converted to our tables; Flags are live's 0x300103
-- without the two player-cast flags (0x300000), as in _54: live's accept and hand-in spells are not known. Safe to run again.

-- 96067 Rock 'em and Sock 'em (level 40, min 36, live build 1.60.1.71139)
DELETE FROM `quest_template` WHERE `ID`=96067;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,
    `RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardFactionID1`,`RewardFactionValue1`,
    `RewardFactionOverride1`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES
(96067,2,16591,0,0,4,1.0,0,1.0,0,0,259,0,0,0,18446744073709551615,0,0,0,'Rock ''em and Sock ''em',
'Help Sleebo test his creation.',
'You may have noticed my mechanical companion here, G45-B4G. Whirlin'' around in that burlap chest of his is the one, and only, working prototype of my gas-powered engine.$B$BI figure it''s in need of some stress testing. How''d you like to take him on in a fight? I can power him up with the gas you''ve collected.$B$BOh, and don''t worry about hurting him. He can''t feel a thing!','Fight G45-B4G in a stress test of Sleebo''s engine.','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=96067;
DELETE FROM `quest_template_addon` WHERE `ID`=96067;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`) VALUES (96067,0,0,96063);
DELETE FROM `quest_offer_reward` WHERE `ID`=96067;
INSERT INTO `quest_offer_reward` (`ID`,`Emote1`,`Emote2`,`Emote3`,`Emote4`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`EmoteDelay4`,`RewardText`,`VerifiedBuild`) VALUES
(96067,0,0,0,0,0,0,0,0,'Dang, the two of you really went at it! Couldn''t have asked for a better show, and I got some great notes to boot.$B$BI''ll fix up ol'' G45 here and make some changes to the engine. He''ll be ready to go again in no time.$B$BTest, tweak, test, tweak. Such is the life of a great inventor.',71139);
DELETE FROM `quest_classic_money` WHERE `ID`=96067;
DELETE FROM `quest_classic_level` WHERE `ID`=96067;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (96067,40,36,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=96067;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (96067,2,40);
DELETE FROM `creature_queststarter` WHERE `quest`=96067;
DELETE FROM `creature_questender` WHERE `quest`=96067;
DELETE FROM `gameobject_queststarter` WHERE `quest`=96067;
DELETE FROM `gameobject_questender` WHERE `quest`=96067;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (263367,96067,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (263367,96067,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry`=263367;
