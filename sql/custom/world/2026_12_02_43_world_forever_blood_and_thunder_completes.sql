-- WoW Forever: Blood and Thunder 98325 (Horde Onyxia attunement opener, world 2026_12_02_42) can be handed in.
-- The live quest record carries flag 0x2 (completion by event) and has no objectives, so the quest stays incomplete until
-- something marks it done. Our world had nothing doing that: the TestPlayer run onyatt-1202 (af162) took it at Warlord
-- Goretooth 9077 and could not hand it in ("no reward offered").
-- The quest text is "Speak to Warlord Goretooth" and he both gives and takes it, so speaking to him is the whole task: when a
-- player accepts it from him, he marks it done for that player and it can be turned in at once.
-- GUESS: what live does exactly (a gossip line or a hidden script) is not in any capture yet; replace this once a sniff shows it.
-- Safe to run again. No guids.

DELETE FROM `smart_scripts` WHERE `entryorguid`=9077 AND `source_type`=0 AND `id`=20;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(9077,0,20,0,'',19,0,100,0,98325,0,0,0,0,'',152,98325,0,0,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'Warlord Goretooth - On quest Blood and Thunder accepted - Complete it for the player');
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=9077;
