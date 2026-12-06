-- Mount Hyjal, from a live capture made on 3 December 2026 17:28-18:08 UTC (client 1.60.1.71139, enUS). Karrz handed in The Dying God
-- at the Curious Crow and did Felflick's quests at the Ashen Reign camp.
--  * The Dying God 96321 (2026_12_02_26): live's hand-in texts. The Crow's "What have you brought me, dirtwalker?" and her reward
--    text, which 2026_12_02_26 did not have (it said so). This capture also confirms the Crow as the turn-in.
--  * A Fitting End 96435, which our world did not have at all. Felflick 263757 offers it (live's quest list showed it after The
--    Heads of the Hydra 95378), and it is handed in at the Bone Pile 652449 (gameobject 920013017, already spawned). The quest record,
--    texts, emotes and map points are as live sends them. Accepting it gives the Warlock Bones 273296 (start item). The client's
--    data for that item casts 1292052 (dummy aura on a nearby creature of one kind). On live the cast hit the Awakened Fel Ash
--    Slime 264302 at the bone pile, and the server gave quest credit 266513 at once. Here:
--      - conditions 13 so that 1292052 only targets 264302 (our spawn 48171430 is at the bone pile, from 2026_12_02_25);
--      - SmartAI on 264302: on spell hit 1292052, quest credit 266513 to the caster. Added only if 264302 has no script yet.
--      - creature_template 266513 as an invisible credit trigger. INFERRED: name and model. Live never sent 266513 itself, only the
--        objective "Warlock Bones Thrown on Slime Altar" with that id. Model 52318 is the same as our other Hyjal credit triggers.
--    The quest that follows, Amalgamated Marrow 96255, is offered by the Bone Pile and is already in our world.
--  * NOT in this kit: 96322 (Felflick's last quest, "Decide What to do with Felflick"). The parser could not read its record,
--    because it has conditional texts, so its title is unknown here.
--  * Factions to live for 31 Hyjal and Winterspring creature kinds (list at the end), e.g. Hyacinth and Fraxinus on 635, Felflick on
--    35, the Ashen Reign warlocks on 3619, Deadwood furbolgs on 3579.
-- Safe to run again.
DELETE FROM `quest_offer_reward` WHERE `ID` IN (96321,96435);
INSERT INTO `quest_offer_reward` (`ID`,`Emote1`,`Emote2`,`Emote3`,`Emote4`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`EmoteDelay4`,`RewardText`,`VerifiedBuild`) VALUES
(96321,1,0,0,0,1000,0,0,0,'<The crow hops back as you reveal the staff you found and show it to her.> \n \nBy the wilds, what is that! Where did you find such a thing? It feels all kinds of wrong. \n\n<The crow fall silent as you recount your tale.> \n\nWait, an owl? Velician? It couldn''t be. She is demigod. She cannot just die. It takes tremendous power to even hurt a Wild God.\n\nThere is more to this tale. Dirtwalker, this is grave indeed. Thankfully I know just the oldstone to help.',71139),
(96435,1,0,0,0,0,0,0,0,'<There is something deeply unsettling about this bone pile. Perhaps caution would be wise?>',71139);
DELETE FROM `quest_request_items` WHERE `ID` IN (96321,96435);
INSERT INTO `quest_request_items` (`ID`,`EmoteOnComplete`,`EmoteOnIncomplete`,`CompletionText`,`VerifiedBuild`) VALUES
(96321,1,0,'What have you brought me, dirtwalker?',71139),
(96435,0,1,'<This appears to be the bone pile Felflick had mentioned. There certainly seems to be plenty of slime.>',71139);
DELETE FROM `quest_template` WHERE `ID`=96435;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`ItemDrop1`,`ItemDropQuantity1`,`AllowableRaces`,`RewardFactionCapIn1`,`RewardFactionCapIn2`,`RewardFactionCapIn3`,`RewardFactionCapIn4`,`RewardFactionCapIn5`,`AcceptedSoundKitID`,`CompleteSoundKitID`,`Expansion`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES
(96435,2,616,0,96255,1,1,0,1,273296,34603008,0,0,273296,1,18446744073709551615,7,7,7,7,7,890,878,-2,'A Fitting End','Throw the warlock bones onto the bone pile near the slime pools.','<Felflick cackles gleefully as he regards the bloody bones of the Ashen Reign leaders.>\n\nOh this is just perfect!\n\n<Felflick hops back and forth in his cage, snickering all the while.>\n\nNow it is time to give those warlocks the fate they deserve. There is a massive bone pile to the west of here if you follow the road. Trust me, it''s impossible to miss. That''s where all their ''failed'' experiments go.\n\nThat is where I wish to dump these fools'' remains. Let the whole world know what failures they are!','','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=96435;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`ConditionalAmount`,`Flags`,`Flags2`,`ProgressBarWeight`,`ParentObjectiveID`,`Visible`,`Description`,`VerifiedBuild`) VALUES
(474262,96435,0,0,0,266513,1,0,32,0,0,0,1,'Warlock Bones Thrown on Slime Altar',71139);
DELETE FROM `quest_classic_level` WHERE `ID`=96435;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (96435,58,54,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=96435;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (96435,2,58);
DELETE FROM `quest_details` WHERE `ID`=96435;
INSERT INTO `quest_details` (`ID`,`Emote1`,`Emote2`,`Emote3`,`Emote4`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`EmoteDelay4`,`VerifiedBuild`) VALUES
(96435,1,0,0,0,0,0,0,0,71139);
DELETE FROM `quest_poi` WHERE `QuestID`=96435;
INSERT INTO `quest_poi` (`QuestID`,`BlobIndex`,`Idx1`,`ObjectiveIndex`,`QuestObjectiveID`,`QuestObjectID`,`MapID`,`UiMapID`,`Priority`,`Flags`,`WorldEffectID`,`PlayerConditionID`,`NavigationPlayerConditionID`,`SpawnTrackingID`,`AlwaysAllowMergingBlobs`,`VerifiedBuild`) VALUES
(96435,0,0,-1,0,0,1,2482,0,0,0,0,0,3255649,0,71139),
(96435,0,1,0,474262,266513,1,2482,0,2,0,0,0,0,0,71139),
(96435,0,2,32,0,0,1,2482,0,0,0,0,0,3245818,0,71139);
DELETE FROM `quest_poi_points` WHERE `QuestID`=96435;
INSERT INTO `quest_poi_points` (`QuestID`,`Idx1`,`Idx2`,`X`,`Y`,`Z`,`VerifiedBuild`) VALUES
(96435,0,0,4447,-2341,0,71139),
(96435,1,0,4448,-2356,0,71139),(96435,1,1,4455,-2351,0,71139),(96435,1,2,4458,-2343,0,71139),(96435,1,3,4459,-2337,0,71139),
(96435,1,4,4456,-2333,0,71139),(96435,1,5,4451,-2328,0,71139),(96435,1,6,4442,-2329,0,71139),(96435,1,7,4439,-2332,0,71139),
(96435,1,8,4436,-2338,0,71139),(96435,1,9,4436,-2346,0,71139),(96435,1,10,4436,-2350,0,71139),(96435,1,11,4442,-2355,0,71139),
(96435,2,0,4519,-2634,0,71139);
DELETE FROM `creature_queststarter` WHERE `quest`=96435;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (263757,96435,71139);
DELETE FROM `gameobject_questender` WHERE `quest`=96435;
INSERT INTO `gameobject_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (652449,96435,71139);
DELETE FROM `creature_template` WHERE `entry`=266513;
INSERT INTO `creature_template` (`entry`,`KillCredit1`,`KillCredit2`,`name`,`femaleName`,`subname`,`TitleAlt`,`IconName`,`RequiredExpansion`,`VignetteID`,`faction`,`npcflag`,`speed_walk`,`speed_run`,`scale`,`Classification`,`dmgschool`,`BaseAttackTime`,`RangeAttackTime`,`BaseVariance`,`RangeVariance`,`unit_class`,`unit_flags`,`unit_flags2`,`unit_flags3`,`family`,`trainer_class`,`type`,`VehicleId`,`AIName`,`MovementType`,`ExperienceModifier`,`RacialLeader`,`movementId`,`WidgetSetID`,`WidgetSetUnitConditionID`,`RegenHealth`,`CreatureImmunitiesId`,`flags_extra`,`ScriptName`,`StringId`,`VerifiedBuild`) VALUES
(266513,0,0,'[DNT] Kill Credit: Warlock Bones Thrown on Slime Altar','',NULL,NULL,NULL,0,0,35,0,1,1.142857,1,0,0,2000,2000,1,1,1,0,2048,0,0,0,10,0,'',0,1,0,0,0,0,1,0,128,'',NULL,71139);
DELETE FROM `creature_template_difficulty` WHERE `Entry`=266513;
INSERT INTO `creature_template_difficulty` (`Entry`,`DifficultyID`,`LevelScalingDeltaMin`,`LevelScalingDeltaMax`,`ContentTuningID`,`HealthScalingExpansion`,`HealthModifier`,`ManaModifier`,`ArmorModifier`,`DamageModifier`,`CreatureDifficultyID`,`TypeFlags`,`TypeFlags2`,`TypeFlags3`,`LootID`,`PickPocketLootID`,`SkinLootID`,`GoldMin`,`GoldMax`,`StaticFlags1`,`StaticFlags2`,`StaticFlags3`,`StaticFlags4`,`StaticFlags5`,`StaticFlags6`,`StaticFlags7`,`StaticFlags8`,`VerifiedBuild`) VALUES
(266513,0,0,0,0,0,1,1,1,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,71139);
DELETE FROM `creature_template_model` WHERE `CreatureID`=266513;
INSERT INTO `creature_template_model` (`CreatureID`,`Idx`,`CreatureDisplayID`,`DisplayScale`,`Probability`,`VerifiedBuild`) VALUES
(266513,0,52318,1,1,71139);
DELETE FROM `creature_classic_level` WHERE `entry`=266513;
INSERT INTO `creature_classic_level` (`entry`,`level_min`,`level_max`) VALUES (266513,60,60);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`)
SELECT 264302,0,0,0,'',8,0,100,0,1292052,0,0,0,0,'',33,266513,0,0,0,0,0,0,7,0,0,0,0,0,0,0,0,'Awakened Fel Ash Slime - On spell hit Warlock Bones (1292052) - Quest credit 266513 (A Fitting End 96435)'
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `smart_scripts` s WHERE s.`entryorguid` = 264302 AND s.`source_type` = 0)
  AND EXISTS (SELECT 1 FROM `creature_template` t WHERE t.`entry` = 264302 AND t.`ScriptName` = '' AND t.`AIName` IN ('','SmartAI'));
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` = 264302 AND `AIName` = '' AND `ScriptName` = ''
  AND `entry` IN (SELECT `entryorguid` FROM `smart_scripts` WHERE `source_type` = 0 AND `event_type` = 8 AND `event_param1` = 1292052);
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=13 AND `SourceEntry`=1292052;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`ConditionStringValue1`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(13,1,1292052,0,0,31,0,3,264302,0,'',0,0,0,'','Warlock Bones targets the Awakened Fel Ash Slime at the bone pile (A Fitting End 96435)');
-- Factions to live for 31 Mount Hyjal / Winterspring kinds seen in this capture as world spawns (not summoned) whose faction
-- in our data differs (mostly the ESTIMATED 7 / 14 / 16 of 2026_11_05_99 and 2026_11_20_70). Left out: Ranshalla 10300 and 222478,
-- which live showed on the escortee faction (10) mid-escort.
-- 14: Noxious Slime 243509 (was 16), Tainted Shrubbery 248395 (was 91), Celastrus the Bitter 249051 (was 16), Mountain Squallclimber 249491 (was 16), Battlescarred Steelbeak 249974 (was 7), Bannerwing Survivor 256830 (was 16), Awakened Fel Ash Slime 264306 (was 16)
UPDATE `creature_template` SET `faction`=14 WHERE `entry` IN (243509,248395,249051,249491,249974,256830,264306);
-- 29: Izvi Gildfizz 247473 (was 7), Thark Gorax 266802 (was 14)
UPDATE `creature_template` SET `faction`=29 WHERE `entry` IN (247473,266802);
-- 31: Elfin Rabbit 243090 (was 7), Skunk 249476 (was 7)
UPDATE `creature_template` SET `faction`=31 WHERE `entry` IN (243090,249476);
-- 35: Felflick 263757 (was 7)
UPDATE `creature_template` SET `faction`=35 WHERE `entry` IN (263757);
-- 44: Hyjal Bear 244525 (was 14), Tainted Hyjal Bear 244530 (was 14)
UPDATE `creature_template` SET `faction`=44 WHERE `entry` IN (244525,244530);
-- 634: Hyjal Owl 249053 (was 14)
UPDATE `creature_template` SET `faction`=634 WHERE `entry` IN (249053);
-- 635: Fraxinus 248366 (was 7), Hyacinth 248367 (was 7), Treant 259358 (was 7), Bluebell 260626 (was 7), Thylaen 265586 (was 7)
UPDATE `creature_template` SET `faction`=635 WHERE `entry` IN (248366,248367,259358,260626,265586);
-- 875: Fenwick Togglespring 249549 (was 12)
UPDATE `creature_template` SET `faction`=875 WHERE `entry` IN (249549);
-- 3579: Deadwood Den Guardian 252063 (was 7), Deadwood Fel-Tender 252096 (was 16), Deadwood Totemic 252116 (was 7)
UPDATE `creature_template` SET `faction`=3579 WHERE `entry` IN (252063,252096,252116);
-- 3619: Ashen Acolyte 260422 (was 14), Brashann Grimdark 260440 (was 16), Dazka Shadowsleep 260443 (was 16), Tyaeha Darkoath 260444 (was 16), Frezzlie Popwhiz 260818 (was 16), Overseer Myoleth 260823 (was 16)
UPDATE `creature_template` SET `faction`=3619 WHERE `entry` IN (260422,260440,260443,260444,260818,260823);
-- 3624: Quintus Wainworth 266803 (was 12)
UPDATE `creature_template` SET `faction`=3624 WHERE `entry` IN (266803);
