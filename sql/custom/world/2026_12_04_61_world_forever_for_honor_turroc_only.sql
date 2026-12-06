-- For Honor (96822): the quest says to bring the weapons to Turroc in Razor Hill, and Turroc (266940) takes it. 2026_11_12_15
-- also made the Razor Hill Grunt (5953) an ender from one reported hand-in, so every one of the 35 grunts in Razor Hill offered
-- the turn-in. The grunt has no other quest: it goes back to a plain guard (gossip only, no quest flag).
DELETE FROM `creature_questender` WHERE `id`=5953 AND `quest`=96822;
UPDATE `creature_template` SET `npcflag`=`npcflag`&~2 WHERE `entry`=5953
    AND NOT EXISTS (SELECT 1 FROM `creature_queststarter` WHERE `id`=5953)
    AND NOT EXISTS (SELECT 1 FROM `creature_questender` WHERE `id`=5953);
