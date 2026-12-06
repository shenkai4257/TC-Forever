-- WoW Forever: Head Scratcher 92446 (Mount Hyjal, Horde), second fix to kit 6 (after 2026_12_05_67).
-- "Head Scratcher area" (1253106) lasts 3 seconds (SpellMisc DurationIndex 27 = 3000 ms in the client data): live keeps
-- re-applying it while a player stands in the bear's patch. _67 gave it once on entering, so on dev af181 it was gone 3 seconds
-- later (Server.log "remove mode 5", expired) and the carcass lure was refused again (reason 26).
-- Now the area trigger runs SmartAreaTriggerAI: on entering, the player gets the aura at once, and every 2 seconds every player
-- within 50 yards of the middle of the patch gets it again (each player casts it on themselves, triggered). Leaving the patch
-- lets it run out within 3 seconds. The one-time add-aura action of _67 goes.
-- The middle now sits at the ground (.go on dev af181 at 4640, -2147 stood at z 1150.59), with the 300-yard cylinder reaching
-- 150 yards below and above it, so the 50-yard player range and the cylinder cover the same patch.
-- Safe to run again.
DELETE FROM `areatrigger_template_actions` WHERE `IsCustom`=1 AND `AreaTriggerId`=48178002;
UPDATE `areatrigger_create_properties` SET `ShapeData4`=-150, `ShapeData5`=-150, `ScriptName`='SmartAreaTriggerAI' WHERE `IsCustom`=1 AND `Id`=48178002;
UPDATE `areatrigger` SET `PosZ`=1150.6 WHERE `SpawnId`=48178002;
DELETE FROM `smart_scripts` WHERE `entryorguid`=48178002 AND `source_type`=12;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(48178002,12,0,0,'',46,0,100,0,0,0,0,0,0,'',85,1253106,2,0,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'Head Scratcher''s patch - On enter - Player casts 1253106 (Head Scratcher area) on self'),
(48178002,12,1,0,'',60,0,100,0,2000,2000,2000,2000,0,'',85,1253106,2,0,0,0,0,0,'',17,0,50,0,0,'',0,0,0,0,'Head Scratcher''s patch - Every 2 s - Players within 50 yd cast 1253106 (Head Scratcher area, 3 s) on self');
