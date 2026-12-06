-- Rock 'em and Sock 'em 96067 (BUGS-ALL 470), after rock96067-1201 (PC 2026-12-01: 7/5). G45-B4G 263369 never loaded: his live
-- display 143684 (EG Link creature_details 71037-71139) had no `creature_model_info` row ("has invalid model 143684 defined in table
-- `creature_template_model`, can't load", dev DBErrors.log). Size INFERRED (no sniff of this display yet): the human-sized
-- 0.306 / 1.5 of 2026_11_21_78. And two rows of 2026_11_30_54 that SmartAIMgr skipped: the stress test's timed list gets its
-- timer type in the right slot (param2 = 2, runs in and out of combat; param3 is allowOverride, 0/1 only), and the 15 % health
-- event fires once per fight (no repeat). Safe to run again.
INSERT IGNORE INTO `creature_model_info` (`DisplayID`,`BoundingRadius`,`CombatReach`,`DisplayID_Other_Gender`,`VerifiedBuild`) VALUES
(143684, 0.306, 1.5, 0, 0);
UPDATE `smart_scripts` SET `action_param2`=2, `action_param3`=0
    WHERE `entryorguid`=263369 AND `source_type`=0 AND `id`=0 AND `action_type`=80 AND `action_param1`=26336900;
UPDATE `smart_scripts` SET `event_flags`=`event_flags`|1
    WHERE `entryorguid`=263369 AND `source_type`=0 AND `id`=1 AND `event_type`=2;
