-- WoW Forever: three creatures live has that our world data lacks, from Karrz's live capture of 29 November 2026 (client
-- 1.60.1.71139, Arathi Highlands). English names from the Icy Veins WoW Forever database (the capture is ruRU; the Russian
-- names are live's and go to creature_template_locale).
--   Witherbark Champion 218029 (female: Witherbark Champion), level 34-35, faction 654, one-handed weapon 11763, models 6489/6490.
--   Witherbark Goliath 218032, level 34-35 elite, faction 654, model 7709 at 1.25, walks slowly (0.667).
--   Spider Swarmling 274028, level 26 beast, model 1091 at 0.3. Live shows it only as something a player made (CreatedBy a
--   player), so it gets no spawn: the template is here so the spell that makes it finds it.
-- Values as live sends them: faction, speeds, class, type, family, movement id, health modifier (Champion 1745 health and
-- Goliath 4758 at level 35 match 1.1 and 3), creature difficulty id, type flags, models, equipment.
-- INFERRED: ContentTuningID 17 for the two trolls (the same as our Witherbark Headhunter 2556, same place and levels);
-- the Swarmling's level 26-26 (Icy Veins lists level 26; the capture shows level 26).
-- The capture saw the Champion and the Goliath only as corpses (at -2093.3, -3375.3, 59.5 and -2091.8, -3374.5, 59.3 in
-- Witherbark Village); their spawn points are below. No loot or combat values (not in the capture).
-- Safe to run again.
DELETE FROM `creature_template` WHERE `entry` IN (218029,218032,274028);
INSERT INTO `creature_template` (`entry`,`KillCredit1`,`KillCredit2`,`name`,`femaleName`,`subname`,`TitleAlt`,`IconName`,`RequiredExpansion`,`VignetteID`,`faction`,`npcflag`,`speed_walk`,`speed_run`,`scale`,`Classification`,`dmgschool`,`BaseAttackTime`,`RangeAttackTime`,`BaseVariance`,`RangeVariance`,`unit_class`,`unit_flags`,`unit_flags2`,`unit_flags3`,`family`,`trainer_class`,`type`,`VehicleId`,`AIName`,`MovementType`,`ExperienceModifier`,`RacialLeader`,`movementId`,`WidgetSetID`,`WidgetSetUnitConditionID`,`RegenHealth`,`CreatureImmunitiesId`,`flags_extra`,`ScriptName`,`StringId`,`VerifiedBuild`) VALUES
(218029,0,0,'Witherbark Champion','Witherbark Champion',NULL,NULL,NULL,0,0,654,0,1,1.142857,1,0,0,2000,2000,1,1,1,0,2048,0,0,0,7,0,'',0,1,0,1693,0,0,1,0,0,'',NULL,71139),
(218032,0,0,'Witherbark Goliath','',NULL,NULL,NULL,0,0,654,0,0.666668,1.142857,1,1,0,2000,2000,1,1,1,0,2048,0,0,0,7,0,'',0,1,0,1693,0,0,1,0,0,'',NULL,71139),
(274028,0,0,'Spider Swarmling','',NULL,NULL,NULL,0,0,1,0,1,1.142857,1,0,0,2000,2000,1,1,1,0,2048,0,3,0,1,0,'',0,1,0,1699,0,0,1,0,0,'',NULL,71139);
DELETE FROM `creature_template_locale` WHERE `entry` IN (218029,218032,274028) AND `locale`='ruRU';
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`,`NameAlt`,`Title`,`TitleAlt`,`VerifiedBuild`) VALUES
(218029,'ruRU','Герой Сухокожих','Героиня Сухокожих','',NULL,71139),
(218032,'ruRU','Голиаф из племени Сухокожих','','',NULL,71139),
(274028,'ruRU','Паучий роевик','','',NULL,71139);
DELETE FROM `creature_template_difficulty` WHERE `Entry` IN (218029,218032,274028);
INSERT INTO `creature_template_difficulty` (`Entry`,`DifficultyID`,`LevelScalingDeltaMin`,`LevelScalingDeltaMax`,`ContentTuningID`,`HealthScalingExpansion`,`HealthModifier`,`ManaModifier`,`ArmorModifier`,`DamageModifier`,`CreatureDifficultyID`,`TypeFlags`,`TypeFlags2`,`TypeFlags3`,`LootID`,`PickPocketLootID`,`SkinLootID`,`GoldMin`,`GoldMax`,`StaticFlags1`,`StaticFlags2`,`StaticFlags3`,`StaticFlags4`,`StaticFlags5`,`StaticFlags6`,`StaticFlags7`,`StaticFlags8`,`VerifiedBuild`) VALUES
(218029,0,0,0,17,0,1.1,1,1,1,267524,134217728,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,71139),
(218032,0,0,0,17,0,3,1,1,1,267527,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,71139),
(274028,0,0,0,0,0,0.3041,1,1,1,357822,134217728,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,71139);
DELETE FROM `creature_template_model` WHERE `CreatureID` IN (218029,218032,274028);
INSERT INTO `creature_template_model` (`CreatureID`,`Idx`,`CreatureDisplayID`,`DisplayScale`,`Probability`,`VerifiedBuild`) VALUES
(218029,0,6489,1,1,71139),
(218029,1,6490,1,1,71139),
(218032,0,7709,1.25,1,71139),
(274028,0,1091,0.3,1,71139);
DELETE FROM `creature_equip_template` WHERE `CreatureID` IN (218029,218032,274028);
INSERT INTO `creature_equip_template` (`CreatureID`,`ID`,`ItemID1`,`AppearanceModID1`,`ItemVisual1`,`ItemID2`,`AppearanceModID2`,`ItemVisual2`,`ItemID3`,`AppearanceModID3`,`ItemVisual3`,`VerifiedBuild`) VALUES
(218029,1,11763,0,0,0,0,0,0,0,0,71139);
DELETE FROM `creature_classic_level` WHERE `entry` IN (218029,218032,274028);
INSERT INTO `creature_classic_level` (`entry`,`level_min`,`level_max`) VALUES
(218029,34,35),
(218032,34,35),
(274028,26,26);
-- Spawns: the Icy Veins map pins (10 Champion, 12 Goliath, 7 of them the same spot) turned into world x/y with the Arathi map bounds
-- (the two corpses live showed land on two of the pins); z is the village floor the dev realm's map data gives at each point (lowest surface,
-- under the cliff; live's corpses lay at 59.3-59.5). On the 7 shared spots a pool holds one Champion and one Goliath, one of them at a time.
-- INFERRED: orientation 0, respawn 300 s and no wandering (as our Witherbark Headhunter spawns), the pool chance 50/50.
-- Pins are rounded, so a spawn can sit 1-4 yards from live's spot. Creature guids 48165000-48165021, pools 48165000-48165006.
DELETE FROM `pool_members` WHERE `type`=0 AND `spawnId` BETWEEN 48165000 AND 48165021;
DELETE FROM `pool_template` WHERE `entry` BETWEEN 48165000 AND 48165006;
DELETE FROM `creature` WHERE `guid` BETWEEN 48165000 AND 48165021;
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`npcflag`,`unit_flags`,`unit_flags2`,`unit_flags3`,`ScriptName`,`StringId`,`VerifiedBuild`) VALUES
(48165000,218029,0,45,317,'0',0,0,0,-1,0,1,-2099.70,-3295.60,52.57,0,300,0,0,100,0,NULL,NULL,NULL,NULL,'',NULL,71139),
(48165001,218029,0,45,317,'0',0,0,0,-1,0,1,-1972.50,-3321.10,57.90,0,300,0,0,100,0,NULL,NULL,NULL,NULL,'',NULL,71139),
(48165002,218029,0,45,317,'0',0,0,0,-1,0,1,-2091.00,-3388.10,59.57,0,300,0,0,100,0,NULL,NULL,NULL,NULL,'',NULL,71139),
(48165003,218029,0,45,317,'0',0,0,0,-1,0,1,-2040.90,-3321.10,58.23,0,300,0,0,100,0,NULL,NULL,NULL,NULL,'',NULL,71139),
(48165004,218029,0,45,317,'0',0,0,0,-1,0,1,-2071.60,-3367.60,60.11,0,300,0,0,100,0,NULL,NULL,NULL,NULL,'',NULL,71139),
(48165005,218029,0,45,317,'0',0,0,0,-1,0,1,-2107.80,-3336.60,58.20,0,300,0,0,100,0,NULL,NULL,NULL,NULL,'',NULL,71139),
(48165006,218029,0,45,317,'0',0,0,0,-1,0,1,-2066.30,-3331.20,58.53,0,300,0,0,100,0,NULL,NULL,NULL,NULL,'',NULL,71139),
(48165007,218029,0,45,317,'0',0,0,0,-1,0,1,-2108.80,-3367.20,60.62,0,300,0,0,100,0,NULL,NULL,NULL,NULL,'',NULL,71139),
(48165008,218029,0,45,317,'0',0,0,0,-1,0,1,-2086.20,-3343.10,58.18,0,300,0,0,100,0,NULL,NULL,NULL,NULL,'',NULL,71139),
(48165009,218029,0,45,317,'0',0,0,0,-1,0,1,-2090.30,-3361.50,58.83,0,300,0,0,100,0,NULL,NULL,NULL,NULL,'',NULL,71139),
(48165010,218032,0,45,317,'0',0,0,0,-1,0,0,-2091.00,-3388.10,59.57,0,300,0,0,100,0,NULL,NULL,NULL,NULL,'',NULL,71139),
(48165011,218032,0,45,317,'0',0,0,0,-1,0,0,-2040.90,-3321.10,58.23,0,300,0,0,100,0,NULL,NULL,NULL,NULL,'',NULL,71139),
(48165012,218032,0,45,317,'0',0,0,0,-1,0,0,-2107.80,-3336.60,58.20,0,300,0,0,100,0,NULL,NULL,NULL,NULL,'',NULL,71139),
(48165013,218032,0,45,317,'0',0,0,0,-1,0,0,-2066.30,-3331.20,58.53,0,300,0,0,100,0,NULL,NULL,NULL,NULL,'',NULL,71139),
(48165014,218032,0,45,317,'0',0,0,0,-1,0,0,-2108.80,-3367.20,60.62,0,300,0,0,100,0,NULL,NULL,NULL,NULL,'',NULL,71139),
(48165015,218032,0,45,317,'0',0,0,0,-1,0,0,-2086.20,-3343.10,58.18,0,300,0,0,100,0,NULL,NULL,NULL,NULL,'',NULL,71139),
(48165016,218032,0,45,317,'0',0,0,0,-1,0,0,-2090.30,-3361.50,58.83,0,300,0,0,100,0,NULL,NULL,NULL,NULL,'',NULL,71139),
(48165017,218032,0,45,317,'0',0,0,0,-1,0,0,-2002.90,-3296.70,53.37,0,300,0,0,100,0,NULL,NULL,NULL,NULL,'',NULL,71139),
(48165018,218032,0,45,317,'0',0,0,0,-1,0,0,-1976.50,-3307.50,56.52,0,300,0,0,100,0,NULL,NULL,NULL,NULL,'',NULL,71139),
(48165019,218032,0,45,317,'0',0,0,0,-1,0,0,-2024.50,-3314.70,54.97,0,300,0,0,100,0,NULL,NULL,NULL,NULL,'',NULL,71139),
(48165020,218032,0,45,317,'0',0,0,0,-1,0,0,-1904.50,-3318.30,51.15,0,300,0,0,100,0,NULL,NULL,NULL,NULL,'',NULL,71139),
(48165021,218032,0,45,317,'0',0,0,0,-1,0,0,-1933.30,-3325.50,58.23,0,300,0,0,100,0,NULL,NULL,NULL,NULL,'',NULL,71139);
INSERT INTO `pool_template` (`entry`,`max_limit`,`description`) VALUES
(48165000,1,'Witherbark Village P03: Witherbark Champion or Goliath'),
(48165001,1,'Witherbark Village P04: Witherbark Champion or Goliath'),
(48165002,1,'Witherbark Village P06: Witherbark Champion or Goliath'),
(48165003,1,'Witherbark Village P07: Witherbark Champion or Goliath'),
(48165004,1,'Witherbark Village P08: Witherbark Champion or Goliath'),
(48165005,1,'Witherbark Village P09: Witherbark Champion or Goliath'),
(48165006,1,'Witherbark Village P10: Witherbark Champion or Goliath');
INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`) VALUES
(0,48165002,48165000,50,'P03 Witherbark Champion'),
(0,48165003,48165001,50,'P04 Witherbark Champion'),
(0,48165005,48165002,50,'P06 Witherbark Champion'),
(0,48165006,48165003,50,'P07 Witherbark Champion'),
(0,48165007,48165004,50,'P08 Witherbark Champion'),
(0,48165008,48165005,50,'P09 Witherbark Champion'),
(0,48165009,48165006,50,'P10 Witherbark Champion'),
(0,48165010,48165000,50,'P03 Witherbark Goliath'),
(0,48165011,48165001,50,'P04 Witherbark Goliath'),
(0,48165012,48165002,50,'P06 Witherbark Goliath'),
(0,48165013,48165003,50,'P07 Witherbark Goliath'),
(0,48165014,48165004,50,'P08 Witherbark Goliath'),
(0,48165015,48165005,50,'P09 Witherbark Goliath'),
(0,48165016,48165006,50,'P10 Witherbark Goliath');
