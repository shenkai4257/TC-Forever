-- Riverglades 95642 Abominable Magics: the Crystal Catalyst's credit comes from a spell script. The quest has live's FlagsEx
-- 0x4000 (QUEST_FLAGS_EX_NO_CREDIT_FOR_PROXY): a kill credit that names no creature does not count. The SmartAI credit rows of
-- 2026_12_03_40 (CALL_KILLEDMONSTER to the invoker or its party) name none, so no hit ever counted (dev test rgevent-1203-r4:
-- Circles vanished, 0 of 25). classic_spell_forever_crystal_catalyst on Channeling 1287557 now gives the credit with the hit
-- creature: a Circle 3 to the caster, an untapped Ritualist or Brute 1 to the caster and his group. SmartAI keeps the rest:
-- the Circle vanishes, a Ritualist or Brute gets Tapped (its condition "not Tapped yet" stays on row 90).
DELETE FROM `spell_script_names` WHERE `spell_id`=1287557 AND `ScriptName`='classic_spell_forever_crystal_catalyst';
INSERT INTO `spell_script_names` (`spell_id`,`ScriptName`) VALUES (1287557,'classic_spell_forever_crystal_catalyst');
DELETE FROM `smart_scripts` WHERE `entryorguid`=262006 AND `source_type`=0 AND `id` IN (90,91,92,93);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,
    `event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,
    `action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,`action_param_string`,`target_type`,`target_param1`,
    `target_param2`,`target_param3`,`target_param4`,`target_param_string`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(262006,0,90,0,'',8,0,100,0,1287557,0,0,0,0,'',41,0,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Twilight Ritual Circle - Hit by Channeling (catalyst) - Vanish (back after its respawn time; credit: spell script)');
DELETE FROM `smart_scripts` WHERE `entryorguid` IN (262169,261711) AND `source_type`=0 AND `id`=91;
UPDATE `smart_scripts` SET `link`=0 WHERE `entryorguid` IN (262169,261711) AND `source_type`=0 AND `id`=90;
