-- Stepping Stones (79192, Cozy Sleeping Bag chain) follows either "... and that note you found": 79007 (Horde) or 79008 (Alliance).
-- The conditions below (one or the other rewarded) have said so since 2026_11_05_99, but 2026_11_25_40 also put PrevQuestID 79008
-- on it, which the core checks on top of the conditions, so a Horde player who did 79007 was refused at the Nailed Plank
-- (lin, Discord bug-report 1577561837975638157, 12-02). Same pattern as The Criminal Element 92517 (2026_12_01_57).
-- The lock is cleared (guarded on that value) and the either-note conditions are written again so this file stands alone.
-- Safe to run again.
UPDATE `quest_template_addon` SET `PrevQuestID`=0 WHERE `ID`=79192 AND `PrevQuestID`=79008;

DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=19 AND `SourceGroup`=0 AND `SourceEntry`=79192 AND `ConditionTypeOrReference`=8;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`ConditionStringValue1`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(19,0,79192,0,0,8,0,79007,0,0,'',0,0,0,'','Stepping Stones - after "... and that note you found" (Horde 79007)'),
(19,0,79192,0,1,8,0,79008,0,0,'',0,0,0,'','Stepping Stones - after "... and that note you found" (Alliance 79008)');
