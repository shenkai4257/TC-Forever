-- Classic 1.60 Legacy Points (BUGS-ALL row 394, Relish 11-25): the points are the account's ("Points are shared across your whole
-- account"), and they come from challenges done by any of its characters (Player::_LoadAccountLegacyAchievements). They were read
-- only from the characters still on the account, so deleting a levelled character took its points away. Player::DeleteFromDB now
-- keeps the achievements of a deleted character here, for its account, and the login reads them with the living characters' ones
-- (only the Legacy challenges among them count). Safe to run again.
CREATE TABLE IF NOT EXISTS `account_former_character_achievement` (
  `account` int unsigned NOT NULL COMMENT 'account.id',
  `achievement` int unsigned NOT NULL COMMENT 'Achievement.db2 ID',
  `guid` bigint unsigned NOT NULL COMMENT 'the deleted character that earned it',
  `date` bigint NOT NULL DEFAULT '0',
  PRIMARY KEY (`account`,`achievement`,`guid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='achievements of the account''s deleted characters';
