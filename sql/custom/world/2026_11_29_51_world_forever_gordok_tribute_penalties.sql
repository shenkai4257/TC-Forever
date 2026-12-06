-- Gordok Tribute chest (179564): 3 blues, one less for each penalty of the run, 1 at least (WoW Forever, Wowhead Forever
-- news 383989, testers' findings). The script classic_go_gordok_tribute takes the extra blues out when the chest opens.
-- Only set while the chest has no other script. Safe to run again.
UPDATE `gameobject_template` SET `ScriptName` = 'classic_go_gordok_tribute' WHERE `entry` = 179564 AND `ScriptName` IN ('', 'classic_go_gordok_tribute');
