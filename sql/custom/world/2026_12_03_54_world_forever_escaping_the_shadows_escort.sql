-- Escaping the Shadows 96811 (Blasted Lands, 2026_12_03_49): an escort. Sergeant Danneth (266508) walks out of Serpent's Coil
-- and back to Nethergarde Keep, where Lieutenant Connar (266524) takes the quest. _49 added the quest without the walk, so it
-- could never be done (gapq-1203 on dev 12-03).
-- Quest record (flags 259: no death, completion event; "Escort Sergeant Danneth"): EG Link (Efficient Games, CC BY 4.0), live
-- build 71139. The route: Wowhead WoW Forever has Danneth seen at 60,25.4 and 62.2,19.6 on his way, and its comments say he can be
-- buffed and healed and only pulls what he walks over. The navmesh route out of the cave (dev 12-03, .mmap chargepath from his
-- spot) leaves the cave to the north-west and reaches the open ground at -11161,-3318; the heights of the outside points are the
-- dev ground (.gps). INFERRED: the walk speed and the five nodes in between; no live capture of the walk.
-- The escort fails if Danneth dies or the player leaves him (SmartAI escort quest). At Connar the quest is done for the player;
-- Danneth then fades and is back in the cave a minute later.
-- Safe to run again.
DELETE FROM `waypoint_path` WHERE `PathId`=26650800;
DELETE FROM `waypoint_path_node` WHERE `PathId`=26650800;
INSERT INTO `waypoint_path` (`PathId`,`MoveType`,`Flags`,`Velocity`,`Comment`) VALUES
(26650800,0,0,2.5,'Sergeant Danneth - 96811 Escaping the Shadows, out of Serpent''s Coil to Nethergarde Keep');
INSERT INTO `waypoint_path_node` (`PathId`,`NodeId`,`PositionX`,`PositionY`,`PositionZ`,`Orientation`,`Delay`) VALUES
(26650800,1,-11259.00,-3395.70,9.00,NULL,0),
(26650800,2,-11161.03,-3318.56,4.46,NULL,0),
(26650800,3,-11133.90,-3251.70,9.55,NULL,0),
(26650800,4,-11004.40,-3325.40,63.70,NULL,0),
(26650800,5,-10998.60,-3455.00,64.61,NULL,0);
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=266508 AND `AIName`='' AND `ScriptName`='';
DELETE FROM `smart_scripts` WHERE `entryorguid`=266508 AND `source_type`=0 AND `id` BETWEEN 90 AND 99;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(266508,0,90,91,'',19,0,100,0,96811,0,0,0,0,'',64,1,0,0,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'Sergeant Danneth - On 96811 accepted - Remember the player'),
(266508,0,91,92,'',61,0,100,0,0,0,0,0,0,'',81,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Sergeant Danneth - Linked - No quest marker while walking'),
(266508,0,92,93,'',61,0,100,0,0,0,0,0,0,'',8,1,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Sergeant Danneth - Linked - Defensive, he fights back'),
(266508,0,93,0,'',61,0,100,0,0,0,0,0,0,'',53,0,26650800,0,96811,0,0,5000,'',7,0,0,0,0,'',0,0,0,0,'Sergeant Danneth - Linked - Escort the player to Nethergarde Keep (quest fails if he dies or the player leaves)'),
(266508,0,94,0,'',40,0,100,0,5,26650800,0,0,0,'',152,96811,0,0,0,0,0,0,'',12,1,0,0,0,'',0,0,0,0,'Sergeant Danneth - At Lieutenant Connar - Quest 96811 done for the player'),
(266508,0,95,0,'',58,0,100,0,0,26650800,0,0,0,'',41,0,60,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Sergeant Danneth - Path done - Gone, back in the cave after 60 s');
