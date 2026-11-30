/*
 * This file is part of the mod-playerbots module for AzerothCore. See AUTHORS file for Copyright
 * information; released under GNU GPL v2 license, redistribute/modify under version 2 of the License,
 * or (at your option) any later version.
 */

#include "RolePollAction.h"
#include "Group.h"
#include "Log.h"
#include "PartyPackets.h"
#include "Playerbots.h"

namespace
{
// LfgRoles mask, the same bits ClassicSetRole accepts for CMSG_SET_ROLE.
uint8 const ROLE_LEADER = 0x01;
uint8 const ROLE_TANK = 0x02;
uint8 const ROLE_HEALER = 0x04;
uint8 const ROLE_DAMAGE = 0x08;
} // namespace

bool RolePollAction::Execute(Event /*event*/)
{
    Group* group = bot->GetGroup();
    if (!group)
        return false;

    // Every role poll asks for the bot's current duty role: derive it from the current talents (spec
    // override or inferred signature talents) so a talent change shows up on the next poll. Below
    // level 10 the talent system is not open yet: there is no spec to read, so answer damage.
    uint8 roles = ROLE_DAMAGE;
    if (bot->GetLevel() >= 10)
    {
        if (PlayerbotAI::IsTank(bot, true))
            roles = ROLE_TANK;
        else if (PlayerbotAI::IsHeal(bot, true))
            roles = ROLE_HEALER;
    }

    uint8 const partyIndex = group->GetGroupCategory();
    ObjectGuid const guid = bot->GetGUID();

    TC_LOG_INFO("playerbots", "Role poll: {} answers roles {}", bot->GetName(), uint32(roles));

    // HandleSetRoleOpcode is PROCESS_THREADUNSAFE: broadcast to the party and the group role slot.
    botAI->RunOnWorldThread("role poll answer", [guid, roles, partyIndex](Player* bot)
    {
        WorldPacket raw(CMSG_SET_ROLE);
        WorldPackets::Party::SetRole packet(std::move(raw));
        packet.PartyIndex = partyIndex;
        packet.TargetGUID = guid;
        packet.Role = roles;
        bot->GetSession()->HandleSetRoleOpcode(packet);
    });
    return true;
}
