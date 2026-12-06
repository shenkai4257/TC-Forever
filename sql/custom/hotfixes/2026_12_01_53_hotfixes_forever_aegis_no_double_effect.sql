-- Aegis of the Scarlet Commander 7726 (BUGS-ALL 508): 2026_12_01_50 gave it item effect 99085082 (proc aura 1293539), but the item
-- already carries that effect from the client data: the aegisfight-1201 fight (2026-12-01) showed aura 1293539 on us TWICE
-- (Server.log: two Spell::prepare, visible slots 4 and 5) and every proc hit for 14 twice. Earlier the itemaura probe had seen no
-- aura only because the shield never went on (bag result 13 next to a two-hander). Drop our duplicate row. Safe to run again.
DELETE FROM `item_x_item_effect` WHERE `ID`=99085082 AND `ItemID`=7726;
DELETE FROM `item_effect` WHERE `ID`=99085082 AND `SpellID`=1293539;
