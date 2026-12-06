-- Azshara and Blasted Lands (WoW Forever): the ritual spots the seals and the tome need.
-- The client spells ask for an aura on the caster (SpellAuraRestrictions, dev client 71139): Destroy Seals 1248682 needs
-- 1248672 "[DNT] Rimtori Ritual Trigger", Summon Vek'zol 1243960 needs 1243958 "[DNT] Vek'zol Trigger" (both dummy auras).
-- Without them the server refused both items everywhere (reason 26, dev 2026-12-03, also at the Altar of Storms, area 1441).
-- Live gives those auras at the ritual spot; nobody has recorded how, so here a server-side area trigger adds the aura while
-- a player stands there and takes it away when they leave:
--   Rimtori: 20 yd around the Sin'dorei Tome of Summoning (Azshara 59.5,31.3), where Rimtori's two Wowhead pins are.
--   Vek'zol: 25 yd around the Altar of Storms spot of his Wowhead pins (Blasted Lands 39.5,33.7; area 1441 by .gps).
-- The place conditions of _82 for these two spells go: the aura is the place check now. "Not while it is already up" stays.
-- Siphon Leyline (wand, Celegosa) has no aura rule; its Lake Mennar condition from _82 stays.
-- Satyrweed Tincture 1217130 needs the TARGET to carry 1217128 (the beasts' corruption). Which coursers/skystormers carry it
-- on live is not recorded, so 86812 stays held; the _82 credit only fires on a cast the client data allows.
-- Area trigger, create properties and spawn ids 48173000-48173001 (data farm block). Safe to run again.
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=17 AND `SourceEntry`=1248682 AND `ConditionTypeOrReference`=29 AND `ConditionValue1`=247449;
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=17 AND `SourceEntry`=1243960 AND `ConditionTypeOrReference`=23 AND `ConditionValue1`=1441;
DELETE FROM `areatrigger` WHERE `SpawnId` IN (48173000,48173001);
DELETE FROM `areatrigger_create_properties` WHERE `IsCustom`=1 AND `Id` IN (48173000,48173001);
DELETE FROM `areatrigger_template_actions` WHERE `IsCustom`=1 AND `AreaTriggerId` IN (48173000,48173001);
DELETE FROM `areatrigger_template` WHERE `IsCustom`=1 AND `Id` IN (48173000,48173001);
INSERT INTO `areatrigger_template` (`Id`,`IsCustom`,`Flags`,`ActionSetId`,`ActionSetFlags`,`VerifiedBuild`) VALUES
(48173000,1,1,0,0,0),
(48173001,1,1,0,0,0);
INSERT INTO `areatrigger_template_actions` (`AreaTriggerId`,`IsCustom`,`ActionType`,`ActionParam`,`TargetType`) VALUES
(48173000,1,1,1248672,0),
(48173001,1,1,1243958,0);
INSERT INTO `areatrigger_create_properties` (`Id`,`IsCustom`,`AreaTriggerId`,`IsAreatriggerCustom`,`Flags`,`MoveCurveId`,`ScaleCurveId`,`MorphCurveId`,`FacingCurveId`,`AnimId`,`AnimKitId`,`DecalPropertiesId`,`SpellForVisuals`,`PositionalSoundKitId`,`TimeToTargetScale`,`Speed`,`SpeedIsTime`,`Shape`,`ShapeData0`,`ShapeData1`,`ShapeData2`,`ShapeData3`,`ShapeData4`,`ShapeData5`,`ShapeData6`,`ShapeData7`,`Roll`,`Pitch`,`Yaw`,`TargetRoll`,`TargetPitch`,`TargetYaw`,`ScriptName`,`VerifiedBuild`) VALUES
(48173000,1,48173000,1,0,0,0,0,0,-1,0,0,NULL,0,0,1,0,0,20,20,0,0,0,0,0,0,0,0,0,NULL,NULL,NULL,'',0),
(48173001,1,48173001,1,0,0,0,0,0,-1,0,0,NULL,0,0,1,0,0,25,25,0,0,0,0,0,0,0,0,0,NULL,NULL,NULL,'',0);
INSERT INTO `areatrigger` (`SpawnId`,`AreaTriggerCreatePropertiesId`,`IsCustom`,`MapId`,`SpawnDifficulties`,`PosX`,`PosY`,`PosZ`,`Orientation`,`PhaseUseFlags`,`PhaseId`,`PhaseGroup`,`ScriptName`,`Comment`,`VerifiedBuild`) VALUES
(48173000,48173000,1,1,'0',4283.19,-6294.65,96.52,0,1,0,0,'','Azshara: Rimtori ritual spot at the Sin''dorei Tome (aura 1248672 for Destroy Seals, quest 91500)',0),
(48173001,48173001,1,0,'0',-11319.2,-2564.9,89.37,0,1,0,0,'','Blasted Lands: Altar of Storms ritual spot (aura 1243958 for Summon Vek''zol, quest 91548)',0);
