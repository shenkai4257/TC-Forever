-- A Grand Adventure: restore the faction-specific turn-in text for Ayessa (92708)
-- and Elaadrin (92709) when a row contains the other quest's dialogue.
-- The 70124 sniff assigned Elaadrin's text to Ayessa. The EG Link backfill keeps non-empty verified rows.
-- Source: both English rows in 2026_11_11_99_world_forever_eglink_quest_texts_all.sql.
-- Data from Efficient Games (https://efficient.games), CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/).
UPDATE `quest_offer_reward`
SET `RewardText` = 'So now you see? There is a world of knowledge and untapped potential outside of Skywall. This will never stop being our home, but I''ve come to believe that the path to our salvation lies below. We must travel to Azeroth and gain the power and means to save Zephras Isle. This is the way.$B$BWill you have the courage to join us when the time comes?',
    `VerifiedBuild` = 70790
WHERE `ID` = 92708
  AND `RewardText` LIKE '%the other members of the High Order here in Valanaar.%';

UPDATE `quest_offer_reward`
SET `RewardText` = 'So do you now see? Rediscovering the ancient magic of our forebears is the key to unlocking the secrets of Zephras Isle and securing our future, but in order to save our home, we must rediscover what we''ve lost these past millennia.$B$BAzeroth is the key. The Kirin Tor will show us the way.$B$BWhile we make ready to leave, you should check in with the other members of the High Order here in Valanaar. Most of them have tasks that they could use help from one such as yourself to see completed.',
    `VerifiedBuild` = 70245
WHERE `ID` = 92709
  AND `RewardText` LIKE '%a world of knowledge and untapped potential outside of Skywall.%';
