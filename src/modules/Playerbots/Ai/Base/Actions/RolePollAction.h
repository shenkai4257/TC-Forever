/*
 * This file is part of the mod-playerbots module for AzerothCore. See AUTHORS file for Copyright
 * information; released under GNU GPL v2 license, redistribute/modify under version 2 of the License,
 * or (at your option) any later version.
 */

#ifndef PLAYERBOTS_ROLEPOLLACTION_H
#define PLAYERBOTS_ROLEPOLLACTION_H

#include "Action.h"

class PlayerbotAI;

// Answers the party role poll (CMSG_INITIATE_ROLE_POLL -> SMSG_ROLE_POLL_INFORM) with the bot's own
// duty role. 1.60 has no dungeon finder; the role poll is a party feature and the only role check a
// real client can start, so the bot must answer CMSG_SET_ROLE for itself.
class RolePollAction : public Action
{
public:
    RolePollAction(PlayerbotAI* botAI) : Action(botAI, "role poll") {}

    bool Execute(Event event) override;
};

#endif
