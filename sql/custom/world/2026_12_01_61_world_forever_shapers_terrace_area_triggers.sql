-- WoW Forever: The Shaper's Terrace (map 3001) area triggers and Nanaya's lines, from Karrz's live clear of 1 December 2026 20:23
-- (client 1.60.1.71139; shapers-live-1201-dungeon-answers):
--   Thunderhoof's Lightning Cloud 6535 (create properties 43486 in the client's spell) made area trigger 44156: a sphere of radius
--   7, 15000 ms (the spell's own duration), at a player's spot. Who stands in it gets 1301404 (Lightning Cloud, 10 every 3 s).
--   Nanaya's Blizzard 1291167 (create properties 42519) made area trigger 43329: a sphere of radius 10 with no end, at a player's
--   spot. Who stands in it gets 1291168 (Blizzard, periodic damage and half speed; live: about 375 every 1-3 s).
--   Both act on the casters' enemies (action target 2). Live's packets give the shape, size and lifetime; the auras are the ones
--   the capture shows on the players inside.
--   Nanaya's four lines before the pull, all yells (live: at her appearance, +4.6 s, +8.7 s, +14.3 s; the pull came at +17.8 s).
--   Groups 0 and 1 are 2026_12_01_60's, written again with the two new ones.
-- No guids. Safe to run again.

DELETE FROM `areatrigger_template` WHERE `Id` IN (44156,43329) AND `IsCustom` = 0;
INSERT INTO `areatrigger_template` (`Id`,`IsCustom`,`Flags`,`ActionSetId`,`ActionSetFlags`,`VerifiedBuild`) VALUES
(44156,0,0,0,0,71139),
(43329,0,0,0,0,71139);

DELETE FROM `areatrigger_template_actions` WHERE `AreaTriggerId` IN (44156,43329) AND `IsCustom` = 0;
INSERT INTO `areatrigger_template_actions` (`AreaTriggerId`,`IsCustom`,`ActionType`,`ActionParam`,`TargetType`) VALUES
(44156,0,1,1301404,2),
(43329,0,1,1291168,2);

DELETE FROM `areatrigger_create_properties` WHERE `Id` IN (43486,42519) AND `IsCustom` = 0;
INSERT INTO `areatrigger_create_properties` (`Id`,`IsCustom`,`AreaTriggerId`,`IsAreatriggerCustom`,`Flags`,`MoveCurveId`,`ScaleCurveId`,`MorphCurveId`,`FacingCurveId`,`AnimId`,`AnimKitId`,`DecalPropertiesId`,`SpellForVisuals`,`PositionalSoundKitId`,`TimeToTargetScale`,`Speed`,`SpeedIsTime`,`Shape`,`ShapeData0`,`ShapeData1`,`ShapeData2`,`ShapeData3`,`ShapeData4`,`ShapeData5`,`ShapeData6`,`ShapeData7`,`Roll`,`Pitch`,`Yaw`,`TargetRoll`,`TargetPitch`,`TargetYaw`,`ScriptName`,`VerifiedBuild`) VALUES
(43486,0,44156,0,0,0,0,0,0,-1,0,0,NULL,0,15000,1,0,0,7,7,0,0,0,0,0,0,0,0,0,NULL,NULL,NULL,'',71139),
(42519,0,43329,0,0,0,0,0,0,-1,0,0,NULL,0,0,1,0,0,10,10,0,0,0,0,0,0,0,0,0,NULL,NULL,NULL,'',71139);

DELETE FROM `creature_text` WHERE `CreatureID` = 261809;
INSERT INTO `creature_text` (`CreatureID`,`GroupID`,`ID`,`Text`,`Type`,`Language`,`Probability`,`Emote`,`Duration`,`Sound`,`SoundPlayType`,`BroadcastTextId`,`TextRange`,`comment`) VALUES
(261809,0,0,'Assimilation protocol activated.',14,0,100,0,0,0,0,0,0,'Nanaya - appears (live 1 Dec 2026)'),
(261809,1,0,'Security breach detected in site K-001. Engagement protocols initiated.',14,0,100,0,0,0,0,0,0,'Nanaya - +14.3 s, before the pull (live 1 Dec 2026)'),
(261809,2,0,'Indexing.',14,0,100,0,0,0,0,0,0,'Nanaya - +4.6 s (live 1 Dec 2026)'),
(261809,3,0,'Prismatic conflux aligned.',14,0,100,0,0,0,0,0,0,'Nanaya - +8.7 s (live 1 Dec 2026)');
