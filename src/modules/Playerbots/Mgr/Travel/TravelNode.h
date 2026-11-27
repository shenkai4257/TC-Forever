/*
 * This file is part of the mod-playerbots module for AzerothCore. See AUTHORS file for Copyright
 * information; released under GNU GPL v2 license, redistribute/modify under version 2 of the License,
 * or (at your option) any later version.
 */

#ifndef PLAYERBOTS_TRAVELNODE_H
#define PLAYERBOTS_TRAVELNODE_H

#include "TravelMgr.h"
#include <shared_mutex>

// THEORY
//
//  Pathfinding in (c)mangos is based on detour recast an opensource nashmesh creation and pathfinding codebase.
//  This system is used for mob and npc pathfinding and in this codebase also for bots.
//  Because mobs and npc movement is based on following a player or a set path the PathGenerator is limited to 296y.
//  This means that when trying to find a path from A to B distances beyond 296y will be a best guess often moving in a
//  straight path. Bots would get stuck moving from Northshire to Stormwind because there is no 296y path that doesn't
//  go (initially) the wrong direction.
//
//  To remedy this limitation without altering the PathGenerator limits too much this node system was introduced.
//
//   <S> ---> [N1] ---> [N2] ---> [N3] ---> <E>
//
//  Bot at <S> wants to move to <E>
//  [N1],[N2],[N3] are predefined nodes for wich we know we can move from [N1] to [N2] and from [N2] to [N3] but not
//  from [N1] to [N3] If we can move fom [S] to [N1] and from [N3] to [E] we have a complete route to travel.
//
//  Termonology:
//  Node: a location on a map for which we know bots are likely to want to travel to or need to travel past to reach
//  other nodes. Link: the connection between two nodes. A link signifies that the bot can travel from one node to
//  another. A link is one-directional. Path: the waypointpath returned by the standard PathGenerator to move from one
//  node (or position) to another. A path can be imcomplete or empty which means there is no link. Route: the list of
//  nodes that give the shortest route from a node to a distant node. Routes are calculated using a standard A* search
//  based on links.
//
//  On server start saved nodes and links are loaded. Paths and routes are calculated on the fly but saved for future
//  use. Nodes can be added and removed realtime however because bots access the nodes from different threads this
//  requires a locking mechanism.
//
//  Initially the current nodes have been made:
//  Flightmasters and Inns (Bots can use these to fast-travel so eventually they will be included in the route
//  calculation) WorldBosses and Unique bosses in instances (These are a logical places bots might want to go in
//  instances) Player start spawns (Obviously all lvl1 bots will spawn and move from here) Area triggers locations with
//  teleport and their teleport destinations (These used to travel in or between maps) Transports including elevators
//  (Again used to travel in and in maps) (sub)Zone means (These are the center most point for each sub-zone which is
//  good for global coverage)
//
//  To increase coverage/linking extra nodes can be automatically be created.
//  Current implentation places nodes on paths (including complete) at sub-zone transitions or randomly.
//  After calculating possible links the node is removed if it does not create local coverage.
//

class TravelNodeMap
{
public:
    static TravelNodeMap& instance()
    {
        static TravelNodeMap instance;

        return instance;
    }

    void calcMapOffset();
    WorldPosition getMapOffset(uint32 mapId);

    // Taxi graph (BFS-based path lookup between taxi nodes)
    void InitTaxiGraph();
    std::vector<uint32> FindTaxiPath(uint32 fromNode, uint32 toNode);

private:
    TravelNodeMap() = default;
    ~TravelNodeMap() = default;

    TravelNodeMap(TravelNodeMap const&) = delete;
    TravelNodeMap& operator=(TravelNodeMap const&) = delete;

    TravelNodeMap(TravelNodeMap&&) = delete;
    TravelNodeMap& operator=(TravelNodeMap&&) = delete;

    // Taxi graph internals
    void BuildTaxiGraph();
    void ComputeAllPaths();
    std::unordered_map<uint32, uint32> BFS(uint32 startNode);
    std::vector<uint32> BuildPath(uint32 fromNode, uint32 toNode,
                                  std::unordered_map<uint32, uint32> const& parentMap);

    std::unordered_map<uint32, std::vector<uint32>> taxiGraph;
    std::map<uint32, std::map<uint32, std::vector<uint32>>> taxiPathCache;

    std::vector<std::pair<uint32, WorldPosition>> mapOffsets;
};

#define sTravelNodeMap TravelNodeMap::instance()

#endif
