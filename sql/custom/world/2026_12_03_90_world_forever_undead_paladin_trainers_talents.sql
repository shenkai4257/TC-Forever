-- Undead paladins could not buy a second specialization (Guard3259, баг-репорты 1577992387366490232, 12-03) or reset their talents:
-- no paladin trainer they can reach offers either. The talent options (reset and the 1.60 dual spec purchase, Player.cpp
-- IsClassicDualSpecGossipOption) need the trainer's class id (Creature::CanResetTalents), and both Horde paladin trainers have
-- trainer_class 0: Aramis Hammerhand 244808 (Deathknell, menu 39335, from a live sniff) and Garen Largo 260093 (Undercity,
-- menu 2998025 from the Everlake import, 2026_11_29_50). Their menus also hold only the training option: the live sniff
-- character did not meet the reset option's conditions (class, level 10+), same as the dwarf shaman menu 41915 (2026_12_01_57).
-- 2026_09_28_20 added dual spec only to the menus that had a reset option on 28 Sep, so 41915 never got it either.
-- Here, like every other class trainer: npcflag Trainer + Class trainer and trainer_class 2 (paladin); "I wish to unlearn my
-- talents." (OptionNpc 11 TalentMaster, confirm menu 4461, BroadcastText 8261, paladins level 10+); "I wish to purchase a Dual
-- Talent Specialization." (50 gold, GossipOptionID 95000000 + menu as in 2026_09_28_20; Garen's menu id is above 999999, so his
-- option takes 95998025, the 95000000 + menu % 1000000 slot, which no other menu uses). Safe to run again.
UPDATE `creature_template` SET `npcflag` = `npcflag` | 48, `trainer_class` = 2 WHERE `entry` IN (244808, 260093);
DELETE FROM `gossip_menu_option` WHERE (`MenuID` = 39335 AND `OptionID` IN (1, 2)) OR (`MenuID` = 2998025 AND `OptionID` IN (1, 2))
    OR (`MenuID` = 41915 AND `OptionID` = 2) OR `GossipOptionID` IN (939335010, 299802501, 95039335, 95998025, 95041915);
INSERT INTO `gossip_menu_option` (`MenuID`,`GossipOptionID`,`OptionID`,`OptionNpc`,`OptionText`,`OptionBroadcastTextID`,`Language`,`Flags`,`ActionMenuID`,`ActionPoiID`,`GossipNpcOptionID`,`BoxCoded`,`BoxMoney`,`BoxText`,`BoxBroadcastTextID`,`SpellID`,`OverrideIconID`,`VerifiedBuild`) VALUES
(39335,939335010,1,11,'I wish to unlearn my talents.',8261,0,0,4461,0,NULL,0,0,NULL,0,NULL,NULL,0),
(39335,95039335,2,0,'I wish to purchase a Dual Talent Specialization.',0,0,0,0,0,NULL,0,500000,'Are you sure you wish to purchase a Dual Talent Specialization?',0,NULL,NULL,0),
(2998025,299802501,1,11,'I wish to unlearn my talents.',8261,0,0,4461,0,NULL,0,0,NULL,0,NULL,NULL,0),
(2998025,95998025,2,0,'I wish to purchase a Dual Talent Specialization.',0,0,0,0,0,NULL,0,500000,'Are you sure you wish to purchase a Dual Talent Specialization?',0,NULL,NULL,0),
(41915,95041915,2,0,'I wish to purchase a Dual Talent Specialization.',0,0,0,0,0,NULL,0,500000,'Are you sure you wish to purchase a Dual Talent Specialization?',0,NULL,NULL,0);
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId` = 15 AND `SourceGroup` IN (39335, 2998025) AND `SourceEntry` = 1;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(15,39335,1,0,0,15,0,2,0,0,0,0,0,'','Paladin trainer menu 39335: unlearn talents only for paladins'),
(15,39335,1,0,0,27,0,10,3,0,0,0,0,'','Paladin trainer menu 39335: unlearn talents from level 10'),
(15,2998025,1,0,0,15,0,2,0,0,0,0,0,'','Paladin trainer menu 2998025: unlearn talents only for paladins'),
(15,2998025,1,0,0,27,0,10,3,0,0,0,0,'','Paladin trainer menu 2998025: unlearn talents from level 10');
