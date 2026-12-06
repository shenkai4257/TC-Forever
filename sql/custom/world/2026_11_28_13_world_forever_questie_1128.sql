-- Questie's Forever fixes of 28 Nov (QuestieDB 593e1d51) that our world lacked.
-- Source: QuestieDB Forever corrections (Questie team, GPL-3.0), which follow its traces of the live realm.
-- Each change only applies while the quests are in our world and the fields still have their old values. Safe to run more than once.

DROP TEMPORARY TABLE IF EXISTS `forever_q1128`;
CREATE TEMPORARY TABLE `forever_q1128` (`ID` INT UNSIGNED NOT NULL, `OldPrev` INT NOT NULL, `Grp` INT NOT NULL, `Step` INT NOT NULL,
  PRIMARY KEY (`ID`));
-- Call of Earth, shaman earth totem: four lines (1516, 1519, 92466, 94373 and their next steps). Step 2 takes any step 1, step 3
-- takes any step 2, and only one quest of each step can be done.
INSERT INTO `forever_q1128` VALUES (1516,0,1516,1),(1519,0,1516,1),(92466,0,1516,1),(94373,98581,1516,1),
  (1517,1516,1517,2),(1520,1519,1517,2),(92467,92466,1517,2),(94374,94373,1517,2),
  (1518,1517,1518,3),(1521,1520,1518,3),(92468,92467,1518,3),(94375,94374,1518,3);

-- Every Call of Earth quest must be here, or nothing below changes for them.
SET @coe_all := (SELECT COUNT(*) FROM `quest_template` WHERE `ID` IN (SELECT `ID` FROM `forever_q1128`)) = 12;

-- Step 2 and 3 quests whose single previous quest is still the old one, and that have no other gate yet.
DROP TEMPORARY TABLE IF EXISTS `forever_q1128_go`;
CREATE TEMPORARY TABLE `forever_q1128_go` SELECT q.`ID`, q.`Step` FROM `forever_q1128` q JOIN `quest_template_addon` a ON a.`ID` = q.`ID`
WHERE @coe_all AND q.`Step` > 1 AND a.`PrevQuestID` = q.`OldPrev`
  AND NOT EXISTS (SELECT 1 FROM `conditions` c WHERE c.`SourceTypeOrReferenceId` = 19 AND c.`SourceEntry` = q.`ID`);
DROP TEMPORARY TABLE IF EXISTS `forever_q1128_prev`;
CREATE TEMPORARY TABLE `forever_q1128_prev` SELECT `ID`, `Step` FROM `forever_q1128`;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,
  `ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`)
SELECT 19,0,g.`ID`,0,p.`ID`,8,0,p.`ID`,0,0,0,0,0,'',CONCAT('Call of Earth: any step ',p.`Step`,' done (',p.`ID`,')')
FROM `forever_q1128_go` g JOIN `forever_q1128_prev` p ON p.`Step` = g.`Step` - 1;
UPDATE `quest_template_addon` a JOIN `forever_q1128_go` g ON g.`ID` = a.`ID` SET a.`PrevQuestID` = 0;
UPDATE `quest_template_addon` a JOIN `forever_q1128` q ON q.`ID` = a.`ID` SET a.`ExclusiveGroup` = q.`Grp`
WHERE @coe_all AND a.`ExclusiveGroup` IN (0, q.`Grp`);

-- Unrequited Love (98461) is an optional lead-in for In Search of the Excavation Team (305).
INSERT INTO `quest_template_addon` (`ID`) SELECT t.`ID` FROM `quest_template` t
WHERE t.`ID` IN (98461,95183,95288,2758,80241,89228,91610,91688,95248,91881,94782,92449,95026,92609,95027,92842,97319,96830,96833)
  AND NOT EXISTS (SELECT 1 FROM `quest_template_addon` a WHERE a.`ID` = t.`ID`);
UPDATE `quest_template_addon` SET `BreadcrumbForQuestId` = 305 WHERE `ID` = 98461 AND `BreadcrumbForQuestId` = 0
  AND EXISTS (SELECT 1 FROM `quest_template` WHERE `ID` = 305);

-- Only one of each pair: The Origins of Smithing 2758/80241, Winter Frontier Fishery 89228/91610, To the Summit of Eternity
-- 91688/95248, The Western Post 91881/94782, Blight No More 92449/95026, Feathers in Flight 92609/95027, A Cousin Abroad
-- 92842/97319, Farsight Guided 96830 / Venom Maws 96833. Set only when both quests are here.
DROP TEMPORARY TABLE IF EXISTS `forever_q1128_pair`;
CREATE TEMPORARY TABLE `forever_q1128_pair` (`A` INT UNSIGNED NOT NULL, `B` INT UNSIGNED NOT NULL);
INSERT INTO `forever_q1128_pair` VALUES (2758,80241),(89228,91610),(91688,95248),(91881,94782),(92449,95026),(92609,95027),
  (92842,97319),(96830,96833);
DROP TEMPORARY TABLE IF EXISTS `forever_q1128_pair_go`;
CREATE TEMPORARY TABLE `forever_q1128_pair_go` SELECT p.`A`, p.`B` FROM `forever_q1128_pair` p
WHERE (SELECT COUNT(*) FROM `quest_template` t WHERE t.`ID` IN (p.`A`, p.`B`)) = 2;
UPDATE `quest_template_addon` a JOIN `forever_q1128_pair_go` p ON a.`ID` IN (p.`A`, p.`B`) SET a.`ExclusiveGroup` = p.`A`
WHERE a.`ExclusiveGroup` = 0;

-- Step One: Rock (95183) after both Might Makes Right (95424) and 95425; Smuggler's Paradise (95288) after either 93976 or
-- A Few Furs for Friz (94928). Only when every quest named is here and the quest has no gate yet.
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,
  `ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`)
SELECT 19,0,95183,0,v.`EG`,8,0,v.`P`,0,0,0,0,0,'','Step One: Rock: 95424 and 95425 done'
FROM (SELECT 0 AS `EG`, 95424 AS `P` UNION ALL SELECT 0, 95425) v
WHERE EXISTS (SELECT 1 FROM `quest_template_addon` a WHERE a.`ID` = 95183 AND a.`PrevQuestID` = 0)
  AND NOT EXISTS (SELECT 1 FROM `conditions` c WHERE c.`SourceTypeOrReferenceId` = 19 AND c.`SourceEntry` = 95183)
  AND (SELECT COUNT(*) FROM `quest_template` t WHERE t.`ID` IN (95424,95425)) = 2;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,
  `ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`)
SELECT 19,0,95288,0,v.`EG`,8,0,v.`P`,0,0,0,0,0,'','Smuggler''s Paradise: 93976 or 94928 done'
FROM (SELECT 0 AS `EG`, 93976 AS `P` UNION ALL SELECT 1, 94928) v
WHERE EXISTS (SELECT 1 FROM `quest_template_addon` a WHERE a.`ID` = 95288 AND a.`PrevQuestID` = 0)
  AND NOT EXISTS (SELECT 1 FROM `conditions` c WHERE c.`SourceTypeOrReferenceId` = 19 AND c.`SourceEntry` = 95288)
  AND (SELECT COUNT(*) FROM `quest_template` t WHERE t.`ID` IN (93976,94928)) = 2;

DROP TEMPORARY TABLE IF EXISTS `forever_q1128`, `forever_q1128_go`, `forever_q1128_prev`, `forever_q1128_pair`, `forever_q1128_pair_go`;
