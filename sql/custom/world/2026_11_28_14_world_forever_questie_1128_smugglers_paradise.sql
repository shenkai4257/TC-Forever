-- Smuggler's Paradise (95288) after either 93976 or A Few Furs for Friz (94928), as Questie's Forever corrections of 28 Nov have it
-- (QuestieDB 593e1d51, Questie team, GPL-3.0). 2026_11_28_13 left it alone because dev already had one of the two as its single
-- previous quest, which shut out players coming from the other. Runs only while 95288 has no other gate. Safe to run more than once.
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,
  `ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`)
SELECT 19,0,95288,0,v.`EG`,8,0,v.`P`,0,0,0,0,0,'','Smuggler''s Paradise: 93976 or 94928 done'
FROM (SELECT 0 AS `EG`, 93976 AS `P` UNION ALL SELECT 1, 94928) v
WHERE EXISTS (SELECT 1 FROM `quest_template_addon` a WHERE a.`ID` = 95288 AND a.`PrevQuestID` IN (0,93976,94928))
  AND NOT EXISTS (SELECT 1 FROM `conditions` c WHERE c.`SourceTypeOrReferenceId` = 19 AND c.`SourceEntry` = 95288)
  AND (SELECT COUNT(*) FROM `quest_template` t WHERE t.`ID` IN (93976,94928)) = 2;
-- The two conditions above now hold the either-or, so the single previous quest goes.
UPDATE `quest_template_addon` SET `PrevQuestID` = 0 WHERE `ID` = 95288 AND `PrevQuestID` IN (93976,94928)
  AND (SELECT COUNT(*) FROM `conditions` WHERE `SourceTypeOrReferenceId` = 19 AND `SourceGroup` = 0 AND `SourceEntry` = 95288
       AND `ConditionTypeOrReference` = 8 AND `ConditionValue1` IN (93976,94928)) = 2;
