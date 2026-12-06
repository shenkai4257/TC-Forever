-- Ott's Masterwork 95125 (lin, Discord bug-report 2026-11-29, row 465): "Watch as Ott forges your blade" was done the moment Ott's
-- gossip opened (smart_scripts 3539 id 0 cast the credit spell on gossip hello), with no forging at all. Wowhead (WoW Forever,
-- quest=95125): "Please, stand back so that I may begin the forging process"; the one comment: "You basically stand there while he
-- forges the weapon". Now, when the quest is accepted, Ott (3539, Tarren Mill) works at the anvil (EMOTE_STATE_WORK_SMITH) for 10
-- seconds and then casts the credit, Watch Ott craft the blade credit 1282264 (SpellEffect: kill credit 259966 to the players around
-- him). A player who still has the quest open (Ott was fighting, or the player left) starts the forging again by talking to him.
-- INFERRED: no sniff of the scene exists; the 10 seconds and the emote are ours. Safe to run again.
DELETE FROM `smart_scripts` WHERE `entryorguid`=3539 AND `source_type`=0 AND `id` IN (0,1);
DELETE FROM `smart_scripts` WHERE `entryorguid`=353900 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,
    `event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,
    `action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,
    `target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(3539,0,0,0,'',19,0,100,0,95125,0,0,0,0,'',80,353900,1,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Ott - On quest accepted (Ott''s Masterwork) - Start the forging'),
(3539,0,1,0,'',64,0,100,0,0,0,0,0,0,'',80,353900,1,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Ott - On gossip hello with Ott''s Masterwork open - Start the forging'),
(353900,9,0,0,'',0,0,100,0,0,0,0,0,0,'',17,613,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Ott - Forging - Work at the anvil'),
(353900,9,1,0,'',0,0,100,0,10000,10000,0,0,0,'',17,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Ott - Forging - Stop working'),
(353900,9,2,0,'',0,0,100,0,0,0,0,0,0,'',11,1282264,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Ott - Forging - Cast Watch Ott craft the blade credit');
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=22 AND `SourceGroup`=2 AND `SourceEntry`=3539 AND `SourceId`=0;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,
    `ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(22,2,3539,0,0,47,0,95125,8,0,0,0,0,'','Ott - forge again on gossip hello only while Ott''s Masterwork is open and not complete');
