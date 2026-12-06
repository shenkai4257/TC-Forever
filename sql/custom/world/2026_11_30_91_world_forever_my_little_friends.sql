-- Forever quest 93176 My Little Friends (Swamp of Sorrows, level 35, min 25), and English names for three Forever NPCs.
-- Sources: EG Link Forever data (CC BY 4.0) builds 70888-71139: quest record, objectives, progress/complete texts, vendor list of
-- Amaryllis Webb 217412, catch spots; Questie (GPL-3) Forever and SoD data: kit contents (Bug Catching Net 213562, Field Guide 213563),
-- critter spawn spots, NPC names.
-- Amaryllis Webb 217412 (template + spawn) comes from world 2026_11_22_91; this file only adds what the quest needs and is safe to re-run.
-- The net casts Collect Specimen 434957, a plain dummy on the target, so each critter answers it with SmartAI: while the caster has 93176
-- incomplete, give them the specimen and despawn (respawn 2 min).

-- Quest
DELETE FROM `quest_template` WHERE `ID`=93176;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardItem1`,`RewardAmount1`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (93176,2,8,0,0,5,1.0,0,1.0,0,213565,36700160,0,0,0,18446744073709551615,280456,1,'My Little Friends','Use the items contained in the Entomology Starter Kit to find and catch an Arbor Tarantula, Hay Weevil Specimen, and a Flesh Picker.','Admiring my little menagerie, are you? They are my un-life''s work. I''ve spent countless hours studying them: their anatomy, their diets, even their social rituals.

Do you wish to join me in the hobby? Here, take this package. The notes and materials contained within should get you started. If you lose it, you''ll have to purchase another one from me for a small fee.','','',71139);
DELETE FROM `quest_objectives` WHERE `QuestID`=93176;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`Flags`,`Visible`,`Description`,`VerifiedBuild`) VALUES
(466283,93176,1,0,0,213566,1,0,1,NULL,71139),
(466284,93176,1,1,1,213568,1,0,1,NULL,71139),
(466285,93176,1,2,2,213567,1,0,1,NULL,71139);
DELETE FROM `quest_template_addon` WHERE `ID`=93176;
INSERT INTO `quest_template_addon` (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`) VALUES (93176,0,0,0);
DELETE FROM `quest_classic_money` WHERE `ID`=93176;
INSERT INTO `quest_classic_money` (`ID`,`RewardMoney`,`RewardMoneyMaxLevel`) VALUES (93176,3500,0);
DELETE FROM `quest_classic_level` WHERE `ID`=93176;
INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (93176,35,25,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=93176;
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (93176,2,35);
DELETE FROM `quest_request_items` WHERE `ID`=93176;
INSERT INTO `quest_request_items` (`ID`,`EmoteOnComplete`,`EmoteOnIncomplete`,`EmoteOnCompleteDelay`,`EmoteOnIncompleteDelay`,`CompletionText`,`VerifiedBuild`) VALUES (93176,0,0,0,0,'I must say, though, there''s nothing like the thrill of finding new specimens. I used to delight in scrounging for them through all manner of muck and grime, but I rarely get the opportunity these days.

In that sense, my little brood is both a blessing and a curse. Because they require so much attention, I cannot travel beyond the swamp.',70938);
DELETE FROM `quest_offer_reward` WHERE `ID`=93176;
INSERT INTO `quest_offer_reward` (`ID`,`Emote1`,`Emote2`,`Emote3`,`Emote4`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`EmoteDelay4`,`RewardText`,`VerifiedBuild`) VALUES (93176,0,0,0,0,0,0,0,0,'These are simply delightful! Look at the forelegs on this one! The coloring of this one''s carapace! Oh, and this one''s mandibles!

I didn''t take you for an entomologist, but you have quite a keen eye.

Please, take this. I think he might have taken a liking to you, and I''ve already catalogued this particular species.

Now, if you''ll excuse me, I must return to my research. You''ve given me much to study!',70938);
DELETE FROM `creature_queststarter` WHERE `quest`=93176;
DELETE FROM `gameobject_queststarter` WHERE `quest`=93176;
DELETE FROM `creature_questender` WHERE `quest`=93176;
DELETE FROM `gameobject_questender` WHERE `quest`=93176;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) SELECT 217412,93176,0 FROM `creature_template` WHERE `entry`=217412;
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) SELECT 217412,93176,0 FROM `creature_template` WHERE `entry`=217412;

-- Amaryllis Webb sells the kit again (live: gossip, merchant and quest giver; live gossip option 120702)
UPDATE `creature_template` SET `npcflag`=`npcflag`|131 WHERE `entry`=217412;
DELETE FROM `npc_vendor` WHERE `entry`=217412 AND `item`=213565 AND `type`=1;
INSERT INTO `npc_vendor` (`entry`,`slot`,`item`,`maxcount`,`incrtime`,`ExtendedCost`,`type`,`BonusListIDs`,`PlayerConditionID`,`IgnoreFiltering`,`VerifiedBuild`)
SELECT 217412,0,213565,0,0,0,1,NULL,0,0,70938 FROM `creature_template` WHERE `entry`=217412;
DELETE FROM `creature_template_gossip` WHERE `CreatureID`=217412 AND `MenuID`=93176000;
INSERT INTO `creature_template_gossip` (`CreatureID`,`MenuID`,`VerifiedBuild`)
SELECT 217412,93176000,0 FROM `creature_template` WHERE `entry`=217412
AND NOT EXISTS (SELECT 1 FROM (SELECT `CreatureID` FROM `creature_template_gossip` WHERE `CreatureID`=217412) AS g);
DELETE FROM `gossip_menu_option` WHERE `MenuID`=93176000;
INSERT INTO `gossip_menu_option` (`MenuID`,`GossipOptionID`,`OptionID`,`OptionNpc`,`OptionText`,`OptionBroadcastTextID`,`Language`,`Flags`,`ActionMenuID`,`ActionPoiID`,`GossipNpcOptionID`,`BoxCoded`,`BoxMoney`,`BoxText`,`BoxBroadcastTextID`,`SpellID`,`OverrideIconID`,`VerifiedBuild`)
SELECT 93176000,120702,0,1,'I wish to browse your wares.',4424,0,0,0,0,NULL,0,0,'',0,NULL,NULL,70938 FROM DUAL
WHERE EXISTS (SELECT 1 FROM `creature_template_gossip` WHERE `CreatureID`=217412 AND `MenuID`=93176000);

-- Entomology Starter Kit contents
DELETE FROM `item_loot_template` WHERE `Entry`=213565;
INSERT INTO `item_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES
(213565,0,213562,100,0,1,0,1,1,'Entomology Starter Kit - Bug Catching Net'),
(213565,0,213563,100,0,1,0,1,1,'Entomology Starter Kit - Field Guide');

-- Critters answer Collect Specimen 434957
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry` IN (217588,217589,217590) AND `AIName`='' AND `ScriptName`='';
DELETE FROM `smart_scripts` WHERE `entryorguid` IN (217588,217589,217590) AND `source_type`=0 AND `id` IN (0,1);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(217588,0,0,1,8,0,100,0,434957,0,0,0,0,56,213566,1,0,0,0,0,7,0,0,0,0,0,0,0,'Arbor Tarantula - On Collect Specimen hit - Give Arbor Tarantula Specimen'),
(217588,0,1,0,61,0,100,0,0,0,0,0,0,41,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Arbor Tarantula - Linked - Despawn'),
(217589,0,0,1,8,0,100,0,434957,0,0,0,0,56,213568,1,0,0,0,0,7,0,0,0,0,0,0,0,'Hay Weevil - On Collect Specimen hit - Give Hay Weevil Specimen'),
(217589,0,1,0,61,0,100,0,0,0,0,0,0,41,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Hay Weevil - Linked - Despawn'),
(217590,0,0,1,8,0,100,0,434957,0,0,0,0,56,213567,1,0,0,0,0,7,0,0,0,0,0,0,0,'Flesh Picker - On Collect Specimen hit - Give Flesh Picker Specimen'),
(217590,0,1,0,61,0,100,0,0,0,0,0,0,41,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Flesh Picker - Linked - Despawn');
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=22 AND `SourceGroup`=1 AND `SourceEntry` IN (217588,217589,217590) AND `SourceId`=0;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(22,1,217588,0,0,47,0,93176,8,0,0,0,0,'','Arbor Tarantula catch only while My Little Friends is incomplete'),
(22,1,217589,0,0,47,0,93176,8,0,0,0,0,'','Hay Weevil catch only while My Little Friends is incomplete'),
(22,1,217590,0,0,47,0,93176,8,0,0,0,0,'','Flesh Picker catch only while My Little Friends is incomplete');

-- Critter spawns: Questie spots, heights read on the dev realm with .playerbot groundz (lowest surface at or above the terrain)
DELETE FROM `creature` WHERE `guid` BETWEEN 48166100 AND 48166149;
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`npcflag`,`unit_flags`,`unit_flags2`,`unit_flags3`,`ScriptName`,`StringId`,`VerifiedBuild`) VALUES
(48166100,217588,0,0,0,'0',0,0,0,-1,0,0,-11951.50,-561.40,15.69,0.00,120,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,-1),
(48166101,217588,0,0,0,'0',0,0,0,-1,0,0,-11960.00,-574.10,16.99,0.00,120,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,-1),
(48166102,217588,0,0,0,'0',0,0,0,-1,0,0,-12104.70,-599.70,15.08,0.00,120,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,-1),
(48166103,217588,0,0,0,'0',0,0,0,-1,0,0,-11994.10,-663.50,16.74,0.00,120,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,-1),
(48166104,217588,0,0,0,'0',0,0,0,-1,0,0,-12002.60,-663.50,19.98,0.00,120,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,-1),
(48166105,217588,0,0,0,'0',0,0,0,-1,0,0,-12113.20,-676.20,17.82,0.00,120,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,-1),
(48166106,217588,0,0,0,'0',0,0,0,-1,0,0,-12113.20,-689.00,19.64,0.00,120,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,-1),
(48166107,217588,0,0,0,'0',0,0,0,-1,0,0,-12147.20,-689.00,15.65,0.00,120,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,-1),
(48166108,217589,0,0,0,'0',0,0,0,-1,0,0,-814.90,-1968.30,34.25,0.00,120,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,-1),
(48166109,217589,0,0,0,'0',0,0,0,-1,0,0,-819.70,-1975.50,34.13,0.00,120,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,-1),
(48166110,217589,0,0,0,'0',0,0,0,-1,0,0,-762.10,-1982.70,34.59,0.00,120,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,-1),
(48166111,217589,0,0,0,'0',0,0,0,-1,0,0,-877.30,-2025.90,34.49,0.00,120,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,-1),
(48166112,217589,0,0,0,'0',0,0,0,-1,0,0,-1059.70,-2810.70,43.38,0.00,120,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,-1),
(48166113,217589,0,0,0,'0',0,0,0,-1,0,0,-1054.90,-2817.90,42.12,0.00,120,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,-1),
(48166114,217589,0,0,0,'0',0,0,0,-1,0,0,-1088.50,-2918.70,42.80,0.00,120,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,-1),
(48166115,217589,0,0,0,'0',0,0,0,-1,0,0,-1501.30,-3012.30,12.82,0.00,120,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,-1),
(48166116,217589,0,0,0,'0',0,0,0,-1,0,0,-1467.70,-3069.90,13.12,0.00,120,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,-1),
(48166117,217589,0,0,0,'0',0,0,0,-1,0,0,-1477.30,-3113.10,13.38,0.00,120,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,-1),
(48166118,217589,0,0,0,'0',0,0,0,-1,0,0,-1477.30,-3120.30,14.09,0.00,120,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,-1),
(48166119,217590,1,0,0,'0',0,0,0,-1,0,0,-1298.70,2030.40,51.15,0.00,120,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,-1),
(48166120,217590,1,0,0,'0',0,0,0,-1,0,0,-1226.70,1985.40,50.14,0.00,120,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,-1),
(48166121,217590,1,0,0,'0',0,0,0,-1,0,0,-1322.70,1985.40,50.15,0.00,120,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,-1),
(48166122,217590,1,0,0,'0',0,0,0,-1,0,0,-1286.70,1931.50,51.10,0.00,120,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,-1),
(48166123,217590,1,0,0,'0',0,0,0,-1,0,0,-1340.70,1922.50,50.14,0.00,120,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,-1),
(48166124,217590,1,0,0,'0',0,0,0,-1,0,0,-1262.70,1913.50,50.14,0.00,120,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,-1),
(48166125,217590,1,0,0,'0',0,0,0,-1,0,0,-1340.70,1913.50,50.19,0.00,120,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,-1),
(48166126,217590,1,0,0,'0',0,0,0,-1,0,0,-1292.70,1886.50,50.93,0.00,120,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,-1),
(48166127,217590,1,0,0,'0',0,0,0,-1,0,0,-1304.70,1877.50,50.17,0.00,120,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,-1),
(48166128,217590,1,0,0,'0',0,0,0,-1,0,0,-1286.70,1868.50,50.32,0.00,120,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,-1),
(48166129,217590,1,0,0,'0',0,0,0,-1,0,0,-1238.70,1859.50,52.95,0.00,120,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,-1),
(48166130,217590,1,0,0,'0',0,0,0,-1,0,0,-1250.70,1859.50,50.14,0.00,120,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,-1),
(48166131,217590,1,0,0,'0',0,0,0,-1,0,0,-1322.70,1850.60,51.07,0.00,120,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,-1),
(48166132,217590,1,0,0,'0',0,0,0,-1,0,0,-1400.60,1823.60,50.17,0.00,120,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,-1),
(48166133,217590,1,0,0,'0',0,0,0,-1,0,0,-1424.60,1805.60,50.14,0.00,120,5,0,NULL,1,NULL,NULL,NULL,NULL,'',NULL,-1);

-- English names (EG Link creature_details; Questie agrees) for NPCs the live sniffs gave only in Russian. Only touches rows that exist.
UPDATE `creature_template` SET `name`='Magister Falath',`femaleName`=NULL,`subname`='Quel''danil Lodge Emissary' WHERE `entry`=221827;
UPDATE `creature_template` SET `name`='Rallied Defender',`femaleName`=NULL,`subname`=NULL WHERE `entry`=275078;
UPDATE `creature_template` SET `name`='Daleco Leafbinder',`femaleName`=NULL,`subname`=NULL WHERE `entry`=277640;
