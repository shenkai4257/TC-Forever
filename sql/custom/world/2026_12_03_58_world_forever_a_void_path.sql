-- A Void Path (98252, Horde, Ashenvale): the follow-up of Never Coming Back (98251) from Va'xug Firefure (267214), missing on
-- the realm (BUGS-ALL row 550, Discord 12-02). Va'xug sends his Eye of Kilrogg with you; lead it out of the ravine to the main
-- Ashenvale road within 4 minutes, then hand the quest in to the Eye.
-- Quest record (text, flags, races, objective 477150 with its live id, XP, reputation, reward spell 1308019, 240 s time limit):
-- EG Link (Efficient Games, CC BY 4.0), live build 71139. Giver and taker: Wowhead WoW Forever and EG Link (the Eye takes it).
-- How it works here:
--   * On accepting, the player casts Summon 1308017 (client spell: summons 271181 at the caster for 240000 ms, the quest's
--     own time), so the Eye is the player's summon and follows them (its SmartAI on being summoned).
--   * The Eye of Kilrogg 271181: name, model 14430 at scale 0.75, health 0.1, type flags, levels 27-29 and movement 1718 from
--     EG Link; friendly (35), quest ender, not attackable. It despawns after the hand-in.
--   * Credit 271182 ("Eye of Kilrogg guided to the road") comes from server-side area triggers along the road: a player who
--     enters one with the quest in the log and their Eye within 30 yards gets the kill credit. Trigger spots: the spots where
--     live players got the credit or handed in (EG Link objective/NPC positions, Wowhead comments 39.2 57.9 and 44.3 56.6,
--     map pins turned into world spots with the client's UiMapAssignment), the northern road between them filled in every
--     35 yards (ESTIMATED: the road may bend between known spots). Cylinders of 25 yards, z 60-200 (ESTIMATED, covers the
--     forest floor here; Va'xug stands at 121, 140 yards from the nearest trigger).
--   * 271182 is a kill-credit entry only (invisible trigger model 11686; name ESTIMATED: live never shows it).
-- No reward text: the data has none.
-- New ids: custom area trigger template/create properties 9825200, spawns 9825200-9825212. No creature guids. Safe to run again.

-- ===== Eye of Kilrogg 271181 and its credit 271182 =====
DELETE FROM `creature_template` WHERE `entry` IN (271181,271182);
INSERT INTO `creature_template` (`entry`,`KillCredit1`,`KillCredit2`,`name`,`femaleName`,`subname`,`TitleAlt`,`IconName`,`RequiredExpansion`,`VignetteID`,`faction`,`npcflag`,`speed_walk`,`speed_run`,`scale`,`Classification`,`dmgschool`,`BaseAttackTime`,`RangeAttackTime`,`BaseVariance`,`RangeVariance`,`unit_class`,`unit_flags`,`unit_flags2`,`unit_flags3`,`family`,`trainer_class`,`type`,`VehicleId`,`AIName`,`MovementType`,`ExperienceModifier`,`RacialLeader`,`movementId`,`WidgetSetID`,`WidgetSetUnitConditionID`,`RegenHealth`,`CreatureImmunitiesId`,`flags_extra`,`ScriptName`,`VerifiedBuild`) VALUES
(271181,0,0,'Eye of Kilrogg',NULL,NULL,NULL,NULL,0,0,35,2,1.0,1.14286,1.0,0,0,2000,2000,1,1,1,770,2048,0,0,0,3,0,'SmartAI',0,1,0,1718,0,0,1,0,0,'',71139),
(271182,0,0,'A Void Path Credit',NULL,NULL,NULL,NULL,0,0,35,0,1.0,1.14286,1.0,0,0,2000,2000,1,1,1,33554432,2048,0,0,0,10,0,'',0,1,0,0,0,0,1,0,128,'',0);
DELETE FROM `creature_template_difficulty` WHERE `Entry` IN (271181,271182);
INSERT INTO `creature_template_difficulty` (`Entry`,`DifficultyID`,`LevelScalingDeltaMin`,`LevelScalingDeltaMax`,`ContentTuningID`,`HealthScalingExpansion`,`HealthModifier`,`ManaModifier`,`ArmorModifier`,`DamageModifier`,`CreatureDifficultyID`,`TypeFlags`,`TypeFlags2`,`TypeFlags3`,`LootID`,`PickPocketLootID`,`SkinLootID`,`GoldMin`,`GoldMax`,`VerifiedBuild`) VALUES
(271181,0,0,0,0,0,0.1,1.0,1,1,354886,134217728,67108864,0,0,0,0,0,0,71139),
(271182,0,0,0,0,0,1.0,1.0,1,1,0,0,0,0,0,0,0,0,0,0);
DELETE FROM `creature_template_model` WHERE `CreatureID` IN (271181,271182);
INSERT INTO `creature_template_model` (`CreatureID`,`Idx`,`CreatureDisplayID`,`DisplayScale`,`Probability`,`VerifiedBuild`) VALUES
(271181,0,14430,0.75,1.0,71139),
(271182,0,11686,1.0,1.0,0);
DELETE FROM `creature_classic_level` WHERE `entry` IN (271181,271182);
INSERT INTO `creature_classic_level` (`entry`,`level_min`,`level_max`) VALUES (271181,27,29),(271182,1,1);

-- ===== the quest =====
-- 98252 A Void Path (level 23, min 18, races 12261800583900083122): 267214 gives it, 271181 takes it
DELETE FROM `quest_template` WHERE `ID`=98252;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardChoiceItemID5`,`RewardChoiceItemQuantity5`,`RewardChoiceItemID6`,`RewardChoiceItemQuantity6`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardItem4`,`RewardAmount4`,`RewardSpell`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES ('98252',2,16169,0,0,3,1.0,0,1.0,0,3145728,0,0,0,12261800583900083122,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1308019,81,1,0,'A Void Path','Show Va''xug''s Eye of Kilrogg the way back to the main Ashenvale road.','Show my Eye of Kilrogg the way out of this ravine and back to the Ashenvale road. Keep it moving and I''ll follow once I see a clear path.\n\nI''ll stay here--one of us should keep our bearings. If you lose the way, I can guide you back through the eye. I will not have us both wandering blind in this malicious forest.\n\nI can hold the channel for four minutes. No longer. Reach the road before the vision breaks, or return to me and we try again.','','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=98252;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES (477150,98252,0,0,0,271182,1,0,1,'Eye of Kilrogg guided to the road',71139);
DELETE FROM `quest_template_addon` WHERE `ID`=98252;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ExclusiveGroup`,`ProvidedItemCount`) VALUES (98252,0,0,98251,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=98252;
DELETE FROM `quest_classic_level` WHERE `ID`=98252;
DELETE FROM `quest_template_classic_level` WHERE `ID`=98252;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (98252,23,18,0);
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (98252,2,23);
DELETE FROM `creature_queststarter` WHERE `quest`=98252;
DELETE FROM `gameobject_queststarter` WHERE `quest`=98252;
DELETE FROM `creature_questender` WHERE `quest`=98252;
DELETE FROM `gameobject_questender` WHERE `quest`=98252;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (267214,98252,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (271181,98252,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (267214,271181);

UPDATE `quest_template` SET `TimeAllowed`=240 WHERE `ID`=98252;

-- ===== Va'xug: on accepting, the player summons the Eye; the Eye follows its summoner and leaves after the hand-in =====
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=267214 AND `ScriptName`='';
DELETE FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid` IN (267214,271181);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(267214,0,0,0,'',19,0,100,0,98252,0,0,0,0,'',85,1308017,2,0,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'Va''xug Firefure - On quest A Void Path accepted - Player casts Summon (Eye of Kilrogg 271181)'),
(271181,0,0,0,'',54,0,100,0,0,0,0,0,0,'',29,3,180,0,0,0,0,0,'',23,0,0,0,0,'',0,0,0,0,'Eye of Kilrogg - On summoned - Follow the summoner'),
(271181,0,1,0,'',20,0,100,0,98252,0,0,0,0,'',41,2000,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Eye of Kilrogg - On A Void Path rewarded - Despawn in 2 s');

-- ===== the road: server-side area triggers that give the credit =====
DELETE FROM `areatrigger_template` WHERE `Id`=9825200 AND `IsCustom`=1;
INSERT INTO `areatrigger_template` (`Id`,`IsCustom`,`Flags`,`ActionSetId`,`ActionSetFlags`,`VerifiedBuild`) VALUES (9825200,1,1,0,0,0);
DELETE FROM `areatrigger_create_properties` WHERE `Id`=9825200 AND `IsCustom`=1;
INSERT INTO `areatrigger_create_properties` (`Id`,`IsCustom`,`AreaTriggerId`,`IsAreatriggerCustom`,`Flags`,`AnimId`,`AnimKitId`,
    `PositionalSoundKitId`,`Speed`,`Shape`,`ShapeData0`,`ShapeData1`,`ShapeData2`,`ShapeData3`,`ShapeData4`,`ShapeData5`,
    `ShapeData6`,`ShapeData7`,`Roll`,`Pitch`,`Yaw`,`ScriptName`,`VerifiedBuild`) VALUES
(9825200,1,9825200,1,0,-1,-1,0,0,4,25,25,140,140,0,0,0,0,0,0,0,'SmartAreaTriggerAI',0);
DELETE FROM `areatrigger` WHERE `SpawnId` BETWEEN 9825200 AND 9825215;
INSERT INTO `areatrigger` (`SpawnId`,`AreaTriggerCreatePropertiesId`,`IsCustom`,`MapId`,`SpawnDifficulties`,`PosX`,`PosY`,`PosZ`,`Orientation`,
    `PhaseUseFlags`,`PhaseId`,`PhaseGroup`,`ScriptName`,`Comment`,`VerifiedBuild`) VALUES
(9825200, 9825200, 1, 1, '0', 2445.5, -504.5, 60, 0, 0, 0, 0, '', 'Ashenvale road - A Void Path 98252: Eye of Kilrogg seen at turn-in (EG)', 0),
(9825201, 9825200, 1, 1, '0', 2446.4, -532.5, 60, 0, 0, 0, 0, '', 'Ashenvale road - A Void Path 98252: between the known points (ESTIMATED)', 0),
(9825202, 9825200, 1, 1, '0', 2447.4, -560.5, 60, 0, 0, 0, 0, '', 'Ashenvale road - A Void Path 98252: player report 39.2 57.9 (Wowhead)', 0),
(9825203, 9825200, 1, 1, '0', 2448.9, -593.9, 60, 0, 0, 0, 0, '', 'Ashenvale road - A Void Path 98252: between the known points (ESTIMATED)', 0),
(9825204, 9825200, 1, 1, '0', 2450.3, -627.3, 60, 0, 0, 0, 0, '', 'Ashenvale road - A Void Path 98252: between the known points (ESTIMATED)', 0),
(9825205, 9825200, 1, 1, '0', 2451.8, -660.7, 60, 0, 0, 0, 0, '', 'Ashenvale road - A Void Path 98252: credit seen (EG)', 0),
(9825206, 9825200, 1, 1, '0', 2459.4, -693.0, 60, 0, 0, 0, 0, '', 'Ashenvale road - A Void Path 98252: between the known points (ESTIMATED)', 0),
(9825207, 9825200, 1, 1, '0', 2467.0, -725.3, 60, 0, 0, 0, 0, '', 'Ashenvale road - A Void Path 98252: between the known points (ESTIMATED)', 0),
(9825208, 9825200, 1, 1, '0', 2474.6, -757.7, 60, 0, 0, 0, 0, '', 'Ashenvale road - A Void Path 98252: between the known points (ESTIMATED)', 0),
(9825209, 9825200, 1, 1, '0', 2482.2, -790.0, 60, 0, 0, 0, 0, '', 'Ashenvale road - A Void Path 98252: between the known points (ESTIMATED)', 0),
(9825210, 9825200, 1, 1, '0', 2489.8, -822.3, 60, 0, 0, 0, 0, '', 'Ashenvale road - A Void Path 98252: between the known points (ESTIMATED)', 0),
(9825211, 9825200, 1, 1, '0', 2497.4, -854.6, 60, 0, 0, 0, 0, '', 'Ashenvale road - A Void Path 98252: player report 44.3 56.6 (Wowhead)', 0),
(9825212, 9825200, 1, 1, '0', 2255.1, -550.0, 60, 0, 0, 0, 0, '', 'Ashenvale road - A Void Path 98252: credit seen (EG)', 0);
DELETE FROM `smart_scripts` WHERE `entryorguid`=9825200 AND `source_type`=12;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(9825200,12,0,0,'',46,0,100,0,0,0,0,0,0,'',33,271182,0,0,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'A Void Path road trigger - On enter - Kill credit 271182 for the player');
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=22 AND `SourceGroup`=1 AND `SourceEntry`=9825200 AND `SourceId`=12;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`ConditionStringValue1`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(22,1,9825200,12,0,9,0,98252,0,0,'',0,0,0,'','A Void Path road trigger - player has A Void Path'),
(22,1,9825200,12,0,29,0,271181,30,0,'',0,0,0,'','A Void Path road trigger - an Eye of Kilrogg within 30 yards');
