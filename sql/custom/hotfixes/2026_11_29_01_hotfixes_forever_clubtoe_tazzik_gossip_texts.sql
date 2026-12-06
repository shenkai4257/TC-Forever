-- WoW Forever, BUGS-ALL row 470 (Riverglades): the gossip texts of Clubtoe 260931 (BroadcastText 310226) and Tazzik 260857 (309710),
-- used by world 2026_11_29_16. Live sends them; our client data lacks them, so the server dropped both gossip menus on load
-- ("NPCText ... has a non-existing BroadcastText", dev 2026-11-30) and the quest option never showed. Texts from EG Link
-- (Efficient Games, CC BY 4.0, 1.60.1.71037 broadcast_text.enUS.json). hotfix_data 2106899-2106900 (ours). Safe to run again.
DELETE FROM `broadcast_text` WHERE `ID` IN (310226,309710);
INSERT INTO `broadcast_text` (`ID`,`Text`,`Text1`,`LanguageID`,`ConditionID`,`EmotesID`,`Flags`,`ChatBubbleDurationMs`,`VoiceOverPriorityID`,`SoundKitID1`,`SoundKitID2`,`EmoteID1`,`EmoteID2`,`EmoteID3`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`VerifiedBuild`) VALUES
(310226,'No talk! Must dig! Twilight say Clubtoe dig. Clubtoe dig.','No talk! Must dig! Twilight say Clubtoe dig. Clubtoe dig.',0,0,0,0,0,0,0,0,0,0,0,0,0,0,71037),
(309710,'Nothin'' like a good view of the port so you can call first dibs on shipments.','Nothin'' like a good view of the port so you can call first dibs on shipments.',0,0,0,0,0,0,0,0,0,0,0,0,0,0,71037);
DELETE FROM `hotfix_data` WHERE `Id` IN (2106899,2106900);
DELETE FROM `hotfix_data` WHERE `TableHash`=35137211 AND `RecordId` IN (310226,309710);
INSERT INTO `hotfix_data` (`Id`,`UniqueId`,`TableHash`,`RecordId`,`Status`,`VerifiedBuild`) VALUES
(2106899,1397826899,35137211,310226,1,71037),
(2106900,1397826900,35137211,309710,1,71037);
