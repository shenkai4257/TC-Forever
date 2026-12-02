/*
 * This file is part of the mod-playerbots module for AzerothCore. See AUTHORS file for Copyright
 * information; released under GNU GPL v2 license, redistribute/modify under version 2 of the License,
 * or (at your option) any later version.
 */

#ifndef PLAYERBOTS_ATTACKERCOUNTVALUES_H
#define PLAYERBOTS_ATTACKERCOUNTVALUES_H

#include "NamedObjectContext.h"
#include "Value.h"

class PlayerbotAI;
class Unit;

class AttackerCountValue : public Uint8CalculatedValue, public Qualified
{
public:
    AttackerCountValue(PlayerbotAI* botAI, std::string const name = "attackers count")
        : Uint8CalculatedValue(botAI, name)
    {
    }

    Unit* GetTarget();
    uint8 Calculate() override;
};

class MyAttackerCountValue : public Uint8CalculatedValue, public Qualified
{
public:
    MyAttackerCountValue(PlayerbotAI* botAI, std::string const name = "my attackers count")
        : Uint8CalculatedValue(botAI, name)
    {
    }

    Unit* GetTarget();
    uint8 Calculate() override;
};

class HasAggroValue : public BoolCalculatedValue, public Qualified
{
public:
    HasAggroValue(PlayerbotAI* botAI, std::string const name = "has aggro") : BoolCalculatedValue(botAI, name) {}

    Unit* GetTarget();
    bool Calculate() override;
};

class BalancePercentValue : public Uint8CalculatedValue, public Qualified
{
public:
    BalancePercentValue(PlayerbotAI* botAI, std::string const name = "balance percentage")
        : Uint8CalculatedValue(botAI, name)
    {
    }

    Unit* GetTarget();
    uint8 Calculate() override;
};

// The attacker the tank has lost track of: one of the mobs engaged on the bot or its group whose
// current victim is somebody else. The per-target "lose aggro" check only ever sees the selected
// target, so a pack mob that turns on the healer goes unnoticed until it happens to be selected -
// this value looks across all attackers instead. "has aggro" decides what "on the tank" means, so
// a mob held by another tank of the group does not count as lost.
class AttackerWithoutAggroValue : public UnitCalculatedValue
{
public:
    AttackerWithoutAggroValue(PlayerbotAI* botAI,
                              std::string const name = "attacker without aggro",
                              uint32 checkInterval = 1 * IN_MILLISECONDS)
        : UnitCalculatedValue(botAI, name, checkInterval)
    {
    }

    Unit* Calculate() override;
};

#endif
