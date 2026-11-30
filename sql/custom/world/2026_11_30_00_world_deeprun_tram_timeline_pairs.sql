-- Deeprun Tram (map 369): pair each car spawn with its TransportAnimation timeline.
-- Rule (reference/tc-foreve-patches.md §2): group by timeline, never by station.
--   Forward train {176082,176083,176084} (Stormwind -> Ironforge round trip) spawns at the
--   Stormwind end (x ~ +4.5, rotation z = +0.707107).
--   Reverse train {176080,176081,176085} (Ironforge -> Stormwind round trip) spawns at the
--   Ironforge end (x ~ -45.4, rotation z = -0.707107).
-- The 2026-11-21 fix swapped 176082<->176084 and 176083<->176085 spots, which put the wrong
-- car on each track's middle slot: 176081 (reverse timeline) stayed at Stormwind and 176084
-- (forward timeline) went to Ironforge. Owner report 2026-11-30: the middle car ran backwards
-- into the tunnel wall and the other track looked empty at the Stormwind end.
-- Swap the two remaining cars (position + facing quaternion) to complete the grouping.
-- Idempotent: the UPDATEs converge to the same state on re-run.

UPDATE `gameobject`
SET `position_x` = -45.4005, `position_y` = 2492.79, `position_z` = 6.90526,
    `rotation0` = 0, `rotation1` = 0, `rotation2` = -0.707107, `rotation3` = 0.707107
WHERE `id` = 176081 AND `map` = 369;

UPDATE `gameobject`
SET `position_x` = 4.52807, `position_y` = 8.43529, `position_z` = 6.90526,
    `rotation0` = 0, `rotation1` = 0, `rotation2` = 0.707107, `rotation3` = 0.707107
WHERE `id` = 176084 AND `map` = 369;
