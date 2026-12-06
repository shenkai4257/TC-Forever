-- WoW Forever: greeting texts of six Mount Hyjal NPCs, from Karrz's live capture of 2 December 2026 22:37 (client 1.60.1.71139).
-- Neither the client's own data nor our hotfixes have them: the client asked live for them and live answered with these records
-- (Blizzard's values, unchanged). The menus that use them are world 2026_12_02_23:
--   296176 Kaylaena Springwhisper, 305554 Brerufa, 310001 / 310065 Curious Crow, 313488 Fraxinus, 316061 Hyacinth, 316239 Thark Gorax.
-- hotfix_data ids 2109779-2109785 are ours. Safe to run again.
DELETE FROM `broadcast_text` WHERE `ID` IN (296176,305554,310001,310065,313488,316061,316239);
INSERT INTO `broadcast_text` (`Text`, `Text1`, `ID`, `LanguageID`, `ConditionID`, `EmotesID`, `Flags`, `ChatBubbleDurationMs`, `VoiceOverPriorityID`, `SoundKitID1`, `SoundKitID2`, `EmoteID1`, `EmoteID2`, `EmoteID3`, `EmoteDelay1`, `EmoteDelay2`, `EmoteDelay3`, `VerifiedBuild`) VALUES
('I\'ve got plenty to do around here, but there\'s always time for visitors interested in technology. The shop has certainly been more orderly than you see it now, but without my mentor Yaely around anymore I don\'t have anyone to nag me to pick up after myself. \r\n\r\nAh... to go back to the pre-war days.', 'I\'ve got plenty to do around here, but there\'s always time for visitors interested in technology. The shop has certainly been more orderly than you see it now, but without my mentor Yaely around anymore I don\'t have anyone to nag me to pick up after myself. \r\n\r\nAh... to go back to the pre-war days.', 296176, 0, 0, 0, 256, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 71139),
('We are last of our kind. Barkskin still stand, with no rot like Deadwood. Yet same doom weigh on us. You folk think all furbolg foul.\r\n\r\nDoubt makes hearts hard. My kin strike at all who come near, in fear of tricks.\r\n\r\nBut, you may walk soft, show true, grow trust. Prove self strong. Then Barkskin call you friend, not foe.', 'We are last of our kind. Barkskin still stand, with no rot like Deadwood. Yet same doom weigh on us. You folk think all furbolg foul.\r\n\r\nDoubt makes hearts hard. My kin strike at all who come near, in fear of tricks.\r\n\r\nBut, you may walk soft, show true, grow trust. Prove self strong. Then Barkskin call you friend, not foe.', 305554, 0, 0, 0, 257, 0, 4, 0, 0, 1, 1, 0, 0, 2000, 0, 71139),
('', 'Hello dirtwalker!', 310001, 0, 0, 0, 256, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 71139),
('', 'Well, because you walk in the dirt of course! Not to worry, it is a term of endearment for you poor land-bound creatures.\r\n\r\nIt really is a shame you can\'t fly. It would make everything a lot easier and faster, no? Walking just seems like such a silly thing.\r\n\r\nImagine being that close to the ground all the time. Why, it would take you ages to get anywhere at all!\r\n\r\nStill, you dirtwalkers seem to enjoy taking your time running from here to there, and all around. Perhaps it isn\'t as bad as it seems.', 310065, 0, 0, 0, 256, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 71139),
('The fel ash that has fallen on the mountain twists all that it touches... but nothing is eternal. In time, the mountain will recover.', '', 313488, 0, 0, 0, 256, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 71139),
('The removal of a venom so thick may seem impossible, like a tide that cannot be stemmed. But with gradual changes and daily effort, we will heal what has been scarred. Mount Hyjal will see growth where there have been burns and return to magnificent beauty and strength.', 'The removal of a venom so thick may seem impossible, like a tide that cannot be stemmed. But with gradual changes and daily effort, we will heal what has been scarred. Mount Hyjal will see growth where there have been burns and return to magnificent beauty and strength.', 316061, 0, 0, 0, 256, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 71139),
('Honor is all we have left when there\'s blood already on the battlefield.', 'Honor is all we have left when there\'s blood already on the battlefield.', 316239, 1, 0, 0, 256, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 71139);
DELETE FROM `hotfix_data` WHERE `Id` BETWEEN 2109779 AND 2109785;
DELETE FROM `hotfix_data` WHERE `TableHash`=35137211 AND `RecordId` IN (296176,305554,310001,310065,313488,316061,316239);
INSERT INTO `hotfix_data` (`Id`,`UniqueId`,`TableHash`,`RecordId`,`Status`,`VerifiedBuild`) VALUES
(2109779,1397829779,35137211,296176,1,71139),
(2109780,1397829780,35137211,305554,1,71139),
(2109781,1397829781,35137211,310001,1,71139),
(2109782,1397829782,35137211,310065,1,71139),
(2109783,1397829783,35137211,313488,1,71139),
(2109784,1397829784,35137211,316061,1,71139),
(2109785,1397829785,35137211,316239,1,71139);
