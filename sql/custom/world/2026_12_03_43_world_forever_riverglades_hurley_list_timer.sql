-- Riverglades 94861 Helping Hands: Hurley's rescue list runs again. 2026_12_03_42 meant to make it keep running through the
-- crocolisk fights and set action_param3 of his CALL_TIMED_ACTIONLIST row to 2. For that action param2 is the timer type
-- (0 out of combat, 1 in combat, 2 always) and param3 is allowOverride, a 0/1 value: 2 there made the core reject the row, so
-- Hurley did nothing on accept (dev test rgevent-1203-r3). This sets param2 to 2 (always) and param3 back to 0.
UPDATE `smart_scripts` SET `action_param2`=2, `action_param3`=0 WHERE `entryorguid`=258963 AND `source_type`=0 AND `id`=0 AND `action_type`=80;
