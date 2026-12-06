-- WoW Forever: Loremaster Dibbs (2277, Southshore) greets players with a gossip menu on live, from Karrz's live capture of
-- 1 December 2026 (client 1.60.1.71139): menu 44186 with live's BroadcastText 321010 as the greeting and no options, and
-- the NPC's flags gossip + quest giver (3). Ours had quest giver only (2) and no menu.
-- npc_text id is 10000000 + menu, as in 2026_11_30_41. Safe to run again.
DELETE FROM `npc_text` WHERE `ID`=10044186;
INSERT INTO `npc_text` (`ID`,`Probability0`,`Probability1`,`Probability2`,`Probability3`,`Probability4`,`Probability5`,`Probability6`,`Probability7`,`BroadcastTextID0`,`BroadcastTextID1`,`BroadcastTextID2`,`BroadcastTextID3`,`BroadcastTextID4`,`BroadcastTextID5`,`BroadcastTextID6`,`BroadcastTextID7`,`VerifiedBuild`) VALUES
(10044186,1,0,0,0,0,0,0,0,321010,0,0,0,0,0,0,0,71139);
DELETE FROM `gossip_menu` WHERE `MenuID`=44186;
INSERT INTO `gossip_menu` (`MenuID`,`TextID`,`VerifiedBuild`) VALUES
(44186,10044186,71139);
DELETE FROM `creature_template_gossip` WHERE `CreatureID`=2277;
INSERT INTO `creature_template_gossip` (`CreatureID`,`MenuID`,`VerifiedBuild`) VALUES
(2277,44186,71139);
UPDATE `creature_template` SET `npcflag`=`npcflag`|1 WHERE `entry`=2277;
