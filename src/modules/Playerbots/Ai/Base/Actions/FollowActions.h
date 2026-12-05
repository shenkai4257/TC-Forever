/*
 * This file is part of the mod-playerbots module for AzerothCore. See AUTHORS file for Copyright
 * information; released under GNU GPL v2 license, redistribute/modify under version 2 of the License,
 * or (at your option) any later version.
 */

#ifndef PLAYERBOTS_FOLLOWACTIONS_H
#define PLAYERBOTS_FOLLOWACTIONS_H

#include "MovementActions.h"

class PlayerbotAI;

class FollowAction : public MovementAction
{
public:
    FollowAction(PlayerbotAI* botAI, std::string const name = "follow") : MovementAction(botAI, name) {}

    bool Execute(Event event) override;
    bool isUseful() override;
    bool CanDeadFollow(Unit* target);

    // Random "human-like" hop while following the master: one jump now, a second one 3-4 s later
    // (and only once the bot has landed). Static so a GM command can trigger a single jump
    // directly for visual testing without moving the master around.
    static bool DoRandomJump(Player* bot);

private:
    // State for the MoveFollow-based formation follow (see Execute): the core follow generator
    // keeps its own (range, angle) from MoveFollow(), so remember what we handed it and only
    // rebuild the generator when the formation slot moves noticeably.
    ObjectGuid lastFollowTarget;
    float lastFollowRange = -1.0f;
    float lastFollowAngle = 0.0f;

    // Random jump state (values from the 1.60 client jump packet: z=-7.96 vertical, xy=7.00
    // horizontal, g=19.6 -> 1.62y high, 5.69y far, 0.812s airborne).
    uint32 lastJumpTime = 0;
    bool pendingSecondJump = false;
    uint32 secondJumpTime = 0;
};

#endif
