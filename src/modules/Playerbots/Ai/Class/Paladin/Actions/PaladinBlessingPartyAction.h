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
// In a raid the action upgrades to the Greater Blessing when the bot knows the rank, carries a
// Symbol of Kings (item 21177) and the server-side spell carries an effect; a party, a missing
// reagent or a spell without effects keeps the normal blessing.
class CastBlessingOnPartyAction : public BuffOnPartyAction
{
public:
    CastBlessingOnPartyAction(PlayerbotAI* botAI, std::string const spell) : BuffOnPartyAction(botAI, spell) {}

    Value<Unit*>* GetTargetValue() override;
    bool Execute(Event event) override;
};

#endif
