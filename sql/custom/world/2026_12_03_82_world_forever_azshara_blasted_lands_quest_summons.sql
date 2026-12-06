-- Azshara and Blasted Lands (WoW Forever): the quest items that call a creature on live, as event scripts.
-- The client spells send an event (SpellEffect 61): Destroy Seals 1248682 -> 98792 (91500, Magus Rimtori), Sin'dorei Tome of
-- Summoning 1243960 -> 98798 (91548, Vek'zol), Siphon Leyline 1244625 -> 98833 (91685, Celegosa). Each event summons its
-- creature for 5 minutes where Wowhead Forever shows it on live (Rimtori 2 pins by the tome; Vek'zol 5 at the Altar of Storms;
-- Celegosa the middle of her 7 pins in Lake Mennar). Spell rules: only at that place (the tome within 20 yd, area 1441
-- Altar of Storms, area 1234 Lake Mennar) and not while the creature is already up.
-- Satyrweed Tincture (86812): the spell 1217130 removes the corruption aura 1217128 from the beast; the quest counts
-- Satyrweed Quest Dummy 236987. A Mosshoof Courser or Thunderhead Skystormer hit by it gives that credit and leaves.
-- "Weakened" (quest text) is taken as 50% health or less: INFERRED, no live number.
-- Safe to run again.

DELETE FROM `event_scripts` WHERE `id` IN (98792,98798,98833);
INSERT INTO `event_scripts` (`id`,`delay`,`command`,`datalong`,`datalong2`,`dataint`,`x`,`y`,`z`,`o`,`Comment`) VALUES
(98792,0,10,8578,300000,0,4279.9,-6289.1,95.53,5.64,'Destroy Seals (1248682, Seals of the Sin''dorei 249390, quest 91500): Magus Rimtori appears by the Sin''dorei Tome'),
(98798,0,10,247015,300000,0,-11319.2,-2564.9,89.37,2.12,'Sin''dorei Tome of Summoning (1243960, item 246778, quest 91548): Vek''zol at the Altar of Storms'),
(98833,0,10,247972,300000,0,2643.4,-5325.5,70.09,4.11,'Siphon Leyline (1244625, Mana-Siphoning Wand 246680, quest 91685): Celegosa at Lake Mennar');
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=17 AND `SourceEntry` IN (1248682,1243960,1244625,1217130);
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`ConditionStringValue1`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(17,0,1248682,0,0,29,0,247449,20,0,'',0,0,0,'','Destroy Seals needs the Sin''dorei Tome of Summoning within 20 yd'),
(17,0,1248682,0,0,29,0,8578,80,0,'',1,0,0,'','Destroy Seals: not while Magus Rimtori is already up'),
(17,0,1243960,0,0,23,0,1441,0,0,'',0,0,0,'','Sin''dorei Tome of Summoning needs the Altar of Storms (area 1441)'),
(17,0,1243960,0,0,29,0,247015,100,0,'',1,0,0,'','Sin''dorei Tome of Summoning: not while Vek''zol is already up'),
(17,0,1244625,0,0,23,0,1234,0,0,'',0,0,0,'','Siphon Leyline needs Lake Mennar (area 1234)'),
(17,0,1244625,0,0,29,0,247972,200,0,'',1,0,0,'','Siphon Leyline: not while Celegosa is already up'),
(17,0,1217130,0,0,31,1,3,8761,0,'',0,0,0,'','Satyrweed Tincture: on a Mosshoof Courser'),
(17,0,1217130,0,0,38,1,50,4,0,'',0,0,0,'','Satyrweed Tincture: target weakened to 50% health or less (INFERRED)'),
(17,0,1217130,0,1,31,1,3,6378,0,'',0,0,0,'','Satyrweed Tincture: or on a Thunderhead Skystormer'),
(17,0,1217130,0,1,38,1,50,4,0,'',0,0,0,'','Satyrweed Tincture: target weakened to 50% health or less (INFERRED)');
DELETE FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid` IN (8761,6378) AND `id` IN (20,21);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(8761,0,20,21,'',8,0,100,0,1217130,0,0,0,0,'',33,236987,0,0,0,0,0,0,NULL,7,0,0,0,0,NULL,0,0,0,0,'Mosshoof Courser - spell hit Satyrweed Tincture - credit 236987 (quest 86812)'),
(8761,0,21,0,'',61,0,100,0,0,0,0,0,0,'',41,3000,0,0,0,0,0,0,NULL,1,0,0,0,0,NULL,0,0,0,0,'Mosshoof Courser - healed - leave after 3 s'),
(6378,0,20,21,'',8,0,100,0,1217130,0,0,0,0,'',33,236987,0,0,0,0,0,0,NULL,7,0,0,0,0,NULL,0,0,0,0,'Thunderhead Skystormer - spell hit Satyrweed Tincture - credit 236987 (quest 86812)'),
(6378,0,21,0,'',61,0,100,0,0,0,0,0,0,'',41,3000,0,0,0,0,0,0,NULL,1,0,0,0,0,NULL,0,0,0,0,'Thunderhead Skystormer - healed - leave after 3 s');
