-- Forever: restores the original faction of Anachronos (15192), reverting the change of f7e2f72ee (2026-10-27): faction 35 back to 776.
-- The faction template 776 has Faction 910 (Brood of Nozdormu) in the client FactionTemplate.db2, so his reaction follows the
-- player's reputation with the Brood: hostile at Hated, as in the original data.
-- Classic: he will not speak to a player unless the player is neutral with the Brood of Nozdormu (warcraft.wiki.gg/wiki/Anachronos).
-- That talk requirement is not added here.
UPDATE `creature_template` SET `faction` = 776 WHERE `entry` = 15192;
