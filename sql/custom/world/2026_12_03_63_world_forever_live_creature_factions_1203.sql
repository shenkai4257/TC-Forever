-- Creature factions to live, from two live captures made on 3 December 2026 09:08 and 10:05 (client 1.60.1.71139, ruRU):
-- Stormwind, Elwynn Forest, Redridge Mountains and most of Riverglades (Farholde Keep, Meadowsbrook, Wheeler's Grange, Turner's
-- Logging Camp, Rog'mar, Powderfuse Port, the Bolder'ok ogres).
-- Live sends each creature's faction template in its values. 177 kinds that live showed as world spawns (not summoned) carry
-- a different faction in our data. Almost all of them are ESTIMATES that said so in their own header:
--  * 2026_11_10_71 (Riverglades town sides: "ESTIMATED until a sniff has the real faction ids"): Stormwind 11/12, Orgrimmar 29,
--    Booty Bay 120/121. Live uses Riverglades' own templates: Farholde 3657 (guards) / 3658 / 3659 (folk) / 3660, Powderfuse 3662
--    (bruisers) / 3663 (folk), Rog'mar 125. Same sides as our estimates (Farholde = Alliance, Rog'mar = Horde, Powderfuse = all),
--    but the reputation and the guards' help-calls are Riverglades' own.
--  * 2026_11_20_70 (EG Link templates, faction ESTIMATED from what players saw): e.g. Sentry Welgrin, Egan, Rivers and Tillman
--    and Reginald Holmsby were hostile (16) in our data, live has them on Farholde 3657 / 3660 (friendly to the Alliance).
--  * 2026_11_05_99 and the stock rows: Redridge gnolls and Mudfins, beasts (189 / 73 / 14 / 22 / 38), crafting vendors 3387 and
--    so on, all as live sends them.
-- All the factions used here exist in the client's FactionTemplate data.
-- Left out: 50 kinds live only showed summoned (pets, totems, companions, quest helpers: their faction comes from the
-- summoner), and Corporal Keeshan and the Lost Horse: live showed both on
-- the escortee faction (10 / 113), which is what an escort script sets while it runs, not their resting faction.
-- npcflag is NOT changed here (live differs for some, e.g. trainers that now open through gossip): that needs the menus checked.
-- Safe to run again.
-- 7: Farholde Steed 270310 (was 12)
UPDATE `creature_template` SET `faction`=7 WHERE `entry` IN (270310);
-- 11: Scout Bolain 260026 (was 12)
UPDATE `creature_template` SET `faction`=11 WHERE `entry` IN (260026);
-- 14: Trapclaw 260235 (was 16), Glade Viper 263307 (was 16)
UPDATE `creature_template` SET `faction`=14 WHERE `entry` IN (260235,263307);
-- 16: Roosting Duskbat 262037 (was 14)
UPDATE `creature_template` SET `faction`=16 WHERE `entry` IN (262037);
-- 18: Mudfin Oracle 258573 (was 14), Mudfin Warrior 258574 (was 14)
UPDATE `creature_template` SET `faction`=18 WHERE `entry` IN (258573,258574);
-- 19: Redridge Brute 255769 (was 14), Redridge Mystic 255770 (was 16), Redridge Trapper 255772 (was 16), Redridge Scout 255774 (was 11), Snargl 255906 (was 14)
UPDATE `creature_template` SET `faction`=19 WHERE `entry` IN (255769,255770,255772,255774,255906);
-- 22: Venomweb Spitter 270664 (was 16)
UPDATE `creature_template` SET `faction`=22 WHERE `entry` IN (270664);
-- 29: Grakna 255993 (was 68)
UPDATE `creature_template` SET `faction`=29 WHERE `entry` IN (255993);
-- 35: Pack Mule 256393 (was 12), Off-Duty Pack Mule 256399 (was 12), Steed 257699 (was 12), Spek 262284 (was 120), G45-B4G 263369 (was 29), Stalker 265190 (was 16), Dakotah 269682 (was 12), Selene 269684 (was 12), Katrixa 269687 (was 12), Horse 269691 (was 12), Luna 269697 (was 12), Aedamas 269698 (was 12)
UPDATE `creature_template` SET `faction`=35 WHERE `entry` IN (256393,256399,257699,262284,263369,265190,269682,269684,269687,269691,269697,269698);
-- 38: Coyote Prowler 259263 (was 16)
UPDATE `creature_template` SET `faction`=38 WHERE `entry` IN (259263);
-- 44: Matriarch Bristlefur 276189 (was 17)
UPDATE `creature_template` SET `faction`=44 WHERE `entry` IN (276189);
-- 55: Bertrand Ironbrow 260070 (was 12)
UPDATE `creature_template` SET `faction`=55 WHERE `entry` IN (260070);
-- 73: High Plains Buzzard 259269 (was 16), Low Plains Buzzard 263343 (was 16)
UPDATE `creature_template` SET `faction`=73 WHERE `entry` IN (259269,263343);
-- 85: Rog'mar Grunt 255996 (was 29)
UPDATE `creature_template` SET `faction`=85 WHERE `entry` IN (255996);
-- 125: Rog'mar Trainee 256749 (was 29), Rog'mar Poacher 259052 (was 29), Mosh'gra 259801 (was 16), Blademaster Kaijo 263071 (was 29), Rog'mar Shaman Initiate 271008 (was 16)
UPDATE `creature_template` SET `faction`=125 WHERE `entry` IN (256749,259052,259801,263071,271008);
-- 129: Brineshell Clacker 272313 (was 14), Brineshell Snapper 272315 (was 16)
UPDATE `creature_template` SET `faction`=129 WHERE `entry` IN (272313,272315);
-- 189: Mature Paletusk 255851 (was 7), Young Paletusk 258331 (was 7), Roving Tallstrider 263348 (was 7)
UPDATE `creature_template` SET `faction`=189 WHERE `entry` IN (255851,258331,263348);
-- 190: Farm Chicken 9256 (was 188), Pumpkin 278395 (was 16)
UPDATE `creature_template` SET `faction`=190 WHERE `entry` IN (9256,278395);
-- 474: Krix 260558 (was 120), Madam Swyndle 263326 (was 120), Mister Graphed 263384 (was 120)
UPDATE `creature_template` SET `faction`=474 WHERE `entry` IN (260558,263326,263384);
-- 3387: Tamelyn Aldridge 256389 (was 35), Marcy Baker 256390 (was 35), Elaine Compton 256391 (was 35), Nina Surefire 256729 (was 35), Stondry Darkhammer 256730 (was 35), Kalsey Sanden 256731 (was 35), Alynsia 256732 (was 35), Fritz Fizzle 256733 (was 35), Daniel Stitchsong 256734 (was 35), Mivin Shadowweave 256735 (was 35), Huey Sunnydale 256736 (was 35), Basket of Alchemy Goods 256738 (was 7), Crate of Blacksmithing Goods 256739 (was 7), Crate of Enchanting Supplies 256740 (was 7), Basket of Textile Supplies 256741 (was 7), Dianne Softstep 256742 (was 35)
UPDATE `creature_template` SET `faction`=3387 WHERE `entry` IN (256389,256390,256391,256729,256730,256731,256732,256733,256734,256735,256736,256738,256739,256740,256741,256742);
-- 3608: Bolder'ok Brute 255850 (was 45), Gorgegut 259988 (was 7)
UPDATE `creature_template` SET `faction`=3608 WHERE `entry` IN (255850,259988);
-- 3611: Komuk 259056 (was 16)
UPDATE `creature_template` SET `faction`=3611 WHERE `entry` IN (259056);
-- 3657: Lieutenant Prenish 256840 (was 11), Cavalry Scout Alturin 257079 (was 11), Cavalry Guard 257080 (was 11), Demar Brant 257558 (was 12), Watcher Fredericks 259051 (was 11), Watcher Cornelius 259352 (was 11), Cedric Dalton 259353 (was 12), Sentry Woods 260045 (was 11), Sentry Albright 260047 (was 11), Sentry Larsen 260048 (was 11), Sentry Hartley 260049 (was 11), Sentry Denning 260050 (was 11), Sentry Fleming 260051 (was 11), Sentry Gant 260052 (was 11), Sentry Shaw 260054 (was 11), Sentry Rigley 260055 (was 11), Sentry Brennan 260056 (was 11), Sentry Price 260060 (was 11), Lieutenant Maclan 260061 (was 11), Lieutenant Shelby 260062 (was 11), Sentry Gellin 260066 (was 11), Sentry Kalis 260067 (was 11), Sentry Drevan 260068 (was 11), Sentry Nolan 260075 (was 11), Sentry Wolthrup 260079 (was 11), Ember Bladewhisper 260080 (was 12), Sentry Childers 260860 (was 11), Sentry Welgrin 260861 (was 16), Sentry Egan 260862 (was 16), Sentry Rivers 260863 (was 16), Sentry Tillman 260864 (was 16), Diseased Soldier 263611 (was 12), Wounded Soldier 263614 (was 12), Sentry Bartley 269689 (was 11), Sentry Dallon 269692 (was 11), Sentry Munch 269693 (was 11), Cady Lloydriel 269695 (was 12), Thaddeus Brillyard 269699 (was 12), Justine Kai 270570 (was 12), Donald Armstrong 270571 (was 12), Interrogator Ravenwing 271007 (was 12), Corporal Twohig 271746 (was 11)
UPDATE `creature_template` SET `faction`=3657 WHERE `entry` IN (256840,257079,257080,257558,259051,259352,259353,260045,260047,260048,260049,260050,260051,260052,260054,260055,260056,260060,260061,260062,260066,260067,260068,260075,260079,260080,260860,260861,260862,260863,260864,263611,263614,269689,269692,269693,269695,269699,270570,270571,271007,271746);
-- 3658: Ashe Amberhall 257591 (was 12)
UPDATE `creature_template` SET `faction`=3658 WHERE `entry` IN (257591);
-- 3659: Woodworker 256433 (was 12), Halligan Turner 256438 (was 12), Gretchen Mayberry 257087 (was 12), Barracks Master Harlan 257595 (was 12), Curly 258935 (was 12), Hurley 258963 (was 12), Robbie Holmsby 259049 (was 12), Eleanor Holmsby 259050 (was 12), Alphonse Dumas 259250 (was 12), Melanie Sable 259287 (was 12), Farholde Laborer 259390 (was 12), Wheatley 259859 (was 12), Martha Wellsworth 259860 (was 12), Paige Armstrong 259861 (was 12), Cassandra Wheeler 259863 (was 12), Sister Rowland 262031 (was 12), Tessa Dawnbright 263089 (was 12), Gray Dawnbright 263120 (was 120), Brother Lowley 263613 (was 12), Penny Pinderton 268663 (was 12), Marcus 269683 (was 12), Matthew 269685 (was 12), Michael 269686 (was 12), Paul 269688 (was 12), Elizabeth 269690 (was 12), Emily 270572 (was 12), Burt Lazlo 271005 (was 12), Christina Von Stavern 271006 (was 12), Josh 271736 (was 12), Abbot Schuncke 271742 (was 12), Goren Grayfellow 272435 (was 12), Marla Bell 272437 (was 12), Samantha Wheeler 272641 (was 12), Miranda Turner 272646 (was 12)
UPDATE `creature_template` SET `faction`=3659 WHERE `entry` IN (256433,256438,257087,257595,258935,258963,259049,259050,259250,259287,259390,259859,259860,259861,259863,262031,263089,263120,263613,268663,269683,269685,269686,269688,269690,270572,271005,271006,271736,271742,272435,272437,272641,272646);
-- 3660: Meadowsbrook Farmhand 256383 (was 12), Reginald Holmsby 256410 (was 16), Turner's Mill Lumberjack 256434 (was 12), Farholde Scout 257926 (was 11), Farholde Priest 270667 (was 12)
UPDATE `creature_template` SET `faction`=3660 WHERE `entry` IN (256383,256410,256434,257926,270667);
-- 3662: Powderfuse Bruiser 255890 (was 121)
UPDATE `creature_template` SET `faction`=3662 WHERE `entry` IN (255890);
-- 3663: Grungle 255891 (was 120), Innkeeper Zizplink 255894 (was 120), Grizzek 255895 (was 120), Friz Frazzlespark 255897 (was 120), Brakkit 257292 (was 120), Lizi Pinchwhistle 257294 (was 120), Mika Darby 259766 (was 120), Wharfmaster Whizzbuzz 259961 (was 120), Fimbo Greasemitz 259962 (was 120), Argo Brinewhistle 260231 (was 120), Sadi 260359 (was 120), Thrash 260471 (was 120), Gritta Chumwater 260487 (was 120), Tallow Sparksocket 260525 (was 120), Jasper Geartoggle 260540 (was 120), Mizzy 260543 (was 120), Gilliwigs 260559 (was 120), Krikshank 260560 (was 120), Dina Mite 260561 (was 120), Melbin Powderfuse 260562 (was 120), Mia Tanglewrench 260563 (was 120), Rex Hardwire 260564 (was 120), Kor'gar 260565 (was 120), Fizzix Boomshot 260566 (was 120), Jazzle Cheapshot 260568 (was 120), Shady Smuggler 260569 (was 7), Stitch Pinwizzle 260570 (was 120), Sleebo Fizzlespout 263367 (was 35)
UPDATE `creature_template` SET `faction`=3663 WHERE `entry` IN (255891,255894,255895,255897,257292,257294,259766,259961,259962,260231,260359,260471,260487,260525,260540,260543,260559,260560,260561,260562,260563,260564,260565,260566,260568,260569,260570,263367);
