-- Deeprun Tram (map 369): the Stormwind-end train (forward, +y) had its front car
-- 176084 left on the middle slot by 2026_11_30_00 (x 4.52807, y 8.43529), the same
-- spot as 176082. At the station the two cars therefore overlapped; their staggered
-- TransportAnimation timelines (176084 starts 0 ms, 176082 433 ms, 176083 867 ms)
-- only separated them while moving and bunched them back together when slowing/stopping.
-- Restore 176084 to the front spot (y 28.2097, x 4.58065) with the northbound facing:
--   176084 front y 28.2097, 176082 middle y 8.43529, 176083 back y -11.3475.
-- Matches the 19.8 yd spacing and +0.707107 rotation of the train.
-- Idempotent: keyed by id and map, converges to the same state on re-run.
UPDATE `gameobject`
SET `position_x` = 4.58065, `position_y` = 28.2097, `position_z` = 6.90526,
    `rotation0` = 0, `rotation1` = 0, `rotation2` = 0.707107, `rotation3` = 0.707107
WHERE `id` = 176084 AND `map` = 369;
