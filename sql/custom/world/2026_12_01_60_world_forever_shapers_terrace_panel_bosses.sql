-- WoW Forever: The Shaper's Terrace (map 3001) panel bosses and their texts, from Karrz's live clear of 1 December 2026 20:23
-- (client 1.60.1.71139, a full clear; sniff-1201-2023-facts):
--   Bolt, Cinder, Snowtalon and Vitrix have no standing spawn on live: each is a new creature that appears about 4 s after its
--   Archival Panel is used (yellow 672255 Bolt, fire 673520 Cinder, ice 672256 Snowtalon, green 650303 Vitrix). Our standing
--   spawns of them (2026_11_22_79, kept by 2026_11_25_82) go, with anything hung on them; the panels get the script that calls
--   them (classic_instance_shapers_terrace.cpp). Nanaya keeps her spawn (live: she appeared by her pillar with no panel used; what
--   calls her is not in the capture).
--   creature_text: the three arrival emotes, Tor'Rel's "%s becomes enraged!" (19.4 s into the fight) and Nanaya's two lines. The
--   capture gives their words, not their broadcast text ids or chat types: the emotes go as monster emotes heard over the whole map,
--   Nanaya's lines as yells; BroadcastTextId 0 except the common "%s becomes enraged!" (10677).
--   conditions: Nanaya's Energize 1290506-1290509 (TARGET_UNIT_NEARBY_ENTRY) each go at their crystal beside her pillar, Red Crystal
--   272457, Blue 272458, Green 272459, Yellow 272460 (the spell icons are the red, blue, green and yellow Qiraji crystals, and the
--   Energized she takes after red is the one before her Blast Wave, after blue the one before her Blizzard).
-- No guids. Safe to run again.

-- the four panel bosses: no standing spawn
DELETE `ca` FROM `creature_addon` `ca` JOIN `creature` `c` ON `c`.`guid` = `ca`.`guid`
  WHERE `c`.`map` = 3001 AND `c`.`id` IN (262081,261974,262297,272561);
DELETE `cf` FROM `creature_formations` `cf` JOIN `creature` `c` ON `c`.`guid` = `cf`.`leaderGUID` OR `c`.`guid` = `cf`.`memberGUID`
  WHERE `c`.`map` = 3001 AND `c`.`id` IN (262081,261974,262297,272561);
DELETE FROM `creature` WHERE `map` = 3001 AND `id` IN (262081,261974,262297,272561);

-- the panels call them
UPDATE `gameobject_template` SET `ScriptName` = 'classic_go_shapers_archival_panel' WHERE `entry` IN (672255,673520,672256,650303);

DELETE FROM `creature_text` WHERE `CreatureID` IN (262081,262297,272561,261811,261809);
INSERT INTO `creature_text` (`CreatureID`,`GroupID`,`ID`,`Text`,`Type`,`Language`,`Probability`,`Emote`,`Duration`,`Sound`,`SoundPlayType`,`BroadcastTextId`,`TextRange`,`comment`) VALUES
(262081,0,0,'The crackling of lightning echoes throughout the terrace.',16,0,100,0,0,0,0,0,3,'Bolt - arrival (live 1 Dec 2026)'),
(262297,0,0,'The cave rumbles as the intensity of the falling water increases.',16,0,100,0,0,0,0,0,3,'Snowtalon - arrival (live 1 Dec 2026)'),
(272561,0,0,'The sounds of crystals shattering give way to the rustling of the leaves.',16,0,100,0,0,0,0,0,3,'Vitrix - arrival (live 1 Dec 2026)'),
(261811,0,0,'%s becomes enraged!',16,0,100,0,0,0,0,10677,0,'Tor''Rel - Berserk (live 1 Dec 2026, 19.6 s)'),
(261809,0,0,'Assimilation protocol activated.',14,0,100,0,0,0,0,0,0,'Nanaya - appears (live 1 Dec 2026)'),
(261809,1,0,'Security breach detected in site K-001. Engagement protocols initiated.',14,0,100,0,0,0,0,0,0,'Nanaya - aggro (live 1 Dec 2026)');

-- Nanaya's Energize: each at its own crystal
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId` = 13 AND `SourceEntry` IN (1290506,1290507,1290508,1290509);
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`ConditionStringValue1`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(13,1,1290506,0,0,31,0,3,272457,0,'',0,0,0,'','Nanaya - Energize (red) at the Red Crystal'),
(13,1,1290507,0,0,31,0,3,272458,0,'',0,0,0,'','Nanaya - Energize (blue) at the Blue Crystal'),
(13,1,1290508,0,0,31,0,3,272459,0,'',0,0,0,'','Nanaya - Energize (green) at the Green Crystal'),
(13,1,1290509,0,0,31,0,3,272460,0,'',0,0,0,'','Nanaya - Energize (yellow) at the Yellow Crystal');
