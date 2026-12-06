-- WoW Forever: three creatures live has that our world data lacks, and live's Herald of Thrall standing in Orgrimmar, from Karrz's live
-- captures of 30 November 2026 (client 1.60.1.71139, ruRU; 22:00 and 23:15, the Herald also at 21:00).
-- English names from EG Link (Questie agrees); the Russian names are live's and go to creature_template_locale.
--   Magister Falath 221827 <Quel'danil Lodge Emissary>, Ironforge: level 45, faction 1576, warrior class, model 118883, health 3003
--     (modifier 1.25), stands still.
--   Rallied Defender 275078 (female: Rallied Defender), Refuge Pointe in Arathi: level 45, faction 123, warrior class, models
--     148077/148078, one-handed weapon 2178, aura 7376, health 4804 (modifier 2). Live walked it in short steps (up to 8 yards) around
--     one point for four minutes, so it gets random movement with an 8 yard radius around that point.
--   Daleco Leafbinder 277640, Darnassus: level 31, faction 80, paladin class, model 148951, weapon 2177, health 1308 (modifier 1),
--     stands still.
-- Values as live sends them: faction, speeds, class, type, movement id, health modifier, creature difficulty id, type flags, models,
-- equipment, level, sheath state 0, unit flags 0. INFERRED: ContentTuningID 0 with a fixed classic level (live sends no tuning),
-- respawn 300 s, orientation of the Defender's spawn (live's when it first showed).
-- Herald of Thrall 10719: live keeps him in Grommash Hold, 15 yards from Thrall, in both captures, at the same spot, with unit flags 0
-- (ours has 768, immune to players and creatures). Our template only summons him for quest 4974 at Razor Hill and the Crossroads, far from here, so
-- the static spawn never doubles up with those; the spawn row sets unit flags 0 so the summoned ones keep the template's 768.
-- Creature guids 48166028-48166031. Safe to run again.
DELETE FROM `creature_template` WHERE `entry` IN (221827,275078,277640);
INSERT INTO `creature_template` (`entry`,`KillCredit1`,`KillCredit2`,`name`,`femaleName`,`subname`,`TitleAlt`,`IconName`,`RequiredExpansion`,`VignetteID`,`faction`,`npcflag`,`speed_walk`,`speed_run`,`scale`,`Classification`,`dmgschool`,`BaseAttackTime`,`RangeAttackTime`,`BaseVariance`,`RangeVariance`,`unit_class`,`unit_flags`,`unit_flags2`,`unit_flags3`,`family`,`trainer_class`,`type`,`VehicleId`,`AIName`,`MovementType`,`ExperienceModifier`,`RacialLeader`,`movementId`,`WidgetSetID`,`WidgetSetUnitConditionID`,`RegenHealth`,`CreatureImmunitiesId`,`flags_extra`,`ScriptName`,`StringId`,`VerifiedBuild`) VALUES
(221827,0,0,'Magister Falath','','Quel''danil Lodge Emissary',NULL,NULL,0,0,1576,0,1,1.142857,1,0,0,2000,2000,1,1,1,0,2048,0,0,0,7,0,'',0,1,0,1693,0,0,1,0,0,'',NULL,71139),
(275078,0,0,'Rallied Defender','Rallied Defender',NULL,NULL,NULL,0,0,123,0,1,1.142857,1,0,0,2000,2000,1,1,1,0,2048,0,0,0,7,0,'',1,1,0,1693,0,0,1,0,0,'',NULL,71139),
(277640,0,0,'Daleco Leafbinder','',NULL,NULL,NULL,0,0,80,0,1,1.142857,1,0,0,2000,2000,1,1,2,0,2048,0,0,0,7,0,'',0,1,0,1693,0,0,1,0,0,'',NULL,71139);
DELETE FROM `creature_template_locale` WHERE `entry` IN (221827,275078,277640) AND `locale`='ruRU';
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`,`NameAlt`,`Title`,`TitleAlt`,`VerifiedBuild`) VALUES
(221827,'ruRU','Магистр Фалат','','Посланник из Сторожки Кель''Данил',NULL,71139),
(275078,'ruRU','Воодушевленный защитник','Воодушевленная защитница','',NULL,71139),
(277640,'ruRU','Дэлеко Гибкий Лист','','',NULL,71139);
DELETE FROM `creature_template_difficulty` WHERE `Entry` IN (221827,275078,277640);
INSERT INTO `creature_template_difficulty` (`Entry`,`DifficultyID`,`LevelScalingDeltaMin`,`LevelScalingDeltaMax`,`ContentTuningID`,`HealthScalingExpansion`,`HealthModifier`,`ManaModifier`,`ArmorModifier`,`DamageModifier`,`CreatureDifficultyID`,`TypeFlags`,`TypeFlags2`,`TypeFlags3`,`LootID`,`PickPocketLootID`,`SkinLootID`,`GoldMin`,`GoldMax`,`StaticFlags1`,`StaticFlags2`,`StaticFlags3`,`StaticFlags4`,`StaticFlags5`,`StaticFlags6`,`StaticFlags7`,`StaticFlags8`,`VerifiedBuild`) VALUES
(221827,0,0,0,0,0,1.25,1,1,1,271638,134217728,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,71139),
(275078,0,0,0,0,0,2,1,1,1,358904,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,71139),
(277640,0,0,0,0,0,1,1,1,1,361715,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,71139);
DELETE FROM `creature_template_model` WHERE `CreatureID` IN (221827,275078,277640);
INSERT INTO `creature_template_model` (`CreatureID`,`Idx`,`CreatureDisplayID`,`DisplayScale`,`Probability`,`VerifiedBuild`) VALUES
(221827,0,118883,1,1,71139),
(275078,0,148077,1,1,71139),
(275078,1,148078,1,1,71139),
(277640,0,148951,1,1,71139);
DELETE FROM `creature_equip_template` WHERE `CreatureID` IN (221827,275078,277640);
INSERT INTO `creature_equip_template` (`CreatureID`,`ID`,`ItemID1`,`AppearanceModID1`,`ItemVisual1`,`ItemID2`,`AppearanceModID2`,`ItemVisual2`,`ItemID3`,`AppearanceModID3`,`ItemVisual3`,`VerifiedBuild`) VALUES
(275078,1,2178,0,0,0,0,0,0,0,0,71139),
(277640,1,2177,0,0,0,0,0,0,0,0,71139);
DELETE FROM `creature_template_addon` WHERE `entry` IN (221827,275078,277640);
INSERT INTO `creature_template_addon` (`entry`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES
(221827,0,0,0,0,0,0,0,0,0,0,0,0,0,''),
(275078,0,0,0,0,0,0,0,0,0,0,0,0,0,'7376'),
(277640,0,0,0,0,0,0,0,0,0,0,0,0,0,'');
DELETE FROM `creature_classic_level` WHERE `entry` IN (221827,275078,277640);
INSERT INTO `creature_classic_level` (`entry`,`level_min`,`level_max`) VALUES
(221827,45,45),
(275078,45,45),
(277640,31,31);
DELETE FROM `creature` WHERE `guid` BETWEEN 48166028 AND 48166031;
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`npcflag`,`unit_flags`,`unit_flags2`,`unit_flags3`,`ScriptName`,`StringId`,`VerifiedBuild`) VALUES
(48166028,221827,0,1537,0,'0',0,0,0,-1,0,0,-4621.628,-932.634,502.850,1.6246,300,0,0,100,0,NULL,NULL,NULL,NULL,'',NULL,71139),
(48166029,275078,0,45,320,'0',0,0,0,-1,0,1,-1276.10,-2523.62,21.40,1.6653,300,8,0,100,1,NULL,NULL,NULL,NULL,'',NULL,71139),
(48166030,277640,1,1657,1659,'0',0,0,0,-1,0,1,10118.804,2393.120,1316.815,4.8574,300,0,0,100,0,NULL,NULL,NULL,NULL,'',NULL,71139),
(48166031,10719,1,1637,1637,'0',0,0,0,-1,0,0,1907.851,-4133.522,41.003,5.5676,300,0,0,100,0,NULL,0,NULL,NULL,'',NULL,71139);
