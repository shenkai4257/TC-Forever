-- Defias Ambusher (583) could not be created ("has no model defined"): its creature_template_model rows list displays our
-- 1.15/1.60 client does not have. Wowhead WoW Forever shows display 184 for it (CreatureDisplayInfo 184 is in client 70532),
-- read 2026-12-02. Found in DBErrors after the Darrowshire r3 run on dev.
DELETE FROM `creature_template_model` WHERE `CreatureID`=583;
INSERT INTO `creature_template_model` (`CreatureID`,`Idx`,`CreatureDisplayID`,`DisplayScale`,`Probability`,`VerifiedBuild`) VALUES
(583,0,184,1,1,0);
