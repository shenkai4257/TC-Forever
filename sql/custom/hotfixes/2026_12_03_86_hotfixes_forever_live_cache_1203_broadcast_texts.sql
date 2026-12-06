-- Live client cache 3 Dec (enUS, live build 71139): 10 BroadcastText records the live server sent as DB replies (the client data
-- does not hold them) and our hotfix files do not have yet. Gossip texts like 7164 (npc_text 4442), 8203 (5578), 8194 (5570)
-- are among them. hotfix_data Ids 2113000-2113009 (block 2113000-2113999 claimed). Safe to run again.
DELETE FROM `broadcast_text` WHERE `ID` IN (3003,7164,8194,8203,8969,9017,9686,11865,311861,325094);
INSERT INTO `broadcast_text` (`ID`,`Text`,`Text1`,`LanguageID`,`ConditionID`,`EmotesID`,`Flags`,`ChatBubbleDurationMs`,`VoiceOverPriorityID`,`SoundKitID1`,`SoundKitID2`,`EmoteID1`,`EmoteID2`,`EmoteID3`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`VerifiedBuild`) VALUES
(3003,'If we are to make these new lands ours then we must have places to rest our battle weary bodies. Lay your axe by the fire and share the stories of your mighty battles.','If we are to make these new lands ours then we must have places to rest our battle weary bodies. Lay your axe by the fire and share the stories of your mighty battles.',1,0,0,1,0,0,0,0,0,0,0,0,0,0,71139),
(7164,'What can this insignificant servant do for you, $n? Training perhaps?','What can this insignificant servant do for you, $n? Training perhaps?',1,0,0,1,0,0,0,0,0,0,0,0,0,0,71139),
(8194,'Good! I can tell that my efforts will not be wasted!','',0,0,0,1,0,0,0,0,0,0,0,0,0,0,71139),
(8203,'Who sent you here? You''re not ready for my instruction yet! You''ll be told when you''re ready.','',0,0,0,1,0,0,0,0,0,0,0,0,0,0,71139),
(8969,'Greetings, $n. I am Doctor Gregory Victor, head trauma surgeon of Horde Trauma.','',0,0,0,1,0,0,0,0,1,0,0,0,0,0,71139),
(9017,'Master Nesingwary has a big hunt ahead of him.  I find helping him prepare for a day in the jungle is much more relaxing than helping him ready for combat.  Although I do miss some of those glorious moments on the battlefield.','',0,0,0,1,0,0,0,0,1,1,0,0,0,0,71139),
(9686,'Dirge Quikcleave of Gadgetzan is a master of the culinary arts.  To better yourself you will need to seek him out.','Dirge Quikcleave of Gadgetzan is a master of the culinary arts.  To better yourself you will need to seek him out.',0,0,0,1,0,0,0,0,0,0,0,0,0,0,71139),
(11865,'Can I show you what I have for sale?\r\n\r\n','',0,0,0,1,0,0,0,0,0,0,0,0,0,0,71139),
(311861,'What can these old bones do for you, $c? Perhaps you would like to hear of a troll legend?','',0,0,0,256,0,4,0,0,0,0,0,0,0,0,71139),
(325094,'My blades don''t glisten, glitter, or gleam, and they''ll sing no epic songs about my creations when I''m gone. \r\n\r\nOne thing you can be sure of though is that my weapons will cut down all the knights in Stormwind before losing their honed edge.','My blades don''t glisten, glitter, or gleam, and they''ll sing no epic songs about my creations when I''m gone. \r\n\r\nOne thing you can be sure of though is that my weapons will cut down all the knights in Stormwind before losing their honed edge.',0,0,0,256,0,4,0,0,0,0,0,0,0,0,71139);
DELETE FROM `hotfix_data` WHERE `Id` BETWEEN 2113000 AND 2113999;
DELETE FROM `hotfix_data` WHERE (`TableHash`,`RecordId`) IN ((35137211,3003),(35137211,7164),(35137211,8194),(35137211,8203),(35137211,8969),(35137211,9017),(35137211,9686),(35137211,11865),(35137211,311861),(35137211,325094));
INSERT INTO `hotfix_data` (`Id`,`UniqueId`,`TableHash`,`RecordId`,`Status`,`VerifiedBuild`) VALUES
(2113000,1397833000,35137211,3003,1,71139),
(2113001,1397833001,35137211,7164,1,71139),
(2113002,1397833002,35137211,8194,1,71139),
(2113003,1397833003,35137211,8203,1,71139),
(2113004,1397833004,35137211,8969,1,71139),
(2113005,1397833005,35137211,9017,1,71139),
(2113006,1397833006,35137211,9686,1,71139),
(2113007,1397833007,35137211,11865,1,71139),
(2113008,1397833008,35137211,311861,1,71139),
(2113009,1397833009,35137211,325094,1,71139);
