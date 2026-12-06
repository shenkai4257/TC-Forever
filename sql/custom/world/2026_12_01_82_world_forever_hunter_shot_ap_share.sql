-- WoW Forever: Arcane Shot takes 15% of ranged attack power and each Serpent Sting tick 5% (Discord, annaklumos, 2026-12-01: neither
-- grew with attack power). The game files and Blizzard's live hotfix rows state no share (BonusCoefficientFromAP 0); the shares are the
-- ones live combat logs fit (wowsims/forever, MIT, docs/evidence EV-0068: a level 34 and 36 hunter, 2026-11-07/08). Loaded by
-- SpellMgr::LoadForeverSpellApShares into the effect's BonusCoefficientFromAP. Every rank, and the Forever twins of Serpent Sting
-- (classic_spell_twin 425728-425737). Safe to run again.
CREATE TABLE IF NOT EXISTS `forever_spell_ap_share` (
  `spell_id` int unsigned NOT NULL,
  `effect_index` tinyint unsigned NOT NULL,
  `ap_share` float NOT NULL COMMENT 'share of attack power added to the effect (ranged attack power for a ranged weapon spell)',
  `spell_name` varchar(100) NOT NULL DEFAULT '',
  PRIMARY KEY (`spell_id`,`effect_index`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
DELETE FROM `forever_spell_ap_share` WHERE `spell_id` IN (3044,14281,14282,14283,14284,14285,14286,14287,
  1978,13549,13550,13551,13552,13553,13554,13555,25295,425728,425729,425730,425732,425733,425734,425735,425736,425737);
INSERT INTO `forever_spell_ap_share` (`spell_id`,`effect_index`,`ap_share`,`spell_name`) VALUES
(3044,0,0.15,'Arcane Shot'),
(14281,0,0.15,'Arcane Shot'),
(14282,0,0.15,'Arcane Shot'),
(14283,0,0.15,'Arcane Shot'),
(14284,0,0.15,'Arcane Shot'),
(14285,0,0.15,'Arcane Shot'),
(14286,0,0.15,'Arcane Shot'),
(14287,0,0.15,'Arcane Shot'),
(1978,0,0.05,'Serpent Sting'),
(13549,0,0.05,'Serpent Sting'),
(13550,0,0.05,'Serpent Sting'),
(13551,0,0.05,'Serpent Sting'),
(13552,0,0.05,'Serpent Sting'),
(13553,0,0.05,'Serpent Sting'),
(13554,0,0.05,'Serpent Sting'),
(13555,0,0.05,'Serpent Sting'),
(25295,0,0.05,'Serpent Sting'),
(425728,0,0.05,'Serpent Sting'),
(425729,0,0.05,'Serpent Sting'),
(425730,0,0.05,'Serpent Sting'),
(425732,0,0.05,'Serpent Sting'),
(425733,0,0.05,'Serpent Sting'),
(425734,0,0.05,'Serpent Sting'),
(425735,0,0.05,'Serpent Sting'),
(425736,0,0.05,'Serpent Sting'),
(425737,0,0.05,'Serpent Sting');
