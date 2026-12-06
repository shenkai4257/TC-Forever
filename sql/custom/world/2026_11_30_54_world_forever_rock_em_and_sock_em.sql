-- Rock 'em and Sock 'em 96067 (Riverglades, BUGS-ALL 470): nobody offered it. Dev had no starter, no ender and no objectives
-- (PC read q96067-1130). EG Link (CC BY 4.0, builds 70938-71139): Sleebo Fizzlespout 263367 offers and takes it; the quest has no
-- objectives and flags 0x300003 (fail on death, completed by an event, a spell on accept and on hand-in); its credit came next to
-- G45-B4G 263369 (-8053.6 -5195.9 and two more); all 5 characters EG saw take it had done Gaseous Gold 96063 first, and Sleebo's
-- text powers G45 "with the gas you've collected". Texts are live's (questCache, EG).
-- INFERRED until a live capture of the fight (on the live wishlist): the fight itself. Live's accept spell is unknown, so here
-- accepting makes G45 hostile for 2 minutes; at 15% health he stops, turns friendly again and completes the quest for players with
-- it within 40 yd (SmartAI action 152, allowed for event quests). He cannot drop below 5%. Only the two live flags we can honour
-- are set (fail on death, event completion); the spell flags stay off with no spell to cast. Safe to run again.

-- The quest
UPDATE `quest_template` SET `Flags` = (`Flags` | 0x3) & ~0x300000,
    `QuestDescription` = 'You may have noticed my mechanical companion here, G45-B4G. Whirlin'' around in that burlap chest of his is the one, and only, working prototype of my gas-powered engine.$B$BI figure it''s in need of some stress testing. How''d you like to take him on in a fight? I can power him up with the gas you''ve collected.$B$BOh, and don''t worry about hurting him. He can''t feel a thing!',
    `LogDescription` = 'Help Sleebo test his creation.',
    `AreaDescription` = 'Fight G45-B4G in a stress test of Sleebo''s engine.'
WHERE `ID` = 96067;
DELETE FROM `quest_objectives` WHERE `QuestID` = 96067;
INSERT INTO `quest_template_addon` (`ID`, `PrevQuestID`) SELECT 96067, 96063 FROM `quest_template` WHERE `ID` = 96067
    ON DUPLICATE KEY UPDATE `PrevQuestID` = 96063;
DELETE FROM `quest_offer_reward` WHERE `ID` = 96067;
INSERT INTO `quest_offer_reward` (`ID`, `Emote1`, `Emote2`, `Emote3`, `Emote4`, `EmoteDelay1`, `EmoteDelay2`, `EmoteDelay3`, `EmoteDelay4`, `RewardText`, `VerifiedBuild`)
SELECT 96067, 0, 0, 0, 0, 0, 0, 0, 0, 'Dang, the two of you really went at it! Couldn''t have asked for a better show, and I got some great notes to boot.$B$BI''ll fix up ol'' G45 here and make some changes to the engine. He''ll be ready to go again in no time.$B$BTest, tweak, test, tweak. Such is the life of a great inventor.', 71139
FROM `quest_template` WHERE `ID` = 96067;
DELETE FROM `creature_queststarter` WHERE `quest` = 96067;
DELETE FROM `creature_questender` WHERE `quest` = 96067;
INSERT INTO `creature_queststarter` (`id`, `quest`) SELECT 263367, 96067 FROM `quest_template` WHERE `ID` = 96067;
INSERT INTO `creature_questender` (`id`, `quest`) SELECT 263367, 96067 FROM `quest_template` WHERE `ID` = 96067;
UPDATE `creature_template` SET `npcflag` = `npcflag` | 2 WHERE `entry` = 263367;

-- The fight (INFERRED, see above)
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` IN (263367, 263369) AND `ScriptName` = '';
DELETE FROM `smart_scripts` WHERE `entryorguid` = 263367 AND `source_type` = 0 AND `id` = 10;
DELETE FROM `smart_scripts` WHERE `entryorguid` = 263369 AND `source_type` = 0 AND `id` BETWEEN 0 AND 4;
DELETE FROM `smart_scripts` WHERE `entryorguid` = 26336900 AND `source_type` = 9;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `Difficulties`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`,
    `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `event_param_string`, `action_type`, `action_param1`, `action_param2`,
    `action_param3`, `action_param4`, `action_param5`, `action_param6`, `action_param7`, `action_param_string`, `target_type`, `target_param1`,
    `target_param2`, `target_param3`, `target_param4`, `target_param_string`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(263367, 0, 10, 0, '', 19, 0, 100, 0, 96067, 0, 0, 0, 0, '', 45, 1, 1, 0, 0, 0, 0, 0, '', 19, 263369, 40, 0, 0, '', 0, 0, 0, 0, 'Sleebo Fizzlespout - On quest Rock ''em and Sock ''em accepted - Set data 1 1 on G45-B4G'),
(263369, 0, 0, 0, '', 38, 0, 100, 0, 1, 1, 0, 0, 0, '', 80, 26336900, 0, 2, 0, 0, 0, 0, '', 1, 0, 0, 0, 0, '', 0, 0, 0, 0, 'G45-B4G - On data 1 1 - Run stress test'),
(263369, 0, 1, 2, '', 2, 0, 100, 0, 0, 15, 0, 0, 0, '', 152, 96067, 0, 0, 0, 0, 0, 0, '', 17, 0, 40, 0, 0, '', 0, 0, 0, 0, 'G45-B4G - At 15% health - Complete Rock ''em and Sock ''em for players within 40 yd'),
(263369, 0, 2, 3, '', 61, 0, 100, 0, 0, 0, 0, 0, 0, '', 2, 0, 0, 0, 0, 0, 0, 0, '', 1, 0, 0, 0, 0, '', 0, 0, 0, 0, 'G45-B4G - Linked - Back to his own faction'),
(263369, 0, 3, 0, '', 61, 0, 100, 0, 0, 0, 0, 0, 0, '', 24, 0, 0, 0, 0, 0, 0, 0, '', 1, 0, 0, 0, 0, '', 0, 0, 0, 0, 'G45-B4G - Linked - Evade'),
(263369, 0, 4, 0, '', 25, 0, 100, 0, 0, 0, 0, 0, 0, '', 42, 0, 5, 0, 0, 0, 0, 0, '', 1, 0, 0, 0, 0, '', 0, 0, 0, 0, 'G45-B4G - On reset - Cannot drop below 5% health'),
(26336900, 9, 0, 0, '', 0, 0, 100, 0, 0, 0, 0, 0, 0, '', 2, 14, 0, 0, 0, 0, 0, 0, '', 1, 0, 0, 0, 0, '', 0, 0, 0, 0, 'G45-B4G - Stress test - Turn hostile'),
(26336900, 9, 1, 0, '', 0, 0, 100, 0, 120000, 120000, 0, 0, 0, '', 2, 0, 0, 0, 0, 0, 0, 0, '', 1, 0, 0, 0, 0, '', 0, 0, 0, 0, 'G45-B4G - Stress test - After 2 minutes back to his own faction');
