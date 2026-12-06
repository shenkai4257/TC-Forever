-- WoW Forever: levelling quests kit 8 (Mount Hyjal): Final Death 92591 (Alliance) and 92592 (Horde).
-- The quest: take the Survivor's Torch (274411) to the ruins at Mourning's Rest, burn the lich's Bone Pile, kill the Scourge
-- Reanimator who answers and bring back the Reanimator's Amulet (268573).
-- How it works, all from the 71139 client spell data: the torch casts Torch Toss (1293966), which needs spell focus 2304 within
-- 10 yards, the Bone Pile object 532061. Its missile lands with Torch Toss (land) 1294314, whose second effect sends event 104105.
-- Our world lacked the Bone Pile, the Reanimator and the event, so the torch could never be used.
-- Bone Pile 532061: spell focus object (type 8, focus 2304, radius 10), display 6328 at size 1.5. Placed where live players used
-- the torch (EG Link item_uses: 4974, -1877; Wowhead Forever players put the pile at 27.5 57.7, within 6 yards of it); the
-- height is the ground there, read on dev af178 (.gps, 1324.848).
-- Event 104105: summons the Scourge Reanimator at the pile for 5 minutes (or until it dies).
-- Scourge Reanimator 260148: Data from Efficient Games (https://efficient.games), licensed under CC BY 4.0
-- (https://creativecommons.org/licenses/by/4.0/), creature_details.enUS and creatures 71091: undead caster, level 59, display
-- 16197 at scale 1.25, health modifier 1.2, mana modifier 1.3, creature difficulty 343348, type flags 134217728, quest item
-- 268573, hostile to both factions. Changed: converted to our tables. Level 59-60, Frostbolt 15497, Frost Nova 15532 and
-- Summon Skeleton 8853 from Wowhead Forever; money 68-316 copper as Everlake listed it (2026_11_29_50, no template then).
-- Quest records: EG Link quests.enUS (CC BY 4.0). Changed: picked and converted to our tables.
-- Safe to run again.
DELETE FROM `gameobject_template` WHERE `entry`=532061;
INSERT INTO `gameobject_template` (`entry`,`type`,`displayId`,`name`,`IconName`,`castBarCaption`,`unk1`,`size`,`Data0`,`Data1`,`Data2`,`Data3`,`Data4`,`Data5`,`Data6`,`Data7`,`Data8`,`Data9`,`Data10`,`Data11`,`Data12`,`Data13`,`Data14`,`Data15`,`Data16`,`Data17`,`Data18`,`Data19`,`Data20`,`Data21`,`Data22`,`Data23`,`Data24`,`Data25`,`Data26`,`Data27`,`Data28`,`Data29`,`Data30`,`Data31`,`Data32`,`Data33`,`Data34`,`ContentTuningId`,`RequiredLevel`,`AIName`,`ScriptName`,`StringId`,`VerifiedBuild`) VALUES
(532061,8,6328,'Bone Pile','','','',1.5,2304,10,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,DEFAULT,DEFAULT,DEFAULT,71139);
DELETE FROM `gameobject` WHERE `guid`=48178001;
INSERT INTO `gameobject` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`position_x`,`position_y`,`position_z`,`orientation`,`rotation0`,`rotation1`,`rotation2`,`rotation3`,`spawntimesecs`,`animprogress`,`state`,`ScriptName`,`StringId`,`VerifiedBuild`) VALUES
(48178001,532061,1,616,16868,'0',0,0,0,-1,4974,-1877,1324.848,0,0,0,0,1,120,255,1,'',NULL,71139);
DELETE FROM `event_scripts` WHERE `id`=104105;
INSERT INTO `event_scripts` (`id`,`delay`,`command`,`datalong`,`datalong2`,`dataint`,`x`,`y`,`z`,`o`,`Comment`) VALUES
(104105,0,10,260148,300000,0,4974,-1877,1324.848,3.14159,'Final Death: Torch Toss (land) 1294314 on the Bone Pile summons Scourge Reanimator 260148 for 5 min');
DELETE FROM `creature_template` WHERE `entry`=260148;
INSERT INTO `creature_template` (`entry`,`KillCredit1`,`KillCredit2`,`name`,`femaleName`,`subname`,`TitleAlt`,`IconName`,`RequiredExpansion`,`VignetteID`,`faction`,`npcflag`,`speed_walk`,`speed_run`,`scale`,`Classification`,`dmgschool`,`BaseAttackTime`,`RangeAttackTime`,`BaseVariance`,`RangeVariance`,`unit_class`,`unit_flags`,`unit_flags2`,`unit_flags3`,`family`,`trainer_class`,`type`,`VehicleId`,`AIName`,`MovementType`,`ExperienceModifier`,`RacialLeader`,`movementId`,`WidgetSetID`,`WidgetSetUnitConditionID`,`RegenHealth`,`CreatureImmunitiesId`,`flags_extra`,`ScriptName`,`StringId`,`VerifiedBuild`) VALUES
(260148,0,0,'Scourge Reanimator','',NULL,NULL,NULL,0,0,21,0,1,1.142857,1,0,0,2000,2000,1,1,2,0,2048,0,0,0,6,0,'SmartAI',0,1,0,1693,0,0,1,0,0,'',NULL,71139);
DELETE FROM `creature_template_difficulty` WHERE `Entry`=260148;
INSERT INTO `creature_template_difficulty` (`Entry`,`DifficultyID`,`LevelScalingDeltaMin`,`LevelScalingDeltaMax`,`ContentTuningID`,`HealthScalingExpansion`,`HealthModifier`,`ManaModifier`,`ArmorModifier`,`DamageModifier`,`CreatureDifficultyID`,`TypeFlags`,`TypeFlags2`,`TypeFlags3`,`LootID`,`PickPocketLootID`,`SkinLootID`,`GoldMin`,`GoldMax`,`StaticFlags1`,`StaticFlags2`,`StaticFlags3`,`StaticFlags4`,`StaticFlags5`,`StaticFlags6`,`StaticFlags7`,`StaticFlags8`,`VerifiedBuild`) VALUES
(260148,0,0,0,0,0,1.2,1.3,1,1,343348,134217728,0,0,260148,0,0,68,316,0,0,0,0,0,0,0,0,71139);
DELETE FROM `creature_template_model` WHERE `CreatureID`=260148;
INSERT INTO `creature_template_model` (`CreatureID`,`Idx`,`CreatureDisplayID`,`DisplayScale`,`Probability`,`VerifiedBuild`) VALUES (260148,0,16197,1.25,1,71139);
DELETE FROM `creature_classic_level` WHERE `entry`=260148;
INSERT INTO `creature_classic_level` (`entry`,`level_min`,`level_max`) VALUES (260148,59,60);
DELETE FROM `creature_loot_template` WHERE `Entry`=260148;
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES
(260148,0,268573,100,1,1,0,1,1,'Scourge Reanimator: Reanimator''s Amulet (Final Death 92591/92592)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=260148 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(260148,0,0,0,'',4,0,100,0,0,0,0,0,0,'',11,8853,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Scourge Reanimator - On Aggro - Cast 8853 (Summon Skeleton) on Self'),
(260148,0,1,0,'',0,0,100,0,0,1000,3500,5000,0,'',11,15497,64,0,0,0,0,0,'',2,0,0,0,0,'',0,0,0,0,'Scourge Reanimator - In Combat - Cast 15497 (Frostbolt) on Victim'),
(260148,0,2,0,'',9,0,100,0,0,8,12000,16000,0,'',11,15532,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Scourge Reanimator - Within 0-8 Range - Cast 15532 (Frost Nova) on Self');

-- 92591 Final Death: Alliance: Sefira Everbright gives and takes it (Wowhead Forever); the Survivor's Torch (start item) casts Torch Toss 1293966 at the Bone Pile 532061 (spell focus 2304), and its land spell 1294314 sends event 104105, which summons the Scourge Reanimator 260148 below
DELETE FROM `quest_template` WHERE `ID`=92591;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardDisplaySpell1`,`RewardSpell`,`StartItem`,`Flags`,`AllowableRaces`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`RewardFactionID2`,`RewardFactionValue2`,`RewardFactionOverride2`,`RewardFactionID3`,`RewardFactionValue3`,`RewardFactionOverride3`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (92591,2,616,0,0,5,1.0,0,1.0,0,0,274411,36700160,6130900294268439629,275347,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Final Death','Use the Survivor''s Torch on the Bone Pile, then collect the Reanimator''s Amulet.','We''ve tried to escape the mountain, but our attempts have always been thwarted by the Scourge. A powerful lich reanimates the remains of those we destroy and sends them against us again. So long as that lich endures, we''ll never be safe.\n\nThe lich has a pile of bones from which it rebuilds skeletons. Take this torch and set fire to the bone pile in the ruins. The lich will be sure to respond.\n\nBring me its amulet, so that we may destroy it and be rid of the lich for good.','','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=92591;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES (465179,92591,1,0,0,268573,1,0,1,NULL,71139);
DELETE FROM `quest_template_addon` WHERE `ID`=92591;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`NextQuestID`,`ExclusiveGroup`,`RequiredSkillID`,`RequiredSkillPoints`,`SpecialFlags`) VALUES (92591,0,0,0,0,0,0,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=92591;
DELETE FROM `quest_classic_level` WHERE `ID`=92591;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (92591,59,57,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=92591;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (92591,2,59);
DELETE FROM `creature_queststarter` WHERE `quest`=92591;
DELETE FROM `gameobject_queststarter` WHERE `quest`=92591;
DELETE FROM `creature_questender` WHERE `quest`=92591;
DELETE FROM `gameobject_questender` WHERE `quest`=92591;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (244517,92591,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (244517,92591,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (244517);
UPDATE `quest_template_addon` SET `ProvidedItemCount`=1 WHERE `ID`=92591;

-- 92592 Final Death: Horde: Zet'gan gives and takes it (Wowhead Forever); same torch, Bone Pile and Reanimator as 92591
DELETE FROM `quest_template` WHERE `ID`=92592;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardDisplaySpell1`,`RewardSpell`,`StartItem`,`Flags`,`AllowableRaces`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`RewardFactionID2`,`RewardFactionValue2`,`RewardFactionOverride2`,`RewardFactionID3`,`RewardFactionValue3`,`RewardFactionOverride3`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (92592,2,616,0,0,5,1.0,0,1.0,0,0,274411,36700160,12261800583900083122,275347,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Final Death','Use the Survivor''s Torch on the Bone Pile, then collect the Reanimator''s Amulet.','We''ve tried to get off da mountain, but da Scourge always stop us. A powerful lich reanimates da remains of da ones we destroy and sends dem against us again. Dat lich is da reason we can''t win!\n\nDa lich has a pile of bones dat it uses to rebuild skeletons. Take dis torch, go to da ruins, and burn da bone pile. Da lich be sure to respond.\n\nBring me its amulet, and we destroy it and get rid of it for good!','','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=92592;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES (465180,92592,1,0,1,268573,1,0,1,NULL,71139);
DELETE FROM `quest_template_addon` WHERE `ID`=92592;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`NextQuestID`,`ExclusiveGroup`,`RequiredSkillID`,`RequiredSkillPoints`,`SpecialFlags`) VALUES (92592,0,0,0,0,0,0,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=92592;
DELETE FROM `quest_classic_level` WHERE `ID`=92592;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (92592,59,57,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=92592;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (92592,2,59);
DELETE FROM `creature_queststarter` WHERE `quest`=92592;
DELETE FROM `gameobject_queststarter` WHERE `quest`=92592;
DELETE FROM `creature_questender` WHERE `quest`=92592;
DELETE FROM `gameobject_questender` WHERE `quest`=92592;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (244511,92592,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (244511,92592,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (244511);
UPDATE `quest_template_addon` SET `ProvidedItemCount`=1 WHERE `ID`=92592;
