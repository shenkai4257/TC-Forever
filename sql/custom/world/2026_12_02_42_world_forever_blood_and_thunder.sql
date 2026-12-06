-- WoW Forever: Blood and Thunder 98325, the new first step of the Horde Onyxia attunement (Drakefire Amulet chain).
-- Warlord Goretooth 9077 in Kargath gives it and takes it in: "Speak to Warlord Goretooth", no objectives.
-- Source: the quest record (SMSG_QUERY_QUEST_INFO_RESPONSE) in Karrz's live capture of 27 Nov 2026 21:59, build 71139:
-- level 60, min 55, sort Blackrock Spire 1583, info Dungeon 81, XP and money difficulty 1, Orgrimmar reputation (index 1),
-- flags 0x2000000A, Horde races, accept/complete sounds 890/878. ForeverDB (GPL-3.0, https://foreverdb.net) agrees on level,
-- giver and turn-in and lists it as new in Forever with no earlier quest.
-- Not in the capture: the reward text (the turn-in window); it stays empty until a sniff has it. Warlord's Command 4903 is not
-- locked behind it: nothing seen says it is.
-- Safe to run again: every row is replaced by key. No guids.

DELETE FROM `quest_template` WHERE `ID`=98325;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`Flags`,`AllowableRaces`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionCapIn1`,`RewardFactionCapIn2`,`RewardFactionCapIn3`,`RewardFactionCapIn4`,`RewardFactionCapIn5`,`AcceptedSoundKitID`,`CompleteSoundKitID`,`Expansion`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`)
VALUES (98325,2,1583,81,1,1,1,1,0x2000000A,12261800583900083122,76,1,7,7,7,7,7,890,878,-2,'Blood and Thunder','Speak to Warlord Goretooth to serve the Kargath Expeditionary Force.','I seek the best the Horde has to offer, $c. And ONLY the best.$B$BThere are certain tasks that require a degree of valor that few possess. And fewer still are willing to lay it on the line when it really counts.$B$BAre you $r enough to do what must be done? Let us speak if so.$B$BIf not, begone. I have no time to waste on cowardice.','Speak to Warlord Goretooth to serve the Kargath Expeditionary Force','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=98325;
DELETE FROM `quest_template_addon` WHERE `ID`=98325;
DELETE FROM `quest_classic_money` WHERE `ID`=98325;
DELETE FROM `quest_classic_level` WHERE `ID`=98325;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (98325,60,55,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=98325;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (98325,2,60);
DELETE FROM `creature_queststarter` WHERE `quest`=98325;
DELETE FROM `gameobject_queststarter` WHERE `quest`=98325;
DELETE FROM `creature_questender` WHERE `quest`=98325;
DELETE FROM `gameobject_questender` WHERE `quest`=98325;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (9077,98325,71139);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (9077,98325,71139);
