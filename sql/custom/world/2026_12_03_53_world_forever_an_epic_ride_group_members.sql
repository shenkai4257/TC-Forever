-- An Epic Ride: one free epic mount (fix to 2026_12_03_50). _50 put the An Epic Ride quests into group 99213 with an UPDATE, which
-- skipped every quest that has no quest_template_addon row: 99212, 99213 itself, 99216, 99218 and 99367 (the dev check after _50).
-- So after An Epic Ride at Gregor MacVince, Katie Hunter still offered hers (99213). This gives each of them a row in the group,
-- only for quests that exist, and leaves a quest that already has another group alone.
-- Safe to run again.
INSERT INTO `quest_template_addon` (`ID`,`ExclusiveGroup`)
SELECT `ID`,99213 FROM `quest_template` WHERE `ID` IN (99210,99211,99212,99213,99214,99215,99216,99217,99218,99366,99367)
ON DUPLICATE KEY UPDATE `ExclusiveGroup`=IF(`quest_template_addon`.`ExclusiveGroup`=0,99213,`quest_template_addon`.`ExclusiveGroup`);
