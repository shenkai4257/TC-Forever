-- Ruins of Lordaeron: Edward Heartweaver (250842) lies dead, as on live (Discord, BUGS-ALL row 385).
-- Karrz's live captures of 26 Nov 23:10 and 1 Dec 22:06 (client 1.60.1.71139, map 2999) show him at our spawn spot with
-- full health (1304/1304), stand state 0, no auras, unit flags 0x8300 and unit flags 2 0x801: the 0x1 (feign death) bit
-- is what lays him on the ground. Ours had unit_flags2 2048 (0x800) only, so he stood. He never moves on live.
-- Leaves his quest data alone (the Blood-Stained Letter source is still unknown).
UPDATE `creature_template` SET `unit_flags2`=`unit_flags2`|0x1 WHERE `entry`=250842;
