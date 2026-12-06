-- The Stockade: Hamhock (1717) casts Bloodlust on a living Defias Insurgent, as on live (dungeons thread, kit hamhock-1205).
-- Live (11-28 capture, encounter 2758): Bloodlust 6742 at 8.8 s and 17.4 s, both on an Insurgent (1715); Chain Lightning 421 at
-- 10.0 s. His SmartAI cast Bloodlust on himself. classic_npc_hamhock (classic_instance_the_stockade.cpp) keeps the same timers
-- and picks a living Insurgent near him. Safe to run again.

DELETE FROM `smart_scripts` WHERE `entryorguid`=1717 AND `source_type`=0;
UPDATE `creature_template` SET `AIName`='', `ScriptName`='classic_npc_hamhock' WHERE `entry`=1717;
