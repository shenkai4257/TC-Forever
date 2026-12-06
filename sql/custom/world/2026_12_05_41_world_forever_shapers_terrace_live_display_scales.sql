-- The Shaper's Terrace (map 3001, WoW Forever): creature display scales as the live server sends them.
-- Sources: Karrz's capture of 25 Nov 2026 20:20 (creature query answers, build 71139) and EG Link (live creature details,
-- builds 71037 and 71139), which agree wherever both have the creature (Titanosaur 1.6, Tor'Rel 2.0, Thunderhoof 2.0,
-- Venomridge 1.8, Ravasaur Juvenile 0.6/0.7/0.65/0.7). Our rows had scale 1 for all of them.
-- This is the per-display scale (creature_template_model.DisplayScale). The client multiplies it with the model's own size
-- from its data, and the core scales the hitbox and reach by it. The template scale stays 1: live sends 1.0 for the Devilsaurs,
-- Tyranosaur, Stegodons and others, so a template scale of 2.5 (ForeverCore #514's second part) would make them far too big.
-- Ravasaur Juvenile 261898 gets live's four displays (only the first was in our row). Safe to run again.
UPDATE `creature_template_model` SET `DisplayScale`=1.6 WHERE `CreatureID`=253201 AND `CreatureDisplayID`=142989;  -- Titanosaur
UPDATE `creature_template_model` SET `DisplayScale`=1.35 WHERE `CreatureID`=253214 AND `CreatureDisplayID`=4442;   -- Ravasaur Hunter
UPDATE `creature_template_model` SET `DisplayScale`=1.65 WHERE `CreatureID`=253215 AND `CreatureDisplayID`=143340; -- Ravasaur Matriarch
UPDATE `creature_template_model` SET `DisplayScale`=2 WHERE `CreatureID`=253218 AND `CreatureDisplayID`=143040;    -- Izha'Rel
UPDATE `creature_template_model` SET `DisplayScale`=0.9 WHERE `CreatureID`=261773 AND `CreatureDisplayID`=9010;    -- Tar Lurker
UPDATE `creature_template_model` SET `DisplayScale`=1.5 WHERE `CreatureID`=261779 AND `CreatureDisplayID`=480;     -- Tar Walker
UPDATE `creature_template_model` SET `DisplayScale`=1.5 WHERE `CreatureID`=261780 AND `CreatureDisplayID`=12348;   -- Quickpetal Lasher
UPDATE `creature_template_model` SET `DisplayScale`=1.2 WHERE `CreatureID`=261785 AND `CreatureDisplayID`=2764;    -- Plated Stegodon
UPDATE `creature_template_model` SET `DisplayScale`=2 WHERE `CreatureID`=261811 AND `CreatureDisplayID`=143039;    -- Tor'Rel
UPDATE `creature_template_model` SET `DisplayScale`=2 WHERE `CreatureID`=261812 AND `CreatureDisplayID`=144514;    -- Thunderhoof
UPDATE `creature_template_model` SET `DisplayScale`=1.8 WHERE `CreatureID`=261813 AND `CreatureDisplayID`=144511;  -- Venomridge
UPDATE `creature_template_model` SET `DisplayScale`=1.1 WHERE `CreatureID`=261944 AND `CreatureDisplayID`=10934;   -- Thunderstomp Stegodon
UPDATE `creature_template_model` SET `DisplayScale`=0.6 WHERE `CreatureID`=262696 AND `CreatureDisplayID`=143345;  -- Ravasaur Juvenile (other)
UPDATE `creature_template_model` SET `DisplayScale`=0.7 WHERE `CreatureID`=262696 AND `CreatureDisplayID`=143346;
UPDATE `creature_template_model` SET `DisplayScale`=0.65 WHERE `CreatureID`=262696 AND `CreatureDisplayID`=1340;
UPDATE `creature_template_model` SET `DisplayScale`=0.7 WHERE `CreatureID`=262696 AND `CreatureDisplayID`=143339;
DELETE FROM `creature_template_model` WHERE `CreatureID`=261898;
INSERT INTO `creature_template_model` (`CreatureID`,`Idx`,`CreatureDisplayID`,`DisplayScale`,`Probability`,`VerifiedBuild`) VALUES
(261898,0,11316,0.6,0,71139),
(261898,1,1962,0.7,1,71139),
(261898,2,1340,0.65,1,71139),
(261898,3,788,0.7,1,71139);
