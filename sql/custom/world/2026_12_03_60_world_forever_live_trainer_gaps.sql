-- Trainer spells live WoW Forever teaches that our trainers lacked (gap search 3 Dec 2026).
-- Live data: Data from Efficient Games (https://efficient.games), licensed under CC BY 4.0
-- (https://creativecommons.org/licenses/by/4.0/). Source: github.com/JIVESCORP/eg-link-output-wowf trainers (players' trainer
-- windows, live builds 70790-71139). Changed: picked and converted to our tables.
-- Cost: the list price a player saw, turned back into the base price (players at honored or better see 10 % off, friendly and
-- neutral pay full). Skill line and needed rank: the live skill rank; the skill line from our other rows for the same recipe.
-- Covers: riding at Velma Warnam 4773 and Genn Fairweather 265756; a trainer for Kaylaena Springwhisper 249235 (engineering,
-- Mount Hyjal, she had none); missing First Aid, Cooking, Fishing, Skinning, Mining, Herbalism, Enchanting, Leatherworking and
-- Tailoring ranks on shared trainers; the new Forever alchemy recipes (Rogvar and the other alchemists) and tailoring recipes
-- (Daryl Stack). Class spells are left to the class/spell work. Safe to run again: every row is replaced by key.


-- 1. Missing rows on existing trainers
DELETE FROM `trainer_spell` WHERE `TrainerId`=35 AND `SpellId`=2366;
DELETE FROM `trainer_spell` WHERE `TrainerId`=36 AND `SpellId`=3102;
DELETE FROM `trainer_spell` WHERE `TrainerId`=37 AND `SpellId`=2575;
DELETE FROM `trainer_spell` WHERE `TrainerId`=39 AND `SpellId`=3273;
DELETE FROM `trainer_spell` WHERE `TrainerId`=100 AND `SpellId`=7620;
DELETE FROM `trainer_spell` WHERE `TrainerId`=100 AND `SpellId`=7731;
DELETE FROM `trainer_spell` WHERE `TrainerId`=113 AND `SpellId`=8613;
DELETE FROM `trainer_spell` WHERE `TrainerId`=195 AND `SpellId`=33388;
DELETE FROM `trainer_spell` WHERE `TrainerId`=195 AND `SpellId`=33391;
DELETE FROM `trainer_spell` WHERE `TrainerId`=357 AND `SpellId`=7411;
DELETE FROM `trainer_spell` WHERE `TrainerId`=365 AND `SpellId`=2108;
DELETE FROM `trainer_spell` WHERE `TrainerId`=369 AND `SpellId`=3908;
DELETE FROM `trainer_spell` WHERE `TrainerId`=385 AND `SpellId`=2108;
DELETE FROM `trainer_spell` WHERE `TrainerId`=1221 AND `SpellId`=2366;
DELETE FROM `trainer_spell` WHERE `TrainerId`=1223 AND `SpellId`=2575;
DELETE FROM `trainer_spell` WHERE `TrainerId`=1224 AND `SpellId`=8613;
DELETE FROM `trainer_spell` WHERE `TrainerId`=1259 AND `SpellId`=33388;
DELETE FROM `trainer_spell` WHERE `TrainerId`=1259 AND `SpellId`=33391;
DELETE FROM `trainer_spell` WHERE `TrainerId`=1001386 AND `SpellId`=2329;
DELETE FROM `trainer_spell` WHERE `TrainerId`=1001386 AND `SpellId`=1230564;
DELETE FROM `trainer_spell` WHERE `TrainerId`=1001386 AND `SpellId`=1249630;
DELETE FROM `trainer_spell` WHERE `TrainerId`=1001386 AND `SpellId`=1249631;
DELETE FROM `trainer_spell` WHERE `TrainerId`=1001386 AND `SpellId`=1249632;
DELETE FROM `trainer_spell` WHERE `TrainerId`=1001386 AND `SpellId`=1249633;
DELETE FROM `trainer_spell` WHERE `TrainerId`=1002399 AND `SpellId`=1229504;
DELETE FROM `trainer_spell` WHERE `TrainerId`=1002399 AND `SpellId`=1257368;
DELETE FROM `trainer_spell` WHERE `TrainerId`=1002399 AND `SpellId`=1257369;
DELETE FROM `trainer_spell` WHERE `TrainerId`=1002399 AND `SpellId`=1257426;
DELETE FROM `trainer_spell` WHERE `TrainerId`=1002399 AND `SpellId`=1257427;
DELETE FROM `trainer_spell` WHERE `TrainerId`=1002399 AND `SpellId`=1257428;
DELETE FROM `trainer_spell` WHERE `TrainerId`=1002399 AND `SpellId`=1257429;
DELETE FROM `trainer_spell` WHERE `TrainerId`=1002399 AND `SpellId`=1257430;
DELETE FROM `trainer_spell` WHERE `TrainerId`=1002399 AND `SpellId`=1257431;
DELETE FROM `trainer_spell` WHERE `TrainerId`=1003347 AND `SpellId`=1249631;
DELETE FROM `trainer_spell` WHERE `TrainerId`=1004160 AND `SpellId`=1249631;
DELETE FROM `trainer_spell` WHERE `TrainerId`=1004160 AND `SpellId`=1249632;
DELETE FROM `trainer_spell` WHERE `TrainerId`=1004609 AND `SpellId`=1249631;
DELETE FROM `trainer_spell` WHERE `TrainerId`=1004611 AND `SpellId`=1249631;
DELETE FROM `trainer_spell` WHERE `TrainerId`=1004611 AND `SpellId`=1249632;
DELETE FROM `trainer_spell` WHERE `TrainerId`=1005499 AND `SpellId`=1249631;
DELETE FROM `trainer_spell` WHERE `TrainerId`=1011042 AND `SpellId`=1249631;
INSERT INTO `trainer_spell` (`TrainerId`,`SpellId`,`MoneyCost`,`ReqSkillLine`,`ReqSkillRank`,`ReqAbility1`,`ReqAbility2`,`ReqAbility3`,`ReqLevel`,`VerifiedBuild`) VALUES
-- Apprentice Herbalism; 4614 Martha Alliestar, 257021 Halassa Fernbreeze
(35,2366,10,0,0,0,0,0,0,70790),
-- Journeyman Cook; 3026 Aska Mistrunner, 3191 Cook Torka, 3399 Zamja
(36,3102,500,185,50,0,0,0,0,70888),
-- Apprentice Mining; 3001 Brek Stonehoof, 3175 Krunn, 3357 Makaru
(37,2575,10,0,0,0,0,0,0,70959),
-- Apprentice First Aid; 2327 Shaina Fuller, 2329 Michelle Belle, 2798 Pand Stonebinder
(39,3273,100,0,0,0,0,0,0,71139),
-- Apprentice Fishing; 3028 Kah Mistrunner, 3332 Lumak, 251992 Fenn Fairweather
(100,7620,100,0,0,0,0,0,1,70959),
-- Journeyman Fishing; 3028 Kah Mistrunner, 3332 Lumak, 251992 Fenn Fairweather
(100,7731,500,356,50,0,0,0,10,70959),
-- Apprentice Skinning; 6289 Rand Rhobart, 7089 Mooranta, 257003 Ishlee Breezewhisper
(113,8613,10,0,0,0,0,0,0,70862),
-- Apprentice Riding; 4773 Velma Warnam
(195,33388,1000000,0,0,0,0,0,40,70888),
-- Journeyman Riding; 4773 Velma Warnam
(195,33391,10000000,762,0,33388,0,0,60,70888),
-- Apprentice Enchanting; 5695 Vance Undergloom, 257004 Eaysaa Brightgust, 266881 Pa'zula
(357,7411,10,0,0,0,0,0,1,70862),
-- Apprentice Leatherworking; 3008 Mak, 251993 Indari Sunseam
(365,2108,10,0,0,0,0,0,1,71037),
-- Apprentice Tailoring; 3523 Bowen Brisboise
(369,3908,10,0,0,0,0,0,1,70862),
-- Apprentice Leatherworking; 252376 Emerii Tallgust
(385,2108,10,0,0,0,0,0,1,70959),
-- Apprentice Herbalism; 247223 Nancy Songflower, 267329 Zor'la
(1221,2366,10,0,0,0,0,0,0,70790),
-- Apprentice Mining; 247226 Kelsey Fargo, 267325 Walter Mason, 267331 Vartha Rockmane
(1223,2575,10,0,0,0,0,0,0,70938),
-- Apprentice Skinning; 247227 Riley Peltskinner, 267324 Margaret Weaver, 267327 Kagil
(1224,8613,10,0,0,0,0,0,0,71139),
-- Apprentice Riding; 265756 Genn Fairweather
(1259,33388,1000000,0,0,0,0,0,40,70959),
-- Journeyman Riding; 265756 Genn Fairweather
(1259,33391,10000000,762,0,33388,0,0,60,70959),
-- Elixir of Minor Strength; 1386 Rogvar
(1001386,2329,50,171,15,0,0,0,0,71091),
-- Mana Well; 1386 Rogvar
(1001386,1230564,100,171,20,0,0,0,0,71091),
-- Cerulean Dye; 1386 Rogvar
(1001386,1249630,150,171,40,0,0,0,0,71091),
-- Magenta Dye; 1386 Rogvar
(1001386,1249631,1500,171,120,0,0,0,0,71091),
-- Viridian Dye; 1386 Rogvar
(1001386,1249632,10000,171,215,0,0,0,0,71091),
-- Sulfuric Acid; 1386 Rogvar
(1001386,1249633,150,171,40,0,0,0,0,71091),
-- Faction Banner; 2399 Daryl Stack
(1002399,1229504,100,197,20,0,0,0,0,71091),
-- Novice Arcanist's Sash; 2399 Daryl Stack
(1002399,1257368,500,197,35,0,0,0,0,71091),
-- Novice Ardent's Sash; 2399 Daryl Stack
(1002399,1257369,500,197,35,0,0,0,0,71091),
-- Gilded Slippers; 2399 Daryl Stack
(1002399,1257426,1450,197,150,0,0,0,0,71091),
-- Frothing Slippers; 2399 Daryl Stack
(1002399,1257427,1450,197,150,0,0,0,0,71091),
-- Fiery Slippers; 2399 Daryl Stack
(1002399,1257428,1450,197,150,0,0,0,0,71091),
-- Black Slippers; 2399 Daryl Stack
(1002399,1257429,1450,197,150,0,0,0,0,71091),
-- Golden Slippers; 2399 Daryl Stack
(1002399,1257430,1450,197,150,0,0,0,0,71091),
-- Radiant Slippers; 2399 Daryl Stack
(1002399,1257431,1450,197,150,0,0,0,0,71091),
-- Magenta Dye; 3347 Yelmak
(1003347,1249631,1500,171,120,0,0,0,0,71139),
-- Magenta Dye; 4160 Ainethil
(1004160,1249631,1500,171,120,0,0,0,0,71139),
-- Viridian Dye; 4160 Ainethil
(1004160,1249632,10000,171,215,0,0,0,0,71139),
-- Magenta Dye; 4609 Doctor Marsh
(1004609,1249631,1500,171,120,0,0,0,0,71091),
-- Magenta Dye; 4611 Doctor Herbert Halsey
(1004611,1249631,1500,171,120,0,0,0,0,71091),
-- Viridian Dye; 4611 Doctor Herbert Halsey
(1004611,1249632,10000,171,215,0,0,0,0,71091),
-- Magenta Dye; 5499 Lilyssia Nightbreeze
(1005499,1249631,1500,171,120,0,0,0,0,71139),
-- Magenta Dye; 11042 Sylvanna Forestmoon
(1011042,1249631,1500,171,120,0,0,0,0,71139);

-- 2. Kaylaena Springwhisper 249235 (Cenarion Circle, Mount Hyjal): live engineering trainer, ours had no trainer at all.
DELETE FROM `trainer` WHERE `Id`=1249235;
INSERT INTO `trainer` (`Id`,`Type`,`Greeting`,`VerifiedBuild`) VALUES (1249235,2,'',71091);
DELETE FROM `creature_trainer` WHERE `CreatureID`=249235;
INSERT INTO `creature_trainer` (`CreatureID`,`TrainerID`,`MenuID`,`OptionID`) VALUES (249235,1249235,0,0);
UPDATE `creature_template` SET `npcflag`=`npcflag`|16|64 WHERE `entry`=249235;
DELETE FROM `trainer_spell` WHERE `TrainerId`=1249235;
INSERT INTO `trainer_spell` (`TrainerId`,`SpellId`,`MoneyCost`,`ReqSkillLine`,`ReqSkillRank`,`ReqAbility1`,`ReqAbility2`,`ReqAbility3`,`ReqLevel`,`VerifiedBuild`) VALUES
-- Handful of Copper Bolts; 249235 Kaylaena Springwhisper
(1249235,3922,115,202,30,0,0,0,0,71091),
-- Rough Copper Bomb; 249235 Kaylaena Springwhisper
(1249235,3923,130,202,30,0,0,0,0,71091),
-- Copper Tube; 249235 Kaylaena Springwhisper
(1249235,3924,150,202,50,0,0,0,0,71091),
-- Rough Boomstick; 249235 Kaylaena Springwhisper
(1249235,3925,150,202,50,0,0,0,0,71091),
-- Copper Modulator; 249235 Kaylaena Springwhisper
(1249235,3926,225,202,65,0,0,0,0,71091),
-- Coarse Blasting Powder; 249235 Kaylaena Springwhisper
(1249235,3929,250,202,75,0,0,0,0,71091),
-- Crafted Heavy Shot; 249235 Kaylaena Springwhisper
(1249235,3930,250,202,75,0,0,0,0,71091),
-- Coarse Dynamite; 249235 Kaylaena Springwhisper
(1249235,3931,250,202,75,0,0,0,0,71091),
-- Target Dummy; 249235 Kaylaena Springwhisper
(1249235,3932,300,202,85,0,0,0,0,71091),
-- Flying Tiger Goggles; 249235 Kaylaena Springwhisper
(1249235,3934,400,202,100,0,0,0,0,71091),
-- Deadly Blunderbuss; 249235 Kaylaena Springwhisper
(1249235,3936,420,202,105,0,0,0,0,71091),
-- Large Copper Bomb; 249235 Kaylaena Springwhisper
(1249235,3937,450,202,105,0,0,0,0,71091),
-- Bronze Tube; 249235 Kaylaena Springwhisper
(1249235,3938,450,202,105,0,0,0,0,71091),
-- Small Bronze Bomb; 249235 Kaylaena Springwhisper
(1249235,3941,500,202,120,0,0,0,0,71091),
-- Whirring Bronze Gizmo; 249235 Kaylaena Springwhisper
(1249235,3942,500,202,125,0,0,0,0,71091),
-- Heavy Blasting Powder; 249235 Kaylaena Springwhisper
(1249235,3945,500,202,125,0,0,0,0,71091),
-- Heavy Dynamite; 249235 Kaylaena Springwhisper
(1249235,3946,500,202,125,0,0,0,0,71091),
-- Crafted Solid Shot; 249235 Kaylaena Springwhisper
(1249235,3947,300,202,125,0,0,0,0,71091),
-- Silver-plated Shotgun; 249235 Kaylaena Springwhisper
(1249235,3949,550,202,130,0,0,0,0,71091),
-- Big Bronze Bomb; 249235 Kaylaena Springwhisper
(1249235,3950,600,202,140,0,0,0,0,71091),
-- Bronze Framework; 249235 Kaylaena Springwhisper
(1249235,3953,600,202,145,0,0,0,0,71091),
-- Explosive Sheep; 249235 Kaylaena Springwhisper
(1249235,3955,750,202,150,0,0,0,0,71091),
-- Green Tinted Goggles; 249235 Kaylaena Springwhisper
(1249235,3956,750,202,150,0,0,0,0,71091),
-- Iron Strut; 249235 Kaylaena Springwhisper
(1249235,3958,800,202,160,0,0,0,0,71091),
-- Gyrochronatom; 249235 Kaylaena Springwhisper
(1249235,3961,900,202,170,0,0,0,0,71091),
-- Iron Grenade; 249235 Kaylaena Springwhisper
(1249235,3962,1000,202,175,0,0,0,0,71091),
-- Compact Harvest Reaper Kit; 249235 Kaylaena Springwhisper
(1249235,3963,1000,202,175,0,0,0,0,71091),
-- Advanced Target Dummy; 249235 Kaylaena Springwhisper
(1249235,3965,1200,202,185,0,0,0,0,71091),
-- Big Iron Bomb; 249235 Kaylaena Springwhisper
(1249235,3967,1400,202,190,0,0,0,0,71091),
-- Silver Contact; 249235 Kaylaena Springwhisper
(1249235,3973,300,202,90,0,0,0,0,71091),
-- Crude Scope; 249235 Kaylaena Springwhisper
(1249235,3977,200,202,60,0,0,0,0,71091),
-- Standard Scope; 249235 Kaylaena Springwhisper
(1249235,3978,475,202,110,0,0,0,0,71091),
-- Apprentice Engineer; 249235 Kaylaena Springwhisper
(1249235,4036,10,0,0,0,0,0,1,71091),
-- Journeyman Engineer; 249235 Kaylaena Springwhisper
(1249235,4037,500,202,50,0,0,0,10,71091),
-- Expert Engineer; 249235 Kaylaena Springwhisper
(1249235,4038,5000,202,125,0,0,0,20,71091),
-- Ornate Spyglass; 249235 Kaylaena Springwhisper
(1249235,6458,400,202,135,0,0,0,0,71091),
-- Arclight Spanner; 249235 Kaylaena Springwhisper
(1249235,7430,150,202,50,0,0,0,0,71091),
-- Practice Lock; 249235 Kaylaena Springwhisper
(1249235,8334,300,202,100,0,0,0,0,71091),
-- Aquadynamic Fish Attractor; 249235 Kaylaena Springwhisper
(1249235,9271,500,202,150,0,0,0,0,71091),
-- Gold Power Core; 249235 Kaylaena Springwhisper
(1249235,12584,1000,202,150,0,0,0,0,71091),
-- Solid Blasting Powder; 249235 Kaylaena Springwhisper
(1249235,12585,1000,202,175,0,0,0,0,71091),
-- Solid Dynamite; 249235 Kaylaena Springwhisper
(1249235,12586,1000,202,175,0,0,0,0,71091),
-- Mithril Tube; 249235 Kaylaena Springwhisper
(1249235,12589,1300,202,195,0,0,0,0,71091),
-- Gyromatic Micro-Adjustor; 249235 Kaylaena Springwhisper
(1249235,12590,1000,202,175,0,0,0,0,71091),
-- Unstable Trigger; 249235 Kaylaena Springwhisper
(1249235,12591,1500,202,200,0,0,0,0,71091),
-- Fire Goggles; 249235 Kaylaena Springwhisper
(1249235,12594,1600,202,205,0,0,0,0,71091),
-- Mithril Blunderbuss; 249235 Kaylaena Springwhisper
(1249235,12595,1600,202,205,0,0,0,0,71091),
-- Hi-Impact Mithril Slugs; 249235 Kaylaena Springwhisper
(1249235,12596,1700,202,210,0,0,0,0,71091),
-- Mithril Casing; 249235 Kaylaena Springwhisper
(1249235,12599,1800,202,215,0,0,0,0,71091),
-- Mithril Frag Bomb; 249235 Kaylaena Springwhisper
(1249235,12603,1800,202,215,0,0,0,0,71091),
-- Rose Colored Goggles; 249235 Kaylaena Springwhisper
(1249235,12618,2200,202,230,0,0,0,0,71091),
-- Hi-Explosive Bomb; 249235 Kaylaena Springwhisper
(1249235,12619,2400,202,235,0,0,0,0,71091),
-- Mithril Gyro-Shot; 249235 Kaylaena Springwhisper
(1249235,12621,2800,202,245,0,0,0,0,71091),
-- Green Lens; 249235 Kaylaena Springwhisper
(1249235,12622,2800,202,245,0,0,0,0,71091),
-- Artisan Engineer; 249235 Kaylaena Springwhisper
(1249235,12656,50000,202,200,0,0,0,35,71091),
-- Mechanical Repair Kit; 249235 Kaylaena Springwhisper
(1249235,15255,1500,202,200,0,0,0,0,71091),
-- Salt Shaker; 249235 Kaylaena Springwhisper
(1249235,19567,4000,202,250,0,0,0,0,71091),
-- Dense Blasting Powder; 249235 Kaylaena Springwhisper
(1249235,19788,4000,202,250,0,0,0,0,71091),
-- Dense Dynamite; 249235 Kaylaena Springwhisper
(1249235,23070,5000,202,250,0,0,0,0,71091),
-- Reagent Bot; 249235 Kaylaena Springwhisper
(1249235,1230656,100,202,20,0,0,0,0,71091),
-- Sandpaper; 249235 Kaylaena Springwhisper
(1249235,1249634,500,202,120,0,0,0,0,71091);
