-- Zephras Isle: Al'Aketh Stormchaser (252664) and Al'Aketh Healer (254596) cast Healing Wave (11986) on their victim, so they healed
-- the player fighting them (ForeverCore issue #459, reported with this fix by JimmiHfan101). The capture-made SmartAI put every spell
-- on self or victim. Now like the vanilla healers (creature 672): on a friendly creature within 30 yd at 60% health or less, with
-- the repeat times they had. Matched on the old values, so a row someone else changed is left alone. Safe to run again.

UPDATE `smart_scripts` SET `event_type` = 74, `event_param1` = 0, `event_param2` = 60, `event_param3` = 15500, `event_param4` = 25800, `event_param5` = 0,
  `target_type` = 9, `target_param1` = 0, `target_param2` = 0, `target_param3` = 30, `target_param4` = 0,
  `comment` = 'Al''Aketh Stormchaser - Friend at 0-60% health - Cast 11986 Healing Wave'
WHERE `entryorguid` = 252664 AND `source_type` = 0 AND `id` = 0 AND `action_type` = 11 AND `action_param1` = 11986 AND `target_type` = 2;

UPDATE `smart_scripts` SET `event_type` = 74, `event_param1` = 0, `event_param2` = 60, `event_param3` = 8000, `event_param4` = 12000, `event_param5` = 0,
  `target_type` = 9, `target_param1` = 0, `target_param2` = 0, `target_param3` = 30, `target_param4` = 0,
  `comment` = 'Al''Aketh Healer - Friend at 0-60% health - Cast 11986 Healing Wave'
WHERE `entryorguid` = 254596 AND `source_type` = 0 AND `id` = 0 AND `action_type` = 11 AND `action_param1` = 11986 AND `target_type` = 2;
