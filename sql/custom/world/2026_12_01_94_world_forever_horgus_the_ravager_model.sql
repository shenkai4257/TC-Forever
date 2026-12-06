-- The Battle of Darrowshire (5721): Horgus the Ravager (10946) could not be created, so the event stalled when he was due.
-- creature_template_model gave him CreatureDisplayID 37240, which the 1.15/1.60 client does not have (CreatureDisplayInfo 70532),
-- so the server dropped the row and logged "Creature (Entry: 10946) has no model defined". Wowhead WoW Forever (and Classic) show
-- display 11730 for him (CreatureDisplayInfo 11730: ModelID 45, scale 1.3), read 2026-12-02.
DELETE FROM `creature_template_model` WHERE `CreatureID`=10946;
INSERT INTO `creature_template_model` (`CreatureID`,`Idx`,`CreatureDisplayID`,`DisplayScale`,`Probability`,`VerifiedBuild`) VALUES
(10946,0,11730,1,1,0);
