-- Alcaz Prison and Krol'dok Stronghold: spawns far from every spot live players met their creature, moved onto EG Link's live
-- spots (EG Link, CC BY 4.0, via Everlake: buildthehomelab/wow-everlake-world-data e85095f4, GPL-3.0, with credit).
-- Only the Alcaz Prison (974001xxx, 9 spawns) and Krol'dok (48110xxx, 50 spawns) rows of their file: Blackmaw Hold is left out,
-- our Blackmaw comes from Karrz's own live sniff. A row moves only while the spawn still stands where it was (within 1 yard),
-- so anything we placed since is left alone. Heights from the server's navmesh and maps; orientation kept. Their notes:
-- Dungeon spawns far from every spot live players saw their creature: moved onto EG Link's live spots.
-- 2026_11_28_30_world_everlake_dungeon_spawns_off_eglink.sql: written by hand, not tried in game (2026-11-28).
--
-- Every creature of the Forever-only dungeons was placed by hand with INFERRED spots (no sniffs exist; Wowhead's Forever
-- database has no pins inside instances). EG Link's live recordings (the tracker's answers table, source eglink, kind
-- creatures, combatLog.positions) give world positions (map, x, y) where players met each creature, exact to under a
-- yard where a sniffed spawn exists to check them. Checked on the PTR's world, 2026-11-27:
--
--   The Drowned City (2970): 266 of 267 spawns within 15 yards of a live spot. Nothing to move.
--   Blackmaw Hold (2974): 111 spawns, 82 more than 40 yards from every live spot of their creature.
--   Alcaz Prison (2994): 34 spawns, 9 more than 40 yards off.
--   Krol'dok Stronghold (3039): 80 spawns, 50 more than 40 yards off (Overlord Mugg 760 yards, the war wolves ~425).
--   The Shaper's Terrace (3001): EG Link has no record of the map. Not checked.
--
-- Each of those spawns moves onto a live spot of its own creature (spots closer than 2 yards are one), never one a
-- well-placed spawn of the creature already stands on (5 yards), closest pairs first. 128 move. Left as they are:
--   12 spawns past the live count (more spawns than live spots): Legashi Plaguebringer 268864 x7 (2 live spots),
--     Legashi Summoner 247248 x3, Blackmaw Shaman 258508 x1, Blackmaw Druid 258516 x1. Removing them changes the
--     dungeon's pulls: for the realm owner.
--   Varrox Bleakhoof 247234 (974000103): his live spot is over a floor at -62.5 on a navmesh piece of its own, while he
--     and the safe location "in front of Varrox Bleakhoof" (world_safe_locs 1104142) stand at -101. For the realm owner.
-- Heights: EG Link gives none. Each spot takes the walkable floor of the server's navmesh (mmaps) that joins the
-- dungeon's entrance (world_safe_locs; Alcaz Prison's entrance stands on a cut-off piece, so its main piece), then the
-- exact surface under it from the maps and vmaps (tools/height.py of the tracker, the navmesh z as hint). On spawns
-- already placed well the navmesh floor is within about a yard of their z. Where two joined floors lie under a spot
-- (4 spawns) the one nearer the closest single-floor spot is taken: marked "floor INFERRED".
-- All 128 are plain spawns: MovementType 0, no path, formation, pool or game event. The instance scripts place nothing
-- by these positions (their adds are summoned around the boss). Orientation is kept.
-- Rows change only while they stand where the import put them. Every change is recorded in everlake_import_rows.
-- Never edit this file once it is deployed: a later fix is a new file. Running it again changes nothing.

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
SET @EVERLAKE_FILE := '2026_11_28_21_world_forever_dungeon_spawns_live_spots.sql';

START TRANSACTION;

DROP TEMPORARY TABLE IF EXISTS `everlake_moves`;
CREATE TEMPORARY TABLE `everlake_moves` (`guid` BIGINT UNSIGNED NOT NULL PRIMARY KEY, `id` INT UNSIGNED NOT NULL,
  `old_x` FLOAT NOT NULL, `old_y` FLOAT NOT NULL, `x` FLOAT NOT NULL, `y` FLOAT NOT NULL, `z` FLOAT NOT NULL, `note` VARCHAR(160) NOT NULL);
INSERT INTO `everlake_moves` VALUES
(974001002, 255267, -8798.00, 2877.00, -8847.16, 2874.83, 13.53, 'Slavering Hound: 49 yd onto an EG Link live spot of its own creature'),
(974001004, 255267, -8792.00, 2892.00, -8851.64, 2878.73, 13.53, 'Slavering Hound: 61 yd onto an EG Link live spot of its own creature'),
(974001005, 255271, -8828.00, 2892.00, -8805.74, 2944.72, 7.03, 'Defias Truthfinder: 57 yd onto an EG Link live spot of its own creature'),
(974001006, 255271, -8867.00, 2886.00, -8855.13, 2966.09, 7.03, 'Defias Truthfinder: 81 yd onto an EG Link live spot of its own creature'),
(974001015, 255369, -8846.00, 2973.00, -8804.53, 2934.13, 7.03, 'Arcane Servitor: 57 yd onto an EG Link live spot of its own creature'),
(974001018, 255377, -8759.00, 2931.00, -8746.66, 2888.16, 14.44, 'Alcaz Jailer: 45 yd onto an EG Link live spot of its own creature'),
(974001019, 255377, -8759.00, 2937.00, -8763.07, 2868.88, 14.18, 'Alcaz Jailer: 68 yd onto an EG Link live spot of its own creature'),
(974001026, 256236, -8753.00, 2934.00, -8764.00, 2854.17, 13.19, 'The Questioner: 81 yd onto an EG Link live spot of its own creature'),
(974001032, 271784, -8795.00, 2922.00, -8840.92, 2889.90, 14.44, 'Alcaz Jailer: 56 yd onto an EG Link live spot of its own creature'),
(48110000, 258966, -7455.63, -3769.81, -7521.08, -3851.43, 123.68, 'Slavecrusher Grox: 105 yd onto an EG Link live spot of its own creature'),
(48110001, 258972, -7370.91, -3985.64, -7494.58, -4077.03, 151.32, 'Twilight Commander Zarmok: 154 yd onto an EG Link live spot of its own creature'),
(48110002, 259281, -7544.86, -4177.56, -7272.43, -4504.91, 176.90, 'War Handler Ashka: 426 yd onto an EG Link live spot of its own creature'),
(48110003, 258964, -7367.19, -4323.94, -7310.25, -4033.80, 264.42, 'Nar''gurk: 296 yd onto an EG Link live spot of its own creature'),
(48110004, 264773, -7257.15, -4154.90, -7166.47, -4441.55, 181.53, 'Bossman Toof: 301 yd onto an EG Link live spot of its own creature; floor INFERRED (two walkable floors)'),
(48110005, 258968, -7328.87, -4008.90, -6831.80, -4583.32, 241.26, 'Overlord Mugg: 760 yd onto an EG Link live spot of its own creature'),
(48110006, 259283, -7540.73, -4177.53, -7253.88, -4485.86, 177.18, 'Snarlfang: 421 yd onto an EG Link live spot of its own creature'),
(48110007, 259285, -7548.91, -4178.22, -7253.72, -4485.38, 177.22, 'Terrorhowl: 426 yd onto an EG Link live spot of its own creature'),
(48110008, 257888, -7252.43, -4154.07, -7105.39, -4247.26, 209.25, 'Krol''dok Shaman: 174 yd onto an EG Link live spot of its own creature'),
(48110009, 257888, -7263.09, -4154.10, -7101.74, -4257.20, 207.29, 'Krol''dok Shaman: 191 yd onto an EG Link live spot of its own creature'),
(48110010, 258038, -7612.20, -3722.98, -7312.77, -4058.91, 261.60, 'Shadowhide Bully: 450 yd onto an EG Link live spot of its own creature'),
(48110011, 257900, -7616.23, -3719.78, -7533.78, -3793.62, 130.63, 'Redridge Prisoner: 111 yd onto an EG Link live spot of its own creature'),
(48110012, 258687, -7616.63, -3724.85, -7549.69, -3795.46, 127.10, 'Krol''dok Brute: 97 yd onto an EG Link live spot of its own creature'),
(48110013, 258687, -7570.72, -3720.33, -7554.73, -3772.08, 132.67, 'Krol''dok Brute: 54 yd onto an EG Link live spot of its own creature'),
(48110014, 258042, -7576.31, -3721.75, -7528.23, -3723.16, 147.64, 'Twilight Grunt: 48 yd onto an EG Link live spot of its own creature'),
(48110015, 262065, -7532.20, -3736.42, -7279.56, -4476.61, 174.33, 'Riding Wolf: 782 yd onto an EG Link live spot of its own creature'),
(48110016, 262067, -7537.96, -3735.43, -7535.50, -4225.37, 151.62, 'Twilight Peon: 490 yd onto an EG Link live spot of its own creature'),
(48110019, 258104, -7502.99, -3756.80, -7462.85, -3778.20, 146.30, 'Twilight Lieutenant: 45 yd onto an EG Link live spot of its own creature'),
(48110023, 257900, -7394.64, -3804.09, -7465.22, -3876.88, 135.25, 'Redridge Prisoner: 101 yd onto an EG Link live spot of its own creature'),
(48110025, 258040, -7378.90, -3846.08, -7318.12, -4029.71, 264.33, 'Shadowhide Curseweaver: 193 yd onto an EG Link live spot of its own creature'),
(48110026, 258038, -7385.28, -3842.20, -7287.11, -4031.01, 262.85, 'Shadowhide Bully: 213 yd onto an EG Link live spot of its own creature'),
(48110030, 262067, -7367.57, -3922.01, -7560.93, -4209.62, 151.19, 'Twilight Peon: 347 yd onto an EG Link live spot of its own creature'),
(48110031, 257900, -7375.32, -3923.45, -7449.93, -3903.43, 120.47, 'Redridge Prisoner: 77 yd onto an EG Link live spot of its own creature'),
(48110035, 258100, -7452.94, -4042.21, -7331.56, -4020.31, 264.27, 'Twilight Warlock: 123 yd onto an EG Link live spot of its own creature'),
(48110037, 258687, -7458.93, -4043.76, -7418.50, -4016.21, 161.74, 'Krol''dok Brute: 49 yd onto an EG Link live spot of its own creature'),
(48110038, 262065, -7481.37, -4073.89, -7280.95, -4467.45, 174.19, 'Riding Wolf: 442 yd onto an EG Link live spot of its own creature'),
(48110039, 258687, -7486.40, -4074.46, -7408.82, -4025.66, 164.45, 'Krol''dok Brute: 92 yd onto an EG Link live spot of its own creature'),
(48110040, 257900, -7516.84, -4088.58, -7455.84, -3926.10, 124.63, 'Redridge Prisoner: 174 yd onto an EG Link live spot of its own creature'),
(48110041, 258038, -7521.04, -4087.52, -7318.98, -4063.08, 261.60, 'Shadowhide Bully: 204 yd onto an EG Link live spot of its own creature'),
(48110042, 258687, -7522.55, -4093.13, -7409.61, -4022.70, 163.47, 'Krol''dok Brute: 133 yd onto an EG Link live spot of its own creature'),
(48110043, 258687, -7529.09, -4130.80, -7530.80, -4222.85, 152.27, 'Krol''dok Brute: 92 yd onto an EG Link live spot of its own creature'),
(48110044, 258104, -7535.36, -4129.39, -7514.90, -4094.27, 151.66, 'Twilight Lieutenant: 41 yd onto an EG Link live spot of its own creature'),
(48110045, 258038, -7506.67, -4221.92, -7308.79, -4140.62, 255.05, 'Shadowhide Bully: 214 yd onto an EG Link live spot of its own creature'),
(48110049, 258102, -7488.92, -4252.07, -7337.43, -4416.60, 168.81, 'Twilight Outrider: 224 yd onto an EG Link live spot of its own creature'),
(48110050, 257885, -7484.98, -4256.05, -7323.58, -4246.92, 244.86, 'Krol''dok Centurion: 162 yd onto an EG Link live spot of its own creature'),
(48110054, 257900, -7434.56, -4314.49, -7312.65, -4065.94, 262.58, 'Redridge Prisoner: 277 yd onto an EG Link live spot of its own creature'),
(48110057, 262065, -7396.21, -4320.57, -7293.07, -4473.94, 173.82, 'Riding Wolf: 185 yd onto an EG Link live spot of its own creature'),
(48110058, 258687, -7398.56, -4322.95, -7438.28, -4297.79, 156.75, 'Krol''dok Brute: 47 yd onto an EG Link live spot of its own creature'),
(48110059, 257885, -7396.82, -4326.33, -7326.80, -4250.01, 244.87, 'Krol''dok Centurion: 104 yd onto an EG Link live spot of its own creature'),
(48110061, 258042, -7322.73, -4317.44, -7337.42, -4409.03, 168.10, 'Twilight Grunt: 93 yd onto an EG Link live spot of its own creature'),
(48110062, 257900, -7276.01, -4299.16, -7322.75, -4068.98, 261.60, 'Redridge Prisoner: 235 yd onto an EG Link live spot of its own creature'),
(48110063, 258038, -7281.97, -4299.63, -7324.17, -4221.04, 248.43, 'Shadowhide Bully: 89 yd onto an EG Link live spot of its own creature'),
(48110066, 258104, -7263.62, -4268.41, -7324.35, -4227.89, 247.46, 'Twilight Lieutenant: 73 yd onto an EG Link live spot of its own creature'),
(48110067, 257885, -7259.67, -4271.51, -7315.82, -4244.44, 244.77, 'Krol''dok Centurion: 62 yd onto an EG Link live spot of its own creature'),
(48110068, 258042, -7253.69, -4224.12, -7181.10, -4296.66, 187.35, 'Twilight Grunt: 103 yd onto an EG Link live spot of its own creature'),
(48110070, 258687, -7260.04, -4227.09, -7301.13, -4266.61, 244.51, 'Krol''dok Brute: 57 yd onto an EG Link live spot of its own creature'),
(48110072, 258687, -7247.10, -4101.85, -7310.02, -4265.60, 244.52, 'Krol''dok Brute: 175 yd onto an EG Link live spot of its own creature'),
(48110075, 258687, -7257.06, -4062.18, -7365.19, -3963.51, 167.01, 'Krol''dok Brute: 146 yd onto an EG Link live spot of its own creature'),
(48110076, 257885, -7254.96, -4065.08, -7319.35, -4246.06, 244.64, 'Krol''dok Centurion: 192 yd onto an EG Link live spot of its own creature'),
(48110077, 258687, -7282.43, -4043.34, -7352.70, -3960.86, 168.40, 'Krol''dok Brute: 108 yd onto an EG Link live spot of its own creature');
DELETE m FROM `everlake_moves` m
WHERE NOT EXISTS (SELECT 1 FROM `creature` c WHERE c.`guid` = m.`guid` AND c.`id` = m.`id`
  AND ABS(c.`position_x` - m.`old_x`) < 1 AND ABS(c.`position_y` - m.`old_y`) < 1);
INSERT IGNORE INTO `everlake_import_rows` (`tbl`, `k1`, `k2`, `k3`, `k4`, `file`, `note`)
SELECT 'creature', m.`guid`, 0, 0, 0, @EVERLAKE_FILE, m.`note` FROM `everlake_moves` m;
UPDATE `creature` c JOIN `everlake_moves` m ON m.`guid` = c.`guid`
SET c.`position_x` = m.`x`, c.`position_y` = m.`y`, c.`position_z` = m.`z`;
DROP TEMPORARY TABLE `everlake_moves`;

COMMIT;
