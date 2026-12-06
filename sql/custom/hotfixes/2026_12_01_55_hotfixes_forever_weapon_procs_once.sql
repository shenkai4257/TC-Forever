-- Weapon and shield procs of 2026_12_01_50 came TWICE (BUGS-ALL 507/508). Those items already carry their proc from the client
-- data: the itemaura probe (2026-12-01) showed 1293980, 1300890 and 1302190 on by themselves, and only missed the others because
-- the paladin could not equip swords, axes or the shield (bag results 8/13); aegis-r2 missed the Aegis one only because a level 14
-- character cannot wear it (needs 39). aegis-r3 (level 59): 1292594 and 1293539 each applied twice from one item, every proc hit
-- twice. Drop the proc rows we added; the spell damage rows of _50 stay (those were missing, they show once). This also undoes
-- 2026_12_01_54 (Aegis row back), whose reason was the level 14 test. Guarded on the spell, safe to run again.
DELETE FROM `item_x_item_effect` WHERE `ID` IN (99085072,99085074,99085077,99085079,99085080,99085081,99085082);
DELETE FROM `item_effect` WHERE (`ID`,`SpellID`) IN ((99085072,1292594),(99085074,1293980),(99085077,1302190),(99085079,1302108),
(99085080,1294064),(99085081,1300890),(99085082,1293539));
