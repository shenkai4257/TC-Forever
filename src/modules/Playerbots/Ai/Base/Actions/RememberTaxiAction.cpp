/*
 * This file is part of the mod-playerbots module for AzerothCore. See AUTHORS file for Copyright
 * information; released under GNU GPL v2 license, redistribute/modify under version 2 of the License,
 * or (at your option) any later version.
 */

#include "RememberTaxiAction.h"
#include "AiObjectContext.h"
#include "Event.h"
#include "LastMovementValue.h"

bool RememberTaxiAction::Execute(Event event)
{
    WorldPacket p(event.getPacket());
    p.rpos(0);

    switch (p.GetOpcode())
    {
        case CMSG_ACTIVATE_TAXI:
        {
            LastMovement& movement = context->GetValue<LastMovement&>("last taxi")->Get();

            // 1.60 client layout (WorldPackets::Taxi::ActivateTaxi::Read): vendor guid, the
            // destination node, then the ground and flying mount ids. 3.3.5 carried from+to
            // nodes here, and the old code read the second uint32 as the destination - that is
            // the ground mount id (usually 0), so every follower built a broken taxi path and
            // never took off with the master.
            movement.taxiNodes.clear();
            p >> movement.taxiMaster;

            uint32 destination = 0;
            p >> destination;
            if (destination)
                movement.taxiNodes.push_back(destination);

            TC_LOG_INFO("playerbots", "[taxi] remember: opcode 0x{:X}, packet size {}, rpos {}, vendor {}, destination {}",
                uint32(p.GetOpcode()), p.size(), p.rpos(), movement.taxiMaster.ToString(), destination);

            return true;
        }
    }

    return false;
}
