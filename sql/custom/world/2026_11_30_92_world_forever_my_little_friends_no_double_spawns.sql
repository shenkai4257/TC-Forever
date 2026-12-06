-- Follow-up to 2026_11_30_91 (My Little Friends): its 34 critter spawns double up the Everlake import's spawns of the same
-- critters (2026_11_29_50, guids 920095000-920095034, the same Questie/Wowhead spots). Keep Everlake's and remove ours, per creature,
-- only where Everlake's spawns of that creature are there. The catch SmartAI from 2026_11_30_91 stays. Safe to run again.
DELETE FROM `creature` WHERE `guid` BETWEEN 48166100 AND 48166149 AND `id` IN (
  SELECT `id` FROM (SELECT DISTINCT `id` FROM `creature` WHERE `guid` BETWEEN 920095000 AND 920095034 AND `id` IN (217588,217589,217590)) AS `everlake`);
