-- Riverglades (WoW Forever), BUGS-ALL row 470: Clubtoe 260931 (94727 Digging for Answers) and Tazzik 260857 (95321 Tazzik's Dues),
-- on top of 2026_11_29_16. Live is "talk to him and then kill" (Wowhead Forever comments on 94727, 2026-11-08 to 11-17): the quest
-- is a plain kill objective, and the dev test of 2026-11-30 showed the kill gives the credit here too. 2026_11_29_16 made them give
-- in at 15 % health instead, which nobody saw on live, so that part goes: asking turns them hostile, they fight, and the kill
-- counts. They are friendly again when they reset or respawn (the core keeps a changed faction through a respawn).
-- Safe to run again.

DELETE FROM `smart_scripts` WHERE `entryorguid` IN (260931,260857) AND `source_type`=0 AND `id` BETWEEN 0 AND 8;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,
    `event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,
    `action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,
    `target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(260931,0,0,1,'',62,0,100,0,920047001,0,0,0,0,'',72,0,0,0,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'Clubtoe - On gossip option What are you digging for? - Close gossip'),
(260931,0,1,2,'',61,0,100,0,0,0,0,0,0,'',2,14,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Clubtoe - Linked - Turn hostile'),
(260931,0,2,0,'',61,0,100,0,0,0,0,0,0,'',49,0,0,0,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'Clubtoe - Linked - Attack the player who asked'),
(260931,0,3,0,'',7,0,100,0,0,0,0,0,0,'',2,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Clubtoe - On evade - Friendly again (template faction)'),
(260931,0,4,0,'',11,0,100,0,0,0,0,0,0,'',2,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Clubtoe - On respawn - Friendly again (template faction)'),
(260857,0,0,1,'',62,0,100,0,920047002,0,0,0,0,'',72,0,0,0,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'Tazzik - On gossip option Where is Friz''s money? - Close gossip'),
(260857,0,1,2,'',61,0,100,0,0,0,0,0,0,'',2,14,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Tazzik - Linked - Turn hostile'),
(260857,0,2,0,'',61,0,100,0,0,0,0,0,0,'',49,0,0,0,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'Tazzik - Linked - Attack the player who asked'),
(260857,0,3,0,'',7,0,100,0,0,0,0,0,0,'',2,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Tazzik - On evade - Back to his own faction'),
(260857,0,4,0,'',11,0,100,0,0,0,0,0,0,'',2,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Tazzik - On respawn - Back to his own faction');
