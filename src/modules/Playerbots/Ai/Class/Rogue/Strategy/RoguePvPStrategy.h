/*
 * This file is part of the mod-playerbots module for AzerothCore. See AUTHORS file for Copyright
 * information; released under GNU GPL v2 license, redistribute/modify under version 2 of the License,
 * or (at your option) any later version.
 */

#ifndef PLAYERBOTS_ROGUEPVPSTRATEGY_H
#define PLAYERBOTS_ROGUEPVPSTRATEGY_H

#include "Strategy.h"

class PlayerbotAI;

// PvP overlay kept separate from the spec strategies: it can be added next to combat/assassin/
// subtlety without evicting them, and its triggers are inert outside BG/duel/world PvP.
class RoguePvPStrategy : public Strategy
{
public:
    RoguePvPStrategy(PlayerbotAI* botAI) : Strategy(botAI) {}

    std::string const getName() override { return "rogue pvp"; }
    void InitTriggers(std::vector<TriggerNode*>& triggers) override;
    void InitMultipliers(std::vector<Multiplier*>& multipliers) override;
};

#endif
