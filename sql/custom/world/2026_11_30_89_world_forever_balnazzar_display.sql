-- Stratholme: Balnazzar fought invisible after Grand Crusader Dathrohan turned into him (BUGS-ALL 499, fox4039 11-30). The script
-- casts 17288 (transform aura into 10813's model) and then becomes 10813. Our 10813 had only display 34424 (a retail model,
-- VerifiedBuild 69497) that the WoW Forever client does not have (client CreatureDisplayInfo 70532; dev DBErrors: "lists
-- non-existing CreatureDisplayID id (34424)" and "does not have any existing display id"). Wowhead Forever npc=10813 (read
-- 2026-11-30) shows model 10691, which the client has (model 130, CreatureModelScale 2.5). 10691 replaces 34424.
-- Size, only if 10691 has no creature_model_info row yet: the size most of the other 4 displays of model 130 at scale 2.5
-- have in our world (the method of 2026_11_30_86), else the 34424 row's (5.47 / 3). INFERRED until a sniff. Safe to run again.
DELETE FROM `creature_template_model` WHERE `CreatureID`=10813;
INSERT INTO `creature_template_model` (`CreatureID`,`Idx`,`CreatureDisplayID`,`DisplayScale`,`Probability`,`VerifiedBuild`) VALUES
(10813,0,10691,1,1,0);

DROP TEMPORARY TABLE IF EXISTS `tmp_model_130`;
CREATE TEMPORARY TABLE `tmp_model_130` (`DisplayID` INT UNSIGNED NOT NULL PRIMARY KEY);
INSERT INTO `tmp_model_130` (`DisplayID`) VALUES
    (8612),(123356),(125125),(129113);
SET @baln_br := NULL, @baln_cr := NULL;
SELECT m.`BoundingRadius`, m.`CombatReach` INTO @baln_br, @baln_cr
FROM `creature_model_info` m JOIN `tmp_model_130` t ON t.`DisplayID`=m.`DisplayID`
GROUP BY m.`BoundingRadius`, m.`CombatReach` ORDER BY COUNT(*) DESC, m.`BoundingRadius` LIMIT 1;
INSERT IGNORE INTO `creature_model_info` (`DisplayID`,`BoundingRadius`,`CombatReach`,`DisplayID_Other_Gender`,`VerifiedBuild`) VALUES
(10691, COALESCE(@baln_br, 5.46963), COALESCE(@baln_cr, 3), 0, 0);
DROP TEMPORARY TABLE `tmp_model_130`;
