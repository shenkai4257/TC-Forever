-- WoW Forever: hold Head Scratcher 92446 (Mount Hyjal, Horde) for now.
-- The quest needs Head Scratcher 251199 to come when the Rabbit Carcass is used. On dev the lure spell and its summon spell
-- fire, but the bear never appears yet, so the quest cannot be finished. Until that is fixed, the quest is disabled: Zet'gan
-- does not offer it. Remove this row (and this file) once the summon works. Kit 6 data (2026_12_05_64, _67, _68) stays.
-- Safe to run again.
DELETE FROM `disables` WHERE `sourceType`=1 AND `entry`=92446;
INSERT INTO `disables` (`sourceType`, `entry`, `flags`, `params_0`, `params_1`, `comment`) VALUES
(1,92446,0,'','','Head Scratcher: held until the Rabbit Carcass summon of 251199 works (gap search 2026-12-05)');
