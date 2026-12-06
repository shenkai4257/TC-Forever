-- Azshara (WoW Forever): Magus Rimtori 8578 could not load, so the Seals of the Sin'dorei (1248682, event 98792) summoned nothing.
-- His only model, display 18986, is not in the client's CreatureDisplayInfo (dev client 71139), so the core drops it and the
-- creature has no model to load with. Live uses display 7872 (Wowhead Forever NPC 8578 and EG Link 1.60.1.70959 both give 7872,
-- probability 1). 7872 is in the client data and already has a creature_model_info row. Safe to run again.
DELETE FROM `creature_template_model` WHERE `CreatureID`=8578;
INSERT INTO `creature_template_model` (`CreatureID`,`Idx`,`CreatureDisplayID`,`DisplayScale`,`Probability`,`VerifiedBuild`) VALUES
(8578,0,7872,1,1,-1);
