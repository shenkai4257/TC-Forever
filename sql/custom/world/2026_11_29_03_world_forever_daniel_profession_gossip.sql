-- Daniel <Librarian's Assistant> (247229, Northshire Abbey library), gossip menu 39786: "What are professions?" and "What types of
-- professions are there?" did nothing (ActionMenuID 0 in the 70124 sniff, which never opened them). Every other profession guide
-- with the same three options (menus 43548 Coldridge, 43549 Mulgore, 43551) sends them to the shared answers 39785 and 39784, whose
-- ids sit right next to Daniel's own menu. The third option (directions to a local trainer) needs Northshire's own directions menu,
-- which no capture has opened yet; it stays as it is until live data shows it.
UPDATE `gossip_menu_option` SET `ActionMenuID` = 39785 WHERE `MenuID` = 39786 AND `OptionID` = 0 AND `ActionMenuID` = 0;
UPDATE `gossip_menu_option` SET `ActionMenuID` = 39784 WHERE `MenuID` = 39786 AND `OptionID` = 1 AND `ActionMenuID` = 0;
