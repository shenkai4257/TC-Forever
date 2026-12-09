/*
 * This file is part of the mod-playerbots module for AzerothCore. See AUTHORS file for Copyright
 * information; released under GNU GPL v2 license, redistribute/modify under version 2 of the License,
 * or (at your option) any later version.
 */

#ifndef PLAYERBOTS_BATTLEGROUNDJOINACTION_H
#define PLAYERBOTS_BATTLEGROUNDJOINACTION_H

#include "Action.h"
#include "DBCEnums.h"

class PlayerbotAI;

struct CreatureData;

class BGJoinAction : public Action
{
public:
    BGJoinAction(PlayerbotAI* botAI, std::string const name = "bg join") : Action(botAI, name) {}

    // Sends the join packet for a bot directly, without the bot's AI engine. RandomPlayerbotMgr fills a
    // queue on its own tick with it: a bot that is fighting (combat engine running) rarely reaches the
    // non-combat "bg" strategy, so relying on the action alone left the queue almost empty.
    static bool Enqueue(Player* bot, BattlegroundQueueTypeId queueTypeId);

    bool isUseful() override;
    bool canJoinBg(BattlegroundQueueTypeId queueTypeId, BattlegroundBracketId bracketId);
    virtual bool shouldJoinBg(BattlegroundQueueTypeId queueTypeId, BattlegroundBracketId bracketId);
    bool Execute(Event event) override;

protected:
    bool JoinQueue(uint32 type);
    std::vector<uint32> bgList;
};

class FreeBGJoinAction : public BGJoinAction
{
public:
    FreeBGJoinAction(PlayerbotAI* botAI, std::string const name = "free bg join") : BGJoinAction(botAI, name) {}

    bool shouldJoinBg(BattlegroundQueueTypeId queueTypeId, BattlegroundBracketId bracketId) override;
};

class BGLeaveAction : public Action
{
public:
    BGLeaveAction(PlayerbotAI* botAI, std::string const name = "bg leave") : Action(botAI, name) {}

    bool Execute(Event event) override;
};

class BGStatusAction : public Action
{
public:
    BGStatusAction(PlayerbotAI* botAI) : Action(botAI, "bg status") {}

    bool Execute(Event event) override;
    bool isUseful() override;
    static bool LeaveBG(PlayerbotAI* botAI);
    // Accepts an outstanding battleground invite for a bot, from anywhere (no botAI needed): the randombot
    // manager uses it because the "bg invite active" trigger only runs in the bot's non-combat engine.
    static bool AcceptInvite(Player* bot);
};

class BGStatusCheckAction : public Action
{
public:
    BGStatusCheckAction(PlayerbotAI* botAI, std::string const name = "bg status check") : Action(botAI, name) {}

    bool Execute(Event event) override;
    bool isUseful() override;
};

class BGStrategyCheckAction : public Action
{
public:
    BGStrategyCheckAction(PlayerbotAI* botAI, std::string const name = "bg strategy check") : Action(botAI, name) {}

    bool Execute(Event event) override;
};
#endif
