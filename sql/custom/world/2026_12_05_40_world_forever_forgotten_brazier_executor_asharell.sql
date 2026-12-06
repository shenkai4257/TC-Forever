-- Burning Steppes (WoW Forever): the Forgotten Brazier 670359, used on Three Kings of Flame 8961, brings Executor Asharell
-- 270451, who drops the Ash of Asharell 279415. Our world had neither the brazier nor Asharell (no creature_template at all;
-- only the Everlake health/mana helper rows named him).
-- Live (Karrz's capture of 4 Dec 2026 16:19, build 71139): the brazier is a goober (type 10, display 3411, size 2) that only a
-- player on quest 8961 can use (Data1 8961); using it sends event 105533 (Data2), closes after 3 s (Data3 3000), and about 5 s
-- later Executor Asharell appears on top of it (-8379.35 -2390.70 197.22, facing 5.585). So he is summoned, not a standing spawn.
-- Brazier spot from the same capture: -8379.89 -2390.33 195.45 (its rotation was not read: it is round, facing 0).
-- Asharell's template, from the same capture's creature query and create block: display 12231 at scale 1, humanoid (7), elite,
-- paladin (unit class 2), health x20, mana x5, movement 1704, creature difficulty 354139, type flags 0x08000008, faction 14
-- (hostile to both factions), level 62. Level 62 elite also in QuestieDB's Forever data (GPL-3.0); health x20 / mana x5 also
-- in Everlake's live multipliers (GPL-3.0, with thanks). creature_model_info 12231 already exists. Armor and damage multipliers
-- are not in any source: 1, as for our other Forever NPCs. Loot: NorgannonDB and QuestieDB name the Ash of Asharell as his
-- drop but no source gives a chance or a quest that asks for it, so no loot row here.
-- How long he stays when nobody fights him is not in the capture: 5 minutes, INFERRED. A second use while he is up does
-- nothing (condition: no living Asharell within 60 yd).
-- Gameobject guid 48173850 (data farm block). Safe to run again.
DELETE FROM `creature_template` WHERE `entry`=270451;
INSERT INTO `creature_template` (`entry`,`KillCredit1`,`KillCredit2`,`name`,`femaleName`,`subname`,`TitleAlt`,`IconName`,`RequiredExpansion`,`VignetteID`,`faction`,`npcflag`,`speed_walk`,`speed_run`,`scale`,`Classification`,`dmgschool`,`BaseAttackTime`,`RangeAttackTime`,`BaseVariance`,`RangeVariance`,`unit_class`,`unit_flags`,`unit_flags2`,`unit_flags3`,`family`,`trainer_class`,`type`,`VehicleId`,`AIName`,`MovementType`,`ExperienceModifier`,`RacialLeader`,`movementId`,`WidgetSetID`,`WidgetSetUnitConditionID`,`RegenHealth`,`CreatureImmunitiesId`,`flags_extra`,`ScriptName`,`StringId`,`VerifiedBuild`) VALUES
(270451,0,0,'Executor Asharell',NULL,NULL,NULL,NULL,0,0,14,0,1,1.14286,1,1,0,2000,2000,1,1,2,0,2048,0,0,0,7,0,'',0,1,0,1704,0,0,1,0,0,'',NULL,71139);
DELETE FROM `creature_template_difficulty` WHERE `Entry`=270451;
INSERT INTO `creature_template_difficulty` (`Entry`,`DifficultyID`,`LevelScalingDeltaMin`,`LevelScalingDeltaMax`,`ContentTuningID`,`HealthScalingExpansion`,`HealthModifier`,`ManaModifier`,`ArmorModifier`,`DamageModifier`,`CreatureDifficultyID`,`TypeFlags`,`TypeFlags2`,`TypeFlags3`,`LootID`,`PickPocketLootID`,`SkinLootID`,`GoldMin`,`GoldMax`,`StaticFlags1`,`StaticFlags2`,`StaticFlags3`,`StaticFlags4`,`StaticFlags5`,`StaticFlags6`,`StaticFlags7`,`StaticFlags8`,`VerifiedBuild`) VALUES
(270451,0,0,0,0,0,20,5,1,1,354139,134217736,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,71139);
DELETE FROM `creature_template_model` WHERE `CreatureID`=270451;
INSERT INTO `creature_template_model` (`CreatureID`,`Idx`,`CreatureDisplayID`,`DisplayScale`,`Probability`,`VerifiedBuild`) VALUES
(270451,0,12231,1,1,71139);
DELETE FROM `creature_classic_level` WHERE `entry`=270451;
INSERT INTO `creature_classic_level` (`entry`,`level_min`,`level_max`) VALUES (270451,62,62);
DELETE FROM `gameobject_template` WHERE `entry`=670359;
INSERT INTO `gameobject_template` (`entry`,`type`,`displayId`,`name`,`IconName`,`castBarCaption`,`unk1`,`size`,`Data0`,`Data1`,`Data2`,`Data3`,`Data4`,`Data5`,`Data6`,`Data7`,`Data8`,`Data9`,`Data10`,`Data11`,`Data12`,`Data13`,`Data14`,`Data15`,`Data16`,`Data17`,`Data18`,`Data19`,`Data20`,`Data21`,`Data22`,`Data23`,`Data24`,`Data25`,`Data26`,`Data27`,`Data28`,`Data29`,`Data30`,`Data31`,`Data32`,`Data33`,`Data34`,`ContentTuningId`,`RequiredLevel`,`AIName`,`ScriptName`,`StringId`,`VerifiedBuild`) VALUES
(670359,10,3411,'Forgotten Brazier','','','',2,0,8961,105533,3000,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,0,0,'SmartGameObjectAI','',NULL,71139);
DELETE FROM `gameobject` WHERE `guid`=48173850;
INSERT INTO `gameobject` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`position_x`,`position_y`,`position_z`,`orientation`,`rotation0`,`rotation1`,`rotation2`,`rotation3`,`spawntimesecs`,`animprogress`,`state`,`ScriptName`,`StringId`,`VerifiedBuild`) VALUES
(48173850,670359,0,0,0,'0',0,0,0,-1,-8379.89,-2390.33,195.45,0,0,0,0,1,120,255,1,'',NULL,71139);
DELETE FROM `smart_scripts` WHERE `entryorguid`=670359 AND `source_type`=1;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(670359,1,0,0,'',71,0,100,0,105533,0,0,0,0,'',12,270451,1,300000,0,0,0,0,'',8,0,0,0,0,'',-8379.35,-2390.7,197.22,5.585,'Forgotten Brazier - event 105533 (used on quest 8961) - summon Executor Asharell on the brazier (live 4 Dec capture)');
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=22 AND `SourceGroup`=1 AND `SourceEntry`=670359 AND `SourceId`=1;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`ConditionStringValue1`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(22,1,670359,1,0,29,1,270451,60,0,'',1,0,0,'','Forgotten Brazier: not while Executor Asharell is already up');
