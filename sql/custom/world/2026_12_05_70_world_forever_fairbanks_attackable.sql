-- Scarlet Monastery Cathedral: High Inquisitor Fairbanks (4542) could not be attacked, so the Cathedral could not be finished
-- (ForeverCore issue #508). The template carried the retail "lying on the altar" state, unit_flags 0x22040000
-- (UNIT_FLAG_STUNNED | UNIT_FLAG_UNINTERACTIBLE | UNIT_FLAG_FEIGN_DEATH). In Classic he lies on the altar and gets up when pulled;
-- boss_high_inquisitor_fairbanks already does that with the stand state (dead on Reset, stand on engage), so the flags only block him.
-- Same fix as Everlake (buildthehomelab/wow-trinitycore-everlake, GPL-3.0): unit_flags 0 and unit_flags3 0.
-- Spawn rows lose any per-spawn copy of those flags too. Safe to run again.

UPDATE `creature_template` SET `unit_flags` = 0, `unit_flags3` = 0 WHERE `entry` = 4542;
UPDATE `creature` SET `unit_flags` = NULL, `unit_flags3` = NULL WHERE `id` = 4542;
