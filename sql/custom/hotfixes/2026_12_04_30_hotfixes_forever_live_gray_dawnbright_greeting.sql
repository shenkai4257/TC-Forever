-- WoW Forever: greeting text of Gray Dawnbright (263120, Powderfuse Port), from Karrz's live capture of 3 December 2026 18:51
-- (client 1.60.1.71139, ruRU). Neither the client's own data nor our hotfixes have BroadcastText 312958: the client asked live
-- for it and live answered with this record. Without it our server dropped npc_text 10042932 and with it gossip menu 42932
-- (world 2026_12_04_30). The capture was Russian, so the Russian text is live's own (broadcast_text_locale ruRU); the English Text
-- is a translation of it (INFERRED until an English look). All other fields are live's.
-- hotfix_data id 2109786 is ours. Safe to run again.
DELETE FROM `broadcast_text` WHERE `ID`=312958;
INSERT INTO `broadcast_text` (`Text`, `Text1`, `ID`, `LanguageID`, `ConditionID`, `EmotesID`, `Flags`, `ChatBubbleDurationMs`, `VoiceOverPriorityID`, `SoundKitID1`, `SoundKitID2`, `EmoteID1`, `EmoteID2`, `EmoteID3`, `EmoteDelay1`, `EmoteDelay2`, `EmoteDelay3`, `VerifiedBuild`) VALUES
('Blast it, what do you want? Can\'t you see I\'m busy?\r\n\r\nMake yourself useful and tell Zizplink I need a new drink. I\'ve almost finished this one.', '', 312958, 0, 0, 0, 256, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 71139);
DELETE FROM `broadcast_text_locale` WHERE `ID`=312958 AND `locale`='ruRU';
INSERT INTO `broadcast_text_locale` (`ID`, `locale`, `Text_lang`, `Text1_lang`, `VerifiedBuild`) VALUES
(312958, 'ruRU', 'Проклятье, да что тебе нужно? Не видишь, что я занят?\r\n\r\nЛучше займись делом и передай Звебряц, что мне нужен новый напиток. Я уже почти допил.', '', 71139);
DELETE FROM `hotfix_data` WHERE `Id`=2109786;
DELETE FROM `hotfix_data` WHERE `TableHash`=35137211 AND `RecordId`=312958;
INSERT INTO `hotfix_data` (`Id`,`UniqueId`,`TableHash`,`RecordId`,`Status`,`VerifiedBuild`) VALUES
(2109786,1397829786,35137211,312958,1,71139);
