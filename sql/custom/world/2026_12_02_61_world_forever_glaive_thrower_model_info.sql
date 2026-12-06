-- Glaive Thrower 35419 (our siegecraft spawn 92100006) and the Forever Glaive Throwers 249214/251565 use display 131832. The
-- display is in our client (CreatureDisplayInfo 70532), but it has no creature_model_info row, so Creature::InitEntry refuses the
-- creature ("No model data exist for `CreatureDisplayID` = 131832", PC af154 2026-12-02, bugs1202b-OUTPUT) and it never spawns.
-- 131832 is the only display of its client model (16280), so there is no row of a sibling display to copy. Values: from the
-- Isle of Conquest Glaive Throwers 34802/35273 (the same kind of siege vehicle) when this world has them; otherwise
-- BoundingRadius 1.0 / CombatReach 1.5 (ESTIMATED, the core's default combat reach). INSERT IGNORE: an existing row is never
-- changed. Safe to run again.
INSERT IGNORE INTO `creature_model_info` (`DisplayID`, `BoundingRadius`, `CombatReach`, `DisplayID_Other_Gender`, `VerifiedBuild`)
SELECT 131832, cmi.`BoundingRadius`, cmi.`CombatReach`, 0, 0
FROM `creature_template_model` ctm
JOIN `creature_model_info` cmi ON cmi.`DisplayID` = ctm.`CreatureDisplayID`
WHERE ctm.`CreatureID` IN (34802,35273)
ORDER BY ctm.`CreatureID`, ctm.`Idx`
LIMIT 1;
INSERT IGNORE INTO `creature_model_info` (`DisplayID`, `BoundingRadius`, `CombatReach`, `DisplayID_Other_Gender`, `VerifiedBuild`) VALUES
(131832,1.0,1.5,0,0);
