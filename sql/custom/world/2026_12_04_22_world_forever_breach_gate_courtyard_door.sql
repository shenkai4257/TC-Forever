-- WoW Forever: The Horn of Xelthos (78261, BUGS-ALL 169). The Breaching Charge (210186) casts Breach Gate 425067, whose only effect is
-- Activate Object on TARGET_GAMEOBJECT_NEARBY_ENTRY (client 71139). A nearby-entry target with no condition rows fails the cast with
-- "bad implicit targets" before the spell script runs (Spell::SelectImplicitNearbyTargets), so the Courtyard Door of Shadowfang Keep
-- never opened (lockcheck-1204 r1 and r2 on dev: cast 425067 failed, reason 12). The condition names the door the effect looks for.
-- Safe to run again.
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId` = 13 AND `SourceEntry` = 425067;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`, `SourceGroup`, `SourceEntry`, `SourceId`, `ElseGroup`, `ConditionTypeOrReference`,
`ConditionTarget`, `ConditionValue1`, `ConditionValue2`, `ConditionValue3`, `NegativeCondition`, `Comment`) VALUES
(13, 1, 425067, 0, 0, 31, 0, 8, 18895, 0, 0, 'Breach Gate (Breaching Charge): Activate Object on the Courtyard Door of Shadowfang Keep');
