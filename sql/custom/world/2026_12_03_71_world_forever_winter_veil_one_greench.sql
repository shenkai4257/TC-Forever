-- WoW Forever: one Abominable Greench 13602 at a time in Alterac Mountains during the Feast of Winter Veil.
-- 2026_10_17_53 brought five VMaNGOS spawn points for him (20089424, 20090379, 20091750-20091752) as five separate event
-- spawns, so all five stood in the hills at once. They become one pool (one up, at a random spot of the five), and the pool,
-- not the five creatures, belongs to event 2. Pool 48174000 (winter veil block 48174000-48174099). Running it again changes
-- nothing.
DELETE FROM `game_event_creature` WHERE `guid` IN (20089424, 20090379, 20091750, 20091751, 20091752);
DELETE FROM `game_event_pool` WHERE `pool_entry` = 48174000;
DELETE FROM `pool_members` WHERE `type` = 0 AND `spawnId` IN (20089424, 20090379, 20091750, 20091751, 20091752);
DELETE FROM `pool_template` WHERE `entry` = 48174000;
INSERT INTO `pool_template` (`entry`, `max_limit`, `description`) VALUES
(48174000, 1, 'Alterac Mountains - The Abominable Greench, one of five spots (Feast of Winter Veil)');
INSERT INTO `pool_members` (`type`, `spawnId`, `poolSpawnId`, `chance`, `description`) VALUES
(0, 20089424, 48174000, 0, 'The Abominable Greench'),
(0, 20090379, 48174000, 0, 'The Abominable Greench'),
(0, 20091750, 48174000, 0, 'The Abominable Greench'),
(0, 20091751, 48174000, 0, 'The Abominable Greench'),
(0, 20091752, 48174000, 0, 'The Abominable Greench');
INSERT INTO `game_event_pool` (`eventEntry`, `pool_entry`) VALUES
(2, 48174000);
-- all five spots respawn after 10 minutes like the four later VMaNGOS points (the first one had 3)
UPDATE `creature` SET `spawntimesecs` = 600 WHERE `guid` = 20089424 AND `id` = 13602;
