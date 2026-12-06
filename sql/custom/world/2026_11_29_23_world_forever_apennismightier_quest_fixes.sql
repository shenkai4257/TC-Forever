-- WoW Forever: quest fixes from apennismightier's own audit and fix bundle (Discord bug-report 2026-11-29/30, his
-- world-quest-audit.md and ForeverBots-QuestFixes), checked against our data and rewritten into our files. With thanks to
-- apennismightier. BUGS-ALL row 470. Safe to run again.
--
-- 91770 Bark Bite (Mount Hyjal, "Apply the poultice to Fraxinus", objective Fraxinus 248366 "Fraxinus soothed"). The start
--   item 247963 casts Herbal Soil Poultice 1246026 (client 70685: effect 0 apply aura 8, on a nearby creature of a given
--   entry). Nothing named that creature, and nothing gave the credit. The spell now targets Fraxinus, and he gives the credit
--   to the player whose poultice lands on him.
-- 93443 / 94895 Lost Shipping Crate (Alliance / Horde): both quests had their turn-in (255897) but no giver. The givers are
--   the two Lost Shipping Crate objects, 658116 and 658115 (quest giver objects with no quest of their own; QuestieDB
--   startedBy, as apennismightier found).
-- 96082 Doctor's Orderly: the Wounded Soldier 26361400 lay in his bed's frame (z 39.84, the bed's surface is 40.59 by
--   .playerbot groundz on the dev realm); apennismightier found him under it. Now on the bed.

DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=13 AND `SourceGroup`=1 AND `SourceEntry`=1246026;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,
    `ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(13,1,1246026,0,0,31,0,3,248366,0,0,0,0,'','Herbal Soil Poultice - effect 0 on Fraxinus (Bark Bite 91770)');
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=248366 AND `ScriptName`='';
DELETE FROM `smart_scripts` WHERE `entryorguid`=248366 AND `source_type`=0 AND `id`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,
    `event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,
    `action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,
    `target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(248366,0,0,0,'',8,0,100,0,1246026,0,0,0,0,'',33,248366,0,0,0,0,0,0,'',7,0,0,0,0,'',0,0,0,0,'Fraxinus - On spell hit Herbal Soil Poultice - Quest credit Fraxinus soothed (Bark Bite 91770)');

DELETE FROM `gameobject_queststarter` WHERE `quest` IN (93443,94895);
INSERT INTO `gameobject_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (658116,93443,0),(658115,94895,0);

UPDATE `creature` SET `position_z`=40.59 WHERE `guid`=26361400 AND `id`=263614;
