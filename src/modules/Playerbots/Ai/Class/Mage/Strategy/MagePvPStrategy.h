/*
 * This file is part of the mod-playerbots module for AzerothCore. See AUTHORS file for Copyright
 * information; released under GNU GPL v2 license, redistribute/modify under version 2 of the License,
 * or (at your option) any later version.
 */

#ifndef PLAYERBOTS_MAGEPVPSTRATEGY_H
#define PLAYERBOTS_MAGEPVPSTRATEGY_H

#include "Strategy.h"

class PlayerbotAI;

// PvP overlay next to frost/fire/arcane: keeps the PvE nuke as filler while adding the PvP
// defensive/CC/interrupt decisions the spec rotations do not encode.
class MagePvPStrategy : public Strategy
{
public:
    MagePvPStrategy(PlayerbotAI* botAI) : Strategy(botAI) {}

    std::string const getName() override { return "mage pvp"; }
    void InitTriggers(std::vector<TriggerNode*>& triggers) override;
    void InitMultipliers(std::vector<Multiplier*>& multipliers) override;
};

#endif
