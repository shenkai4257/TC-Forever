-- Row 512 (Discord mansen, 12-01): Horde bots attacked a vendor in the new Horde camp on the Barrens path up to the Skyborne plateau
-- and the riding kodos by the big tent at Sunrock Retreat. Their factions (from the 11-05 restore data) were not the live ones, so
-- they were not friendly to Horde. Live (Wowhead WoW Forever, read 2026-12-01): Tuu'li 262469 Darkspear Trolls, A red / H green;
-- Xaphod Bizznox 262471 Booty Bay, neutral to both; White / Grey / Brown / Lavender Riding Kodo 269138-269141 Horde green.
-- Faction templates: 126 Darkspear Trolls, 120 Booty Bay, 29 Orgrimmar (as Lavender Riding Kodo already had). Safe to run again.
UPDATE `creature_template` SET `faction` = 126 WHERE `entry` = 262469;
UPDATE `creature_template` SET `faction` = 120 WHERE `entry` = 262471;
UPDATE `creature_template` SET `faction` = 29 WHERE `entry` IN (269138, 269139, 269140, 269141);
