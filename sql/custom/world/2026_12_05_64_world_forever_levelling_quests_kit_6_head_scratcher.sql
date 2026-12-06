-- WoW Forever: levelling quests kit 6 (Mount Hyjal, Horde): Head Scratcher 92446 and the bear it summons.
-- The quest: Zet'gan (244511) gives and takes it after Feathers in Flight 92609; take the Rabbit Carcass (251780) south, lure
-- out Head Scratcher, kill him and bring back his claws (251781) and the carcass.
-- No script is needed: in the 71139 client the carcass casts Place Head Scratcher Lure (1253108), which places the lure object
-- and force-casts [DNT] Head Scratcher (1253298), a plain summon of creature 251199 (SummonProperties 6499). The carcass has no
-- charges, so it stays in the bags for the hand-in. What our world lacked: the quest and the creature itself.
-- Head Scratcher 251199: Data from Efficient Games (https://efficient.games), licensed under CC BY 4.0
-- (https://creativecommons.org/licenses/by/4.0/), creature_details.enUS and creatures 71091: elite beast, bear family, level 60,
-- display 136876 at scale 1.1, health modifier 3.5, creature difficulty 332003, type flag 1 (tameable; hunters tame him for
-- Swipe rank 5 per 2026_11_24_33), quest item 251781 (seen on 1 of 1 kill). Faction 14 (hostile monster): he ambushes the player.
-- Skinning: Wowhead Forever skinning counts as Everlake listed them in 2026_11_29_50, where they could not apply (no template yet).
-- Quest record: EG Link quests.enUS (CC BY 4.0). Changed: picked and converted to our tables.
-- Safe to run again.
DELETE FROM `creature_template` WHERE `entry`=251199;
INSERT INTO `creature_template` (`entry`,`KillCredit1`,`KillCredit2`,`name`,`femaleName`,`subname`,`TitleAlt`,`IconName`,`RequiredExpansion`,`VignetteID`,`faction`,`npcflag`,`speed_walk`,`speed_run`,`scale`,`Classification`,`dmgschool`,`BaseAttackTime`,`RangeAttackTime`,`BaseVariance`,`RangeVariance`,`unit_class`,`unit_flags`,`unit_flags2`,`unit_flags3`,`family`,`trainer_class`,`type`,`VehicleId`,`AIName`,`MovementType`,`ExperienceModifier`,`RacialLeader`,`movementId`,`WidgetSetID`,`WidgetSetUnitConditionID`,`RegenHealth`,`CreatureImmunitiesId`,`flags_extra`,`ScriptName`,`StringId`,`VerifiedBuild`) VALUES
(251199,0,0,'Head Scratcher','',NULL,NULL,NULL,0,0,14,0,1,1.142857,1,1,0,2000,2000,1,1,1,0,2048,0,4,0,1,0,'',0,1,0,1693,0,0,1,0,0,'',NULL,71139);
DELETE FROM `creature_template_difficulty` WHERE `Entry`=251199;
INSERT INTO `creature_template_difficulty` (`Entry`,`DifficultyID`,`LevelScalingDeltaMin`,`LevelScalingDeltaMax`,`ContentTuningID`,`HealthScalingExpansion`,`HealthModifier`,`ManaModifier`,`ArmorModifier`,`DamageModifier`,`CreatureDifficultyID`,`TypeFlags`,`TypeFlags2`,`TypeFlags3`,`LootID`,`PickPocketLootID`,`SkinLootID`,`GoldMin`,`GoldMax`,`StaticFlags1`,`StaticFlags2`,`StaticFlags3`,`StaticFlags4`,`StaticFlags5`,`StaticFlags6`,`StaticFlags7`,`StaticFlags8`,`VerifiedBuild`) VALUES
(251199,0,0,0,0,0,3.5,1,1,1,332003,1,0,0,251199,0,251199,0,0,0,0,0,0,0,0,0,0,71139);
DELETE FROM `creature_template_model` WHERE `CreatureID`=251199;
INSERT INTO `creature_template_model` (`CreatureID`,`Idx`,`CreatureDisplayID`,`DisplayScale`,`Probability`,`VerifiedBuild`) VALUES (251199,0,136876,1.1,1,71139);
DELETE FROM `creature_classic_level` WHERE `entry`=251199;
INSERT INTO `creature_classic_level` (`entry`,`level_min`,`level_max`) VALUES (251199,60,60);
DELETE FROM `creature_loot_template` WHERE `Entry`=251199;
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES
(251199,0,251781,100,1,1,0,1,1,'Head Scratcher: Head Scratcher''s Claws (quest 92446)');
DELETE FROM `skinning_loot_template` WHERE `Entry`=251199;
INSERT INTO `skinning_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES
(251199,0,8170,33.333,0,1,1,1,2,'Wowhead Forever skinning 6/18'),
(251199,0,248825,55.556,0,1,1,1,2,'Wowhead Forever skinning 10/18'),
(251199,0,249428,11.111,0,1,1,3,3,'Wowhead Forever skinning 2/18');

-- 92446 Head Scratcher: Zet'gan gives and takes it, after Feathers in Flight 92609 (Wowhead Forever and players); the Rabbit Carcass (start item, not used up) casts Place Head Scratcher Lure 1253108, which summons Head Scratcher 251199 (client spell data)
DELETE FROM `quest_template` WHERE `ID`=92446;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardDisplaySpell1`,`RewardSpell`,`StartItem`,`Flags`,`AllowableRaces`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`RewardFactionID2`,`RewardFactionValue2`,`RewardFactionOverride2`,`RewardFactionID3`,`RewardFactionValue3`,`RewardFactionOverride3`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (92446,2,616,0,0,6,1.0,0,1.0,0,0,251780,36700160,12261800583900083122,0,0,0,0,0,0,281586,1,281587,1,281588,1,0,0,0,0,0,0,0,0,0,0,0,'Head Scratcher','Take the rabbit carcass into the woods to the south, lure out Head Scratcher, defeat him, and bring his claws back to Zet''gan.','South of here, among da forests where I sometimes hunt, dere is a great and cunning bear. We call him Head Scratcher, as his paws have caught more dan one unsuspecting villager. He ambushes hunters who are returning with prey, striking da heads by surprise and knocking dem unconscious, then stealing da catch and running back into da forest.\n\nHe is wise to me, he knows dat I track him. But he may not know your scent yet.\n\nTake dis carcass and lure him out. Finish him and bring back his claws.','','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=92446;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES (464725,92446,1,0,0,251781,1,0,1,NULL,71139),(473412,92446,1,1,1,251780,1,0,1,NULL,71139);
DELETE FROM `quest_template_addon` WHERE `ID`=92446;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`NextQuestID`,`ExclusiveGroup`,`RequiredSkillID`,`RequiredSkillPoints`,`SpecialFlags`) VALUES (92446,0,0,92609,0,0,0,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=92446;
DELETE FROM `quest_classic_level` WHERE `ID`=92446;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (92446,60,54,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=92446;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (92446,2,60);
DELETE FROM `creature_queststarter` WHERE `quest`=92446;
DELETE FROM `gameobject_queststarter` WHERE `quest`=92446;
DELETE FROM `creature_questender` WHERE `quest`=92446;
DELETE FROM `gameobject_questender` WHERE `quest`=92446;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (244511,92446,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (244511,92446,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry` IN (244511);
UPDATE `quest_template_addon` SET `ProvidedItemCount`=1 WHERE `ID`=92446;
