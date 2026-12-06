-- WoW Forever: The Deadmines, Sneed's Shredder 642. Karrz's live clear of 2 December 2026 15:07 (client 1.60.1.71139): when the
-- Shredder dies it casts Eject Sneed 5141 (ours does, id 0) and 0.5 s later Permanent Feign Death 460742 on itself, so the empty
-- Shredder stays as a wreck. The aura is allowed on the dead (SPELL_ATTR3_ALLOW_AURA_WHILE_DEAD) and lasts for ever; a dead caster
-- casts only triggered spells, so it is cast triggered, right after Eject Sneed (a dead creature's SmartAI runs no timers, so not
-- the 0.5 s later of live). Ids 0-2 (baseline) stay as they are. Safe to run again.
DELETE FROM `smart_scripts` WHERE `entryorguid` = 642 AND `source_type` = 0 AND `id` = 3;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(642,0,3,0,'',6,0,100,0,0,0,0,0,0,'',11,460742,2,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Sneed''s Shredder - On Death - Cast 460742 (Permanent Feign Death) on Self (live 2 Dec 2026, after Eject Sneed)');
