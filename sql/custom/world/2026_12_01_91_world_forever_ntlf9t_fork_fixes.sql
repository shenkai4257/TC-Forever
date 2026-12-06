-- Fixes from ntlf9t's ForeverCore fork (github.com/ntlf9t/ForeverCore, branch forever-bots, GPL-2.0; found by ntlf9t and wuxian), written
-- here as our rows with their credit. Safe to run again.

-- 1. The Lich, Ras Frostwhisper 5466 (their 4ae8f3a5): Magistrate Marduke 11286 carried Shroud of Death 10848 (the spirit healer's
--    ghost aura), so living players could not see the quest giver. Wowhead WoW Forever lists him as giver and turn-in of 5466.
--    His other aura (17622) stays.
UPDATE `creature_template_addon` SET `auras`='17622' WHERE `entry`=11286 AND `auras`='10848 17622';

-- 2. Kirtonos the Herald 10506 (their 10a45288): the engage event 4 s after the brazier summon (2026_10_16_12) set him aggressive but
--    left him immune to players, so he could not be hit. The same event now also clears that immunity.
UPDATE `smart_scripts` SET `link`=14 WHERE `entryorguid`=10506 AND `source_type`=0 AND `id`=13 AND `action_type`=8;
DELETE FROM `smart_scripts` WHERE `entryorguid`=10506 AND `source_type`=0 AND `id`=14;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,
    `event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,
    `action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,
    `target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(10506,0,14,0,'',61,0,100,0,0,0,0,0,0,'',144,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Kirtonos the Herald - Linked - No longer immune to players');

-- 4. Stormwind Rendezvous 6402 (their 3dcd8652): Wowhead WoW Forever lists Squire Rowe 17804 as a second turn-in next to Reginald
--    Windsor, whose summon can fail or vanish on a reload. Rowe takes it now (his script shows the quest menu).
UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry`=17804;
DELETE FROM `creature_questender` WHERE `id`=17804 AND `quest`=6402;
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (17804,6402,0);
