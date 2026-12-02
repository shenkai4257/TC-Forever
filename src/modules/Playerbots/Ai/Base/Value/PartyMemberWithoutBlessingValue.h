/*
 * This file is part of the mod-playerbots module for AzerothCore. See AUTHORS file for Copyright
 * information; released under GNU GPL v2 license, redistribute/modify under version 2 of the License,
 * or (at your option) any later version.
 */

#ifndef PLAYERBOTS_PARTYMEMBERWITHOUTBLESSINGVALUE_H
#define PLAYERBOTS_PARTYMEMBERWITHOUTBLESSINGVALUE_H

#include "PartyMemberWithoutAuraValue.h"

// Picks the party member that should receive the paladin's blessing.
//
// Slot rule of 1.60: a character holds one blessing PER PALADIN (a second cast by the same paladin
// overwrites its own), while different paladins can each stack their own - so three paladins can
// cover all three blessings on the same character.
//
// The qualifier is a comma separated list of the aura names that make up one blessing slot
// (normally "<blessing>,greater <blessing>"). Which targets the value returns is driven by what
// each target still misses, in this order:
//   Kings  - first for every target; with one paladin in the group it is the best general blessing
//   Might  - next for melee targets,  Wisdom - next for mana targets
//   the remaining kind after that
// So one paladin gives everybody Kings, a second one adds Might to melee and Wisdom to casters,
// and a third one fills in whatever is left. The blessing kind is never chosen from the casting
// paladin's spec - it follows what the target is still missing.

class PartyMemberWithoutBlessingValue : public PartyMemberWithoutAuraValue
{
public:
    PartyMemberWithoutBlessingValue(PlayerbotAI* botAI, std::string const name = "party member without blessing")
        : PartyMemberWithoutAuraValue(botAI, name)
    {
    }

protected:
    Unit* Calculate() override;
};

#endif
