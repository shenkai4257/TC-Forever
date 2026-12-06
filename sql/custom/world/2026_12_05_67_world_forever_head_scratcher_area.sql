-- WoW Forever: Head Scratcher 92446 (Mount Hyjal, Horde), fix to kit 6 (2026_12_05_64).
-- The Rabbit Carcass casts Place Head Scratcher Lure (1253108), and the 71139 client data lets that spell go off only while the
-- caster has "Head Scratcher area" (1253106, a dummy aura; SpellAuraRestrictions CasterAuraSpell). Dev af179 refused the cast
-- with reason 26 (caster aura state), so Head Scratcher never came.
-- Live gives that aura in the bear's patch; nobody has recorded how, so, as for the Azshara and Blasted Lands ritual spots
-- (2026_12_03_84), a server-side area trigger adds the aura while a player stands there and takes it away when they leave.
-- The patch: 50 yards around Hyjal 35.2 72.2, the middle of Head Scratcher's 12 Wowhead Forever pins (33.8-36.8, 70.4-76.8) and
-- 6 yards from where a live player used the carcass (EG Link item_uses: 4653.4, -2149.6). x and y come through the Hyjal map
-- scale fitted on 720 EG Link positions (within 0.2 yards). The height there is not measured, so the shape is a cylinder 300
-- yards tall from z 1050 (ground 160 yards west is 1171.6), which only matters for flying over it.
-- Area trigger, create properties and spawn id 48178002 (gap search block). Safe to run again.
DELETE FROM `areatrigger` WHERE `SpawnId`=48178002;
DELETE FROM `areatrigger_create_properties` WHERE `IsCustom`=1 AND `Id`=48178002;
DELETE FROM `areatrigger_template_actions` WHERE `IsCustom`=1 AND `AreaTriggerId`=48178002;
DELETE FROM `areatrigger_template` WHERE `IsCustom`=1 AND `Id`=48178002;
INSERT INTO `areatrigger_template` (`Id`,`IsCustom`,`Flags`,`ActionSetId`,`ActionSetFlags`,`VerifiedBuild`) VALUES
(48178002,1,1,0,0,0);
INSERT INTO `areatrigger_template_actions` (`AreaTriggerId`,`IsCustom`,`ActionType`,`ActionParam`,`TargetType`) VALUES
(48178002,1,1,1253106,0);
INSERT INTO `areatrigger_create_properties` (`Id`,`IsCustom`,`AreaTriggerId`,`IsAreatriggerCustom`,`Flags`,`MoveCurveId`,`ScaleCurveId`,`MorphCurveId`,`FacingCurveId`,`AnimId`,`AnimKitId`,`DecalPropertiesId`,`SpellForVisuals`,`PositionalSoundKitId`,`TimeToTargetScale`,`Speed`,`SpeedIsTime`,`Shape`,`ShapeData0`,`ShapeData1`,`ShapeData2`,`ShapeData3`,`ShapeData4`,`ShapeData5`,`ShapeData6`,`ShapeData7`,`Roll`,`Pitch`,`Yaw`,`TargetRoll`,`TargetPitch`,`TargetYaw`,`ScriptName`,`VerifiedBuild`) VALUES
(48178002,1,48178002,1,0,0,0,0,0,-1,0,0,NULL,0,0,1,0,4,50,50,300,300,0,0,0,0,0,0,0,NULL,NULL,NULL,'',0);
INSERT INTO `areatrigger` (`SpawnId`,`AreaTriggerCreatePropertiesId`,`IsCustom`,`MapId`,`SpawnDifficulties`,`PosX`,`PosY`,`PosZ`,`Orientation`,`PhaseUseFlags`,`PhaseId`,`PhaseGroup`,`ScriptName`,`Comment`,`VerifiedBuild`) VALUES
(48178002,48178002,1,1,'0',4633.0,-2145.4,1050,0,1,0,0,'','Hyjal: Head Scratcher''s patch (aura 1253106 for Place Head Scratcher Lure, quest 92446)',0);
