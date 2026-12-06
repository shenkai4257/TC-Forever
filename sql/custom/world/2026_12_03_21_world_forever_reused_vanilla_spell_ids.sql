-- Classic 1.60 reuses some vanilla spell ids for its own talents and pet abilities with new numbers. The vanilla rows in classic_spell_value
-- (2026_10_10_21, VMaNGOS) still overrode the client's values for them, as batch 3 (2026_11_03_40) had already stopped for the class
-- abilities whose Forever value is within 30 % of vanilla or stronger. These are the ids the client renamed, all stronger on 1.60:
--   23602 Shield Specialization -> Master of Defense (rage from a block, triggered by 1310316): 1 rage -> 5 (tooltip 5; Discord 12-03, Annaklumos)
--   16538 One-Handed Weapon Specialization -> Bastion (physical damage done): 2 % -> 10 %
--   23690 Berserker Rage Effect -> Improved Berserker Rage (rage; the talent's script sets the amount, this drops the vanilla die)
--   24423, 24577, 24578, 24579 Screech -> Demoralizing Screech (pet): damage and attack power reduction (-25..-100 -> -41..-198)
-- Found by comparing every classic_spell_value row's vanilla name with the 1.60 client name (dev 71139 spell data is the same as 70532).
DELETE FROM `classic_spell_value` WHERE (`spell_id`, `effect_index`) IN
((23602,0),(16538,0),(23690,0),(24423,0),(24423,1),(24577,0),(24577,1),(24578,0),(24578,1),(24579,0),(24579,1));
