-- Shadowy Assassin (2434, Hillsbrad Foothills): stealthed and wandering as live has them (bug row 443: they stood still in the
-- open). From a live capture made on 29 November 2026 (client 1.60.1.71139): two Assassins near Southshore at
-- (-915.3, -416.5, 8.0) and (-915.7, -418.4, 7.4), first seen at 12:31:18 with only their poison aura 3616 (as ours); one cast
-- Stealth 1785 on itself 3.4 s later while out of combat, and both kept stepping a few yards about their spot (short walks of
-- 1-3 yards, 0.6-2.6 s each) until they fought the player.
--  * SmartAI id 101: out of combat, cast Stealth on itself whenever it lacks the aura (first check 1-5 s, then every 5 s).
--  * Every 2434 spawn wanders (MovementType 1) within 5 yards. INFERRED: the 5 yards (live's steps stayed within about 4).
-- How many there are on live and where is not in the capture (only these two were seen), so spawns are left as they are.
-- Safe to run again.
DELETE FROM `smart_scripts` WHERE `entryorguid` = 2434 AND `source_type` = 0 AND `id` = 101;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`target_type`,`comment`) VALUES
(2434,0,101,0,1,0,100,0,1000,5000,5000,5000,11,1785,32,1,'Shadowy Assassin - Out of Combat - Cast Stealth on Self (if not present)');
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` = 2434;
UPDATE `creature` SET `MovementType` = 1, `wander_distance` = 5 WHERE `id` = 2434;
