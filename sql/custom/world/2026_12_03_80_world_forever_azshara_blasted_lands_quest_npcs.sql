-- Azshara and Blasted Lands (WoW Forever): creatures and the quest object 20 live quests need and our world has no record of
-- (Legashi Stronghold, the Sin'dorei camp, Eldarath, Tower of Eldara, Bay of Storms, Lake Mennar, the Altar of Storms and
-- Calefactus in the Blasted Lands). Quests 86792, 86812, 86814, 88809, 89037, 91497, 91500, 91531, 91538, 91547, 91548,
-- 91568, 91569, 91685 and 81919 come in their own file; this file and _81/_82 only make their targets exist.
-- Templates (no template on our world before):
--   236867 Legashi Soulstealer: Wowhead: level, model, hostile both, demon; Everlake/Icy Veins: caster class, coin. Health as Legashi Satyr 6200 (no live number).
--   236874 Legashi Hellraiser: Wowhead: level, model; Everlake (Wowhead/Icy Veins): health 1.2, paladin class, coin.
--   236876 Legashi Blackguard: Wowhead: level, model; Everlake (Wowhead/Icy Veins): health 1.1, coin.
--   235892 Prince Halanox: Wowhead: level 55 elite, model; Everlake: health 4, mana 3, paladin class.
--   239939 Lord Sarthiss: EG Link: model 4764 at scale 2, health 1.3, paladin class, CreatureDifficulty 319094; Everlake/Icy Veins: coin.
--   239971 Razorgill: Wowhead: level, model, hostile to the Alliance only (Horde neutral); Everlake: health 1.3, coin.
--   246920 Blood Elf Arcanist: Wowhead: level, model, hostile both; health as Magister Hawkhelm (EG 1.3); coin from Wowhead worth 403.
--   247006 Lieutenant Suncrest: Wowhead: level, model; Everlake: health 1.3, paladin class, coin.
--   247013 Ranger Lydrea: Wowhead: level, model; Everlake: health 1.3, coin.
--   247015 Vek'zol: Wowhead: level 55 elite demon, hostile to the Horde only (Alliance neutral); Everlake: health 4.5, mana 3, paladin class.
--   247470 Makrinni Burrower: Wowhead: level, model; Everlake: health 1.3, coin.
--   247972 Celegosa: Wowhead: level 54 elite dragonkin, model; Everlake: health 6, mana 2, coin.
--   221740 Calefactus the Unleashed: EG Link: model 118830, elite beast, health 4.5, CreatureDifficulty 271550; Wowhead: level 50.
--   247449 Sin'dorei Tome of Summoning: EG Link: model 130536 at scale 0.1, health 1.35, type flags, CreatureDifficulty 326984; quest giver (Wowhead).
--   236987 Satyrweed Quest Dummy: invisible credit target for 86812/86813 (Wowhead: no map point).
-- Factions: kin of the creatures beside them (Legashi Satyr 90, Spitelash 74, Makrinni 129, Blue Dragonspawn 60; the blood
-- elves as Magister Hawkhelm, 16). Razorgill 1275 and Vek'zol 1274 match Wowhead's reaction (hostile to one side, neutral to
-- the other). Elite damage 3.3 = the average of our outdoor level 52-57 elites (INFERRED, no live number); others 1.
-- Data from Efficient Games (https://efficient.games), licensed under CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/).
-- Source: github.com/JIVESCORP/eg-link-output-wowf (creature_details, gameobjects, builds 70959-71139). Changed: picked and
-- converted to our tables.
-- Health, mana, class, coin and mob spells marked Everlake: buildthehomelab/wow-everlake-world-data (GPL-3.0, used with
-- credit and thanks; their numbers come from Wowhead Forever and Icy Veins' WoW Forever database). Levels, models, reactions
-- and drop chances: Wowhead Forever npc and item pages (read 2026-12-03, facts only).
-- Loot: every item Wowhead Forever shows at 1% or more (at least 3 drops) and every quest item, plus the world-drop
-- references of the kin creature. Eldarath Relic (88809) from the three Spitelash it drops from on live.
-- VerifiedBuild -1 marks estimated rows. Safe to run again: every row is replaced by key.

DELETE FROM `creature_template` WHERE `entry` IN (236867,236874,236876,235892,239939,239971,246920,247006,247013,247015,247470,247972,221740,247449,236987);
DELETE FROM `creature_template_difficulty` WHERE `DifficultyID`=0 AND `Entry` IN (236867,236874,236876,235892,239939,239971,246920,247006,247013,247015,247470,247972,221740,247449,236987);
DELETE FROM `creature_template_model` WHERE `CreatureID` IN (236867,236874,236876,235892,239939,239971,246920,247006,247013,247015,247470,247972,221740,247449,236987);
DELETE FROM `creature_classic_level` WHERE `entry` IN (236867,236874,236876,235892,239939,239971,246920,247006,247013,247015,247470,247972,221740,247449,236987);
DELETE FROM `creature_template_addon` WHERE `entry` IN (236867,236874,236876,235892,239939,239971,246920,247006,247013,247015,247470,247972,221740,247449,236987);
INSERT INTO `creature_template` (`entry`,`KillCredit1`,`KillCredit2`,`name`,`femaleName`,`subname`,`TitleAlt`,`IconName`,`RequiredExpansion`,`VignetteID`,`faction`,`npcflag`,`speed_walk`,`speed_run`,`scale`,`Classification`,`dmgschool`,`BaseAttackTime`,`RangeAttackTime`,`BaseVariance`,`RangeVariance`,`unit_class`,`unit_flags`,`unit_flags2`,`unit_flags3`,`family`,`trainer_class`,`type`,`VehicleId`,`AIName`,`MovementType`,`ExperienceModifier`,`RacialLeader`,`movementId`,`WidgetSetID`,`WidgetSetUnitConditionID`,`RegenHealth`,`CreatureImmunitiesId`,`flags_extra`,`ScriptName`,`StringId`,`VerifiedBuild`) VALUES
(236867,0,0,'Legashi Soulstealer',NULL,NULL,NULL,NULL,0,0,90,0,1.0,1.14286,1.0,0,0,2000,2000,1.0,1.0,8,0,2048,0,0,0,3,0,'SmartAI',0,1.0,0,1693,0,0,1,0,0,'',NULL,-1),
(236874,0,0,'Legashi Hellraiser',NULL,NULL,NULL,NULL,0,0,90,0,1.0,1.14286,1.0,0,0,2000,2000,1.0,1.0,2,0,2048,0,0,0,3,0,'SmartAI',0,1.0,0,1693,0,0,1,0,0,'',NULL,-1),
(236876,0,0,'Legashi Blackguard',NULL,NULL,NULL,NULL,0,0,90,0,1.0,1.14286,1.0,0,0,2000,2000,1.0,1.0,1,0,2048,0,0,0,3,0,'SmartAI',0,1.0,0,1693,0,0,1,0,0,'',NULL,-1),
(235892,0,0,'Prince Halanox',NULL,NULL,NULL,NULL,0,0,90,0,1.0,1.14286,1.0,1,0,2000,2000,1.0,1.0,2,0,2048,0,0,0,3,0,'SmartAI',0,1.0,0,1693,0,0,1,0,0,'',NULL,-1),
(239939,0,0,'Lord Sarthiss',NULL,NULL,NULL,NULL,0,0,74,0,1.0,1.14286,1.0,0,0,2000,2000,1.0,1.0,2,0,2048,0,0,0,7,0,'SmartAI',0,1.0,0,1693,0,0,1,0,0,'',NULL,-1),
(239971,0,0,'Razorgill',NULL,NULL,NULL,NULL,0,0,1275,0,1.0,1.14286,1.0,0,0,2000,2000,1.0,1.0,1,0,2048,0,0,0,7,0,'SmartAI',0,1.0,0,1693,0,0,1,0,0,'',NULL,-1),
(246920,0,0,'Blood Elf Arcanist',NULL,NULL,NULL,NULL,0,0,16,0,1.0,1.14286,1.0,0,0,2000,2000,1.0,1.0,8,0,2048,0,0,0,7,0,'',0,1.0,0,1693,0,0,1,0,0,'',NULL,-1),
(247006,0,0,'Lieutenant Suncrest',NULL,NULL,NULL,NULL,0,0,16,0,1.0,1.14286,1.0,0,0,2000,2000,1.0,1.0,2,0,2048,0,0,0,7,0,'SmartAI',0,1.0,0,1693,0,0,1,0,0,'',NULL,-1),
(247013,0,0,'Ranger Lydrea',NULL,NULL,NULL,NULL,0,0,16,0,1.0,1.14286,1.0,0,0,2000,2000,1.0,1.0,1,0,2048,0,0,0,7,0,'SmartAI',0,1.0,0,1693,0,0,1,0,0,'',NULL,-1),
(247015,0,0,'Vek''zol',NULL,NULL,NULL,NULL,0,0,1274,0,1.0,1.14286,1.0,1,0,2000,2000,1.0,1.0,2,0,2048,0,0,0,3,0,'SmartAI',0,1.0,0,1693,0,0,1,0,0,'',NULL,-1),
(247470,0,0,'Makrinni Burrower',NULL,NULL,NULL,NULL,0,0,129,0,1.0,1.14286,1.0,0,0,2000,2000,1.0,1.0,1,0,2048,0,0,0,7,0,'SmartAI',0,1.0,0,1693,0,0,1,0,0,'',NULL,-1),
(247972,0,0,'Celegosa',NULL,NULL,NULL,NULL,0,0,60,0,1.0,1.14286,1.0,1,0,2000,2000,1.0,1.0,1,0,2048,0,0,0,2,0,'SmartAI',0,1.0,0,1693,0,0,1,0,0,'',NULL,-1),
(221740,0,0,'Calefactus the Unleashed',NULL,NULL,NULL,NULL,0,0,16,0,1.0,1.14286,1.0,1,0,2000,2000,1.0,1.0,1,0,2048,0,0,0,1,0,'',0,1.0,0,1693,0,0,1,0,0,'',NULL,-1),
(247449,0,0,'Sin''dorei Tome of Summoning',NULL,NULL,NULL,NULL,0,0,35,2,1.0,1.14286,1.0,0,0,2000,2000,1.0,1.0,1,0,2048,0,0,0,10,0,'',0,1.0,0,1693,0,0,1,0,0,'',NULL,-1),
(236987,0,0,'Satyrweed Quest Dummy',NULL,NULL,NULL,NULL,0,0,35,0,1.0,1.14286,1.0,0,0,2000,2000,1.0,1.0,1,33554432,2048,0,0,0,10,0,'',0,1.0,0,1693,0,0,1,0,128,'',NULL,-1);
INSERT INTO `creature_template_difficulty` (`Entry`,`DifficultyID`,`LevelScalingDeltaMin`,`LevelScalingDeltaMax`,`ContentTuningID`,`HealthScalingExpansion`,`HealthModifier`,`ManaModifier`,`ArmorModifier`,`DamageModifier`,`CreatureDifficultyID`,`TypeFlags`,`TypeFlags2`,`TypeFlags3`,`LootID`,`PickPocketLootID`,`SkinLootID`,`GoldMin`,`GoldMax`,`StaticFlags1`,`StaticFlags2`,`StaticFlags3`,`StaticFlags4`,`StaticFlags5`,`StaticFlags6`,`StaticFlags7`,`StaticFlags8`,`VerifiedBuild`) VALUES
(236867,0,0,0,0,0,1.3,1,1,1.0,0,0,0,0,236867,0,0,129,561,0,0,0,0,0,0,0,0,-1),
(236874,0,0,0,0,0,1.2,1,1,1.0,0,0,0,0,236874,0,0,152,663,0,0,0,0,0,0,0,0,-1),
(236876,0,0,0,0,0,1.1,1,1,1.0,0,0,0,0,236876,0,0,165,717,0,0,0,0,0,0,0,0,-1),
(235892,0,0,0,0,0,4.0,3,1,3.3,0,0,0,0,235892,0,0,0,0,0,0,0,0,0,0,0,0,-1),
(239939,0,0,0,0,0,1.3,1,1,1.0,319094,134217728,0,0,239939,0,0,133,580,0,0,0,0,0,0,0,0,-1),
(239971,0,0,0,0,0,1.3,1,1,1.0,0,0,0,0,239971,0,0,245,1067,0,0,0,0,0,0,0,0,-1),
(246920,0,0,0,0,0,1.3,1,1,1.0,0,0,0,0,246920,0,0,139,644,0,0,0,0,0,0,0,0,-1),
(247006,0,0,0,0,0,1.3,1,1,1.0,0,0,0,0,247006,0,0,108,470,0,0,0,0,0,0,0,0,-1),
(247013,0,0,0,0,0,1.3,1,1,1.0,0,0,0,0,247013,0,0,103,448,0,0,0,0,0,0,0,0,-1),
(247015,0,0,0,0,0,4.5,3,1,3.3,0,0,0,0,247015,0,0,0,0,0,0,0,0,0,0,0,0,-1),
(247470,0,0,0,0,0,1.3,1,1,1.0,0,0,0,0,247470,0,0,127,586,0,0,0,0,0,0,0,0,-1),
(247972,0,0,0,0,0,6.0,2,1,3.3,0,0,0,0,247972,0,0,166,767,0,0,0,0,0,0,0,0,-1),
(221740,0,0,0,0,0,4.5,1,1,3.3,271550,134217728,0,0,221740,0,0,0,0,0,0,0,0,0,0,0,0,-1),
(247449,0,0,0,0,0,1.35,1,1,1.0,326984,1744830480,100663366,0,0,0,0,0,0,0,0,0,0,0,0,0,0,-1),
(236987,0,0,0,0,0,1.0,1,1,1.0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,-1);
INSERT INTO `creature_template_model` (`CreatureID`,`Idx`,`CreatureDisplayID`,`DisplayScale`,`Probability`,`VerifiedBuild`) VALUES
(236867,0,11336,1.0,1,-1),
(236874,0,6743,1.0,1,-1),
(236876,0,8575,1.0,1,-1),
(235892,0,12334,1.0,1,-1),
(239939,0,4764,2.0,1,-1),
(239971,0,1762,1.0,1,-1),
(246920,0,144437,1.0,1,-1),
(247006,0,144435,1.0,1,-1),
(247013,0,130233,1.0,1,-1),
(247015,0,130228,1.0,1,-1),
(247470,0,11371,1.0,1,-1),
(247972,0,9996,1.0,1,-1),
(221740,0,118830,1.0,1,-1),
(247449,0,130536,0.1,1,-1),
(236987,0,11686,1.0,1,-1);
INSERT INTO `creature_classic_level` (`entry`,`level_min`,`level_max`) VALUES
(236867,53,54),
(236874,53,54),
(236876,53,54),
(235892,55,55),
(239939,52,52),
(239971,52,52),
(246920,52,53),
(247006,53,53),
(247013,53,53),
(247015,55,55),
(247470,50,51),
(247972,54,54),
(221740,50,50),
(247449,55,55),
(236987,1,1);

-- Mob spells (Everlake 2026_11_28_102, Wowhead Forever abilities)
DELETE FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid` IN (235892,236867,236874,236876,239939,239971,247006,247013,247015,247470,247972);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(235892,0,0,0,'',2,0,100,1,0,30,0,0,0,'',11,8599,0,0,0,0,0,0,NULL,1,0,0,0,0,NULL,0,0,0,0,'Prince Halanox - cast 8599 (Wowhead Forever ability, via Everlake)'),
(235892,0,1,0,'',0,0,100,0,0,0,21000,25000,0,'',11,11639,0,0,0,0,0,0,NULL,5,0,0,0,0,NULL,0,0,0,0,'Prince Halanox - cast 11639 (Wowhead Forever ability, via Everlake)'),
(236867,0,0,0,'',0,0,100,0,0,0,2000,2000,0,'',11,9613,64,0,0,0,0,0,NULL,2,0,0,0,0,NULL,0,0,0,0,'Legashi Soulstealer - cast 9613 (Wowhead Forever ability, via Everlake)'),
(236867,0,1,0,'',1,0,100,1,1000,1000,0,0,0,'',11,11939,0,0,0,0,0,0,NULL,1,0,0,0,0,NULL,0,0,0,0,'Legashi Soulstealer - cast 11939 (Wowhead Forever ability, via Everlake)'),
(236867,0,2,0,'',2,0,100,0,0,50,14000,18000,0,'',11,17173,0,0,0,0,0,0,NULL,2,0,0,0,0,NULL,0,0,0,0,'Legashi Soulstealer - cast 17173 (Wowhead Forever ability, via Everlake)'),
(236874,0,0,0,'',0,0,100,0,1000,11000,14000,36000,0,'',11,11977,0,0,0,0,0,0,NULL,2,0,0,0,0,NULL,0,0,0,0,'Legashi Hellraiser - cast 11977 (Wowhead Forever ability, via Everlake)'),
(236876,0,0,0,'',63,0,100,1,0,0,0,0,0,'',11,22766,1,0,0,0,0,0,NULL,1,0,0,0,0,NULL,0,0,0,0,'Legashi Blackguard - cast 22766 (Wowhead Forever ability, via Everlake)'),
(239939,0,0,0,'',0,0,100,0,0,0,2000,2000,0,'',11,9672,64,0,0,0,0,0,NULL,2,0,0,0,0,NULL,0,0,0,0,'Lord Sarthiss - cast 9672 (Wowhead Forever ability, via Everlake)'),
(239939,0,1,0,'',9,0,100,0,0,5,120000,120000,0,'',11,11831,0,0,0,0,0,0,NULL,2,0,0,0,0,NULL,0,0,0,0,'Lord Sarthiss - cast 11831 (Wowhead Forever ability, via Everlake)'),
(239939,0,2,0,'',1,0,100,0,1000,1000,1800000,1800000,0,'',11,12544,1,0,0,0,0,0,NULL,1,0,0,0,0,NULL,0,0,0,0,'Lord Sarthiss - cast 12544 (Wowhead Forever ability, via Everlake)'),
(239971,0,0,0,'',0,0,100,0,8000,12000,15000,20000,0,'',11,3391,0,0,0,0,0,0,NULL,1,0,0,0,0,NULL,0,0,0,0,'Razorgill - cast 3391 (Wowhead Forever ability, via Everlake)'),
(247006,0,0,0,'',0,0,100,0,3000,8000,17000,20000,0,'',11,11981,0,0,0,0,0,0,NULL,2,0,0,0,0,NULL,0,0,0,0,'Lieutenant Suncrest - cast 11981 (Wowhead Forever ability, via Everlake)'),
(247013,0,0,0,'',0,0,100,0,4000,9000,18000,34000,0,'',11,6533,0,0,0,0,0,0,NULL,2,0,0,0,0,NULL,0,0,0,0,'Ranger Lydrea - cast 6533 (Wowhead Forever ability, via Everlake)'),
(247013,0,1,0,'',0,0,100,0,0,0,2000,4000,0,'',11,6660,64,0,0,0,0,0,NULL,2,0,0,0,0,NULL,0,0,0,0,'Ranger Lydrea - cast 6660 (Wowhead Forever ability, via Everlake)'),
(247015,0,0,0,'',0,0,100,0,4000,4000,14000,14000,0,'',11,15548,0,0,0,0,0,0,NULL,1,0,0,0,0,NULL,0,0,0,0,'Vek''zol - cast 15548 (Wowhead Forever ability, via Everlake)'),
(247015,0,1,0,'',0,0,95,0,1000,1000,4000,4000,0,'',11,15754,0,0,0,0,0,0,NULL,2,0,0,0,0,NULL,0,0,0,0,'Vek''zol - cast 15754 (Wowhead Forever ability, via Everlake)'),
(247470,0,0,0,'',0,0,100,0,4000,4000,20000,20000,0,'',11,3604,0,0,0,0,0,0,NULL,2,0,0,0,0,NULL,0,0,0,0,'Makrinni Burrower - cast 3604 (Wowhead Forever ability, via Everlake)'),
(247972,0,0,0,'',0,0,100,0,4000,8000,3000,10000,0,'',11,11427,0,0,0,0,0,0,NULL,2,0,0,0,0,NULL,0,0,0,0,'Celegosa - cast 11427 (Wowhead Forever ability, via Everlake)'),
(247972,0,1,0,'',0,0,100,0,10000,10000,60000,63000,0,'',11,16099,0,0,0,0,0,0,NULL,2,0,0,0,0,NULL,0,0,0,0,'Celegosa - cast 16099 (Wowhead Forever ability, via Everlake)');

-- Loot
DELETE FROM `creature_loot_template` WHERE `Entry` IN (221740,235892,236867,236874,236876,239939,239971,246920,247006,247013,247015,247470,247972);
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES
(221740,0,220213,80.0,1,1,0,1,1,'Fel Lifeblood (Wowhead Forever 44/55)'),
(221740,0,4583,18.18,0,1,0,1,1,'Thick Furry Mane (Wowhead Forever 10/55)'),
(221740,0,4584,12.73,0,1,0,1,1,'Large Trophy Paw (Wowhead Forever 7/55)'),
(221740,0,8146,10.91,0,1,0,1,1,'Wicked Claw (Wowhead Forever 6/55)'),
(236867,0,14047,23.41,0,1,0,1,1,'Runecloth (Wowhead Forever 827/3533)'),
(236867,0,12662,11.15,0,1,0,1,1,'Demonic Rune (Wowhead Forever 394/3533)'),
(236867,0,8952,5.04,0,1,0,1,1,'Roasted Quail (Wowhead Forever 178/3533)'),
(236867,0,14256,4.19,0,1,0,1,1,'Felcloth (Wowhead Forever 148/3533)'),
(236867,0,8766,2.21,0,1,0,1,1,'Morning Glory Dew (Wowhead Forever 78/3533)'),
(236867,0,13446,1.56,0,1,0,1,1,'Major Healing Potion (Wowhead Forever 55/3533)'),
(236867,0,13443,1.05,0,1,0,1,1,'Superior Mana Potion (Wowhead Forever 37/3533)'),
(236874,0,14047,25.72,0,1,0,1,1,'Runecloth (Wowhead Forever 1004/3904)'),
(236874,0,12662,8.73,0,1,0,1,1,'Demonic Rune (Wowhead Forever 341/3904)'),
(236874,0,8952,4.64,0,1,0,1,1,'Roasted Quail (Wowhead Forever 181/3904)'),
(236874,0,14256,4.3,0,1,0,1,1,'Felcloth (Wowhead Forever 168/3904)'),
(236874,0,8766,2.38,0,1,0,1,1,'Morning Glory Dew (Wowhead Forever 93/3904)'),
(236876,0,14047,25.22,0,1,0,1,1,'Runecloth (Wowhead Forever 702/2783)'),
(236876,0,12662,9.7,0,1,0,1,1,'Demonic Rune (Wowhead Forever 270/2783)'),
(236876,0,8952,4.49,0,1,0,1,1,'Roasted Quail (Wowhead Forever 125/2783)'),
(236876,0,14256,3.84,0,1,0,1,1,'Felcloth (Wowhead Forever 107/2783)'),
(236876,0,13491,2.95,0,1,0,1,1,'Recipe: Elixir of the Mongoose (Wowhead Forever 82/2783)'),
(236876,0,8766,2.05,0,1,0,1,1,'Morning Glory Dew (Wowhead Forever 57/2783)'),
(236876,0,13446,1.58,0,1,0,1,1,'Major Healing Potion (Wowhead Forever 44/2783)'),
(239939,0,280610,59.68,1,1,0,1,1,'Lord Sarthiss'' Head (Wowhead Forever 262/439)'),
(239939,0,7973,40.77,0,1,0,1,1,'Big-mouth Clam (Wowhead Forever 179/439)'),
(239939,0,8959,3.19,0,1,0,1,1,'Raw Spinefin Halibut (Wowhead Forever 14/439)'),
(239939,0,8766,2.51,0,1,0,1,1,'Morning Glory Dew (Wowhead Forever 11/439)'),
(239971,0,238385,87.61,1,1,0,1,1,'Memory Crystal (Wowhead Forever 198/226)'),
(239971,0,7973,34.96,0,1,0,1,1,'Big-mouth Clam (Wowhead Forever 79/226)'),
(239971,0,8766,2.65,0,1,0,1,1,'Morning Glory Dew (Wowhead Forever 6/226)'),
(239971,0,8959,2.65,0,1,0,1,1,'Raw Spinefin Halibut (Wowhead Forever 6/226)'),
(239971,0,13446,1.33,0,1,0,1,1,'Major Healing Potion (Wowhead Forever 3/226)'),
(246920,0,14047,24.85,0,1,0,1,1,'Runecloth (Wowhead Forever 598/2406)'),
(246920,0,8953,4.49,0,1,0,1,1,'Deep Fried Plantains (Wowhead Forever 108/2406)'),
(246920,0,8766,2.78,0,1,0,1,1,'Morning Glory Dew (Wowhead Forever 67/2406)'),
(246920,0,13446,1.62,0,1,0,1,1,'Major Healing Potion (Wowhead Forever 39/2406)'),
(246920,0,246680,14.15,1,1,0,1,1,'Mana-Siphoning Wand (Wowhead Forever 281/1986)'),
(247006,0,246725,78.49,1,1,0,1,1,'Seal of the Warden (Wowhead Forever 219/279)'),
(247006,0,14047,19.35,0,1,0,1,1,'Runecloth (Wowhead Forever 54/279)'),
(247006,0,8953,5.38,0,1,0,1,1,'Deep Fried Plantains (Wowhead Forever 15/279)'),
(247006,0,274966,2.87,0,1,0,1,1,'Silvermoon Shimmerwine (Wowhead Forever 8/279)'),
(247006,0,13446,1.79,0,1,0,1,1,'Major Healing Potion (Wowhead Forever 5/279)'),
(247006,0,13817,1.08,0,1,0,1,1,'Tapered Greatsword (Wowhead Forever 3/279)'),
(247013,0,246722,81.0,1,1,0,1,1,'Seal of the Ranger (Wowhead Forever 260/321)'),
(247013,0,14047,20.87,0,1,0,1,1,'Runecloth (Wowhead Forever 67/321)'),
(247013,0,274966,4.36,0,1,0,1,1,'Silvermoon Shimmerwine (Wowhead Forever 14/321)'),
(247013,0,8953,2.18,0,1,0,1,1,'Deep Fried Plantains (Wowhead Forever 7/321)'),
(247013,0,8766,1.25,0,1,0,1,1,'Morning Glory Dew (Wowhead Forever 4/321)'),
(247015,0,246780,100.0,1,1,0,1,1,'Heart of Vek''zol (Wowhead Forever 79/79)'),
(247470,0,246684,41.94,1,1,0,1,1,'Highborne Treasure Fragment (Wowhead Forever 533/1271)'),
(247470,0,7973,38.16,0,1,0,1,1,'Big-mouth Clam (Wowhead Forever 485/1271)'),
(247470,0,8959,4.48,0,1,0,1,1,'Raw Spinefin Halibut (Wowhead Forever 57/1271)'),
(247470,0,8766,2.12,0,1,0,1,1,'Morning Glory Dew (Wowhead Forever 27/1271)'),
(247470,0,13446,1.18,0,1,0,1,1,'Major Healing Potion (Wowhead Forever 15/1271)'),
(247972,0,246938,94.44,1,1,0,1,1,'Tear of Mennar (Wowhead Forever 204/216)'),
(247972,0,4460,10.19,0,1,0,1,1,'Ripped Wing Webbing (Wowhead Forever 22/216)'),
(247972,0,4557,1.85,0,1,0,1,1,'Fiery Gland (Wowhead Forever 4/216)'),
(247972,0,8146,1.85,0,1,0,1,1,'Wicked Claw (Wowhead Forever 4/216)');
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`)
SELECT 235892,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,'world drops as 6200' FROM `creature_loot_template` WHERE `Entry`=6200 AND `ItemType`=1;
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`)
SELECT 236867,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,'world drops as 6200' FROM `creature_loot_template` WHERE `Entry`=6200 AND `ItemType`=1;
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`)
SELECT 236874,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,'world drops as 6200' FROM `creature_loot_template` WHERE `Entry`=6200 AND `ItemType`=1;
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`)
SELECT 236876,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,'world drops as 6200' FROM `creature_loot_template` WHERE `Entry`=6200 AND `ItemType`=1;
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`)
SELECT 239939,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,'world drops as 6194' FROM `creature_loot_template` WHERE `Entry`=6194 AND `ItemType`=1;
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`)
SELECT 239971,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,'world drops as 6194' FROM `creature_loot_template` WHERE `Entry`=6194 AND `ItemType`=1;
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`)
SELECT 246920,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,'world drops as 8578' FROM `creature_loot_template` WHERE `Entry`=8578 AND `ItemType`=1;
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`)
SELECT 247006,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,'world drops as 8578' FROM `creature_loot_template` WHERE `Entry`=8578 AND `ItemType`=1;
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`)
SELECT 247013,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,'world drops as 8578' FROM `creature_loot_template` WHERE `Entry`=8578 AND `ItemType`=1;
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`)
SELECT 247015,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,'world drops as 6200' FROM `creature_loot_template` WHERE `Entry`=6200 AND `ItemType`=1;
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`)
SELECT 247470,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,'world drops as 6370' FROM `creature_loot_template` WHERE `Entry`=6370 AND `ItemType`=1;
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`)
SELECT 247972,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,'world drops as 6129' FROM `creature_loot_template` WHERE `Entry`=6129 AND `ItemType`=1;
DELETE FROM `creature_loot_template` WHERE `Entry`=246991 AND `ItemType`=0 AND `Item` IN (246721,14047,274966,8953,8766);
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES
(246991,0,246721,67.85,1,1,0,1,1,'Seal of the Warrior (Wowhead Forever 325/479)'),
(246991,0,14047,19.62,0,1,0,1,1,'Runecloth (Wowhead Forever 94/479)'),
(246991,0,274966,6.89,0,1,0,1,1,'Silvermoon Shimmerwine (Wowhead Forever 33/479)'),
(246991,0,8953,4.38,0,1,0,1,1,'Deep Fried Plantains (Wowhead Forever 21/479)'),
(246991,0,8766,2.09,0,1,0,1,1,'Morning Glory Dew (Wowhead Forever 10/479)');
UPDATE `creature_template_difficulty` SET `GoldMin`=132,`GoldMax`=608 WHERE `Entry`=246991 AND `DifficultyID`=0 AND `GoldMin`=0 AND `GoldMax`=0;
UPDATE `creature_template_difficulty` SET `GoldMin`=139,`GoldMax`=644 WHERE `Entry`=246920 AND `DifficultyID`=0;
DELETE FROM `creature_loot_template` WHERE `ItemType`=0 AND `Item`=280608 AND `Entry` IN (6194,6195,6196);
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES
(6194,0,280608,27.29,1,1,0,1,1,'Eldarath Relic, quest 88809 (Wowhead Forever 1415/5185)'),
(6195,0,280608,11.23,1,1,0,1,1,'Eldarath Relic, quest 88809 (Wowhead Forever 1208/10760)'),
(6196,0,280608,8.46,1,1,0,1,1,'Eldarath Relic, quest 88809 (Wowhead Forever 364/4304)');

-- Loose Sand (91568, dug with the Treasure Trowel 3000, spell 1243356 opens lock 4125). EG Link object record.
DELETE FROM `gameobject_template` WHERE `entry`=556367;
INSERT INTO `gameobject_template` (`entry`,`type`,`displayId`,`name`,`IconName`,`castBarCaption`,`unk1`,`size`,`Data0`,`Data1`,`Data2`,`Data3`,`Data4`,`Data5`,`Data6`,`Data7`,`Data8`,`Data9`,`Data10`,`Data11`,`Data12`,`Data13`,`Data14`,`Data15`,`Data16`,`Data17`,`Data18`,`Data19`,`Data20`,`Data21`,`Data22`,`Data23`,`Data24`,`Data25`,`Data26`,`Data27`,`Data28`,`Data29`,`Data30`,`Data31`,`Data32`,`Data33`,`Data34`,`ContentTuningId`,`RequiredLevel`,`AIName`,`ScriptName`,`StringId`,`VerifiedBuild`) VALUES (556367,3,108639,'Loose Sand','','','',0.5,4125,134143,0,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,4097,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'','',NULL,71037);
DELETE FROM `gameobject_questitem` WHERE `GameObjectEntry`=556367;
INSERT INTO `gameobject_questitem` (`GameObjectEntry`,`Idx`,`ItemId`,`VerifiedBuild`) VALUES (556367,0,246684,71037);
DELETE FROM `gameobject_loot_template` WHERE `Entry`=134143;
INSERT INTO `gameobject_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES (134143,0,246684,100,1,1,0,1,1,'Loose Sand: Highborne Treasure Fragment, quest 91568 (Wowhead Forever 2892/2892)');
