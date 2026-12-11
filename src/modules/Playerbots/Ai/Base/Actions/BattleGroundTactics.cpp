/*
 * This file is part of the mod-playerbots module for AzerothCore. See AUTHORS file for Copyright
 * information; released under GNU GPL v2 license, redistribute/modify under version 2 of the License,
 * or (at your option) any later version.
 */

#include "BattleGroundTactics.h"

#include "BattleGroundJoinAction.h"
#include "Battleground.h"
#include "BattlegroundConstants.h"
#include "GameObject.h"
#include "LastMovementValue.h"
#include "MotionMaster.h"
#include "ObjectAccessor.h"
#include "PathGenerator.h"
#include "Player.h"
#include "Playerbots.h"
#include "PvpValues.h"

#include <algorithm>
#include <array>
#include <cfloat>
#include <cmath>
#include <mutex>
#include <unordered_map>

namespace
{
std::unordered_map<uint32, BGStrategyData> bgStrategies;
std::mutex bgStrategiesMutex;

constexpr uint8 WSG_FLAG_STATE_ON_BASE = 0;
constexpr uint8 WSG_FLAG_STATE_ON_PLAYER = 2;
constexpr uint8 WSG_FLAG_STATE_ON_GROUND = 3;
constexpr uint8 WSG_DEFENDER_ROLES_VS_DEFENSIVE = 2;

constexpr float WSG_ALLIANCE_FLAG_X = 1539.219f;
constexpr float WSG_ALLIANCE_FLAG_Y = 1481.747f;
constexpr float WSG_ALLIANCE_FLAG_Z = 352.458f;
constexpr float WSG_HORDE_FLAG_X = 915.958f;
constexpr float WSG_HORDE_FLAG_Y = 1433.925f;
constexpr float WSG_HORDE_FLAG_Z = 346.193f;

TeamId OtherTeam(TeamId team) { return team == TEAM_ALLIANCE ? TEAM_HORDE : TEAM_ALLIANCE; }

uint32 BaseFlagEntry(TeamId team) { return team == TEAM_ALLIANCE ? BG_OBJECT_A_FLAG_WS_ENTRY : BG_OBJECT_H_FLAG_WS_ENTRY; }
uint32 DroppedFlagEntry(TeamId team)
{
    return team == TEAM_ALLIANCE ? BG_OBJECT_A_FLAG_GROUND_WS_ENTRY : BG_OBJECT_H_FLAG_GROUND_WS_ENTRY;
}

void BasePosition(TeamId team, float& x, float& y, float& z)
{
    if (team == TEAM_ALLIANCE)
    {
        x = WSG_ALLIANCE_FLAG_X;
        y = WSG_ALLIANCE_FLAG_Y;
        z = WSG_ALLIANCE_FLAG_Z;
    }
    else
    {
        x = WSG_HORDE_FLAG_X;
        y = WSG_HORDE_FLAG_Y;
        z = WSG_HORDE_FLAG_Z;
    }
}
}  // namespace

namespace
{
// WSG positions and route tuning, ported from the AC/vmangos waypoint set.
Position const WS_FLAG_POS_HORDE = {915.958f, 1433.925f, 346.193f, 0.0f};
Position const WS_FLAG_POS_ALLIANCE = {1539.219f, 1481.747f, 352.458f, 0.0f};
Position const WS_ROAM_POS = {1227.446f, 1476.235f, 307.484f, 1.50f};

constexpr float WSG_CLIFF_HEIGHT_TOLERANCE = 10.0f;
constexpr float WSG_ROOF_LOCATION_RADIUS = 100.0f;
constexpr float WSG_ROOF_HEIGHT_TOLERANCE = 10.0f;

// Horde Flag Room to Horde Graveyard
BattleBotPath vPath_WSG_HordeFlagRoom_to_HordeGraveyard = {
    {933.331f, 1433.72f, 345.536f, nullptr}, {944.859f, 1423.05f, 345.437f, nullptr},
    {966.691f, 1422.53f, 345.223f, nullptr}, {979.588f, 1422.84f, 345.46f, nullptr},
    {997.806f, 1422.52f, 344.623f, nullptr}, {1008.53f, 1417.02f, 343.206f, nullptr},
    {1016.42f, 1402.33f, 341.352f, nullptr}, {1029.14f, 1387.49f, 340.836f, nullptr},
};

// Horde Graveyard to Horde Tunnel
BattleBotPath vPath_WSG_HordeGraveyard_to_HordeTunnel = {
    {1029.14f, 1387.49f, 340.836f, nullptr}, {1034.95f, 1392.62f, 340.856f, nullptr},
    {1038.21f, 1406.43f, 341.562f, nullptr}, {1043.87f, 1426.9f, 339.197f, nullptr},
    {1054.53f, 1441.47f, 339.725f, nullptr}, {1056.33f, 1456.03f, 341.463f, nullptr},
    {1057.39f, 1469.98f, 342.148f, nullptr}, {1057.67f, 1487.55f, 342.537f, nullptr},
    {1048.7f, 1505.37f, 341.117f, nullptr},  {1042.19f, 1521.69f, 338.003f, nullptr},
    {1050.01f, 1538.22f, 332.43f, nullptr},  {1068.15f, 1548.1f, 321.446f, nullptr},
    {1088.14f, 1538.45f, 316.398f, nullptr}, {1101.26f, 1522.79f, 314.918f, nullptr},
    {1114.67f, 1503.18f, 312.947f, nullptr}, {1126.45f, 1487.4f, 314.136f, nullptr},
    {1124.37f, 1462.28f, 315.853f, nullptr},
};

// Horde Tunnel to Horde Flag Room
BattleBotPath vPath_WSG_HordeTunnel_to_HordeFlagRoom = {
    {1124.37f, 1462.28f, 315.853f, nullptr}, {1106.87f, 1462.13f, 316.558f, nullptr},
    {1089.44f, 1461.04f, 316.332f, nullptr}, {1072.07f, 1459.46f, 317.449f, nullptr},
    {1051.09f, 1459.89f, 323.126f, nullptr}, {1030.1f, 1459.58f, 330.204f, nullptr},
    {1010.76f, 1457.49f, 334.896f, nullptr}, {1005.47f, 1448.19f, 335.864f, nullptr},
    {999.974f, 1458.49f, 335.632f, nullptr}, {982.632f, 1459.18f, 336.127f, nullptr},
    {965.049f, 1459.15f, 338.076f, nullptr}, {944.526f, 1459.0f, 344.207f, nullptr},
    {937.479f, 1451.12f, 345.553f, nullptr}, {933.331f, 1433.72f, 345.536f, nullptr},
};

// Alliance Flag Room to Alliance Graveyard
BattleBotPath vPath_WSG_AllianceFlagRoom_to_AllianceGraveyard = {
    {1519.53f, 1481.87f, 352.024f, nullptr}, {1508.27f, 1493.17f, 352.005f, nullptr},
    {1490.78f, 1493.51f, 352.141f, nullptr}, {1469.79f, 1494.13f, 351.774f, nullptr},
    {1453.65f, 1494.39f, 350.614f, nullptr}, {1443.51f, 1501.75f, 348.317f, nullptr},
    {1443.33f, 1517.78f, 345.534f, nullptr}, {1443.55f, 1533.4f, 343.148f, nullptr},
    {1441.47f, 1548.12f, 342.752f, nullptr}, {1433.79f, 1552.67f, 342.763f, nullptr},
    {1422.88f, 1552.37f, 342.751f, nullptr}, {1415.33f, 1554.79f, 343.156f, nullptr},
};

// Alliance Graveyard to Alliance Tunnel
BattleBotPath vPath_WSG_AllianceGraveyard_to_AllianceTunnel = {
    {1415.33f, 1554.79f, 343.156f, nullptr}, {1428.29f, 1551.79f, 342.751f, nullptr},
    {1441.51f, 1545.79f, 342.757f, nullptr}, {1441.15f, 1530.35f, 343.712f, nullptr},
    {1435.53f, 1517.29f, 346.698f, nullptr}, {1424.81f, 1499.24f, 349.486f, nullptr},
    {1416.31f, 1483.94f, 348.536f, nullptr}, {1408.83f, 1468.4f, 347.648f, nullptr},
    {1404.64f, 1449.79f, 347.279f, nullptr}, {1405.34f, 1432.33f, 345.792f, nullptr},
    {1406.38f, 1416.18f, 344.755f, nullptr}, {1400.22f, 1401.87f, 340.496f, nullptr},
    {1385.96f, 1394.15f, 333.829f, nullptr}, {1372.38f, 1390.75f, 328.722f, nullptr},
    {1362.93f, 1390.02f, 327.034f, nullptr}, {1357.91f, 1398.07f, 325.674f, nullptr},
    {1354.17f, 1411.56f, 324.327f, nullptr}, {1351.44f, 1430.38f, 323.506f, nullptr},
    {1350.36f, 1444.43f, 323.388f, nullptr}, {1348.02f, 1461.06f, 323.167f, nullptr},
};

// Alliance Tunnel to Alliance Flag Room
BattleBotPath vPath_WSG_AllianceTunnel_to_AllianceFlagRoom = {
    {1348.02f, 1461.06f, 323.167f, nullptr}, {1359.8f, 1461.49f, 324.527f, nullptr},
    {1372.47f, 1461.61f, 324.354f, nullptr}, {1389.08f, 1461.12f, 325.913f, nullptr},
    {1406.57f, 1460.48f, 330.615f, nullptr}, {1424.04f, 1459.57f, 336.029f, nullptr},
    {1442.5f, 1459.7f, 342.024f, nullptr},   {1449.59f, 1469.14f, 342.65f, nullptr},
    {1458.03f, 1458.43f, 342.746f, nullptr}, {1469.4f, 1458.14f, 342.794f, nullptr},
    {1489.06f, 1457.86f, 342.794f, nullptr}, {1502.27f, 1457.52f, 347.589f, nullptr},
    {1512.87f, 1457.81f, 352.039f, nullptr}, {1517.53f, 1468.79f, 352.033f, nullptr},
    {1519.53f, 1481.87f, 352.024f, nullptr},
};

// Horde Tunnel to Horde Base Roof
BattleBotPath vPath_WSG_HordeTunnel_to_HordeBaseRoof = {
    {1124.37f, 1462.28f, 315.853f, nullptr}, {1106.87f, 1462.13f, 316.558f, nullptr},
    {1089.44f, 1461.04f, 316.332f, nullptr}, {1072.07f, 1459.46f, 317.449f, nullptr},
    {1051.09f, 1459.89f, 323.126f, nullptr}, {1030.1f, 1459.58f, 330.204f, nullptr},
    {1010.76f, 1457.49f, 334.896f, nullptr}, {981.948f, 1459.07f, 336.154f, nullptr},
    {981.768f, 1480.46f, 335.976f, nullptr}, {974.664f, 1495.9f, 340.837f, nullptr},
    {964.661f, 1510.21f, 347.509f, nullptr}, {951.188f, 1520.99f, 356.377f, nullptr},
    {937.37f, 1513.27f, 362.589f, nullptr},  {935.947f, 1499.58f, 364.199f, nullptr},
    {935.9f, 1482.08f, 366.396f, nullptr},   {937.564f, 1462.81f, 367.287f, nullptr},
    {945.871f, 1458.65f, 367.287f, nullptr}, {956.972f, 1459.48f, 367.291f, nullptr},
    {968.317f, 1459.71f, 367.291f, nullptr}, {979.934f, 1454.58f, 367.078f, nullptr},
    {979.99f, 1442.87f, 367.093f, nullptr},  {978.632f, 1430.71f, 367.125f, nullptr},
    {970.395f, 1422.32f, 367.289f, nullptr}, {956.338f, 1425.09f, 367.293f, nullptr},
    {952.778f, 1433.0f, 367.604f, nullptr},  {952.708f, 1445.01f, 367.604f, nullptr},
};

// Alliance Tunnel to Alliance Base Roof
BattleBotPath vPath_WSG_AllianceTunnel_to_AllianceBaseRoof = {
    {1348.02f, 1461.06f, 323.167f, nullptr}, {1359.8f, 1461.49f, 324.527f, nullptr},
    {1372.47f, 1461.61f, 324.354f, nullptr}, {1389.08f, 1461.12f, 325.913f, nullptr},
    {1406.57f, 1460.48f, 330.615f, nullptr}, {1424.04f, 1459.57f, 336.029f, nullptr},
    {1442.5f, 1459.7f, 342.024f, nullptr},   {1471.86f, 1456.65f, 342.794f, nullptr},
    {1470.93f, 1440.5f, 342.794f, nullptr},  {1472.24f, 1427.49f, 342.06f, nullptr},
    {1476.86f, 1412.46f, 341.426f, nullptr}, {1484.42f, 1396.69f, 346.117f, nullptr},
    {1490.7f, 1387.59f, 351.861f, nullptr},  {1500.79f, 1382.98f, 357.784f, nullptr},
    {1511.08f, 1391.29f, 364.444f, nullptr}, {1517.85f, 1403.18f, 370.336f, nullptr},
    {1517.99f, 1417.59f, 371.636f, nullptr}, {1517.07f, 1431.56f, 372.106f, nullptr},
    {1516.66f, 1445.55f, 372.939f, nullptr}, {1514.23f, 1457.37f, 373.689f, nullptr},
    {1503.73f, 1457.67f, 373.684f, nullptr}, {1486.24f, 1457.8f, 373.718f, nullptr},
    {1476.78f, 1460.35f, 373.711f, nullptr}, {1477.37f, 1470.83f, 373.709f, nullptr},
    {1477.5f, 1484.83f, 373.715f, nullptr},  {1480.53f, 1495.26f, 373.721f, nullptr},
    {1492.61f, 1494.72f, 373.721f, nullptr}, {1499.37f, 1489.02f, 373.718f, nullptr},
    {1500.63f, 1472.89f, 373.707f, nullptr},
};

// Alliance Tunnel to Horde Tunnel
BattleBotPath vPath_WSG_AllianceTunnel_to_HordeTunnel = {
    {1129.30f, 1461.03f, 315.206f, nullptr}, {1149.55f, 1466.57f, 311.031f, nullptr},
    {1196.39f, 1477.25f, 305.697f, nullptr}, {1227.73f, 1478.38f, 307.418f, nullptr},
    {1267.06f, 1463.40f, 312.227f, nullptr}, {1303.42f, 1460.18f, 317.257f, nullptr},
};

// Alliance Graveyard (lower) to Horde Flag Room
BattleBotPath vPath_WSG_AllianceGraveyardLower_to_HordeFlagRoom = {
    {1316.07f, 1533.53f, 315.700f, nullptr}, {1276.17f, 1533.72f, 311.722f, nullptr},
    {1246.25f, 1533.86f, 307.072f, nullptr}, {1206.84f, 1528.22f, 307.677f, nullptr},
    {1172.28f, 1523.28f, 301.958f, nullptr}, {1135.93f, 1505.27f, 308.085f, nullptr},
    {1103.54f, 1521.89f, 314.583f, nullptr}, {1073.49f, 1551.19f, 319.418f, nullptr},
    {1042.92f, 1530.49f, 336.667f, nullptr}, {1052.11f, 1493.52f, 342.176f, nullptr},
    {1057.42f, 1452.75f, 341.131f, nullptr}, {1037.96f, 1422.27f, 339.919f, nullptr},
    {966.01f, 1422.84f, 345.223f, nullptr},  {942.74f, 1423.10f, 345.467f, nullptr},
    {929.39f, 1434.75f, 345.535f, nullptr},
};

// Horde Graveyard (lower) to Alliance Flag Room
BattleBotPath vPath_WSG_HordeGraveyardLower_to_AllianceFlagRoom = {
    {1164.96f, 1356.91f, 313.884f, nullptr}, {1208.32f, 1346.27f, 313.816f, nullptr},
    {1245.06f, 1346.12f, 312.112f, nullptr}, {1291.43f, 1394.60f, 314.359f, nullptr},
    {1329.33f, 1411.13f, 318.399f, nullptr}, {1361.57f, 1391.21f, 326.756f, nullptr},
    {1382.19f, 1381.03f, 332.314f, nullptr}, {1408.06f, 1412.93f, 344.565f, nullptr},
    {1407.88f, 1458.76f, 347.346f, nullptr}, {1430.40f, 1489.34f, 348.658f, nullptr},
    {1466.64f, 1493.50f, 351.869f, nullptr}, {1511.51f, 1493.75f, 352.009f, nullptr},
    {1531.44f, 1481.79f, 351.959f, nullptr},
};

// Horde Graveyard (lower) to Horde Tunnel
BattleBotPath vPath_WSG_HordeGraveyardLower_to_HordeTunnel = {
    {1164.96f, 1356.91f, 313.884f, nullptr}, {1155.38f, 1378.91f, 311.360f, nullptr},
    {1148.72f, 1397.70f, 311.160f, nullptr}, {1144.07f, 1417.15f, 311.140f, nullptr},
    {1139.53f, 1432.42f, 311.060f, nullptr}, {1132.54f, 1446.81f, 313.040f, nullptr},
    {1124.37f, 1462.28f, 315.853f, nullptr},
};

// Alliance Graveyard (lower) to Alliance Tunnel
BattleBotPath vPath_WSG_AllianceGraveyardLower_to_AllianceTunnel = {
    {1316.07f, 1533.53f, 315.700f, nullptr}, {1322.52f, 1518.89f, 315.800f, nullptr},
    {1328.98f, 1504.25f, 316.630f, nullptr}, {1335.43f, 1489.61f, 322.550f, nullptr},
    {1341.89f, 1474.97f, 324.010f, nullptr}, {1348.02f, 1461.06f, 323.167f, nullptr},
};

// Alliance Graveyard Jump
BattleBotPath vPath_WSG_AllianceGraveyardJump = {
    {1420.08f, 1552.84f, 342.878f, nullptr},
    {1404.06f, 1551.37f, 342.850f, nullptr},
    {1386.24f, 1543.37f, 321.944f, nullptr},
};

// Horde Graveyard Jump
BattleBotPath vPath_WSG_HordeGraveyardJump = {
    {1045.70f, 1389.15f, 340.638f, nullptr},
    {1057.43f, 1390.12f, 339.869f, nullptr},
    {1074.59f, 1400.67f, 323.811f, nullptr},
    {1092.85f, 1399.38f, 317.429f, nullptr},
};

std::vector<BattleBotPath*> const vPaths_WS = {
    &vPath_WSG_HordeFlagRoom_to_HordeGraveyard, &vPath_WSG_HordeGraveyard_to_HordeTunnel,
    &vPath_WSG_HordeTunnel_to_HordeFlagRoom,    &vPath_WSG_AllianceFlagRoom_to_AllianceGraveyard,
    &vPath_WSG_AllianceGraveyard_to_AllianceTunnel, &vPath_WSG_AllianceTunnel_to_AllianceFlagRoom,
    &vPath_WSG_HordeTunnel_to_HordeBaseRoof,    &vPath_WSG_AllianceTunnel_to_AllianceBaseRoof,
    &vPath_WSG_AllianceTunnel_to_HordeTunnel,   &vPath_WSG_AllianceGraveyardLower_to_HordeFlagRoom,
    &vPath_WSG_HordeGraveyardLower_to_AllianceFlagRoom, &vPath_WSG_HordeGraveyardLower_to_HordeTunnel,
    &vPath_WSG_AllianceGraveyardLower_to_AllianceTunnel, &vPath_WSG_AllianceGraveyardJump,
    &vPath_WSG_HordeGraveyardJump,
};

std::vector<BattleBotPath*> const vPaths_NoReverseAllowed = {
    &vPath_WSG_AllianceGraveyardJump,
    &vPath_WSG_HordeGraveyardJump,
};
}  // namespace

uint8 BGTactics::GetBotStrategyForTeam(Battleground* bg, TeamId teamId)
{
    if (!bg)
        return WS_STRATEGY_BALANCED;

    std::lock_guard<std::mutex> lock(bgStrategiesMutex);
    auto itr = bgStrategies.find(bg->GetInstanceID());
    if (itr == bgStrategies.end())
        return WS_STRATEGY_BALANCED;

    return teamId == TEAM_ALLIANCE ? itr->second.allianceStrategy : itr->second.hordeStrategy;
}

void BGTactics::SetBotStrategies(uint32 instanceId, BGStrategyData const& data)
{
    std::lock_guard<std::mutex> lock(bgStrategiesMutex);
    bgStrategies[instanceId] = data;
}

void BGTactics::ClearBotStrategies(uint32 instanceId)
{
    std::lock_guard<std::mutex> lock(bgStrategiesMutex);
    bgStrategies.erase(instanceId);
}

// The manager calls this the first time it sees an instance: one random plan per team, like AC's
// PlayerBotsBGScript::OnBattlegroundStart. Without it every match stayed BALANCED forever.
void BGTactics::EnsureBotStrategies(uint32 instanceId)
{
    std::lock_guard<std::mutex> lock(bgStrategiesMutex);
    if (bgStrategies.find(instanceId) != bgStrategies.end())
        return;

    BGStrategyData data;
    data.allianceStrategy = static_cast<uint8>(urand(0, WS_STRATEGY_MAX - 1));
    data.hordeStrategy = static_cast<uint8>(urand(0, WS_STRATEGY_MAX - 1));
    bgStrategies[instanceId] = data;
}

void BGTactics::PruneBotStrategies(std::set<uint32> const& liveInstances)
{
    std::lock_guard<std::mutex> lock(bgStrategiesMutex);
    for (auto itr = bgStrategies.begin(); itr != bgStrategies.end();)
    {
        if (liveInstances.find(itr->first) == liveInstances.end())
            itr = bgStrategies.erase(itr);
        else
            ++itr;
    }
}

uint8 BGTactics::GetWsgDefenderCount(Battleground* bg, TeamId teamId)
{
    if (!bg)
        return WSG_DEFENDER_ROLES_BALANCED;

    WSBotStrategy teamStrategy = static_cast<WSBotStrategy>(GetBotStrategyForTeam(bg, teamId));
    WSBotStrategy enemyStrategy = static_cast<WSBotStrategy>(GetBotStrategyForTeam(bg, OtherTeam(teamId)));

    uint8 defenders = WSG_DEFENDER_ROLES_BALANCED;
    switch (teamStrategy)
    {
        case WS_STRATEGY_OFFENSIVE:
            defenders = WSG_DEFENDER_ROLES_OFFENSIVE;
            break;
        case WS_STRATEGY_DEFENSIVE:
            defenders = WSG_DEFENDER_ROLES_DEFENSIVE;
            break;
        default:
            defenders = WSG_DEFENDER_ROLES_BALANCED;
            break;
    }

    if (enemyStrategy == WS_STRATEGY_DEFENSIVE)
        defenders = WSG_DEFENDER_ROLES_VS_DEFENSIVE;

    return defenders;
}

bool BGTactics::isUseful()
{
    Battleground* bg = bot->GetBattleground();
    return bg && bg->GetTypeID() == BATTLEGROUND_WS && bg->GetStatus() != STATUS_WAIT_LEAVE;
}

bool BGTactics::Execute(Event /*event*/)
{
    Battleground* bg = bot->GetBattleground();
    if (!bg || bg->GetTypeID() != BATTLEGROUND_WS)
    {
        botAI->ResetStrategies();
        return false;
    }

    if (bg->GetStatus() == STATUS_WAIT_LEAVE)
        return BGStatusAction::LeaveBG(botAI);

    std::string const name = getName();
    if (name == "move to start")
        return moveToStart();

    if (name == "reset objective force")
    {
        if (!bot->HasAura(BG_WS_SPELL_WARSONG_FLAG) && !bot->HasAura(BG_WS_SPELL_SILVERWING_FLAG))
        {
            resetObjective();
            return true;
        }
        return false;
    }

    if (name == "select objective")
        return selectObjective(true);

    if (name == "attack fc")
        return attackFC();

    if (name == "move to objective" || name == "bg wsg route" || name == "bg wsg approach" ||
        name == "bg wsg corridor" || name == "bg wsg direct")
    {
        bool const carrying =
            bg->GetFlagPickerGUIDForAI(OtherTeam(bot->GetTeamId())) == bot->GetGUID();

        // AC keeps its committed attackers moving: if everyone stops to fight the first enemy they
        // meet, both teams brawl in mid-field forever and no flag ever reaches a base. Attackers and
        // returners push through combat; defenders, escorts and everyone without a pushing role fight
        // where they stand.
        WsgTeamAssignment assignment =
            botAI->GetAiObjectContext()->GetValue<WsgTeamAssignment>("wsg team assignment")->Get();
        bool const pushThrough = carrying || (assignment.Valid && (assignment.Attacker || assignment.Returner));

        if (bg->GetStatus() != STATUS_IN_PROGRESS || (bot->IsInCombat() && !pushThrough))
            return false;
        if (!carrying && atFlag())
            return true;
        return moveToObjective();
    }

    if (name == "check objective" || name == "refresh wsg objective")
        return RefreshWsgObjective();

    if (name == "check flag")
        return atFlag();

    if (name == "use buff")
        return useBuff();

    return false;
}

bool BGTactics::moveToStart()
{
    Battleground* bg = bot->GetBattleground();
    if (!bg || bg->GetStatus() != STATUS_WAIT_JOIN)
        return false;

    float x, y, z;
    BasePosition(bot->GetTeamId(), x, y, z);
    x += frand(-10.0f, 10.0f);
    y += frand(-10.0f, 10.0f);
    return MoveTo(bot->GetMapId(), x, y, z);
}

bool BGTactics::RefreshWsgObjective()
{
    botAI->GetAiObjectContext()->GetValue<WsgTeamAssignment>("wsg team assignment")->Reset();
    return selectObjective(true);
}

bool BGTactics::selectObjective(bool reset)
{
    Battleground* bg = bot->GetBattleground();
    if (!bg || bg->GetTypeID() != BATTLEGROUND_WS || bg->GetStatus() != STATUS_IN_PROGRESS)
        return false;

    TeamId const ownTeam = bot->GetTeamId();
    TeamId const enemyTeam = OtherTeam(ownTeam);
    ObjectGuid const ownPicker = bg->GetFlagPickerGUIDForAI(ownTeam);
    ObjectGuid const enemyPicker = bg->GetFlagPickerGUIDForAI(enemyTeam);
    uint8 const ownState = bg->GetFlagStateForAI(ownTeam);

    float x = 0.0f, y = 0.0f, z = 0.0f;
    BasePosition(ownTeam, x, y, z);
    float enemyX = 0.0f, enemyY = 0.0f, enemyZ = 0.0f;
    BasePosition(enemyTeam, enemyX, enemyY, enemyZ);

    _carryingFlag = bot->GetGUID() == enemyPicker;

    WsgTeamAssignment assignment =
        botAI->GetAiObjectContext()->GetValue<WsgTeamAssignment>("wsg team assignment")->Get();
    Player* friendlyCarrier = ObjectAccessor::GetPlayer(bot->GetMap(), enemyPicker);
    Player* enemyCarrier = ObjectAccessor::GetPlayer(bot->GetMap(), ownPicker);

    if (_carryingFlag)
    {
        // Carrying the enemy flag: head to our flag room.
    }
    else if (assignment.Valid && assignment.Escort && friendlyCarrier && friendlyCarrier->IsAlive())
    {
        // Stay on our carrier instead of running to the enemy base with the attackers.
        x = friendlyCarrier->GetPositionX();
        y = friendlyCarrier->GetPositionY();
        z = friendlyCarrier->GetPositionZ();
    }
    else if (ownState == WSG_FLAG_STATE_ON_GROUND)
    {
        if (GameObject* dropped = bot->FindNearestGameObject(DroppedFlagEntry(ownTeam), 120.0f))
        {
            x = dropped->GetPositionX();
            y = dropped->GetPositionY();
            z = dropped->GetPositionZ();
        }
    }
    else if (assignment.Valid && assignment.Returner && ownState == WSG_FLAG_STATE_ON_PLAYER)
    {
        // AC sends the returners after the enemy carrier; everyone else keeps their role.
        if (enemyCarrier)
        {
            x = enemyCarrier->GetPositionX();
            y = enemyCarrier->GetPositionY();
            z = enemyCarrier->GetPositionZ();
        }
    }
    else if (assignment.Valid && (assignment.Defender || assignment.BaseDefender))
    {
        // Hold our flag room. This is also what breaks the both-flags-held standoff: the base guard
        // fights the carrier when it arrives instead of chasing it across the map.
    }
    else if (assignment.Valid && assignment.Attacker)
    {
        x = enemyX;
        y = enemyY;
        z = enemyZ;
    }
    else if (ownState == WSG_FLAG_STATE_ON_PLAYER && enemyCarrier)
    {
        // No plan yet (first tick after joining): keep the old fallback and chase the carrier.
        x = enemyCarrier->GetPositionX();
        y = enemyCarrier->GetPositionY();
        z = enemyCarrier->GetPositionZ();
    }
    else
    {
        x = enemyX;
        y = enemyY;
        z = enemyZ;
    }

    // A carrier must always retarget: it picks the flag up standing on the enemy base, so the old
    // target is right under its feet and the distance check below would keep it there instead of
    // sending it home with the flag.
    if (reset || _carryingFlag || !_target.set || bot->GetExactDist2d(_target.x, _target.y) > 5.0f)
    {
        _target.set = true;
        _target.x = x;
        _target.y = y;
        _target.z = z;
    }

    return true;
}

bool BGTactics::moveToObjective()
{
    Battleground* bg = bot->GetBattleground();
    bool const carrying =
        bg && bg->GetFlagPickerGUIDForAI(OtherTeam(bot->GetTeamId())) == bot->GetGUID();

    WsgTeamAssignment assignment =
        botAI->GetAiObjectContext()->GetValue<WsgTeamAssignment>("wsg team assignment")->Get();
    bool const chasing = assignment.Valid && assignment.Returner;

    // A carrier and a returner must re-plan on every move: "check objective" lives in the non-combat
    // strategy, which stops running as soon as the bot fights. Without this the carrier kept the
    // enemy flag-stand target it had before picking the flag up and stood there until it died.
    if (carrying || chasing)
        selectObjective(true);
    else if (!_target.set && !selectObjective(true))
        return false;

    // A carrier has to end up inside the flag room's capture area trigger (radius 5), so stop closer to
    // the objective than the old 6 yard tolerance allowed - that left carriers hovering just outside.
    float const tolerance = carrying ? 2.0f : 6.0f;
    if (bot->GetExactDist2d(_target.x, _target.y) < tolerance)
        return false;

    return MoveTo(bot->GetMapId(), _target.x, _target.y, _target.z);
}

void BGTactics::resetObjective()
{
    _target.set = false;
    bot->StopMoving();
    bot->GetMotionMaster()->Clear();
}

bool BGTactics::atFlag()
{
    Battleground* bg = bot->GetBattleground();
    if (!bg || bg->GetStatus() != STATUS_IN_PROGRESS)
        return false;

    if (bot->HasAura(BG_WS_SPELL_WARSONG_FLAG) || bot->HasAura(BG_WS_SPELL_SILVERWING_FLAG))
        return false;

    TeamId const ownTeam = bot->GetTeamId();
    TeamId const enemyTeam = OtherTeam(ownTeam);

    uint32 entries[] = { BaseFlagEntry(enemyTeam), DroppedFlagEntry(ownTeam), DroppedFlagEntry(enemyTeam) };
    for (uint32 entry : entries)
    {
        if (GameObject* flag = bot->FindNearestGameObject(entry, 8.0f))
        {
            flag->Use(bot);
            return true;
        }
    }

    return false;
}

bool BGTactics::attackFC()
{
    Unit* carrier = botAI->GetAiObjectContext()->GetValue<Unit*>("enemy flag carrier")->Get();
    if (!carrier || carrier == bot || !carrier->IsAlive())
        return false;

    if (bot->IsWithinMeleeRange(carrier))
        return false;  // in range: the combat engine swings

    return MoveTo(carrier, 5.0f);
}

bool BGTactics::protectFC()
{
    Unit* carrier = botAI->GetAiObjectContext()->GetValue<Unit*>("team flag carrier")->Get();
    if (carrier && carrier != bot && carrier->IsAlive())
        return MoveTo(carrier, 5.0f);

    return false;
}

bool BGTactics::useBuff()
{
    if (GameObject* buff = bot->FindNearestGameObjectWithOptions(8.0f, { .StringId = "bg_buff_object" }))
    {
        buff->Use(bot);
        return true;
    }

    return false;
}

bool BGTactics::ExecuteWsgRoute()
{
    _wsgState._wsgRouteBlocked = false;
    Battleground* bg = bot->GetBattleground();
    if (!bg)
        return false;

    bool const carrying = bg->GetFlagPickerGUIDForAI(OtherTeam(bot->GetTeamId())) == bot->GetGUID();
    WsgTeamAssignment assignment =
        botAI->GetAiObjectContext()->GetValue<WsgTeamAssignment>("wsg team assignment")->Get();
    bool const chasing = assignment.Valid && assignment.Returner;
    // A carrier or returner has a moving objective (own flag room / enemy carrier); route selection
    // must not keep the stale target that was set before the flag changed hands.
    if (!_target.set || carrying || chasing)
        selectObjective(true);

    ValidateWsgRoute();
    CheckWsgRouteProgress();

    LastMovement const& lastMove = AI_VALUE(LastMovement&, "last movement");
    if (lastMove.priority > MovementPriority::MOVEMENT_NORMAL &&
        IsWaitingForLastMove(MovementPriority::MOVEMENT_NORMAL))
    {
        _wsgState._wsgRouteBlocked = true;
        return false;
    }

    switch (bot->GetMotionMaster()->GetCurrentMovementGeneratorType())
    {
        case IDLE_MOTION_TYPE:
        case POINT_MOTION_TYPE:
        case CHASE_MOTION_TYPE:
            break;
        default:
            _wsgState._wsgRouteBlocked = true;
            return false;
    }

    if (_wsgState._wsgPath)
    {
        bool const moved = MoveToWsgWaypoint();
        if (!moved)
            _wsgState._wsgRouteBlocked = true;
        return moved;
    }

    WsgJumpResult const jumpResult = WsJumpDown();
    if (jumpResult == WsgJumpResult::Blocked)
        _wsgState._wsgRouteBlocked = true;
    return jumpResult == WsgJumpResult::Moved;
}

bool BGTactics::CanStartWsgRouteFallback()
{
    return !_wsgState._wsgPath && !_wsgState._wsgRouteBlocked;
}

void BGTactics::SuspendWsgRouteProgress()
{
    _wsgState._wsgProgressMs = 0;
    _wsgState._wsgStalledSamples = 0;
}

void BGTactics::ClearWsgRoute()
{
    _wsgState._wsgPath = nullptr;
    _wsgState._wsgProgressMs = 0;
    _wsgState._wsgStalledSamples = 0;
}

void BGTactics::ClearWsgJump()
{
    _wsgState._wsgJumpNextPoint = 0;
    _wsgState._wsgGraveyardDeparture = false;
}

void BGTactics::ValidateWsgRoute()
{
    Battleground* bg = bot->GetBattleground();
    if (!bg || bg->GetTypeID() != BATTLEGROUND_WS)
        return;

    bool const carrying = bg->GetFlagPickerGUIDForAI(OtherTeam(bot->GetTeamId())) == bot->GetGUID();
    if (_wsgState._wsgInstanceId != bg->GetInstanceID())
    {
        ClearWsgRoute();
        ClearWsgJump();
        _wsgState._wsgMidfieldPath = nullptr;
        _wsgState._wsgMidfieldReached = false;
        _wsgState._wsgApproachPath = nullptr;
        _wsgState._wsgAvoidPath = nullptr;
        _wsgState._wsgCompletedPath = nullptr;
        _wsgState._wsgInstanceId = bg->GetInstanceID();
        _wsgState._wsgCarrying = carrying;
    }
    if (_wsgState._wsgCarrying != carrying)
    {
        ClearWsgRoute();
        ClearWsgJump();
        _wsgState._wsgMidfieldPath = nullptr;
        _wsgState._wsgMidfieldReached = false;
        _wsgState._wsgAvoidPath = nullptr;
        _wsgState._wsgCompletedPath = nullptr;
        if (!carrying)
            _wsgState._wsgApproachPath = nullptr;
        _wsgState._wsgCarrying = carrying;
    }

    if (!_target.set)
    {
        ClearWsgRoute();
        return;
    }

    constexpr float goalChangeDistance = 20.0f;
    float const dx = _target.x - _wsgState._wsgGoalX;
    float const dy = _target.y - _wsgState._wsgGoalY;
    if (dx * dx + dy * dy > goalChangeDistance * goalChangeDistance)
    {
        ClearWsgRoute();
        _wsgState._wsgAvoidPath = nullptr;
        _wsgState._wsgCompletedPath = nullptr;
        _wsgState._wsgGoalX = _target.x;
        _wsgState._wsgGoalY = _target.y;
    }
}

bool BGTactics::SelectWsgPath()
{
    Battleground* bg = bot->GetBattleground();
    if (!bg || bg->GetTypeID() != BATTLEGROUND_WS || !_target.set)
        return false;

    Position const goal(_target.x, _target.y, _target.z, 0.0f);
    auto isAtWsgRoof = [](BattleBotPath const& roofPath, float x, float y, float z)
    {
        BattleBotWaypoint const& roof = roofPath.back();
        float const dx = x - roof.x;
        float const dy = y - roof.y;
        float const dz = z - roof.z;
        return dx * dx + dy * dy <= WSG_ROOF_LOCATION_RADIUS * WSG_ROOF_LOCATION_RADIUS &&
               dz * dz <= WSG_ROOF_HEIGHT_TOLERANCE * WSG_ROOF_HEIGHT_TOLERANCE;
    };

    float chosenPathScore = FLT_MAX;
    BattleBotPath* chosenPath = nullptr;
    uint32 chosenPathPoint = 0;
    bool chosenPathReverse = false;
    uint32 const now = getMSTime();
    bool const avoidPreviousPath =
        _wsgState._wsgAvoidPath && now - _wsgState._wsgAvoidMs < 20 * IN_MILLISECONDS;
    GuidVector const observedEnemies = AI_VALUE(GuidVector, "nearest enemy players");

    for (BattleBotPath* path : vPaths_WS)
    {
        // The graveyard descent is owned by WsJumpDown; point movement cannot represent the jump.
        if (path == &vPath_WSG_AllianceGraveyardJump || path == &vPath_WSG_HordeGraveyardJump)
            continue;
        // Roof corridors are detours; score them only when the objective or the bot is already there.
        if ((path == &vPath_WSG_AllianceTunnel_to_AllianceBaseRoof ||
             path == &vPath_WSG_HordeTunnel_to_HordeBaseRoof) &&
            !isAtWsgRoof(*path, goal.GetPositionX(), goal.GetPositionY(), goal.GetPositionZ()) &&
            !isAtWsgRoof(*path, bot->GetPositionX(), bot->GetPositionY(), bot->GetPositionZ()))
            continue;
        if (avoidPreviousPath && path == _wsgState._wsgAvoidPath)
            continue;
        constexpr float completedExitRadius = 30.0f;
        if (path == _wsgState._wsgCompletedPath)
        {
            BattleBotWaypoint const& exit = _wsgState._wsgCompletedReverse ? path->front() : path->back();
            if (bot->GetDistance(exit.x, exit.y, exit.z) < completedExitRadius)
                continue;
        }

        BattleBotWaypoint const& startPoint = path->front();
        BattleBotWaypoint const& endPoint = path->back();
        float const startPointDistToDestination = goal.GetExactDist(startPoint.x, startPoint.y, startPoint.z);
        float const endPointDistToDestination = goal.GetExactDist(endPoint.x, endPoint.y, endPoint.z);
        bool const reverse = startPointDistToDestination < endPointDistToDestination;

        if (reverse && std::find(vPaths_NoReverseAllowed.begin(), vPaths_NoReverseAllowed.end(), path) !=
                           vPaths_NoReverseAllowed.end())
            continue;

        int closestPointIndex = -1;
        float closestPointDistToBot = FLT_MAX;
        for (uint32 i = 0; i < path->size(); ++i)
        {
            BattleBotWaypoint const& waypoint = path->at(i);
            float const distance = bot->GetDistance(waypoint.x, waypoint.y, waypoint.z);
            if (distance < closestPointDistToBot)
            {
                closestPointDistToBot = distance;
                closestPointIndex = int(i);
            }
        }

        constexpr float wsgResumeRadius = 90.0f;
        if (closestPointIndex < 0 || closestPointDistToBot > wsgResumeRadius)
            continue;
        if (closestPointIndex == int(reverse ? 0 : path->size() - 1))
            continue;

        uint32 const entryPoint = reverse ? uint32(closestPointIndex) - 1 : uint32(closestPointIndex) + 1;
        if (entryPoint >= path->size())
            continue;
        BattleBotWaypoint const& closestPoint = path->at(uint32(closestPointIndex));
        BattleBotWaypoint const& entry = path->at(entryPoint);
        if (IsUnsafeWsgCliffApproach(closestPoint.x, closestPoint.y, closestPoint.z) ||
            IsUnsafeWsgCliffApproach(entry.x, entry.y, entry.z))
            continue;

        float const distToDestination = reverse ? startPointDistToDestination : endPointDistToDestination;
        float pathScore =
            (closestPointDistToBot < 2.0f ? 0.0f : (closestPointDistToBot - 2.0f) * 4.0f) + distToDestination;

        constexpr float dangerRadius = 45.0f;
        constexpr float dangerPenalty = 8.0f;
        for (ObjectGuid const& guid : observedEnemies)
        {
            Player* enemy = ObjectAccessor::GetPlayer(bot->GetMap(), guid);
            if (!enemy || !enemy->IsAlive() || enemy->GetMap() != bot->GetMap() ||
                enemy->GetTeamId() == bot->GetTeamId() || !bot->CanSeeOrDetect(enemy))
                continue;
            BattleBotWaypoint const& exit = reverse ? path->front() : path->back();
            if (enemy->GetDistance(entry.x, entry.y, entry.z) < dangerRadius ||
                enemy->GetDistance(exit.x, exit.y, exit.z) < dangerRadius)
                pathScore += dangerPenalty;
        }

        if (pathScore < chosenPathScore)
        {
            chosenPathScore = pathScore;
            chosenPath = path;
            chosenPathPoint = uint32(closestPointIndex);
            chosenPathReverse = reverse;
        }
    }

    if (!chosenPath)
        return false;

    _wsgState._wsgPath = chosenPath;
    _wsgState._wsgReverse = chosenPathReverse;
    _wsgState._wsgNextPoint = chosenPathReverse ? chosenPathPoint - 1 : chosenPathPoint + 1;
    _wsgState._wsgGoalX = _target.x;
    _wsgState._wsgGoalY = _target.y;
    return MoveToWsgWaypoint();
}

bool BGTactics::MoveToWsgWaypoint()
{
    if (!_wsgState._wsgPath || _wsgState._wsgNextPoint >= _wsgState._wsgPath->size())
    {
        ClearWsgRoute();
        return false;
    }

    BattleBotWaypoint const& next = _wsgState._wsgPath->at(_wsgState._wsgNextPoint);
    constexpr float waypointRadius = 8.0f;
    float const nextDistance = bot->GetDistance(next.x, next.y, next.z);
    bool const moving = bot->isMoving();
    if (moving && nextDistance > waypointRadius)
        return false;
    if (nextDistance <= waypointRadius)
    {
        bool const atEnd = _wsgState._wsgReverse ? _wsgState._wsgNextPoint == 0
                                                 : _wsgState._wsgNextPoint + 1 == _wsgState._wsgPath->size();
        if (atEnd)
        {
            _wsgState._wsgCompletedPath = _wsgState._wsgPath;
            _wsgState._wsgCompletedReverse = _wsgState._wsgReverse;
            ClearWsgRoute();
            return false;
        }
        uint32 const followingPoint = _wsgState._wsgReverse ? _wsgState._wsgNextPoint - 1
                                                            : _wsgState._wsgNextPoint + 1;
        BattleBotWaypoint const& following = _wsgState._wsgPath->at(followingPoint);
        if (moving && !bot->IsWithinLOS(following.x, following.y, following.z))
            return false;
        _wsgState._wsgNextPoint = followingPoint;
        _wsgState._wsgProgressMs = 0;
    }
    else if (moving)
        return false;

    uint32 movePoint = _wsgState._wsgNextPoint;
    constexpr uint32 maxLookaheadPoints = 3;
    constexpr float lookaheadRadius = 45.0f;
    constexpr float minimumAlignmentSquared = 0.96f;
    bool const jumpPath = std::find(vPaths_NoReverseAllowed.begin(), vPaths_NoReverseAllowed.end(),
                                    _wsgState._wsgPath) != vPaths_NoReverseAllowed.end();
    float fromX = bot->GetPositionX();
    float fromY = bot->GetPositionY();
    float fromZ = bot->GetPositionZ();
    for (uint32 i = 0; !jumpPath && i < maxLookaheadPoints; ++i)
    {
        bool const atEnd = _wsgState._wsgReverse ? movePoint == 0
                                                 : movePoint + 1 == _wsgState._wsgPath->size();
        if (atEnd)
            break;
        uint32 const following = _wsgState._wsgReverse ? movePoint - 1 : movePoint + 1;
        BattleBotWaypoint const& current = _wsgState._wsgPath->at(movePoint);
        BattleBotWaypoint const& candidate = _wsgState._wsgPath->at(following);
        float const ax = current.x - fromX;
        float const ay = current.y - fromY;
        float const az = current.z - fromZ;
        float const bx = candidate.x - current.x;
        float const by = candidate.y - current.y;
        float const bz = candidate.z - current.z;
        float const dot = ax * bx + ay * by + az * bz;
        float const lengthProduct = (ax * ax + ay * ay + az * az) * (bx * bx + by * by + bz * bz);
        if (dot <= 0.0f || dot * dot < minimumAlignmentSquared * lengthProduct ||
            IsUnsafeWsgCliffApproach(candidate.x, candidate.y, candidate.z) ||
            bot->GetDistance(candidate.x, candidate.y, candidate.z) > lookaheadRadius ||
            !bot->IsWithinLOS(candidate.x, candidate.y, candidate.z))
            break;
        fromX = current.x;
        fromY = current.y;
        fromZ = current.z;
        movePoint = following;
    }

    BattleBotWaypoint const& waypoint = _wsgState._wsgPath->at(movePoint);
    if (IsUnsafeWsgCliffApproach(waypoint.x, waypoint.y, waypoint.z))
    {
        ClearWsgRoute();
        return false;
    }
    constexpr float routeResumeRadius = 90.0f;
    if (bot->GetDistance(waypoint.x, waypoint.y, waypoint.z) > routeResumeRadius)
    {
        ClearWsgRoute();
        return false;
    }
    if (moving && !bot->IsWithinLOS(waypoint.x, waypoint.y, waypoint.z))
        return false;

    bool const moved = MoveTo(bot->GetMapId(), waypoint.x, waypoint.y, waypoint.z);
    if (moved)
    {
        if (_wsgState._wsgNextPoint != movePoint)
        {
            _wsgState._wsgProgressMs = 0;
            _wsgState._wsgStalledSamples = 0;
        }
        _wsgState._wsgNextPoint = movePoint;
    }
    return moved;
}

void BGTactics::CheckWsgRouteProgress()
{
    uint32 const now = getMSTime();
    constexpr uint32 progressInterval = 8 * IN_MILLISECONDS;
    if (!_wsgState._wsgLastProgressCheckMs || now - _wsgState._wsgLastProgressCheckMs > progressInterval)
        SuspendWsgRouteProgress();
    _wsgState._wsgLastProgressCheckMs = now;

    if (!_wsgState._wsgPath || !bot->IsAlive() || bot->IsInCombat() || bot->HasUnitState(UNIT_STATE_NOT_MOVE) ||
        _wsgState._wsgNextPoint >= _wsgState._wsgPath->size())
    {
        SuspendWsgRouteProgress();
        return;
    }

    BattleBotWaypoint const& next = _wsgState._wsgPath->at(_wsgState._wsgNextPoint);
    LastMovement const& lastMove = AI_VALUE(LastMovement&, "last movement");
    if (lastMove.priority > MovementPriority::MOVEMENT_NORMAL ||
        IsWaitingForLastMove(MovementPriority::MOVEMENT_NORMAL))
    {
        SuspendWsgRouteProgress();
        return;
    }
    if (IsUnsafeWsgCliffApproach(next.x, next.y, next.z))
    {
        ClearWsgRoute();
        return;
    }
    constexpr float waypointArrivalRadius = 8.0f;
    float const distance = bot->GetDistance(next.x, next.y, next.z);
    if (distance <= waypointArrivalRadius)
    {
        SuspendWsgRouteProgress();
        return;
    }
    if (!_wsgState._wsgProgressMs)
    {
        _wsgState._wsgProgressMs = now;
        _wsgState._wsgProgressDistance = distance;
        return;
    }
    if (now - _wsgState._wsgProgressMs < progressInterval)
        return;

    constexpr float minimumProgress = 3.0f;
    _wsgState._wsgStalledSamples =
        _wsgState._wsgProgressDistance - distance < minimumProgress ? _wsgState._wsgStalledSamples + 1 : 0;
    _wsgState._wsgProgressMs = now;
    _wsgState._wsgProgressDistance = distance;
    constexpr uint8 stalledSamplesLimit = 2;
    if (_wsgState._wsgStalledSamples < stalledSamplesLimit)
        return;

    _wsgState._wsgAvoidPath = _wsgState._wsgPath;
    _wsgState._wsgAvoidMs = now;
    ClearWsgRoute();
}

bool BGTactics::IsUnsafeWsgCliffApproach(float x, float y, float z) const
{
    Battleground* bg = bot->GetBattleground();
    if (!bg || bg->GetTypeID() != BATTLEGROUND_WS || !bot->IsAlive() ||
        z <= bot->GetPositionZ() + WSG_CLIFF_HEIGHT_TOLERANCE)
        return false;

    constexpr float landingRadius = 45.0f;
    constexpr float ledgeRadius = 20.0f;
    for (BattleBotPath const* cliff : {&vPath_WSG_HordeGraveyardJump, &vPath_WSG_AllianceGraveyardJump})
    {
        BattleBotWaypoint const& ledge = cliff->at(1);
        BattleBotWaypoint const& landing = cliff->back();
        if (bot->GetPositionZ() + WSG_CLIFF_HEIGHT_TOLERANCE >= ledge.z ||
            bot->GetExactDist2d(landing.x, landing.y) > landingRadius ||
            Position(x, y, z).GetExactDist2d(ledge.x, ledge.y) > ledgeRadius)
            continue;

        PathGenerator path(bot);
        path.CalculatePath(x, y, z);
        return !(path.GetPathType() & PATHFIND_NORMAL) ||
               (path.GetPathType() & (PATHFIND_SHORTCUT | PATHFIND_NOT_USING_PATH));
    }
    return false;
}

BGTactics::WsgJumpResult BGTactics::WsJumpDown()
{
    Battleground* bg = bot->GetBattleground();
    if (!bg || bg->GetTypeID() != BATTLEGROUND_WS || !_target.set)
        return WsgJumpResult::NotApplicable;

    TeamId const team = bot->GetTeamId();
    Position const& ownBase = team == TEAM_HORDE ? WS_FLAG_POS_HORDE : WS_FLAG_POS_ALLIANCE;
    Position const& enemyBase = team == TEAM_HORDE ? WS_FLAG_POS_ALLIANCE : WS_FLAG_POS_HORDE;
    BattleBotPath const& jumpPath = team == TEAM_HORDE ? vPath_WSG_HordeGraveyardJump : vPath_WSG_AllianceGraveyardJump;
    constexpr float descentHeight = 10.0f;
    float const ownDx = ownBase.GetPositionX() - _target.x;
    float const ownDy = ownBase.GetPositionY() - _target.y;
    float const enemyDx = enemyBase.GetPositionX() - _target.x;
    float const enemyDy = enemyBase.GetPositionY() - _target.y;
    bool const towardEnemyBase = enemyDx * enemyDx + enemyDy * enemyDy < ownDx * ownDx + ownDy * ownDy;
    bool const belowLedge = _target.z + descentHeight < jumpPath.at(1).z;
    if (!_wsgState._wsgGraveyardDeparture && !_wsgState._wsgJumpNextPoint && !towardEnemyBase && !belowLedge)
        return WsgJumpResult::NotApplicable;

    Position const hordeJumpPositions[] = {
        {1038.220f, 1420.197f, 340.099f}, {1029.242f, 1387.024f, 340.866f}, {1045.764f, 1389.831f, 340.825f},
        {1057.076f, 1393.081f, 339.505f}, {1075.233f, 1398.645f, 323.669f}, {1096.590f, 1395.070f, 317.016f},
        {1134.380f, 1370.130f, 312.741f},
    };
    Position const allianceJumpPositions[] = {
        {1415.548f, 1554.538f, 343.164f}, {1407.234f, 1551.658f, 343.432f}, {1385.325f, 1544.592f, 322.047f},
        {1370.710f, 1543.550f, 321.585f}, {1339.410f, 1533.420f, 313.336f},
    };
    Position const* positions = team == TEAM_HORDE ? hordeJumpPositions : allianceJumpPositions;
    uint32 const positionCount = team == TEAM_HORDE
                                     ? uint32(std::size(hordeJumpPositions))
                                     : uint32(std::size(allianceJumpPositions));
    constexpr uint32 hordeJumpPoint = 4;
    constexpr uint32 allianceJumpPoint = 2;
    uint32 const jumpPoint = team == TEAM_HORDE ? hordeJumpPoint : allianceJumpPoint;
    constexpr float departureRadius = 4.0f;
    constexpr float graveyardRadius = 12.0f;
    if (!_wsgState._wsgJumpNextPoint)
    {
        float closestDistance = _wsgState._wsgGraveyardDeparture ? graveyardRadius : departureRadius;
        for (uint32 i = 0; i + 1 < positionCount; ++i)
        {
            float const distance = bot->GetDistance(positions[i].GetPositionX(), positions[i].GetPositionY(),
                                                    positions[i].GetPositionZ());
            if (distance < closestDistance)
            {
                closestDistance = distance;
                _wsgState._wsgJumpNextPoint = i + 1;
            }
        }
        _wsgState._wsgGraveyardDeparture = false;
        if (!_wsgState._wsgJumpNextPoint)
            return WsgJumpResult::NotApplicable;
    }

    if (bot->isMoving() || IsWaitingForLastMove(MovementPriority::MOVEMENT_NORMAL))
        return WsgJumpResult::Blocked;
    if (_wsgState._wsgJumpNextPoint >= positionCount)
    {
        ClearWsgJump();
        return WsgJumpResult::NotApplicable;
    }
    if (bot->GetDistance(positions[_wsgState._wsgJumpNextPoint].GetPositionX(),
                         positions[_wsgState._wsgJumpNextPoint].GetPositionY(),
                         positions[_wsgState._wsgJumpNextPoint].GetPositionZ()) <= departureRadius)
        ++_wsgState._wsgJumpNextPoint;
    if (_wsgState._wsgJumpNextPoint >= positionCount)
    {
        ClearWsgJump();
        return WsgJumpResult::NotApplicable;
    }

    Position const& target = positions[_wsgState._wsgJumpNextPoint];
    constexpr float departureResumeRadius = 90.0f;
    if (bot->GetDistance(target.GetPositionX(), target.GetPositionY(), target.GetPositionZ()) >
            departureResumeRadius ||
        IsUnsafeWsgCliffApproach(target.GetPositionX(), target.GetPositionY(), target.GetPositionZ()) ||
        (_wsgState._wsgJumpNextPoint == jumpPoint &&
         bot->GetDistance(positions[jumpPoint - 1].GetPositionX(), positions[jumpPoint - 1].GetPositionY(),
                          positions[jumpPoint - 1].GetPositionZ()) > departureRadius))
    {
        ClearWsgJump();
        return WsgJumpResult::NotApplicable;
    }

    bool const moved =
        _wsgState._wsgJumpNextPoint == jumpPoint
            ? JumpTo(bg->GetMapId(), target.GetPositionX(), target.GetPositionY(), target.GetPositionZ())
            : MoveTo(bg->GetMapId(), target.GetPositionX(), target.GetPositionY(), target.GetPositionZ());
    return moved ? WsgJumpResult::Moved : WsgJumpResult::Blocked;
}

bool WsgObjectiveRefreshAction::isUseful()
{
    Battleground* bg = bot->GetBattleground();
    return bg && bg->GetTypeID() == BATTLEGROUND_WS && bg->GetStatus() == STATUS_IN_PROGRESS && bot->IsAlive();
}

bool WsgEscortFollowAction::isUseful()
{
    Unit* carrier = botAI->GetAiObjectContext()->GetValue<Unit*>("team flag carrier")->Get();
    return carrier && carrier != bot && IsValidWsgCarrier(bot, carrier, true);
}

bool WsgObjectiveRouteAction::isUseful()
{
    Battleground* bg = bot->GetBattleground();
    if (!bg || bg->GetTypeID() != BATTLEGROUND_WS || bg->GetStatus() != STATUS_IN_PROGRESS || !bot->IsAlive())
        return false;

    if (!bot->IsInCombat())
        return true;

    // In combat only the bots that own a pushing objective keep moving. Everyone else fights where
    // they stand, otherwise a mid-field brawl freezes both teams in place.
    if (bg->GetFlagPickerGUIDForAI(OtherTeam(bot->GetTeamId())) == bot->GetGUID())
        return true;

    WsgTeamAssignment assignment =
        botAI->GetAiObjectContext()->GetValue<WsgTeamAssignment>("wsg team assignment")->Get();
    return assignment.Valid && (assignment.Attacker || assignment.Returner);
}

bool WsgObjectiveRouteAction::Execute(Event /*event*/)
{
    Battleground* bg = bot->GetBattleground();
    if (!bg || bg->GetTypeID() != BATTLEGROUND_WS || bg->GetStatus() != STATUS_IN_PROGRESS)
        return false;

    bool const carrying = bg->GetFlagPickerGUIDForAI(OtherTeam(bot->GetTeamId())) == bot->GetGUID();
    if (!carrying && atFlag())
        return true;

    // Returners chase a moving enemy carrier. Corridor paths are for fixed objectives; using them
    // here makes the returner trail behind the carrier instead of cutting it off.
    WsgTeamAssignment assignment =
        botAI->GetAiObjectContext()->GetValue<WsgTeamAssignment>("wsg team assignment")->Get();
    if (!carrying && assignment.Valid && assignment.Returner)
        return moveToObjective();

    if (!_wsgState._wsgInstanceId)
        RefreshWsgObjective();
    if (ExecuteWsgRoute())
        return true;
    if (_wsgState._wsgRouteBlocked)
        return false;
    return moveToObjective();
}

bool WsgObjectiveApproachAction::isUseful()
{
    return CanStartWsgRouteFallback() && WsgObjectiveRouteAction::isUseful();
}

bool WsgObjectiveApproachAction::Execute(Event /*event*/) { return moveToObjective(); }

bool WsgObjectiveCorridorAction::isUseful()
{
    return CanStartWsgRouteFallback() && WsgObjectiveRouteAction::isUseful();
}

bool WsgObjectiveCorridorAction::Execute(Event /*event*/)
{
    return SelectWsgPath() || moveToObjective();
}

bool WsgObjectiveDirectAction::isUseful()
{
    return CanStartWsgRouteFallback() && WsgObjectiveRouteAction::isUseful();
}

bool WsgObjectiveDirectAction::Execute(Event /*event*/) { return moveToObjective(); }

Unit* WsgSupportAttackAction::GetTarget()
{
    ObjectGuid guid = botAI->GetAiObjectContext()->GetValue<ObjectGuid>("wsg support target")->Get();
    return guid.IsEmpty() ? nullptr : botAI->GetUnit(guid);
}

bool WsgSupportAttackAction::isUseful()
{
    Unit* target = GetTarget();
    return target && target->IsAlive() && IsWsgSupportTarget(botAI, target);
}

bool WsgSupportAttackAction::Execute(Event event) { return AttackAction::Execute(event); }

bool WsgRegroupAction::isUseful() { return ShouldRegroupWsgEscort(botAI); }

bool WsgRegroupAction::Execute(Event /*event*/)
{
    Unit* carrier = botAI->GetAiObjectContext()->GetValue<Unit*>("team flag carrier")->Get();
    if (carrier && carrier != bot && carrier->IsAlive())
        return MoveTo(carrier, 5.0f);

    return false;
}
