-- WoW Forever: 10 gossip menus as live sends them, from Karrz's live captures of 29 November 2026 (client 1.60.1.71139):
-- City of Dalaran (map 2959), Gnomeregan, Ironforge and Arathi. Our NPCs had no menu, so they opened an empty window.
--   King Magni Bronzebeard 2784 (menu 44851), High Tinker Mekkatorque 7937 (44853), Bob McNaught 274942 (44775),
--   Rexxie Copperclutch 268743 (43868), Emissary Jacques 247264 (40421), Arcanist Ginsberg 246752 (40427),
--   Archmage Celindra 252085 (44200), Image of Archmage Modera 269127 (44107), Archmage Modera 246748 (41230),
--   Emeline Fizzlefry 246736 (41277).
-- Greeting texts are live's BroadcastText ids (the client shows them in its own language). npc_text ids are 10000000 + menu,
-- as in 2026_10_06_00 (Knight of Mourning).
-- Modera and Emeline each offer one option (open the portal to the upper level / take down the barrier). The captures are
-- ruRU, so the Russian text is live's and goes to gossip_menu_option_locale; the English OptionText is a translation of it
-- (INFERRED) until an enUS look gives the exact words. What the two options do is scripted by the dungeon, not here.
-- Safe to run again.
DELETE FROM `npc_text` WHERE `ID` IN (10040421,10040427,10041230,10041277,10043868,10044107,10044200,10044775,10044851,10044853);
INSERT INTO `npc_text` (`ID`,`Probability0`,`Probability1`,`Probability2`,`Probability3`,`Probability4`,`Probability5`,`Probability6`,`Probability7`,`BroadcastTextID0`,`BroadcastTextID1`,`BroadcastTextID2`,`BroadcastTextID3`,`BroadcastTextID4`,`BroadcastTextID5`,`BroadcastTextID6`,`BroadcastTextID7`,`VerifiedBuild`) VALUES
(10040421,1,0,0,0,0,0,0,0,299683,0,0,0,0,0,0,0,71139),
(10040427,1,0,0,0,0,0,0,0,299703,0,0,0,0,0,0,0,71139),
(10041230,1,0,0,0,0,0,0,0,303369,0,0,0,0,0,0,0,71139),
(10041277,1,0,0,0,0,0,0,0,303535,0,0,0,0,0,0,0,71139),
(10043868,1,0,0,0,0,0,0,0,318641,0,0,0,0,0,0,0,71139),
(10044107,1,0,0,0,0,0,0,0,320436,0,0,0,0,0,0,0,71139),
(10044200,1,0,0,0,0,0,0,0,299856,0,0,0,0,0,0,0,71139),
(10044775,1,0,0,0,0,0,0,0,325364,0,0,0,0,0,0,0,71139),
(10044851,1,0,0,0,0,0,0,0,325813,0,0,0,0,0,0,0,71139),
(10044853,1,0,0,0,0,0,0,0,325816,0,0,0,0,0,0,0,71139);
DELETE FROM `gossip_menu` WHERE `MenuID` IN (40421,40427,41230,41277,43868,44107,44200,44775,44851,44853);
INSERT INTO `gossip_menu` (`MenuID`,`TextID`,`VerifiedBuild`) VALUES
(40421,10040421,71139),
(40427,10040427,71139),
(41230,10041230,71139),
(41277,10041277,71139),
(43868,10043868,71139),
(44107,10044107,71139),
(44200,10044200,71139),
(44775,10044775,71139),
(44851,10044851,71139),
(44853,10044853,71139);
DELETE FROM `gossip_menu_option` WHERE `MenuID` IN (41230,41277);
INSERT INTO `gossip_menu_option` (`MenuID`,`GossipOptionID`,`OptionID`,`OptionNpc`,`OptionText`,`OptionBroadcastTextID`,`Language`,`Flags`,`ActionMenuID`,`ActionPoiID`,`GossipNpcOptionID`,`BoxCoded`,`BoxMoney`,`BoxText`,`BoxBroadcastTextID`,`SpellID`,`OverrideIconID`,`VerifiedBuild`) VALUES
(41230,137005,0,0,'Yes. Open the portal to the upper level.',0,0,0,0,0,NULL,0,0,'',0,NULL,NULL,71139),
(41277,137050,0,0,'I''m afraid we have come to deal with the Ancient. Take down the barrier.',0,0,0,0,0,NULL,0,0,'',0,NULL,NULL,71139);
DELETE FROM `gossip_menu_option_locale` WHERE `MenuID` IN (41230,41277) AND `Locale`='ruRU';
INSERT INTO `gossip_menu_option_locale` (`MenuID`,`OptionID`,`Locale`,`OptionText`,`BoxText`) VALUES
(41230,0,'ruRU','Да. Открывай портал на верхний ярус.',NULL),
(41277,0,'ruRU','Боюсь, мы пришли разобраться с древнем. Убери барьер.',NULL);
DELETE FROM `creature_template_gossip` WHERE `CreatureID` IN (2784,7937,246736,246748,246752,247264,252085,268743,269127,274942);
INSERT INTO `creature_template_gossip` (`CreatureID`,`MenuID`,`VerifiedBuild`) VALUES
(2784,44851,71139),
(7937,44853,71139),
(246736,41277,71139),
(246748,41230,71139),
(246752,40427,71139),
(247264,40421,71139),
(252085,44200,71139),
(268743,43868,71139),
(269127,44107,71139),
(274942,44775,71139);
