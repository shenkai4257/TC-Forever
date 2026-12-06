-- WoW Forever: live health multipliers for 19 more Forever creatures, from Everlake's world data
-- (buildthehomelab/wow-everlake-world-data 2026_11_29_111, GPL-3.0, used with credit and thanks). Their row log table is temporary here.

-- Forever creatures still at the import default health multiplier (1.0) where live has another.
-- 2026_11_29_111_world_everlake_creature_health_on_live_2.sql: written by hand, not tried in game (2026-11-29).
--
-- A second pass after 2026_11_28_119. Checked again on the PTR: the 849 vanilla creature-levels EG Link recorded still
-- match live (median 1.00), and of the 2,025 spawned Forever creatures with an Icy Veins health multiplier, every one at
-- 1.0 now matches live except Rumbler 248463 (Elwynn), whose spawns came in with 2026_11_28_110 after that pass ran
-- (live 1.15). The rest that differ (83) are the realm's tuned values that 119 kept on purpose.
-- Also added: 18 Forever creatures that are not spawned but come out of summons and events, still at 1.0 with another
-- value on live: Imp, Ethereal Wolf and Ethereal Spider, Festering Swarmer, Flesh Maggot, Bitter Baitling, Headsplitter,
-- the Winter Veil vendors Wulmort Jinglepocket and Kaymard Copperpinch, Strange Snowman, Aeonas, Gregory, Terry Longdrink,
-- Pikwin Dobblefritz, Archmage John Nicholas (10) and three critters (0.2).
-- Left out: 23 invisible kill-credit creatures, the training dummies, and the 44 spawned creatures Icy Veins has no
-- record of (most are Everlake's own NPCs, 6110000 and up).
-- Rows change only while HealthModifier is still 1. Every change is recorded in everlake_import_rows. Never edit this file
-- once it is deployed: a later fix is a new file. Running it again changes nothing.

CREATE TEMPORARY TABLE IF NOT EXISTS `everlake_import_rows` (
  `tbl` varchar(64) NOT NULL COMMENT 'world table of the row',
  `k1` bigint NOT NULL COMMENT 'the row''s key, in the table''s primary key order',
  `k2` bigint NOT NULL DEFAULT '0',
  `k3` bigint NOT NULL DEFAULT '0',
  `k4` bigint NOT NULL DEFAULT '0',
  `file` varchar(200) NOT NULL COMMENT 'the update file that added the row',
  `note` varchar(255) NOT NULL DEFAULT '' COMMENT 'the sources that gave it',
  PRIMARY KEY (`tbl`, `k1`, `k2`, `k3`, `k4`),
  KEY `file` (`file`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Rows the Everlake world import added';
SET @EVERLAKE_FILE := '2026_11_29_111_world_everlake_creature_health_on_live_2.sql';

START TRANSACTION;

DROP TEMPORARY TABLE IF EXISTS `everlake_hm`;
DROP TEMPORARY TABLE IF EXISTS `everlake_hm`;
CREATE TEMPORARY TABLE `everlake_hm` (`entry` INT UNSIGNED NOT NULL PRIMARY KEY, `hm` FLOAT NOT NULL);
INSERT INTO `everlake_hm` (`entry`, `hm`) VALUES
(32737, 10), -- Archmage John Nicholas
(216902, 1.05), -- Wulmort Jinglepocket
(216915, 1.1), -- Strange Snowman
(216924, 1.05), -- Kaymard Copperpinch
(217996, 1.25), -- Aeonas
(221636, 1.2), -- Gregory
(247432, 2), -- Imp
(248463, 1.15), -- Rumbler
(249061, 2), -- Ethereal Wolf
(249064, 0.7), -- Ethereal Spider
(261367, 1.25), -- Terry Longdrink
(267842, 0.2), -- Bitter Baitling
(268865, 0.8), -- Festering Swarmer
(268878, 0.7), -- Flesh Maggot
(269185, 1.1), -- Headsplitter
(271972, 0.2), -- Brown Prairie Dog
(271979, 0.2), -- Brown Ground Squirrel
(271980, 0.2), -- Red Ground Squirrel
(273140, 1.1); -- Pikwin Dobblefritz
DELETE x FROM `everlake_hm` x
WHERE NOT EXISTS (SELECT 1 FROM `creature_template_difficulty` d WHERE d.`Entry` = x.`entry` AND d.`DifficultyID` = 0 AND d.`HealthModifier` = 1)
   OR EXISTS (SELECT 1 FROM `creature_classic_stats` s WHERE s.`entry` = x.`entry`);
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `k2`, `k3`, `k4`, `file`, `note`)
SELECT 'creature_template_difficulty', x.`entry`, 111, 0, 0, @EVERLAKE_FILE, CONCAT('HealthModifier 1 -> ', x.`hm`, ' (Icy Veins live health multiplier)')
FROM `everlake_hm` x;
UPDATE `creature_template_difficulty` d JOIN `everlake_hm` x ON x.`entry` = d.`Entry`
SET d.`HealthModifier` = x.`hm` WHERE d.`DifficultyID` = 0;
DROP TEMPORARY TABLE `everlake_hm`;

COMMIT;
