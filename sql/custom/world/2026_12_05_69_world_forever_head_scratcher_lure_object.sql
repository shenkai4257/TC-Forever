-- WoW Forever: Head Scratcher 92446 (Mount Hyjal, Horde), third fix to kit 6 (after 2026_12_05_68).
-- Place Head Scratcher Lure (1253108) places object 573611 on the ground (its first effect) before it force-casts the summon of
-- Head Scratcher. Our world had no template for 573611, so the server could not place the lure.
-- Rabbit Carcass 573611: Data from Efficient Games (https://efficient.games), licensed under CC BY 4.0
-- (https://creativecommons.org/licenses/by/4.0/), object_details.enUS 71091: type 5 (generic), display 113001, size 1, no data.
-- Changed: converted to our table. Safe to run again.
DELETE FROM `gameobject_template` WHERE `entry`=573611;
INSERT INTO `gameobject_template` (`entry`,`type`,`displayId`,`name`,`IconName`,`castBarCaption`,`unk1`,`size`,`Data0`,`Data1`,`Data2`,`Data3`,`Data4`,`Data5`,`Data6`,`Data7`,`Data8`,`Data9`,`Data10`,`Data11`,`Data12`,`Data13`,`Data14`,`Data15`,`Data16`,`Data17`,`Data18`,`Data19`,`Data20`,`Data21`,`Data22`,`Data23`,`Data24`,`Data25`,`Data26`,`Data27`,`Data28`,`Data29`,`Data30`,`Data31`,`Data32`,`Data33`,`Data34`,`ContentTuningId`,`RequiredLevel`,`AIName`,`ScriptName`,`StringId`,`VerifiedBuild`) VALUES
(573611,5,113001,'Rabbit Carcass','','','',1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,DEFAULT,DEFAULT,DEFAULT,71139);
