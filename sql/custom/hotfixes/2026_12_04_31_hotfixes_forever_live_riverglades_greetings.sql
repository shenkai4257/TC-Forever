-- WoW Forever: greeting texts of three Riverglades NPCs: 305342 Na'zok (256728), 309493 Gorgegut (259988), 314978 Clugfist (255829).
-- Neither the client's own data nor our hotfixes have them: the client asked live for them and live answered with these records
-- (Karrz's enUS capture of 27 November 2026, Blizzard's values unchanged). The menus that use them are world 2026_12_04_31, seen
-- in Karrz's live capture of 4 December 2026 13:19. hotfix_data ids 2109787-2109789 are ours. Safe to run again.
DELETE FROM `broadcast_text` WHERE `ID` IN (305342,309493,314978);
INSERT INTO `broadcast_text` (`Text`, `Text1`, `ID`, `LanguageID`, `ConditionID`, `EmotesID`, `Flags`, `ChatBubbleDurationMs`, `VoiceOverPriorityID`, `SoundKitID1`, `SoundKitID2`, `EmoteID1`, `EmoteID2`, `EmoteID3`, `EmoteDelay1`, `EmoteDelay2`, `EmoteDelay3`, `VerifiedBuild`) VALUES
('Dry winds carry the salt of the sea. Cracked skin and burning eyes are the least of your concerns out here.', '', 305342, 0, 0, 0, 256, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 71139),
('Me like tiny orcling Nassag. Nuzztok? What his name again? Orcs have funny names.', '', 309493, 0, 0, 0, 256, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 71139),
('Ogres no longer servants. Strong fists help make new path.', '', 314978, 0, 0, 0, 256, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 71139);
DELETE FROM `hotfix_data` WHERE `Id` BETWEEN 2109787 AND 2109789;
DELETE FROM `hotfix_data` WHERE `TableHash`=35137211 AND `RecordId` IN (305342,309493,314978);
INSERT INTO `hotfix_data` (`Id`,`UniqueId`,`TableHash`,`RecordId`,`Status`,`VerifiedBuild`) VALUES
(2109787,1397829787,35137211,305342,1,71139),
(2109788,1397829788,35137211,309493,1,71139),
(2109789,1397829789,35137211,314978,1,71139);
