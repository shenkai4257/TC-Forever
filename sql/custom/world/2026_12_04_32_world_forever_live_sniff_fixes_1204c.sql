-- WoW Forever live realm: fixes from two of Karrz's live captures on Horde characters (client 1.60.1.71139, enUS):
--    the capture of 3 December 2026 20:48 (Badlands, Kargath, Swamp of Sorrows, Stranglethorn) and
--    dump_1.60.1.71139_2026-12-04_16-19-12.pkt (Orgrimmar, Undercity, Feralas, Swamp of Sorrows, Burning Steppes, Stratholme, Maraudon).
-- Only what live showed and our world lacks or has differently. Safe to run again.

-- 1. Creature factions live sends (FactionTemplate in the create packets; every kind here was seen with one value only, standing in the
--    world, not summoned, charmed or created by anyone). Pets, totems and companions are left out (they take their owner's faction).
--    Several Riverglades rows only had a stand-in faction until a capture showed the real one (see 2026_11_09_43 and 2026_11_10_71).
-- Private Thorsen (Stranglethorn), ours 123
UPDATE `creature_template` SET `faction`=42 WHERE `entry`=738;
-- Kurzen's Agent (Stranglethorn), ours 35; its SmartAI still switches it to 46 on data set
UPDATE `creature_template` SET `faction`=43 WHERE `entry`=775;
-- Undercity Guardian, ours 68
UPDATE `creature_template` SET `faction`=71 WHERE `entry`=5624;
-- Elmpaw, ours 17
UPDATE `creature_template` SET `faction`=44 WHERE `entry`=248299;
-- Mangled Corpse, ours 16 (hostile)
UPDATE `creature_template` SET `faction`=94 WHERE `entry`=255831;
-- Gorg, Kreza Darkthorn, Grik, Maka, Naluk, ours 68
UPDATE `creature_template` SET `faction`=29 WHERE `entry` IN (256655,256657,256673,260343,261313);
-- Twilight Fanatic, Twilight Champion, Executioner Morg, ours 14
UPDATE `creature_template` SET `faction`=16 WHERE `entry` IN (256795,256799,256891);
-- Farholde Scout, ours 16 (hostile)
UPDATE `creature_template` SET `faction`=774 WHERE `entry`=256904;
-- Rog'mar Scout, ours 16 (hostile)
UPDATE `creature_template` SET `faction`=33 WHERE `entry`=257450;
-- Sergeant Riftan (ours 12) and Farholde Lookout (ours 7)
UPDATE `creature_template` SET `faction`=3657 WHERE `entry` IN (258023,258686);
-- Farmer Elbrim, ours 35
UPDATE `creature_template` SET `faction`=3658 WHERE `entry`=258697;
-- Auctioneer Quickcoin, ours 35
UPDATE `creature_template` SET `faction`=120 WHERE `entry`=258878;
-- Crag'rog (ours 35) and Ogre Miner (ours 29)
UPDATE `creature_template` SET `faction`=3609 WHERE `entry` IN (260993,260995);
-- Brinescale Skirmisher, ours 16
UPDATE `creature_template` SET `faction`=74 WHERE `entry`=262397;
-- Cinderscale Whelp (16) and Cinderscale Warrior (103), ours 38 for both
UPDATE `creature_template` SET `faction`=16 WHERE `entry`=262473;
UPDATE `creature_template` SET `faction`=103 WHERE `entry`=262477;
-- Tan'jani, ours 29
UPDATE `creature_template` SET `faction`=126 WHERE `entry`=263190;
-- Carnivorous Weed, ours 16
UPDATE `creature_template` SET `faction`=14 WHERE `entry`=269175;
-- Mus'hale, ours 73
UPDATE `creature_template` SET `faction`=104 WHERE `entry`=269647;
-- Lakeshire Protector, ours 16 (hostile to everyone)
UPDATE `creature_template` SET `faction`=11 WHERE `entry`=275075;
-- Enraged Stonard Grunt, ours 16 (hostile to everyone)
UPDATE `creature_template` SET `faction`=85 WHERE `entry`=275088;
-- Mistmantle Prowler, ours 21
UPDATE `creature_template` SET `faction`=24 WHERE `entry`=276246;
-- Lightning, ours 16
UPDATE `creature_template` SET `faction`=35 WHERE `entry`=276247;
-- Alyz, ours 29
UPDATE `creature_template` SET `faction`=68 WHERE `entry`=277639;

-- 2. Blood and Thunder 98325 (Warlord Goretooth, Kargath): live quest emotes.
DELETE FROM `quest_details` WHERE `ID`=98325;
INSERT INTO `quest_details` (`ID`,`Emote1`,`Emote2`,`Emote3`,`Emote4`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`EmoteDelay4`,`VerifiedBuild`) VALUES
(98325,1143,1143,1144,0,0,0,0,0,71139);
UPDATE `quest_offer_reward` SET `Emote1`=1143 WHERE `ID`=98325;

-- 3. Stonard (Swamp of Sorrows): two Enraged Stonard Grunts and a Mangled Corpse live has and we never spawned.
DELETE FROM `creature_equip_template` WHERE `CreatureID`=275088;
INSERT INTO `creature_equip_template` (`CreatureID`,`ID`,`ItemID1`,`AppearanceModID1`,`ItemVisual1`,`ItemID2`,`AppearanceModID2`,`ItemVisual2`,`ItemID3`,`AppearanceModID3`,`ItemVisual3`,`VerifiedBuild`) VALUES
(275088,1,10612,0,0,0,0,0,0,0,0,71139);
-- Orc grunt models; the capture did not carry their size, so these are the usual orc male values.
INSERT IGNORE INTO `creature_model_info` (`DisplayID`,`BoundingRadius`,`CombatReach`,`DisplayID_Other_Gender`,`VerifiedBuild`) VALUES
(148090,0.372,1.5,0,71139),(148091,0.372,1.5,0,71139);
DELETE FROM `creature` WHERE `guid` BETWEEN 48176050 AND 48176052;
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`npcflag`,`unit_flags`,`unit_flags2`,`unit_flags3`,`ScriptName`,`StringId`,`VerifiedBuild`) VALUES
(48176050,275088,0,8,75,'0',0,0,0,-1,0,1,-10477.260,-3189.563,18.597,1.5882,300,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71139),
(48176051,275088,0,8,75,'0',0,0,0,-1,0,1,-10439.055,-3191.277,18.987,5.0964,300,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71139),
(48176052,255831,0,8,0,'0',0,0,0,-1,0,0,-10450.566,-2910.200,20.856,1.1809,300,0,0,NULL,0,NULL,NULL,NULL,NULL,'',NULL,71139);
