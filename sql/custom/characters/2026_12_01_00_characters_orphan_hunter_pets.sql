-- 2026-12-01: MAX_ACTIVE_PETS 5→1 (Classic 1.60 hunter rule) leaves the factory-era rows in
-- slots 1..4 behind: with the retail value, playerbots' InitPet created a new pet per login and
-- the pets piled into active slots 0..4 until InitTamedPet ran out of slots ("Cannot create pet
-- for bot Orzi/Tonuak"). Stable slots start at 5, so slots 1..4 only ever held those factory
-- rows. Safe to run again.
DELETE FROM `character_pet` WHERE `slot` BETWEEN 1 AND 4;
