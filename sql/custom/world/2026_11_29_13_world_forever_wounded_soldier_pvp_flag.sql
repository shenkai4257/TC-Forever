-- Riverglades (WoW Forever), 96082 Doctor's Orderly (BUGS-ALL row 470): Apply Bandage 1290242 on a Wounded Soldier 263614 failed with
-- "invalid target" (cast result 13, dev test 2026-11-29), so the soldier's credit from 2026_11_29_12 never ran. The bandage is a
-- friendly spell (TARGET_UNIT_TARGET_ALLY), and a player may help a creature only when the creature is PvP flagged, can be
-- assisted (type flag) or counts as a raid unit (WorldObject::IsValidAssistTarget). Live has no type flag on him (EG Link 71091
-- creature record: flags 0 0 0), so on live it is the PvP flag (INFERRED: no sniff of him). The soldier now carries it.
-- Safe to run again.
UPDATE `creature_template_addon` SET `PvPFlags`=1 WHERE `entry`=263614;
