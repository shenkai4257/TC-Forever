-- WoW Forever: Shaper's Terrace (map 3001) gossip menus our objects point at but our data lacked, from Karrz's live capture of
-- 1 December 2026 20:23 (client 1.60.1.71139, a full clear):
--   Archival Panel 672255 (yellow, Bolt's): menu 44316, text 322124.  Archival Panel 650303 (green, Vitrix's): menu 43040, text 314014.
--   Achromatic Crystal 644381: menu 42833, text 312076, options 139292 "Transmute Yellow Power Crystals." (order 2) and 139291
--   "Transmute Green Power Crystals." (order 3), which answer with menus 44195 (text 321124) and 44196 (text 321125).
-- (Panel 673520, the fire one, has its menu 44318 since 2026_11_25_81. Panel 672256, the ice one, was not clicked in the capture.)
-- The texts are hotfixes 2026_12_01_56. Not here, because it is script work: on live choosing a Transmute option also hands
-- out item 276235 (2 per use), and a panel used with the right Un'Goro power crystals calls its boss; our options only answer
-- with the text. npc_text id is 10000000 + menu, as in 2026_11_30_41.
-- Also: Galak Assassin 10720 has spell 34616 in slot 0 from the old world data, which the 1.60 client does not have (the server
-- logs it and sets it to 0 at every start); the row is removed. Safe to run again.
DELETE FROM `npc_text` WHERE `ID` IN (10044316,10043040,10042833,10044195,10044196);
INSERT INTO `npc_text` (`ID`,`Probability0`,`Probability1`,`Probability2`,`Probability3`,`Probability4`,`Probability5`,`Probability6`,`Probability7`,`BroadcastTextID0`,`BroadcastTextID1`,`BroadcastTextID2`,`BroadcastTextID3`,`BroadcastTextID4`,`BroadcastTextID5`,`BroadcastTextID6`,`BroadcastTextID7`,`VerifiedBuild`) VALUES
(10044316,1,0,0,0,0,0,0,0,322124,0,0,0,0,0,0,0,71139),
(10043040,1,0,0,0,0,0,0,0,314014,0,0,0,0,0,0,0,71139),
(10042833,1,0,0,0,0,0,0,0,312076,0,0,0,0,0,0,0,71139),
(10044195,1,0,0,0,0,0,0,0,321124,0,0,0,0,0,0,0,71139),
(10044196,1,0,0,0,0,0,0,0,321125,0,0,0,0,0,0,0,71139);
DELETE FROM `gossip_menu` WHERE `MenuID` IN (44316,43040,42833,44195,44196);
INSERT INTO `gossip_menu` (`MenuID`,`TextID`,`VerifiedBuild`) VALUES
(44316,10044316,71139),
(43040,10043040,71139),
(42833,10042833,71139),
(44195,10044195,71139),
(44196,10044196,71139);
DELETE FROM `gossip_menu_option` WHERE `MenuID`=42833;
INSERT INTO `gossip_menu_option` (`MenuID`,`GossipOptionID`,`OptionID`,`OptionNpc`,`OptionText`,`OptionBroadcastTextID`,`Language`,`Flags`,`ActionMenuID`,`ActionPoiID`,`GossipNpcOptionID`,`BoxCoded`,`BoxMoney`,`BoxText`,`BoxBroadcastTextID`,`SpellID`,`OverrideIconID`,`VerifiedBuild`) VALUES
(42833,139292,2,0,'Transmute Yellow Power Crystals.',0,0,0,44195,0,NULL,0,0,'',0,NULL,NULL,71139),
(42833,139291,3,0,'Transmute Green Power Crystals.',0,0,0,44196,0,NULL,0,0,'',0,NULL,NULL,71139);
DELETE FROM `creature_template_spell` WHERE `CreatureID`=10720 AND `Index`=0 AND `Spell`=34616;
