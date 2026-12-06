-- Three spawned creatures could not be created: every display their creature_template_model rows list is missing from our 1.15/1.60
-- client (CreatureDisplayInfo 70532), so the server dropped the rows (startup "lists non-existing CreatureDisplayID", PC 2026-12-02,
-- bugs1202a-pre-OUTPUT). Each gets the display Wowhead WoW Forever shows for it (read 2026-12-02); all three are in our client.
--   17249 Landro Longshot (1 spawn): 37595 -> 16941
--   17286 Invisible Man (10 spawns, an invisible trigger): 96323 -> 15435
--   35419 Glaive Thrower (our siegecraft spawn 92100006): 29642 -> 131832 (the Forever Glaive Throwers 249214/251565 use it)
DELETE FROM `creature_template_model` WHERE `CreatureID` IN (17249,17286,35419);
INSERT INTO `creature_template_model` (`CreatureID`,`Idx`,`CreatureDisplayID`,`DisplayScale`,`Probability`,`VerifiedBuild`) VALUES
(17249,0,16941,1,1,0),
(17286,0,15435,1,1,0),
(35419,0,131832,1,1,0);
