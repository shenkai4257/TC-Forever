/*
 * This file is part of the mod-playerbots module for AzerothCore. See AUTHORS file for Copyright
 * information; released under GNU GPL v2 license, redistribute/modify under version 2 of the License,
 * or (at your option) any later version.
 */

#ifndef PLAYERBOTS_CLASSPVPSTRATEGY_H
#define PLAYERBOTS_CLASSPVPSTRATEGY_H

#include "Strategy.h"
#include <string>
#include <utility>

class PlayerbotAI;

// Shared PvP overlay for the remaining classes. The trigger table is keyed by class; every class
// still registers its own strategy name ("warrior pvp", "paladin pvp", ...) so it can be added,
// removed and diagnosed independently, but the wiring lives in one place.
class ClassPvPStrategy : public Strategy
{
public:
    ClassPvPStrategy(PlayerbotAI* botAI, std::string name) : Strategy(botAI), name(std::move(name)) {}

    std::string const getName() override { return name; }
    void InitTriggers(std::vector<TriggerNode*>& triggers) override;
    void InitMultipliers(std::vector<Multiplier*>& multipliers) override;

private:
    std::string name;
};

#endif
