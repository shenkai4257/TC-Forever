-- WoW Forever: greeting menus of three Riverglades NPCs, from Karrz's live capture of 4 December 2026 13:19 (client 1.60.1.71139):
--   Na'zok 256728: menu 41645, BroadcastText 305342; Gorgegut 259988: menu 42480, 309493; Clugfist 255829: menu 43243, 314978.
-- None has options; live sends their flags as gossip + quest giver (3). Ours had no menus and no gossip flag; the gossip flag is
-- added (Na'zok's vendor flag of ours is left as it is). Gorgegut's quest-giver flag is not: we have no quest for him, so live's
-- flag points at a quest our world lacks (not known which). The texts are hotfixes 2026_12_04_31.
-- npc_text id is 10000000 + menu, as in 2026_11_30_41. Safe to run again.
DELETE FROM `npc_text` WHERE `ID` IN (10041645,10042480,10043243);
INSERT INTO `npc_text` (`ID`,`Probability0`,`Probability1`,`Probability2`,`Probability3`,`Probability4`,`Probability5`,`Probability6`,`Probability7`,`BroadcastTextID0`,`BroadcastTextID1`,`BroadcastTextID2`,`BroadcastTextID3`,`BroadcastTextID4`,`BroadcastTextID5`,`BroadcastTextID6`,`BroadcastTextID7`,`VerifiedBuild`) VALUES
(10041645,1,0,0,0,0,0,0,0,305342,0,0,0,0,0,0,0,71139),
(10042480,1,0,0,0,0,0,0,0,309493,0,0,0,0,0,0,0,71139),
(10043243,1,0,0,0,0,0,0,0,314978,0,0,0,0,0,0,0,71139);
DELETE FROM `gossip_menu` WHERE `MenuID` IN (41645,42480,43243);
INSERT INTO `gossip_menu` (`MenuID`,`TextID`,`VerifiedBuild`) VALUES
(41645,10041645,71139),
(42480,10042480,71139),
(43243,10043243,71139);
DELETE FROM `creature_template_gossip` WHERE `CreatureID` IN (256728,259988,255829);
INSERT INTO `creature_template_gossip` (`CreatureID`,`MenuID`,`VerifiedBuild`) VALUES
(256728,41645,71139),
(259988,42480,71139),
(255829,43243,71139);
UPDATE `creature_template` SET `npcflag`=`npcflag`|1 WHERE `entry` IN (256728,259988,255829);
