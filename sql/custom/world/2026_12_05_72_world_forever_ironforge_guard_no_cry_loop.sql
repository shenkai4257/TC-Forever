-- Ironforge Guards (5595) played a crying / facepalm emote (18) every 5 seconds out of combat, non-stop (ForeverCore issue #413,
-- reported with this fix by shenkai4257). The row is legacy VMaNGOS EventAI 559508; on live the guards stand idle.
-- Only that row goes: the guards' answers to /emotes (event 22) and their spells stay. Safe to run again.

DELETE FROM `smart_scripts` WHERE `source_type` = 0 AND `entryorguid` = 5595 AND `id` = 6 AND `event_type` = 1 AND `action_type` = 5 AND `action_param1` = 18;
