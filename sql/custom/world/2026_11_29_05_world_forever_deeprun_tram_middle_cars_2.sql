-- Deeprun Tram, follow-up to 2026_11_29_04: that file put 176084 at the front of the Stormwind train (y 28.21) but left 176082
-- on the same spot (2026_11_22_12 had moved 176082 there), so the middle spot of the Stormwind train (y 8.44) stayed empty.
-- From the client paths (TransportAnimation 71139) the Stormwind train runs +y with 176084 starting first (front, y 28.21),
-- 176082 433 ms later (middle, y 8.44) and 176083 867 ms later (back, y -11.35). Simulated over the 143.3 s loop the three
-- cars then stay 19-20 yards apart and stop inside both stations. Matches only while 176082 is still on the front spot.
UPDATE `gameobject` SET `position_x` = 4.52807, `position_y` = 8.43529 WHERE `guid` = 30018804 AND `id` = 176082 AND `map` = 369 AND ABS(`position_y` - 28.2097) < 0.01;
