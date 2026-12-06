-- Riverglades (WoW Forever): three quests whose item works on live but gave no credit here (apennismightier, Discord bug-report
-- 2026-11-29, BUGS-ALL row 470: "a lot of quests would not progress", with a data audit of the zone).
-- What each quest item does is read from the 1.60 client (ItemXItemEffect, ItemEffect, SpellEffect, SpellMisc, SpellDuration 70685):
--
-- 96082 Doctor's Orderly (Brother Lowley 263613): "Bandage up 3 Wounded Soldiers". The Bandages 272126 cast Apply Bandage 1290242
--   (1.5 s cast on a friendly target), whose only effect takes the soldier's Bleeding 1290240 (dummy aura, no end) away. The credit
--   is the client's "[DNT] Wounded Soldier Quest Dummy" 1290241 (kill credit 263614), a spell nothing of ours cast. The soldier
--   now bleeds from spawn, casts 1290241 on whoever bandaged him, and leaves 3 s later, back bleeding after 30 s.
-- 94481 A Serving of Strength (Gorg 256655): "feed our trainees". Hearty Stew 265066 casts Hearty Stew 1273312, a dummy on any
--   unit; the trainee's side is the 30 s Hearty Stew aura 1273320. No credit spell for 256749 is in the client data, so the
--   trainee gives the credit itself; a trainee still eating (has 1273320) gives none, as one bowl feeds one trainee.
-- 95955 Stick 'Em (Tan'jani 263190): "Impale 10 Freshwater Crocolisks". Makeshift Stickin' Spear 271639 fires Impaled 1289250
--   (30 s bleed on the crocolisk). The live objective (EG Link 71037 quest record) counts 263190; nothing gave it. The
--   crocolisk 259046 now gives that credit when the spear's bleed lands on it. Plain kills give none, as on live.
-- Safe to run again: every row is replaced by key.

-- 96082: the Wounded Soldier bleeds from spawn
DELETE FROM `creature_template_addon` WHERE `entry`=263614;
INSERT INTO `creature_template_addon` (`entry`,`PathId`,`mount`,`MountCreatureID`,`StandState`,`AnimTier`,`VisFlags`,`SheathState`,`PvPFlags`,`emote`,
  `aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES
(263614,0,0,0,0,0,0,1,0,0,0,0,0,0,'1290240');

UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry` IN (263614,259046) AND `ScriptName`='';

DELETE FROM `smart_scripts` WHERE `entryorguid`=263614 AND `source_type`=0 AND `id` IN (0,1);
DELETE FROM `smart_scripts` WHERE `entryorguid`=256749 AND `source_type`=0 AND `id` IN (1,2);
DELETE FROM `smart_scripts` WHERE `entryorguid`=259046 AND `source_type`=0 AND `id`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,
    `event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,
    `action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,
    `target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(263614,0,0,1,'',8,0,100,0,1290242,0,5000,5000,0,'',11,1290241,2,0,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'Wounded Soldier - On spell hit Apply Bandage - Cast Wounded Soldier Quest Dummy (credit 263614) on the bandager'),
(263614,0,1,0,'',61,0,100,0,0,0,0,0,0,'',41,3000,30,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Wounded Soldier - Linked - Leave in 3 s, back (bleeding) in 30 s'),
(256749,0,1,2,'',8,0,100,0,1273312,0,0,0,0,'',11,1273320,2,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Rog''mar Trainee - On spell hit Hearty Stew (not already eating) - Eat (Hearty Stew 1273320, 30 s)'),
(256749,0,2,0,'',61,0,100,0,0,0,0,0,0,'',33,256749,0,0,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'Rog''mar Trainee - Linked - Quest credit Rog''mar Trainee fed (A Serving of Strength 94481)'),
(259046,0,0,0,'',8,0,100,0,1289250,0,0,0,0,'',33,263190,0,0,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'Freshwater Crocolisk - On spell hit Impaled (Makeshift Stickin'' Spear) - Quest credit Freshwater Crocolisk impaled (Stick ''Em 95955)');

-- 94481: a trainee still eating gives no second credit (smart event 256749 id 1: the trainee has no Hearty Stew 1273320)
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=22 AND `SourceGroup`=2 AND `SourceEntry`=256749 AND `SourceId`=0;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,
    `ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(22,2,256749,0,0,1,1,1273320,0,0,1,0,0,'','Rog''mar Trainee - fed only when not already eating Hearty Stew');
