-- WoW Forever: model data for the four live displays that 2026_11_30_44 (Magister Falath, Rallied Defender, Daleco Leafbinder) uses.
-- The client data has these displays, but our creature_model_info had no row for them, so the server would not load the three creatures
-- ("has invalid model ... can't load"). Live's capture does not carry usable bounding radius or combat reach values.
-- Each value is the one our data uses for most other displays of the same model at the same scale:
--   148077 (model 7661, male): 0.306 / 1.5, as 1121 other displays of that model.
--   148078 (model 7599, female): 0.208 / 1.5, as 649 other displays of that model.
--   148951 (model 7369): 0.389 / 1.5, as 272 other displays of that model.
--   118883 (model 8102): 0.389 / 1.5, as the newest displays of that model (136967-148244); older ones are split. INFERRED.
-- Safe to run again.
DELETE FROM `creature_model_info` WHERE `DisplayID` IN (118883,148077,148078,148951);
INSERT INTO `creature_model_info` (`DisplayID`,`BoundingRadius`,`CombatReach`,`DisplayID_Other_Gender`,`VerifiedBuild`) VALUES
(118883,0.389,1.5,0,71139),
(148077,0.306,1.5,0,71139),
(148078,0.208,1.5,0,71139),
(148951,0.389,1.5,0,71139);
