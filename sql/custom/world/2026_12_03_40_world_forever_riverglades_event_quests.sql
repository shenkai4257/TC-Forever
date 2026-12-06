-- Riverglades event quests 94861 Helping Hands, 94992 Rescue Roundup and 95642 Abominable Magics (2026_11_11_74 listed them as
-- "needs a script"). Everything is from Karrz's live capture of 2 December 2026 20:08 (ruRU, build 71139; Shaper's sniff thread,
-- sniff-1202-2008-event-quests-scripting.txt); English lines from Wowhead WoW Forever's quotes of each NPC (read 3 December 2026).
--
-- 95642 Abominable Magics: the Crystal Catalyst 269990 casts Channeling 1287557 (client: dummy on units in 10 yd around the caster,
--   TARGET_UNIT_DEST_AREA_ENTRY). Live hits Twilight Ritual Circles 262006, Twilight Ritualists 262169 and Empowered Brutes 261711.
--   A Circle hit gives the caster 3 credits and the Circle vanishes (back in 5-8 min). A Ritualist/Brute hit casts Tapped 1287573
--   on it and gives 1 credit, shared with the caster's group. INFERRED: Tapped (endless aura) is what stops a creature counting twice;
--   live showed three casts that gave nothing, unexplained. The 13 Circle spots are live; the Circle template was an invisible
--   credit marker (2026_11_20_98), now it is the live hovering Circle (display 143045, faction 14). Live pushes the catalyst on accept.
-- 94861 Helping Hands: Hurley 258963 runs his live path (6.8 y/s) to Curly 258935 in the croc water, two waves of two Hungry
--   Crocolisks 258922 at the live points, the quest completes 31 s after the second wave, lines and timing as live. Ender Foreman
--   Turner 256438 (live). INFERRED: the second "stuck" Curly live summons is not made; the standing Curly speaks.
-- 94992 Rescue Roundup: the Lost Horse 259254 walks its live path (2.5 y/s) to the Wheeler homestead; two Coyote Prowler 259263
--   ambushes at the live points (relative to the horse); the quest completes on arrival, Benjy Wheeler 258317 speaks, the horse
--   walks on, fades out and comes back after a minute. Ender Benjy Wheeler (live).
-- Safe to run again.

-- ===== 95642 Abominable Magics =====
UPDATE `quest_template` SET `StartItem`=269990 WHERE `ID`=95642 AND `StartItem`=0;
UPDATE `quest_template_addon` SET `ProvidedItemCount`=1 WHERE `ID`=95642 AND `ProvidedItemCount`=0;
INSERT IGNORE INTO `quest_template_addon` (`ID`,`ProvidedItemCount`) VALUES (95642,1);
-- the Circle: live look (hovering, display 143045, faction 14); it can be hit by the catalyst
UPDATE `creature_template` SET `faction`=14, `unit_flags`=0, `AIName`='SmartAI' WHERE `entry`=262006;
DELETE FROM `creature_template_model` WHERE `CreatureID`=262006;
INSERT INTO `creature_template_model` (`CreatureID`,`Idx`,`CreatureDisplayID`,`DisplayScale`,`Probability`,`VerifiedBuild`) VALUES (262006,0,143045,1,1,0);
INSERT INTO `creature_template_movement` (`CreatureId`,`HoverInitiallyEnabled`) VALUES (262006,1) ON DUPLICATE KEY UPDATE `HoverInitiallyEnabled`=1;
DELETE FROM `creature` WHERE `guid` BETWEEN 48172000 AND 48172012;
DELETE FROM `creature` WHERE `id`=262006;
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`npcflag`,`unit_flags`,`unit_flags2`,`unit_flags3`,`ScriptName`,`StringId`,`VerifiedBuild`) VALUES
(48172000,262006,0,0,0,'0',0,0,0,-1,0,0,-8155.1,-4169.4,-54.4,0,360,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,0),
(48172001,262006,0,0,0,'0',0,0,0,-1,0,0,-8148.4,-4110.9,-39.8,0,360,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,0),
(48172002,262006,0,0,0,'0',0,0,0,-1,0,0,-8137.5,-4088.6,-39.8,0,360,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,0),
(48172003,262006,0,0,0,'0',0,0,0,-1,0,0,-8131.1,-4204.7,-50.5,0,360,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,0),
(48172004,262006,0,0,0,'0',0,0,0,-1,0,0,-8097.5,-4112.6,-39.0,0,360,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,0),
(48172005,262006,0,0,0,'0',0,0,0,-1,0,0,-8094.5,-4073.6,-36.4,0,360,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,0),
(48172006,262006,0,0,0,'0',0,0,0,-1,0,0,-8081.6,-4228.1,-18.0,0,360,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,0),
(48172007,262006,0,0,0,'0',0,0,0,-1,0,0,-8080.4,-4171.7,-25.0,0,360,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,0),
(48172008,262006,0,0,0,'0',0,0,0,-1,0,0,-8072.3,-4250.9,-20.2,0,360,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,0),
(48172009,262006,0,0,0,'0',0,0,0,-1,0,0,-8061.3,-4327.2,-36.5,0,360,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,0),
(48172010,262006,0,0,0,'0',0,0,0,-1,0,0,-8057.4,-4181.1,-47.8,0,360,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,0),
(48172011,262006,0,0,0,'0',0,0,0,-1,0,0,-8012.3,-4206.3,-46.1,0,360,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,0),
(48172012,262006,0,0,0,'0',0,0,0,-1,0,0,-7978.3,-4276.8,-6.6,0,360,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,0);
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry` IN (261711,262169) AND `AIName`='' AND `ScriptName`='';
DELETE FROM `smart_scripts` WHERE `entryorguid` IN (262006,261711,262169) AND `source_type`=0 AND `id` BETWEEN 90 AND 99;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,
    `event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,
    `action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,
    `target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(262006,0,90,91,'',8,0,100,0,1287557,0,0,0,0,'',33,262006,0,0,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'Twilight Ritual Circle - Hit by Channeling (catalyst) - Credit 1 of 3 to the caster'),
(262006,0,91,92,'',61,0,100,0,0,0,0,0,0,'',33,262006,0,0,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'Twilight Ritual Circle - Linked - Credit 2 of 3 to the caster'),
(262006,0,92,93,'',61,0,100,0,0,0,0,0,0,'',33,262006,0,0,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'Twilight Ritual Circle - Linked - Credit 3 of 3 to the caster'),
(262006,0,93,0,'',61,0,100,0,0,0,0,0,0,'',41,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Twilight Ritual Circle - Linked - Vanish (back after its respawn time)'),
(262169,0,90,91,'',8,0,100,0,1287557,0,0,0,0,'',11,1287573,2,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Twilight Ritualist - Hit by Channeling (catalyst), not tapped yet - Cast Tapped on self'),
(262169,0,91,0,'',61,0,100,0,0,0,0,0,0,'',33,262006,0,0,0,0,0,0,'',16,0,0,0,0,'',0,0,0,0,'Twilight Ritualist - Linked - Credit 262006 to the caster and his group'),
(261711,0,90,91,'',8,0,100,0,1287557,0,0,0,0,'',11,1287573,2,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Empowered Brute - Hit by Channeling (catalyst), not tapped yet - Cast Tapped on self'),
(261711,0,91,0,'',61,0,100,0,0,0,0,0,0,'',33,262006,0,0,0,0,0,0,'',16,0,0,0,0,'',0,0,0,0,'Empowered Brute - Linked - Credit 262006 to the caster and his group');
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=22 AND `SourceGroup`=91 AND `SourceEntry` IN (261711,262169) AND `SourceId`=0;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`ConditionStringValue1`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(22,91,262169,0,0,1,1,1287573,0,0,'',1,0,0,'','Twilight Ritualist - catalyst counts only while not Tapped'),
(22,91,261711,0,0,1,1,1287573,0,0,'',1,0,0,'','Empowered Brute - catalyst counts only while not Tapped');
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=13 AND `SourceEntry`=1287557;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`ConditionStringValue1`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(13,1,1287557,0,0,31,0,3,262006,0,'',0,0,0,'','Channeling (catalyst) hits Twilight Ritual Circle'),
(13,1,1287557,0,1,31,0,3,262169,0,'',0,0,0,'','Channeling (catalyst) hits Twilight Ritualist'),
(13,1,1287557,0,2,31,0,3,261711,0,'',0,0,0,'','Channeling (catalyst) hits Empowered Brute');

-- ===== 94861 Helping Hands =====
DELETE FROM `creature_queststarter` WHERE `quest`=94861;
DELETE FROM `creature_questender` WHERE `quest`=94861;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (258963,94861,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (256438,94861,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (258963,256438,259254,258317);
-- both are completed by the event (live: QUEST_UPDATE_COMPLETE with no objective), not on accept
UPDATE `quest_template` SET `Flags`=`Flags`|2 WHERE `ID` IN (94861,94992);
DELETE FROM `creature_text` WHERE `CreatureID`=258963;
INSERT INTO `creature_text` (`CreatureID`,`GroupID`,`ID`,`Text`,`Type`,`Language`,`Probability`,`Emote`,`Duration`,`Sound`,`SoundPlayType`,`BroadcastTextId`,`TextRange`,`comment`) VALUES
(258963,0,0,'Let''s go, before the crocs get him.',12,7,100,0,0,0,0,0,0,'Hurley - 94861 accepted'),
(258963,1,0,'Curly, you''ve really outdone yourself this time.',12,7,100,0,0,0,0,0,0,'Hurley - 94861 at Curly'),
(258963,2,0,'Stay still, I''m going to cut you out. Hopefully, you''ll still have your feet.',12,7,100,0,0,0,0,0,0,'Hurley - 94861 cutting'),
(258963,3,0,'There, see if you can get out now.',12,7,100,0,0,0,0,0,0,'Hurley - 94861 done'),
(258963,4,0,'He''ll need a while to recover. Go back to the lumber camp and tell Foreman Turner the situation here''s been handled. I''ll stay with Curly in the meantime.',12,7,100,0,0,0,0,0,0,'Hurley - 94861 send to Turner');
DELETE FROM `creature_text` WHERE `CreatureID`=258935 AND `GroupID` BETWEEN 2 AND 5;
INSERT INTO `creature_text` (`CreatureID`,`GroupID`,`ID`,`Text`,`Type`,`Language`,`Probability`,`Emote`,`Duration`,`Sound`,`SoundPlayType`,`BroadcastTextId`,`TextRange`,`comment`) VALUES
(258935,2,0,'Ugh... brother... help!',12,7,100,0,0,0,0,0,0,'Curly - 94861 Hurley arrives'),
(258935,3,0,'Look out! Crocs!',12,7,100,0,0,0,0,0,0,'Curly - 94861 first crocs'),
(258935,4,0,'More coming!',12,7,100,0,0,0,0,0,0,'Curly - 94861 second crocs'),
(258935,5,0,'Uhf! Thought I was a goner for sure.',12,7,100,0,0,0,0,0,0,'Curly - 94861 free');
DELETE FROM `waypoint_path` WHERE `PathId`=25896300;
DELETE FROM `waypoint_path_node` WHERE `PathId`=25896300;
INSERT INTO `waypoint_path` (`PathId`,`MoveType`,`Flags`,`Velocity`,`Comment`) VALUES
(25896300,1,0,6.8,'Hurley - 94861 Helping Hands, run to Curly (live 2 Dec 2026)');
INSERT INTO `waypoint_path_node` (`PathId`,`NodeId`,`PositionX`,`PositionY`,`PositionZ`,`Orientation`,`Delay`) VALUES
(25896300,1,-8576.05,-3895.88,11.02,NULL,0),
(25896300,2,-8599.38,-3898.47,13.71,NULL,0),
(25896300,3,-8657.75,-3939.53,14.33,NULL,0),
(25896300,4,-8690.12,-3967.29,12.50,NULL,0),
(25896300,5,-8715.30,-3997.87,12.35,NULL,0),
(25896300,6,-8732.00,-4033.95,12.30,NULL,0),
(25896300,7,-8753.38,-4077.52,13.54,NULL,0),
(25896300,8,-8759.25,-4112.26,13.20,NULL,0),
(25896300,9,-8762.71,-4128.79,13.93,NULL,0),
(25896300,10,-8763.54,-4129.16,14.21,NULL,0);
-- Hurley on his live spot (our 11-05 spawn was 11 yd off)
UPDATE `creature` SET `position_x`=-8550.91, `position_y`=-3899.72, `position_z`=13.30, `orientation`=2.0226 WHERE `id`=258963;
-- Curly in the croc water as live (our 11-05 spawn was 16 yd off)
UPDATE `creature` SET `position_x`=-8764.53, `position_y`=-4128.50, `position_z`=14.56, `orientation`=4.0045 WHERE `id`=258935;
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=258963 AND `ScriptName`='';
DELETE FROM `smart_scripts` WHERE `entryorguid`=258963 AND `source_type`=0;
DELETE FROM `smart_scripts` WHERE `entryorguid`=25896300 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,
    `event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,
    `action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,
    `target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(258963,0,0,1,'',19,0,100,0,94861,0,0,0,0,'',80,25896300,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Hurley - On 94861 accepted - Run the rescue'),
(258963,0,1,0,'',61,0,100,0,0,0,0,0,0,'',2,10,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Hurley - Linked - Faction 10 while he leads (live)');
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,
    `event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,
    `action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,
    `target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(25896300,9,0,0,'',0,0,100,0,2000,2000,0,0,0,'',1,0,0,0,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'Hurley 94861 - Talk 0 to the player'),
(25896300,9,1,0,'',0,0,100,0,0,0,0,0,0,'',81,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Hurley 94861 - No quest marker while busy'),
(25896300,9,2,0,'',0,0,100,0,0,0,0,0,0,'',53,1,25896300,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Hurley 94861 - Run to Curly'),
(25896300,9,3,0,'',0,0,100,0,58000,58000,0,0,0,'',1,1,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Hurley 94861 - Talk 1'),
(25896300,9,4,0,'',0,0,100,0,7400,7400,0,0,0,'',1,2,0,0,0,0,0,0,'',19,258935,20,0,0,'',0,0,0,0,'Hurley 94861 - Curly talks 2'),
(25896300,9,5,0,'',0,0,100,0,3700,3700,0,0,0,'',1,2,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Hurley 94861 - Talk 2'),
(25896300,9,6,0,'',0,0,100,0,12000,12000,0,0,0,'',12,258922,1,120000,0,4,0,0,'',8,0,0,0,0,'',-8725.99,-4137.67,10.62,3.044,'Hurley 94861 - First crocs (1 of 2), attack the player'),
(25896300,9,7,0,'',0,0,100,0,0,0,0,0,0,'',12,258922,1,120000,0,4,0,0,'',8,0,0,0,0,'',-8726.67,-4143.91,10.64,3.044,'Hurley 94861 - First crocs (2 of 2)'),
(25896300,9,8,0,'',0,0,100,0,0,0,0,0,0,'',1,3,0,0,0,0,0,0,'',19,258935,20,0,0,'',0,0,0,0,'Hurley 94861 - Curly talks 3'),
(25896300,9,9,0,'',0,0,100,0,32800,32800,0,0,0,'',12,258922,1,120000,0,4,0,0,'',8,0,0,0,0,'',-8725.99,-4137.67,10.62,3.044,'Hurley 94861 - Second crocs (1 of 2)'),
(25896300,9,10,0,'',0,0,100,0,0,0,0,0,0,'',12,258922,1,120000,0,4,0,0,'',8,0,0,0,0,'',-8726.67,-4143.91,10.64,3.044,'Hurley 94861 - Second crocs (2 of 2)'),
(25896300,9,11,0,'',0,0,100,0,0,0,0,0,0,'',1,4,0,0,0,0,0,0,'',19,258935,20,0,0,'',0,0,0,0,'Hurley 94861 - Curly talks 4'),
(25896300,9,12,0,'',0,0,100,0,31500,31500,0,0,0,'',152,94861,0,0,0,0,0,0,'',16,0,0,0,0,'',0,0,0,0,'Hurley 94861 - Quest 94861 done for the player and his group'),
(25896300,9,13,0,'',0,0,100,0,0,0,0,0,0,'',1,3,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Hurley 94861 - Talk 3'),
(25896300,9,14,0,'',0,0,100,0,9800,9800,0,0,0,'',1,5,0,0,0,0,0,0,'',19,258935,20,0,0,'',0,0,0,0,'Hurley 94861 - Curly talks 5'),
(25896300,9,15,0,'',0,0,100,0,6000,6000,0,0,0,'',1,4,0,0,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'Hurley 94861 - Talk 4 to the player'),
(25896300,9,16,0,'',0,0,100,0,10800,10800,0,0,0,'',41,0,40,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Hurley 94861 - Gone, back home after 40 s');

-- ===== 94992 Rescue Roundup =====
DELETE FROM `creature_queststarter` WHERE `quest`=94992;
DELETE FROM `creature_questender` WHERE `quest`=94992;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (259254,94992,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (258317,94992,0);
-- the horse on its live spot (our 11-05 spawn was 14 yd off), shuffling about 2 yd as live, back a minute after it fades
UPDATE `creature` SET `position_x`=-8611.85, `position_y`=-4495.29, `position_z`=14.58, `orientation`=0.559, `spawntimesecs`=60,
    `wander_distance`=2, `MovementType`=1 WHERE `id`=259254;
DELETE FROM `creature_text` WHERE `CreatureID`=258317 AND `GroupID` IN (0,1);
INSERT INTO `creature_text` (`CreatureID`,`GroupID`,`ID`,`Text`,`Type`,`Language`,`Probability`,`Emote`,`Duration`,`Sound`,`SoundPlayType`,`BroadcastTextId`,`TextRange`,`comment`) VALUES
(258317,0,0,'Biscuit!? Well I''ll be!',12,7,100,5,0,0,0,0,0,'Benjy Wheeler - 94992 horse home'),
(258317,1,0,'I thought you''d be coyote food for sure!',12,7,100,153,0,0,0,0,0,'Benjy Wheeler - 94992 horse home 2');
DELETE FROM `waypoint_path` WHERE `PathId`=25925400;
DELETE FROM `waypoint_path_node` WHERE `PathId`=25925400;
INSERT INTO `waypoint_path` (`PathId`,`MoveType`,`Flags`,`Velocity`,`Comment`) VALUES
(25925400,0,0,2.5,'Lost Horse - 94992 Rescue Roundup, home to the Wheelers (live 2 Dec 2026)');
INSERT INTO `waypoint_path_node` (`PathId`,`NodeId`,`PositionX`,`PositionY`,`PositionZ`,`Orientation`,`Delay`) VALUES
(25925400,1,-8622.96,-4518.60,13.11,NULL,0),
(25925400,2,-8634.82,-4524.57,13.11,NULL,0),
(25925400,3,-8642.73,-4526.00,13.15,NULL,0),
(25925400,4,-8660.56,-4529.23,12.97,NULL,0),
(25925400,5,-8676.95,-4532.99,12.57,NULL,0),
(25925400,6,-8696.38,-4538.84,13.14,NULL,0),
(25925400,7,-8723.02,-4544.51,13.14,NULL,0),
(25925400,8,-8739.84,-4560.97,13.61,NULL,0),
(25925400,9,-8765.69,-4591.88,19.91,NULL,0),
(25925400,10,-8778.30,-4606.57,22.05,NULL,0),
(25925400,11,-8815.90,-4626.38,26.22,NULL,0),
(25925400,12,-8826.11,-4622.21,26.10,NULL,0),
(25925400,13,-8839.26,-4607.49,26.54,NULL,0),
(25925400,14,-8831.34,-4584.48,26.66,NULL,0),
(25925400,15,-8825.50,-4578.82,27.21,NULL,0),
(25925400,16,-8824.43,-4566.66,27.80,NULL,0),
(25925400,17,-8824.87,-4564.98,27.83,NULL,3000),
(25925400,18,-8831.05,-4556.34,27.25,NULL,0),
(25925400,19,-8834.70,-4550.85,27.44,NULL,0),
(25925400,20,-8840.45,-4542.30,26.70,NULL,0);
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=259254 AND `ScriptName`='';
DELETE FROM `smart_scripts` WHERE `entryorguid`=259254 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,
    `event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,
    `action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,
    `target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(259254,0,0,1,'',19,0,100,0,94992,0,0,0,0,'',64,1,0,0,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'Lost Horse - On 94992 accepted - Remember the player'),
(259254,0,1,2,'',61,0,100,0,0,0,0,0,0,'',81,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Lost Horse - Linked - No quest marker while walking'),
(259254,0,2,3,'',61,0,100,0,0,0,0,0,0,'',2,113,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Lost Horse - Linked - Escort faction (live 113)'),
(259254,0,3,4,'',61,0,100,0,0,0,0,0,0,'',8,1,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Lost Horse - Linked - Defensive, it fights back'),
(259254,0,4,0,'',61,0,100,0,0,0,0,0,0,'',53,0,25925400,0,94992,0,0,5000,'',7,0,0,0,0,'',0,0,0,0,'Lost Horse - Linked - Escort the player home (quest fails if the horse dies or he leaves), fade on the last leg'),
(259254,0,5,6,'',40,0,100,0,2,25925400,0,0,0,'',12,259263,1,120000,0,4,0,0,'',1,0,0,0,0,'',10.44,-22.72,1.41,0,'Lost Horse - Ambush 1 - Coyote 1 attacks the horse'),
(259254,0,6,0,'',61,0,100,0,0,0,0,0,0,'',12,259263,1,120000,0,4,0,0,'',1,0,0,0,0,'',-4.06,-30.86,0.53,0,'Lost Horse - Ambush 1 - Coyote 2'),
(259254,0,7,8,'',40,0,100,0,8,25925400,0,0,0,'',12,259263,1,120000,0,4,0,0,'',1,0,0,0,0,'',-0.24,18.49,-0.43,0,'Lost Horse - Ambush 2 - Coyote 3'),
(259254,0,8,0,'',61,0,100,0,0,0,0,0,0,'',12,259263,1,120000,0,4,0,0,'',1,0,0,0,0,'',-16.58,13.68,5.89,0,'Lost Horse - Ambush 2 - Coyote 4'),
(259254,0,9,10,'',40,0,100,0,17,25925400,0,0,0,'',152,94992,0,0,0,0,0,0,'',12,1,0,0,0,'',0,0,0,0,'Lost Horse - At the Wheelers - Quest 94992 done for the player'),
(259254,0,10,11,'',61,0,100,0,0,0,0,0,0,'',5,1,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Lost Horse - Linked - Emote'),
(259254,0,11,0,'',61,0,100,0,0,0,0,0,0,'',1,0,0,0,0,0,0,0,'',19,258317,40,0,0,'',0,0,0,0,'Lost Horse - Linked - Benjy Wheeler talks 0'),
(259254,0,12,0,'',58,0,100,0,0,25925400,0,0,0,'',41,0,60,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Lost Horse - Path done - Gone, back at its spot after 60 s');
