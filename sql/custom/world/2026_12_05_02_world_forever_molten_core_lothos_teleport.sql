-- Molten Core: the option "Transport me to the Molten Core, Lothos." (gossip menu 5750, option 0) of Lothos Riftwaker (14387)
-- does not teleport the player. The option runs timed action list 950000455, whose action casts spell 25139 ("Teleport to Molten
-- Core DND") on the player. That spell has the range "Self Only" (0 yd), and the cast checks range even when triggered, so it
-- fails unless the player stands exactly on Lothos. SmartAI ignores the failure, so nothing happens.
-- The action becomes a direct teleport to Molten Core (map 409) at the destination the spell uses (spell_target_position of 25139:
-- 1080, -483, -108). The teleport still goes through the map's entry checks (Map::PlayerCannotEnter).
UPDATE `smart_scripts` SET `action_type` = 62, `action_param1` = 409, `target_x` = 1080, `target_y` = -483, `target_z` = -108, `target_o` = 0,
  `comment` = 'VMaNGOS gossip_scripts 5750 - teleport to Molten Core (409) instead of casting 25139'
WHERE `entryorguid` = 950000455 AND `source_type` = 9 AND `id` = 0 AND `action_type` = 11 AND `action_param1` = 25139;
