-- WoW Forever: the Shen'dralas chain quests our world did not have (bug report: "missing quests").
-- 93016 A Brief History Lesson, 93404 Rot and Regret and 93609 Forlorn Necklace. 92914 Strange Pylons already works (pylon 577959 starts it).
-- Quest records and lines: Data from Efficient Games (https://efficient.games), licensed under CC BY 4.0
-- (https://creativecommons.org/licenses/by/4.0/). Source: github.com/JIVESCORP/eg-link-output-wowf quests.enUS, texts.enUS, objects.
-- Changed: picked and converted to our tables.
-- Givers, turn-ins, chain, progress and reward lines: Icy Veins WoW Forever database (db.icy-veins.com/wow-forever) and Wowhead Forever.
-- Not here yet: 96018 Powering the Pylons (its mana rifts, orbs and pylon spell are server-side scripts; needs C++).
-- Safe to run again: every row is replaced by key. Guids 48161000-48161009.

-- 93016 needs its invisible kill-credit entry 253623 (Wowhead Forever lists "[DNT] Kill Credit: Speak with Mordent Evenshade" as the
-- objective; the client's spell 1259496 gives credit to the same entry). Built like the other kill-credit entries of 2026_11_25_41.
DELETE FROM `creature_template` WHERE `entry`=253623;
DELETE FROM `creature_template_difficulty` WHERE `DifficultyID`=0 AND `Entry`=253623;
DELETE FROM `creature_template_model` WHERE `CreatureID`=253623;
DELETE FROM `creature_classic_level` WHERE `entry`=253623;
INSERT INTO `creature_template` (`entry`,`KillCredit1`,`KillCredit2`,`name`,`femaleName`,`subname`,`TitleAlt`,`IconName`,`RequiredExpansion`,`VignetteID`,`faction`,`npcflag`,`speed_walk`,`speed_run`,`scale`,`Classification`,`dmgschool`,`BaseAttackTime`,`RangeAttackTime`,`BaseVariance`,`RangeVariance`,`unit_class`,`unit_flags`,`unit_flags2`,`unit_flags3`,`family`,`trainer_class`,`type`,`VehicleId`,`AIName`,`MovementType`,`ExperienceModifier`,`RacialLeader`,`movementId`,`WidgetSetID`,`WidgetSetUnitConditionID`,`RegenHealth`,`CreatureImmunitiesId`,`flags_extra`,`ScriptName`,`StringId`,`VerifiedBuild`) VALUES
(253623,0,0,'[DNT] Kill Credit: Speak with Mordent Evenshade',NULL,NULL,NULL,NULL,0,0,35,0,1.0,1.14286,1.0,0,0,2000,2000,1.0,1.0,1,33555200,2048,0,0,0,10,0,'',0,1.0,0,0,0,0,1,0,128,'',NULL,-1);
INSERT INTO `creature_template_difficulty` (`Entry`,`DifficultyID`,`LevelScalingDeltaMin`,`LevelScalingDeltaMax`,`ContentTuningID`,`HealthScalingExpansion`,`HealthModifier`,`ManaModifier`,`ArmorModifier`,`DamageModifier`,`CreatureDifficultyID`,`TypeFlags`,`TypeFlags2`,`TypeFlags3`,`LootID`,`PickPocketLootID`,`SkinLootID`,`GoldMin`,`GoldMax`,`StaticFlags1`,`StaticFlags2`,`StaticFlags3`,`StaticFlags4`,`StaticFlags5`,`StaticFlags6`,`StaticFlags7`,`StaticFlags8`,`VerifiedBuild`) VALUES
(253623,0,0,0,0,0,1.0,1.0,1.0,1.0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,-1);
INSERT INTO `creature_template_model` (`CreatureID`,`Idx`,`CreatureDisplayID`,`DisplayScale`,`Probability`,`VerifiedBuild`) VALUES
(253623,0,11686,1.0,1.0,-1);
INSERT INTO `creature_classic_level` (`entry`,`level_min`,`level_max`) VALUES (253623,60,60);

-- 93016 A Brief History Lesson (level 43, min 35, live build 71037)
DELETE FROM `quest_template` WHERE `ID`=93016;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (93016,2,16651,0,93394,1,1.0,0,1.0,0,0,573571080,0,0,0,18446744073709551615,'A Brief History Lesson','Speak with Mordent Evenshade in Shen''dralas for information about the crystals you repaired.','You will have to forgive me for sending you on such a series of tasks without providing any context. I hadn''t considered how suspicious this may have seemed, more so now that the skies have taken on such a dramatic appearance.

I will gladly answer your questions.','','',71037);
DELETE FROM `quest_objectives` WHERE `QuestID`=93016;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES (465957,93016,0,0,0,253623,1,0,1,'Speak with Mordent Evenshade',71037);
DELETE FROM `quest_template_addon` WHERE `ID`=93016;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ProvidedItemCount`) VALUES (93016,0,0,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=93016;
DELETE FROM `quest_classic_level` WHERE `ID`=93016;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (93016,43,35,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=93016;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (93016,2,43);
DELETE FROM `quest_offer_reward` WHERE `ID`=93016;
INSERT INTO `quest_offer_reward` (`ID`,`Emote1`,`Emote2`,`Emote3`,`Emote4`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`EmoteDelay4`,`RewardText`,`VerifiedBuild`) VALUES (93016,0,0,0,0,0,0,0,0,'I hope that explanation alleviated any concerns you might have had, $N. As you see, I was not acting out of any foul intent, and my failure to explain the situation thoroughly from the start was purely due to my enthusiasm of having a chance to see the crystals'' lights shine again.

I am excited to visit the temple of Shen''dralas again, though it may take some time before I muster the courage to speak with the Shen''dralar there.

You, on the other hand...',71037);
DELETE FROM `quest_request_items` WHERE `ID`=93016;
INSERT INTO `quest_request_items` (`ID`,`EmoteOnComplete`,`EmoteOnIncomplete`,`EmoteOnCompleteDelay`,`EmoteOnIncompleteDelay`,`CompletionText`,`VerifiedBuild`) VALUES (93016,0,0,0,0,'Do you have further questions?',71037);
DELETE FROM `creature_queststarter` WHERE `quest`=93016;
DELETE FROM `gameobject_queststarter` WHERE `quest`=93016;
DELETE FROM `creature_questender` WHERE `quest`=93016;
DELETE FROM `gameobject_questender` WHERE `quest`=93016;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (253471,93016,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (253471,93016,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (253471);


-- 93016 "Speak with Mordent Evenshade": opening Mordent's window while on the quest gives the credit. Live has a dialogue line for it
-- that no source we may use records, so this follows the same pattern as Nazgrel (3230) for 93739. The credit only counts while
-- 93016 is in the quest log.
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=253471;
DELETE FROM `smart_scripts` WHERE `entryorguid`=253471 AND `source_type`=0 AND `id`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(253471,0,0,0,'',64,0,100,0,0,0,0,0,0,'',33,253623,0,0,0,0,0,0,NULL,7,0,0,0,0,NULL,0,0,0,0,'Mordent Evenshade - On Gossip Hello - Quest Credit Speak with Mordent Evenshade (93016)');

-- 93404 Rot and Regret (level 49, min 35, live build 71037)
DELETE FROM `quest_template` WHERE `ID`=93404;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (93404,2,2100,81,93601,6,1.95,0,1.0,0,0,36700168,0,0,0,18446744073709551615,272186,1,272187,1,'Rot and Regret','Venture to Maraudon and recover a Vial of Earth Song Water and return it to Woodwyrd at the Forlorn Gardens in Desolace.','I am the ancient. Towering above us. That which still burns despite many rains. I feel its flames in death. Forever burdened by my last mistake.

I do not know why I am cursed to haunt this place. I do not understand why death was not the end.

Please put out the flame. Seek pristine water from a sacred ravine. Such a place exists across Mashan''she. I have heard murmurs of the place in the wind.

Maraudon.','','',71037);
DELETE FROM `quest_objectives` WHERE `QuestID`=93404;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES (466492,93404,1,0,0,258296,1,0,1,NULL,71037),(466929,93404,0,1,1,255638,1,0,1,'Woodwyrd extinguished',71037);
DELETE FROM `quest_template_addon` WHERE `ID`=93404;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ProvidedItemCount`) VALUES (93404,0,0,93594,0);
DELETE FROM `quest_classic_money` WHERE `ID`=93404;
DELETE FROM `quest_classic_level` WHERE `ID`=93404;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (93404,49,35,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=93404;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (93404,2,49);
DELETE FROM `quest_offer_reward` WHERE `ID`=93404;
INSERT INTO `quest_offer_reward` (`ID`,`Emote1`,`Emote2`,`Emote3`,`Emote4`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`EmoteDelay4`,`RewardText`,`VerifiedBuild`) VALUES (93404,0,0,0,0,0,0,0,0,'<The flames that previously burned away at the treant''s ghostly form have faded. Still, his gaze is hollow. It takes several moments of inaction before he regards your presence.>

My torment has ended. Peace approaches me.

No time for farewells. No time to wait for those that have forgotten me.

Traveler, I have one final thing to say. One last hope for your quest.',71037);
DELETE FROM `quest_request_items` WHERE `ID`=93404;
INSERT INTO `quest_request_items` (`ID`,`EmoteOnComplete`,`EmoteOnIncomplete`,`EmoteOnCompleteDelay`,`EmoteOnIncompleteDelay`,`CompletionText`,`VerifiedBuild`) VALUES (93404,0,0,0,0,'<Woodwyrd stands, nearly motionless. He stares through you, just as you once might have stared through the ghosts of Shen''dralas.>',71037);
DELETE FROM `creature_queststarter` WHERE `quest`=93404;
DELETE FROM `gameobject_queststarter` WHERE `quest`=93404;
DELETE FROM `creature_questender` WHERE `quest`=93404;
DELETE FROM `gameobject_questender` WHERE `quest`=93404;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (254674,93404,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (254674,93404,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (254674);

-- 93609 Forlorn Necklace (level 45, min 35, live build 71037)
DELETE FROM `quest_template` WHERE `ID`=93609;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (93609,2,16651,0,0,6,1.0,0,1.0,0,0,36700160,0,0,0,18446744073709551615,272184,1,272185,1,'Forlorn Necklace','Bring the Forlorn Necklace to Mithera at the temple of Shen''dralas in the Desolace.','<The necklace you have been seeking is at last in your possession, but unfortunately the magic contained within has been entirely depleted. While not ideal for your current situation, at least it made its acquisition from the quilboar relatively easy.

It is probably best to bring this back to Mithera.>','','',71037);
DELETE FROM `quest_objectives` WHERE `QuestID`=93609;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES (466983,93609,1,0,0,260247,1,0,1,NULL,71037);
DELETE FROM `quest_template_addon` WHERE `ID`=93609;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`ProvidedItemCount`) VALUES (93609,0,0,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=93609;
INSERT INTO `quest_classic_money` (`ID`,`RewardMoney`,`RewardMoneyMaxLevel`) VALUES (93609,13000,0);
DELETE FROM `quest_classic_level` WHERE `ID`=93609;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (93609,45,35,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=93609;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (93609,2,45);
DELETE FROM `quest_offer_reward` WHERE `ID`=93609;
INSERT INTO `quest_offer_reward` (`ID`,`Emote1`,`Emote2`,`Emote3`,`Emote4`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`EmoteDelay4`,`RewardText`,`VerifiedBuild`) VALUES (93609,0,0,0,0,0,0,0,0,'Is that my daughter''s necklace? Oh $n... I assumed the worst.

You are saying the quilboar had this? I am truly surprised that they took such good care of it. But...

I can no longer feel the magic within. This is terrible news, $n, but it is something we can address. For now, I need to consider our options... and gather my feelings.

<Mithera examines the necklace, on the verge of tears, but quickly regains composure.>

Return to me again in the future. For now, I need time to ponder.',71037);
DELETE FROM `quest_request_items` WHERE `ID`=93609;
INSERT INTO `quest_request_items` (`ID`,`EmoteOnComplete`,`EmoteOnIncomplete`,`EmoteOnCompleteDelay`,`EmoteOnIncompleteDelay`,`CompletionText`,`VerifiedBuild`) VALUES (93609,0,0,0,0,'<Mithera stares toward the gardens. She did not notice you approach, at least until you entered into her field of view.>

Hello again, $n. I am grateful to see you again, though I expect you do not bring good news.',71037);
DELETE FROM `creature_queststarter` WHERE `quest`=93609;
DELETE FROM `gameobject_queststarter` WHERE `quest`=93609;
DELETE FROM `creature_questender` WHERE `quest`=93609;
DELETE FROM `gameobject_questender` WHERE `quest`=93609;
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (254578,93609,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (254578);


-- 93404: the vial's spell (1265776, Extinguish Woodwyrd) needs spell focus 2269 (client SpellCastingRequirements). That focus is
-- Woodwyrd's Burning Body 614496 (EG Link objects: type 8, focus 2269, radius 20; Wowhead Forever: same name and model family).
-- No source gives its spot; Wowhead comments put the burning tree just left of Woodwyrd (69,72), so it stands 8 yd to his left.
DELETE FROM `gameobject_template` WHERE `entry`=614496;
INSERT INTO `gameobject_template` (`entry`,`type`,`displayId`,`name`,`IconName`,`castBarCaption`,`unk1`,`size`,`Data0`,`Data1`,`ContentTuningId`,`RequiredLevel`,`AIName`,`ScriptName`,`StringId`,`VerifiedBuild`)
VALUES (614496,8,114376,'Woodwyrd''s Burning Body','','','',1.0,2269,20,0,0,'','',NULL,70938);
-- The Earth Song Splash 612179 (its template and loot already exist) in Maraudon. Wowhead has no pins inside the instance; its comments
-- put it in Rotgrip's pool under the stone bridge below Princess Theradras. Placed on the pool floor next to Rotgrip's spawn.
DELETE FROM `gameobject` WHERE `guid` BETWEEN 48161000 AND 48161009;
INSERT INTO `gameobject` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`position_x`,`position_y`,`position_z`,`orientation`,`rotation0`,`rotation1`,`rotation2`,`rotation3`,`spawntimesecs`,`animprogress`,`state`,`ScriptName`,`StringId`,`VerifiedBuild`) VALUES
(48161000,614496,1,0,0,'0',0,0,0,-1,-2881.0,605.0,119.0,0,0,0,0,1,300,255,1,'',NULL,0),
(48161001,612179,349,0,0,'1',0,0,0,-1,45.0,-70.0,-206.5,0,0,0,0,1,120,255,1,'',NULL,0);
