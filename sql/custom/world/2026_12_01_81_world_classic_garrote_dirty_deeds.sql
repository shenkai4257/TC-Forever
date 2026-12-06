-- Garrote from the front with Dirty Deeds (Discord, oniduka, 11-30): the behind check now lives only in
-- spell_rog_classic_garrote_positional (SpellMgr no longer flags Garrote behind-only, which no talent could lift).
-- The script also covers the Forever twins of Garrote (rogue class mask 0x100 in SpellClassOptions).
DELETE FROM `spell_script_names` WHERE `ScriptName` = 'spell_rog_classic_garrote_positional' AND `spell_id` IN (462724, 462726, 462727, 462728, 462729, 462730);
INSERT INTO `spell_script_names` (`spell_id`, `ScriptName`) VALUES
(462724, 'spell_rog_classic_garrote_positional'),
(462726, 'spell_rog_classic_garrote_positional'),
(462727, 'spell_rog_classic_garrote_positional'),
(462728, 'spell_rog_classic_garrote_positional'),
(462729, 'spell_rog_classic_garrote_positional'),
(462730, 'spell_rog_classic_garrote_positional');
