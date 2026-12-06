-- WoW Forever: The Baron 250660 (Ruins of Lordaeron) - the spawn asked for equipment 1, but the sniff import found no weapons on him
-- (no creature_equip_template row for him), so every start logged "equipment_id 1 not found ... set to no equipment".
-- Same result in game, without the DBErrors line.
UPDATE `creature` SET `equipment_id`=0 WHERE `id`=250660 AND `equipment_id`=1;
