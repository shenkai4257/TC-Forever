-- WoW Forever: the texts of the Shaper's Terrace Archival Panels and the Achromatic Crystal, from Karrz's live capture of
-- 1 December 2026 20:23 (client 1.60.1.71139, a full Shaper's Terrace clear). Neither the client's own data nor our hotfixes
-- have them: the client asked live for them and live answered with these records (Blizzard's values, unchanged).
--   312076 Achromatic Crystal 644381 greeting, 314014 panel 650303 (green), 322124 panel 672255 (yellow),
--   321124 / 321125 the replies to "Transmute Yellow / Green Power Crystals."
-- The menus that use them are world 2026_12_01_45. hotfix_data ids 2109774-2109778 are ours. Safe to run again.
DELETE FROM `broadcast_text` WHERE `ID` IN (312076,314014,321124,321125,322124);
INSERT INTO `broadcast_text` (`Text`, `Text1`, `ID`, `LanguageID`, `ConditionID`, `EmotesID`, `Flags`, `ChatBubbleDurationMs`, `VoiceOverPriorityID`, `SoundKitID1`, `SoundKitID2`, `EmoteID1`, `EmoteID2`, `EmoteID3`, `EmoteDelay1`, `EmoteDelay2`, `EmoteDelay3`, `VerifiedBuild`) VALUES
('The dull crystal has a resonant tone that thrums in sync with the tar pools.', 'The dull crystal has a resonant tone that thrums in sync with the tar pools.', 312076, 0, 0, 0, 256, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 71139),
('A small bit of green dust and crushed crystal covers the panel. The access point has a silvered bowl that is caked with bright green residue. The bowl looks like it could hold a large number of crystals.', 'A small bit of green dust and crushed crystal covers the panel. The access point has a silvered bowl that is caked with bright green residue.', 314014, 0, 0, 0, 256, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 71139),
('When you press a yellow power crystal to the formation, its color appears to dissipate.', 'When you press a yellow power crystal to the formation, its color appears to dissipate.', 321124, 0, 0, 0, 256, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 71139),
('When you press a green power crystal to the formation, its color appears to dissipate.', 'When you press a green power crystal to the formation, its color appears to dissipate.', 321125, 0, 0, 0, 256, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 71139),
('A small bit of yellow residue covers the panel. The access point has a silvered bowl that is littered with bright yellow shards. The bowl looks like it could hold a large number of crystals.', 'A small bit of yellow residue covers the panel. The access point has a silvered bowl that is littered with bright yellow shards. The bowl looks like it could hold a large number of crystals.', 322124, 0, 0, 0, 256, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 71139);
DELETE FROM `hotfix_data` WHERE `Id` BETWEEN 2109774 AND 2109778;
DELETE FROM `hotfix_data` WHERE `TableHash`=35137211 AND `RecordId` IN (312076,314014,321124,321125,322124);
INSERT INTO `hotfix_data` (`Id`,`UniqueId`,`TableHash`,`RecordId`,`Status`,`VerifiedBuild`) VALUES
(2109774,1397829774,35137211,312076,1,71139),
(2109775,1397829775,35137211,314014,1,71139),
(2109776,1397829776,35137211,321124,1,71139),
(2109777,1397829777,35137211,321125,1,71139),
(2109778,1397829778,35137211,322124,1,71139);
