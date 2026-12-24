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
#include "PositionValue.h"
#include "PvpTriggers.h"
#include "PvpValues.h"

#include <algorithm>
#include <array>
#include <cfloat>
#include <cmath>
#include <mutex>
#include <unordered_map>
#include <vector>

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

// Arathi Basin (map 529) positions and the AC node table (same order as BG_AB_NODE_*).
Position const AB_WAITING_POS_HORDE = {702.884f, 703.045f, -16.115f, 0.77f};
Position const AB_WAITING_POS_ALLIANCE = {1286.054f, 1282.500f, -15.697f, 3.95f};
Position const AB_GY_CAMPING_HORDE = {723.513f, 725.924f, -28.265f, 3.99f};
Position const AB_GY_CAMPING_ALLIANCE = {1262.627f, 1256.341f, -27.289f, 0.64f};

struct AbNodePosition
{
    float X, Y, Z;
};

constexpr std::array<AbNodePosition, 5> AB_NODE_POSITIONS =
{{
    { 1166.79f, 1200.13f,  -56.71f },   // Stables
    {  977.02f, 1046.62f,  -44.81f },   // Blacksmith
    {  806.18f,  874.26f,  -55.99f },   // Farm
    {  856.14f, 1148.90f,   11.20f },   // Lumber Mill
    { 1146.93f,  848.18f, -110.92f },   // Gold Mine
}};

uint32 constexpr AB_BANNER_ENTRIES[] =
{
    BG_AB_OBJECTID_NODE_BANNER_0, BG_AB_OBJECTID_NODE_BANNER_1, BG_AB_OBJECTID_NODE_BANNER_2,
    BG_AB_OBJECTID_NODE_BANNER_3, BG_AB_OBJECTID_NODE_BANNER_4,
    BG_AB_OBJECTID_BANNER_A, BG_AB_OBJECTID_BANNER_CONT_A,
    BG_AB_OBJECTID_BANNER_H, BG_AB_OBJECTID_BANNER_CONT_H,
};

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

// Arathi Basin road paths from the AC module (map 529 coordinates).
BattleBotPath vPath_AB_AllianceBase_to_Stables = {
    {1285.67f, 1282.14f, -15.8466f, nullptr}, {1272.52f, 1267.83f, -21.7811f, nullptr},
    {1250.44f, 1248.09f, -33.3028f, nullptr}, {1232.56f, 1233.05f, -41.5241f, nullptr},
    {1213.25f, 1224.93f, -47.5513f, nullptr}, {1189.29f, 1219.49f, -53.119f, nullptr},
    {1177.17f, 1210.21f, -56.4593f, nullptr}, {1167.98f, 1202.9f, -56.4743f, nullptr},
};

BattleBotPath vPath_AB_Blacksmith_to_LumberMill = {
    {967.04f, 1039.03f, -45.091f, nullptr},  {933.67f, 1016.49f, -50.5154f, nullptr},
    {904.02f, 996.63f, -62.3461f, nullptr},  {841.74f, 985.23f, -58.8920f, nullptr},
    {796.25f, 1009.93f, -44.3286f, nullptr}, {781.29f, 1034.49f, -32.887f, nullptr},
    {793.17f, 1107.21f, 5.5663f, nullptr},   {848.98f, 1155.9f, 11.3453f, nullptr},
};

BattleBotPath vPath_AB_Blacksmith_to_GoldMine = {
    {1035.98f, 1015.66f, -46.0278f, nullptr}, {1096.86f, 1002.05f, -60.8013f, nullptr},
    {1159.93f, 1003.69f, -63.8378f, nullptr}, {1198.03f, 1064.09f, -65.8385f, nullptr},
    {1218.58f, 1016.96f, -76.9848f, nullptr}, {1192.83f, 956.25f, -93.6974f, nullptr},
    {1162.93f, 908.92f, -108.6703f, nullptr}, {1144.94f, 860.09f, -111.2100f, nullptr},
};

BattleBotPath vPath_AB_Farm_to_Stable = {
    {749.88f, 878.23f, -55.1523f, nullptr},   {819.77f, 931.13f, -57.5882f, nullptr},
    {842.34f, 984.76f, -59.0333f, nullptr},   {863.03f, 1051.47f, -58.0495f, nullptr},
    {899.28f, 1098.27f, -57.4149f, nullptr},  {949.22f, 1153.27f, -54.4464f, nullptr},
    {999.07f, 1189.47f, -49.9125f, nullptr},  {1063.11f, 1211.55f, -53.4164f, nullptr},
    {1098.45f, 1225.47f, -53.1301f, nullptr}, {1146.02f, 1226.34f, -53.8979f, nullptr},
    {1167.10f, 1204.31f, -56.55f, nullptr},
};

BattleBotPath vPath_AB_AllianceBase_to_GoldMine = {
    {1285.67f, 1282.14f, -15.8466f, nullptr}, {1276.41f, 1267.11f, -20.775f, nullptr},
    {1261.34f, 1241.52f, -31.2971f, nullptr}, {1244.91f, 1219.03f, -41.9658f, nullptr},
    {1232.25f, 1184.41f, -50.3348f, nullptr}, {1226.89f, 1150.82f, -55.7935f, nullptr},
    {1224.09f, 1120.38f, -57.0633f, nullptr}, {1220.03f, 1092.72f, -59.1744f, nullptr},
    {1216.05f, 1060.86f, -67.2771f, nullptr}, {1213.77f, 1027.96f, -74.429f, nullptr},
    {1208.56f, 998.394f, -81.9493f, nullptr}, {1197.42f, 969.73f, -89.9385f, nullptr},
    {1185.23f, 944.531f, -97.2433f, nullptr}, {1166.29f, 913.945f, -107.214f, nullptr},
    {1153.17f, 887.863f, -112.34f, nullptr},  {1148.89f, 871.391f, -111.96f, nullptr},
    {1145.24f, 850.82f, -110.514f, nullptr},
};

BattleBotPath vPath_AB_AllianceBase_to_LumberMill = {
    {1285.67f, 1282.14f, -15.8466f, nullptr}, {1269.13f, 1267.89f, -22.7764f, nullptr},
    {1247.79f, 1249.77f, -33.2518f, nullptr}, {1226.29f, 1232.02f, -43.9193f, nullptr},
    {1196.68f, 1230.15f, -50.4644f, nullptr}, {1168.72f, 1228.98f, -53.9329f, nullptr},
    {1140.82f, 1226.7f, -53.6318f, nullptr},  {1126.85f, 1225.77f, -47.98f, nullptr},
    {1096.5f, 1226.57f, -53.1769f, nullptr},  {1054.52f, 1226.14f, -49.2011f, nullptr},
    {1033.52f, 1226.08f, -45.5968f, nullptr}, {1005.52f, 1226.08f, -43.2912f, nullptr},
    {977.53f, 1226.68f, -40.16f, nullptr},    {957.242f, 1227.94f, -34.1487f, nullptr},
    {930.689f, 1221.57f, -18.9588f, nullptr}, {918.202f, 1211.98f, -12.2494f, nullptr},
    {880.329f, 1192.63f, 7.61168f, nullptr},  {869.965f, 1178.52f, 10.9678f, nullptr},
    {864.74f, 1163.78f, 12.385f, nullptr},    {859.165f, 1148.84f, 11.5289f, nullptr},
};

BattleBotPath vPath_AB_Stables_to_Blacksmith = {
    {1169.52f, 1198.71f, -56.2742f, nullptr}, {1166.93f, 1185.2f, -56.3634f, nullptr},
    {1173.84f, 1170.6f, -56.4094f, nullptr},  {1186.7f, 1163.92f, -56.3961f, nullptr},
    {1189.7f, 1150.68f, -55.8664f, nullptr},  {1185.18f, 1129.31f, -58.1044f, nullptr},
    {1181.7f, 1108.6f, -62.1797f, nullptr},   {1177.92f, 1087.95f, -63.5768f, nullptr},
    {1174.52f, 1067.23f, -64.402f, nullptr},  {1171.27f, 1051.09f, -65.0833f, nullptr},
    {1163.22f, 1031.7f, -64.954f, nullptr},   {1154.25f, 1010.25f, -63.5299f, nullptr},
    {1141.07f, 999.479f, -63.3713f, nullptr}, {1127.12f, 1000.37f, -60.628f, nullptr},
    {1106.17f, 1001.66f, -61.7457f, nullptr}, {1085.64f, 1005.62f, -58.5932f, nullptr},
    {1064.88f, 1008.65f, -52.3547f, nullptr}, {1044.16f, 1011.96f, -47.2647f, nullptr},
    {1029.72f, 1014.88f, -45.3546f, nullptr}, {1013.94f, 1028.7f, -43.9786f, nullptr},
    {990.89f, 1039.3f, -42.7659f, nullptr},   {978.269f, 1043.84f, -44.4588f, nullptr},
};

BattleBotPath vPath_AB_HordeBase_to_Farm = {
    {707.259f, 707.839f, -17.5318f, nullptr}, {712.063f, 712.928f, -20.1802f, nullptr},
    {725.941f, 728.682f, -29.7536f, nullptr}, {734.715f, 739.591f, -35.2144f, nullptr},
    {747.607f, 756.161f, -40.899f, nullptr},  {753.994f, 766.668f, -43.3049f, nullptr},
    {758.715f, 787.106f, -46.7014f, nullptr}, {762.077f, 807.831f, -48.4721f, nullptr},
    {764.132f, 821.68f, -49.656f, nullptr},   {767.947f, 839.274f, -50.8574f, nullptr},
    {773.745f, 852.013f, -52.6226f, nullptr}, {785.123f, 869.103f, -54.2089f, nullptr},
    {804.429f, 874.961f, -55.2691f, nullptr},
};

BattleBotPath vPath_AB_HordeBase_to_GoldMine = {
    {707.259f, 707.839f, -17.5318f, nullptr}, {717.935f, 716.874f, -23.3941f, nullptr},
    {739.195f, 732.483f, -34.5791f, nullptr}, {757.087f, 742.008f, -38.1123f, nullptr},
    {776.946f, 748.775f, -42.7346f, nullptr}, {797.138f, 754.539f, -46.3237f, nullptr},
    {817.37f, 760.167f, -48.9235f, nullptr},  {837.638f, 765.664f, -49.7374f, nullptr},
    {865.092f, 774.738f, -51.9831f, nullptr}, {878.86f, 777.149f, -47.2361f, nullptr},
    {903.911f, 780.212f, -53.1424f, nullptr}, {923.454f, 787.888f, -54.7937f, nullptr},
    {946.218f, 798.93f, -59.0904f, nullptr},  {978.1f, 813.321f, -66.7268f, nullptr},
    {1002.94f, 817.895f, -77.3119f, nullptr}, {1030.77f, 820.92f, -88.7717f, nullptr},
    {1058.61f, 823.889f, -94.1623f, nullptr}, {1081.6f, 828.32f, -99.4137f, nullptr},
    {1104.64f, 844.773f, -106.387f, nullptr}, {1117.56f, 853.686f, -110.716f, nullptr},
    {1144.9f, 850.049f, -110.522f, nullptr},
};

BattleBotPath vPath_AB_HordeBase_to_LumberMill = {
    {707.259f, 707.839f, -17.5318f, nullptr}, {721.611f, 726.507f, -27.9646f, nullptr},
    {733.846f, 743.573f, -35.8633f, nullptr}, {746.201f, 760.547f, -40.838f, nullptr},
    {758.937f, 787.565f, -46.741f, nullptr},  {761.289f, 801.357f, -48.0037f, nullptr},
    {764.341f, 822.128f, -49.6908f, nullptr}, {769.766f, 842.244f, -51.1239f, nullptr},
    {775.322f, 855.093f, -53.1161f, nullptr}, {783.995f, 874.216f, -55.0822f, nullptr},
    {789.917f, 886.902f, -56.2935f, nullptr}, {798.03f, 906.259f, -57.1162f, nullptr},
    {803.183f, 919.266f, -57.6692f, nullptr}, {813.248f, 937.688f, -57.7106f, nullptr},
    {820.412f, 958.712f, -56.1492f, nullptr}, {814.247f, 973.692f, -50.4602f, nullptr},
    {807.697f, 985.502f, -47.2383f, nullptr}, {795.672f, 1002.69f, -44.9382f, nullptr},
    {784.653f, 1020.77f, -38.6278f, nullptr}, {784.826f, 1037.34f, -31.5719f, nullptr},
    {786.083f, 1051.28f, -24.0793f, nullptr}, {787.314f, 1065.23f, -16.8918f, nullptr},
    {788.892f, 1086.17f, -6.42608f, nullptr}, {792.077f, 1106.53f, 4.81124f, nullptr},
    {800.398f, 1119.48f, 8.5814f, nullptr},   {812.476f, 1131.1f, 10.439f, nullptr},
    {829.704f, 1142.52f, 10.738f, nullptr},   {842.646f, 1143.51f, 11.9984f, nullptr},
    {857.674f, 1146.16f, 11.529f, nullptr},
};

BattleBotPath vPath_AB_Farm_to_Blacksmith = {
    {803.826f, 874.909f, -55.2547f, nullptr}, {808.763f, 887.991f, -57.4437f, nullptr},
    {818.33f, 906.674f, -59.3554f, nullptr},  {828.634f, 924.972f, -60.5664f, nullptr},
    {835.255f, 937.308f, -60.2915f, nullptr}, {845.244f, 955.78f, -60.4208f, nullptr},
    {852.125f, 967.965f, -61.3135f, nullptr}, {863.232f, 983.109f, -62.6402f, nullptr},
    {875.413f, 989.245f, -61.2916f, nullptr}, {895.765f, 994.41f, -63.6287f, nullptr},
    {914.16f, 1001.09f, -58.37f, nullptr},    {932.418f, 1011.44f, -51.9225f, nullptr},
    {944.244f, 1018.92f, -49.1438f, nullptr}, {961.55f, 1030.81f, -45.814f, nullptr},
    {978.122f, 1043.87f, -44.4682f, nullptr},
};

BattleBotPath vPath_AB_Stables_to_GoldMine = {
    {1169.52f, 1198.71f, -56.2742f, nullptr}, {1166.72f, 1183.58f, -56.3633f, nullptr},
    {1172.14f, 1170.99f, -56.4735f, nullptr}, {1185.18f, 1164.02f, -56.4269f, nullptr},
    {1193.98f, 1155.85f, -55.924f, nullptr},  {1201.51f, 1145.65f, -56.4733f, nullptr},
    {1205.39f, 1134.81f, -56.2366f, nullptr}, {1207.57f, 1106.9f, -58.4748f, nullptr},
    {1209.4f, 1085.98f, -63.4022f, nullptr},  {1212.68f, 1065.25f, -66.514f, nullptr},
    {1216.42f, 1037.52f, -72.0457f, nullptr}, {1215.4f, 1011.56f, -78.3338f, nullptr},
    {1209.8f, 992.293f, -83.2433f, nullptr},  {1201.23f, 973.121f, -88.5661f, nullptr},
    {1192.16f, 954.183f, -94.2209f, nullptr}, {1181.88f, 935.894f, -99.5239f, nullptr},
    {1169.86f, 918.68f, -105.588f, nullptr},  {1159.36f, 900.497f, -110.461f, nullptr},
    {1149.32f, 874.429f, -112.142f, nullptr}, {1145.34f, 849.824f, -110.523f, nullptr},
};

BattleBotPath vPath_AB_Stables_to_LumberMill = {
    {1169.52f, 1198.71f, -56.2742f, nullptr},  {1169.33f, 1203.43f, -56.5457f, nullptr},
    {1164.77f, 1208.73f, -56.1907f, nullptr},  {1141.52f, 1224.99f, -53.8204f, nullptr},
    {1127.54f, 1224.82f, -48.2081f, nullptr},  {1106.56f, 1225.58f, -50.5154f, nullptr},
    {1085.6f, 1226.54f, -53.1863f, nullptr},   {1064.6f, 1226.82f, -50.4381f, nullptr},
    {1043.6f, 1227.27f, -46.5439f, nullptr},   {1022.61f, 1227.72f, -44.7157f, nullptr},
    {1001.61f, 1227.62f, -42.6876f, nullptr},  {980.623f, 1226.93f, -40.4687f, nullptr},
    {959.628f, 1227.1f, -35.3838f, nullptr},   {938.776f, 1226.34f, -23.5399f, nullptr},
    {926.138f, 1217.21f, -16.2176f, nullptr},  {911.966f, 1205.99f, -9.69655f, nullptr},
    {895.135f, 1198.85f, -0.546275f, nullptr}, {873.419f, 1189.27f, 9.3466f, nullptr},
    {863.821f, 1181.72f, 9.76912f, nullptr},   {851.803f, 1166.3f, 10.4423f, nullptr},
    {853.921f, 1150.92f, 11.543f, nullptr},
};

BattleBotPath vPath_AB_Farm_to_GoldMine = {
    {803.826f, 874.909f, -55.2547f, nullptr}, {801.662f, 865.689f, -56.9445f, nullptr},
    {806.433f, 860.776f, -57.5899f, nullptr}, {816.236f, 857.397f, -57.7029f, nullptr},
    {826.717f, 855.846f, -57.9914f, nullptr}, {836.128f, 851.257f, -57.8321f, nullptr},
    {847.933f, 843.837f, -58.1296f, nullptr}, {855.08f, 832.688f, -57.7373f, nullptr},
    {864.513f, 813.663f, -57.574f, nullptr},  {864.229f, 797.762f, -54.2057f, nullptr},
    {862.967f, 787.372f, -53.0276f, nullptr}, {864.163f, 776.33f, -52.0372f, nullptr},
    {872.583f, 777.391f, -48.5342f, nullptr}, {893.575f, 777.922f, -49.1826f, nullptr},
    {915.941f, 783.534f, -53.6598f, nullptr}, {928.105f, 789.929f, -55.4802f, nullptr},
    {946.263f, 800.46f, -59.166f, nullptr},   {958.715f, 806.845f, -62.1494f, nullptr},
    {975.79f, 811.913f, -65.9648f, nullptr},  {989.468f, 814.883f, -71.3089f, nullptr},
    {1010.13f, 818.643f, -80.0817f, nullptr}, {1023.97f, 820.667f, -86.1114f, nullptr},
    {1044.84f, 823.011f, -92.0583f, nullptr}, {1058.77f, 824.482f, -94.1937f, nullptr},
    {1079.13f, 829.402f, -99.1207f, nullptr}, {1092.85f, 836.986f, -102.755f, nullptr},
    {1114.75f, 851.21f, -109.782f, nullptr},  {1128.22f, 851.928f, -111.078f, nullptr},
    {1145.14f, 849.895f, -110.523f, nullptr},
};

BattleBotPath vPath_AB_Farm_to_LumberMill = {
    {803.826f, 874.909f, -55.2547f, nullptr}, {802.874f, 894.28f, -56.4661f, nullptr},
    {806.844f, 920.39f, -57.3157f, nullptr},  {814.003f, 934.161f, -57.6065f, nullptr},
    {824.594f, 958.47f, -58.4916f, nullptr},  {820.434f, 971.184f, -53.201f, nullptr},
    {808.339f, 987.79f, -47.5705f, nullptr},  {795.98f, 1004.76f, -44.9189f, nullptr},
    {785.497f, 1019.18f, -39.2806f, nullptr}, {783.94f, 1032.46f, -33.5692f, nullptr},
    {784.956f, 1053.41f, -22.8368f, nullptr}, {787.499f, 1074.25f, -12.4232f, nullptr},
    {789.406f, 1088.11f, -5.28606f, nullptr}, {794.617f, 1109.17f, 6.1966f, nullptr},
    {801.514f, 1120.77f, 8.81455f, nullptr},  {817.3f, 1134.59f, 10.6064f, nullptr},
    {828.961f, 1142.98f, 10.7354f, nullptr},  {841.63f, 1147.75f, 11.6916f, nullptr},
    {854.326f, 1150.55f, 11.537f, nullptr},
};

// Alterac Valley positions and AC node movement targets. The captains/bosses are the real
// classic creatures (Balinda/Galvangar, Vanndar/Drek'Thar) spawned on map 30.
Position const AV_CAVE_SPAWN_ALLIANCE = {872.460f, -491.571f, 96.546f, 0.0f};
Position const AV_CAVE_SPAWN_HORDE = {-1437.127f, -608.382f, 51.185f, 0.0f};
Position const AV_WAITING_POS_ALLIANCE = {793.627f, -493.814f, 99.689f, 3.09f};
Position const AV_WAITING_POS_HORDE = {-1381.865f, -544.872f, 54.773f, 0.76f};
Position const AV_BOSS_WAIT_H = {689.210f, -20.173f, 50.620f, 0.0f};
Position const AV_BOSS_WAIT_A = {-1361.773f, -248.977f, 99.369f, 0.0f};
Position const AV_ALLIANCE_BOSS_POS = {722.430f, -10.998f, 50.705f, 0.0f};       // Vanndar Stormpike
Position const AV_HORDE_BOSS_POS = {-1370.260f, -219.702f, 98.510f, 0.0f};       // Drek'Thar
Position const AV_ALLIANCE_CAPTAIN_POS = {-57.789f, -286.597f, 15.648f, 0.0f};   // Balinda Stonehearth
Position const AV_HORDE_CAPTAIN_POS = {-545.230f, -165.350f, 57.789f, 0.0f};     // Galvangar
Position const AV_MINE_SOUTH_1 = {-860.159f, -12.780f, 70.817f, 0.0f};
Position const AV_MINE_SOUTH_2 = {-827.639f, -147.314f, 62.565f, 0.0f};
Position const AV_MINE_SOUTH_3 = {-920.228f, -134.594f, 61.478f, 0.0f};
Position const AV_MINE_NORTH_1 = {822.477f, -456.782f, 48.569f, 0.0f};
Position const AV_MINE_NORTH_2 = {966.362f, -446.570f, 56.641f, 0.0f};
Position const AV_MINE_NORTH_3 = {952.081f, -335.073f, 63.579f, 0.0f};

struct AvNodePositionData
{
    Position pos;
    float maxRadius;
};

std::unordered_map<uint8, AvNodePositionData> const AVNodeMovementTargets =
{
    {BG_AV_NODES_FIRSTAID_STATION, {Position(640.364f, -36.535f, 45.625f), 15.0f}},
    {BG_AV_NODES_STORMPIKE_GRAVE, {Position(665.598f, -292.976f, 30.291f), 15.0f}},
    {BG_AV_NODES_STONEHEART_GRAVE, {Position(76.108f, -399.602f, 45.730f), 15.0f}},
    {BG_AV_NODES_SNOWFALL_GRAVE, {Position(-201.298f, -119.661f, 78.291f), 15.0f}},
    {BG_AV_NODES_ICEBLOOD_GRAVE, {Position(-617.858f, -400.654f, 59.692f), 15.0f}},
    {BG_AV_NODES_FROSTWOLF_GRAVE, {Position(-1083.803f, -341.520f, 55.304f), 15.0f}},
    {BG_AV_NODES_FROSTWOLF_HUT, {Position(-1405.678f, -309.108f, 89.377f, 0.392f), 10.0f}},
    {BG_AV_NODES_DUNBALDAR_SOUTH, {Position(556.551f, -77.240f, 51.931f), 0.0f}},
    {BG_AV_NODES_DUNBALDAR_NORTH, {Position(670.664f, -142.031f, 63.666f), 0.0f}},
    {BG_AV_NODES_ICEWING_BUNKER, {Position(200.310f, -361.232f, 56.387f), 0.0f}},
    {BG_AV_NODES_STONEHEART_BUNKER, {Position(-156.302f, -440.032f, 40.403f), 0.0f}},
    {BG_AV_NODES_ICEBLOOD_TOWER, {Position(-569.702f, -265.362f, 75.009f), 0.0f}},
    {BG_AV_NODES_TOWER_POINT, {Position(-767.439f, -360.200f, 90.895f), 0.0f}},
    {BG_AV_NODES_FROSTWOLF_ETOWER, {Position(-1303.737f, -314.070f, 113.868f), 0.0f}},
    {BG_AV_NODES_FROSTWOLF_WTOWER, {Position(-1300.648f, -267.356f, 114.151f), 0.0f}},
};

uint32 const AV_BANNER_ENTRIES[] =
{
    BG_AV_OBJECTID_BANNER_H_B, BG_AV_OBJECTID_BANNER_H, BG_AV_OBJECTID_BANNER_A_B,
    BG_AV_OBJECTID_BANNER_A, BG_AV_OBJECTID_BANNER_CONT_A, BG_AV_OBJECTID_BANNER_CONT_A_B,
    BG_AV_OBJECTID_BANNER_CONT_H_B, BG_AV_OBJECTID_BANNER_CONT_H, BG_AV_OBJECTID_BANNER_SNOWFALL_N,
};

// Attack lists are ordered in the order the team should push them, as in the AC module.
std::vector<uint8> const AV_AttackObjectives_Horde = {
    BG_AV_NODES_STONEHEART_GRAVE,
    BG_AV_NODES_STONEHEART_BUNKER,
    BG_AV_NODES_ICEWING_BUNKER,
    BG_AV_NODES_STORMPIKE_GRAVE,
    BG_AV_NODES_DUNBALDAR_SOUTH,
    BG_AV_NODES_DUNBALDAR_NORTH,
    BG_AV_NODES_FIRSTAID_STATION,
};

std::vector<uint8> const AV_AttackObjectives_Alliance = {
    BG_AV_NODES_ICEBLOOD_GRAVE,
    BG_AV_NODES_ICEBLOOD_TOWER,
    BG_AV_NODES_TOWER_POINT,
    BG_AV_NODES_FROSTWOLF_GRAVE,
    BG_AV_NODES_FROSTWOLF_ETOWER,
    BG_AV_NODES_FROSTWOLF_WTOWER,
    BG_AV_NODES_FROSTWOLF_HUT,
};

std::vector<uint8> const AV_DefendObjectives_Horde = {
    BG_AV_NODES_FROSTWOLF_HUT,
    BG_AV_NODES_FROSTWOLF_WTOWER,
    BG_AV_NODES_FROSTWOLF_ETOWER,
    BG_AV_NODES_FROSTWOLF_GRAVE,
    BG_AV_NODES_TOWER_POINT,
    BG_AV_NODES_ICEBLOOD_TOWER,
    BG_AV_NODES_ICEBLOOD_GRAVE,
};

std::vector<uint8> const AV_DefendObjectives_Alliance = {
    BG_AV_NODES_FIRSTAID_STATION,
    BG_AV_NODES_DUNBALDAR_SOUTH,
    BG_AV_NODES_DUNBALDAR_NORTH,
    BG_AV_NODES_STORMPIKE_GRAVE,
    BG_AV_NODES_ICEWING_BUNKER,
    BG_AV_NODES_STONEHEART_BUNKER,
    BG_AV_NODES_STONEHEART_GRAVE,
};

BattleBotPath vPath_AV_AllianceSpawn_To_AllianceCrossroad1 = {
    {768.306f, -492.228f, 97.862f, nullptr}, {758.694f, -489.560f, 96.219f, nullptr},
    {718.949f, -473.185f, 75.285f, nullptr}, {701.759f, -457.199f, 64.398f, nullptr},
    {691.888f, -424.726f, 63.641f, nullptr}, {663.458f, -408.930f, 67.525f, nullptr},
    {650.696f, -400.027f, 67.948f, nullptr}, {621.638f, -383.551f, 67.511f, nullptr},
    {584.176f, -395.038f, 65.210f, nullptr}, {554.333f, -392.831f, 55.495f, nullptr},
    {518.020f, -415.663f, 43.470f, nullptr}, {444.974f, -429.032f, 27.276f, nullptr},
    {418.297f, -409.409f, 9.173f, nullptr},  {400.182f, -392.450f, -1.197f, nullptr}
};

BattleBotPath vPath_AV_AllianceFortress_To_AllianceCrossroad1 = {
    {654.750f, -32.779f, 48.611f, nullptr},  {639.731f, -46.509f, 44.072f, nullptr},
    {630.953f, -64.360f, 41.341f, nullptr},  {634.789f, -85.583f, 41.495f, nullptr},
    {628.271f, -100.943f, 40.328f, nullptr}, {621.330f, -129.900f, 33.687f, nullptr},
    {620.615f, -153.156f, 33.606f, nullptr}, {622.186f, -171.443f, 36.848f, nullptr},
    {624.456f, -188.047f, 38.569f, nullptr}, {629.185f, -222.637f, 38.362f, nullptr},
    {633.239f, -252.286f, 34.275f, nullptr}, {635.941f, -272.053f, 30.130f, nullptr},
    {632.884f, -294.946f, 30.267f, nullptr}, {625.348f, -322.407f, 30.133f, nullptr},
    {608.386f, -335.968f, 30.347f, nullptr}, {588.856f, -331.991f, 30.485f, nullptr},
    {560.140f, -327.872f, 17.396f, nullptr}, {530.523f, -324.481f, 1.718f, nullptr},
    {511.340f, -329.767f, -1.084f, nullptr}, {497.221f, -341.494f, -1.184f, nullptr},
    {465.281f, -365.577f, -1.243f, nullptr}, {437.839f, -376.473f, -1.243f, nullptr},
    {414.292f, -384.557f, -1.243f, nullptr}
};

BattleBotPath vPath_AV_AllianceCrossroad1_To_AllianceCrossroad2 = {
    {391.160f, -391.667f, -1.244f, nullptr}, {369.595f, -388.874f, -0.153f, nullptr},
    {334.986f, -384.282f, -0.726f, nullptr}, {308.373f, -383.026f, -0.336f, nullptr},
    {287.175f, -386.773f, 5.531f, nullptr},  {276.595f, -394.487f, 12.126f, nullptr},
    {264.248f, -405.109f, 23.509f, nullptr}, {253.142f, -412.069f, 31.665f, nullptr},
    {237.243f, -416.570f, 37.103f, nullptr}, {216.805f, -416.987f, 40.497f, nullptr},
    {195.369f, -407.750f, 42.876f, nullptr}, {179.619f, -402.642f, 42.793f, nullptr},
    {157.154f, -391.535f, 43.616f, nullptr}, {137.928f, -380.956f, 43.018f, nullptr},
    {117.990f, -380.243f, 43.571f, nullptr}
};

BattleBotPath vPath_AV_StoneheartGrave_To_AllianceCrossroad2 = {
    {73.141f, -481.863f, 48.479f, nullptr}, {72.974f, -461.923f, 48.498f, nullptr},
    {73.498f, -443.377f, 48.989f, nullptr}, {74.061f, -423.435f, 49.235f, nullptr},
    {83.086f, -403.871f, 47.412f, nullptr}, {102.003f, -388.023f, 45.095f, nullptr}
};

BattleBotPath vPath_AV_AllianceCrossroad2_To_StoneheartBunker = {
    {113.412f, -381.154f, 44.324f, nullptr},  {87.868f, -389.039f, 45.025f, nullptr},
    {62.170f, -388.790f, 45.012f, nullptr},   {30.645f, -390.873f, 45.644f, nullptr},
    {6.239f, -410.405f, 45.157f, nullptr},    {-11.185f, -423.994f, 45.222f, nullptr},
    {-19.595f, -437.877f, 46.383f, nullptr},  {-31.747f, -451.316f, 45.500f, nullptr},
    {-49.279f, -466.706f, 41.101f, nullptr},  {-78.427f, -459.899f, 27.648f, nullptr},
    {-103.623f, -467.766f, 24.806f, nullptr}, {-113.718f, -476.527f, 25.802f, nullptr},
    {-129.793f, -481.160f, 27.735f, nullptr}
};

BattleBotPath vPath_AV_AllianceCrossroad2_To_AllianceCaptain = {
    {117.948f, -363.836f, 43.485f, nullptr}, {110.096f, -342.635f, 41.331f, nullptr},
    {92.672f, -320.463f, 35.312f, nullptr},  {75.147f, -303.007f, 29.411f, nullptr},
    {59.694f, -293.137f, 24.670f, nullptr},  {41.342f, -293.374f, 17.193f, nullptr},
    {22.388f, -299.599f, 14.204f, nullptr}
};

BattleBotPath vPath_AV_AllianceCrossroads3_To_SnowfallGraveyard = {
    {-141.090f, -248.599f, 6.746f, nullptr},  {-147.551f, -233.354f, 9.675f, nullptr},
    {-153.353f, -219.665f, 17.267f, nullptr}, {-159.091f, -205.990f, 26.091f, nullptr},
    {-164.041f, -188.716f, 35.813f, nullptr}, {-170.634f, -166.838f, 51.540f, nullptr},
    {-183.338f, -154.159f, 64.252f, nullptr}, {-193.333f, -139.166f, 74.581f, nullptr},
    {-199.853f, -124.194f, 78.247f, nullptr}
};

BattleBotPath vPath_AV_AllianceCaptain_To_AllianceCrossroad3 = {
    {31.023f, -290.783f, 15.966f, nullptr},   {31.857f, -270.165f, 16.040f, nullptr},
    {26.531f, -242.488f, 14.158f, nullptr},   {3.448f, -241.318f, 11.900f, nullptr},
    {-24.158f, -233.744f, 9.802f, nullptr},   {-55.556f, -235.327f, 10.038f, nullptr},
    {-93.670f, -255.273f, 6.264f, nullptr},   {-117.164f, -263.636f, 6.363f, nullptr}
};

BattleBotPath vPath_AV_AllianceCaptain_To_HordeCrossroad3 = {
    {31.023f, -290.783f, 15.966f, nullptr}, {31.857f, -270.165f, 16.040f, nullptr},
    {26.531f, -242.488f, 14.158f, nullptr}, {3.448f, -241.318f, 11.900f, nullptr},
    {-24.158f, -233.744f, 9.802f, nullptr}, {-55.556f, -235.327f, 10.038f, nullptr},
    {-93.670f, -255.273f, 6.264f, nullptr}, {-117.164f, -263.636f, 6.363f, nullptr},
    {-154.433f, -272.428f, 8.016f, nullptr},  {-165.219f, -277.141f, 9.138f, nullptr},
    {-174.154f, -281.561f, 7.062f, nullptr},  {-189.765f, -290.755f, 6.668f, nullptr},
    {-213.121f, -303.227f, 6.668f, nullptr},  {-240.497f, -315.013f, 6.668f, nullptr},
    {-260.829f, -329.400f, 6.677f, nullptr},  {-280.652f, -344.530f, 6.668f, nullptr},
    {-305.708f, -363.655f, 6.668f, nullptr},  {-326.363f, -377.530f, 6.668f, nullptr},
    {-347.706f, -377.546f, 11.493f, nullptr}, {-361.965f, -373.012f, 13.904f, nullptr},
    {-379.646f, -367.389f, 16.907f, nullptr}, {-399.610f, -353.045f, 17.793f, nullptr},
    {-411.324f, -335.019f, 17.564f, nullptr}, {-421.800f, -316.128f, 17.843f, nullptr},
    {-435.855f, -293.863f, 19.553f, nullptr}, {-454.279f, -277.457f, 21.943f, nullptr},
    {-473.868f, -280.536f, 24.837f, nullptr}, {-492.305f, -289.846f, 29.787f, nullptr},
    {-504.724f, -313.745f, 31.938f, nullptr}, {-518.431f, -333.087f, 34.017f, nullptr}
};

BattleBotPath vPath_AV_StoneheartBunker_To_HordeCrossroad3 = {
    {-507.656f, -342.031f, 33.079f, nullptr}, {-490.580f, -348.193f, 29.170f, nullptr},
    {-458.194f, -343.101f, 31.685f, nullptr}, {-441.632f, -329.773f, 19.349f, nullptr},
    {-429.951f, -333.153f, 18.078f, nullptr}, {-415.858f, -341.834f, 17.865f, nullptr},
    {-406.698f, -361.322f, 17.764f, nullptr}, {-394.097f, -376.775f, 16.309f, nullptr},
    {-380.107f, -393.161f, 10.662f, nullptr}, {-359.474f, -405.379f, 10.437f, nullptr},
    {-343.166f, -415.036f, 10.177f, nullptr}, {-328.328f, -423.823f, 11.057f, nullptr},
    {-315.454f, -431.447f, 17.709f, nullptr}, {-296.180f, -449.228f, 22.316f, nullptr},
    {-272.700f, -459.303f, 28.764f, nullptr}, {-262.987f, -457.030f, 30.248f, nullptr},
    {-244.145f, -452.620f, 25.754f, nullptr}, {-221.311f, -448.195f, 25.166f, nullptr},
    {-201.762f, -457.441f, 27.413f, nullptr}, {-172.130f, -474.654f, 28.884f, nullptr},
    {-153.135f, -480.692f, 30.459f, nullptr}, {-137.077f, -478.766f, 28.798f, nullptr}
};

BattleBotPath vPath_AV_AllianceCrossroad1_To_AllianceMine = {
    {414.329f, -386.483f, -1.244f, nullptr}, {428.252f, -380.010f, -1.244f, nullptr},
    {446.203f, -372.263f, -1.244f, nullptr}, {468.352f, -360.936f, -1.244f, nullptr},
    {490.502f, -344.252f, -1.228f, nullptr}, {515.565f, -328.078f, -1.085f, nullptr},
    {531.431f, -323.435f, 1.906f, nullptr},  {548.612f, -324.795f, 10.162f, nullptr},
    {565.412f, -326.485f, 20.217f, nullptr}, {579.313f, -331.417f, 28.435f, nullptr},
    {593.026f, -336.281f, 30.215f, nullptr}, {614.580f, -331.387f, 30.236f, nullptr},
    {626.524f, -309.520f, 30.375f, nullptr}, {642.822f, -290.896f, 30.201f, nullptr},
    {661.428f, -285.810f, 29.862f, nullptr}, {670.488f, -281.637f, 27.951f, nullptr},
    {687.522f, -273.793f, 23.510f, nullptr}, {706.938f, -272.231f, 31.122f, nullptr},
    {725.715f, -281.845f, 40.529f, nullptr}, {733.208f, -296.224f, 47.418f, nullptr},
    {742.182f, -308.196f, 52.947f, nullptr}, {749.742f, -319.208f, 56.275f, nullptr},
    {760.992f, -335.660f, 60.279f, nullptr}, {783.734f, -342.468f, 61.410f, nullptr},
    {791.843f, -330.986f, 63.040f, nullptr}, {800.683f, -338.452f, 63.286f, nullptr},
    {812.383f, -337.218f, 64.698f, nullptr}, {826.326f, -331.789f, 64.492f, nullptr},
    {839.641f, -338.601f, 65.461f, nullptr}, {851.763f, -345.123f, 65.935f, nullptr},
    {871.511f, -345.464f, 64.947f, nullptr}, {882.320f, -340.819f, 66.864f, nullptr},
    {898.911f, -333.166f, 67.532f, nullptr}, {910.825f, -334.185f, 66.889f, nullptr},
    {922.109f, -336.746f, 66.120f, nullptr}, {929.915f, -353.314f, 65.902f, nullptr},
    {918.736f, -367.359f, 66.307f, nullptr}, {920.196f, -380.444f, 62.599f, nullptr},
    {920.625f, -400.310f, 59.454f, nullptr}, {920.521f, -410.085f, 57.002f, nullptr},
    {917.319f, -424.261f, 56.972f, nullptr}, {909.302f, -429.930f, 58.459f, nullptr},
    {893.164f, -430.083f, 55.782f, nullptr}, {873.846f, -425.108f, 51.387f, nullptr},
    {860.920f, -421.705f, 51.032f, nullptr}, {839.651f, -412.104f, 47.572f, nullptr},
    {831.515f, -410.477f, 47.778f, nullptr}
};

BattleBotPath vPath_AV_HordeSpawn_To_MainRoad = {
    {-1366.182f, -532.170f, 53.354f, nullptr}, {-1325.007f, -516.055f, 51.554f, nullptr},
    {-1273.492f, -514.574f, 50.360f, nullptr}, {-1232.875f, -515.097f, 51.085f, nullptr},
    {-1201.299f, -500.807f, 51.665f, nullptr}, {-1161.199f, -476.367f, 54.956f, nullptr},
    {-1135.679f, -469.551f, 56.934f, nullptr}, {-1113.439f, -458.271f, 52.196f, nullptr},
    {-1086.750f, -444.735f, 52.903f, nullptr}, {-1061.950f, -434.380f, 51.396f, nullptr},
    {-1031.777f, -424.596f, 51.262f, nullptr}, {-967.556f, -399.110f, 49.213f, nullptr}
};

BattleBotPath vPath_AV_SnowfallGraveyard_To_HordeCaptain = {
    {-213.992f, -103.451f, 79.389f, nullptr}, {-222.690f, -95.820f, 77.588f, nullptr},
    {-237.377f, -88.173f, 65.871f, nullptr},  {-253.605f, -85.059f, 56.342f, nullptr},
    {-272.886f, -94.676f, 42.306f, nullptr},  {-289.627f, -108.123f, 26.978f, nullptr},
    {-304.265f, -105.120f, 20.341f, nullptr}, {-316.857f, -92.162f, 22.999f, nullptr},
    {-332.066f, -75.537f, 27.062f, nullptr},  {-358.184f, -76.459f, 27.212f, nullptr},
    {-388.166f, -81.693f, 23.836f, nullptr},  {-407.733f, -90.216f, 23.385f, nullptr},
    {-420.646f, -122.109f, 23.955f, nullptr}, {-418.916f, -143.640f, 24.135f, nullptr},
    {-419.211f, -171.836f, 24.088f, nullptr}, {-425.798f, -195.843f, 26.290f, nullptr},
    {-445.352f, -195.483f, 35.300f, nullptr}, {-464.614f, -194.387f, 49.409f, nullptr},
    {-477.910f, -193.219f, 54.985f, nullptr}, {-488.230f, -187.985f, 56.729f, nullptr}
};

BattleBotPath vPath_AV_HordeCrossroad3_To_IcebloodTower = {
    {-533.792f, -341.435f, 35.860f, nullptr}, {-551.527f, -332.298f, 38.432f, nullptr},
    {-574.093f, -312.653f, 44.791f, nullptr}
};

BattleBotPath vPath_AV_IcebloodTower_To_HordeCaptain = {
    {-569.690f, -295.928f, 49.096f, nullptr}, {-559.809f, -282.641f, 52.074f, nullptr},
    {-546.890f, -261.488f, 53.194f, nullptr}, {-529.471f, -236.931f, 56.746f, nullptr},
    {-518.182f, -222.736f, 56.922f, nullptr}, {-500.372f, -205.938f, 57.364f, nullptr},
    {-494.455f, -190.473f, 57.190f, nullptr}
};

BattleBotPath vPath_AV_IcebloodTower_To_IcebloodGrave = {
    {-584.305f, -313.025f, 47.651f, nullptr}, {-600.831f, -327.032f, 51.026f, nullptr},
    {-613.276f, -343.187f, 54.958f, nullptr}, {-625.873f, -364.812f, 56.829f, nullptr},
    {-625.494f, -390.816f, 58.781f, nullptr}
};

BattleBotPath vPath_AV_IcebloodGrave_To_TowerBottom = {
    {-635.524f, -393.738f, 59.527f, nullptr}, {-659.484f, -386.214f, 63.131f, nullptr},
    {-679.221f, -374.851f, 65.710f, nullptr}, {-694.579f, -368.145f, 66.017f, nullptr},
    {-726.698f, -346.235f, 66.804f, nullptr}, {-743.446f, -345.899f, 66.566f, nullptr},
    {-754.564f, -344.804f, 67.422f, nullptr}
};

BattleBotPath vPath_AV_TowerBottom_To_HordeCrossroad1 = {
    {-764.722f, -339.262f, 67.669f, nullptr},  {-777.559f, -338.964f, 66.287f, nullptr},
    {-796.674f, -341.982f, 61.848f, nullptr},  {-812.721f, -346.317f, 53.286f, nullptr},
    {-826.586f, -350.765f, 50.140f, nullptr},  {-842.410f, -355.642f, 49.750f, nullptr},
    {-861.475f, -361.517f, 50.514f, nullptr},  {-878.634f, -366.805f, 49.987f, nullptr},
    {-897.097f, -374.362f, 48.931f, nullptr},  {-920.177f, -383.808f, 49.487f, nullptr},
    {-947.087f, -392.660f, 48.533f, nullptr},  {-977.268f, -395.606f, 49.426f, nullptr},
    {-993.685f, -394.251f, 50.180f, nullptr},  {-1016.760f, -390.774f, 50.955f, nullptr},
    {-1042.994f, -383.854f, 50.904f, nullptr}, {-1066.925f, -377.541f, 52.535f, nullptr},
    {-1103.309f, -365.939f, 51.502f, nullptr}, {-1127.469f, -354.968f, 51.502f, nullptr}
};

BattleBotPath vPath_AV_HordeCrossroad1_To_FrostwolfGrave = {
    {-1127.565f, -340.254f, 51.753f, nullptr}, {-1112.843f, -337.645f, 53.368f, nullptr},
    {-1089.873f, -334.993f, 54.580f, nullptr}
};

BattleBotPath vPath_AV_HordeCrossroad1_To_HordeFortress = {
    {-1140.070f, -349.834f, 51.090f, nullptr}, {-1161.807f, -352.447f, 51.782f, nullptr},
    {-1182.047f, -361.856f, 52.458f, nullptr}, {-1203.318f, -365.951f, 54.427f, nullptr},
    {-1228.105f, -367.462f, 58.155f, nullptr}, {-1243.013f, -357.409f, 59.866f, nullptr},
    {-1245.382f, -337.206f, 59.322f, nullptr}, {-1236.790f, -323.051f, 60.500f, nullptr},
    {-1227.642f, -311.981f, 63.269f, nullptr}, {-1217.120f, -299.546f, 69.058f, nullptr},
    {-1207.536f, -288.218f, 71.742f, nullptr}, {-1198.808f, -270.859f, 72.431f, nullptr},
    {-1203.695f, -255.038f, 72.498f, nullptr}, {-1220.292f, -252.715f, 73.243f, nullptr},
    {-1236.539f, -252.215f, 73.326f, nullptr}, {-1246.512f, -257.577f, 73.326f, nullptr},
    {-1257.051f, -272.847f, 73.018f, nullptr}, {-1265.600f, -284.769f, 77.939f, nullptr},
    {-1282.656f, -290.696f, 88.334f, nullptr}, {-1292.589f, -290.809f, 90.446f, nullptr},
    {-1307.385f, -290.950f, 90.681f, nullptr}, {-1318.955f, -291.061f, 90.451f, nullptr},
    {-1332.717f, -291.117f, 90.806f, nullptr}, {-1346.880f, -287.015f, 91.066f, nullptr}
};

BattleBotPath vPath_AV_FrostwolfGrave_To_HordeMine = {
    {-1075.070f, -332.081f, 55.758f, nullptr}, {-1055.926f, -326.469f, 57.026f, nullptr},
    {-1036.115f, -328.239f, 59.368f, nullptr}, {-1018.217f, -332.306f, 59.335f, nullptr},
    {-990.396f, -337.397f, 58.342f, nullptr},  {-963.987f, -335.529f, 60.945f, nullptr},
    {-954.477f, -321.258f, 63.429f, nullptr},  {-951.052f, -301.476f, 64.761f, nullptr},
    {-955.257f, -282.794f, 63.683f, nullptr},  {-960.355f, -261.040f, 64.498f, nullptr},
    {-967.410f, -230.933f, 67.408f, nullptr},  {-967.187f, -207.444f, 68.924f, nullptr},
};

std::vector<BattleBotPath*> const vPaths_AV = {
    &vPath_AV_AllianceSpawn_To_AllianceCrossroad1,
    &vPath_AV_AllianceFortress_To_AllianceCrossroad1,
    &vPath_AV_AllianceCrossroad1_To_AllianceCrossroad2,
    &vPath_AV_StoneheartGrave_To_AllianceCrossroad2,
    &vPath_AV_AllianceCrossroad2_To_StoneheartBunker,
    &vPath_AV_AllianceCrossroad2_To_AllianceCaptain,
    &vPath_AV_AllianceCaptain_To_HordeCrossroad3,
    &vPath_AV_AllianceCrossroads3_To_SnowfallGraveyard,
    &vPath_AV_StoneheartBunker_To_HordeCrossroad3,
    &vPath_AV_AllianceCrossroad1_To_AllianceMine,
    &vPath_AV_HordeSpawn_To_MainRoad,
    &vPath_AV_SnowfallGraveyard_To_HordeCaptain,
    &vPath_AV_HordeCrossroad3_To_IcebloodTower,
    &vPath_AV_IcebloodTower_To_HordeCaptain,
    &vPath_AV_IcebloodTower_To_IcebloodGrave,
    &vPath_AV_IcebloodGrave_To_TowerBottom,
    &vPath_AV_TowerBottom_To_HordeCrossroad1,
    &vPath_AV_HordeCrossroad1_To_FrostwolfGrave,
    &vPath_AV_HordeCrossroad1_To_HordeFortress,
    &vPath_AV_FrostwolfGrave_To_HordeMine,
};

std::vector<BattleBotPath*> const vPaths_AB = {
    &vPath_AB_AllianceBase_to_Stables,  &vPath_AB_AllianceBase_to_GoldMine, &vPath_AB_AllianceBase_to_LumberMill,
    &vPath_AB_Stables_to_Blacksmith,    &vPath_AB_HordeBase_to_Farm,        &vPath_AB_HordeBase_to_GoldMine,
    &vPath_AB_HordeBase_to_LumberMill,  &vPath_AB_Farm_to_Blacksmith,       &vPath_AB_Stables_to_GoldMine,
    &vPath_AB_Stables_to_LumberMill,    &vPath_AB_Farm_to_GoldMine,         &vPath_AB_Farm_to_LumberMill,
    &vPath_AB_Blacksmith_to_LumberMill, &vPath_AB_Blacksmith_to_GoldMine,   &vPath_AB_Farm_to_Stable,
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

bool BGTactics::IsArathiDefender() const
{
    Battleground* bg = bot->GetBattleground();
    if (!bg || bg->GetTypeID() != BATTLEGROUND_AB || bg->GetStatus() != STATUS_IN_PROGRESS)
        return false;

    TeamId const team = bot->GetTeamId();
    uint8 const role = uint8(botAI->GetAiObjectContext()->GetValue<uint32>("bg role")->Get());
    WSBotStrategy const strategy = static_cast<WSBotStrategy>(GetBotStrategyForTeam(bg, team));
    WSBotStrategy const enemyStrategy = static_cast<WSBotStrategy>(GetBotStrategyForTeam(bg, OtherTeam(team)));

    uint8 defenders = AB_DEFENDER_ROLES_BALANCED;
    if (strategy == WS_STRATEGY_OFFENSIVE)
        defenders = AB_DEFENDER_ROLES_OFFENSIVE;
    else if (strategy == WS_STRATEGY_DEFENSIVE)
        defenders = AB_DEFENDER_ROLES_DEFENSIVE;
    if (enemyStrategy == WS_STRATEGY_DEFENSIVE)
        defenders = 2;

    return role < defenders;
}

bool BGTactics::isUseful()
{
    Battleground* bg = bot->GetBattleground();
    if (!bg || bg->GetStatus() == STATUS_WAIT_LEAVE)
        return false;

    if (bg->GetTypeID() == BATTLEGROUND_WS)
        return true;
    if (bg->GetTypeID() != BATTLEGROUND_AB && bg->GetTypeID() != BATTLEGROUND_AV)
        return false;

    std::string const name = getName();
    if (name == "attack fc" || name == "protect fc" || name == "bg wsg route" || name == "bg wsg approach" ||
        name == "bg wsg corridor" || name == "bg wsg direct")
        return false;

    // AB: attackers push through combat like the WSG committed attackers; defenders fight where they stand.
    if (bg->GetTypeID() == BATTLEGROUND_AB && name == "move to objective" && bot->IsInCombat() &&
        IsArathiDefender())
        return false;

    return true;
}

bool BGTactics::Execute(Event /*event*/)
{
    Battleground* bg = bot->GetBattleground();
    if (!bg || (bg->GetTypeID() != BATTLEGROUND_WS && bg->GetTypeID() != BATTLEGROUND_AB &&
                bg->GetTypeID() != BATTLEGROUND_AV))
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
        if (bg->GetTypeID() == BATTLEGROUND_WS &&
            (bot->HasAura(BG_WS_SPELL_WARSONG_FLAG) || bot->HasAura(BG_WS_SPELL_SILVERWING_FLAG)))
            return false;
        resetObjective();
        return true;
    }

    if (name == "select objective")
        return selectObjective(true);

    if (name == "attack fc")
        return bg->GetTypeID() == BATTLEGROUND_WS ? attackFC() : false;

    if (name == "move to objective" || name == "bg wsg route" || name == "bg wsg approach" ||
        name == "bg wsg corridor" || name == "bg wsg direct")
    {
        if (bg->GetTypeID() == BATTLEGROUND_AB)
        {
            if (bg->GetStatus() != STATUS_IN_PROGRESS)
                return false;
            if (atFlag())
                return true;
            if (bot->IsInCombat() && IsArathiDefender())
                return false;
            return moveToArathiObjective();
        }

        if (bg->GetTypeID() == BATTLEGROUND_AV)
        {
            if (bg->GetStatus() != STATUS_IN_PROGRESS)
                return false;

            Position const& caveSpawn =
                bot->GetTeamId() == TEAM_HORDE ? AV_CAVE_SPAWN_HORDE : AV_CAVE_SPAWN_ALLIANCE;
            if (bot->GetDistance(caveSpawn) < 16.0f)
                return moveToStart(true);

            if (atFlag())
                return true;
            if (useBuff())
                return true;
            if (bot->IsInCombat() && !PlayerHasFlag::IsCapturingFlag(bot))
                return false;
            return moveToAlteracObjective();
        }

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
    {
        if (bg->GetTypeID() == BATTLEGROUND_AB || bg->GetTypeID() == BATTLEGROUND_AV)
            return selectObjective(true);
        return RefreshWsgObjective();
    }

    if (name == "check flag")
        return atFlag();

    if (name == "use buff")
        return useBuff();

    return false;
}

bool BGTactics::moveToStart(bool force)
{
    Battleground* bg = bot->GetBattleground();
    if (!bg || (!force && bg->GetStatus() != STATUS_WAIT_JOIN))
        return false;

    if (bg->GetTypeID() == BATTLEGROUND_AB)
    {
        Position const& pos = bot->GetTeamId() == TEAM_HORDE ? AB_WAITING_POS_HORDE : AB_WAITING_POS_ALLIANCE;
        return MoveTo(bg->GetMapId(), pos.GetPositionX() + frand(-7.0f, 7.0f),
                      pos.GetPositionY() + frand(-2.0f, 2.0f), pos.GetPositionZ());
    }

    if (bg->GetTypeID() == BATTLEGROUND_AV)
    {
        Position const& pos = bot->GetTeamId() == TEAM_HORDE ? AV_WAITING_POS_HORDE : AV_WAITING_POS_ALLIANCE;
        return MoveTo(bg->GetMapId(), pos.GetPositionX() + frand(-5.0f, 5.0f),
                      pos.GetPositionY() + frand(-3.0f, 3.0f), pos.GetPositionZ());
    }

    float x, y, z;
    BasePosition(bot->GetTeamId(), x, y, z);
    x += frand(-10.0f, 10.0f);
    y += frand(-10.0f, 10.0f);
    return MoveTo(bg->GetMapId(), x, y, z);
}

bool BGTactics::RefreshWsgObjective()
{
    Battleground* bg = bot->GetBattleground();
    if (bg && (bg->GetTypeID() == BATTLEGROUND_AB || bg->GetTypeID() == BATTLEGROUND_AV))
        return selectObjective(true);

    botAI->GetAiObjectContext()->GetValue<WsgTeamAssignment>("wsg team assignment")->Reset();
    return selectObjective(true);
}

bool BGTactics::selectObjective(bool reset)
{
    Battleground* bg = bot->GetBattleground();
    if (!bg || bg->GetStatus() != STATUS_IN_PROGRESS)
        return false;
    if (bg->GetTypeID() == BATTLEGROUND_AB)
        return selectArathiObjective(reset);
    if (bg->GetTypeID() == BATTLEGROUND_AV)
        return selectAlteracObjective(reset);
    if (bg->GetTypeID() != BATTLEGROUND_WS)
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

bool BGTactics::selectArathiObjective(bool reset)
{
    Battleground* bg = bot->GetBattleground();
    if (!bg || bg->GetTypeID() != BATTLEGROUND_AB || bg->GetStatus() != STATUS_IN_PROGRESS)
        return false;

    TeamId const team = bot->GetTeamId();
    bool const defender = IsArathiDefender();
    uint32 const role = botAI->GetAiObjectContext()->GetValue<uint32>("bg role")->Get();

    struct Candidate
    {
        uint8 node;
        float dist;
    };
    std::vector<Candidate> preferred;
    std::vector<Candidate> fallback;

    auto addCandidate = [&](uint8 node, std::vector<Candidate>& list)
    {
        AbNodePosition const& pos = AB_NODE_POSITIONS[node];
        list.push_back({ node, bot->GetExactDist2d(pos.X, pos.Y) });
    };

    for (uint8 node = 0; node < 5; ++node)
    {
        uint8 const state = bg->GetArathiNodeStateForAI(node);
        bool const neutral = state == BG_AB_NODE_STATE_NEUTRAL;
        bool const ownOccupied =
            state == (team == TEAM_ALLIANCE ? BG_AB_NODE_STATE_ALLY_OCCUPIED : BG_AB_NODE_STATE_HORDE_OCCUPIED);
        bool const enemyOccupied =
            state == (team == TEAM_ALLIANCE ? BG_AB_NODE_STATE_HORDE_OCCUPIED : BG_AB_NODE_STATE_ALLY_OCCUPIED);
        bool const enemyContested =
            state == (team == TEAM_ALLIANCE ? BG_AB_NODE_STATE_HORDE_CONTESTED : BG_AB_NODE_STATE_ALLY_CONTESTED);
        bool const capturable = neutral || enemyOccupied || enemyContested;
        bool const defendable = ownOccupied || enemyContested;

        if (defender)
        {
            if (defendable)
                addCandidate(node, preferred);
            else if (capturable)
                addCandidate(node, fallback);
        }
        else if (capturable)
            addCandidate(node, preferred);
    }

    if (preferred.empty())
        preferred = fallback;

    if (preferred.empty())
    {
        // Everything we own or are already claiming: hold the nearest owned node.
        for (uint8 node = 0; node < 5; ++node)
        {
            uint8 const state = bg->GetArathiNodeStateForAI(node);
            bool const ownOccupied =
                state == (team == TEAM_ALLIANCE ? BG_AB_NODE_STATE_ALLY_OCCUPIED : BG_AB_NODE_STATE_HORDE_OCCUPIED);
            bool const ownContested =
                state == (team == TEAM_ALLIANCE ? BG_AB_NODE_STATE_ALLY_CONTESTED : BG_AB_NODE_STATE_HORDE_CONTESTED);
            if (ownOccupied || ownContested)
                addCandidate(node, preferred);
        }
    }

    if (preferred.empty())
    {
        Position const& camp = team == TEAM_ALLIANCE ? AB_GY_CAMPING_HORDE : AB_GY_CAMPING_ALLIANCE;
        Position point = bot->GetRandomPoint(camp, 10.0f);
        _target.set = true;
        _target.x = point.GetPositionX();
        _target.y = point.GetPositionY();
        _target.z = point.GetPositionZ();
        _abTargetNode = -1;
        _abTargetNodeState = BG_AB_NODE_STATE_NEUTRAL;
        _abInstanceId = bg->GetInstanceID();
        ClearAbPath();
        return true;
    }

    std::sort(preferred.begin(), preferred.end(),
              [](Candidate const& left, Candidate const& right) { return left.dist < right.dist; });

    uint32 choice = 0;
    if (!defender && preferred.size() > 1)
        choice = role % uint32(std::min<size_t>(3, preferred.size()));

    Candidate const& chosen = preferred[choice];
    AbNodePosition const& pos = AB_NODE_POSITIONS[chosen.node];
    float const offX = float(int(role % 3) - 1) * 2.0f;
    float const offY = float(int((role / 3) % 3) - 1) * 2.0f;

    bool const targetChanged = !_target.set || _abInstanceId != bg->GetInstanceID() || _abTargetNode != chosen.node;
    _target.set = true;
    _target.x = pos.X + offX;
    _target.y = pos.Y + offY;
    _target.z = pos.Z;
    _abTargetNode = chosen.node;
    _abTargetNodeState = bg->GetArathiNodeStateForAI(chosen.node);
    _abInstanceId = bg->GetInstanceID();
    if (reset || targetChanged)
        ClearAbPath();

    return true;
}

bool BGTactics::moveToArathiObjective()
{
    Battleground* bg = bot->GetBattleground();
    if (!bg || bg->GetTypeID() != BATTLEGROUND_AB || bg->GetStatus() != STATUS_IN_PROGRESS)
        return false;

    bool needSelect = !_target.set || _abInstanceId != bg->GetInstanceID();
    if (!needSelect && _abTargetNode >= 0)
    {
        uint8 const state = bg->GetArathiNodeStateForAI(uint8(_abTargetNode));
        if (state != _abTargetNodeState)
            needSelect = true;
    }

    if (needSelect && !selectArathiObjective(true))
        return false;
    if (!_target.set)
        return false;

    constexpr float tolerance = 4.0f;
    if (bot->GetExactDist2d(_target.x, _target.y) < tolerance)
    {
        ClearAbPath();
        return false;
    }

    if (!_abPath)
        SelectAbPath();

    if (_abPath)
    {
        if (MoveToAbWaypoint())
            return true;
        // Still following the path (already moving): report no new move so lower-priority combat
        // actions can run this tick, exactly like the WSG waypoint follower does.
        if (_abPath)
            return false;
    }

    return MoveTo(bot->GetMapId(), _target.x, _target.y, _target.z);
}

bool BGTactics::SelectAbPath()
{
    Battleground* bg = bot->GetBattleground();
    if (!bg || bg->GetTypeID() != BATTLEGROUND_AB || !_target.set)
        return false;

    Position const goal(_target.x, _target.y, _target.z, 0.0f);
    float chosenPathScore = FLT_MAX;
    BattleBotPath* chosenPath = nullptr;
    uint32 chosenPathPoint = 0;
    bool chosenPathReverse = false;

    for (BattleBotPath* path : vPaths_AB)
    {
        if (!path || path->size() < 2)
            continue;

        BattleBotWaypoint const& startPoint = path->front();
        BattleBotWaypoint const& endPoint = path->back();
        float const startDist = goal.GetExactDist(startPoint.x, startPoint.y, startPoint.z);
        float const endDist = goal.GetExactDist(endPoint.x, endPoint.y, endPoint.z);
        bool const reverse = startDist < endDist;

        int closestIndex = -1;
        float closestDist = FLT_MAX;
        for (uint32 i = 0; i < path->size(); ++i)
        {
            float const distance = bot->GetDistance(path->at(i).x, path->at(i).y, path->at(i).z);
            if (distance < closestDist)
            {
                closestDist = distance;
                closestIndex = int(i);
            }
        }

        constexpr float abResumeRadius = 90.0f;
        if (closestIndex < 0 || closestDist > abResumeRadius)
            continue;

        uint32 const exitIndex = reverse ? 0 : uint32(path->size() - 1);
        if (uint32(closestIndex) == exitIndex)
            continue;

        uint32 const entryPoint = reverse ? uint32(closestIndex) - 1 : uint32(closestIndex) + 1;
        if (entryPoint >= path->size())
            continue;

        float const distToDestination = reverse ? startDist : endDist;
        float const pathScore = (closestDist < 2.0f ? 0.0f : (closestDist - 2.0f) * 4.0f) + distToDestination;
        if (pathScore < chosenPathScore)
        {
            chosenPathScore = pathScore;
            chosenPath = path;
            chosenPathPoint = uint32(closestIndex);
            chosenPathReverse = reverse;
        }
    }

    if (!chosenPath)
        return false;

    _abPath = chosenPath;
    _abReverse = chosenPathReverse;
    _abNextPoint = chosenPathReverse ? chosenPathPoint - 1 : chosenPathPoint + 1;
    _abGoalX = _target.x;
    _abGoalY = _target.y;
    _abPathMs = getMSTime();
    BattleBotWaypoint const& next = _abPath->at(_abNextPoint);
    _abPathDistance = bot->GetDistance(next.x, next.y, next.z);
    return true;
}

bool BGTactics::MoveToAbWaypoint()
{
    if (!_abPath || _abNextPoint >= _abPath->size())
    {
        ClearAbPath();
        return false;
    }

    BattleBotWaypoint const& next = _abPath->at(_abNextPoint);
    constexpr float waypointRadius = 8.0f;
    float const distance = bot->GetDistance(next.x, next.y, next.z);
    bool const moving = bot->isMoving();

    if (distance <= waypointRadius)
    {
        bool const atEnd = _abReverse ? _abNextPoint == 0 : _abNextPoint + 1 == _abPath->size();
        if (atEnd)
        {
            ClearAbPath();
            return false;
        }
        _abNextPoint = _abReverse ? _abNextPoint - 1 : _abNextPoint + 1;
        _abPathMs = getMSTime();
        BattleBotWaypoint const& following = _abPath->at(_abNextPoint);
        _abPathDistance = bot->GetDistance(following.x, following.y, following.z);
        return MoveTo(bot->GetMapId(), following.x, following.y, following.z);
    }

    uint32 const now = getMSTime();
    if (!_abPathMs)
        _abPathMs = now;
    constexpr uint32 stalledAfterMs = 12000;
    if (now - _abPathMs >= stalledAfterMs)
    {
        if (_abPathDistance - distance < 3.0f)
        {
            ClearAbPath();
            return false;
        }
        _abPathMs = now;
        _abPathDistance = distance;
    }

    if (moving && distance > waypointRadius)
        return false;

    return MoveTo(bot->GetMapId(), next.x, next.y, next.z);
}

void BGTactics::ClearAbPath()
{
    _abPath = nullptr;
    _abNextPoint = 0;
    _abReverse = false;
    _abPathMs = 0;
    _abPathDistance = 0.0f;
}

bool BGTactics::selectAlteracObjective(bool reset)
{
    Battleground* bg = bot->GetBattleground();
    if (!bg || bg->GetTypeID() != BATTLEGROUND_AV || bg->GetStatus() != STATUS_IN_PROGRESS)
        return false;

    PositionMap& posMap = context->GetValue<PositionMap&>("position")->Get();
    PositionInfo pos = posMap["bg objective"];
    if (pos.isSet() && !reset)
        return false;

    TeamId const team = bot->GetTeamId();
    TeamId const enemyTeam = OtherTeam(team);
    uint32 const role = context->GetValue<uint32>("bg role")->Get();

    auto nodeState = [&](uint8 node) { return bg->GetAlteracValleyNodeStateForAI(node); };
    auto nodeOwner = [&](uint8 node) { return bg->GetAlteracValleyNodeOwnerForAI(node); };
    auto nodeTotalOwner = [&](uint8 node) { return bg->GetAlteracValleyNodeTotalOwnerForAI(node); };
    auto nodePosition = [&](uint8 node) -> Position
    {
        auto itr = AVNodeMovementTargets.find(node);
        return itr != AVNodeMovementTargets.end() ? itr->second.pos : Position();
    };
    auto nodeSpread = [&](uint8 node) -> float
    {
        auto itr = AVNodeMovementTargets.find(node);
        // Keep the random approach point close enough that atFlag can still reach the banner.
        return itr != AVNodeMovementTargets.end() ? std::min(itr->second.maxRadius, 8.0f) : 0.0f;
    };

    // Same value for this bot all game, so re-selecting keeps the objective until the battle state changes.
    auto stableHash = [&](uint32 guidCounter, uint32 salt) -> uint32
    {
        uint32 h = (guidCounter ^ (bg->GetInstanceID() << 16)) * 2654435761u + salt * 40503u;
        h ^= h >> 15;
        h *= 2246822519u;
        h ^= h >> 13;
        return h;
    };
    uint32 const botCounter = uint32(bot->GetGUID().GetCounter());
    auto stableRoll = [&](uint32 salt, uint32 range) -> uint32
    {
        return range ? stableHash(botCounter, salt) % range : 0;
    };
    auto stablePick = [&](std::vector<uint8> const& nodes, uint32 salt) -> uint8
    {
        uint8 best = nodes.front();
        uint32 bestScore = 0;
        bool first = true;
        for (uint8 node : nodes)
        {
            uint32 const score = stableHash(uint32(node), stableHash(botCounter, salt));
            if (first || score > bestScore)
            {
                first = false;
                best = node;
                bestScore = score;
            }
        }
        return best;
    };
    auto getPlayersInArea = [&](TeamId teamId, Position const& point, float range) -> uint32
    {
        uint32 count = 0;
        for (auto const& [guid, bgPlayer] : bg->GetPlayers())
        {
            Player* player = ObjectAccessor::GetPlayer(bg->GetBgMap(), guid);
            if (!player || !player->IsAlive() || player->GetTeamId() != teamId)
                continue;
            if (player->GetExactDist2d(point.GetPositionX(), point.GetPositionY()) < range)
                ++count;
        }
        return count;
    };

    auto setObjective = [&](Position const& target, float spread, int32 nodeId) -> bool
    {
        Position finalPos = spread > 0.0f ? bot->GetRandomPoint(target, spread) : target;
        bool const changed = !_target.set || _avInstanceId != bg->GetInstanceID() || _avTargetNode != nodeId ||
                             std::fabs(_target.x - finalPos.GetPositionX()) > 15.0f ||
                             std::fabs(_target.y - finalPos.GetPositionY()) > 15.0f;
        _target.set = true;
        _target.x = finalPos.GetPositionX();
        _target.y = finalPos.GetPositionY();
        _target.z = finalPos.GetPositionZ();
        _avTargetNode = nodeId;
        _avInstanceId = bg->GetInstanceID();
        if (changed)
            ClearAvPath();
        pos.Reset();
        pos.Set(_target.x, _target.y, _target.z, bot->GetMapId());
        posMap["bg objective"] = pos;
        return true;
    };

    AVBotStrategy const strategy = static_cast<AVBotStrategy>(GetBotStrategyForTeam(bg, team));
    AVBotStrategy const enemyStrategy = static_cast<AVBotStrategy>(GetBotStrategyForTeam(bg, enemyTeam));

    uint8 defendersProhab = AV_DEFENDER_ROLES_BALANCED;
    bool enableSnowfall = true;
    switch (strategy)
    {
        case AV_STRATEGY_OFFENSIVE:
            defendersProhab = AV_DEFENDER_ROLES_OFFENSIVE;
            break;
        case AV_STRATEGY_DEFENSIVE:
            defendersProhab = AV_DEFENDER_ROLES_DEFENSIVE;
            enableSnowfall = false;
            break;
        case AV_STRATEGY_BALANCED:
        default:
            defendersProhab = AV_DEFENDER_ROLES_BALANCED;
            break;
    }
    if (enemyStrategy == AV_STRATEGY_DEFENSIVE)
        defendersProhab = 0;

    bool isDefender = role < defendersProhab;
    bool const isAdvanced = !isDefender && role > 8;

    std::vector<uint8> const& attackObjectives =
        team == TEAM_HORDE ? AV_AttackObjectives_Horde : AV_AttackObjectives_Alliance;
    std::vector<uint8> const& defendObjectives =
        team == TEAM_HORDE ? AV_DefendObjectives_Horde : AV_DefendObjectives_Alliance;

    uint32 destroyedNodes = 0;
    for (uint8 nodeId : defendObjectives)
        if (nodeState(nodeId) == 2)
            ++destroyedNodes;

    float const botX = bot->GetPositionX();
    if (isDefender)
    {
        if ((team == TEAM_HORDE && botX >= -62.0f) || (team == TEAM_ALLIANCE && botX <= -462.0f))
            isDefender = false;
    }

    if (isDefender && destroyedNodes > 0)
    {
        uint32 const switchChance = 20 + destroyedNodes * 15;
        if (stableRoll(1, 100) < switchChance)
            isDefender = false;
    }

    Position const& enemyBossPos = team == TEAM_HORDE ? AV_ALLIANCE_BOSS_POS : AV_HORDE_BOSS_POS;
    Position const& ownBossPos = team == TEAM_HORDE ? AV_HORDE_BOSS_POS : AV_ALLIANCE_BOSS_POS;

    uint32 towersDown = 0;
    bool attackNodesLeft = false;
    for (uint8 nodeId : attackObjectives)
    {
        uint8 const state = nodeState(nodeId);
        if (state == 2)
            ++towersDown;
        else if (nodeTotalOwner(nodeId) != team)
            attackNodesLeft = true;
    }

    bool const pushPhase = towersDown >= 2 || !attackNodesLeft || strategy == AV_STRATEGY_OFFENSIVE;

    // Once the team pushes the enemy boss, only a home guard stays unless the base is under attack.
    if (isDefender && pushPhase && role >= 2)
    {
        bool underThreat = false;
        for (uint8 nodeId : defendObjectives)
        {
            if (nodeState(nodeId) == 1 && nodeOwner(nodeId) != team)
                underThreat = true;
        }
        if (!underThreat)
            underThreat = getPlayersInArea(enemyTeam, ownBossPos, 150.0f) > 0;
        if (!underThreat)
            isDefender = false;
    }

    // Engage the enemy boss only once about half the team has gathered for it.
    uint32 const bossGatherCount =
        std::clamp<uint32>(bg->GetPlayersCountByTeam(team == TEAM_ALLIANCE ? ALLIANCE : HORDE) / 2, 5, 20);

    // --- Mine Capture ---
    // The two bots of the team with the lowest roll take our side's mine, and go back whenever it is lost.
    uint8 const mineType = uint8(team == TEAM_HORDE ? AV_SOUTH_MINE : AV_NORTH_MINE);
    if (bg->GetAlteracValleyMineOwnerForAI(mineType) != team)
    {
        uint32 const ownHash = stableHash(botCounter, 8);
        uint32 lowerBots = 0;
        for (auto const& [guid, bgPlayer] : bg->GetPlayers())
        {
            Player* player = ObjectAccessor::GetPlayer(bg->GetBgMap(), guid);
            if (!player || player == bot || player->GetTeamId() != team || !GET_PLAYERBOT_AI(player))
                continue;

            uint32 const hash = stableHash(uint32(guid.GetCounter()), 8);
            if (hash < ownHash || (hash == ownHash && guid.GetCounter() < bot->GetGUID().GetCounter()))
                ++lowerBots;
        }

        if (lowerBots < 2)
        {
            Position const* minePositions[] = {
                team == TEAM_HORDE ? &AV_MINE_SOUTH_1 : &AV_MINE_NORTH_1,
                team == TEAM_HORDE ? &AV_MINE_SOUTH_2 : &AV_MINE_NORTH_2,
                team == TEAM_HORDE ? &AV_MINE_SOUTH_3 : &AV_MINE_NORTH_3
            };
            return setObjective(*minePositions[stableRoll(9, 3)], 0.0f, -1);
        }
    }

    bool objectiveSet = false;

    // --- Nearby Enemy ---
    if (urand(0, 99) < 8)
    {
        if (Unit* enemy = AI_VALUE(Unit*, "enemy player target"))
        {
            if (bot->GetDistance(enemy) < 500.0f)
            {
                Position enemyPos(enemy->GetPositionX(), enemy->GetPositionY(), enemy->GetPositionZ());
                objectiveSet = setObjective(enemyPos, 0.0f, -1);
            }
        }
    }

    // --- Snowfall ---
    bool const hasSnowfallRole =
        enableSnowfall && ((team == TEAM_ALLIANCE && role < 6) || (team == TEAM_HORDE && role < 5));
    if (!objectiveSet && hasSnowfallRole && nodeOwner(BG_AV_NODES_SNOWFALL_GRAVE) == TEAM_NEUTRAL)
        objectiveSet = setObjective(nodePosition(BG_AV_NODES_SNOWFALL_GRAVE),
                                    nodeSpread(BG_AV_NODES_SNOWFALL_GRAVE), BG_AV_NODES_SNOWFALL_GRAVE);

    // --- Defender Logic ---
    if (!objectiveSet && isDefender)
    {
        std::vector<uint8> contestedObjectives;
        std::vector<uint8> availableObjectives;
        for (uint8 nodeId : defendObjectives)
        {
            uint8 const state = nodeState(nodeId);
            if (state == 2)
                continue;
            if (state == 1)
                contestedObjectives.push_back(nodeId);
            else
                availableObjectives.push_back(nodeId);
        }

        uint8 chosen = 0;
        if (!contestedObjectives.empty())
        {
            chosen = stablePick(contestedObjectives, 2);
            objectiveSet = setObjective(nodePosition(chosen), nodeSpread(chosen), chosen);
        }
        else if (!availableObjectives.empty())
        {
            chosen = stablePick(availableObjectives, 3);
            objectiveSet = setObjective(nodePosition(chosen), nodeSpread(chosen), chosen);
        }
    }

    // --- Retake ---
    if (!objectiveSet)
    {
        int32 retakeNode = -1;
        float retakeDist = FLT_MAX;
        for (uint8 nodeId : defendObjectives)
        {
            uint8 const state = nodeState(nodeId);
            if (state == 2 || (nodeOwner(nodeId) != enemyTeam && state != 1))
                continue;
            Position const p = nodePosition(nodeId);
            float const dist = bot->GetDistance(p.GetPositionX(), p.GetPositionY(), p.GetPositionZ());
            if (retakeNode < 0 || dist < retakeDist)
            {
                retakeNode = nodeId;
                retakeDist = dist;
            }
        }
        if (retakeNode >= 0 && (retakeDist < 250.0f || stableRoll(10, 100) < 25))
        {
            uint8 const nodeId = uint8(retakeNode);
            objectiveSet = setObjective(nodePosition(nodeId), nodeSpread(nodeId), nodeId);
        }
    }

    // --- Captain ---
    if (!objectiveSet && !isDefender && bg->IsAlteracValleyCaptainAliveForAI(enemyTeam))
    {
        Position const& captainPos = enemyTeam == TEAM_HORDE ? AV_HORDE_CAPTAIN_POS : AV_ALLIANCE_CAPTAIN_POS;
        if (stableRoll(4, 100) < 33 ||
            bot->GetDistance(captainPos.GetPositionX(), captainPos.GetPositionY(), captainPos.GetPositionZ()) < 150.0f)
            objectiveSet = setObjective(captainPos, 0.0f, -1);
    }

    // --- Enemy Boss ---
    uint8 const lastGY = team == TEAM_HORDE ? BG_AV_NODES_FIRSTAID_STATION : BG_AV_NODES_FROSTWOLF_HUT;
    bool const ownsFinalGY = nodeOwner(lastGY) == team;
    bool const bossGroupReady =
        ownsFinalGY || getPlayersInArea(team, enemyBossPos, 200.0f) >= bossGatherCount;
    if (!objectiveSet && pushPhase && bossGroupReady)
        objectiveSet = setObjective(enemyBossPos, 0.0f, -1);

    // --- Attacker Logic ---
    if (!objectiveSet)
    {
        std::vector<uint8> candidates;
        std::vector<uint8> assaultedByTeam;

        // Nodes we are assaulting still fill the window, so it doesn't slide forward and back as they flip.
        size_t const windowSize = isAdvanced ? 1
                                              : strategy == AV_STRATEGY_OFFENSIVE ? 3
                                              : strategy == AV_STRATEGY_DEFENSIVE ? 1
                                                                                  : 2;
        for (uint8 nodeId : attackObjectives)
        {
            uint8 const state = nodeState(nodeId);
            if (state == 2 || nodeTotalOwner(nodeId) == team)
                continue;

            if (state == 1 && nodeOwner(nodeId) == team)
                assaultedByTeam.push_back(nodeId);
            else
                candidates.push_back(nodeId);

            if (!candidates.empty() && candidates.size() + assaultedByTeam.size() >= windowSize)
                break;
        }

        if (!assaultedByTeam.empty() && stableRoll(5, 100) < 25)
        {
            uint8 const nodeId = stablePick(assaultedByTeam, 6);
            objectiveSet = setObjective(nodePosition(nodeId), nodeSpread(nodeId), nodeId);
        }
        else if (!candidates.empty())
        {
            uint8 const nodeId = stablePick(candidates, 7);
            objectiveSet = setObjective(nodePosition(nodeId), nodeSpread(nodeId), nodeId);
        }
        else
        {
            Position const& waitPos = team == TEAM_HORDE ? AV_BOSS_WAIT_H : AV_BOSS_WAIT_A;
            objectiveSet = setObjective(waitPos, 5.0f, -1);
            if (!bossGroupReady)
                return objectiveSet;
            objectiveSet = setObjective(enemyBossPos, 0.0f, -1);
        }
    }

    return objectiveSet;
}

bool BGTactics::moveToAlteracObjective()
{
    Battleground* bg = bot->GetBattleground();
    if (!bg || bg->GetTypeID() != BATTLEGROUND_AV || bg->GetStatus() != STATUS_IN_PROGRESS)
        return false;

    if (!_target.set || _avInstanceId != bg->GetInstanceID())
    {
        if (!selectAlteracObjective(true))
            return false;
    }
    if (!_target.set)
        return false;

    constexpr float tolerance = 4.0f;
    if (bot->GetExactDist2d(_target.x, _target.y) < tolerance)
    {
        ClearAvPath();
        return false;
    }

    if (!_avPath)
        SelectAvPath();

    if (_avPath)
    {
        if (MoveToAvWaypoint())
            return true;
        if (_avPath)
            return false;
    }

    return MoveTo(bot->GetMapId(), _target.x, _target.y, _target.z);
}

bool BGTactics::SelectAvPath()
{
    Battleground* bg = bot->GetBattleground();
    if (!bg || bg->GetTypeID() != BATTLEGROUND_AV || !_target.set)
        return false;

    Position const goal(_target.x, _target.y, _target.z, 0.0f);
    float chosenPathScore = FLT_MAX;
    BattleBotPath* chosenPath = nullptr;
    uint32 chosenPathPoint = 0;
    bool chosenPathReverse = false;

    for (BattleBotPath* path : vPaths_AV)
    {
        if (!path || path->size() < 2)
            continue;

        BattleBotWaypoint const& startPoint = path->front();
        BattleBotWaypoint const& endPoint = path->back();
        float const startDist = goal.GetExactDist(startPoint.x, startPoint.y, startPoint.z);
        float const endDist = goal.GetExactDist(endPoint.x, endPoint.y, endPoint.z);
        bool const reverse = startDist < endDist;

        int closestIndex = -1;
        float closestDist = FLT_MAX;
        for (uint32 i = 0; i < path->size(); ++i)
        {
            float const distance = bot->GetDistance(path->at(i).x, path->at(i).y, path->at(i).z);
            if (distance < closestDist)
            {
                closestDist = distance;
                closestIndex = int(i);
            }
        }

        constexpr float avResumeRadius = 80.0f;
        if (closestIndex < 0 || closestDist > avResumeRadius)
            continue;

        uint32 const exitIndex = reverse ? 0 : uint32(path->size() - 1);
        if (uint32(closestIndex) == exitIndex)
            continue;

        uint32 const entryPoint = reverse ? uint32(closestIndex) - 1 : uint32(closestIndex) + 1;
        if (entryPoint >= path->size())
            continue;

        float const distToDestination = reverse ? startDist : endDist;
        float const pathScore = (closestDist < 8.0f ? 0.0f : (closestDist - 8.0f) * 8.0f) + distToDestination;
        if (pathScore < chosenPathScore)
        {
            chosenPathScore = pathScore;
            chosenPath = path;
            chosenPathPoint = uint32(closestIndex);
            chosenPathReverse = reverse;
        }
    }

    if (!chosenPath)
        return false;

    _avPath = chosenPath;
    _avReverse = chosenPathReverse;
    _avNextPoint = chosenPathReverse ? chosenPathPoint - 1 : chosenPathPoint + 1;
    _avGoalX = _target.x;
    _avGoalY = _target.y;
    _avPathMs = getMSTime();
    BattleBotWaypoint const& next = _avPath->at(_avNextPoint);
    _avPathDistance = bot->GetDistance(next.x, next.y, next.z);
    return true;
}

bool BGTactics::MoveToAvWaypoint()
{
    if (!_avPath || _avNextPoint >= _avPath->size())
    {
        ClearAvPath();
        return false;
    }

    BattleBotWaypoint const& next = _avPath->at(_avNextPoint);
    constexpr float waypointRadius = 8.0f;
    float const distance = bot->GetDistance(next.x, next.y, next.z);
    bool const moving = bot->isMoving();

    if (distance <= waypointRadius)
    {
        bool const atEnd = _avReverse ? _avNextPoint == 0 : _avNextPoint + 1 == _avPath->size();
        if (atEnd)
        {
            ClearAvPath();
            return false;
        }
        _avNextPoint = _avReverse ? _avNextPoint - 1 : _avNextPoint + 1;
        _avPathMs = getMSTime();
        BattleBotWaypoint const& following = _avPath->at(_avNextPoint);
        _avPathDistance = bot->GetDistance(following.x, following.y, following.z);
        return MoveTo(bot->GetMapId(), following.x, following.y, following.z);
    }

    uint32 const now = getMSTime();
    if (!_avPathMs)
        _avPathMs = now;
    constexpr uint32 stalledAfterMs = 12000;
    if (now - _avPathMs >= stalledAfterMs)
    {
        if (_avPathDistance - distance < 3.0f)
        {
            ClearAvPath();
            return false;
        }
        _avPathMs = now;
        _avPathDistance = distance;
    }

    if (moving && distance > waypointRadius)
        return false;

    return MoveTo(bot->GetMapId(), next.x, next.y, next.z);
}

void BGTactics::ClearAvPath()
{
    _avPath = nullptr;
    _avNextPoint = 0;
    _avReverse = false;
    _avPathMs = 0;
    _avPathDistance = 0.0f;
}

bool BGTactics::moveToObjective()
{
    Battleground* bg = bot->GetBattleground();
    if (bg && bg->GetTypeID() == BATTLEGROUND_AB)
        return moveToArathiObjective();
    if (bg && bg->GetTypeID() == BATTLEGROUND_AV)
        return moveToAlteracObjective();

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
    _abTargetNode = -1;
    _abTargetNodeState = 0;
    _abInstanceId = 0;
    ClearAbPath();
    _avTargetNode = -1;
    _avInstanceId = 0;
    ClearAvPath();
    PositionMap& posMap = context->GetValue<PositionMap&>("position")->Get();
    PositionInfo pos = posMap["bg objective"];
    pos.Reset();
    posMap["bg objective"] = pos;
    bot->StopMoving();
    bot->GetMotionMaster()->Clear();
}

bool BGTactics::atFlag()
{
    Battleground* bg = bot->GetBattleground();
    if (!bg || bg->GetStatus() != STATUS_IN_PROGRESS)
        return false;

    if (bg->GetTypeID() == BATTLEGROUND_AB)
    {
        TeamId const team = bot->GetTeamId();
        int32 bestNode = -1;
        float bestNodeDist = 12.0f;
        for (uint8 node = 0; node < 5; ++node)
        {
            uint8 const state = bg->GetArathiNodeStateForAI(node);
            bool const neutral = state == BG_AB_NODE_STATE_NEUTRAL;
            bool const enemyOccupied =
                state == (team == TEAM_ALLIANCE ? BG_AB_NODE_STATE_HORDE_OCCUPIED : BG_AB_NODE_STATE_ALLY_OCCUPIED);
            bool const enemyContested =
                state == (team == TEAM_ALLIANCE ? BG_AB_NODE_STATE_HORDE_CONTESTED : BG_AB_NODE_STATE_ALLY_CONTESTED);
            if (!(neutral || enemyOccupied || enemyContested))
                continue;

            AbNodePosition const& pos = AB_NODE_POSITIONS[node];
            float const distance = bot->GetExactDist2d(pos.X, pos.Y);
            if (distance < bestNodeDist)
            {
                bestNodeDist = distance;
                bestNode = node;
            }
        }

        if (bestNode < 0)
            return false;

        AbNodePosition const& nodePos = AB_NODE_POSITIONS[bestNode];
        GameObject* bestBanner = nullptr;
        float bestBannerDist = 12.0f;
        for (uint32 entry : AB_BANNER_ENTRIES)
        {
            GameObject* banner = bot->FindNearestGameObject(entry, 12.0f);
            if (!banner || banner->GetExactDist2d(nodePos.X, nodePos.Y) > 8.0f)
                continue;
            float const distance = bot->GetDistance(banner);
            if (distance < bestBannerDist)
            {
                bestBannerDist = distance;
                bestBanner = banner;
            }
        }

        if (!bestBanner)
            return false;

        if (bot->IsMounted())
            bot->RemoveAurasByType(SPELL_AURA_MOUNTED);
        bestBanner->Use(bot);
        return true;
    }

    if (bg->GetTypeID() == BATTLEGROUND_AV)
    {
        TeamId const team = bot->GetTeamId();
        int32 bestNode = -1;
        float bestNodeDist = 25.0f;
        for (uint8 node = 0; node < BG_AV_NODES_MAX; ++node)
        {
            uint8 const state = bg->GetAlteracValleyNodeStateForAI(node);
            TeamId const owner = bg->GetAlteracValleyNodeOwnerForAI(node);
            TeamId const totalOwner = bg->GetAlteracValleyNodeTotalOwnerForAI(node);
            bool const canAssault = state == 3 && owner != team;
            bool const canDefend =
                state == 1 && owner != team && (totalOwner == team || totalOwner == TEAM_NEUTRAL);
            if (!canAssault && !canDefend)
                continue;

            auto itr = AVNodeMovementTargets.find(node);
            if (itr == AVNodeMovementTargets.end())
                continue;
            float const distance =
                bot->GetExactDist2d(itr->second.pos.GetPositionX(), itr->second.pos.GetPositionY());
            if (distance < bestNodeDist)
            {
                bestNodeDist = distance;
                bestNode = node;
            }
        }

        if (bestNode < 0)
            return false;

        Position const& nodePos = AVNodeMovementTargets.at(uint8(bestNode)).pos;
        GameObject* bestBanner = nullptr;
        float bestBannerDist = 30.0f;
        for (uint32 entry : AV_BANNER_ENTRIES)
        {
            GameObject* banner = bot->FindNearestGameObject(entry, 30.0f);
            if (!banner || !banner->isSpawned())
                continue;
            if (banner->GetExactDist2d(nodePos.GetPositionX(), nodePos.GetPositionY()) > 25.0f)
                continue;
            float const distance = bot->GetDistance(banner);
            if (distance < bestBannerDist)
            {
                bestBannerDist = distance;
                bestBanner = banner;
            }
        }

        if (!bestBanner)
            return false;

        if (bot->IsMounted())
            bot->RemoveAurasByType(SPELL_AURA_MOUNTED);
        if (bot->IsInDisallowedMountForm())
            bot->RemoveAurasByType(SPELL_AURA_MOD_SHAPESHIFT);
        if (bot->GetDistance(bestBanner) > 5.0f)
            return MoveTo(bot->GetMapId(), bestBanner->GetPositionX(), bestBanner->GetPositionY(),
                          bestBanner->GetPositionZ());
        bestBanner->Use(bot);
        return true;
    }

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
