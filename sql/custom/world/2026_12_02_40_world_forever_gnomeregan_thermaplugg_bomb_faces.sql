-- WoW Forever: Gnomeregan (map 90), Mekgineer Thermaplugg's Gnome Faces. Karrz's live clear of 2 December 2026 10:33 (client
-- 1.60.1.71139): after Activate Bomb A 11511 / B 11795 Thermaplugg casts, triggered, Activate Bomb 02 11521 on Gnome Face 02 142210,
-- 05B 11800 on Face 05 142213 and 01B 11796 on Face 01 142211. Each of the twelve spells (01-06 in phase one, 01B-06B in phase two)
-- has SEND_EVENT and ACTIVATE_OBJECT (Open) at TARGET_GAMEOBJECT_NEARBY_ENTRY on effect 1: here each goes at its own face (the
-- number in the spell's name is the face's). The script casts them (classic_instance_gnomeregan.cpp). No guids. Safe to run again.
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId` = 13 AND `SourceEntry` IN (11518,11796,11521,11797,11523,11798,11524,11799,11526,11800,11527,11801);
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`ConditionStringValue1`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(13,2,11518,0,0,31,0,5,142211,0,'',0,0,0,'','Activate Bomb 01 - Gnome Face 01'),
(13,2,11796,0,0,31,0,5,142211,0,'',0,0,0,'','Activate Bomb 01B - Gnome Face 01'),
(13,2,11521,0,0,31,0,5,142210,0,'',0,0,0,'','Activate Bomb 02 - Gnome Face 02'),
(13,2,11797,0,0,31,0,5,142210,0,'',0,0,0,'','Activate Bomb 02B - Gnome Face 02'),
(13,2,11523,0,0,31,0,5,142209,0,'',0,0,0,'','Activate Bomb 03 - Gnome Face 03'),
(13,2,11798,0,0,31,0,5,142209,0,'',0,0,0,'','Activate Bomb 03B - Gnome Face 03'),
(13,2,11524,0,0,31,0,5,142208,0,'',0,0,0,'','Activate Bomb 04 - Gnome Face 04'),
(13,2,11799,0,0,31,0,5,142208,0,'',0,0,0,'','Activate Bomb 04B - Gnome Face 04'),
(13,2,11526,0,0,31,0,5,142213,0,'',0,0,0,'','Activate Bomb 05 - Gnome Face 05'),
(13,2,11800,0,0,31,0,5,142213,0,'',0,0,0,'','Activate Bomb 05B - Gnome Face 05'),
(13,2,11527,0,0,31,0,5,142212,0,'',0,0,0,'','Activate Bomb 06 - Gnome Face 06'),
(13,2,11801,0,0,31,0,5,142212,0,'',0,0,0,'','Activate Bomb 06B - Gnome Face 06');
