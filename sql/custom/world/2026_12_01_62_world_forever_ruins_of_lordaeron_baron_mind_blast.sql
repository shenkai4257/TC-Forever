-- WoW Forever: Ruins of Lordaeron, The Baron 250660. Karrz's live clear of 1 December 2026 22:06 (client 1.60.1.71139): every spell
-- of the instance matches our SmartAI except Mind Blast 1326990 (instant, 30 shadow, an enemy), which The Baron cast on a player
-- twice, at 14.3 s and 18.0 s of a 20 s fight. Ours lacked it: added as id 4, first at 14.3 s, then every 3.7 s, at a random
-- player. Ids 0-3 (2026_10_11_03) stay as they are. Safe to run again.
DELETE FROM `smart_scripts` WHERE `entryorguid` = 250660 AND `source_type` = 0 AND `id` = 4;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(250660,0,4,0,'',0,0,100,0,14300,14300,3700,3700,0,'',11,1326990,0,0,0,0,0,0,'',5,0,1,0,0,'',0,0,0,0,'The Baron - In Combat - Cast 1326990 (Mind Blast) on Random Player (live 1 Dec 2026: 14.3 s, 18.0 s)');
