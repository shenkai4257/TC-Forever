-- WoW Forever: more creatures from Karrz's live capture of 1 December 2026 (client 1.60.1.71139, 16:16-19:48), after npcs1201.
-- English names from QuestieDB Forever (EG Link agrees); the capture is ruRU, live's Russian names go to creature_template_locale.
-- New templates (values as live sends them: faction, speeds, class, type, movement id, health modifier, creature difficulty id,
-- type flags, model, level):
--   Haggard-Looking Man 277311, Theramore Isle: level 48, faction 35, health modifier 1000 (2,681,000 health on live).
--   Swift Brown Steed 276888, Swift White Steed 276889, Swift Palomino 276890: the Theramore stable, level 1/1/2, faction 35.
--   Brown Horse 255165 and Pinto 255166: the Barrens (area 1157), level 1, faction 35.
--   Amethryn 277726, Darnassus: level 26, faction 80, mage class.
-- Existing templates, now spawned (ours had none):
--   Galak Assassin 10720, Thousand Needles: the three that stand together at live's spot, poison aura 3616 as ours; the template's
--   name loses its "[Deprecated for 4.x]" tag, walk speed and movement id as live.
--   Kurothel 272112, Ashenvale (area 2457): level 34, at the spot live showed.
-- On live the Haggard-Looking Man and the three steeds carry the gossip flag, but the capture holds no menu for them, so they get
-- no flag here until a menu is captured. INFERRED: respawn 300 s; Kurothel and the two horses stand still (live had them walking,
-- the capture shows no full path).
-- creature_model_info only for the displays that had none (148851, 138880, 138881, 149014), with what our data uses for most other
-- displays of the same model at the same scale. Creature guids 48166037-48166047. Safe to run again.
DELETE FROM `creature_template` WHERE `entry` IN (277311,276888,276889,276890,255165,255166,277726);
INSERT INTO `creature_template` (`entry`,`KillCredit1`,`KillCredit2`,`name`,`femaleName`,`subname`,`TitleAlt`,`IconName`,`RequiredExpansion`,`VignetteID`,`faction`,`npcflag`,`speed_walk`,`speed_run`,`scale`,`Classification`,`dmgschool`,`BaseAttackTime`,`RangeAttackTime`,`BaseVariance`,`RangeVariance`,`unit_class`,`unit_flags`,`unit_flags2`,`unit_flags3`,`family`,`trainer_class`,`type`,`VehicleId`,`AIName`,`MovementType`,`ExperienceModifier`,`RacialLeader`,`movementId`,`WidgetSetID`,`WidgetSetUnitConditionID`,`RegenHealth`,`CreatureImmunitiesId`,`flags_extra`,`ScriptName`,`StringId`,`VerifiedBuild`) VALUES
(277311,0,0,'Haggard-Looking Man','',NULL,NULL,NULL,0,0,35,0,1,1.142857,1,0,0,2000,2000,1,1,1,0,2048,0,0,0,7,0,'',0,1,0,0,0,0,1,0,0,'',NULL,71139),
(276888,0,0,'Swift Brown Steed','',NULL,NULL,NULL,0,0,35,0,1,1.385714,1,0,0,2000,2000,1,1,1,0,2048,0,0,0,1,0,'',0,1,0,1698,0,0,1,0,0,'',NULL,71139),
(276889,0,0,'Swift White Steed','',NULL,NULL,NULL,0,0,35,0,1,1.385714,1,0,0,2000,2000,1,1,1,0,2048,0,0,0,1,0,'',0,1,0,1698,0,0,1,0,0,'',NULL,71139),
(276890,0,0,'Swift Palomino','',NULL,NULL,NULL,0,0,35,0,1,1.385714,1,0,0,2000,2000,1,1,1,0,2048,0,0,0,1,0,'',0,1,0,1698,0,0,1,0,0,'',NULL,71139),
(255165,0,0,'Brown Horse','',NULL,NULL,NULL,0,0,35,0,1,1.385714,1,0,0,2000,2000,1,1,1,0,2048,0,0,0,1,0,'',0,1,0,1698,0,0,1,0,0,'',NULL,71139),
(255166,0,0,'Pinto','',NULL,NULL,NULL,0,0,35,0,1,1.385714,1,0,0,2000,2000,1,1,1,0,2048,0,0,0,1,0,'',0,1,0,1698,0,0,1,0,0,'',NULL,71139),
(277726,0,0,'Amethryn','',NULL,NULL,NULL,0,0,80,0,1,1.142857,1,0,0,2000,2000,1,1,8,0,2048,0,0,0,7,0,'',0,1,0,1693,0,0,1,0,0,'',NULL,71139);
UPDATE `creature_template` SET `name`='Galak Assassin', `speed_walk`=0.666668, `movementId`=1693, `VerifiedBuild`=71139 WHERE `entry`=10720;
DELETE FROM `creature_template_locale` WHERE `entry` IN (277311,276888,276889,276890,255165,255166,277726) AND `locale`='ruRU';
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`,`NameAlt`,`Title`,`TitleAlt`,`VerifiedBuild`) VALUES
(277311,'ruRU','Изнуренный человек','','',NULL,71139),
(276888,'ruRU','Стремительный гнедой рысак','','',NULL,71139),
(276889,'ruRU','Стремительный белый рысак','','',NULL,71139),
(276890,'ruRU','Стремительный игреневый конь','','',NULL,71139),
(255165,'ruRU','Гнедой конь','','',NULL,71139),
(255166,'ruRU','Пегий конь','','',NULL,71139),
(277726,'ruRU','Аметрин','','',NULL,71139);
DELETE FROM `creature_template_difficulty` WHERE `Entry` IN (277311,276888,276889,276890,255165,255166,277726);
INSERT INTO `creature_template_difficulty` (`Entry`,`DifficultyID`,`LevelScalingDeltaMin`,`LevelScalingDeltaMax`,`ContentTuningID`,`HealthScalingExpansion`,`HealthModifier`,`ManaModifier`,`ArmorModifier`,`DamageModifier`,`CreatureDifficultyID`,`TypeFlags`,`TypeFlags2`,`TypeFlags3`,`LootID`,`PickPocketLootID`,`SkinLootID`,`GoldMin`,`GoldMax`,`StaticFlags1`,`StaticFlags2`,`StaticFlags3`,`StaticFlags4`,`StaticFlags5`,`StaticFlags6`,`StaticFlags7`,`StaticFlags8`,`VerifiedBuild`) VALUES
(277311,0,0,0,0,0,1000,1,1,1,361385,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,71139),
(276888,0,0,0,0,0,1,1,1,1,360808,134217728,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,71139),
(276889,0,0,0,0,0,1,1,1,1,360809,134217728,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,71139),
(276890,0,0,0,0,0,1,1,1,1,360810,134217728,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,71139),
(255165,0,0,0,0,0,1,1,1,1,336080,134217728,67108864,0,0,0,0,0,0,0,0,0,0,0,0,0,0,71139),
(255166,0,0,0,0,0,1,1,1,1,336081,134217728,67108864,0,0,0,0,0,0,0,0,0,0,0,0,0,0,71139),
(277726,0,0,0,0,0,1,1,1,1,361801,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,71139);
DELETE FROM `creature_template_model` WHERE `CreatureID` IN (277311,276888,276889,276890,255165,255166,277726);
INSERT INTO `creature_template_model` (`CreatureID`,`Idx`,`CreatureDisplayID`,`DisplayScale`,`Probability`,`VerifiedBuild`) VALUES
(277311,0,148851,1,1,71139),
(276888,0,14583,1,1,71139),
(276889,0,14338,1,1,71139),
(276890,0,14582,1,1,71139),
(255165,0,138880,1,1,71139),
(255166,0,138881,1,1,71139),
(277726,0,149014,1,1,71139);
DELETE FROM `creature_template_addon` WHERE `entry` IN (277311,276888,276889,276890,255165,255166,277726);
INSERT INTO `creature_template_addon` (`entry`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES
(277311,0,0,0,0,0,0,0,0,0,0,0,0,0,''),
(276888,0,0,0,0,0,0,0,0,0,0,0,0,0,''),
(276889,0,0,0,0,0,0,0,0,0,0,0,0,0,''),
(276890,0,0,0,0,0,0,0,0,0,0,0,0,0,''),
(255165,0,0,0,0,0,0,0,0,0,0,0,0,0,''),
(255166,0,0,0,0,0,0,0,0,0,0,0,0,0,''),
(277726,0,0,0,0,0,0,0,0,0,0,0,0,0,'');
DELETE FROM `creature_classic_level` WHERE `entry` IN (277311,276888,276889,276890,255165,255166,277726,272112);
INSERT INTO `creature_classic_level` (`entry`,`level_min`,`level_max`) VALUES
(277311,48,48),
(276888,1,1),
(276889,1,1),
(276890,2,2),
(255165,1,1),
(255166,1,1),
(277726,26,26),
(272112,34,34);
DELETE FROM `creature_model_info` WHERE `DisplayID` IN (148851,138880,138881,149014);
INSERT INTO `creature_model_info` (`DisplayID`,`BoundingRadius`,`CombatReach`,`DisplayID_Other_Gender`,`VerifiedBuild`) VALUES
(148851,0.306,1.5,0,71139),
(138880,1.45,1.5,0,71139),
(138881,1.45,1.5,0,71139),
(149014,0.306,1.5,0,71139);
DELETE FROM `creature` WHERE `guid` BETWEEN 48166037 AND 48166047;
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`npcflag`,`unit_flags`,`unit_flags2`,`unit_flags3`,`ScriptName`,`StringId`,`VerifiedBuild`) VALUES
(48166037,277311,1,15,513,'0',0,0,0,-1,0,0,-3725.789,-4550.807,4.839,4.2935,300,0,0,100,0,NULL,NULL,NULL,NULL,'',NULL,71139),
(48166038,276888,1,15,513,'0',0,0,0,-1,0,0,-3848.256,-4393.537,10.224,5.4454,300,0,0,100,0,NULL,NULL,NULL,NULL,'',NULL,71139),
(48166039,276889,1,15,513,'0',0,0,0,-1,0,0,-3848.563,-4402.276,10.365,2.3736,300,0,0,100,0,NULL,NULL,NULL,NULL,'',NULL,71139),
(48166040,276890,1,15,513,'0',0,0,0,-1,0,0,-3841.592,-4395.526,10.535,2.3213,300,0,0,100,0,NULL,NULL,NULL,NULL,'',NULL,71139),
(48166041,255165,1,17,1157,'0',0,0,0,-1,0,0,-4694.484,-1851.243,-50.695,0.0651,300,0,0,100,0,NULL,NULL,NULL,NULL,'',NULL,71139),
(48166042,255166,1,17,1157,'0',0,0,0,-1,0,0,-4688.814,-1851.135,-51.578,3.0771,300,0,0,100,0,NULL,NULL,NULL,NULL,'',NULL,71139),
(48166043,277726,1,1657,0,'0',0,0,0,-1,0,0,9698.821,2494.111,1335.761,5.6443,300,0,0,100,0,NULL,NULL,NULL,NULL,'',NULL,71139),
(48166044,10720,1,400,400,'0',0,0,0,-1,0,0,-4904.375,-1368.581,-52.612,3.9809,300,0,0,100,0,NULL,NULL,NULL,NULL,'',NULL,71139),
(48166045,10720,1,400,400,'0',0,0,0,-1,0,0,-4905.128,-1371.129,-52.612,2.7858,300,0,0,100,0,NULL,NULL,NULL,NULL,'',NULL,71139),
(48166046,10720,1,400,400,'0',0,0,0,-1,0,0,-4903.430,-1370.589,-52.551,3.1812,300,0,0,100,0,NULL,NULL,NULL,NULL,'',NULL,71139),
(48166047,272112,1,331,2457,'0',0,0,0,-1,0,0,3003.685,-2874.238,291.199,4.2662,300,0,0,100,0,NULL,NULL,NULL,NULL,'',NULL,71139);
