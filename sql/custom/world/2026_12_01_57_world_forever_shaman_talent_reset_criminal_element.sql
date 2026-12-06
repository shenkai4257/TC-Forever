-- Dwarf shaman trainers (Eldrun Stormbreaker 258098 in Ironforge and Ingrid Dunwald 258113 in Kharanos, menu 41915): no talent reset
-- (nega_duck, баг-репорты 1577238044321390602, 12-01). Menu 41915 came from a live sniff (70124) that holds only "I'd like training!":
-- the talent option has conditions (class, level 10+) and that sniff's character did not meet them, so it was never seen. Every other
-- class trainer here has "I wish to unlearn my talents." (option 1, OptionNpc 11 TalentMaster, confirm box menu 4461, BroadcastText
-- 8261, conditions class + level >= 10, as gossip 63/1). Same here for shamans (class mask 64). Safe to run again.
DELETE FROM `gossip_menu_option` WHERE `MenuID`=41915 AND `OptionID`=1;
INSERT INTO `gossip_menu_option` (`MenuID`,`GossipOptionID`,`OptionID`,`OptionNpc`,`OptionText`,`OptionBroadcastTextID`,`Language`,`Flags`,`ActionMenuID`,`ActionPoiID`,`GossipNpcOptionID`,`BoxCoded`,`BoxMoney`,`BoxText`,`BoxBroadcastTextID`,`SpellID`,`OverrideIconID`,`VerifiedBuild`) VALUES
(41915,941915010,1,11,'I wish to unlearn my talents.',8261,0,0,4461,0,NULL,0,0,NULL,0,NULL,NULL,0);
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=15 AND `SourceGroup`=41915 AND `SourceEntry`=1;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(15,41915,1,0,0,15,0,64,0,0,0,0,0,'','Shaman trainer menu 41915: unlearn talents only for shamans'),
(15,41915,1,0,0,27,0,10,3,0,0,0,0,'','Shaman trainer menu 41915: unlearn talents from level 10');
-- The Zephras quest The Criminal Element 92517 needs either Welcome to Shen'dar Village (Horde 92514 or Alliance 93461, both
-- NextQuestID 92517 since 2026_11_01_40). 2026_11_25_40 put PrevQuestID 92514 back on it, so Alliance players could not take it
-- again (lilumelody, bug-reports 1577213681702543410, 12-01). Guarded on that value.
UPDATE `quest_template_addon` SET `PrevQuestID`=0 WHERE `ID`=92517 AND `PrevQuestID`=92514;
