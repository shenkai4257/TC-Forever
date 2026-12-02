/*
 * This file is part of the mod-playerbots module for AzerothCore. See AUTHORS file for Copyright
 * information; released under GNU GPL v2 license, redistribute/modify under version 2 of the License,
 * or (at your option) any later version.
 */

#include "AttackerCountValues.h"
#include "CreatureHelper.h"
#include "Playerbots.h"
#include "SharedDefines.h"

uint8 MyAttackerCountValue::Calculate() { return bot->getAttackers().size(); }

bool HasAggroValue::Calculate()
{
    Unit* target = GetTarget();
    if (!target)
    {
        return true;
    }
    Unit* victim = target->GetVictim();
    if (!victim)
    {
        return true;
    }
    bool isMT = PlayerbotAI::IsExplicitMainTank(bot);
    if (victim && (victim->GetGUID() == bot->GetGUID() ||
                   (!isMT && victim->ToPlayer() && PlayerbotAI::IsTank(victim->ToPlayer()))))
    {
        return true;
    }
    return false;
}

uint8 AttackerCountValue::Calculate()
{
    uint32 count = 0;
    float range = sPlayerbotAIConfig.SightDistance;

    GuidVector attackers = context->GetValue<GuidVector>("attackers")->Get();
    for (ObjectGuid const guid : attackers)
    {
        Unit* unit = botAI->GetUnit(guid);
        if (!unit || !unit->IsAlive())
            continue;

        float distance = bot->GetDistance(unit);
        if (distance <= range)
            ++count;
    }

    return count;
}

uint8 BalancePercentValue::Calculate()
{
    float playerLevel = 0, attackerLevel = 0;

    if (Group* group = bot->GetGroup())
    {
        Group::MemberSlotList const& groupSlot = group->GetMemberSlots();
        for (Group::member_citerator itr = groupSlot.begin(); itr != groupSlot.end(); itr++)
        {
            Player* player = ObjectAccessor::FindPlayer(itr->guid);
            if (!player || !player->IsAlive())
                continue;

            playerLevel += player->GetLevel();
        }
        uint32 memberCount = group->GetMembersCount();
        playerLevel /= memberCount;
        if (memberCount <= 10)
            playerLevel *= memberCount;
        else
            playerLevel *= 10;
    }
    GuidVector v = context->GetValue<GuidVector>("attackers")->Get();
    for (ObjectGuid const guid : v)
    {
        Creature* creature = botAI->GetCreature((guid));
        if (!creature || !creature->IsAlive())
            continue;

        uint32 level = creature->GetLevel();

        switch (PlayerbotCreature::GetRank(creature->GetCreatureTemplate()))
        {
            case CREATURE_ELITE_RARE:
                level *= 2;
                break;
            case CREATURE_ELITE_ELITE:
                level *= 3;
                break;
            case CREATURE_ELITE_RAREELITE:
                level *= 3;
                break;
            case CREATURE_ELITE_WORLDBOSS:
                level *= 20;
                break;
        }

        attackerLevel += level;
    }

    if (!attackerLevel)
        return 100;

    float percent = playerLevel * 100 / attackerLevel;
    return percent <= 200 ? (uint8)percent : 200;
}

Unit* AttackerCountValue::GetTarget()
{
    AiObjectContext* ctx = AiObject::context;
    return ctx->GetValue<Unit*>(qualifier)->Get();
}

Unit* MyAttackerCountValue::GetTarget()
{
    AiObjectContext* ctx = AiObject::context;
    return ctx->GetValue<Unit*>(qualifier)->Get();
}

Unit* HasAggroValue::GetTarget()
{
    AiObjectContext* ctx = AiObject::context;
    return ctx->GetValue<Unit*>(qualifier)->Get();
}

Unit* BalancePercentValue::GetTarget()
{
    AiObjectContext* ctx = AiObject::context;
    return ctx->GetValue<Unit*>(qualifier)->Get();
}

Unit* AttackerWithoutAggroValue::Calculate()
{
    GuidVector attackers = context->GetValue<GuidVector>("attackers")->Get();
    // The selected target has its own trigger ("lose aggro" + taunt). Excluding it here keeps the
    // two apart: that one reclaims the mob already under the crosshair, this one finds the mob the
    // tank is not even looking at.
    Unit* currentTarget = context->GetValue<Unit*>("current target")->Get();
    Unit* best = nullptr;
    float bestDistance = std::numeric_limits<float>::max();
    bool bestEngaged = false;

    for (ObjectGuid const guid : attackers)
    {
        Unit* unit = botAI->GetUnit(guid);
        if (!unit || !unit->IsAlive() || !unit->IsInWorld())
            continue;

        if (currentTarget && unit->GetGUID() == currentTarget->GetGUID())
            continue;

        // Already on this tank - nothing to reclaim.
        if (unit->GetVictim() && unit->GetVictim()->GetGUID() == bot->GetGUID())
            continue;

        float const distance = bot->GetDistance(unit);
        if (distance > sPlayerbotAIConfig.SightDistance)
            continue;

        // A mob that is already chewing on another group member is the expensive one; a mob that
        // merely entered combat and picked nobody yet can wait, so engaged mobs win first and the
        // nearest one wins inside each class.
        Unit* victim = unit->GetVictim();
        bool const engaged = victim && victim->IsAlive();
        if ((engaged && !bestEngaged) || (engaged == bestEngaged && distance < bestDistance))
        {
            best = unit;
            bestDistance = distance;
            bestEngaged = engaged;
        }
    }

    return best;
}
