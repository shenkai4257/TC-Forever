-- Thunder Bluff (WoW Forever), BUGS-ALL 387 (Slader 11-25): Boarton Shadetotem 205729 "is missing and can't be spawned by id".
-- He was there all along (spawn 21200545, and .npc add made one too, dev 2026-11-30), but nobody could see him: his template aura
-- 431980 "[DNT] Tauren Rogue Questgiver Invisibility" (from the live sniff, 2026_10_01_03) is invisibility type 7 at 1000 (client
-- SpellEffect.db2), and no player had the matching detection. Its partner in the client data is 431981 "[DNT] Tauren Rogue
-- Questgiver Grant Visibility": detection type 7 at 1000 as a friendly area aura (20 yd) on the one who has it; nothing of ours gave
-- it. Live, everyone in Thunder Bluff sees him "in stealth behind Pakwa the bag vendor": an orc mage, a troll rogue who trained
-- with him and a tauren shaman who took his quest (Wowhead Forever npc=205729 comments, 2026-09-30 to 11-17). So players in Thunder
-- Bluff (zone 1638) get 431981 while they are there. INFERRED: the area live uses for it (the whole city here), and that it has no
-- other requirement (all three commenters of different races and classes saw him). Safe to run again.
DELETE FROM `spell_area` WHERE `spell`=431981 AND `area`=1638;
INSERT INTO `spell_area` (`spell`,`area`,`quest_start`,`quest_start_status`,`quest_end_status`,`quest_end`,`aura_spell`,`racemask`,`gender`,`flags`) VALUES
(431981,1638,0,0,0,0,0,0,2,1);   -- autocast on entering; always removed on leaving
