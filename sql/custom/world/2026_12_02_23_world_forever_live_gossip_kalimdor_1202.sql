-- Live gossip menus from a live capture made on 2 December 2026 22:37-23:19 UTC (client 1.60.1.71139, enUS), Karrz questing in
-- Mount Hyjal. Our world had none of these menus, and these NPCs were quest givers only (npcflag 2); on live they also have
-- gossip (npcflag 3), so talking to them now shows the greeting text above their quests, as on live.
--  * Curious Crow 257753: menu 42623 "Hello dirtwalker!" with option "Why do you call me 'dirtwalker'?" -> menu 42629, which has
--    "I see." (Karrz picked the first option; the second menu and its option are as live sent them).
--  * Brerufa 256978: menu 41710 (Barkskin furbolg greeting) with option "How can I prove myself to the Barkskin furbolg?". Karrz
--    did not pick it, so what it opens is not known; it is added as live shows it (closes the menu here).
--  * Fraxinus 248366: menu 42966. Hyacinth 248367: menu 43424. Thark Gorax 266802: menu 43446. Text only, no options.
--  * Kaylaena Springwhisper 249235: menu 40211 text only. On live she is also an engineering trainer (npcflag 19, option
--    "I would like to gain engineering knowledge from you."); the capture has no trainer list, so the trainer option and flag are
--    NOT added here.
--  * Left out: menu 45606 of 278305 (the quest giver of 96321), which our world has no template for.
-- The greeting texts are BroadcastText the client lacks; they come with 2026_12_02_50 (hotfixes). Safe to run again.
DELETE FROM `npc_text` WHERE `ID` IN (10040211,10041710,10042623,10042629,10042966,10043424,10043446);
INSERT INTO `npc_text` (`ID`,`Probability0`,`Probability1`,`Probability2`,`Probability3`,`Probability4`,`Probability5`,`Probability6`,`Probability7`,`BroadcastTextID0`,`BroadcastTextID1`,`BroadcastTextID2`,`BroadcastTextID3`,`BroadcastTextID4`,`BroadcastTextID5`,`BroadcastTextID6`,`BroadcastTextID7`,`VerifiedBuild`) VALUES
(10040211,1,0,0,0,0,0,0,0,296176,0,0,0,0,0,0,0,71139),
(10041710,1,0,0,0,0,0,0,0,305554,0,0,0,0,0,0,0,71139),
(10042623,1,0,0,0,0,0,0,0,310001,0,0,0,0,0,0,0,71139),
(10042629,1,0,0,0,0,0,0,0,310065,0,0,0,0,0,0,0,71139),
(10042966,1,0,0,0,0,0,0,0,313488,0,0,0,0,0,0,0,71139),
(10043424,1,0,0,0,0,0,0,0,316061,0,0,0,0,0,0,0,71139),
(10043446,1,0,0,0,0,0,0,0,316239,0,0,0,0,0,0,0,71139);
DELETE FROM `gossip_menu` WHERE `MenuID` IN (40211,41710,42623,42629,42966,43424,43446);
INSERT INTO `gossip_menu` (`MenuID`,`TextID`,`VerifiedBuild`) VALUES
(40211,10040211,71139),
(41710,10041710,71139),
(42623,10042623,71139),
(42629,10042629,71139),
(42966,10042966,71139),
(43424,10043424,71139),
(43446,10043446,71139);
DELETE FROM `gossip_menu_option` WHERE `MenuID` IN (41710,42623,42629);
INSERT INTO `gossip_menu_option` (`MenuID`,`GossipOptionID`,`OptionID`,`OptionNpc`,`OptionText`,`OptionBroadcastTextID`,`Language`,`Flags`,`ActionMenuID`,`ActionPoiID`,`GossipNpcOptionID`,`BoxCoded`,`BoxMoney`,`BoxText`,`BoxBroadcastTextID`,`SpellID`,`OverrideIconID`,`VerifiedBuild`) VALUES
(41710,137508,0,0,'How can I prove myself to the Barkskin furbolg?',0,0,0,0,0,NULL,0,0,'',0,NULL,NULL,71139),
(42623,138879,0,0,'Why do you call me \'dirtwalker\'?',0,0,0,42629,0,NULL,0,0,'',0,NULL,NULL,71139),
(42629,138949,0,0,'I see.',0,0,0,0,0,NULL,0,0,'',0,NULL,NULL,71139);
DELETE FROM `creature_template_gossip` WHERE `CreatureID` IN (248366,248367,249235,256978,257753,266802);
INSERT INTO `creature_template_gossip` (`CreatureID`,`MenuID`,`VerifiedBuild`) VALUES
(248366,42966,71139),
(248367,43424,71139),
(249235,40211,71139),
(256978,41710,71139),
(257753,42623,71139),
(266802,43446,71139);
UPDATE `creature_template` SET `npcflag` = `npcflag` | 1 WHERE `entry` IN (248366,248367,256978,257753,266802);
