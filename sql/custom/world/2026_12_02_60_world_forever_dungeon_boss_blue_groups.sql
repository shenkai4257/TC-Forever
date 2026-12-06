-- Loot: the Forever blues of 23 five-player dungeon bosses drop as one of the boss's set, as on live, not as separate rolls.
-- 2026_10_29_71 gave each Forever blue its own roll at an INFERRED chance: 100/N for a boss with no vanilla blues (Oggleflint
-- 33.3 % x 3, so 0 blues 30 % of the time and 2-3 blues 26 %), or the vanilla per-item chance beside the boss's vanilla group
-- (Rhahk'Zor: Hammer 95 % / Rockslicer 5 % in the group plus Ogre Loincloth 5 % on its own).
-- Wowhead Forever (kill counts of each boss's page, read 2026-12-02; 4,000-14,000 kills each) shows every item of the set,
-- vanilla and Forever, at nearly the same share, and the shares add up to 84-99 %, the same as the vanilla one-of-N groups
-- they sit next to (Jergosh 93.8 %, Taragaman 87.7 %): live drops exactly one item of the set per kill. Vanilla never rolls a
-- boss's signature blues separately either. So each set becomes one group (the boss's vanilla reference group where it has
-- one, else group 1 of its own loot), each item at its Wowhead share of the set (count / sum of the set's counts).
-- Kam Deepfury's Walking Stick moves from its own 1 % reference (30098, only Kam's) into his group (live 33 %).
-- Lady Anacondra's group keeps the Snakeskin Bag (green, live 8.5 %).
-- Left alone (live does not look like one-of-N, or the vanilla items hardly drop on live): Kresh, Twilight Lord Kelris,
-- Houndmaster Loksey, and the Shadowfang Keep / Scarlet Monastery bosses Rethilgore, Baron Silverlaine, Wolf Master Nandos,
-- Fenrus, Commander Springvale, Odo, Interrogator Vishas, Bloodmage Thalnos, Arcanist Doan.
-- Re-runnable: UPDATEs by key, DELETE before INSERT.

-- Sneed (643), reference 30067: Taskmaster Axe 1724/5538 kills, Gold-flecked Gloves 1742/5538 kills, Bandsaw Wristbands 1699/5538 kills
UPDATE `reference_loot_template` SET `Chance`=33.38, `Comment`='Sneed: Taskmaster Axe (Wowhead Forever 1724/5538, one of the set)' WHERE `Entry`=30067 AND `ItemType`=0 AND `Item`=5194;
UPDATE `reference_loot_template` SET `Chance`=33.73, `Comment`='Sneed: Gold-flecked Gloves (Wowhead Forever 1742/5538, one of the set)' WHERE `Entry`=30067 AND `ItemType`=0 AND `Item`=5195;
DELETE FROM `creature_loot_template` WHERE `Entry`=643 AND `ItemType`=0 AND `Item`=273293;
DELETE FROM `reference_loot_template` WHERE `Entry`=30067 AND `ItemType`=0 AND `Item`=273293;
INSERT INTO `reference_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES (30067,0,273293,32.89,0,1,1,1,1,'Sneed: Bandsaw Wristbands (Wowhead Forever 1699/5538, one of the set)');

-- Rhahk'Zor (644), reference 30068: Rockslicer 2228/6804 kills, Rhahk'Zor's Hammer 2118/6804 kills, Ogre Loincloth 2164/6804 kills
UPDATE `reference_loot_template` SET `Chance`=34.22, `Comment`='Rhahk''Zor: Rockslicer (Wowhead Forever 2228/6804, one of the set)' WHERE `Entry`=30068 AND `ItemType`=0 AND `Item`=872;
UPDATE `reference_loot_template` SET `Chance`=32.53, `Comment`='Rhahk''Zor: Rhahk''Zor''s Hammer (Wowhead Forever 2118/6804, one of the set)' WHERE `Entry`=30068 AND `ItemType`=0 AND `Item`=5187;
DELETE FROM `creature_loot_template` WHERE `Entry`=644 AND `ItemType`=0 AND `Item`=273289;
DELETE FROM `reference_loot_template` WHERE `Entry`=30068 AND `ItemType`=0 AND `Item`=273289;
INSERT INTO `reference_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES (30068,0,273289,33.25,0,1,1,1,1,'Rhahk''Zor: Ogre Loincloth (Wowhead Forever 2164/6804, one of the set)');

-- Cookie (645), reference 30069: Cookie's Tenderizer 2056/6666 kills, Cookie's Stirring Rod 1896/6666 kills, Lookie's Spyglass 1932/6666 kills
UPDATE `reference_loot_template` SET `Chance`=34.94, `Comment`='Cookie: Cookie''s Tenderizer (Wowhead Forever 2056/6666, one of the set)' WHERE `Entry`=30069 AND `ItemType`=0 AND `Item`=5197;
UPDATE `reference_loot_template` SET `Chance`=32.22, `Comment`='Cookie: Cookie''s Stirring Rod (Wowhead Forever 1896/6666, one of the set)' WHERE `Entry`=30069 AND `ItemType`=0 AND `Item`=5198;
DELETE FROM `creature_loot_template` WHERE `Entry`=645 AND `ItemType`=0 AND `Item`=273298;
DELETE FROM `reference_loot_template` WHERE `Entry`=30069 AND `ItemType`=0 AND `Item`=273298;
INSERT INTO `reference_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES (30069,0,273298,32.84,0,1,1,1,1,'Cookie: Lookie''s Spyglass (Wowhead Forever 1932/6666, one of the set)');

-- Mr. Smite (646), reference 30070: Thief's Blade 2018/8204 kills, Smite's Reaver 1945/8204 kills, Smite's Mighty Hammer 1993/8204 kills, First Mate Band 1941/8204 kills
UPDATE `reference_loot_template` SET `Chance`=25.55, `Comment`='Mr. Smite: Thief''s Blade (Wowhead Forever 2018/8204, one of the set)' WHERE `Entry`=30070 AND `ItemType`=0 AND `Item`=5192;
UPDATE `reference_loot_template` SET `Chance`=24.63, `Comment`='Mr. Smite: Smite''s Reaver (Wowhead Forever 1945/8204, one of the set)' WHERE `Entry`=30070 AND `ItemType`=0 AND `Item`=5196;
UPDATE `reference_loot_template` SET `Chance`=25.24, `Comment`='Mr. Smite: Smite''s Mighty Hammer (Wowhead Forever 1993/8204, one of the set)' WHERE `Entry`=30070 AND `ItemType`=0 AND `Item`=7230;
DELETE FROM `creature_loot_template` WHERE `Entry`=646 AND `ItemType`=0 AND `Item`=284715;
DELETE FROM `reference_loot_template` WHERE `Entry`=30070 AND `ItemType`=0 AND `Item`=284715;
INSERT INTO `reference_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES (30070,0,284715,24.58,0,1,1,1,1,'Mr. Smite: First Mate Band (Wowhead Forever 1941/8204, one of the set)');

-- Gilnid (1763), reference 30102: Lavishly Jeweled Ring 2258/7114 kills, Smelting Pants 2223/7114 kills, Goblin Hammer 2260/7114 kills
UPDATE `reference_loot_template` SET `Chance`=33.5, `Comment`='Gilnid: Lavishly Jeweled Ring (Wowhead Forever 2258/7114, one of the set)' WHERE `Entry`=30102 AND `ItemType`=0 AND `Item`=1156;
UPDATE `reference_loot_template` SET `Chance`=32.98, `Comment`='Gilnid: Smelting Pants (Wowhead Forever 2223/7114, one of the set)' WHERE `Entry`=30102 AND `ItemType`=0 AND `Item`=5199;
DELETE FROM `creature_loot_template` WHERE `Entry`=1763 AND `ItemType`=0 AND `Item`=273297;
DELETE FROM `reference_loot_template` WHERE `Entry`=30102 AND `ItemType`=0 AND `Item`=273297;
INSERT INTO `reference_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES (30102,0,273297,33.52,0,1,1,1,1,'Gilnid: Goblin Hammer (Wowhead Forever 2260/7114, one of the set)');

-- Lord Pythas (3670), reference 30125: Stinging Viper 2094/7121 kills, Armor of the Fang 1986/7121 kills, Slither Cord 2058/7121 kills
UPDATE `reference_loot_template` SET `Chance`=34.12, `Comment`='Lord Pythas: Stinging Viper (Wowhead Forever 2094/7121, one of the set)' WHERE `Entry`=30125 AND `ItemType`=0 AND `Item`=6472;
UPDATE `reference_loot_template` SET `Chance`=32.36, `Comment`='Lord Pythas: Armor of the Fang (Wowhead Forever 1986/7121, one of the set)' WHERE `Entry`=30125 AND `ItemType`=0 AND `Item`=6473;
DELETE FROM `creature_loot_template` WHERE `Entry`=3670 AND `ItemType`=0 AND `Item`=273089;
DELETE FROM `reference_loot_template` WHERE `Entry`=30125 AND `ItemType`=0 AND `Item`=273089;
INSERT INTO `reference_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES (30125,0,273089,33.52,0,1,1,1,1,'Lord Pythas: Slither Cord (Wowhead Forever 2058/7121, one of the set)');

-- Lady Anacondra (3671), reference 30126: Serpent's Shoulders 2047/7730 kills, Snakeskin Bag 659/7730 kills, Belt of the Fang 2080/7730 kills, Snake Eye Kaleidoscope 2079/7730 kills
UPDATE `reference_loot_template` SET `Chance`=29.82, `Comment`='Lady Anacondra: Serpent''s Shoulders (Wowhead Forever 2047/7730, one of the set)' WHERE `Entry`=30126 AND `ItemType`=0 AND `Item`=5404;
UPDATE `reference_loot_template` SET `Chance`=9.6, `Comment`='Lady Anacondra: Snakeskin Bag (Wowhead Forever 659/7730, one of the set)' WHERE `Entry`=30126 AND `ItemType`=0 AND `Item`=6446;
UPDATE `reference_loot_template` SET `Chance`=30.3, `Comment`='Lady Anacondra: Belt of the Fang (Wowhead Forever 2080/7730, one of the set)' WHERE `Entry`=30126 AND `ItemType`=0 AND `Item`=10412;
DELETE FROM `creature_loot_template` WHERE `Entry`=3671 AND `ItemType`=0 AND `Item`=273088;
DELETE FROM `reference_loot_template` WHERE `Entry`=30126 AND `ItemType`=0 AND `Item`=273088;
INSERT INTO `reference_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES (30126,0,273088,30.28,0,1,1,1,1,'Lady Anacondra: Snake Eye Kaleidoscope (Wowhead Forever 2079/7730, one of the set)');

-- Skum (3674), reference 30128: Tail Spike 2062/7090 kills, Glowing Lizardscale Cloak 2128/7090 kills, Skum's Bucket 2166/7090 kills
UPDATE `reference_loot_template` SET `Chance`=32.44, `Comment`='Skum: Tail Spike (Wowhead Forever 2062/7090, one of the set)' WHERE `Entry`=30128 AND `ItemType`=0 AND `Item`=6448;
UPDATE `reference_loot_template` SET `Chance`=33.48, `Comment`='Skum: Glowing Lizardscale Cloak (Wowhead Forever 2128/7090, one of the set)' WHERE `Entry`=30128 AND `ItemType`=0 AND `Item`=6449;
DELETE FROM `creature_loot_template` WHERE `Entry`=3674 AND `ItemType`=0 AND `Item`=273137;
DELETE FROM `reference_loot_template` WHERE `Entry`=30128 AND `ItemType`=0 AND `Item`=273137;
INSERT INTO `reference_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES (30128,0,273137,34.08,0,1,1,1,1,'Skum: Skum''s Bucket (Wowhead Forever 2166/7090, one of the set)');

-- Overlord Ramtusk (4420), reference 30143: Tusken Helm 1341/4495 kills, Corpsemaker 1507/4495 kills, Quillord Mail Leggings 1489/4495 kills
UPDATE `reference_loot_template` SET `Chance`=30.92, `Comment`='Overlord Ramtusk: Tusken Helm (Wowhead Forever 1341/4495, one of the set)' WHERE `Entry`=30143 AND `ItemType`=0 AND `Item`=6686;
UPDATE `reference_loot_template` SET `Chance`=34.75, `Comment`='Overlord Ramtusk: Corpsemaker (Wowhead Forever 1507/4495, one of the set)' WHERE `Entry`=30143 AND `ItemType`=0 AND `Item`=6687;
DELETE FROM `creature_loot_template` WHERE `Entry`=4420 AND `ItemType`=0 AND `Item`=274161;
DELETE FROM `reference_loot_template` WHERE `Entry`=30143 AND `ItemType`=0 AND `Item`=274161;
INSERT INTO `reference_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES (30143,0,274161,34.33,0,1,1,1,1,'Overlord Ramtusk: Quillord Mail Leggings (Wowhead Forever 1489/4495, one of the set)');

-- Agathelos the Raging (4422), reference 30145: Ferine Leggings 1653/5348 kills, Swinetusk Shank 1825/5348 kills, Quilrager Throwing Axe 1682/5348 kills
UPDATE `reference_loot_template` SET `Chance`=32.03, `Comment`='Agathelos the Raging: Ferine Leggings (Wowhead Forever 1653/5348, one of the set)' WHERE `Entry`=30145 AND `ItemType`=0 AND `Item`=6690;
UPDATE `reference_loot_template` SET `Chance`=35.37, `Comment`='Agathelos the Raging: Swinetusk Shank (Wowhead Forever 1825/5348, one of the set)' WHERE `Entry`=30145 AND `ItemType`=0 AND `Item`=6691;
DELETE FROM `creature_loot_template` WHERE `Entry`=4422 AND `ItemType`=0 AND `Item`=274160;
DELETE FROM `reference_loot_template` WHERE `Entry`=30145 AND `ItemType`=0 AND `Item`=274160;
INSERT INTO `reference_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES (30145,0,274160,32.6,0,1,1,1,1,'Agathelos the Raging: Quilrager Throwing Axe (Wowhead Forever 1682/5348, one of the set)');

-- Ghamoo-ra (4887), reference 30156: Tortoise Armor 2154/6861 kills, Ghamoo-ra's Bind 2087/6861 kills, Spiked Shell Band 2180/6861 kills
UPDATE `reference_loot_template` SET `Chance`=33.55, `Comment`='Ghamoo-ra: Tortoise Armor (Wowhead Forever 2154/6861, one of the set)' WHERE `Entry`=30156 AND `ItemType`=0 AND `Item`=6907;
UPDATE `reference_loot_template` SET `Chance`=32.5, `Comment`='Ghamoo-ra: Ghamoo-ra''s Bind (Wowhead Forever 2087/6861, one of the set)' WHERE `Entry`=30156 AND `ItemType`=0 AND `Item`=6908;
DELETE FROM `creature_loot_template` WHERE `Entry`=4887 AND `ItemType`=0 AND `Item`=273839;
DELETE FROM `reference_loot_template` WHERE `Entry`=30156 AND `ItemType`=0 AND `Item`=273839;
INSERT INTO `reference_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES (30156,0,273839,33.95,0,1,1,1,1,'Ghamoo-ra: Spiked Shell Band (Wowhead Forever 2180/6861, one of the set)');

-- Crowd Pummeler 9-60 (6229), reference 30176: Manual Crowd Pummeler 1347/4081 kills, Gnomebot Operating Boots 1296/4081 kills, Thermaplugg Medal of Honor 1299/4081 kills
UPDATE `reference_loot_template` SET `Chance`=34.17, `Comment`='Crowd Pummeler 9-60: Manual Crowd Pummeler (Wowhead Forever 1347/4081, one of the set)' WHERE `Entry`=30176 AND `ItemType`=0 AND `Item`=9449;
UPDATE `reference_loot_template` SET `Chance`=32.88, `Comment`='Crowd Pummeler 9-60: Gnomebot Operating Boots (Wowhead Forever 1296/4081, one of the set)' WHERE `Entry`=30176 AND `ItemType`=0 AND `Item`=9450;
DELETE FROM `creature_loot_template` WHERE `Entry`=6229 AND `ItemType`=0 AND `Item`=274068;
DELETE FROM `reference_loot_template` WHERE `Entry`=30176 AND `ItemType`=0 AND `Item`=274068;
INSERT INTO `reference_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES (30176,0,274068,32.95,0,1,1,1,1,'Crowd Pummeler 9-60: Thermaplugg Medal of Honor (Wowhead Forever 1299/4081, one of the set)');

-- Gelihast (6243), reference 30178: Reef Axe 2292/7223 kills, Algae Fists 2206/7223 kills, Cursed Murloc Eye 2240/7223 kills
UPDATE `reference_loot_template` SET `Chance`=34.02, `Comment`='Gelihast: Reef Axe (Wowhead Forever 2292/7223, one of the set)' WHERE `Entry`=30178 AND `ItemType`=0 AND `Item`=6905;
UPDATE `reference_loot_template` SET `Chance`=32.74, `Comment`='Gelihast: Algae Fists (Wowhead Forever 2206/7223, one of the set)' WHERE `Entry`=30178 AND `ItemType`=0 AND `Item`=6906;
DELETE FROM `creature_loot_template` WHERE `Entry`=6243 AND `ItemType`=0 AND `Item`=273840;
DELETE FROM `reference_loot_template` WHERE `Entry`=30178 AND `ItemType`=0 AND `Item`=273840;
INSERT INTO `reference_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES (30178,0,273840,33.24,0,1,1,1,1,'Gelihast: Cursed Murloc Eye (Wowhead Forever 2240/7223, one of the set)');

-- Dextren Ward (1663): Graverobber's Shovel 1660/5426 kills, Boneslicer 1515/5426 kills, Nightskulker Ring 1509/5426 kills
UPDATE `creature_loot_template` SET `GroupId`=1, `Chance`=35.44, `Comment`='Dextren Ward: Graverobber''s Shovel (Wowhead Forever 1660/5426, one of the set)' WHERE `Entry`=1663 AND `ItemType`=0 AND `Item`=273817;
UPDATE `creature_loot_template` SET `GroupId`=1, `Chance`=32.34, `Comment`='Dextren Ward: Boneslicer (Wowhead Forever 1515/5426, one of the set)' WHERE `Entry`=1663 AND `ItemType`=0 AND `Item`=273819;
UPDATE `creature_loot_template` SET `GroupId`=1, `Chance`=32.22, `Comment`='Dextren Ward: Nightskulker Ring (Wowhead Forever 1509/5426, one of the set)' WHERE `Entry`=1663 AND `ItemType`=0 AND `Item`=273820;

-- Targorr the Dread (1696): Executioner Mantle 1614/5778 kills, Blackrock Harness 1732/5778 kills, Dark Horde Band 1746/5778 kills
UPDATE `creature_loot_template` SET `GroupId`=1, `Chance`=31.7, `Comment`='Targorr the Dread: Executioner Mantle (Wowhead Forever 1614/5778, one of the set)' WHERE `Entry`=1696 AND `ItemType`=0 AND `Item`=273804;
UPDATE `creature_loot_template` SET `GroupId`=1, `Chance`=34.01, `Comment`='Targorr the Dread: Blackrock Harness (Wowhead Forever 1732/5778, one of the set)' WHERE `Entry`=1696 AND `ItemType`=0 AND `Item`=273805;
UPDATE `creature_loot_template` SET `GroupId`=1, `Chance`=34.29, `Comment`='Targorr the Dread: Dark Horde Band (Wowhead Forever 1746/5778, one of the set)' WHERE `Entry`=1696 AND `ItemType`=0 AND `Item`=273806;

-- Bazil Thredd (1716): Defias Jailbreakers 1019/5180 kills, Red Wool Cloak 1123/5180 kills, Debt Collector 1220/5180 kills, Concealed Hand Crossbow 987/5180 kills
UPDATE `creature_loot_template` SET `GroupId`=1, `Chance`=23.43, `Comment`='Bazil Thredd: Defias Jailbreakers (Wowhead Forever 1019/5180, one of the set)' WHERE `Entry`=1716 AND `ItemType`=0 AND `Item`=273824;
UPDATE `creature_loot_template` SET `GroupId`=1, `Chance`=25.82, `Comment`='Bazil Thredd: Red Wool Cloak (Wowhead Forever 1123/5180, one of the set)' WHERE `Entry`=1716 AND `ItemType`=0 AND `Item`=273825;
UPDATE `creature_loot_template` SET `GroupId`=1, `Chance`=28.05, `Comment`='Bazil Thredd: Debt Collector (Wowhead Forever 1220/5180, one of the set)' WHERE `Entry`=1716 AND `ItemType`=0 AND `Item`=273827;
UPDATE `creature_loot_template` SET `GroupId`=1, `Chance`=22.7, `Comment`='Bazil Thredd: Concealed Hand Crossbow (Wowhead Forever 987/5180, one of the set)' WHERE `Entry`=1716 AND `ItemType`=0 AND `Item`=273829;

-- Hamhock (1717): Hamhock's Cleaver 1169/3446 kills, Ogre Grips 923/3446 kills, Repurposed Rack 1081/3446 kills
UPDATE `creature_loot_template` SET `GroupId`=1, `Chance`=36.84, `Comment`='Hamhock: Hamhock''s Cleaver (Wowhead Forever 1169/3446, one of the set)' WHERE `Entry`=1717 AND `ItemType`=0 AND `Item`=273809;
UPDATE `creature_loot_template` SET `GroupId`=1, `Chance`=29.09, `Comment`='Hamhock: Ogre Grips (Wowhead Forever 923/3446, one of the set)' WHERE `Entry`=1717 AND `ItemType`=0 AND `Item`=273810;
UPDATE `creature_loot_template` SET `GroupId`=1, `Chance`=34.07, `Comment`='Hamhock: Repurposed Rack (Wowhead Forever 1081/3446, one of the set)' WHERE `Entry`=1717 AND `ItemType`=0 AND `Item`=273811;

-- Oggleflint (11517): Trogg Scepter 1970/6266 kills, Bone Knuckles 2122/6266 kills, Barbaric Crossbow 1955/6266 kills
UPDATE `creature_loot_template` SET `GroupId`=1, `Chance`=32.58, `Comment`='Oggleflint: Trogg Scepter (Wowhead Forever 1970/6266, one of the set)' WHERE `Entry`=11517 AND `ItemType`=0 AND `Item`=272996;
UPDATE `creature_loot_template` SET `GroupId`=1, `Chance`=35.09, `Comment`='Oggleflint: Bone Knuckles (Wowhead Forever 2122/6266, one of the set)' WHERE `Entry`=11517 AND `ItemType`=0 AND `Item`=272998;
UPDATE `creature_loot_template` SET `GroupId`=1, `Chance`=32.33, `Comment`='Oggleflint: Barbaric Crossbow (Wowhead Forever 1955/6266, one of the set)' WHERE `Entry`=11517 AND `ItemType`=0 AND `Item`=272999;

-- Bazzalan (11519): Searing Dagger 2122/6503 kills, Satyrskin Cloak 2141/6503 kills, Chasm Walkers 2019/6503 kills
UPDATE `creature_loot_template` SET `GroupId`=1, `Chance`=33.78, `Comment`='Bazzalan: Searing Dagger (Wowhead Forever 2122/6503, one of the set)' WHERE `Entry`=11519 AND `ItemType`=0 AND `Item`=273003;
UPDATE `creature_loot_template` SET `GroupId`=1, `Chance`=34.08, `Comment`='Bazzalan: Satyrskin Cloak (Wowhead Forever 2141/6503, one of the set)' WHERE `Entry`=11519 AND `ItemType`=0 AND `Item`=273005;
UPDATE `creature_loot_template` SET `GroupId`=1, `Chance`=32.14, `Comment`='Bazzalan: Chasm Walkers (Wowhead Forever 2019/6503, one of the set)' WHERE `Entry`=11519 AND `ItemType`=0 AND `Item`=273007;

-- Lorgus Jett (12902): Twilight Maul 2036/5415 kills, Treacherous Treads 1535/5415 kills, Fallenroot Longbow 1642/5415 kills
UPDATE `creature_loot_template` SET `GroupId`=1, `Chance`=39.06, `Comment`='Lorgus Jett: Twilight Maul (Wowhead Forever 2036/5415, one of the set)' WHERE `Entry`=12902 AND `ItemType`=0 AND `Item`=273841;
UPDATE `creature_loot_template` SET `GroupId`=1, `Chance`=29.45, `Comment`='Lorgus Jett: Treacherous Treads (Wowhead Forever 1535/5415, one of the set)' WHERE `Entry`=12902 AND `ItemType`=0 AND `Item`=273842;
UPDATE `creature_loot_template` SET `GroupId`=1, `Chance`=31.49, `Comment`='Lorgus Jett: Fallenroot Longbow (Wowhead Forever 1642/5415, one of the set)' WHERE `Entry`=12902 AND `ItemType`=0 AND `Item`=273843;

-- Aggem Thorncurse (4424): Thornspike 1571/4815 kills, Death Prophet Spine 1540/4815 kills, Thorncursed Grips 1625/4815 kills
UPDATE `creature_loot_template` SET `GroupId`=1, `Chance`=33.17, `Comment`='Aggem Thorncurse: Thornspike (Wowhead Forever 1571/4815, one of the set)' WHERE `Entry`=4424 AND `ItemType`=0 AND `Item`=6681;
UPDATE `creature_loot_template` SET `GroupId`=1, `Chance`=32.52, `Comment`='Aggem Thorncurse: Death Prophet Spine (Wowhead Forever 1540/4815, one of the set)' WHERE `Entry`=4424 AND `ItemType`=0 AND `Item`=274158;
UPDATE `creature_loot_template` SET `GroupId`=1, `Chance`=34.31, `Comment`='Aggem Thorncurse: Thorncursed Grips (Wowhead Forever 1625/4815, one of the set)' WHERE `Entry`=4424 AND `ItemType`=0 AND `Item`=274159;

-- Grubbis (7361): Grubbis Paws 1462/4505 kills, Skullduggery Belt 1502/4505 kills, Irradiated Shield 1479/4505 kills
UPDATE `creature_loot_template` SET `GroupId`=1, `Chance`=32.91, `Comment`='Grubbis: Grubbis Paws (Wowhead Forever 1462/4505, one of the set)' WHERE `Entry`=7361 AND `ItemType`=0 AND `Item`=9445;
UPDATE `creature_loot_template` SET `GroupId`=1, `Chance`=33.81, `Comment`='Grubbis: Skullduggery Belt (Wowhead Forever 1502/4505, one of the set)' WHERE `Entry`=7361 AND `ItemType`=0 AND `Item`=274042;
UPDATE `creature_loot_template` SET `GroupId`=1, `Chance`=33.28, `Comment`='Grubbis: Irradiated Shield (Wowhead Forever 1479/4505, one of the set)' WHERE `Entry`=7361 AND `ItemType`=0 AND `Item`=274043;

-- Kam Deepfury (1666): Kam's Walking Stick 1586/4773 kills, Demolition Girdle 1409/4773 kills, Bridgebreaker Bindings 1335/4773 kills
DELETE FROM `creature_loot_template` WHERE `Entry`=1666 AND `ItemType`=1 AND `Item`=30098;
DELETE FROM `creature_loot_template` WHERE `Entry`=1666 AND `ItemType`=0 AND `Item`=2280;
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES (1666,0,2280,36.63,0,1,1,1,1,'Kam Deepfury: Kam''s Walking Stick (Wowhead Forever 1586/4773, one of the set; was reference 30098 at 1%)');
UPDATE `creature_loot_template` SET `GroupId`=1, `Chance`=32.54, `Comment`='Kam Deepfury: Demolition Girdle (Wowhead Forever 1409/4773, one of the set)' WHERE `Entry`=1666 AND `ItemType`=0 AND `Item`=273807;
UPDATE `creature_loot_template` SET `GroupId`=1, `Chance`=30.83, `Comment`='Kam Deepfury: Bridgebreaker Bindings (Wowhead Forever 1335/4773, one of the set)' WHERE `Entry`=1666 AND `ItemType`=0 AND `Item`=273808;
