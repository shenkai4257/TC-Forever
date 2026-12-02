#include "ClassicTalentBuilds.h"
#include "SharedDefines.h"
#include <array>

namespace Playerbot::Classic {

namespace {

// 1.60 talent builds generated from the official client addon data (DungeonsForeverClass,
// Data_TalentPlans.lua "PvE" plan of each tree, Data_TalentTrees.lua for the node layout and row).
// Every list spends the level 60 points (51) and its rows open as a player's talent frame opens
// them: a row needs 5 points per row above it in the same tab. Ranks are bought in list order, so
// the list is sorted by tab, then row, then column and a levelling bot fills the rows in order.

// ---- Warrior ----
constexpr TalentPick kWarriorArms[] = {   // client plan: 武器·PvE
    { "Improved Heroic Strike", 3 }, { "Improved Rend", 3 }, { "Improved Tactical Mastery", 3 }, { "Improved Overpower", 2 },
    { "Anger Management", 1 }, { "Deep Wounds", 3 }, { "Spearing Strike", 1 }, { "Two-Handed Weapon Specialization", 3 },
    { "Impale", 2 }, { "Bloodthrill", 2 }, { "Sweeping Strikes", 1 }, { "Weaponmaster", 5 },
    { "Improved Slam", 2 }, { "Mortal Strike", 1 }, { "Booming Voice", 3 }, { "Cruelty", 5 },
    { "Unbridled Wrath", 5 }, { "Blood Craze", 3 }, { "Reckless Swings", 1 }, { "Improved Execute", 2 },
};
constexpr TalentPick kWarriorFury[] = {   // client plan: 狂怒·PvE
    { "Improved Heroic Strike", 3 }, { "Improved Rend", 3 }, { "Improved Charge", 1 }, { "Improved Tactical Mastery", 3 },
    { "Anger Management", 1 }, { "Deep Wounds", 3 }, { "Booming Voice", 2 }, { "Cruelty", 5 },
    { "Unbridled Wrath", 5 }, { "Furious Precision", 3 }, { "Enrage", 5 }, { "Dual Wield Specialization", 5 },
    { "Reckless Swings", 1 }, { "Improved Execute", 2 }, { "Improved Berserker Rage", 2 }, { "Death Wish", 1 },
    { "Improved Whirlwind", 2 }, { "Flurry", 3 }, { "Bloodthirst", 1 },
};
constexpr TalentPick kWarriorProtection[] = {   // client plan: 防护·PvE
    { "Cruelty", 5 }, { "Unbridled Wrath", 3 }, { "Improved Bloodrage", 2 }, { "Shield Specialization", 5 },
    { "Iron Will", 5 }, { "Anticipation", 5 }, { "Improved Revenge", 2 }, { "Last Stand", 1 },
    { "Master of Defense", 2 }, { "Improved Disarm", 3 }, { "Defiance", 3 }, { "Improved Sunder Armor", 3 },
    { "Improved Shield Wall", 2 }, { "Concussion Blow", 1 }, { "Focused Rage", 3 }, { "Bastion", 5 },
    { "Shield Slam", 1 },
};

// ---- Paladin ----
constexpr TalentPick kPaladinRetribution[] = {   // client plan: 惩戒·PvE
    { "Divine Strength", 5 }, { "Improved Seals", 5 }, { "Holy Conduit", 2 }, { "Divine Intellect", 5 },
    { "Precision", 3 }, { "Benediction", 5 }, { "Improved Judgement", 2 }, { "Conviction", 3 },
    { "Sanctified Judgement", 3 }, { "Vindication", 1 }, { "Seal of Command", 1 }, { "Pursuit of Justice", 2 },
    { "Sacred Arbiter", 1 }, { "Two-Handed Weapon Specialization", 3 }, { "Repentance", 1 }, { "Vengeance", 3 },
    { "Champion of the Light", 5 }, { "Unsealed Wrath", 1 },
};
constexpr TalentPick kPaladinHoly[] = {   // client plan: 神圣·PvE
    { "Spiritual Focus", 5 }, { "Healing Light", 3 }, { "Reverence", 2 }, { "Purifying Power", 2 },
    { "Divine Favor", 1 }, { "Illumination", 5 }, { "Divine Precision", 1 }, { "Infusion of Light", 2 },
    { "Oath of Light", 1 }, { "Holy Shock", 1 }, { "Boundless Light", 2 }, { "Holy Power", 5 },
    { "Light's Vigil", 1 }, { "Divine Intellect", 5 }, { "Guardian's Favor", 2 }, { "Sacred Duty", 2 },
    { "Benediction", 5 }, { "Conviction", 3 }, { "Sanctified Judgement", 3 },
};
constexpr TalentPick kPaladinProtection[] = {   // client plan: 防护·PvE
    { "Divine Strength", 5 }, { "Improved Seals", 3 }, { "Divine Intellect", 5 }, { "Redoubt", 5 },
    { "Precision", 3 }, { "Sacred Duty", 2 }, { "Templar's Bulwark", 1 }, { "Improved Hammer of Justice", 1 },
    { "Shield Specialization", 2 }, { "Toughness", 5 }, { "Swift Judgement", 1 }, { "Improved Righteous Fury", 3 },
    { "Anticipation", 5 }, { "Holy Shield", 1 }, { "Reckoning", 5 }, { "Iron Creed", 3 },
    { "Shieldsworn", 1 },
};

// ---- Hunter ----
constexpr TalentPick kHunterMarksmanship[] = {   // client plan: 射击·PvE
    { "Lethal Attacks", 5 }, { "Improved Stings", 3 }, { "Efficiency", 5 }, { "Careful Aim", 5 },
    { "Rapid Killing", 2 }, { "Lone Wolf", 1 }, { "Trueshot Aura", 1 }, { "Mortal Shots", 5 },
    { "Rapid Recuperation", 2 }, { "Barrage", 3 }, { "Ranged Weapon Specialization", 5 }, { "Sniper Shot", 1 },
    { "Improved Tracking", 5 }, { "Survivalist", 5 }, { "Surefooted", 3 },
};
constexpr TalentPick kHunterBeastMastery[] = {   // client plan: 兽王·PvE
    { "Deadly Aspects", 5 }, { "Endurance Training", 3 }, { "Focused Fire", 2 }, { "Bestial Swiftness", 1 },
    { "Unleashed Fury", 5 }, { "Ferocity", 5 }, { "Summon Hawk", 1 }, { "Intimidation", 1 },
    { "Bestial Discipline", 2 }, { "Frenzy", 5 }, { "Bestial Wrath", 1 }, { "Lethal Attacks", 5 },
    { "Efficiency", 3 }, { "Careful Aim", 5 }, { "Rapid Killing", 2 }, { "Trueshot Aura", 1 },
    { "Mortal Shots", 4 },
};
constexpr TalentPick kHunterSurvival[] = {   // client plan: 生存·PvE
    { "Lethal Attacks", 5 }, { "Efficiency", 3 }, { "Careful Aim", 5 }, { "Rapid Killing", 2 },
    { "Trueshot Aura", 1 }, { "Mortal Shots", 5 }, { "Improved Tracking", 5 }, { "Entrapment", 1 },
    { "Survivalist", 5 }, { "Clever Traps", 2 }, { "Surefooted", 3 }, { "Deterrence", 1 },
    { "Survival Tactics", 2 }, { "Counterattack", 1 }, { "Resourcefulness", 2 }, { "Expose Prey", 1 },
    { "Survivalist's Discipline", 2 }, { "Lightning Reflexes", 5 },
};

// ---- Rogue ----
constexpr TalentPick kRogueCombat[] = {   // client plan: 战斗·PvE
    { "Malice", 5 }, { "Ruthlessness", 3 }, { "Improved Slice and Dice", 3 }, { "Vigor", 2 },
    { "Lethality", 2 }, { "Cold Blood", 1 }, { "Coup de Grace", 3 }, { "Efficient Strikes", 2 },
    { "Deflection", 3 }, { "Precision", 3 }, { "Endurance", 2 }, { "Composure", 2 },
    { "Flawless Execution", 1 }, { "Weapon Expertise", 2 }, { "Aggression", 3 }, { "Dual Wield Specialization", 2 },
    { "Blade Flurry", 1 }, { "Hack and Slash", 5 }, { "Flash of Steel", 5 }, { "Adrenaline Rush", 1 },
};
constexpr TalentPick kRogueAssassination[] = {   // client plan: 奇袭·PvE
    { "Malice", 5 }, { "Ruthlessness", 3 }, { "Improved Slice and Dice", 3 }, { "Vigor", 2 },
    { "Lethality", 2 }, { "Vile Poisons", 5 }, { "Cold Blood", 1 }, { "Improved Poisons", 5 },
    { "Relentless Strikes", 5 }, { "Venom", 1 }, { "Seal Fate", 3 }, { "Mutilate", 1 },
    { "Coup de Grace", 3 }, { "Lightning Reflexes", 2 }, { "Puncturing Wounds", 2 }, { "Precision", 3 },
    { "Opportunity", 5 },
};
constexpr TalentPick kRogueSubtlety[] = {   // client plan: 敏锐·PvE
    { "Malice", 5 }, { "Ruthlessness", 3 }, { "Improved Slice and Dice", 2 }, { "Blood Splatter", 1 },
    { "Lethality", 2 }, { "Coup de Grace", 3 }, { "Efficient Strikes", 2 }, { "Precision", 2 },
    { "Setup", 1 }, { "Opportunity", 5 }, { "Dirty Deeds", 2 }, { "Improved Ambush", 3 },
    { "Initiative", 3 }, { "Premeditation", 1 }, { "Serrated Blades", 3 }, { "Elusiveness", 2 },
    { "Ghostly Strike", 1 }, { "Heightened Senses", 2 }, { "Preparation", 1 }, { "Hemorrhage", 1 },
    { "Boot Knife", 5 }, { "Death Mark", 1 },
};

// ---- Priest ----
constexpr TalentPick kPriestHoly[] = {   // client plan: 神圣·PvE
    { "Twin Disciplines", 5 }, { "Silent Resolve", 3 }, { "Mental Strength", 3 }, { "Mental Agility", 1 },
    { "Inner Focus", 1 }, { "Improved Power Word: Shield", 2 }, { "Meditation", 3 }, { "Improved Renew", 3 },
    { "Holy Specialization", 5 }, { "Divine Fury", 5 }, { "Holy Nova", 1 }, { "Inspiration", 3 },
    { "Improved Healing", 3 }, { "Holy Binding", 1 }, { "Litany of Light", 2 }, { "Spirit of Redemption", 1 },
    { "Spiritual Guidance", 5 }, { "Spiritual Healing", 3 }, { "Prayer of Mending", 1 },
};
constexpr TalentPick kPriestDiscipline[] = {   // client plan: 戒律·PvE
    { "Twin Disciplines", 5 }, { "Silent Resolve", 2 }, { "Mental Strength", 5 }, { "Mental Agility", 2 },
    { "Inner Focus", 1 }, { "Improved Power Word: Shield", 3 }, { "Meditation", 3 }, { "Soul Warding", 1 },
    { "Penance", 1 }, { "Renewed Hope", 5 }, { "Divine Aegis", 3 }, { "Power Infusion", 1 },
    { "Holy Specialization", 5 }, { "Spell Warding", 2 }, { "Divine Fury", 5 }, { "Inspiration", 3 },
    { "Improved Healing", 3 }, { "Holy Binding", 1 },
};
constexpr TalentPick kPriestShadow[] = {   // client plan: 暗影·PvE
    { "Twin Disciplines", 5 }, { "Silent Resolve", 3 }, { "Mental Strength", 2 }, { "Mental Agility", 3 },
    { "Inner Focus", 1 }, { "Improved Power Word: Shield", 2 }, { "Meditation", 2 }, { "Shadow Focus", 5 },
    { "Blackout", 1 }, { "Improved Mind Blast", 5 }, { "Improved Shadow Word: Pain", 2 }, { "Shadow Reach", 2 },
    { "Mind Flay", 1 }, { "Improved Mind Flay", 2 }, { "Vampiric Embrace", 1 }, { "Shadow Weaving", 3 },
    { "Silence", 1 }, { "Devouring Contagion", 2 }, { "Early Demise", 2 }, { "Darkness", 5 },
    { "Shadowform", 1 },
};

// ---- Shaman ----
constexpr TalentPick kShamanEnhancement[] = {   // client plan: 增强·PvE
    { "Convection", 5 }, { "Concussion", 5 }, { "Elemental Devastation", 3 }, { "Reverberation", 3 },
    { "Elemental Focus", 1 }, { "Thundering Strikes", 5 }, { "Ancestral Knowledge", 5 }, { "Mental Dexterity", 3 },
    { "Elemental Weapons", 3 }, { "Shamanistic Focus", 1 }, { "Flurry", 5 }, { "Stormstrike", 1 },
    { "Spirit Weapons", 1 }, { "Mental Quickness", 2 }, { "Improved Stormstrike", 2 }, { "Maelstrom Weapon", 5 },
    { "Rage of the Farseer", 1 },
};
constexpr TalentPick kShamanElemental[] = {   // client plan: 元素·PvE
    { "Convection", 5 }, { "Concussion", 5 }, { "Reverberation", 5 }, { "Elemental Alacrity", 3 },
    { "Call of Flame", 3 }, { "Elemental Focus", 1 }, { "Eye of the Storm", 3 }, { "Elemental Reach", 1 },
    { "Call of Thunder", 1 }, { "Lightning Overload", 3 }, { "Elemental Fury", 5 }, { "Lightning Mastery", 1 },
    { "Thundering Strikes", 5 }, { "Ancestral Knowledge", 5 }, { "Tidal Focus", 5 },
};
constexpr TalentPick kShamanRestoration[] = {   // client plan: 恢复·PvE
    { "Thundering Strikes", 3 }, { "Ancestral Knowledge", 5 }, { "Improved Healing Wave", 5 }, { "Tidal Focus", 5 },
    { "Mindfulness", 3 }, { "Totemic Focus", 5 }, { "Ancestral Healing", 3 }, { "Water Shield", 1 },
    { "Tidal Mastery", 5 }, { "Restorative Totems", 5 }, { "Mana Tide Totem", 1 }, { "Healing Way", 3 },
    { "Nature's Swiftness", 1 }, { "Purification", 5 }, { "Riptide", 1 },
};

// ---- Mage ----
constexpr TalentPick kMageFrost[] = {   // client plan: 冰霜·PvE
    { "Improved Channeling", 5 }, { "Arcane Subtlety", 2 }, { "Arcane Concentration", 5 }, { "Missile Barrage", 2 },
    { "Arcane Impact", 3 }, { "Arcane Meditation", 3 }, { "Frost Warding", 2 }, { "Improved Frostbolt", 5 },
    { "Precision", 3 }, { "Ice Shards", 5 }, { "Frostbite", 2 }, { "Frost Channeling", 3 },
    { "Ice Lance", 1 }, { "Arctic Reach", 2 }, { "Ice Block", 1 }, { "Shatter", 3 },
    { "Cold Snap", 1 }, { "Fingers of Frost", 2 }, { "Ice Barrier", 1 },
};
constexpr TalentPick kMageFire[] = {   // client plan: 火焰·PvE
    { "Improved Channeling", 5 }, { "Arcane Subtlety", 2 }, { "Arcane Concentration", 5 }, { "Missile Barrage", 2 },
    { "Incineration", 5 }, { "Accelerant", 5 }, { "Ignite", 5 }, { "Burning Soul", 2 },
    { "Pyroblast", 1 }, { "Improved Fire Blast", 2 }, { "Improved Scorch", 3 }, { "Heating Up", 1 },
    { "Master of Elements", 3 }, { "Critical Mass", 3 }, { "Fire Power", 3 }, { "Combustion", 1 },
    { "Precision", 3 },
};
constexpr TalentPick kMageArcane[] = {   // client plan: 奥术·PvE
    { "Improved Channeling", 5 }, { "Arcane Resilience", 2 }, { "Arcane Subtlety", 2 }, { "Magic Absorption", 2 },
    { "Arcane Concentration", 5 }, { "Missile Barrage", 2 }, { "Arcane Geometry", 2 }, { "Arcane Impact", 3 },
    { "Arcane Blast", 1 }, { "Arcane Meditation", 3 }, { "Arcane Wrath", 1 }, { "Presence of Mind", 1 },
    { "Arcane Mind", 5 }, { "Arcane Instability", 3 }, { "Arcane Power", 1 }, { "Incineration", 5 },
    { "Accelerant", 5 }, { "Precision", 3 },
};

// ---- Warlock ----
constexpr TalentPick kWarlockAffliction[] = {   // client plan: 痛苦·PvE
    { "Improved Life Tap", 1 }, { "Suppression", 5 }, { "Improved Corruption", 5 }, { "Grim Reach", 2 },
    { "Soul Harvest", 2 }, { "Improved Drains", 3 }, { "Improved Bane of Agony", 2 }, { "Pandemic", 3 },
    { "Malevolence", 5 }, { "Nightfall", 2 }, { "Siphon Life", 1 }, { "Soul Siphon", 3 },
    { "Shadow Mastery", 5 }, { "Wrack", 1 }, { "Improved Health Funnel", 2 }, { "Demonic Embrace", 5 },
    { "Fel Vitality", 3 }, { "Demonic Sacrifice", 1 },
};
constexpr TalentPick kWarlockDemonology[] = {   // client plan: 恶魔·PvE
    { "Demonic Embrace", 5 }, { "Unholy Power", 1 }, { "Demonic Aegis", 2 }, { "Fel Vitality", 3 },
    { "Demonic Energies", 2 }, { "Improved Sayaad", 3 }, { "Demonic Sacrifice", 1 }, { "Master Summoner", 2 },
    { "Decimation", 2 }, { "Soul Link", 1 }, { "Demonic Knowledge", 3 }, { "Master Demonologist", 5 },
    { "Demonic Pact", 1 }, { "Destructive Reach", 2 }, { "Improved Shadow Bolt", 5 }, { "Bane", 5 },
    { "Cataclysm", 3 }, { "Ruin", 5 },
};
constexpr TalentPick kWarlockDestruction[] = {   // client plan: 毁灭·PvE
    { "Improved Life Tap", 2 }, { "Suppression", 5 }, { "Grim Reach", 2 }, { "Demonic Embrace", 5 },
    { "Demonic Aegis", 2 }, { "Fel Vitality", 3 }, { "Demonic Sacrifice", 1 }, { "Destructive Reach", 1 },
    { "Improved Shadow Bolt", 5 }, { "Bane", 5 }, { "Cataclysm", 3 }, { "Ruin", 5 },
    { "Shadowburn", 1 }, { "Agonizing Flames", 3 }, { "Conflagrate", 1 }, { "Bane of Havoc", 1 },
    { "Shadow and Flame", 5 }, { "Incinerate", 1 },
};

// ---- Druid ----
constexpr TalentPick kDruidBalance[] = {   // client plan: 平衡·PvE
    { "Improved Wrath", 5 }, { "Genesis", 5 }, { "Moonglow", 3 }, { "Improved Moonfire", 2 },
    { "Nature's Majesty", 2 }, { "Nature's Reach", 2 }, { "Nature's Splendor", 1 }, { "Insect Swarm", 1 },
    { "Vengeance", 5 }, { "Improved Starfire", 5 }, { "Nature's Grace", 1 }, { "Eclipse", 3 },
    { "Moonfury", 5 }, { "Moonkin Form", 1 }, { "Nature's Focus", 5 }, { "Naturalist", 5 },
};
constexpr TalentPick kDruidFeralCat[] = {   // client plan: 野性·PvE
    { "Ferocity", 5 }, { "Feral Swiftness", 2 }, { "Feral Instinct", 3 }, { "Thick Hide", 3 },
    { "Shredding Attacks", 3 }, { "Savage Fury", 2 }, { "Feral Charge", 1 }, { "Sharpened Claws", 2 },
    { "Predatory Strikes", 3 }, { "Lacerate", 1 }, { "Blood Frenzy", 2 }, { "Leader of the Pack", 1 },
    { "Natural Instinct", 2 }, { "Rend and Tear", 5 }, { "Natural Reaction", 5 }, { "Primal Bite", 1 },
    { "Heart of the Wild", 5 }, { "Naturalist", 5 },
};
constexpr TalentPick kDruidRestoration[] = {   // client plan: 恢复·PvE
    { "Genesis", 5 }, { "Moonglow", 3 }, { "Nature's Majesty", 2 }, { "Nature's Splendor", 1 },
    { "Nature's Focus", 5 }, { "Naturalist", 5 }, { "Reflection", 3 }, { "Subtlety", 3 },
    { "Gift of Nature", 5 }, { "Bloom", 1 }, { "Tranquil Spirit", 2 }, { "Improved Rejuvenation", 3 },
    { "Swiftmend", 1 }, { "Nature's Swiftness", 1 }, { "Living Spirit", 3 }, { "Improved Tranquility", 2 },
    { "Improved Regrowth", 5 }, { "Wild Growth", 1 },
};

// Feral bear keeps the hand written tank list: the client addon has no bear plan (its feral plan is the cat one),
// and a bear without Thick Hide, Feral Charge or Brutal Impact cannot hold a dungeon. Spend: 48 points, the walk
// fills the rest by row.
constexpr TalentPick kDruidFeralBear[] = {
    { "Ferocity", 5 }, { "Thick Hide", 5 }, { "Feral Charge", 1 }, { "Sharpened Claws", 3 },
    { "Feral Swiftness", 2 }, { "Predatory Strikes", 3 }, { "Savage Fury", 2 }, { "Blood Frenzy", 2 },
    { "Furor", 5 }, { "Leader of the Pack", 1 }, { "Heart of the Wild", 5 }, { "Brutal Impact", 2 },
    { "Feral Instinct", 3 }, { "Natural Shapeshifter", 3 }, { "Lacerate", 1 }, { "Reflection", 2 }, { "Subtlety", 3 },
};

// Class default first: it wins ties when a bot's talents fit several builds.
constexpr std::array<TalentBuild, 28> kBuilds = {{
    { CLASS_WARRIOR,  71, kWarriorArms },
    { CLASS_WARRIOR,  72, kWarriorFury },
    { CLASS_WARRIOR,  73, kWarriorProtection },
    { CLASS_PALADIN,  70, kPaladinRetribution },
    { CLASS_PALADIN,  65, kPaladinHoly },
    { CLASS_PALADIN,  66, kPaladinProtection },
    { CLASS_HUNTER, 254, kHunterMarksmanship },
    { CLASS_HUNTER, 253, kHunterBeastMastery },
    { CLASS_HUNTER, 255, kHunterSurvival },
    { CLASS_ROGUE, 260, kRogueCombat },
    { CLASS_ROGUE, 259, kRogueAssassination },
    { CLASS_ROGUE, 261, kRogueSubtlety },
    { CLASS_PRIEST, 257, kPriestHoly },
    { CLASS_PRIEST, 256, kPriestDiscipline },
    { CLASS_PRIEST, 258, kPriestShadow },
    { CLASS_SHAMAN, 263, kShamanEnhancement },
    { CLASS_SHAMAN, 262, kShamanElemental },
    { CLASS_SHAMAN, 264, kShamanRestoration },
    { CLASS_MAGE,  64, kMageFrost },
    { CLASS_MAGE,  63, kMageFire },
    { CLASS_MAGE,  62, kMageArcane },
    { CLASS_WARLOCK, 265, kWarlockAffliction },
    { CLASS_WARLOCK, 266, kWarlockDemonology },
    { CLASS_WARLOCK, 267, kWarlockDestruction },
    { CLASS_DRUID, 102, kDruidBalance },
    { CLASS_DRUID, 103, kDruidFeralCat },
    { CLASS_DRUID, 104, kDruidFeralBear },
    { CLASS_DRUID, 105, kDruidRestoration },
}};

} // namespace

std::span<TalentBuild const> GetTalentBuilds()
{
    return kBuilds;
}

std::span<TalentPick const> GetTalentBuild(uint8 cls, uint32 spec)
{
    for (TalentBuild const& b : kBuilds)
        if (b.cls == cls && b.spec == spec)
            return b.picks;
    return {};
}

} // namespace Playerbot::Classic
