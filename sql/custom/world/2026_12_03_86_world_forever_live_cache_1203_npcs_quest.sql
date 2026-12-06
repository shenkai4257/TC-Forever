-- Live client cache 3 Dec (enUS, live build 71139, a player who plays on live only): what it shows that our world has wrong.
-- Every change has two sources: the cache answer and EG Link 1.60.1.71139 (creature details, quests). Safe to run again.
-- Names (cache and EG Link agree):
UPDATE `creature_template` SET `name`='Black Tabby' WHERE `entry`=7383;
UPDATE `creature_template` SET `name`='Defilers Emissary' WHERE `entry`=14990;
UPDATE `creature_template` SET `name`='Warsong Emissary' WHERE `entry`=15105;
UPDATE `creature_template` SET `name`='Edine Sharphorn', `subname`='Barber' WHERE `entry`=277055;
-- Models (cache and EG Link agree on the one live display):
DELETE FROM `creature_template_model` WHERE `CreatureID` IN (681,2560,5730,6867,14275,277055);
INSERT INTO `creature_template_model` (`CreatureID`,`Idx`,`CreatureDisplayID`,`DisplayScale`,`Probability`,`VerifiedBuild`) VALUES
(681,0,138617,1,1,-1),      -- Young Stranglethorn Tiger (was 598)
(2560,0,138619,1,1,-1),     -- Highland Thrasher (was 180)
(5730,0,138635,1,1,-1),     -- Jezelle's Imp (was 4449)
(6867,0,2709,0.85,0,-1),    -- Tracking Hound (was 4689; live probability 0 as before, summoned)
(14275,0,147647,1,1,-1),    -- Tamra Stormpike (was 3763/3764)
(277055,0,149025,1,1,-1);   -- Edine Sharphorn (was 148768)
-- Sizes for the new displays (a creature whose display has no row here does not load). Same-model displays: the old row scaled by
-- the client's display scale (138617 0.9/0.85 of 598, 138619 0.65 of 180, 138635 0.7/0.5 of 4449); 147647 and 149025 take the
-- most common size of their model (7203: 0.347/1.5 on 188 displays, 7576: 0.698/3.0 on 137 displays).
DELETE FROM `creature_model_info` WHERE `DisplayID` IN (138617,138619,138635,147647,149025);
INSERT INTO `creature_model_info` (`DisplayID`,`BoundingRadius`,`CombatReach`,`DisplayID_Other_Gender`,`VerifiedBuild`) VALUES
(138617,0.7885,1.4878,0,-1),
(138619,0.558,0.78,0,-1),
(138635,0.5412,0,0,-1),
(147647,0.347,1.5,0,-1),
(149025,0.698,3,0,-1);
-- Blood in the Streets 92434: our quest log had no area text.
UPDATE `quest_template` SET `AreaDescription`='Find a way into Dalaran along the Lordamere Lake' WHERE `ID`=92434;
