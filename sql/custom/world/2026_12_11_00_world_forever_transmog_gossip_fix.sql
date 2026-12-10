-- Fyrenz Vishonar (270581) and Mon'ye (270582): the Everlake gossip-text import
-- (2026_11_29_50_world_forever_everlake_world_1129.sql) gave them greeting-only menus 2998112/2998113
-- because they had no menu at that moment. That replaced the working transmogrifier interaction with a
-- window that has only the greeting and "Goodbye" - no way into the transmog screen.
--
-- Spellweaver Thaldris (270513) got the same text-only menu from that import; the 2026_12_04 live-sniff
-- fix pointed him at the live transmog menu 44189. Do the same for these two. Menu 44189 uses the same
-- greeting (BroadcastText 321055) and has the Transmogrify option (OptionNpc 34, GossipNpcOptionID 61522),
-- so the only visible change is that the transmogrify entry comes back.
-- The menus 2998112/2998113 are left in place; they are simply no longer assigned to a creature.
-- Idempotent: DELETE + INSERT.

DELETE FROM `creature_template_gossip` WHERE `CreatureID` IN (270581,270582);
INSERT INTO `creature_template_gossip` (`CreatureID`,`MenuID`,`VerifiedBuild`) VALUES
(270581,44189,71139),
(270582,44189,71139);

-- zhCN text of the transmogrify option (the server localized gossip option text; English fallback otherwise)
DELETE FROM `gossip_menu_option_locale` WHERE `MenuID`=44189 AND `OptionID`=0 AND `Locale`='zhCN';
INSERT INTO `gossip_menu_option_locale` (`MenuID`,`OptionID`,`Locale`,`OptionText`,`BoxText`) VALUES
(44189,0,'zhCN','我想幻化我的装备。',NULL);

-- Also put the same option on the greeting-only menus 2998112/2998113. A running worldserver still has the
-- old creature -> menu assignment cached; after `.reload gossip_menu_option` and
-- `.reload gossip_menu_option_locale` these menus work without a restart. After a restart the assignment
-- above (44189) is used and these rows are simply unused.
DELETE FROM `gossip_menu_option` WHERE `MenuID` IN (2998112,2998113) AND `OptionID`=0;
INSERT INTO `gossip_menu_option` (`MenuID`,`GossipOptionID`,`OptionID`,`OptionNpc`,`OptionText`,`OptionBroadcastTextID`,`Language`,`Flags`,`ActionMenuID`,`ActionPoiID`,`GossipNpcOptionID`,`BoxCoded`,`BoxMoney`,`BoxText`,`BoxBroadcastTextID`,`SpellID`,`OverrideIconID`,`VerifiedBuild`) VALUES
(2998112,141522,0,34,'I want to transmogrify my gear.',0,0,0,0,0,61522,0,0,'',0,NULL,NULL,71139),
(2998113,141522,0,34,'I want to transmogrify my gear.',0,0,0,0,0,61522,0,0,'',0,NULL,NULL,71139);

DELETE FROM `gossip_menu_option_locale` WHERE `MenuID` IN (2998112,2998113) AND `OptionID`=0 AND `Locale`='zhCN';
INSERT INTO `gossip_menu_option_locale` (`MenuID`,`OptionID`,`Locale`,`OptionText`,`BoxText`) VALUES
(2998112,0,'zhCN','我想幻化我的装备。',NULL),
(2998113,0,'zhCN','我想幻化我的装备。',NULL);
