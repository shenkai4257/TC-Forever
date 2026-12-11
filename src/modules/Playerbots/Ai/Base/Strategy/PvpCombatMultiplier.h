/*
 * This file is part of the mod-playerbots module for AzerothCore. See AUTHORS file for Copyright
 * information; released under GNU GPL v2 license, redistribute/modify under version 2 of the License,
 * or (at your option) any later version.
 */

#ifndef PLAYERBOTS_PVPCOMBATMULTIPLIER_H
#define PLAYERBOTS_PVPCOMBATMULTIPLIER_H

#include "Multiplier.h"

class PlayerbotAI;

class PvpCombatMultiplier : public Multiplier
{
public:
    PvpCombatMultiplier(PlayerbotAI* botAI) : Multiplier(botAI, "pvp combat") {}

    float GetValue(Action* action) override;
};

#endif
