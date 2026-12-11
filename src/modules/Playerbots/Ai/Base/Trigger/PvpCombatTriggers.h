/*
 * This file is part of the mod-playerbots module for AzerothCore. See AUTHORS file for Copyright
 * information; released under GNU GPL v2 license, redistribute/modify under version 2 of the License,
 * or (at your option) any later version.
 */

#ifndef PLAYERBOTS_PVPCOMBATTRIGGERS_H
#define PLAYERBOTS_PVPCOMBATTRIGGERS_H

#include "SharedDefines.h"
#include "Trigger.h"

class PlayerbotAI;

class PvpInterruptWindowTrigger : public Trigger
{
public:
    PvpInterruptWindowTrigger(PlayerbotAI* botAI)
        : Trigger(botAI, "pvp interrupt window", 100), maxRemainingMs(1500) {}
    PvpInterruptWindowTrigger(PlayerbotAI* botAI, std::string const name, int32 maxRemainingMs)
        : Trigger(botAI, name, 100), maxRemainingMs(maxRemainingMs) {}

    bool IsActive() override;

private:
    int32 maxRemainingMs;
};

class PvpSelfIncapacitatedTrigger : public Trigger
{
public:
    PvpSelfIncapacitatedTrigger(PlayerbotAI* botAI) : Trigger(botAI, "pvp self incapacitated", 100) {}

    bool IsActive() override;
};

class PvpSelfMovementImpairedTrigger : public Trigger
{
public:
    PvpSelfMovementImpairedTrigger(PlayerbotAI* botAI) : Trigger(botAI, "pvp self movement impaired", 100) {}

    bool IsActive() override;
};

class PvpSelfSilencedTrigger : public Trigger
{
public:
    PvpSelfSilencedTrigger(PlayerbotAI* botAI) : Trigger(botAI, "pvp self silenced", 100) {}

    bool IsActive() override;
};

class PvpTrinketReadyTrigger : public Trigger
{
public:
    PvpTrinketReadyTrigger(PlayerbotAI* botAI) : Trigger(botAI, "pvp trinket ready", 100) {}

    bool IsActive() override;
};

class PvpTargetImmuneTrigger : public Trigger
{
public:
    PvpTargetImmuneTrigger(PlayerbotAI* botAI) : Trigger(botAI, "pvp target immune", 100) {}

    bool IsActive() override;
};

class PvpTargetCcBreakableTrigger : public Trigger
{
public:
    PvpTargetCcBreakableTrigger(PlayerbotAI* botAI) : Trigger(botAI, "pvp target cc breakable", 100) {}

    bool IsActive() override;
};

class PvpTargetDrReadyTrigger : public Trigger
{
public:
    PvpTargetDrReadyTrigger(PlayerbotAI* botAI, std::string const name, DiminishingGroup group,
                            DiminishingLevels maxLevel)
        : Trigger(botAI, name, 100), group(group), maxLevel(maxLevel) {}

    bool IsActive() override;

private:
    DiminishingGroup group;
    DiminishingLevels maxLevel;
};

class PvpTargetOutOfCombatTrigger : public Trigger
{
public:
    PvpTargetOutOfCombatTrigger(PlayerbotAI* botAI) : Trigger(botAI, "pvp target out of combat", 250) {}

    bool IsActive() override;
};

class PvpTargetStealthedTrigger : public Trigger
{
public:
    PvpTargetStealthedTrigger(PlayerbotAI* botAI) : Trigger(botAI, "pvp target stealthed", 250) {}

    bool IsActive() override;
};

class PvpTargetInMeleeTrigger : public Trigger
{
public:
    PvpTargetInMeleeTrigger(PlayerbotAI* botAI) : Trigger(botAI, "pvp target in melee", 100) {}

    bool IsActive() override;
};

class PvpTargetFrozenTrigger : public Trigger
{
public:
    PvpTargetFrozenTrigger(PlayerbotAI* botAI) : Trigger(botAI, "pvp target frozen", 100) {}

    bool IsActive() override;
};

class PvpLowHealthTrigger : public Trigger
{
public:
    PvpLowHealthTrigger(PlayerbotAI* botAI, std::string const name, uint32 threshold)
        : Trigger(botAI, name, 100), threshold(threshold) {}

    bool IsActive() override;

private:
    uint32 threshold;
};

class PvpTargetFearWardTrigger : public Trigger
{
public:
    PvpTargetFearWardTrigger(PlayerbotAI* botAI) : Trigger(botAI, "pvp target fear ward", 250) {}

    bool IsActive() override;
};

#endif
