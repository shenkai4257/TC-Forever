/*
 * This file is part of the mod-playerbots module for AzerothCore. See AUTHORS file for Copyright
 * information; released under GNU GPL v2 license, redistribute/modify under version 2 of the License,
 * or (at your option) any later version.
 */

#include "MapHelper.h"
#include "GridDefines.h"
#include "Map.h"
#include "Object.h"
#include "ObjectDefines.h"
#include "PathGenerator.h"
#include "PhasingHandler.h"
#include "Unit.h"
#include "VMapFactory.h"
#include "VMapManager.h"

#include <cmath>

bool PlayerbotGeo::CheckCollisionAndGetValidCoords(Map* map, WorldObject const* source, float startX, float startY,
                                                   float startZ, float& destX, float& destY, float& destZ,
                                                   bool failOnCollision, float maxDrop)
{
    if (!Trinity::IsValidMapCoord(startX, startY, startZ) || !Trinity::IsValidMapCoord(destX, destY, destZ))
        return false;

    float const requestedX = destX;
    float const requestedY = destY;

    bool isWaterNext = map->IsInWater(source->GetPhaseShift(), destX, destY, destZ);

    PathGenerator path(source);

    // Use a detour raycast to get our first collision point
    path.SetUseRaycast(true);
    bool result = path.CalculatePath(startX, startY, startZ, destX, destY, destZ, false);

    Unit const* unit = source->ToUnit();
    bool notOnGround = (path.GetPathType() & PATHFIND_NOT_USING_PATH) != 0 || isWaterNext || (unit && unit->IsFlying());

    // Check for valid path types before we proceed
    if (!result ||
        (!notOnGround && (path.GetPathType() & ~(PATHFIND_NORMAL | PATHFIND_SHORTCUT | PATHFIND_INCOMPLETE | PATHFIND_FARFROMPOLY_END))))
        return false;

    // A partial path truncated by the polygon budget can end far from the requested point; that
    // endpoint may sit in mid-air or on another level, so it is not usable as a follow position.
    if ((path.GetPathType() & PATHFIND_INCOMPLETE) != 0)
    {
        G3D::Vector3 const& partialEnd = path.GetActualEndPosition();
        float const dx = partialEnd.x - requestedX;
        float const dy = partialEnd.y - requestedY;
        if (dx * dx + dy * dy > 4.0f)
            return false;
    }

    G3D::Vector3 const& endPos = path.GetActualEndPosition();
    destX = endPos.x;
    destY = endPos.y;
    destZ = endPos.z;

    float halfHeight = source->GetCollisionHeight() * 0.5f;
    bool collided = false;

    // Static LOS: AC's Map::CheckCollisionAndGetValidCoords probes the vmap static tree for
    // airborne points; 12.x exposes it only through the vmap manager. Without it a point snapped
    // below a bridge or a staircase is accepted and the follower walks under the bridge.
    if (notOnGround)
    {
        bool staticCol = VMAP::VMapFactory::createOrGetVMapManager()->getObjectHitPos(
            PhasingHandler::GetTerrainMapId(source->GetPhaseShift(), map->GetId(), map->GetTerrain(), startX, startY),
            startX, startY, startZ + halfHeight,
            destX, destY, destZ + halfHeight,
            destX, destY, destZ, -CONTACT_DISTANCE);
        destZ -= halfHeight;
        if (staticCol)
            collided = true;
    }

    // Check dynamic collision (game objects)
    if (map->getObjectHitPos(source->GetPhaseShift(), startX, startY, startZ + halfHeight, destX, destY,
                             destZ + halfHeight, destX, destY, destZ, -CONTACT_DISTANCE))
        collided = true;
    destZ -= halfHeight;

    float groundZ = INVALID_HEIGHT;
    source->UpdateAllowedPositionZ(destX, destY, destZ, &groundZ);

    // Position has no ground under it (or is too far away)
    if (groundZ <= INVALID_HEIGHT && unit && !unit->CanFly())
    {
        // Fall back to grid height if any
        float gridHeight = map->GetGridHeight(source->GetPhaseShift(), destX, destY);
        if (gridHeight > INVALID_HEIGHT)
            destZ = gridHeight + unit->GetHoverOffset();
        else
            return false;
    }

    // A follow point just past the edge of a bridge or a staircase is snapped by the navmesh
    // clamp / ground probe to the surface below it. Reject only a near-vertical drop: a follower
    // walking down a ramp legitimately descends, so the allowed drop grows with the horizontal
    // range (AC needs no such check because GetMapHeight probes from a collision height higher).
    if (maxDrop > 0.0f && startZ - destZ > maxDrop)
    {
        float const dx = destX - startX;
        float const dy = destY - startY;
        float const horizontal = std::sqrt(dx * dx + dy * dy);
        if (startZ - destZ > maxDrop + horizontal)
            return false;
    }

    return !failOnCollision || !collided;
}

void PlayerbotGeo::RelocatePolarOffset(Position& pos, float angle, float dist, float z)
{
    pos.SetOrientation(pos.GetOrientation() + angle);
    pos.Relocate(pos.GetPositionX() + dist * std::cos(pos.GetOrientation()),
                 pos.GetPositionY() + dist * std::sin(pos.GetOrientation()), pos.GetPositionZ() + z);
}
