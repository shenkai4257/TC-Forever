-- Druid Cat Form chain, Moonglade (BUGS-ALL rows 379 and 494: КРЭК СМИТ 11-24, nimlos 11-29). Safe to run again.
--
-- 1. The Great Cat Spirit Statue 673394 (2026_11_21_74) answered "needs a target" (nimlos: "нужна цель") and gave no stealth.
--    Its spell 1309054 Feline Blessing of the Silent Shadow (client SpellEffect.db2) has two effects: 0 = aura 16 Stealth on the
--    caster, 1 = Dummy with targets 46 (dest nearby entry or db) and 38 (unit nearby entry), radius index 18. Our conditions had
--    nothing for effect 1, so the unit search found no target and the whole cast failed with BAD_IMPLICIT_TARGETS, the stealth
--    included. The statue's spell is cast by the player on the player (spellcaster object), and the dummy has no script of ours, so
--    its target is the player who clicked. INFERRED: which unit live's dummy picks; it does nothing on our side either way, and with
--    a player as the target the search always finds one, so the stealth lands as the quest text says ("A statue at the entrance
--    will bless you with temporary stealth to get past them").
-- 2. nimlos: the "Blessings" turn-in at Dendrite Starblaze showed an empty window. 98731 and 98739 (Blessings of the Great Cat
--    Spirit, Alliance / Horde) had no quest_offer_reward row; only the Skyborne copy 98738 had one. Wowhead Forever shows no
--    completion text for any of the three (PC read 2026-11-30). The three are the same quest from the same Dendrite with the same
--    objective ("Speak to Dendrite."), and 98738's text names nothing Skyborne, so 98731 and 98739 take 98738's text.
--    INFERRED: that live uses the same text for all three.

DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=13 AND `SourceGroup`=2 AND `SourceEntry`=1309054;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,
    `ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(13,2,1309054,0,0,31,0,4,0,0,0,0,0,'','Feline Blessing of the Silent Shadow - effect 1 (dummy) on the player who used the statue');

DELETE FROM `quest_offer_reward` WHERE `ID` IN (98731,98739);
INSERT INTO `quest_offer_reward` (`ID`,`Emote1`,`Emote2`,`Emote3`,`Emote4`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`EmoteDelay4`,`RewardText`,`VerifiedBuild`)
SELECT 98731,`Emote1`,`Emote2`,`Emote3`,`Emote4`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`EmoteDelay4`,`RewardText`,0 FROM `quest_offer_reward` WHERE `ID`=98738;
INSERT INTO `quest_offer_reward` (`ID`,`Emote1`,`Emote2`,`Emote3`,`Emote4`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`EmoteDelay4`,`RewardText`,`VerifiedBuild`)
SELECT 98739,`Emote1`,`Emote2`,`Emote3`,`Emote4`,`EmoteDelay1`,`EmoteDelay2`,`EmoteDelay3`,`EmoteDelay4`,`RewardText`,0 FROM `quest_offer_reward` WHERE `ID`=98738;

-- 3. The Relic of the Claw 67309300 that nimlos and КРЭК СМИТ could not find: 2026_11_15_03 brought it down from the hill top
--    (592.86) to 438.4, which is 1.4 yd under the den's bottom floor there, so it was inside the floor. Wowhead Forever pins it at
--    75.2,67.6 and 75.3,67.3 (PC read 2026-11-30); the second pin is 7455.6 -3119.4 by the Moonglade map bounds of 2026_11_21_74,
--    2 yd from ours, and .playerbot groundz on dev finds the bottom floor there at 439.89 (the other surface, 447.25, is the ledge
--    above). Now on that floor.
UPDATE `gameobject` SET `position_x`=7455.6, `position_y`=-3119.4, `position_z`=439.89 WHERE `guid`=67309300 AND `id`=673093;
