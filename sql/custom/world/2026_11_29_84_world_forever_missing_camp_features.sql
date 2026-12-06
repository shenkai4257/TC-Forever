-- Forever camping: add captured profession stations, the Trapper's Workbench and the summoned Reagent Bot.
-- The client placement spells (1.60.1.71139) already summon these entries. The camp rest/placement scripts already recognize the objects.
-- Object properties are transcribed from Efficient Games EG Link captures, licensed under CC BY 4.0.
-- https://efficient.games/ | https://creativecommons.org/licenses/by/4.0/
-- https://github.com/JIVESCORP/eg-link-output-wowf/blob/58ca87ef508e58bdf2b548f69d5609b75dd4bab7/data/wowf/1.60.1.71037/object_details.enUS.json
-- https://github.com/JIVESCORP/eg-link-output-wowf/blob/58ca87ef508e58bdf2b548f69d5609b75dd4bab7/data/wowf/1.60.1.71139/object_details.enUS.json

DELETE FROM `gameobject_template` WHERE `entry` IN (612082,612125,612132,612134,612136,612139,612140,612142,612145);
INSERT INTO `gameobject_template` (`entry`,`type`,`displayId`,`name`,`size`,`Data0`,`Data1`,`Data2`,`Data4`,`Data5`,`Data9`,`Data11`,`Data12`,`Data14`,`Data15`,`Data16`,`Data20`,`VerifiedBuild`) VALUES
(612082,3,125485,'Trapper''s Workbench',1.0,93,136708,1,1,1,10,0,1,0,0,0,4104,71037),
(612125,8,273,'Anvil',1.0,1,10,0,0,0,0,0,0,0,0,0,0,71139),
(612132,8,125489,'Iron Oven',1.0,2257,10,0,0,0,0,0,0,0,0,0,0,71139),
(612134,8,116333,'Molten Foundry',0.625,2259,10,0,0,0,0,0,0,0,0,0,0,71037),
(612136,8,125488,'Master Forge',0.875,2261,10,0,0,0,0,0,0,0,0,0,0,71139),
(612139,8,125487,'Alchemy Laboratory',0.75,2263,10,0,0,0,0,663,0,3,3,3,0,71139),
(612140,8,125492,'Sewing Machine',0.5,2264,10,0,0,0,0,0,0,0,0,0,0,71139),
(612142,8,102904,'Loom',1.0,2265,10,0,0,0,0,0,0,0,0,0,0,71139),
(612145,8,125491,'Anarchist''s Workbench',0.5,2267,10,0,0,0,0,0,0,0,0,0,0,71139);

-- The placement tooltip promises one trap. The captured 136708 chest contains Brittle Trap.
-- https://wago.tools/db2/Spell/csv?build=1.60.1.71139 (1307397)
-- https://guide.wow4ever.se/en/objects/612082 (EG Link loot observation)
DELETE FROM `gameobject_loot_template` WHERE `Entry`=136708 AND `ItemType`=0 AND `Item`=274917;
INSERT INTO `gameobject_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES
(136708,0,274917,100,0,1,0,1,1,'Trapper''s Workbench - Brittle Trap');

-- Reagent Bot: creature query and vendor observations from EG Link (same attribution as above).
-- https://github.com/JIVESCORP/eg-link-output-wowf/blob/58ca87ef508e58bdf2b548f69d5609b75dd4bab7/data/wowf/1.60.1.71139/creature_details.enUS.json
-- https://github.com/JIVESCORP/eg-link-output-wowf/blob/58ca87ef508e58bdf2b548f69d5609b75dd4bab7/data/wowf/1.60.1.70862/vendors.json
-- Neutral vendor flags follow existing repair-bot templates, with the repair flag omitted.
-- Level and faction availability: https://foreverquestlog.com/npcs/242498/
DELETE FROM `creature_template` WHERE `entry`=242498;
INSERT INTO `creature_template` (`entry`,`name`,`faction`,`npcflag`,`BaseAttackTime`,`RangeAttackTime`,`unit_class`,`unit_flags`,`unit_flags2`,
    `type`,`movementId`,`flags_extra`,`VerifiedBuild`) VALUES
(242498,'Reagent Bot',35,128,2000,2000,1,768,2048,9,1693,64,71139);

DELETE FROM `creature_template_difficulty` WHERE `Entry`=242498 AND `DifficultyID`=0;
INSERT INTO `creature_template_difficulty` (`Entry`,`DifficultyID`,`HealthModifier`,`ManaModifier`,`CreatureDifficultyID`,`TypeFlags`,`TypeFlags2`,`VerifiedBuild`) VALUES
(242498,0,1,1,321824,134217728,67108864,71139);

DELETE FROM `creature_template_model` WHERE `CreatureID`=242498 AND `Idx`=0;
INSERT INTO `creature_template_model` (`CreatureID`,`Idx`,`CreatureDisplayID`,`DisplayScale`,`Probability`,`VerifiedBuild`) VALUES
(242498,0,15200,1,1,71139);

DELETE FROM `creature_classic_level` WHERE `entry`=242498;
INSERT INTO `creature_classic_level` (`entry`,`level_min`,`level_max`) VALUES (242498,25,25);

-- Use the captured stock caps. Use Field Repair Bot 74A's restock intervals for its matching limited-stock items;
-- both intervals exceed the lifetime of the summon.
DELETE FROM `npc_vendor` WHERE `entry`=242498;
INSERT INTO `npc_vendor` (`entry`,`slot`,`item`,`maxcount`,`incrtime`,`ExtendedCost`,`type`,`VerifiedBuild`) VALUES
(242498,0,159,0,0,0,1,70862), -- Refreshing Spring Water
(242498,1,2320,0,0,0,1,70862), -- Coarse Thread
(242498,2,2321,0,0,0,1,70862), -- Fine Thread
(242498,3,2324,0,0,0,1,70862), -- Bleach
(242498,4,2325,0,0,0,1,70862), -- Black Dye
(242498,5,2604,0,0,0,1,70862), -- Red Dye
(242498,6,2605,0,0,0,1,70862), -- Green Dye
(242498,7,2678,0,0,0,1,70862), -- Mild Spices
(242498,8,2692,0,0,0,1,70862), -- Hot Spices
(242498,9,2880,0,0,0,1,70862), -- Weak Flux
(242498,10,2901,0,0,0,1,70862), -- Mining Pick
(242498,11,3466,0,0,0,1,70862), -- Strong Flux
(242498,12,3713,0,0,0,1,70862), -- Soothing Spices
(242498,13,3857,0,0,0,1,70862), -- Coal
(242498,14,4289,0,0,0,1,70862), -- Salt
(242498,15,4291,0,0,0,1,70862), -- Silken Thread
(242498,16,4340,0,0,0,1,70862), -- Gray Dye
(242498,17,4341,0,0,0,1,70862), -- Yellow Dye
(242498,18,4342,0,0,0,1,70862), -- Purple Dye
(242498,19,4357,4,7200,0,1,70862), -- Rough Blasting Powder
(242498,20,4364,3,10800,0,1,70862), -- Coarse Blasting Powder
(242498,21,4399,0,0,0,1,70862), -- Wooden Stock
(242498,22,4400,0,0,0,1,70862), -- Heavy Stock
(242498,23,4470,0,0,0,1,70862), -- Simple Wood
(242498,24,4471,0,0,0,1,70862), -- Flint and Tinder
(242498,25,4536,0,0,0,1,70862), -- Shiny Red Apple
(242498,26,5565,0,0,0,1,70862), -- Infernal Stone
(242498,27,5956,0,0,0,1,70862), -- Blacksmith Hammer
(242498,28,6256,0,0,0,1,70862), -- Fishing Pole
(242498,29,6260,0,0,0,1,70862), -- Blue Dye
(242498,30,6261,0,0,0,1,70862), -- Orange Dye
(242498,31,6529,0,0,0,1,70862), -- Shiny Bauble
(242498,32,6530,0,0,0,1,70862), -- Nightcrawlers
(242498,33,6532,0,0,0,1,70862), -- Bright Baubles
(242498,34,7005,0,0,0,1,70862), -- Skinning Knife
(242498,35,8343,0,0,0,1,70862), -- Heavy Silken Thread
(242498,36,10284,0,0,0,1,70862), -- Simple Flour
(242498,37,10290,0,0,0,1,70862), -- Pink Dye
(242498,38,10647,0,0,0,1,70862), -- Engineer's Ink
(242498,39,10648,0,0,0,1,70862), -- Blank Parchment
(242498,40,11291,0,0,0,1,70862), -- Star Wood
(242498,41,14341,0,0,0,1,70862), -- Rune Thread
(242498,42,16583,0,0,0,1,70862), -- Demonic Figurine
(242498,43,17020,0,0,0,1,70862), -- Arcane Powder
(242498,44,17021,0,0,0,1,70862), -- Wild Berries
(242498,45,17026,0,0,0,1,70862), -- Wild Thornroot
(242498,46,17028,0,0,0,1,70862), -- Holy Candle
(242498,47,17029,0,0,0,1,70862), -- Sacred Candle
(242498,48,17030,0,0,0,1,70862), -- Ankh
(242498,49,17031,0,0,0,1,70862), -- Rune of Teleportation
(242498,50,17032,0,0,0,1,70862), -- Rune of Portals
(242498,51,17033,0,0,0,1,70862), -- Symbol of Divinity
(242498,52,17034,0,0,0,1,70862), -- Maple Seed
(242498,53,17035,0,0,0,1,70862), -- Stranglethorn Seed
(242498,54,17036,0,0,0,1,70862), -- Ashwood Seed
(242498,55,17037,0,0,0,1,70862), -- Hornbeam Seed
(242498,56,17038,0,0,0,1,70862), -- Ironwood Seed
(242498,57,18567,0,0,0,1,70862), -- Elemental Flux
(242498,58,21099,0,0,0,1,70862), -- Recipe: Smoked Sagefish
(242498,59,21177,0,0,0,1,70862), -- Symbol of Kings
(242498,60,21219,0,0,0,1,70862), -- Recipe: Sagefish Delight
(242498,61,253665,0,0,0,1,70862), -- Pattern: Linen Reagent Bag
(242498,62,253668,0,0,0,1,70862), -- Pattern: Woolen Reagent Bag
(242498,63,272941,0,0,0,1,70862), -- Thick Logs
(242498,64,273636,0,0,0,1,70862); -- Chef's Knife
