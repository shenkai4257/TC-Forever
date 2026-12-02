/*
 * This file is part of the mod-playerbots module for AzerothCore. See AUTHORS file for Copyright
 * information; released under GNU GPL v2 license, redistribute/modify under version 2 of the License,
 * or (at your option) any later version.
 */

#ifndef PLAYERBOTS_PALADINBLESSINGPARTYACTION_H
#define PLAYERBOTS_PALADINBLESSINGPARTYACTION_H

#include "GenericSpellActions.h"

class PlayerbotAI;

// Blesses one group member per call, chosen by PartyMemberWithoutBlessingValue.
//
// A greater blessing needs Symbol of Kings (item 21177) and exists for a raid group; in a party -
// or without the reagent - the normal blessing is what a real paladin hands out. The previous
// implementation only ever tried the greater variant and gave up when the reagent was missing,
// which is why no blessing was ever applied at all.
class CastBlessingOnPartyAction : public BuffOnPartyAction
{
public:
    CastBlessingOnPartyAction(PlayerbotAI* botAI, std::string const spell) : BuffOnPartyAction(botAI, spell) {}

    Value<Unit*>* GetTargetValue() override;
    bool Execute(Event event) override;
};

#endif
