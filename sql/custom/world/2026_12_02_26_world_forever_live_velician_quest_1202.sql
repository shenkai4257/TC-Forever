-- Velician 278305 "Wild God" and his quest 96321 The Dying God, from a live capture made on 2 December 2026 22:37-23:19 UTC
-- (client 1.60.1.71139, enUS). Karrz talked to Velician in Mount Hyjal (template and spawn in 2026_12_02_25) and took the quest.
--  * Greeting: menu 45606, text BroadcastText 329728 ("<The Wild God lying motionless before you is transparent and
--    incorporeal...>"), which our hotfixes already have (2026_11_16_55). No options; the menu lists the quest.
--  * Quest 96321 as live's quest record sends it: level 58, min level 54, Mount Hyjal, start item Faintly Glowing Staff 273845
--    (given on accept), one objective (480570: have the staff), next quest 96131, accept emote 1 with 3 s delay, and live's
--    map points.
--  * Turn-in: Curious Crow 257753. The capture does not show the hand-in, but live's own data points there: the quest's
--    turn-in map point (4320, -2599) is where the Crow stood in the capture (4319.9, -2599.1), the quest that follows, 96131
--    "An Oldstone But An Old Friend", is offered by the Crow, and the quest text says "Take it to her. The... crow...".
--    NOT seen on live: the Crow's hand-in text, so the reward window shows no text until it is captured.
--  * INFERRED: AllowableRaces all and XP/money multipliers 1, as our 96131 (the record's race mask is all races too).
-- Safe to run again.
DELETE FROM `npc_text` WHERE `ID`=10045606;
INSERT INTO `npc_text` (`ID`,`Probability0`,`Probability1`,`Probability2`,`Probability3`,`Probability4`,`Probability5`,`Probability6`,`Probability7`,`BroadcastTextID0`,`BroadcastTextID1`,`BroadcastTextID2`,`BroadcastTextID3`,`BroadcastTextID4`,`BroadcastTextID5`,`BroadcastTextID6`,`BroadcastTextID7`,`VerifiedBuild`) VALUES
(10045606,1,0,0,0,0,0,0,0,329728,0,0,0,0,0,0,0,71139);
DELETE FROM `gossip_menu` WHERE `MenuID`=45606;
INSERT INTO `gossip_menu` (`MenuID`,`TextID`,`VerifiedBuild`) VALUES
(45606,10045606,71139);
DELETE FROM `creature_template_gossip` WHERE `CreatureID`=278305;
INSERT INTO `creature_template_gossip` (`CreatureID`,`MenuID`,`VerifiedBuild`) VALUES
(278305,45606,71139);
DELETE FROM `quest_template` WHERE `ID`=96321;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`AllowableRaces`,`RewardFactionCapIn1`,`RewardFactionCapIn2`,`RewardFactionCapIn3`,`RewardFactionCapIn4`,`RewardFactionCapIn5`,`AcceptedSoundKitID`,`CompleteSoundKitID`,`Expansion`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES
(96321,2,616,0,96131,1,1,0,1,273845,36700160,0,0,18446744073709551615,7,7,7,7,7,890,878,-2,'The Dying God','Find someone on Mount Hyjal who may be interested in the Faintly Glowing Staff.','I... don''t have much time, mortal. You must take this staff, a branch of the world tree... corrupted... wrong. I carried it here...$B$BThe Wild Gods... they must know. Take it to her. The... crow...$B$B<The dying Wild God grows still and his eyes stare blankly ahead. What little is left of his corporeal form seems to break apart and drift away. There is a faintly glowing branch on the ground, with a sickly green crystal affixed to its head.>','','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=96321;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`ConditionalAmount`,`Flags`,`Flags2`,`ProgressBarWeight`,`ParentObjectiveID`,`Visible`,`Description`,`VerifiedBuild`) VALUES
(480570,96321,1,0,0,273845,1,0,32,1,0,0,1,NULL,71139);
DELETE FROM `quest_classic_level` WHERE `ID`=96321;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (96321,58,54,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=96321;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (96321,2,58);
DELETE FROM `quest_details` WHERE `ID`=96321;
INSERT INTO `quest_details` (`ID`,`Emote1`,`Emote2`,`Emote3`,`Emote4`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`EmoteDelay4`,`VerifiedBuild`) VALUES
(96321,1,0,0,0,3000,0,0,0,71139);
DELETE FROM `quest_poi` WHERE `QuestID`=96321;
INSERT INTO `quest_poi` (`QuestID`,`BlobIndex`,`Idx1`,`ObjectiveIndex`,`QuestObjectiveID`,`QuestObjectID`,`MapID`,`UiMapID`,`Priority`,`Flags`,`WorldEffectID`,`PlayerConditionID`,`NavigationPlayerConditionID`,`SpawnTrackingID`,`AlwaysAllowMergingBlobs`,`VerifiedBuild`) VALUES
(96321,0,0,-1,0,0,1,2482,0,0,0,0,0,3172089,0,71139),
(96321,1,1,-1,0,0,1,2482,0,2,0,0,0,3172089,0,71139),
(96321,0,2,32,0,0,1,2482,0,0,0,0,0,3377355,0,71139);
DELETE FROM `quest_poi_points` WHERE `QuestID`=96321;
INSERT INTO `quest_poi_points` (`QuestID`,`Idx1`,`Idx2`,`X`,`Y`,`Z`,`VerifiedBuild`) VALUES
(96321,0,0,4320,-2599,0,71139),
(96321,1,0,4320,-2599,0,71139),
(96321,2,0,4506,-2172,0,71139);
DELETE FROM `creature_queststarter` WHERE `quest`=96321;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (278305,96321,71139);
DELETE FROM `creature_questender` WHERE `quest`=96321;
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (257753,96321,71139);
