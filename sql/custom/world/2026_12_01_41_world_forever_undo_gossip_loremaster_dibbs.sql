-- WoW Forever: undoes 2026_12_01_40 (Loremaster Dibbs 2277 greeting menu 44186). Live sends that menu with BroadcastText 321010,
-- but that text exists in no source we can read: not in the 71139 client tables, not in live's hotfixes, not in a live client
-- cache. Without it the server skips the npc_text ("probability sum 0"), so the menu came out half done. Dibbs goes back to
-- what he was before: quest giver only, no gossip menu. Redo once the text turns up. Safe to run again.
DELETE FROM `creature_template_gossip` WHERE `CreatureID`=2277 AND `MenuID`=44186;
DELETE FROM `gossip_menu` WHERE `MenuID`=44186 AND `TextID`=10044186;
DELETE FROM `npc_text` WHERE `ID`=10044186;
UPDATE `creature_template` SET `npcflag`=`npcflag`&~1 WHERE `entry`=2277;
