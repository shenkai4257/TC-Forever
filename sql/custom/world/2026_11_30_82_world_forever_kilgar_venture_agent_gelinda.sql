-- Quest targets that were never spawned, and one quest giver inside a rock (apennismightier's quest audit, 2026-11-29; BUGS-ALL 470).
-- 94890 Bring Me His Head (Riverglades, 46, Alliance) needs Overlord Kilgar 256881 for his head 265837 (drop row in 2026_11_20_81);
--   we had his template, no spawn. Live: EG Link (CC BY 4.0, github.com/JIVESCORP/eg-link-output-wowf, 71037 creatures.json) has
--   his kill at -7920.7 -3184.2 (Riverglades 26.65, 44.97), and Wowhead Forever pins him 5 times at 25.7-26.8, 43.4-44.8; the quest:
--   he "hides deep within his keep". Height: the keep's ground floor, 182.54 by the dev realm's ground heights, where the Twilight
--   Corrupters beside him stand (the other surfaces there, 188-218, are the upper floors and roof). Wowhead comment 2026-11-14:
--   "Around a 3 minute respawn timer inside the main fortress", so 180 s.
-- 95326 The Big Payback (39, both) needs the Venture Co. Agent 260429 for Ruzzgot's Shipment 268810 (drop row in 2026_11_20_81).
--   Live: EG Link 71037 kill at -12036.5 -547.6 (Stranglethorn 43.38, 20.4), Wowhead pins 43.3-43.6, 20.2-20.5, and the comment
--   2026-11-17 "Spawned in the tiny house beside the lumbermill"; height 14.47 is that house's floor (terrain 12.24, roof 24.24).
--   Respawn: "the Venture Co. Agent has a 7 Minute respawn timer" (Wowhead comment 2026-11-09), so 420 s.
-- Gelinda Coppergleam 262399: our spawn stood in the rock (rock top 172.94 over the ground 168.46). Moved to her Wowhead Forever pin
--   (Riverglades 30.2, 69 = -8697.7 -3356.4) on the ground there (169.66), next to the Cinderscale Whelp at 169.98.
-- Orientations are not in the data. Safe to run again.

DELETE FROM `creature` WHERE `guid` IN (48163002,48163003);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`npcflag`,`unit_flags`,`unit_flags2`,`unit_flags3`,`ScriptName`,`StringId`,`VerifiedBuild`) VALUES
(48163002,256881,0,0,0,'0',0,0,0,-1,0,0,-7920.70,-3184.20,182.54,0,180,0,0,100,0,NULL,NULL,NULL,NULL,'',NULL,0),    -- Overlord Kilgar
(48163003,260429,0,0,0,'0',0,0,0,-1,0,0,-12036.50,-547.60,14.47,0,420,0,0,100,0,NULL,NULL,NULL,NULL,'',NULL,0);    -- Venture Co. Agent

-- Ruzzgot's Shipment: 2026_11_20_81 took Wowhead's 301 of 768 kills (39 %), which counts the killers without the quest too. EG Link's
-- quest-holder loot (71037 loot.json, npc 260429 with quest 95326 in the log) has it in every window, and the agent is the only
-- source with a 7 minute respawn, so it drops for every player on the quest.
UPDATE `creature_loot_template` SET `Chance`=100 WHERE `Item`=268810 AND `QuestRequired`=1
    AND `Entry` IN (SELECT `LootID` FROM `creature_template_difficulty` WHERE `Entry`=260429 AND `DifficultyID`=0);

UPDATE `creature` SET `position_x`=-8697.70, `position_y`=-3356.40, `position_z`=169.66 WHERE `guid`=47200046 AND `id`=262399;
