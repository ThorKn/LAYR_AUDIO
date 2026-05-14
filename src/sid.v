module sid_voice_Bbehavioral
  (input  clk_1mhz,
   input  reset,
   input  [7:0] freq_lo,
   input  [7:0] freq_hi,
   input  [7:0] pw_lo,
   input  [3:0] pw_hi,
   input  [7:0] control,
   input  [7:0] att_dec,
   input  [7:0] sus_rel,
   input  pa_msb_in,
   output pa_msb_out,
   output [7:0] osc,
   output [7:0] env,
   output [11:0] voice);
  reg [23:0] accumulator;
  reg accu_bit_prev;
  reg pa_msb_in_prev;
  reg [11:0] pulse;
  reg [11:0] sawtooth;
  reg [11:0] triangle;
  reg [11:0] noise;
  reg [22:0] lfsr;
  reg [15:0] frequency;
  reg [11:0] pulsewidth;
  wire [2:0] cur_state;
  wire [2:0] next_state;
  reg [14:0] divider_value;
  reg [14:0] divider_attack;
  reg [14:0] divider_dec_rel;
  reg [17:0] divider_counter;
  reg [17:0] exp_table_value;
  reg exp_table_active;
  reg divider_rst;
  reg [3:0] dec_rel;
  reg dec_rel_sel;
  reg [7:0] env_counter;
  reg env_count_hold_a;
  reg env_count_hold_b;
  reg env_cnt_up;
  reg env_cnt_clear;
  reg [11:0] signal_mux;
  reg [20:0] signal_vol;
  wire n1280;
  wire n1281;
  wire n1282;
  wire n1283;
  wire n1284;
  wire [7:0] n1285;
  wire [15:0] n1286;
  wire [11:0] n1287;
  wire [11:0] n1288;
  wire n1291;
  wire n1292;
  wire n1293;
  wire n1294;
  wire n1295;
  wire n1296;
  wire [16:0] n1298;
  wire [23:0] n1299;
  wire [23:0] n1300;
  wire [23:0] n1302;
  wire [11:0] n1306;
  wire [11:0] n1308;
  wire n1309;
  wire [11:0] n1310;
  wire n1312;
  wire n1313;
  wire n1314;
  wire n1315;
  wire n1316;
  wire n1317;
  wire n1318;
  wire n1319;
  wire n1320;
  wire n1321;
  wire n1322;
  wire n1323;
  wire [11:0] n1324;
  wire [11:0] n1325;
  wire [11:0] n1326;
  wire n1327;
  wire [11:0] n1328;
  wire [11:0] n1329;
  wire [11:0] n1330;
  wire [11:0] n1331;
  wire n1332;
  wire n1333;
  wire [1:0] n1334;
  wire n1335;
  wire [2:0] n1336;
  wire n1337;
  wire [3:0] n1338;
  wire n1339;
  wire [4:0] n1340;
  wire n1341;
  wire [5:0] n1342;
  wire n1343;
  wire [6:0] n1344;
  wire n1345;
  wire [7:0] n1346;
  wire n1347;
  wire [8:0] n1348;
  wire n1349;
  wire [9:0] n1350;
  wire n1351;
  wire [10:0] n1352;
  wire n1353;
  wire [11:0] n1354;
  wire n1357;
  wire n1358;
  wire n1359;
  wire n1360;
  wire [21:0] n1361;
  wire n1362;
  wire n1363;
  wire n1364;
  wire [22:0] n1365;
  wire [22:0] n1366;
  wire n1368;
  wire [22:0] n1370;
  wire [3:0] n1376;
  wire n1378;
  wire n1380;
  wire n1382;
  wire [10:0] n1383;
  wire [9:0] n1384;
  wire [10:0] n1386;
  wire [10:0] n1387;
  wire [10:0] n1388;
  wire [10:0] n1389;
  wire [11:0] n1391;
  wire n1393;
  wire n1395;
  wire [10:0] n1396;
  wire [11:0] n1398;
  wire [11:0] n1399;
  wire n1401;
  wire [10:0] n1402;
  wire [11:0] n1404;
  wire [11:0] n1405;
  wire n1407;
  wire [10:0] n1408;
  wire [9:0] n1409;
  wire [10:0] n1411;
  wire [10:0] n1412;
  wire [10:0] n1413;
  wire [10:0] n1414;
  wire [11:0] n1416;
  wire n1418;
  wire n1420;
  wire [8:0] n1421;
  reg [11:0] n1424;
  wire n1429;
  wire n1430;
  wire [10:0] n1431;
  wire [11:0] n1432;
  wire [8:0] n1434;
  wire [20:0] n1435;
  wire [20:0] n1436;
  wire [20:0] n1437;
  wire [2:0] n1449;
  wire n1451;
  wire n1453;
  wire n1455;
  wire n1456;
  wire [2:0] n1459;
  wire [2:0] n1461;
  wire n1463;
  wire n1465;
  wire [3:0] n1466;
  wire [3:0] n1467;
  wire n1468;
  wire n1469;
  wire [2:0] n1472;
  wire [2:0] n1474;
  wire n1476;
  wire n1477;
  wire [3:0] n1478;
  wire [3:0] n1479;
  wire n1480;
  wire [2:0] n1483;
  wire [2:0] n1485;
  wire n1487;
  wire n1489;
  wire n1491;
  wire [2:0] n1494;
  wire [2:0] n1496;
  wire n1498;
  wire [7:0] n1499;
  reg [2:0] n1504;
  reg [14:0] n1508;
  reg n1515;
  reg n1522;
  reg n1533;
  reg n1538;
  reg n1546;
  reg n1551;
  wire [2:0] n1554;
  wire [14:0] n1556;
  wire n1558;
  wire n1560;
  wire n1562;
  wire n1564;
  wire n1566;
  wire n1568;
  wire n1571;
  wire [3:0] n1572;
  wire [3:0] n1573;
  wire [3:0] n1574;
  wire n1578;
  wire n1579;
  wire [7:0] n1581;
  wire [7:0] n1583;
  wire [7:0] n1584;
  wire [7:0] n1585;
  wire [7:0] n1587;
  wire n1592;
  wire [31:0] n1593;
  wire n1595;
  wire [17:0] n1596;
  wire [17:0] n1597;
  wire [31:0] n1598;
  wire [31:0] n1600;
  wire [17:0] n1601;
  wire [17:0] n1602;
  wire n1605;
  wire [17:0] n1607;
  wire n1609;
  wire [31:0] n1614;
  wire [31:0] n1615;
  wire [31:0] n1617;
  wire [17:0] n1618;
  wire n1621;
  wire n1622;
  wire n1623;
  wire [31:0] n1624;
  wire [31:0] n1626;
  wire [17:0] n1627;
  wire n1630;
  wire n1631;
  wire n1632;
  wire [31:0] n1633;
  wire [31:0] n1635;
  wire [17:0] n1636;
  wire n1639;
  wire n1640;
  wire n1641;
  wire [31:0] n1642;
  wire [31:0] n1644;
  wire [17:0] n1645;
  wire n1648;
  wire n1649;
  wire n1650;
  wire [17:0] n1651;
  wire n1654;
  wire n1655;
  wire n1656;
  wire [17:0] n1657;
  wire [4:0] n1658;
  reg [17:0] n1659;
  wire [3:0] n1662;
  wire n1664;
  wire n1666;
  wire n1668;
  wire n1670;
  wire n1672;
  wire n1674;
  wire n1676;
  wire n1678;
  wire n1680;
  wire n1682;
  wire n1684;
  wire n1686;
  wire n1688;
  wire n1690;
  wire n1692;
  wire n1694;
  wire [15:0] n1695;
  reg [14:0] n1713;
  wire n1717;
  wire n1719;
  wire n1721;
  wire n1723;
  wire n1725;
  wire n1727;
  wire n1729;
  wire n1731;
  wire n1733;
  wire n1735;
  wire n1737;
  wire n1739;
  wire n1741;
  wire n1743;
  wire n1745;
  wire n1747;
  wire [15:0] n1748;
  reg [14:0] n1766;
  reg [23:0] n1768;
  reg n1769;
  reg n1770;
  reg [22:0] n1771;
  reg [2:0] n1772;
  reg [17:0] n1773;
  reg [7:0] n1774;
  reg n1775;
  reg [11:0] n1776;
  reg [20:0] n1777;
  assign pa_msb_out = n1284; //(module output)
  assign osc = n1285; //(module output)
  assign env = env_counter; //(module output)
  assign voice = n1288; //(module output)
  /* sid_voice.vhd:42:9  */
  always @*
    accumulator = n1768; // (isignal)
  initial
    accumulator = 24'b000000000000000000000000;
  /* sid_voice.vhd:43:9  */
  always @*
    accu_bit_prev = n1769; // (isignal)
  initial
    accu_bit_prev = 1'b0;
  /* sid_voice.vhd:44:9  */
  always @*
    pa_msb_in_prev = n1770; // (isignal)
  initial
    pa_msb_in_prev = 1'b0;
  /* sid_voice.vhd:47:9  */
  always @*
    pulse = n1310; // (isignal)
  initial
    pulse = 12'b000000000000;
  /* sid_voice.vhd:48:9  */
  always @*
    sawtooth = n1306; // (isignal)
  initial
    sawtooth = 12'b000000000000;
  /* sid_voice.vhd:49:9  */
  always @*
    triangle = n1328; // (isignal)
  initial
    triangle = 12'b000000000000;
  /* sid_voice.vhd:50:9  */
  always @*
    noise = n1354; // (isignal)
  initial
    noise = 12'b000000000000;
  /* sid_voice.vhd:51:9  */
  always @*
    lfsr = n1771; // (isignal)
  initial
    lfsr = 23'b00000000000000000000000;
  /* sid_voice.vhd:52:17  */
  always @*
    frequency = n1286; // (isignal)
  initial
    frequency = 16'b0000000000000000;
  /* sid_voice.vhd:53:17  */
  always @*
    pulsewidth = n1287; // (isignal)
  initial
    pulsewidth = 12'b000000000000;
  /* sid_voice.vhd:57:17  */
  assign cur_state = n1772; // (signal)
  /* sid_voice.vhd:57:28  */
  assign next_state = n1554; // (signal)
  /* sid_voice.vhd:58:17  */
  always @*
    divider_value = n1556; // (isignal)
  initial
    divider_value = 15'b000000000000000;
  /* sid_voice.vhd:59:17  */
  always @*
    divider_attack = n1713; // (isignal)
  initial
    divider_attack = 15'b000000000000000;
  /* sid_voice.vhd:60:17  */
  always @*
    divider_dec_rel = n1766; // (isignal)
  initial
    divider_dec_rel = 15'b000000000000000;
  /* sid_voice.vhd:61:17  */
  always @*
    divider_counter = n1773; // (isignal)
  initial
    divider_counter = 18'b000000000000000000;
  /* sid_voice.vhd:62:17  */
  always @*
    exp_table_value = n1659; // (isignal)
  initial
    exp_table_value = 18'b000000000000000000;
  /* sid_voice.vhd:63:17  */
  always @*
    exp_table_active = n1558; // (isignal)
  initial
    exp_table_active = 1'b0;
  /* sid_voice.vhd:64:17  */
  always @*
    divider_rst = n1560; // (isignal)
  initial
    divider_rst = 1'b0;
  /* sid_voice.vhd:65:9  */
  always @*
    dec_rel = n1574; // (isignal)
  initial
    dec_rel = 4'b0000;
  /* sid_voice.vhd:66:9  */
  always @*
    dec_rel_sel = n1562; // (isignal)
  initial
    dec_rel_sel = 1'b0;
  /* sid_voice.vhd:68:9  */
  always @*
    env_counter = n1774; // (isignal)
  initial
    env_counter = 8'b00000000;
  /* sid_voice.vhd:69:17  */
  always @*
    env_count_hold_a = n1775; // (isignal)
  initial
    env_count_hold_a = 1'b0;
  /* sid_voice.vhd:70:9  */
  always @*
    env_count_hold_b = n1564; // (isignal)
  initial
    env_count_hold_b = 1'b0;
  /* sid_voice.vhd:71:9  */
  always @*
    env_cnt_up = n1566; // (isignal)
  initial
    env_cnt_up = 1'b0;
  /* sid_voice.vhd:72:9  */
  always @*
    env_cnt_clear = n1568; // (isignal)
  initial
    env_cnt_clear = 1'b0;
  /* sid_voice.vhd:74:9  */
  always @*
    signal_mux = n1776; // (isignal)
  initial
    signal_mux = 12'b000000000000;
  /* sid_voice.vhd:75:9  */
  always @*
    signal_vol = n1777; // (isignal)
  initial
    signal_vol = 21'b000000000000000000000;
  /* sid_voice.vhd:88:17  */
  assign n1280 = control[3]; // extract
  /* sid_voice.vhd:93:17  */
  assign n1281 = control[2]; // extract
  /* sid_voice.vhd:96:17  */
  assign n1282 = control[1]; // extract
  /* sid_voice.vhd:98:17  */
  assign n1283 = control[0]; // extract
  /* sid_voice.vhd:105:43  */
  assign n1284 = accumulator[23]; // extract
  /* sid_voice.vhd:108:50  */
  assign n1285 = signal_mux[11:4]; // extract
  /* sid_voice.vhd:113:36  */
  assign n1286 = {freq_hi, freq_lo};
  /* sid_voice.vhd:115:34  */
  assign n1287 = {pw_hi, pw_lo};
  /* sid_voice.vhd:117:54  */
  assign n1288 = signal_vol[19:8]; // extract
  /* sid_voice.vhd:136:35  */
  assign n1291 = reset | n1280;
  /* sid_voice.vhd:136:88  */
  assign n1292 = pa_msb_in_prev != pa_msb_in;
  /* sid_voice.vhd:136:68  */
  assign n1293 = n1292 & n1282;
  /* sid_voice.vhd:136:117  */
  assign n1294 = ~pa_msb_in;
  /* sid_voice.vhd:136:102  */
  assign n1295 = n1294 & n1293;
  /* sid_voice.vhd:136:51  */
  assign n1296 = n1291 | n1295;
  /* sid_voice.vhd:140:59  */
  assign n1298 = {1'b0, frequency};
  /* sid_voice.vhd:140:52  */
  assign n1299 = {7'b0, n1298};  //  uext
  /* sid_voice.vhd:140:52  */
  assign n1300 = accumulator + n1299;
  /* sid_voice.vhd:136:17  */
  assign n1302 = n1296 ? 24'b000000000000000000000000 : n1300;
  /* sid_voice.vhd:148:24  */
  assign n1306 = accumulator[23:12]; // extract
  /* sid_voice.vhd:155:42  */
  assign n1308 = accumulator[23:12]; // extract
  /* sid_voice.vhd:155:57  */
  assign n1309 = $unsigned(n1308) < $unsigned(pulsewidth);
  /* sid_voice.vhd:155:26  */
  assign n1310 = n1309 ? 12'b000000000000 : 12'b111111111111;
  /* sid_voice.vhd:167:40  */
  assign n1312 = accumulator[23]; // extract
  /* sid_voice.vhd:167:40  */
  assign n1313 = accumulator[23]; // extract
  /* sid_voice.vhd:167:40  */
  assign n1314 = accumulator[23]; // extract
  /* sid_voice.vhd:167:40  */
  assign n1315 = accumulator[23]; // extract
  /* sid_voice.vhd:167:40  */
  assign n1316 = accumulator[23]; // extract
  /* sid_voice.vhd:167:40  */
  assign n1317 = accumulator[23]; // extract
  /* sid_voice.vhd:167:40  */
  assign n1318 = accumulator[23]; // extract
  /* sid_voice.vhd:167:40  */
  assign n1319 = accumulator[23]; // extract
  /* sid_voice.vhd:167:40  */
  assign n1320 = accumulator[23]; // extract
  /* sid_voice.vhd:167:40  */
  assign n1321 = accumulator[23]; // extract
  /* sid_voice.vhd:167:40  */
  assign n1322 = accumulator[23]; // extract
  /* sid_voice.vhd:167:40  */
  assign n1323 = accumulator[23]; // extract
  /* sid_voice.vhd:167:13  */
  assign n1324 = {n1323, n1322, n1321, n1320, n1319, n1318, n1317, n1316, n1315, n1314, n1313, n1312};
  /* sid_voice.vhd:167:61  */
  assign n1325 = accumulator[22:11]; // extract
  /* sid_voice.vhd:167:46  */
  assign n1326 = n1324 ^ n1325;
  /* sid_voice.vhd:167:89  */
  assign n1327 = ~n1281;
  /* sid_voice.vhd:167:76  */
  assign n1328 = n1327 ? n1326 : n1331;
  /* sid_voice.vhd:168:13  */
  assign n1329 = {pa_msb_in, pa_msb_in, pa_msb_in, pa_msb_in, pa_msb_in, pa_msb_in, pa_msb_in, pa_msb_in, pa_msb_in, pa_msb_in, pa_msb_in, pa_msb_in};
  /* sid_voice.vhd:168:61  */
  assign n1330 = accumulator[22:11]; // extract
  /* sid_voice.vhd:168:46  */
  assign n1331 = n1329 ^ n1330;
  /* sid_voice.vhd:181:14  */
  assign n1332 = lfsr[22]; // extract
  /* sid_voice.vhd:181:25  */
  assign n1333 = lfsr[20]; // extract
  /* sid_voice.vhd:181:19  */
  assign n1334 = {n1332, n1333};
  /* sid_voice.vhd:181:36  */
  assign n1335 = lfsr[16]; // extract
  /* sid_voice.vhd:181:30  */
  assign n1336 = {n1334, n1335};
  /* sid_voice.vhd:181:47  */
  assign n1337 = lfsr[13]; // extract
  /* sid_voice.vhd:181:41  */
  assign n1338 = {n1336, n1337};
  /* sid_voice.vhd:181:58  */
  assign n1339 = lfsr[11]; // extract
  /* sid_voice.vhd:181:52  */
  assign n1340 = {n1338, n1339};
  /* sid_voice.vhd:181:69  */
  assign n1341 = lfsr[7]; // extract
  /* sid_voice.vhd:181:63  */
  assign n1342 = {n1340, n1341};
  /* sid_voice.vhd:181:79  */
  assign n1343 = lfsr[4]; // extract
  /* sid_voice.vhd:181:73  */
  assign n1344 = {n1342, n1343};
  /* sid_voice.vhd:181:89  */
  assign n1345 = lfsr[2]; // extract
  /* sid_voice.vhd:181:83  */
  assign n1346 = {n1344, n1345};
  /* sid_voice.vhd:181:99  */
  assign n1347 = lfsr[19]; // extract
  /* sid_voice.vhd:181:93  */
  assign n1348 = {n1346, n1347};
  /* sid_voice.vhd:181:110  */
  assign n1349 = lfsr[17]; // extract
  /* sid_voice.vhd:181:104  */
  assign n1350 = {n1348, n1349};
  /* sid_voice.vhd:181:121  */
  assign n1351 = lfsr[9]; // extract
  /* sid_voice.vhd:181:115  */
  assign n1352 = {n1350, n1351};
  /* sid_voice.vhd:181:131  */
  assign n1353 = lfsr[3]; // extract
  /* sid_voice.vhd:181:125  */
  assign n1354 = {n1352, n1353};
  /* sid_voice.vhd:188:35  */
  assign n1357 = reset | n1280;
  /* sid_voice.vhd:195:53  */
  assign n1358 = accumulator[22]; // extract
  /* sid_voice.vhd:197:62  */
  assign n1359 = accumulator[22]; // extract
  /* sid_voice.vhd:197:48  */
  assign n1360 = accu_bit_prev != n1359;
  /* sid_voice.vhd:198:58  */
  assign n1361 = lfsr[21:0]; // extract
  /* sid_voice.vhd:198:88  */
  assign n1362 = lfsr[22]; // extract
  /* sid_voice.vhd:198:101  */
  assign n1363 = lfsr[17]; // extract
  /* sid_voice.vhd:198:93  */
  assign n1364 = n1362 ^ n1363;
  /* sid_voice.vhd:198:72  */
  assign n1365 = {n1361, n1364};
  /* sid_voice.vhd:197:25  */
  assign n1366 = n1360 ? n1365 : lfsr;
  /* sid_voice.vhd:188:17  */
  assign n1368 = n1357 ? 1'b0 : n1358;
  /* sid_voice.vhd:188:17  */
  assign n1370 = n1357 ? 23'b00000000000000000000001 : n1366;
  /* sid_voice.vhd:217:29  */
  assign n1376 = control[7:4]; // extract
  /* sid_voice.vhd:218:13  */
  assign n1378 = n1376 == 4'b0000;
  /* sid_voice.vhd:219:13  */
  assign n1380 = n1376 == 4'b0001;
  /* sid_voice.vhd:220:13  */
  assign n1382 = n1376 == 4'b0010;
  /* sid_voice.vhd:221:49  */
  assign n1383 = sawtooth[10:0]; // extract
  /* sid_voice.vhd:221:89  */
  assign n1384 = sawtooth[9:0]; // extract
  /* sid_voice.vhd:221:116  */
  assign n1386 = {n1384, 1'b0};
  /* sid_voice.vhd:221:76  */
  assign n1387 = n1383 & n1386;
  /* sid_voice.vhd:221:136  */
  assign n1388 = sawtooth[11:1]; // extract
  /* sid_voice.vhd:221:123  */
  assign n1389 = n1387 & n1388;
  /* sid_voice.vhd:221:163  */
  assign n1391 = {n1389, 1'b0};
  /* sid_voice.vhd:221:13  */
  assign n1393 = n1376 == 4'b0011;
  /* sid_voice.vhd:222:13  */
  assign n1395 = n1376 == 4'b0100;
  /* sid_voice.vhd:223:62  */
  assign n1396 = triangle[10:0]; // extract
  /* sid_voice.vhd:223:89  */
  assign n1398 = {n1396, 1'b0};
  /* sid_voice.vhd:223:49  */
  assign n1399 = triangle & n1398;
  /* sid_voice.vhd:223:13  */
  assign n1401 = n1376 == 4'b0101;
  /* sid_voice.vhd:224:62  */
  assign n1402 = sawtooth[10:0]; // extract
  /* sid_voice.vhd:224:89  */
  assign n1404 = {n1402, 1'b0};
  /* sid_voice.vhd:224:49  */
  assign n1405 = sawtooth & n1404;
  /* sid_voice.vhd:224:13  */
  assign n1407 = n1376 == 4'b0110;
  /* sid_voice.vhd:225:49  */
  assign n1408 = sawtooth[10:0]; // extract
  /* sid_voice.vhd:225:89  */
  assign n1409 = sawtooth[9:0]; // extract
  /* sid_voice.vhd:225:116  */
  assign n1411 = {n1409, 1'b0};
  /* sid_voice.vhd:225:76  */
  assign n1412 = n1408 & n1411;
  /* sid_voice.vhd:225:136  */
  assign n1413 = sawtooth[11:1]; // extract
  /* sid_voice.vhd:225:123  */
  assign n1414 = n1412 & n1413;
  /* sid_voice.vhd:225:163  */
  assign n1416 = {n1414, 1'b0};
  /* sid_voice.vhd:225:13  */
  assign n1418 = n1376 == 4'b0111;
  /* sid_voice.vhd:226:13  */
  assign n1420 = n1376 == 4'b1000;
  /* sid_voice.vhd:217:17  */
  assign n1421 = {n1420, n1418, n1407, n1401, n1395, n1393, n1382, n1380, n1378};
  /* sid_voice.vhd:217:17  */
  always @*
    case (n1421)
      9'b100000000: n1424 = noise;
      9'b010000000: n1424 = n1416;
      9'b001000000: n1424 = n1405;
      9'b000100000: n1424 = n1399;
      9'b000010000: n1424 = pulse;
      9'b000001000: n1424 = n1391;
      9'b000000100: n1424 = sawtooth;
      9'b000000010: n1424 = triangle;
      9'b000000001: n1424 = 12'b000000000000;
      default: n1424 = 12'b000000000000;
    endcase
  /* sid_voice.vhd:247:75  */
  assign n1429 = signal_mux[11]; // extract
  /* sid_voice.vhd:247:61  */
  assign n1430 = ~n1429;
  /* sid_voice.vhd:247:105  */
  assign n1431 = signal_mux[10:0]; // extract
  /* sid_voice.vhd:247:93  */
  assign n1432 = {n1430, n1431};
  /* sid_voice.vhd:247:149  */
  assign n1434 = {1'b0, env_counter};
  /* sid_voice.vhd:247:136  */
  assign n1435 = {{9{n1432[11]}}, n1432}; // sext
  /* sid_voice.vhd:247:136  */
  assign n1436 = {{12{n1434[8]}}, n1434}; // sext
  /* sid_voice.vhd:247:136  */
  assign n1437 = $signed(n1435) * $signed(n1436); // smul
  /* sid_voice.vhd:303:33  */
  assign n1449 = n1283 ? 3'b001 : 3'b000;
  /* sid_voice.vhd:299:25  */
  assign n1451 = cur_state == 3'b000;
  /* sid_voice.vhd:309:25  */
  assign n1453 = cur_state == 3'b001;
  /* sid_voice.vhd:321:48  */
  assign n1455 = env_counter == 8'b11111111;
  /* sid_voice.vhd:323:44  */
  assign n1456 = ~n1283;
  /* sid_voice.vhd:323:33  */
  assign n1459 = n1456 ? 3'b110 : 3'b010;
  /* sid_voice.vhd:321:33  */
  assign n1461 = n1455 ? 3'b011 : n1459;
  /* sid_voice.vhd:316:25  */
  assign n1463 = cur_state == 3'b010;
  /* sid_voice.vhd:329:25  */
  assign n1465 = cur_state == 3'b011;
  /* sid_voice.vhd:343:48  */
  assign n1466 = env_counter[7:4]; // extract
  /* sid_voice.vhd:343:70  */
  assign n1467 = sus_rel[7:4]; // extract
  /* sid_voice.vhd:343:61  */
  assign n1468 = n1466 == n1467;
  /* sid_voice.vhd:345:44  */
  assign n1469 = ~n1283;
  /* sid_voice.vhd:345:33  */
  assign n1472 = n1469 ? 3'b110 : 3'b100;
  /* sid_voice.vhd:343:33  */
  assign n1474 = n1468 ? 3'b101 : n1472;
  /* sid_voice.vhd:337:25  */
  assign n1476 = cur_state == 3'b100;
  /* sid_voice.vhd:369:41  */
  assign n1477 = ~n1283;
  /* sid_voice.vhd:371:51  */
  assign n1478 = env_counter[7:4]; // extract
  /* sid_voice.vhd:371:73  */
  assign n1479 = sus_rel[7:4]; // extract
  /* sid_voice.vhd:371:64  */
  assign n1480 = n1478 == n1479;
  /* sid_voice.vhd:371:33  */
  assign n1483 = n1480 ? 3'b101 : 3'b011;
  /* sid_voice.vhd:369:33  */
  assign n1485 = n1477 ? 3'b110 : n1483;
  /* sid_voice.vhd:366:25  */
  assign n1487 = cur_state == 3'b101;
  /* sid_voice.vhd:377:25  */
  assign n1489 = cur_state == 3'b110;
  /* sid_voice.vhd:391:48  */
  assign n1491 = env_counter == 8'b00000000;
  /* sid_voice.vhd:393:33  */
  assign n1494 = n1283 ? 3'b000 : 3'b111;
  /* sid_voice.vhd:391:33  */
  assign n1496 = n1491 ? 3'b000 : n1494;
  /* sid_voice.vhd:385:25  */
  assign n1498 = cur_state == 3'b111;
  /* sid_voice.vhd:296:17  */
  assign n1499 = {n1498, n1489, n1487, n1476, n1465, n1463, n1453, n1451};
  /* sid_voice.vhd:296:17  */
  always @*
    case (n1499)
      8'b10000000: n1504 = n1496;
      8'b01000000: n1504 = 3'b111;
      8'b00100000: n1504 = n1485;
      8'b00010000: n1504 = n1474;
      8'b00001000: n1504 = 3'b100;
      8'b00000100: n1504 = n1461;
      8'b00000010: n1504 = 3'b010;
      8'b00000001: n1504 = n1449;
      default: n1504 = 3'b000;
    endcase
  /* sid_voice.vhd:296:17  */
  always @*
    case (n1499)
      8'b10000000: n1508 = divider_dec_rel;
      8'b01000000: n1508 = divider_dec_rel;
      8'b00100000: n1508 = 15'b000000000000000;
      8'b00010000: n1508 = divider_dec_rel;
      8'b00001000: n1508 = divider_dec_rel;
      8'b00000100: n1508 = divider_attack;
      8'b00000010: n1508 = divider_attack;
      8'b00000001: n1508 = 15'b000000000000000;
      default: n1508 = 15'b000000000000000;
    endcase
  /* sid_voice.vhd:296:17  */
  always @*
    case (n1499)
      8'b10000000: n1515 = 1'b1;
      8'b01000000: n1515 = 1'b1;
      8'b00100000: n1515 = 1'b0;
      8'b00010000: n1515 = 1'b1;
      8'b00001000: n1515 = 1'b1;
      8'b00000100: n1515 = 1'b0;
      8'b00000010: n1515 = 1'b0;
      8'b00000001: n1515 = 1'b0;
      default: n1515 = 1'b0;
    endcase
  /* sid_voice.vhd:296:17  */
  always @*
    case (n1499)
      8'b10000000: n1522 = 1'b0;
      8'b01000000: n1522 = 1'b1;
      8'b00100000: n1522 = 1'b0;
      8'b00010000: n1522 = 1'b0;
      8'b00001000: n1522 = 1'b1;
      8'b00000100: n1522 = 1'b0;
      8'b00000010: n1522 = 1'b1;
      8'b00000001: n1522 = 1'b1;
      default: n1522 = 1'b0;
    endcase
  /* sid_voice.vhd:296:17  */
  always @*
    case (n1499)
      8'b10000000: n1533 = 1'b1;
      8'b01000000: n1533 = 1'b1;
      8'b00100000: n1533 = 1'b1;
      8'b00010000: n1533 = 1'b0;
      8'b00001000: n1533 = 1'b0;
      8'b00000100: n1533 = 1'b0;
      8'b00000010: n1533 = 1'b0;
      8'b00000001: n1533 = 1'b0;
      default: n1533 = 1'b0;
    endcase
  /* sid_voice.vhd:296:17  */
  always @*
    case (n1499)
      8'b10000000: n1538 = 1'b0;
      8'b01000000: n1538 = 1'b1;
      8'b00100000: n1538 = 1'b1;
      8'b00010000: n1538 = 1'b0;
      8'b00001000: n1538 = 1'b1;
      8'b00000100: n1538 = 1'b0;
      8'b00000010: n1538 = 1'b1;
      8'b00000001: n1538 = 1'b1;
      default: n1538 = 1'b1;
    endcase
  /* sid_voice.vhd:296:17  */
  always @*
    case (n1499)
      8'b10000000: n1546 = 1'b0;
      8'b01000000: n1546 = 1'b0;
      8'b00100000: n1546 = 1'b1;
      8'b00010000: n1546 = 1'b0;
      8'b00001000: n1546 = 1'b0;
      8'b00000100: n1546 = 1'b1;
      8'b00000010: n1546 = 1'b1;
      8'b00000001: n1546 = 1'b1;
      default: n1546 = 1'b1;
    endcase
  /* sid_voice.vhd:296:17  */
  always @*
    case (n1499)
      8'b10000000: n1551 = 1'b0;
      8'b01000000: n1551 = 1'b0;
      8'b00100000: n1551 = 1'b0;
      8'b00010000: n1551 = 1'b0;
      8'b00001000: n1551 = 1'b0;
      8'b00000100: n1551 = 1'b0;
      8'b00000010: n1551 = 1'b1;
      8'b00000001: n1551 = 1'b1;
      default: n1551 = 1'b0;
    endcase
  /* sid_voice.vhd:280:9  */
  assign n1554 = reset ? 3'b000 : n1504;
  /* sid_voice.vhd:280:9  */
  assign n1556 = reset ? 15'b000000000000000 : n1508;
  /* sid_voice.vhd:280:9  */
  assign n1558 = reset ? 1'b0 : n1515;
  /* sid_voice.vhd:280:9  */
  assign n1560 = reset ? 1'b1 : n1522;
  /* sid_voice.vhd:280:9  */
  assign n1562 = reset ? 1'b0 : n1533;
  /* sid_voice.vhd:280:9  */
  assign n1564 = reset ? 1'b1 : n1538;
  /* sid_voice.vhd:280:9  */
  assign n1566 = reset ? 1'b1 : n1546;
  /* sid_voice.vhd:280:9  */
  assign n1568 = reset ? 1'b1 : n1551;
  /* sid_voice.vhd:409:25  */
  assign n1571 = ~dec_rel_sel;
  /* sid_voice.vhd:410:51  */
  assign n1572 = att_dec[3:0]; // extract
  /* sid_voice.vhd:412:51  */
  assign n1573 = sus_rel[3:0]; // extract
  /* sid_voice.vhd:409:9  */
  assign n1574 = n1571 ? n1572 : n1573;
  /* sid_voice.vhd:420:35  */
  assign n1578 = reset | env_cnt_clear;
  /* sid_voice.vhd:422:48  */
  assign n1579 = env_count_hold_a | env_count_hold_b;
  /* sid_voice.vhd:425:52  */
  assign n1581 = env_counter + 8'b00000001;
  /* sid_voice.vhd:427:52  */
  assign n1583 = env_counter - 8'b00000001;
  /* sid_voice.vhd:424:17  */
  assign n1584 = env_cnt_up ? n1581 : n1583;
  /* sid_voice.vhd:422:17  */
  assign n1585 = n1579 ? env_counter : n1584;
  /* sid_voice.vhd:420:17  */
  assign n1587 = n1578 ? 8'b00000000 : n1585;
  /* sid_voice.vhd:451:34  */
  assign n1592 = reset | divider_rst;
  /* sid_voice.vhd:454:40  */
  assign n1593 = {14'b0, divider_counter};  //  uext
  /* sid_voice.vhd:454:40  */
  assign n1595 = n1593 == 32'b00000000000000000000000000000000;
  /* sid_voice.vhd:459:60  */
  assign n1596 = {3'b0, divider_value};  //  uext
  /* sid_voice.vhd:456:25  */
  assign n1597 = exp_table_active ? exp_table_value : n1596;
  /* sid_voice.vhd:463:68  */
  assign n1598 = {14'b0, divider_counter};  //  uext
  /* sid_voice.vhd:463:68  */
  assign n1600 = n1598 - 32'b00000000000000000000000000000001;
  /* sid_voice.vhd:463:52  */
  assign n1601 = n1600[17:0];  // trunc
  /* sid_voice.vhd:454:17  */
  assign n1602 = n1595 ? n1597 : n1601;
  /* sid_voice.vhd:454:17  */
  assign n1605 = n1595 ? 1'b0 : 1'b1;
  /* sid_voice.vhd:451:17  */
  assign n1607 = n1592 ? 18'b000000000000000000 : n1602;
  /* sid_voice.vhd:451:17  */
  assign n1609 = n1592 ? 1'b1 : n1605;
  /* sid_voice.vhd:480:14  */
  assign n1614 = {24'b0, env_counter};  //  uext
  /* sid_voice.vhd:481:74  */
  assign n1615 = {17'b0, divider_value};  //  uext
  /* sid_voice.vhd:481:74  */
  assign n1617 = $signed(n1615) * $signed(32'b00000000000000000000000000010000); // smul
  /* sid_voice.vhd:481:60  */
  assign n1618 = n1617[17:0];  // trunc
  /* sid_voice.vhd:481:17  */
  assign n1621 = $unsigned(n1614) >= $unsigned(32'b00000000000000000000000000000000);
  /* sid_voice.vhd:481:17  */
  assign n1622 = $unsigned(n1614) <= $unsigned(32'b00000000000000000000000000110011);
  /* sid_voice.vhd:481:17  */
  assign n1623 = n1621 & n1622;
  /* sid_voice.vhd:482:74  */
  assign n1624 = {17'b0, divider_value};  //  uext
  /* sid_voice.vhd:482:74  */
  assign n1626 = $signed(n1624) * $signed(32'b00000000000000000000000000001000); // smul
  /* sid_voice.vhd:482:60  */
  assign n1627 = n1626[17:0];  // trunc
  /* sid_voice.vhd:482:17  */
  assign n1630 = $unsigned(n1614) >= $unsigned(32'b00000000000000000000000000110100);
  /* sid_voice.vhd:482:17  */
  assign n1631 = $unsigned(n1614) <= $unsigned(32'b00000000000000000000000001100101);
  /* sid_voice.vhd:482:17  */
  assign n1632 = n1630 & n1631;
  /* sid_voice.vhd:483:74  */
  assign n1633 = {17'b0, divider_value};  //  uext
  /* sid_voice.vhd:483:74  */
  assign n1635 = $signed(n1633) * $signed(32'b00000000000000000000000000000100); // smul
  /* sid_voice.vhd:483:60  */
  assign n1636 = n1635[17:0];  // trunc
  /* sid_voice.vhd:483:17  */
  assign n1639 = $unsigned(n1614) >= $unsigned(32'b00000000000000000000000001100110);
  /* sid_voice.vhd:483:17  */
  assign n1640 = $unsigned(n1614) <= $unsigned(32'b00000000000000000000000010011000);
  /* sid_voice.vhd:483:17  */
  assign n1641 = n1639 & n1640;
  /* sid_voice.vhd:484:74  */
  assign n1642 = {17'b0, divider_value};  //  uext
  /* sid_voice.vhd:484:74  */
  assign n1644 = $signed(n1642) * $signed(32'b00000000000000000000000000000010); // smul
  /* sid_voice.vhd:484:60  */
  assign n1645 = n1644[17:0];  // trunc
  /* sid_voice.vhd:484:17  */
  assign n1648 = $unsigned(n1614) >= $unsigned(32'b00000000000000000000000010011001);
  /* sid_voice.vhd:484:17  */
  assign n1649 = $unsigned(n1614) <= $unsigned(32'b00000000000000000000000011001011);
  /* sid_voice.vhd:484:17  */
  assign n1650 = n1648 & n1649;
  /* sid_voice.vhd:485:60  */
  assign n1651 = {3'b0, divider_value};  //  uext
  /* sid_voice.vhd:485:17  */
  assign n1654 = $unsigned(n1614) >= $unsigned(32'b00000000000000000000000011001100);
  /* sid_voice.vhd:485:17  */
  assign n1655 = $unsigned(n1614) <= $unsigned(32'b00000000000000000000000011111111);
  /* sid_voice.vhd:485:17  */
  assign n1656 = n1654 & n1655;
  /* sid_voice.vhd:486:68  */
  assign n1657 = {3'b0, divider_value};  //  uext
  /* sid_voice.vhd:480:9  */
  assign n1658 = {n1656, n1650, n1641, n1632, n1623};
  /* sid_voice.vhd:480:9  */
  always @*
    case (n1658)
      5'b10000: n1659 = n1651;
      5'b01000: n1659 = n1645;
      5'b00100: n1659 = n1636;
      5'b00010: n1659 = n1627;
      5'b00001: n1659 = n1618;
      default: n1659 = n1657;
    endcase
  /* sid_voice.vhd:495:21  */
  assign n1662 = att_dec[7:4]; // extract
  /* sid_voice.vhd:496:17  */
  assign n1664 = n1662 == 4'b0000;
  /* sid_voice.vhd:497:17  */
  assign n1666 = n1662 == 4'b0001;
  /* sid_voice.vhd:498:17  */
  assign n1668 = n1662 == 4'b0010;
  /* sid_voice.vhd:499:17  */
  assign n1670 = n1662 == 4'b0011;
  /* sid_voice.vhd:500:17  */
  assign n1672 = n1662 == 4'b0100;
  /* sid_voice.vhd:501:17  */
  assign n1674 = n1662 == 4'b0101;
  /* sid_voice.vhd:502:17  */
  assign n1676 = n1662 == 4'b0110;
  /* sid_voice.vhd:503:17  */
  assign n1678 = n1662 == 4'b0111;
  /* sid_voice.vhd:504:17  */
  assign n1680 = n1662 == 4'b1000;
  /* sid_voice.vhd:505:17  */
  assign n1682 = n1662 == 4'b1001;
  /* sid_voice.vhd:506:17  */
  assign n1684 = n1662 == 4'b1010;
  /* sid_voice.vhd:507:17  */
  assign n1686 = n1662 == 4'b1011;
  /* sid_voice.vhd:508:17  */
  assign n1688 = n1662 == 4'b1100;
  /* sid_voice.vhd:509:17  */
  assign n1690 = n1662 == 4'b1101;
  /* sid_voice.vhd:510:17  */
  assign n1692 = n1662 == 4'b1110;
  /* sid_voice.vhd:511:17  */
  assign n1694 = n1662 == 4'b1111;
  /* sid_voice.vhd:495:9  */
  assign n1695 = {n1694, n1692, n1690, n1688, n1686, n1684, n1682, n1680, n1678, n1676, n1674, n1672, n1670, n1668, n1666, n1664};
  /* sid_voice.vhd:495:9  */
  always @*
    case (n1695)
      16'b1000000000000000: n1713 = 15'b111101100001000;
      16'b0100000000000000: n1713 = 15'b100110011100101;
      16'b0010000000000000: n1713 = 15'b010111000100011;
      16'b0001000000000000: n1713 = 15'b000111101100001;
      16'b0000100000000000: n1713 = 15'b000110001001110;
      16'b0000010000000000: n1713 = 15'b000011110110000;
      16'b0000001000000000: n1713 = 15'b000001111011000;
      16'b0000000100000000: n1713 = 15'b000000110001010;
      16'b0000000010000000: n1713 = 15'b000000100111011;
      16'b0000000001000000: n1713 = 15'b000000100001100;
      16'b0000000000100000: n1713 = 15'b000000011011100;
      16'b0000000000010000: n1713 = 15'b000000010010110;
      16'b0000000000001000: n1713 = 15'b000000001011110;
      16'b0000000000000100: n1713 = 15'b000000000111111;
      16'b0000000000000010: n1713 = 15'b000000000011111;
      16'b0000000000000001: n1713 = 15'b000000000001000;
      default: n1713 = 15'b111101100001000;
    endcase
  /* sid_voice.vhd:523:13  */
  assign n1717 = dec_rel == 4'b0000;
  /* sid_voice.vhd:524:17  */
  assign n1719 = dec_rel == 4'b0001;
  /* sid_voice.vhd:525:17  */
  assign n1721 = dec_rel == 4'b0010;
  /* sid_voice.vhd:526:17  */
  assign n1723 = dec_rel == 4'b0011;
  /* sid_voice.vhd:527:17  */
  assign n1725 = dec_rel == 4'b0100;
  /* sid_voice.vhd:528:17  */
  assign n1727 = dec_rel == 4'b0101;
  /* sid_voice.vhd:529:17  */
  assign n1729 = dec_rel == 4'b0110;
  /* sid_voice.vhd:530:17  */
  assign n1731 = dec_rel == 4'b0111;
  /* sid_voice.vhd:531:17  */
  assign n1733 = dec_rel == 4'b1000;
  /* sid_voice.vhd:532:17  */
  assign n1735 = dec_rel == 4'b1001;
  /* sid_voice.vhd:533:17  */
  assign n1737 = dec_rel == 4'b1010;
  /* sid_voice.vhd:534:17  */
  assign n1739 = dec_rel == 4'b1011;
  /* sid_voice.vhd:535:17  */
  assign n1741 = dec_rel == 4'b1100;
  /* sid_voice.vhd:536:17  */
  assign n1743 = dec_rel == 4'b1101;
  /* sid_voice.vhd:537:17  */
  assign n1745 = dec_rel == 4'b1110;
  /* sid_voice.vhd:538:17  */
  assign n1747 = dec_rel == 4'b1111;
  /* sid_voice.vhd:522:5  */
  assign n1748 = {n1747, n1745, n1743, n1741, n1739, n1737, n1735, n1733, n1731, n1729, n1727, n1725, n1723, n1721, n1719, n1717};
  /* sid_voice.vhd:522:5  */
  always @*
    case (n1748)
      16'b1000000000000000: n1766 = 15'b011100101110010;
      16'b0100000000000000: n1766 = 15'b010001111100111;
      16'b0010000000000000: n1766 = 15'b001010110001011;
      16'b0001000000000000: n1766 = 15'b000011100101110;
      16'b0000100000000000: n1766 = 15'b000010110111111;
      16'b0000010000000000: n1766 = 15'b000001110010111;
      16'b0000001000000000: n1766 = 15'b000000111001011;
      16'b0000000100000000: n1766 = 15'b000000010111000;
      16'b0000000010000000: n1766 = 15'b000000010010011;
      16'b0000000001000000: n1766 = 15'b000000001111101;
      16'b0000000000100000: n1766 = 15'b000000001100111;
      16'b0000000000010000: n1766 = 15'b000000001000110;
      16'b0000000000001000: n1766 = 15'b000000000101100;
      16'b0000000000000100: n1766 = 15'b000000000011101;
      16'b0000000000000010: n1766 = 15'b000000000001111;
      16'b0000000000000001: n1766 = 15'b000000000000011;
      default: n1766 = 15'b011100101110010;
    endcase
  /* sid_voice.vhd:132:9  */
  always @(posedge clk_1mhz)
    n1768 <= n1302;
  initial
    n1768 = 24'b000000000000000000000000;
  /* sid_voice.vhd:185:9  */
  always @(posedge clk_1mhz)
    n1769 <= n1368;
  initial
    n1769 = 1'b0;
  /* sid_voice.vhd:132:9  */
  always @(posedge clk_1mhz)
    n1770 <= pa_msb_in;
  initial
    n1770 = 1'b0;
  /* sid_voice.vhd:185:9  */
  always @(posedge clk_1mhz)
    n1771 <= n1370;
  initial
    n1771 = 23'b00000000000000000000000;
  /* sid_voice.vhd:271:9  */
  always @(posedge clk_1mhz or posedge reset)
    if (reset)
      n1772 <= 3'b000;
    else
      n1772 <= next_state;
  /* sid_voice.vhd:450:9  */
  always @(posedge clk_1mhz)
    n1773 <= n1607;
  initial
    n1773 = 18'b000000000000000000;
  /* sid_voice.vhd:419:9  */
  always @(posedge clk_1mhz)
    n1774 <= n1587;
  initial
    n1774 = 8'b00000000;
  /* sid_voice.vhd:450:9  */
  always @(posedge clk_1mhz)
    n1775 <= n1609;
  initial
    n1775 = 1'b0;
  /* sid_voice.vhd:216:9  */
  always @(posedge clk_1mhz)
    n1776 <= n1424;
  initial
    n1776 = 12'b000000000000;
  /* sid_voice.vhd:243:9  */
  always @(posedge clk_1mhz)
    n1777 <= n1437;
  initial
    n1777 = 21'b000000000000000000000;
endmodule

module sdadc_Bbehavioral_15
  (input  clk,
   input  reset,
   input  [15:0] data,
   output dac);
  wire [19:0] sd1;
  wire [21:0] sd2;
  wire [22:0] sd3;
  wire [19:0] fb1;
  wire [21:0] fb2;
  wire [22:0] fb3;
  wire n1198;
  wire n1199;
  wire [19:0] n1200;
  wire n1203;
  wire n1204;
  wire [21:0] n1205;
  wire n1208;
  wire n1209;
  wire [22:0] n1210;
  wire [19:0] n1215;
  wire [19:0] n1216;
  wire [19:0] n1217;
  wire [11:0] n1218;
  wire [19:0] n1219;
  wire [19:0] n1220;
  wire [21:0] n1221;
  wire [21:0] n1222;
  wire [21:0] n1223;
  wire [22:0] n1224;
  wire [22:0] n1225;
  wire [22:0] n1226;
  wire n1227;
  wire n1228;
  reg n1242;
  reg [19:0] n1243;
  reg [21:0] n1244;
  reg [22:0] n1245;
  assign dac = n1242; //(module output)
  /* SDadc.vhd:35:8  */
  assign sd1 = n1243; // (signal)
  /* SDadc.vhd:36:8  */
  assign sd2 = n1244; // (signal)
  /* SDadc.vhd:37:8  */
  assign sd3 = n1245; // (signal)
  /* SDadc.vhd:39:8  */
  assign fb1 = n1200; // (signal)
  /* SDadc.vhd:40:8  */
  assign fb2 = n1205; // (signal)
  /* SDadc.vhd:41:8  */
  assign fb3 = n1210; // (signal)
  /* SDadc.vhd:44:66  */
  assign n1198 = sd3[22]; // extract
  /* SDadc.vhd:44:76  */
  assign n1199 = ~n1198;
  /* SDadc.vhd:44:58  */
  assign n1200 = n1199 ? 20'b11110000000000000000 : 20'b00010000000000000000;
  /* SDadc.vhd:47:67  */
  assign n1203 = sd3[22]; // extract
  /* SDadc.vhd:47:77  */
  assign n1204 = ~n1203;
  /* SDadc.vhd:47:59  */
  assign n1205 = n1204 ? 22'b1110101000000000000000 : 22'b0001011000000000000000;
  /* SDadc.vhd:50:67  */
  assign n1208 = sd3[22]; // extract
  /* SDadc.vhd:50:77  */
  assign n1209 = ~n1208;
  /* SDadc.vhd:50:59  */
  assign n1210 = n1209 ? 23'b11100111000000000000000 : 23'b00011001000000000000000;
  /* SDadc.vhd:65:28  */
  assign n1215 = sd1 + fb1;
  /* SDadc.vhd:65:36  */
  assign n1216 = {{4{data[15]}}, data}; // sext
  /* SDadc.vhd:65:34  */
  assign n1217 = n1215 + n1216;
  /* SDadc.vhd:65:67  */
  assign n1218 = sd2[21:10]; // extract
  /* SDadc.vhd:65:60  */
  assign n1219 = {{8{n1218[11]}}, n1218}; // sext
  /* SDadc.vhd:65:58  */
  assign n1220 = n1217 - n1219;
  /* SDadc.vhd:66:28  */
  assign n1221 = sd2 + fb2;
  /* SDadc.vhd:66:36  */
  assign n1222 = {{2{sd1[19]}}, sd1}; // sext
  /* SDadc.vhd:66:34  */
  assign n1223 = n1221 + n1222;
  /* SDadc.vhd:67:28  */
  assign n1224 = sd3 + fb3;
  /* SDadc.vhd:67:36  */
  assign n1225 = {{1{sd2[21]}}, sd2}; // sext
  /* SDadc.vhd:67:34  */
  assign n1226 = n1224 + n1225;
  /* SDadc.vhd:68:31  */
  assign n1227 = sd3[22]; // extract
  /* SDadc.vhd:68:24  */
  assign n1228 = ~n1227;
  /* SDadc.vhd:64:5  */
  always @(posedge clk or posedge reset)
    if (reset)
      n1242 <= 1'b0;
    else
      n1242 <= n1228;
  /* SDadc.vhd:64:5  */
  always @(posedge clk or posedge reset)
    if (reset)
      n1243 <= 20'b00000000000000000000;
    else
      n1243 <= n1220;
  /* SDadc.vhd:64:5  */
  always @(posedge clk or posedge reset)
    if (reset)
      n1244 <= 22'b0000000000000000000000;
    else
      n1244 <= n1223;
  /* SDadc.vhd:64:5  */
  always @(posedge clk or posedge reset)
    if (reset)
      n1245 <= 23'b00000000000000000000000;
    else
      n1245 <= n1226;
endmodule

module filter_Bbehavioral_26_13_1_4_5
  (input  clk,
   input  reset,
   input  [3:0] res,
   input  [10:0] fc,
   input  [13:0] fltin,
   output [14:0] lpo,
   output [14:0] bpo,
   output [14:0] hpo);
  wire [14:0] hpnd;
  wire [26:0] int1;
  wire [26:0] int2;
  wire [38:0] lp;
  wire [38:0] bp;
  wire [26:0] hp;
  wire [30:0] q;
  wire [11:0] fcs;
  wire [10:0] fco;
  wire [20:0] fsum;
  wire [6:0] rsum;
  wire [10:0] n1074;
  wire [20:0] n1075;
  wire [20:0] n1076;
  wire [20:0] n1077;
  wire [20:0] n1078;
  wire [3:0] n1079;
  wire [6:0] n1080;
  wire [6:0] n1081;
  wire [6:0] n1082;
  wire [6:0] n1083;
  wire [10:0] n1091;
  wire [11:0] n1093;
  wire [11:0] n1096;
  wire [10:0] n1097;
  wire n1098;
  wire n1099;
  wire [10:0] n1100;
  wire [38:0] n1102;
  wire [38:0] n1103;
  wire [38:0] n1104;
  wire [38:0] n1105;
  wire [38:0] n1106;
  wire [38:0] n1107;
  wire [24:0] n1108;
  wire [3:0] n1109;
  wire [3:0] n1110;
  wire [4:0] n1111;
  wire [4:0] n1113;
  wire [30:0] n1114;
  wire [30:0] n1115;
  wire [30:0] n1116;
  wire [26:0] n1117;
  wire [26:0] n1118;
  wire [26:0] n1119;
  wire [24:0] n1120;
  wire [26:0] n1121;
  wire [26:0] n1122;
  wire [26:0] n1126;
  wire [24:0] n1127;
  wire [26:0] n1128;
  wire [26:0] n1129;
  wire n1130;
  wire n1131;
  wire n1132;
  wire n1133;
  wire n1134;
  wire n1135;
  wire n1136;
  wire n1137;
  wire [14:0] n1138;
  wire [14:0] n1140;
  wire [14:0] n1142;
  wire n1143;
  wire n1144;
  wire n1145;
  wire n1146;
  wire n1147;
  wire n1148;
  wire n1149;
  wire n1150;
  wire [14:0] n1151;
  wire [14:0] n1153;
  wire [14:0] n1155;
  wire n1156;
  wire n1157;
  wire n1158;
  wire n1159;
  wire n1160;
  wire n1161;
  wire n1162;
  wire n1163;
  wire [14:0] n1164;
  wire [14:0] n1166;
  wire [14:0] n1168;
  reg [14:0] n1188;
  reg [14:0] n1189;
  reg [14:0] n1190;
  reg [14:0] n1191;
  reg [26:0] n1192;
  reg [26:0] n1193;
  reg [20:0] n1194;
  reg [6:0] n1195;
  assign lpo = n1188; //(module output)
  assign bpo = n1189; //(module output)
  assign hpo = n1190; //(module output)
  /* Filter.vhd:39:8  */
  assign hpnd = n1191; // (signal)
  /* Filter.vhd:41:8  */
  assign int1 = n1192; // (signal)
  /* Filter.vhd:42:8  */
  assign int2 = n1193; // (signal)
  /* Filter.vhd:43:8  */
  assign lp = n1104; // (signal)
  /* Filter.vhd:44:8  */
  assign bp = n1107; // (signal)
  /* Filter.vhd:45:8  */
  assign hp = n1122; // (signal)
  /* Filter.vhd:46:8  */
  assign q = n1116; // (signal)
  /* Filter.vhd:47:8  */
  assign fcs = n1096; // (signal)
  /* Filter.vhd:48:8  */
  assign fco = n1100; // (signal)
  /* Filter.vhd:49:8  */
  assign fsum = n1194; // (signal)
  /* Filter.vhd:50:8  */
  assign rsum = n1195; // (signal)
  /* Filter.vhd:60:28  */
  assign n1074 = fsum[20:10]; // extract
  /* Filter.vhd:60:22  */
  assign n1075 = {10'b0, n1074};  //  uext
  /* Filter.vhd:60:22  */
  assign n1076 = fsum - n1075;
  /* Filter.vhd:60:60  */
  assign n1077 = {10'b0, fc};  //  uext
  /* Filter.vhd:60:60  */
  assign n1078 = n1076 + n1077;
  /* Filter.vhd:61:28  */
  assign n1079 = rsum[6:3]; // extract
  /* Filter.vhd:61:22  */
  assign n1080 = {3'b0, n1079};  //  uext
  /* Filter.vhd:61:22  */
  assign n1081 = rsum - n1080;
  /* Filter.vhd:61:59  */
  assign n1082 = {3'b0, res};  //  uext
  /* Filter.vhd:61:59  */
  assign n1083 = n1081 + n1082;
  /* Filter.vhd:65:19  */
  assign n1091 = fsum[20:10]; // extract
  /* Filter.vhd:65:13  */
  assign n1093 = {1'b0, n1091};
  /* Filter.vhd:65:57  */
  assign n1096 = n1093 + 12'b000000101100;
  /* Filter.vhd:66:11  */
  assign n1097 = fcs[10:0]; // extract
  /* Filter.vhd:66:41  */
  assign n1098 = fcs[11]; // extract
  /* Filter.vhd:66:51  */
  assign n1099 = ~n1098;
  /* Filter.vhd:66:33  */
  assign n1100 = n1099 ? n1097 : 11'b11111111111;
  /* Filter.vhd:67:20  */
  assign n1102 = {{12{int2[26]}}, int2}; // sext
  /* Filter.vhd:67:20  */
  assign n1103 = {28'b0, fco};  //  uext
  /* Filter.vhd:67:20  */
  assign n1104 = $signed(n1102) * $signed(n1103); // smul
  /* Filter.vhd:68:20  */
  assign n1105 = {{12{int1[26]}}, int1}; // sext
  /* Filter.vhd:68:20  */
  assign n1106 = {28'b0, fco};  //  uext
  /* Filter.vhd:68:20  */
  assign n1107 = $signed(n1105) * $signed(n1106); // smul
  /* Filter.vhd:69:16  */
  assign n1108 = bp[37:13]; // extract
  /* Filter.vhd:69:62  */
  assign n1109 = rsum[6:3]; // extract
  /* Filter.vhd:69:54  */
  assign n1110 = ~n1109;
  /* Filter.vhd:69:100  */
  assign n1111 = {1'b0, n1110};  //  uext
  /* Filter.vhd:69:100  */
  assign n1113 = n1111 + 5'b00011;
  /* Filter.vhd:69:43  */
  assign n1114 = {{6{n1108[24]}}, n1108}; // sext
  /* Filter.vhd:69:43  */
  assign n1115 = {26'b0, n1113};  //  uext
  /* Filter.vhd:69:43  */
  assign n1116 = $signed(n1114) * $signed(n1115); // smul
  /* Filter.vhd:70:7  */
  assign n1117 = {{13{fltin[13]}}, fltin}; // sext
  /* Filter.vhd:70:36  */
  assign n1118 = q[30:4]; // extract
  /* Filter.vhd:70:29  */
  assign n1119 = n1117 + n1118;
  /* Filter.vhd:70:79  */
  assign n1120 = lp[38:14]; // extract
  /* Filter.vhd:70:73  */
  assign n1121 = {{2{n1120[24]}}, n1120}; // sext
  /* Filter.vhd:70:71  */
  assign n1122 = n1119 - n1121;
  /* Filter.vhd:83:22  */
  assign n1126 = int1 - hp;
  /* Filter.vhd:84:30  */
  assign n1127 = bp[38:14]; // extract
  /* Filter.vhd:84:24  */
  assign n1128 = {{2{n1127[24]}}, n1127}; // sext
  /* Filter.vhd:84:22  */
  assign n1129 = int2 - n1128;
  /* Filter.vhd:87:14  */
  assign n1130 = lp[29]; // extract
  /* Filter.vhd:87:40  */
  assign n1131 = lp[28]; // extract
  /* Filter.vhd:87:53  */
  assign n1132 = ~n1131;
  /* Filter.vhd:87:34  */
  assign n1133 = n1132 & n1130;
  /* Filter.vhd:89:17  */
  assign n1134 = lp[29]; // extract
  /* Filter.vhd:89:32  */
  assign n1135 = ~n1134;
  /* Filter.vhd:89:43  */
  assign n1136 = lp[28]; // extract
  /* Filter.vhd:89:37  */
  assign n1137 = n1136 & n1135;
  /* Filter.vhd:92:22  */
  assign n1138 = lp[28:14]; // extract
  /* Filter.vhd:89:9  */
  assign n1140 = n1137 ? 15'b011111111111111 : n1138;
  /* Filter.vhd:87:9  */
  assign n1142 = n1133 ? 15'b100000000000000 : n1140;
  /* Filter.vhd:95:14  */
  assign n1143 = bp[29]; // extract
  /* Filter.vhd:95:40  */
  assign n1144 = bp[28]; // extract
  /* Filter.vhd:95:53  */
  assign n1145 = ~n1144;
  /* Filter.vhd:95:34  */
  assign n1146 = n1145 & n1143;
  /* Filter.vhd:97:17  */
  assign n1147 = bp[29]; // extract
  /* Filter.vhd:97:32  */
  assign n1148 = ~n1147;
  /* Filter.vhd:97:43  */
  assign n1149 = bp[28]; // extract
  /* Filter.vhd:97:37  */
  assign n1150 = n1149 & n1148;
  /* Filter.vhd:100:22  */
  assign n1151 = bp[28:14]; // extract
  /* Filter.vhd:97:9  */
  assign n1153 = n1150 ? 15'b011111111111111 : n1151;
  /* Filter.vhd:95:9  */
  assign n1155 = n1146 ? 15'b100000000000000 : n1153;
  /* Filter.vhd:103:14  */
  assign n1156 = hp[16]; // extract
  /* Filter.vhd:103:40  */
  assign n1157 = hp[15]; // extract
  /* Filter.vhd:103:53  */
  assign n1158 = ~n1157;
  /* Filter.vhd:103:34  */
  assign n1159 = n1158 & n1156;
  /* Filter.vhd:105:17  */
  assign n1160 = hp[16]; // extract
  /* Filter.vhd:105:32  */
  assign n1161 = ~n1160;
  /* Filter.vhd:105:43  */
  assign n1162 = hp[15]; // extract
  /* Filter.vhd:105:37  */
  assign n1163 = n1162 & n1161;
  /* Filter.vhd:108:23  */
  assign n1164 = hp[15:1]; // extract
  /* Filter.vhd:105:9  */
  assign n1166 = n1163 ? 15'b011111111111111 : n1164;
  /* Filter.vhd:103:9  */
  assign n1168 = n1159 ? 15'b100000000000000 : n1166;
  /* Filter.vhd:82:5  */
  always @(posedge clk or posedge reset)
    if (reset)
      n1188 <= 15'b000000000000000;
    else
      n1188 <= n1142;
  /* Filter.vhd:82:5  */
  always @(posedge clk or posedge reset)
    if (reset)
      n1189 <= 15'b000000000000000;
    else
      n1189 <= n1155;
  /* Filter.vhd:82:5  */
  always @(posedge clk or posedge reset)
    if (reset)
      n1190 <= 15'b000000000000000;
    else
      n1190 <= hpnd;
  /* Filter.vhd:82:5  */
  always @(posedge clk or posedge reset)
    if (reset)
      n1191 <= 15'b000000000000000;
    else
      n1191 <= n1168;
  /* Filter.vhd:82:5  */
  always @(posedge clk or posedge reset)
    if (reset)
      n1192 <= 27'b000000000000000000000000000;
    else
      n1192 <= n1126;
  /* Filter.vhd:82:5  */
  always @(posedge clk or posedge reset)
    if (reset)
      n1193 <= 27'b000000000000000000000000000;
    else
      n1193 <= n1129;
  /* Filter.vhd:59:5  */
  always @(posedge clk or posedge reset)
    if (reset)
      n1194 <= 21'b000000000000000000000;
    else
      n1194 <= n1078;
  /* Filter.vhd:59:5  */
  always @(posedge clk or posedge reset)
    if (reset)
      n1195 <= 7'b0000000;
    else
      n1195 <= n1083;
endmodule

module sid6581_Bbehavioral
  (input  clk_1mhz,
   input  clk_dac,
   input  reset,
   input  cs,
   input  we,
   input  [4:0] addr,
   input  [7:0] di,
   output [7:0] \do ,
   output audio_out);
  reg [7:0] voice_1_freq_lo;
  reg [7:0] voice_1_freq_hi;
  reg [7:0] voice_1_pw_lo;
  reg [3:0] voice_1_pw_hi;
  reg [7:0] voice_1_control;
  reg [7:0] voice_1_att_dec;
  reg [7:0] voice_1_sus_rel;
  reg [7:0] voice_2_freq_lo;
  reg [7:0] voice_2_freq_hi;
  reg [7:0] voice_2_pw_lo;
  reg [3:0] voice_2_pw_hi;
  reg [7:0] voice_2_control;
  reg [7:0] voice_2_att_dec;
  reg [7:0] voice_2_sus_rel;
  reg [7:0] voice_3_freq_lo;
  reg [7:0] voice_3_freq_hi;
  reg [7:0] voice_3_pw_lo;
  reg [3:0] voice_3_pw_hi;
  reg [7:0] voice_3_control;
  reg [7:0] voice_3_att_dec;
  reg [7:0] voice_3_sus_rel;
  reg [7:0] filter_fc_lo;
  reg [7:0] filter_fc_hi;
  reg [7:0] filter_res_filt;
  reg [7:0] filter_mode_vol;
  reg [7:0] misc_potx;
  reg [7:0] misc_poty;
  reg [7:0] misc_osc3_random;
  reg [7:0] misc_env3;
  reg [7:0] do_buf;
  reg [11:0] voice_1;
  reg [11:0] voice_2;
  reg [11:0] voice_3;
  reg [15:0] vmixed;
  reg [20:0] vvolume;
  reg voice_1_pa_msb;
  reg voice_2_pa_msb;
  reg voice_3_pa_msb;
  reg [14:0] lpf;
  reg [14:0] bpf;
  reg [14:0] hpf;
  reg [10:0] fcut;
  reg [13:0] mix2flt;
  reg [13:0] fltmixi;
  wire [14:0] \biquadfilter.lpo ;
  wire [14:0] \biquadfilter.bpo ;
  wire [14:0] \biquadfilter.hpo ;
  wire [3:0] n569;
  wire \digital_to_analog.dac ;
  wire [15:0] n573;
  wire \sid_voice_1.pa_msb_out ;
  wire [7:0] \sid_voice_1.osc ;
  wire [7:0] \sid_voice_1.env ;
  wire [11:0] \sid_voice_1.voice ;
  wire \sid_voice_2.pa_msb_out ;
  wire [7:0] \sid_voice_2.osc ;
  wire [7:0] \sid_voice_2.env ;
  wire [11:0] \sid_voice_2.voice ;
  wire \sid_voice_3.pa_msb_out ;
  wire [7:0] \sid_voice_3.osc ;
  wire [7:0] \sid_voice_3.env ;
  wire [11:0] \sid_voice_3.voice ;
  wire [2:0] n587;
  wire [10:0] n588;
  wire n589;
  wire n590;
  wire n591;
  wire n592;
  wire n593;
  wire n594;
  wire n595;
  wire n596;
  wire n597;
  wire n598;
  wire n599;
  wire n600;
  wire [11:0] n601;
  wire [11:0] n602;
  wire [13:0] n603;
  wire n604;
  wire n605;
  wire n606;
  wire n607;
  wire n608;
  wire n609;
  wire n610;
  wire n611;
  wire n612;
  wire n613;
  wire n614;
  wire n615;
  wire [11:0] n616;
  wire [11:0] n617;
  wire [13:0] n618;
  wire [13:0] n619;
  wire n620;
  wire n621;
  wire n622;
  wire n623;
  wire n624;
  wire n625;
  wire n626;
  wire n627;
  wire n628;
  wire n629;
  wire n630;
  wire n631;
  wire [11:0] n632;
  wire [11:0] n633;
  wire [13:0] n634;
  wire [13:0] n635;
  wire n636;
  wire n637;
  wire n638;
  wire n639;
  wire n640;
  wire n641;
  wire n642;
  wire n643;
  wire n644;
  wire n645;
  wire n646;
  wire n647;
  wire n648;
  wire n649;
  wire n650;
  wire n651;
  wire n652;
  wire n653;
  wire n654;
  wire n655;
  wire n656;
  wire n657;
  wire n658;
  wire n659;
  wire [11:0] n660;
  wire [11:0] n661;
  wire [15:0] n662;
  wire n663;
  wire n664;
  wire n665;
  wire n666;
  wire n667;
  wire n668;
  wire n669;
  wire n670;
  wire n671;
  wire n672;
  wire n673;
  wire n674;
  wire n675;
  wire n676;
  wire n677;
  wire n678;
  wire n679;
  wire n680;
  wire n681;
  wire n682;
  wire n683;
  wire n684;
  wire n685;
  wire n686;
  wire [11:0] n687;
  wire [11:0] n688;
  wire [15:0] n689;
  wire [15:0] n690;
  wire n691;
  wire n692;
  wire n693;
  wire n694;
  wire n695;
  wire n696;
  wire n697;
  wire n698;
  wire n699;
  wire n700;
  wire n701;
  wire n702;
  wire n703;
  wire n704;
  wire n705;
  wire n706;
  wire n707;
  wire n708;
  wire n709;
  wire n710;
  wire n711;
  wire n712;
  wire n713;
  wire n714;
  wire n715;
  wire n716;
  wire n717;
  wire n718;
  wire n719;
  wire n720;
  wire n721;
  wire n722;
  wire n723;
  wire n724;
  wire n725;
  wire n726;
  wire n727;
  wire n728;
  wire n729;
  wire n730;
  wire n731;
  wire n732;
  wire n733;
  wire n734;
  wire n735;
  wire n736;
  wire n737;
  wire n738;
  wire n739;
  wire n740;
  wire n741;
  wire n742;
  wire n743;
  wire n744;
  wire n745;
  wire n746;
  wire n747;
  wire n748;
  wire n749;
  wire n750;
  wire [11:0] n751;
  wire [11:0] n752;
  wire [15:0] n753;
  wire [15:0] n754;
  wire n755;
  wire n756;
  wire n757;
  wire n758;
  wire n759;
  wire n760;
  wire n761;
  wire n762;
  wire n763;
  wire n764;
  wire n765;
  wire n766;
  wire n767;
  wire n768;
  wire n769;
  wire [14:0] n770;
  wire [14:0] n771;
  wire [15:0] n772;
  wire [15:0] n773;
  wire n774;
  wire n775;
  wire n776;
  wire n777;
  wire n778;
  wire n779;
  wire n780;
  wire n781;
  wire n782;
  wire n783;
  wire n784;
  wire n785;
  wire n786;
  wire n787;
  wire n788;
  wire [14:0] n789;
  wire [14:0] n790;
  wire [15:0] n791;
  wire [15:0] n792;
  wire n793;
  wire n794;
  wire n795;
  wire n796;
  wire n797;
  wire n798;
  wire n799;
  wire n800;
  wire n801;
  wire n802;
  wire n803;
  wire n804;
  wire n805;
  wire n806;
  wire n807;
  wire [14:0] n808;
  wire [14:0] n809;
  wire [15:0] n810;
  wire [15:0] n811;
  wire [15:0] n813;
  wire [3:0] n814;
  wire [4:0] n816;
  wire [20:0] n817;
  wire [20:0] n818;
  wire [20:0] n819;
  wire n823;
  wire n825;
  wire n827;
  wire [3:0] n828;
  wire n830;
  wire n832;
  wire n834;
  wire n836;
  wire n838;
  wire n840;
  wire n842;
  wire [3:0] n843;
  wire n845;
  wire n847;
  wire n849;
  wire n851;
  wire n853;
  wire n855;
  wire n857;
  wire [3:0] n858;
  wire n860;
  wire n862;
  wire n864;
  wire n866;
  wire n868;
  wire n870;
  wire n872;
  wire n874;
  wire [24:0] n875;
  reg [7:0] n876;
  reg [7:0] n877;
  reg [7:0] n878;
  reg [3:0] n879;
  reg [7:0] n880;
  reg [7:0] n881;
  reg [7:0] n882;
  reg [7:0] n883;
  reg [7:0] n884;
  reg [7:0] n885;
  reg [3:0] n886;
  reg [7:0] n887;
  reg [7:0] n888;
  reg [7:0] n889;
  reg [7:0] n890;
  reg [7:0] n891;
  reg [7:0] n892;
  reg [3:0] n893;
  reg [7:0] n894;
  reg [7:0] n895;
  reg [7:0] n896;
  reg [7:0] n897;
  reg [7:0] n898;
  reg [7:0] n899;
  reg [7:0] n900;
  wire n902;
  wire n904;
  wire n906;
  wire n908;
  wire [3:0] n909;
  reg [7:0] n910;
  wire [7:0] n911;
  wire [7:0] n912;
  wire [7:0] n913;
  wire [3:0] n914;
  wire [7:0] n915;
  wire [7:0] n916;
  wire [7:0] n917;
  wire [7:0] n918;
  wire [7:0] n919;
  wire [7:0] n920;
  wire [3:0] n921;
  wire [7:0] n922;
  wire [7:0] n923;
  wire [7:0] n924;
  wire [7:0] n925;
  wire [7:0] n926;
  wire [7:0] n927;
  wire [3:0] n928;
  wire [7:0] n929;
  wire [7:0] n930;
  wire [7:0] n931;
  wire [7:0] n932;
  wire [7:0] n933;
  wire [7:0] n934;
  wire [7:0] n935;
  wire [7:0] n936;
  wire n937;
  wire n938;
  wire n939;
  wire n940;
  wire n941;
  wire n942;
  wire n943;
  wire n944;
  wire n945;
  wire n946;
  wire n947;
  wire n948;
  wire n949;
  wire n950;
  wire n951;
  wire n952;
  wire n953;
  wire n954;
  wire n955;
  wire n956;
  wire n957;
  wire n958;
  wire n959;
  wire n960;
  wire n961;
  wire [7:0] n962;
  wire [7:0] n964;
  wire [7:0] n966;
  wire [7:0] n968;
  wire [3:0] n970;
  wire [7:0] n972;
  wire [7:0] n974;
  wire [7:0] n976;
  wire [7:0] n978;
  wire [7:0] n980;
  wire [7:0] n982;
  wire [3:0] n984;
  wire [7:0] n986;
  wire [7:0] n988;
  wire [7:0] n990;
  wire [7:0] n992;
  wire [7:0] n994;
  wire [7:0] n996;
  wire [3:0] n998;
  wire [7:0] n1000;
  wire [7:0] n1002;
  wire [7:0] n1004;
  wire [7:0] n1006;
  wire [7:0] n1008;
  wire [7:0] n1010;
  wire [7:0] n1012;
  wire [7:0] n1014;
  reg [7:0] n1042;
  reg [7:0] n1043;
  reg [7:0] n1044;
  reg [3:0] n1045;
  reg [7:0] n1046;
  reg [7:0] n1047;
  reg [7:0] n1048;
  reg [7:0] n1049;
  reg [7:0] n1050;
  reg [7:0] n1051;
  reg [3:0] n1052;
  reg [7:0] n1053;
  reg [7:0] n1054;
  reg [7:0] n1055;
  reg [7:0] n1056;
  reg [7:0] n1057;
  reg [7:0] n1058;
  reg [3:0] n1059;
  reg [7:0] n1060;
  reg [7:0] n1061;
  reg [7:0] n1062;
  reg [7:0] n1063;
  reg [7:0] n1064;
  reg [7:0] n1065;
  reg [7:0] n1066;
  reg [7:0] n1067;
  assign \do  = do_buf; //(module output)
  assign audio_out = \digital_to_analog.dac ; //(module output)
  /* sid6581.vhd:69:8  */
  always @*
    voice_1_freq_lo = n1042; // (isignal)
  initial
    voice_1_freq_lo = 8'b00000000;
  /* sid6581.vhd:70:8  */
  always @*
    voice_1_freq_hi = n1043; // (isignal)
  initial
    voice_1_freq_hi = 8'b00000000;
  /* sid6581.vhd:71:8  */
  always @*
    voice_1_pw_lo = n1044; // (isignal)
  initial
    voice_1_pw_lo = 8'b00000000;
  /* sid6581.vhd:72:8  */
  always @*
    voice_1_pw_hi = n1045; // (isignal)
  initial
    voice_1_pw_hi = 4'b0000;
  /* sid6581.vhd:73:8  */
  always @*
    voice_1_control = n1046; // (isignal)
  initial
    voice_1_control = 8'b00000000;
  /* sid6581.vhd:74:8  */
  always @*
    voice_1_att_dec = n1047; // (isignal)
  initial
    voice_1_att_dec = 8'b00000000;
  /* sid6581.vhd:75:8  */
  always @*
    voice_1_sus_rel = n1048; // (isignal)
  initial
    voice_1_sus_rel = 8'b00000000;
  /* sid6581.vhd:79:8  */
  always @*
    voice_2_freq_lo = n1049; // (isignal)
  initial
    voice_2_freq_lo = 8'b00000000;
  /* sid6581.vhd:80:8  */
  always @*
    voice_2_freq_hi = n1050; // (isignal)
  initial
    voice_2_freq_hi = 8'b00000000;
  /* sid6581.vhd:81:8  */
  always @*
    voice_2_pw_lo = n1051; // (isignal)
  initial
    voice_2_pw_lo = 8'b00000000;
  /* sid6581.vhd:82:8  */
  always @*
    voice_2_pw_hi = n1052; // (isignal)
  initial
    voice_2_pw_hi = 4'b0000;
  /* sid6581.vhd:83:8  */
  always @*
    voice_2_control = n1053; // (isignal)
  initial
    voice_2_control = 8'b00000000;
  /* sid6581.vhd:84:8  */
  always @*
    voice_2_att_dec = n1054; // (isignal)
  initial
    voice_2_att_dec = 8'b00000000;
  /* sid6581.vhd:85:8  */
  always @*
    voice_2_sus_rel = n1055; // (isignal)
  initial
    voice_2_sus_rel = 8'b00000000;
  /* sid6581.vhd:89:8  */
  always @*
    voice_3_freq_lo = n1056; // (isignal)
  initial
    voice_3_freq_lo = 8'b00000000;
  /* sid6581.vhd:90:8  */
  always @*
    voice_3_freq_hi = n1057; // (isignal)
  initial
    voice_3_freq_hi = 8'b00000000;
  /* sid6581.vhd:91:8  */
  always @*
    voice_3_pw_lo = n1058; // (isignal)
  initial
    voice_3_pw_lo = 8'b00000000;
  /* sid6581.vhd:92:8  */
  always @*
    voice_3_pw_hi = n1059; // (isignal)
  initial
    voice_3_pw_hi = 4'b0000;
  /* sid6581.vhd:93:8  */
  always @*
    voice_3_control = n1060; // (isignal)
  initial
    voice_3_control = 8'b00000000;
  /* sid6581.vhd:94:8  */
  always @*
    voice_3_att_dec = n1061; // (isignal)
  initial
    voice_3_att_dec = 8'b00000000;
  /* sid6581.vhd:95:8  */
  always @*
    voice_3_sus_rel = n1062; // (isignal)
  initial
    voice_3_sus_rel = 8'b00000000;
  /* sid6581.vhd:97:8  */
  always @*
    filter_fc_lo = n1063; // (isignal)
  initial
    filter_fc_lo = 8'b00000000;
  /* sid6581.vhd:98:8  */
  always @*
    filter_fc_hi = n1064; // (isignal)
  initial
    filter_fc_hi = 8'b00000000;
  /* sid6581.vhd:99:8  */
  always @*
    filter_res_filt = n1065; // (isignal)
  initial
    filter_res_filt = 8'b00000000;
  /* sid6581.vhd:100:8  */
  always @*
    filter_mode_vol = n1066; // (isignal)
  initial
    filter_mode_vol = 8'b00000000;
  /* sid6581.vhd:102:8  */
  always @*
    misc_potx = 8'b00000000; // (isignal)
  initial
    misc_potx = 8'b00000000;
  /* sid6581.vhd:103:8  */
  always @*
    misc_poty = 8'b00000000; // (isignal)
  initial
    misc_poty = 8'b00000000;
  /* sid6581.vhd:104:8  */
  always @*
    misc_osc3_random = \sid_voice_3.osc ; // (isignal)
  initial
    misc_osc3_random = 8'b00000000;
  /* sid6581.vhd:105:8  */
  always @*
    misc_env3 = \sid_voice_3.env ; // (isignal)
  initial
    misc_env3 = 8'b00000000;
  /* sid6581.vhd:107:8  */
  always @*
    do_buf = n1067; // (isignal)
  initial
    do_buf = 8'b00000000;
  /* sid6581.vhd:109:8  */
  always @*
    voice_1 = \sid_voice_1.voice ; // (isignal)
  initial
    voice_1 = 12'b000000000000;
  /* sid6581.vhd:110:8  */
  always @*
    voice_2 = \sid_voice_2.voice ; // (isignal)
  initial
    voice_2 = 12'b000000000000;
  /* sid6581.vhd:111:8  */
  always @*
    voice_3 = \sid_voice_3.voice ; // (isignal)
  initial
    voice_3 = 12'b000000000000;
  /* sid6581.vhd:112:8  */
  always @*
    vmixed = n813; // (isignal)
  initial
    vmixed = 16'b0000000000000000;
  /* sid6581.vhd:113:8  */
  always @*
    vvolume = n819; // (isignal)
  initial
    vvolume = 21'b000000000000000000000;
  /* sid6581.vhd:115:8  */
  always @*
    voice_1_pa_msb = \sid_voice_1.pa_msb_out ; // (isignal)
  initial
    voice_1_pa_msb = 1'b0;
  /* sid6581.vhd:116:8  */
  always @*
    voice_2_pa_msb = \sid_voice_2.pa_msb_out ; // (isignal)
  initial
    voice_2_pa_msb = 1'b0;
  /* sid6581.vhd:117:8  */
  always @*
    voice_3_pa_msb = \sid_voice_3.pa_msb_out ; // (isignal)
  initial
    voice_3_pa_msb = 1'b0;
  /* sid6581.vhd:119:8  */
  always @*
    lpf = \biquadfilter.lpo ; // (isignal)
  initial
    lpf = 15'b000000000000000;
  /* sid6581.vhd:120:8  */
  always @*
    bpf = \biquadfilter.bpo ; // (isignal)
  initial
    bpf = 15'b000000000000000;
  /* sid6581.vhd:121:8  */
  always @*
    hpf = \biquadfilter.hpo ; // (isignal)
  initial
    hpf = 15'b000000000000000;
  /* sid6581.vhd:122:8  */
  always @*
    fcut = n588; // (isignal)
  initial
    fcut = 11'b00000000000;
  /* sid6581.vhd:123:8  */
  always @*
    mix2flt = fltmixi; // (isignal)
  initial
    mix2flt = 14'b00000000000000;
  /* sid6581.vhd:124:8  */
  always @*
    fltmixi = n635; // (isignal)
  initial
    fltmixi = 14'b00000000000000;
  /* sid6581.vhd:141:9  */
  filter_Bbehavioral_26_13_1_4_5 biquadfilter (
    .clk(clk_1mhz),
    .reset(reset),
    .res(n569),
    .fc(fcut),
    .fltin(mix2flt),
    .lpo(\biquadfilter.lpo ),
    .bpo(\biquadfilter.bpo ),
    .hpo(\biquadfilter.hpo ));
  /* sid6581.vhd:144:47  */
  assign n569 = filter_res_filt[7:4]; // extract
  /* sid6581.vhd:151:9  */
  sdadc_Bbehavioral_15 digital_to_analog (
    .clk(clk_dac),
    .reset(reset),
    .data(n573),
    .dac(\digital_to_analog.dac ));
  /* sid6581.vhd:155:59  */
  assign n573 = vvolume[18:3]; // extract
  /* sid6581.vhd:183:9  */
  sid_voice_Bbehavioral sid_voice_1 (
    .clk_1mhz(clk_1mhz),
    .reset(reset),
    .freq_lo(voice_1_freq_lo),
    .freq_hi(voice_1_freq_hi),
    .pw_lo(voice_1_pw_lo),
    .pw_hi(voice_1_pw_hi),
    .control(voice_1_control),
    .att_dec(voice_1_att_dec),
    .sus_rel(voice_1_sus_rel),
    .pa_msb_in(voice_3_pa_msb),
    .pa_msb_out(\sid_voice_1.pa_msb_out ),
    .osc(),
    .env(),
    .voice(\sid_voice_1.voice ));
  /* sid6581.vhd:201:9  */
  sid_voice_Bbehavioral sid_voice_2 (
    .clk_1mhz(clk_1mhz),
    .reset(reset),
    .freq_lo(voice_2_freq_lo),
    .freq_hi(voice_2_freq_hi),
    .pw_lo(voice_2_pw_lo),
    .pw_hi(voice_2_pw_hi),
    .control(voice_2_control),
    .att_dec(voice_2_att_dec),
    .sus_rel(voice_2_sus_rel),
    .pa_msb_in(voice_1_pa_msb),
    .pa_msb_out(\sid_voice_2.pa_msb_out ),
    .osc(),
    .env(),
    .voice(\sid_voice_2.voice ));
  /* sid6581.vhd:219:9  */
  sid_voice_Bbehavioral sid_voice_3 (
    .clk_1mhz(clk_1mhz),
    .reset(reset),
    .freq_lo(voice_3_freq_lo),
    .freq_hi(voice_3_freq_hi),
    .pw_lo(voice_3_pw_lo),
    .pw_hi(voice_3_pw_hi),
    .control(voice_3_control),
    .att_dec(voice_3_att_dec),
    .sus_rel(voice_3_sus_rel),
    .pa_msb_in(voice_2_pa_msb),
    .pa_msb_out(\sid_voice_3.pa_msb_out ),
    .osc(\sid_voice_3.osc ),
    .env(\sid_voice_3.env ),
    .voice(\sid_voice_3.voice ));
  /* sid6581.vhd:241:37  */
  assign n587 = filter_fc_lo[2:0]; // extract
  /* sid6581.vhd:241:23  */
  assign n588 = {filter_fc_hi, n587};
  /* sid6581.vhd:133:17  */
  assign n589 = filter_res_filt[0]; // extract
  /* sid6581.vhd:133:17  */
  assign n590 = filter_res_filt[0]; // extract
  /* sid6581.vhd:133:17  */
  assign n591 = filter_res_filt[0]; // extract
  /* sid6581.vhd:133:17  */
  assign n592 = filter_res_filt[0]; // extract
  /* sid6581.vhd:133:17  */
  assign n593 = filter_res_filt[0]; // extract
  /* sid6581.vhd:133:17  */
  assign n594 = filter_res_filt[0]; // extract
  /* sid6581.vhd:133:17  */
  assign n595 = filter_res_filt[0]; // extract
  /* sid6581.vhd:133:17  */
  assign n596 = filter_res_filt[0]; // extract
  /* sid6581.vhd:133:17  */
  assign n597 = filter_res_filt[0]; // extract
  /* sid6581.vhd:133:17  */
  assign n598 = filter_res_filt[0]; // extract
  /* sid6581.vhd:133:17  */
  assign n599 = filter_res_filt[0]; // extract
  /* sid6581.vhd:133:17  */
  assign n600 = filter_res_filt[0]; // extract
  /* sid6581.vhd:244:34  */
  assign n601 = {n600, n599, n598, n597, n596, n595, n594, n593, n592, n591, n590, n589};
  /* sid6581.vhd:244:57  */
  assign n602 = n601 & voice_1;
  /* sid6581.vhd:244:20  */
  assign n603 = {{2{n602[11]}}, n602}; // sext
  /* sid6581.vhd:132:17  */
  assign n604 = filter_res_filt[1]; // extract
  /* sid6581.vhd:132:17  */
  assign n605 = filter_res_filt[1]; // extract
  /* sid6581.vhd:132:17  */
  assign n606 = filter_res_filt[1]; // extract
  /* sid6581.vhd:132:17  */
  assign n607 = filter_res_filt[1]; // extract
  /* sid6581.vhd:132:17  */
  assign n608 = filter_res_filt[1]; // extract
  /* sid6581.vhd:132:17  */
  assign n609 = filter_res_filt[1]; // extract
  /* sid6581.vhd:132:17  */
  assign n610 = filter_res_filt[1]; // extract
  /* sid6581.vhd:132:17  */
  assign n611 = filter_res_filt[1]; // extract
  /* sid6581.vhd:132:17  */
  assign n612 = filter_res_filt[1]; // extract
  /* sid6581.vhd:132:17  */
  assign n613 = filter_res_filt[1]; // extract
  /* sid6581.vhd:132:17  */
  assign n614 = filter_res_filt[1]; // extract
  /* sid6581.vhd:132:17  */
  assign n615 = filter_res_filt[1]; // extract
  /* sid6581.vhd:245:26  */
  assign n616 = {n615, n614, n613, n612, n611, n610, n609, n608, n607, n606, n605, n604};
  /* sid6581.vhd:245:49  */
  assign n617 = n616 & voice_2;
  /* sid6581.vhd:245:12  */
  assign n618 = {{2{n617[11]}}, n617}; // sext
  /* sid6581.vhd:244:87  */
  assign n619 = n603 + n618;
  /* sid6581.vhd:131:17  */
  assign n620 = filter_res_filt[2]; // extract
  /* sid6581.vhd:131:17  */
  assign n621 = filter_res_filt[2]; // extract
  /* sid6581.vhd:131:17  */
  assign n622 = filter_res_filt[2]; // extract
  /* sid6581.vhd:131:17  */
  assign n623 = filter_res_filt[2]; // extract
  /* sid6581.vhd:131:17  */
  assign n624 = filter_res_filt[2]; // extract
  /* sid6581.vhd:131:17  */
  assign n625 = filter_res_filt[2]; // extract
  /* sid6581.vhd:131:17  */
  assign n626 = filter_res_filt[2]; // extract
  /* sid6581.vhd:131:17  */
  assign n627 = filter_res_filt[2]; // extract
  /* sid6581.vhd:131:17  */
  assign n628 = filter_res_filt[2]; // extract
  /* sid6581.vhd:131:17  */
  assign n629 = filter_res_filt[2]; // extract
  /* sid6581.vhd:131:17  */
  assign n630 = filter_res_filt[2]; // extract
  /* sid6581.vhd:131:17  */
  assign n631 = filter_res_filt[2]; // extract
  /* sid6581.vhd:246:26  */
  assign n632 = {n631, n630, n629, n628, n627, n626, n625, n624, n623, n622, n621, n620};
  /* sid6581.vhd:246:49  */
  assign n633 = n632 & voice_3;
  /* sid6581.vhd:246:12  */
  assign n634 = {{2{n633[11]}}, n633}; // sext
  /* sid6581.vhd:245:79  */
  assign n635 = n619 + n634;
  /* sid6581.vhd:133:17  */
  assign n636 = filter_res_filt[0]; // extract
  /* sid6581.vhd:250:42  */
  assign n637 = ~n636;
  /* sid6581.vhd:133:17  */
  assign n638 = filter_res_filt[0]; // extract
  /* sid6581.vhd:250:42  */
  assign n639 = ~n638;
  /* sid6581.vhd:133:17  */
  assign n640 = filter_res_filt[0]; // extract
  /* sid6581.vhd:250:42  */
  assign n641 = ~n640;
  /* sid6581.vhd:133:17  */
  assign n642 = filter_res_filt[0]; // extract
  /* sid6581.vhd:250:42  */
  assign n643 = ~n642;
  /* sid6581.vhd:133:17  */
  assign n644 = filter_res_filt[0]; // extract
  /* sid6581.vhd:250:42  */
  assign n645 = ~n644;
  /* sid6581.vhd:133:17  */
  assign n646 = filter_res_filt[0]; // extract
  /* sid6581.vhd:250:42  */
  assign n647 = ~n646;
  /* sid6581.vhd:133:17  */
  assign n648 = filter_res_filt[0]; // extract
  /* sid6581.vhd:250:42  */
  assign n649 = ~n648;
  /* sid6581.vhd:133:17  */
  assign n650 = filter_res_filt[0]; // extract
  /* sid6581.vhd:250:42  */
  assign n651 = ~n650;
  /* sid6581.vhd:133:17  */
  assign n652 = filter_res_filt[0]; // extract
  /* sid6581.vhd:250:42  */
  assign n653 = ~n652;
  /* sid6581.vhd:133:17  */
  assign n654 = filter_res_filt[0]; // extract
  /* sid6581.vhd:250:42  */
  assign n655 = ~n654;
  /* sid6581.vhd:133:17  */
  assign n656 = filter_res_filt[0]; // extract
  /* sid6581.vhd:250:42  */
  assign n657 = ~n656;
  /* sid6581.vhd:133:17  */
  assign n658 = filter_res_filt[0]; // extract
  /* sid6581.vhd:250:42  */
  assign n659 = ~n658;
  /* sid6581.vhd:250:26  */
  assign n660 = {n659, n657, n655, n653, n651, n649, n647, n645, n643, n641, n639, n637};
  /* sid6581.vhd:250:66  */
  assign n661 = n660 & voice_1;
  /* sid6581.vhd:250:12  */
  assign n662 = {{4{n661[11]}}, n661}; // sext
  /* sid6581.vhd:132:17  */
  assign n663 = filter_res_filt[1]; // extract
  /* sid6581.vhd:251:42  */
  assign n664 = ~n663;
  /* sid6581.vhd:132:17  */
  assign n665 = filter_res_filt[1]; // extract
  /* sid6581.vhd:251:42  */
  assign n666 = ~n665;
  /* sid6581.vhd:132:17  */
  assign n667 = filter_res_filt[1]; // extract
  /* sid6581.vhd:251:42  */
  assign n668 = ~n667;
  /* sid6581.vhd:132:17  */
  assign n669 = filter_res_filt[1]; // extract
  /* sid6581.vhd:251:42  */
  assign n670 = ~n669;
  /* sid6581.vhd:132:17  */
  assign n671 = filter_res_filt[1]; // extract
  /* sid6581.vhd:251:42  */
  assign n672 = ~n671;
  /* sid6581.vhd:132:17  */
  assign n673 = filter_res_filt[1]; // extract
  /* sid6581.vhd:251:42  */
  assign n674 = ~n673;
  /* sid6581.vhd:132:17  */
  assign n675 = filter_res_filt[1]; // extract
  /* sid6581.vhd:251:42  */
  assign n676 = ~n675;
  /* sid6581.vhd:132:17  */
  assign n677 = filter_res_filt[1]; // extract
  /* sid6581.vhd:251:42  */
  assign n678 = ~n677;
  /* sid6581.vhd:132:17  */
  assign n679 = filter_res_filt[1]; // extract
  /* sid6581.vhd:251:42  */
  assign n680 = ~n679;
  /* sid6581.vhd:132:17  */
  assign n681 = filter_res_filt[1]; // extract
  /* sid6581.vhd:251:42  */
  assign n682 = ~n681;
  /* sid6581.vhd:132:17  */
  assign n683 = filter_res_filt[1]; // extract
  /* sid6581.vhd:251:42  */
  assign n684 = ~n683;
  /* sid6581.vhd:132:17  */
  assign n685 = filter_res_filt[1]; // extract
  /* sid6581.vhd:251:42  */
  assign n686 = ~n685;
  /* sid6581.vhd:251:26  */
  assign n687 = {n686, n684, n682, n680, n678, n676, n674, n672, n670, n668, n666, n664};
  /* sid6581.vhd:251:66  */
  assign n688 = n687 & voice_2;
  /* sid6581.vhd:251:12  */
  assign n689 = {{4{n688[11]}}, n688}; // sext
  /* sid6581.vhd:250:95  */
  assign n690 = n662 + n689;
  /* sid6581.vhd:131:17  */
  assign n691 = filter_res_filt[2]; // extract
  /* sid6581.vhd:252:42  */
  assign n692 = ~n691;
  /* sid6581.vhd:135:17  */
  assign n693 = filter_mode_vol[7]; // extract
  /* sid6581.vhd:252:56  */
  assign n694 = ~n693;
  /* sid6581.vhd:252:52  */
  assign n695 = n692 & n694;
  /* sid6581.vhd:131:17  */
  assign n696 = filter_res_filt[2]; // extract
  /* sid6581.vhd:252:42  */
  assign n697 = ~n696;
  /* sid6581.vhd:135:17  */
  assign n698 = filter_mode_vol[7]; // extract
  /* sid6581.vhd:252:56  */
  assign n699 = ~n698;
  /* sid6581.vhd:252:52  */
  assign n700 = n697 & n699;
  /* sid6581.vhd:131:17  */
  assign n701 = filter_res_filt[2]; // extract
  /* sid6581.vhd:252:42  */
  assign n702 = ~n701;
  /* sid6581.vhd:135:17  */
  assign n703 = filter_mode_vol[7]; // extract
  /* sid6581.vhd:252:56  */
  assign n704 = ~n703;
  /* sid6581.vhd:252:52  */
  assign n705 = n702 & n704;
  /* sid6581.vhd:131:17  */
  assign n706 = filter_res_filt[2]; // extract
  /* sid6581.vhd:252:42  */
  assign n707 = ~n706;
  /* sid6581.vhd:135:17  */
  assign n708 = filter_mode_vol[7]; // extract
  /* sid6581.vhd:252:56  */
  assign n709 = ~n708;
  /* sid6581.vhd:252:52  */
  assign n710 = n707 & n709;
  /* sid6581.vhd:131:17  */
  assign n711 = filter_res_filt[2]; // extract
  /* sid6581.vhd:252:42  */
  assign n712 = ~n711;
  /* sid6581.vhd:135:17  */
  assign n713 = filter_mode_vol[7]; // extract
  /* sid6581.vhd:252:56  */
  assign n714 = ~n713;
  /* sid6581.vhd:252:52  */
  assign n715 = n712 & n714;
  /* sid6581.vhd:131:17  */
  assign n716 = filter_res_filt[2]; // extract
  /* sid6581.vhd:252:42  */
  assign n717 = ~n716;
  /* sid6581.vhd:135:17  */
  assign n718 = filter_mode_vol[7]; // extract
  /* sid6581.vhd:252:56  */
  assign n719 = ~n718;
  /* sid6581.vhd:252:52  */
  assign n720 = n717 & n719;
  /* sid6581.vhd:131:17  */
  assign n721 = filter_res_filt[2]; // extract
  /* sid6581.vhd:252:42  */
  assign n722 = ~n721;
  /* sid6581.vhd:135:17  */
  assign n723 = filter_mode_vol[7]; // extract
  /* sid6581.vhd:252:56  */
  assign n724 = ~n723;
  /* sid6581.vhd:252:52  */
  assign n725 = n722 & n724;
  /* sid6581.vhd:131:17  */
  assign n726 = filter_res_filt[2]; // extract
  /* sid6581.vhd:252:42  */
  assign n727 = ~n726;
  /* sid6581.vhd:135:17  */
  assign n728 = filter_mode_vol[7]; // extract
  /* sid6581.vhd:252:56  */
  assign n729 = ~n728;
  /* sid6581.vhd:252:52  */
  assign n730 = n727 & n729;
  /* sid6581.vhd:131:17  */
  assign n731 = filter_res_filt[2]; // extract
  /* sid6581.vhd:252:42  */
  assign n732 = ~n731;
  /* sid6581.vhd:135:17  */
  assign n733 = filter_mode_vol[7]; // extract
  /* sid6581.vhd:252:56  */
  assign n734 = ~n733;
  /* sid6581.vhd:252:52  */
  assign n735 = n732 & n734;
  /* sid6581.vhd:131:17  */
  assign n736 = filter_res_filt[2]; // extract
  /* sid6581.vhd:252:42  */
  assign n737 = ~n736;
  /* sid6581.vhd:135:17  */
  assign n738 = filter_mode_vol[7]; // extract
  /* sid6581.vhd:252:56  */
  assign n739 = ~n738;
  /* sid6581.vhd:252:52  */
  assign n740 = n737 & n739;
  /* sid6581.vhd:131:17  */
  assign n741 = filter_res_filt[2]; // extract
  /* sid6581.vhd:252:42  */
  assign n742 = ~n741;
  /* sid6581.vhd:135:17  */
  assign n743 = filter_mode_vol[7]; // extract
  /* sid6581.vhd:252:56  */
  assign n744 = ~n743;
  /* sid6581.vhd:252:52  */
  assign n745 = n742 & n744;
  /* sid6581.vhd:131:17  */
  assign n746 = filter_res_filt[2]; // extract
  /* sid6581.vhd:252:42  */
  assign n747 = ~n746;
  /* sid6581.vhd:135:17  */
  assign n748 = filter_mode_vol[7]; // extract
  /* sid6581.vhd:252:56  */
  assign n749 = ~n748;
  /* sid6581.vhd:252:52  */
  assign n750 = n747 & n749;
  /* sid6581.vhd:252:26  */
  assign n751 = {n750, n745, n740, n735, n730, n725, n720, n715, n710, n705, n700, n695};
  /* sid6581.vhd:252:66  */
  assign n752 = n751 & voice_3;
  /* sid6581.vhd:252:12  */
  assign n753 = {{4{n752[11]}}, n752}; // sext
  /* sid6581.vhd:251:95  */
  assign n754 = n690 + n753;
  /* sid6581.vhd:138:17  */
  assign n755 = filter_mode_vol[4]; // extract
  /* sid6581.vhd:138:17  */
  assign n756 = filter_mode_vol[4]; // extract
  /* sid6581.vhd:138:17  */
  assign n757 = filter_mode_vol[4]; // extract
  /* sid6581.vhd:138:17  */
  assign n758 = filter_mode_vol[4]; // extract
  /* sid6581.vhd:138:17  */
  assign n759 = filter_mode_vol[4]; // extract
  /* sid6581.vhd:138:17  */
  assign n760 = filter_mode_vol[4]; // extract
  /* sid6581.vhd:138:17  */
  assign n761 = filter_mode_vol[4]; // extract
  /* sid6581.vhd:138:17  */
  assign n762 = filter_mode_vol[4]; // extract
  /* sid6581.vhd:138:17  */
  assign n763 = filter_mode_vol[4]; // extract
  /* sid6581.vhd:138:17  */
  assign n764 = filter_mode_vol[4]; // extract
  /* sid6581.vhd:138:17  */
  assign n765 = filter_mode_vol[4]; // extract
  /* sid6581.vhd:138:17  */
  assign n766 = filter_mode_vol[4]; // extract
  /* sid6581.vhd:138:17  */
  assign n767 = filter_mode_vol[4]; // extract
  /* sid6581.vhd:138:17  */
  assign n768 = filter_mode_vol[4]; // extract
  /* sid6581.vhd:138:17  */
  assign n769 = filter_mode_vol[4]; // extract
  /* sid6581.vhd:253:26  */
  assign n770 = {n769, n768, n767, n766, n765, n764, n763, n762, n761, n760, n759, n758, n757, n756, n755};
  /* sid6581.vhd:253:66  */
  assign n771 = n770 & lpf;
  /* sid6581.vhd:253:12  */
  assign n772 = {{1{n771[14]}}, n771}; // sext
  /* sid6581.vhd:252:95  */
  assign n773 = n754 + n772;
  /* sid6581.vhd:137:17  */
  assign n774 = filter_mode_vol[5]; // extract
  /* sid6581.vhd:137:17  */
  assign n775 = filter_mode_vol[5]; // extract
  /* sid6581.vhd:137:17  */
  assign n776 = filter_mode_vol[5]; // extract
  /* sid6581.vhd:137:17  */
  assign n777 = filter_mode_vol[5]; // extract
  /* sid6581.vhd:137:17  */
  assign n778 = filter_mode_vol[5]; // extract
  /* sid6581.vhd:137:17  */
  assign n779 = filter_mode_vol[5]; // extract
  /* sid6581.vhd:137:17  */
  assign n780 = filter_mode_vol[5]; // extract
  /* sid6581.vhd:137:17  */
  assign n781 = filter_mode_vol[5]; // extract
  /* sid6581.vhd:137:17  */
  assign n782 = filter_mode_vol[5]; // extract
  /* sid6581.vhd:137:17  */
  assign n783 = filter_mode_vol[5]; // extract
  /* sid6581.vhd:137:17  */
  assign n784 = filter_mode_vol[5]; // extract
  /* sid6581.vhd:137:17  */
  assign n785 = filter_mode_vol[5]; // extract
  /* sid6581.vhd:137:17  */
  assign n786 = filter_mode_vol[5]; // extract
  /* sid6581.vhd:137:17  */
  assign n787 = filter_mode_vol[5]; // extract
  /* sid6581.vhd:137:17  */
  assign n788 = filter_mode_vol[5]; // extract
  /* sid6581.vhd:254:26  */
  assign n789 = {n788, n787, n786, n785, n784, n783, n782, n781, n780, n779, n778, n777, n776, n775, n774};
  /* sid6581.vhd:254:66  */
  assign n790 = n789 & bpf;
  /* sid6581.vhd:254:12  */
  assign n791 = {{1{n790[14]}}, n790}; // sext
  /* sid6581.vhd:253:91  */
  assign n792 = n773 + n791;
  /* sid6581.vhd:136:17  */
  assign n793 = filter_mode_vol[6]; // extract
  /* sid6581.vhd:136:17  */
  assign n794 = filter_mode_vol[6]; // extract
  /* sid6581.vhd:136:17  */
  assign n795 = filter_mode_vol[6]; // extract
  /* sid6581.vhd:136:17  */
  assign n796 = filter_mode_vol[6]; // extract
  /* sid6581.vhd:136:17  */
  assign n797 = filter_mode_vol[6]; // extract
  /* sid6581.vhd:136:17  */
  assign n798 = filter_mode_vol[6]; // extract
  /* sid6581.vhd:136:17  */
  assign n799 = filter_mode_vol[6]; // extract
  /* sid6581.vhd:136:17  */
  assign n800 = filter_mode_vol[6]; // extract
  /* sid6581.vhd:136:17  */
  assign n801 = filter_mode_vol[6]; // extract
  /* sid6581.vhd:136:17  */
  assign n802 = filter_mode_vol[6]; // extract
  /* sid6581.vhd:136:17  */
  assign n803 = filter_mode_vol[6]; // extract
  /* sid6581.vhd:136:17  */
  assign n804 = filter_mode_vol[6]; // extract
  /* sid6581.vhd:136:17  */
  assign n805 = filter_mode_vol[6]; // extract
  /* sid6581.vhd:136:17  */
  assign n806 = filter_mode_vol[6]; // extract
  /* sid6581.vhd:136:17  */
  assign n807 = filter_mode_vol[6]; // extract
  /* sid6581.vhd:255:26  */
  assign n808 = {n807, n806, n805, n804, n803, n802, n801, n800, n799, n798, n797, n796, n795, n794, n793};
  /* sid6581.vhd:255:66  */
  assign n809 = n808 & hpf;
  /* sid6581.vhd:255:12  */
  assign n810 = {{1{n809[14]}}, n809}; // sext
  /* sid6581.vhd:254:91  */
  assign n811 = n792 + n810;
  /* sid6581.vhd:255:91  */
  assign n813 = n811 + 16'b0000000000000000;
  /* sid6581.vhd:259:74  */
  assign n814 = filter_mode_vol[3:0]; // extract
  /* sid6581.vhd:259:57  */
  assign n816 = {1'b0, n814};
  /* sid6581.vhd:259:44  */
  assign n817 = {{5{vmixed[15]}}, vmixed}; // sext
  /* sid6581.vhd:259:44  */
  assign n818 = {{16{n816[4]}}, n816}; // sext
  /* sid6581.vhd:259:44  */
  assign n819 = $signed(n817) * $signed(n818); // smul
  /* sid6581.vhd:302:49  */
  assign n823 = addr == 5'b00000;
  /* sid6581.vhd:303:49  */
  assign n825 = addr == 5'b00001;
  /* sid6581.vhd:304:49  */
  assign n827 = addr == 5'b00010;
  /* sid6581.vhd:305:94  */
  assign n828 = di[3:0]; // extract
  /* sid6581.vhd:305:49  */
  assign n830 = addr == 5'b00011;
  /* sid6581.vhd:306:49  */
  assign n832 = addr == 5'b00100;
  /* sid6581.vhd:307:49  */
  assign n834 = addr == 5'b00101;
  /* sid6581.vhd:308:49  */
  assign n836 = addr == 5'b00110;
  /* sid6581.vhd:310:49  */
  assign n838 = addr == 5'b00111;
  /* sid6581.vhd:311:49  */
  assign n840 = addr == 5'b01000;
  /* sid6581.vhd:312:49  */
  assign n842 = addr == 5'b01001;
  /* sid6581.vhd:313:94  */
  assign n843 = di[3:0]; // extract
  /* sid6581.vhd:313:49  */
  assign n845 = addr == 5'b01010;
  /* sid6581.vhd:314:49  */
  assign n847 = addr == 5'b01011;
  /* sid6581.vhd:315:49  */
  assign n849 = addr == 5'b01100;
  /* sid6581.vhd:316:49  */
  assign n851 = addr == 5'b01101;
  /* sid6581.vhd:318:49  */
  assign n853 = addr == 5'b01110;
  /* sid6581.vhd:319:49  */
  assign n855 = addr == 5'b01111;
  /* sid6581.vhd:320:49  */
  assign n857 = addr == 5'b10000;
  /* sid6581.vhd:321:94  */
  assign n858 = di[3:0]; // extract
  /* sid6581.vhd:321:49  */
  assign n860 = addr == 5'b10001;
  /* sid6581.vhd:322:49  */
  assign n862 = addr == 5'b10010;
  /* sid6581.vhd:323:49  */
  assign n864 = addr == 5'b10011;
  /* sid6581.vhd:324:49  */
  assign n866 = addr == 5'b10100;
  /* sid6581.vhd:326:49  */
  assign n868 = addr == 5'b10101;
  /* sid6581.vhd:327:49  */
  assign n870 = addr == 5'b10110;
  /* sid6581.vhd:328:49  */
  assign n872 = addr == 5'b10111;
  /* sid6581.vhd:329:49  */
  assign n874 = addr == 5'b11000;
  /* sid6581.vhd:300:41  */
  assign n875 = {n874, n872, n870, n868, n866, n864, n862, n860, n857, n855, n853, n851, n849, n847, n845, n842, n840, n838, n836, n834, n832, n830, n827, n825, n823};
  /* sid6581.vhd:300:41  */
  always @*
    case (n875)
      25'b1000000000000000000000000: n876 = voice_1_freq_lo;
      25'b0100000000000000000000000: n876 = voice_1_freq_lo;
      25'b0010000000000000000000000: n876 = voice_1_freq_lo;
      25'b0001000000000000000000000: n876 = voice_1_freq_lo;
      25'b0000100000000000000000000: n876 = voice_1_freq_lo;
      25'b0000010000000000000000000: n876 = voice_1_freq_lo;
      25'b0000001000000000000000000: n876 = voice_1_freq_lo;
      25'b0000000100000000000000000: n876 = voice_1_freq_lo;
      25'b0000000010000000000000000: n876 = voice_1_freq_lo;
      25'b0000000001000000000000000: n876 = voice_1_freq_lo;
      25'b0000000000100000000000000: n876 = voice_1_freq_lo;
      25'b0000000000010000000000000: n876 = voice_1_freq_lo;
      25'b0000000000001000000000000: n876 = voice_1_freq_lo;
      25'b0000000000000100000000000: n876 = voice_1_freq_lo;
      25'b0000000000000010000000000: n876 = voice_1_freq_lo;
      25'b0000000000000001000000000: n876 = voice_1_freq_lo;
      25'b0000000000000000100000000: n876 = voice_1_freq_lo;
      25'b0000000000000000010000000: n876 = voice_1_freq_lo;
      25'b0000000000000000001000000: n876 = voice_1_freq_lo;
      25'b0000000000000000000100000: n876 = voice_1_freq_lo;
      25'b0000000000000000000010000: n876 = voice_1_freq_lo;
      25'b0000000000000000000001000: n876 = voice_1_freq_lo;
      25'b0000000000000000000000100: n876 = voice_1_freq_lo;
      25'b0000000000000000000000010: n876 = voice_1_freq_lo;
      25'b0000000000000000000000001: n876 = di;
      default: n876 = voice_1_freq_lo;
    endcase
  /* sid6581.vhd:300:41  */
  always @*
    case (n875)
      25'b1000000000000000000000000: n877 = voice_1_freq_hi;
      25'b0100000000000000000000000: n877 = voice_1_freq_hi;
      25'b0010000000000000000000000: n877 = voice_1_freq_hi;
      25'b0001000000000000000000000: n877 = voice_1_freq_hi;
      25'b0000100000000000000000000: n877 = voice_1_freq_hi;
      25'b0000010000000000000000000: n877 = voice_1_freq_hi;
      25'b0000001000000000000000000: n877 = voice_1_freq_hi;
      25'b0000000100000000000000000: n877 = voice_1_freq_hi;
      25'b0000000010000000000000000: n877 = voice_1_freq_hi;
      25'b0000000001000000000000000: n877 = voice_1_freq_hi;
      25'b0000000000100000000000000: n877 = voice_1_freq_hi;
      25'b0000000000010000000000000: n877 = voice_1_freq_hi;
      25'b0000000000001000000000000: n877 = voice_1_freq_hi;
      25'b0000000000000100000000000: n877 = voice_1_freq_hi;
      25'b0000000000000010000000000: n877 = voice_1_freq_hi;
      25'b0000000000000001000000000: n877 = voice_1_freq_hi;
      25'b0000000000000000100000000: n877 = voice_1_freq_hi;
      25'b0000000000000000010000000: n877 = voice_1_freq_hi;
      25'b0000000000000000001000000: n877 = voice_1_freq_hi;
      25'b0000000000000000000100000: n877 = voice_1_freq_hi;
      25'b0000000000000000000010000: n877 = voice_1_freq_hi;
      25'b0000000000000000000001000: n877 = voice_1_freq_hi;
      25'b0000000000000000000000100: n877 = voice_1_freq_hi;
      25'b0000000000000000000000010: n877 = di;
      25'b0000000000000000000000001: n877 = voice_1_freq_hi;
      default: n877 = voice_1_freq_hi;
    endcase
  /* sid6581.vhd:300:41  */
  always @*
    case (n875)
      25'b1000000000000000000000000: n878 = voice_1_pw_lo;
      25'b0100000000000000000000000: n878 = voice_1_pw_lo;
      25'b0010000000000000000000000: n878 = voice_1_pw_lo;
      25'b0001000000000000000000000: n878 = voice_1_pw_lo;
      25'b0000100000000000000000000: n878 = voice_1_pw_lo;
      25'b0000010000000000000000000: n878 = voice_1_pw_lo;
      25'b0000001000000000000000000: n878 = voice_1_pw_lo;
      25'b0000000100000000000000000: n878 = voice_1_pw_lo;
      25'b0000000010000000000000000: n878 = voice_1_pw_lo;
      25'b0000000001000000000000000: n878 = voice_1_pw_lo;
      25'b0000000000100000000000000: n878 = voice_1_pw_lo;
      25'b0000000000010000000000000: n878 = voice_1_pw_lo;
      25'b0000000000001000000000000: n878 = voice_1_pw_lo;
      25'b0000000000000100000000000: n878 = voice_1_pw_lo;
      25'b0000000000000010000000000: n878 = voice_1_pw_lo;
      25'b0000000000000001000000000: n878 = voice_1_pw_lo;
      25'b0000000000000000100000000: n878 = voice_1_pw_lo;
      25'b0000000000000000010000000: n878 = voice_1_pw_lo;
      25'b0000000000000000001000000: n878 = voice_1_pw_lo;
      25'b0000000000000000000100000: n878 = voice_1_pw_lo;
      25'b0000000000000000000010000: n878 = voice_1_pw_lo;
      25'b0000000000000000000001000: n878 = voice_1_pw_lo;
      25'b0000000000000000000000100: n878 = di;
      25'b0000000000000000000000010: n878 = voice_1_pw_lo;
      25'b0000000000000000000000001: n878 = voice_1_pw_lo;
      default: n878 = voice_1_pw_lo;
    endcase
  /* sid6581.vhd:300:41  */
  always @*
    case (n875)
      25'b1000000000000000000000000: n879 = voice_1_pw_hi;
      25'b0100000000000000000000000: n879 = voice_1_pw_hi;
      25'b0010000000000000000000000: n879 = voice_1_pw_hi;
      25'b0001000000000000000000000: n879 = voice_1_pw_hi;
      25'b0000100000000000000000000: n879 = voice_1_pw_hi;
      25'b0000010000000000000000000: n879 = voice_1_pw_hi;
      25'b0000001000000000000000000: n879 = voice_1_pw_hi;
      25'b0000000100000000000000000: n879 = voice_1_pw_hi;
      25'b0000000010000000000000000: n879 = voice_1_pw_hi;
      25'b0000000001000000000000000: n879 = voice_1_pw_hi;
      25'b0000000000100000000000000: n879 = voice_1_pw_hi;
      25'b0000000000010000000000000: n879 = voice_1_pw_hi;
      25'b0000000000001000000000000: n879 = voice_1_pw_hi;
      25'b0000000000000100000000000: n879 = voice_1_pw_hi;
      25'b0000000000000010000000000: n879 = voice_1_pw_hi;
      25'b0000000000000001000000000: n879 = voice_1_pw_hi;
      25'b0000000000000000100000000: n879 = voice_1_pw_hi;
      25'b0000000000000000010000000: n879 = voice_1_pw_hi;
      25'b0000000000000000001000000: n879 = voice_1_pw_hi;
      25'b0000000000000000000100000: n879 = voice_1_pw_hi;
      25'b0000000000000000000010000: n879 = voice_1_pw_hi;
      25'b0000000000000000000001000: n879 = n828;
      25'b0000000000000000000000100: n879 = voice_1_pw_hi;
      25'b0000000000000000000000010: n879 = voice_1_pw_hi;
      25'b0000000000000000000000001: n879 = voice_1_pw_hi;
      default: n879 = voice_1_pw_hi;
    endcase
  /* sid6581.vhd:300:41  */
  always @*
    case (n875)
      25'b1000000000000000000000000: n880 = voice_1_control;
      25'b0100000000000000000000000: n880 = voice_1_control;
      25'b0010000000000000000000000: n880 = voice_1_control;
      25'b0001000000000000000000000: n880 = voice_1_control;
      25'b0000100000000000000000000: n880 = voice_1_control;
      25'b0000010000000000000000000: n880 = voice_1_control;
      25'b0000001000000000000000000: n880 = voice_1_control;
      25'b0000000100000000000000000: n880 = voice_1_control;
      25'b0000000010000000000000000: n880 = voice_1_control;
      25'b0000000001000000000000000: n880 = voice_1_control;
      25'b0000000000100000000000000: n880 = voice_1_control;
      25'b0000000000010000000000000: n880 = voice_1_control;
      25'b0000000000001000000000000: n880 = voice_1_control;
      25'b0000000000000100000000000: n880 = voice_1_control;
      25'b0000000000000010000000000: n880 = voice_1_control;
      25'b0000000000000001000000000: n880 = voice_1_control;
      25'b0000000000000000100000000: n880 = voice_1_control;
      25'b0000000000000000010000000: n880 = voice_1_control;
      25'b0000000000000000001000000: n880 = voice_1_control;
      25'b0000000000000000000100000: n880 = voice_1_control;
      25'b0000000000000000000010000: n880 = di;
      25'b0000000000000000000001000: n880 = voice_1_control;
      25'b0000000000000000000000100: n880 = voice_1_control;
      25'b0000000000000000000000010: n880 = voice_1_control;
      25'b0000000000000000000000001: n880 = voice_1_control;
      default: n880 = voice_1_control;
    endcase
  /* sid6581.vhd:300:41  */
  always @*
    case (n875)
      25'b1000000000000000000000000: n881 = voice_1_att_dec;
      25'b0100000000000000000000000: n881 = voice_1_att_dec;
      25'b0010000000000000000000000: n881 = voice_1_att_dec;
      25'b0001000000000000000000000: n881 = voice_1_att_dec;
      25'b0000100000000000000000000: n881 = voice_1_att_dec;
      25'b0000010000000000000000000: n881 = voice_1_att_dec;
      25'b0000001000000000000000000: n881 = voice_1_att_dec;
      25'b0000000100000000000000000: n881 = voice_1_att_dec;
      25'b0000000010000000000000000: n881 = voice_1_att_dec;
      25'b0000000001000000000000000: n881 = voice_1_att_dec;
      25'b0000000000100000000000000: n881 = voice_1_att_dec;
      25'b0000000000010000000000000: n881 = voice_1_att_dec;
      25'b0000000000001000000000000: n881 = voice_1_att_dec;
      25'b0000000000000100000000000: n881 = voice_1_att_dec;
      25'b0000000000000010000000000: n881 = voice_1_att_dec;
      25'b0000000000000001000000000: n881 = voice_1_att_dec;
      25'b0000000000000000100000000: n881 = voice_1_att_dec;
      25'b0000000000000000010000000: n881 = voice_1_att_dec;
      25'b0000000000000000001000000: n881 = voice_1_att_dec;
      25'b0000000000000000000100000: n881 = di;
      25'b0000000000000000000010000: n881 = voice_1_att_dec;
      25'b0000000000000000000001000: n881 = voice_1_att_dec;
      25'b0000000000000000000000100: n881 = voice_1_att_dec;
      25'b0000000000000000000000010: n881 = voice_1_att_dec;
      25'b0000000000000000000000001: n881 = voice_1_att_dec;
      default: n881 = voice_1_att_dec;
    endcase
  /* sid6581.vhd:300:41  */
  always @*
    case (n875)
      25'b1000000000000000000000000: n882 = voice_1_sus_rel;
      25'b0100000000000000000000000: n882 = voice_1_sus_rel;
      25'b0010000000000000000000000: n882 = voice_1_sus_rel;
      25'b0001000000000000000000000: n882 = voice_1_sus_rel;
      25'b0000100000000000000000000: n882 = voice_1_sus_rel;
      25'b0000010000000000000000000: n882 = voice_1_sus_rel;
      25'b0000001000000000000000000: n882 = voice_1_sus_rel;
      25'b0000000100000000000000000: n882 = voice_1_sus_rel;
      25'b0000000010000000000000000: n882 = voice_1_sus_rel;
      25'b0000000001000000000000000: n882 = voice_1_sus_rel;
      25'b0000000000100000000000000: n882 = voice_1_sus_rel;
      25'b0000000000010000000000000: n882 = voice_1_sus_rel;
      25'b0000000000001000000000000: n882 = voice_1_sus_rel;
      25'b0000000000000100000000000: n882 = voice_1_sus_rel;
      25'b0000000000000010000000000: n882 = voice_1_sus_rel;
      25'b0000000000000001000000000: n882 = voice_1_sus_rel;
      25'b0000000000000000100000000: n882 = voice_1_sus_rel;
      25'b0000000000000000010000000: n882 = voice_1_sus_rel;
      25'b0000000000000000001000000: n882 = di;
      25'b0000000000000000000100000: n882 = voice_1_sus_rel;
      25'b0000000000000000000010000: n882 = voice_1_sus_rel;
      25'b0000000000000000000001000: n882 = voice_1_sus_rel;
      25'b0000000000000000000000100: n882 = voice_1_sus_rel;
      25'b0000000000000000000000010: n882 = voice_1_sus_rel;
      25'b0000000000000000000000001: n882 = voice_1_sus_rel;
      default: n882 = voice_1_sus_rel;
    endcase
  /* sid6581.vhd:300:41  */
  always @*
    case (n875)
      25'b1000000000000000000000000: n883 = voice_2_freq_lo;
      25'b0100000000000000000000000: n883 = voice_2_freq_lo;
      25'b0010000000000000000000000: n883 = voice_2_freq_lo;
      25'b0001000000000000000000000: n883 = voice_2_freq_lo;
      25'b0000100000000000000000000: n883 = voice_2_freq_lo;
      25'b0000010000000000000000000: n883 = voice_2_freq_lo;
      25'b0000001000000000000000000: n883 = voice_2_freq_lo;
      25'b0000000100000000000000000: n883 = voice_2_freq_lo;
      25'b0000000010000000000000000: n883 = voice_2_freq_lo;
      25'b0000000001000000000000000: n883 = voice_2_freq_lo;
      25'b0000000000100000000000000: n883 = voice_2_freq_lo;
      25'b0000000000010000000000000: n883 = voice_2_freq_lo;
      25'b0000000000001000000000000: n883 = voice_2_freq_lo;
      25'b0000000000000100000000000: n883 = voice_2_freq_lo;
      25'b0000000000000010000000000: n883 = voice_2_freq_lo;
      25'b0000000000000001000000000: n883 = voice_2_freq_lo;
      25'b0000000000000000100000000: n883 = voice_2_freq_lo;
      25'b0000000000000000010000000: n883 = di;
      25'b0000000000000000001000000: n883 = voice_2_freq_lo;
      25'b0000000000000000000100000: n883 = voice_2_freq_lo;
      25'b0000000000000000000010000: n883 = voice_2_freq_lo;
      25'b0000000000000000000001000: n883 = voice_2_freq_lo;
      25'b0000000000000000000000100: n883 = voice_2_freq_lo;
      25'b0000000000000000000000010: n883 = voice_2_freq_lo;
      25'b0000000000000000000000001: n883 = voice_2_freq_lo;
      default: n883 = voice_2_freq_lo;
    endcase
  /* sid6581.vhd:300:41  */
  always @*
    case (n875)
      25'b1000000000000000000000000: n884 = voice_2_freq_hi;
      25'b0100000000000000000000000: n884 = voice_2_freq_hi;
      25'b0010000000000000000000000: n884 = voice_2_freq_hi;
      25'b0001000000000000000000000: n884 = voice_2_freq_hi;
      25'b0000100000000000000000000: n884 = voice_2_freq_hi;
      25'b0000010000000000000000000: n884 = voice_2_freq_hi;
      25'b0000001000000000000000000: n884 = voice_2_freq_hi;
      25'b0000000100000000000000000: n884 = voice_2_freq_hi;
      25'b0000000010000000000000000: n884 = voice_2_freq_hi;
      25'b0000000001000000000000000: n884 = voice_2_freq_hi;
      25'b0000000000100000000000000: n884 = voice_2_freq_hi;
      25'b0000000000010000000000000: n884 = voice_2_freq_hi;
      25'b0000000000001000000000000: n884 = voice_2_freq_hi;
      25'b0000000000000100000000000: n884 = voice_2_freq_hi;
      25'b0000000000000010000000000: n884 = voice_2_freq_hi;
      25'b0000000000000001000000000: n884 = voice_2_freq_hi;
      25'b0000000000000000100000000: n884 = di;
      25'b0000000000000000010000000: n884 = voice_2_freq_hi;
      25'b0000000000000000001000000: n884 = voice_2_freq_hi;
      25'b0000000000000000000100000: n884 = voice_2_freq_hi;
      25'b0000000000000000000010000: n884 = voice_2_freq_hi;
      25'b0000000000000000000001000: n884 = voice_2_freq_hi;
      25'b0000000000000000000000100: n884 = voice_2_freq_hi;
      25'b0000000000000000000000010: n884 = voice_2_freq_hi;
      25'b0000000000000000000000001: n884 = voice_2_freq_hi;
      default: n884 = voice_2_freq_hi;
    endcase
  /* sid6581.vhd:300:41  */
  always @*
    case (n875)
      25'b1000000000000000000000000: n885 = voice_2_pw_lo;
      25'b0100000000000000000000000: n885 = voice_2_pw_lo;
      25'b0010000000000000000000000: n885 = voice_2_pw_lo;
      25'b0001000000000000000000000: n885 = voice_2_pw_lo;
      25'b0000100000000000000000000: n885 = voice_2_pw_lo;
      25'b0000010000000000000000000: n885 = voice_2_pw_lo;
      25'b0000001000000000000000000: n885 = voice_2_pw_lo;
      25'b0000000100000000000000000: n885 = voice_2_pw_lo;
      25'b0000000010000000000000000: n885 = voice_2_pw_lo;
      25'b0000000001000000000000000: n885 = voice_2_pw_lo;
      25'b0000000000100000000000000: n885 = voice_2_pw_lo;
      25'b0000000000010000000000000: n885 = voice_2_pw_lo;
      25'b0000000000001000000000000: n885 = voice_2_pw_lo;
      25'b0000000000000100000000000: n885 = voice_2_pw_lo;
      25'b0000000000000010000000000: n885 = voice_2_pw_lo;
      25'b0000000000000001000000000: n885 = di;
      25'b0000000000000000100000000: n885 = voice_2_pw_lo;
      25'b0000000000000000010000000: n885 = voice_2_pw_lo;
      25'b0000000000000000001000000: n885 = voice_2_pw_lo;
      25'b0000000000000000000100000: n885 = voice_2_pw_lo;
      25'b0000000000000000000010000: n885 = voice_2_pw_lo;
      25'b0000000000000000000001000: n885 = voice_2_pw_lo;
      25'b0000000000000000000000100: n885 = voice_2_pw_lo;
      25'b0000000000000000000000010: n885 = voice_2_pw_lo;
      25'b0000000000000000000000001: n885 = voice_2_pw_lo;
      default: n885 = voice_2_pw_lo;
    endcase
  /* sid6581.vhd:300:41  */
  always @*
    case (n875)
      25'b1000000000000000000000000: n886 = voice_2_pw_hi;
      25'b0100000000000000000000000: n886 = voice_2_pw_hi;
      25'b0010000000000000000000000: n886 = voice_2_pw_hi;
      25'b0001000000000000000000000: n886 = voice_2_pw_hi;
      25'b0000100000000000000000000: n886 = voice_2_pw_hi;
      25'b0000010000000000000000000: n886 = voice_2_pw_hi;
      25'b0000001000000000000000000: n886 = voice_2_pw_hi;
      25'b0000000100000000000000000: n886 = voice_2_pw_hi;
      25'b0000000010000000000000000: n886 = voice_2_pw_hi;
      25'b0000000001000000000000000: n886 = voice_2_pw_hi;
      25'b0000000000100000000000000: n886 = voice_2_pw_hi;
      25'b0000000000010000000000000: n886 = voice_2_pw_hi;
      25'b0000000000001000000000000: n886 = voice_2_pw_hi;
      25'b0000000000000100000000000: n886 = voice_2_pw_hi;
      25'b0000000000000010000000000: n886 = n843;
      25'b0000000000000001000000000: n886 = voice_2_pw_hi;
      25'b0000000000000000100000000: n886 = voice_2_pw_hi;
      25'b0000000000000000010000000: n886 = voice_2_pw_hi;
      25'b0000000000000000001000000: n886 = voice_2_pw_hi;
      25'b0000000000000000000100000: n886 = voice_2_pw_hi;
      25'b0000000000000000000010000: n886 = voice_2_pw_hi;
      25'b0000000000000000000001000: n886 = voice_2_pw_hi;
      25'b0000000000000000000000100: n886 = voice_2_pw_hi;
      25'b0000000000000000000000010: n886 = voice_2_pw_hi;
      25'b0000000000000000000000001: n886 = voice_2_pw_hi;
      default: n886 = voice_2_pw_hi;
    endcase
  /* sid6581.vhd:300:41  */
  always @*
    case (n875)
      25'b1000000000000000000000000: n887 = voice_2_control;
      25'b0100000000000000000000000: n887 = voice_2_control;
      25'b0010000000000000000000000: n887 = voice_2_control;
      25'b0001000000000000000000000: n887 = voice_2_control;
      25'b0000100000000000000000000: n887 = voice_2_control;
      25'b0000010000000000000000000: n887 = voice_2_control;
      25'b0000001000000000000000000: n887 = voice_2_control;
      25'b0000000100000000000000000: n887 = voice_2_control;
      25'b0000000010000000000000000: n887 = voice_2_control;
      25'b0000000001000000000000000: n887 = voice_2_control;
      25'b0000000000100000000000000: n887 = voice_2_control;
      25'b0000000000010000000000000: n887 = voice_2_control;
      25'b0000000000001000000000000: n887 = voice_2_control;
      25'b0000000000000100000000000: n887 = di;
      25'b0000000000000010000000000: n887 = voice_2_control;
      25'b0000000000000001000000000: n887 = voice_2_control;
      25'b0000000000000000100000000: n887 = voice_2_control;
      25'b0000000000000000010000000: n887 = voice_2_control;
      25'b0000000000000000001000000: n887 = voice_2_control;
      25'b0000000000000000000100000: n887 = voice_2_control;
      25'b0000000000000000000010000: n887 = voice_2_control;
      25'b0000000000000000000001000: n887 = voice_2_control;
      25'b0000000000000000000000100: n887 = voice_2_control;
      25'b0000000000000000000000010: n887 = voice_2_control;
      25'b0000000000000000000000001: n887 = voice_2_control;
      default: n887 = voice_2_control;
    endcase
  /* sid6581.vhd:300:41  */
  always @*
    case (n875)
      25'b1000000000000000000000000: n888 = voice_2_att_dec;
      25'b0100000000000000000000000: n888 = voice_2_att_dec;
      25'b0010000000000000000000000: n888 = voice_2_att_dec;
      25'b0001000000000000000000000: n888 = voice_2_att_dec;
      25'b0000100000000000000000000: n888 = voice_2_att_dec;
      25'b0000010000000000000000000: n888 = voice_2_att_dec;
      25'b0000001000000000000000000: n888 = voice_2_att_dec;
      25'b0000000100000000000000000: n888 = voice_2_att_dec;
      25'b0000000010000000000000000: n888 = voice_2_att_dec;
      25'b0000000001000000000000000: n888 = voice_2_att_dec;
      25'b0000000000100000000000000: n888 = voice_2_att_dec;
      25'b0000000000010000000000000: n888 = voice_2_att_dec;
      25'b0000000000001000000000000: n888 = di;
      25'b0000000000000100000000000: n888 = voice_2_att_dec;
      25'b0000000000000010000000000: n888 = voice_2_att_dec;
      25'b0000000000000001000000000: n888 = voice_2_att_dec;
      25'b0000000000000000100000000: n888 = voice_2_att_dec;
      25'b0000000000000000010000000: n888 = voice_2_att_dec;
      25'b0000000000000000001000000: n888 = voice_2_att_dec;
      25'b0000000000000000000100000: n888 = voice_2_att_dec;
      25'b0000000000000000000010000: n888 = voice_2_att_dec;
      25'b0000000000000000000001000: n888 = voice_2_att_dec;
      25'b0000000000000000000000100: n888 = voice_2_att_dec;
      25'b0000000000000000000000010: n888 = voice_2_att_dec;
      25'b0000000000000000000000001: n888 = voice_2_att_dec;
      default: n888 = voice_2_att_dec;
    endcase
  /* sid6581.vhd:300:41  */
  always @*
    case (n875)
      25'b1000000000000000000000000: n889 = voice_2_sus_rel;
      25'b0100000000000000000000000: n889 = voice_2_sus_rel;
      25'b0010000000000000000000000: n889 = voice_2_sus_rel;
      25'b0001000000000000000000000: n889 = voice_2_sus_rel;
      25'b0000100000000000000000000: n889 = voice_2_sus_rel;
      25'b0000010000000000000000000: n889 = voice_2_sus_rel;
      25'b0000001000000000000000000: n889 = voice_2_sus_rel;
      25'b0000000100000000000000000: n889 = voice_2_sus_rel;
      25'b0000000010000000000000000: n889 = voice_2_sus_rel;
      25'b0000000001000000000000000: n889 = voice_2_sus_rel;
      25'b0000000000100000000000000: n889 = voice_2_sus_rel;
      25'b0000000000010000000000000: n889 = di;
      25'b0000000000001000000000000: n889 = voice_2_sus_rel;
      25'b0000000000000100000000000: n889 = voice_2_sus_rel;
      25'b0000000000000010000000000: n889 = voice_2_sus_rel;
      25'b0000000000000001000000000: n889 = voice_2_sus_rel;
      25'b0000000000000000100000000: n889 = voice_2_sus_rel;
      25'b0000000000000000010000000: n889 = voice_2_sus_rel;
      25'b0000000000000000001000000: n889 = voice_2_sus_rel;
      25'b0000000000000000000100000: n889 = voice_2_sus_rel;
      25'b0000000000000000000010000: n889 = voice_2_sus_rel;
      25'b0000000000000000000001000: n889 = voice_2_sus_rel;
      25'b0000000000000000000000100: n889 = voice_2_sus_rel;
      25'b0000000000000000000000010: n889 = voice_2_sus_rel;
      25'b0000000000000000000000001: n889 = voice_2_sus_rel;
      default: n889 = voice_2_sus_rel;
    endcase
  /* sid6581.vhd:300:41  */
  always @*
    case (n875)
      25'b1000000000000000000000000: n890 = voice_3_freq_lo;
      25'b0100000000000000000000000: n890 = voice_3_freq_lo;
      25'b0010000000000000000000000: n890 = voice_3_freq_lo;
      25'b0001000000000000000000000: n890 = voice_3_freq_lo;
      25'b0000100000000000000000000: n890 = voice_3_freq_lo;
      25'b0000010000000000000000000: n890 = voice_3_freq_lo;
      25'b0000001000000000000000000: n890 = voice_3_freq_lo;
      25'b0000000100000000000000000: n890 = voice_3_freq_lo;
      25'b0000000010000000000000000: n890 = voice_3_freq_lo;
      25'b0000000001000000000000000: n890 = voice_3_freq_lo;
      25'b0000000000100000000000000: n890 = di;
      25'b0000000000010000000000000: n890 = voice_3_freq_lo;
      25'b0000000000001000000000000: n890 = voice_3_freq_lo;
      25'b0000000000000100000000000: n890 = voice_3_freq_lo;
      25'b0000000000000010000000000: n890 = voice_3_freq_lo;
      25'b0000000000000001000000000: n890 = voice_3_freq_lo;
      25'b0000000000000000100000000: n890 = voice_3_freq_lo;
      25'b0000000000000000010000000: n890 = voice_3_freq_lo;
      25'b0000000000000000001000000: n890 = voice_3_freq_lo;
      25'b0000000000000000000100000: n890 = voice_3_freq_lo;
      25'b0000000000000000000010000: n890 = voice_3_freq_lo;
      25'b0000000000000000000001000: n890 = voice_3_freq_lo;
      25'b0000000000000000000000100: n890 = voice_3_freq_lo;
      25'b0000000000000000000000010: n890 = voice_3_freq_lo;
      25'b0000000000000000000000001: n890 = voice_3_freq_lo;
      default: n890 = voice_3_freq_lo;
    endcase
  /* sid6581.vhd:300:41  */
  always @*
    case (n875)
      25'b1000000000000000000000000: n891 = voice_3_freq_hi;
      25'b0100000000000000000000000: n891 = voice_3_freq_hi;
      25'b0010000000000000000000000: n891 = voice_3_freq_hi;
      25'b0001000000000000000000000: n891 = voice_3_freq_hi;
      25'b0000100000000000000000000: n891 = voice_3_freq_hi;
      25'b0000010000000000000000000: n891 = voice_3_freq_hi;
      25'b0000001000000000000000000: n891 = voice_3_freq_hi;
      25'b0000000100000000000000000: n891 = voice_3_freq_hi;
      25'b0000000010000000000000000: n891 = voice_3_freq_hi;
      25'b0000000001000000000000000: n891 = di;
      25'b0000000000100000000000000: n891 = voice_3_freq_hi;
      25'b0000000000010000000000000: n891 = voice_3_freq_hi;
      25'b0000000000001000000000000: n891 = voice_3_freq_hi;
      25'b0000000000000100000000000: n891 = voice_3_freq_hi;
      25'b0000000000000010000000000: n891 = voice_3_freq_hi;
      25'b0000000000000001000000000: n891 = voice_3_freq_hi;
      25'b0000000000000000100000000: n891 = voice_3_freq_hi;
      25'b0000000000000000010000000: n891 = voice_3_freq_hi;
      25'b0000000000000000001000000: n891 = voice_3_freq_hi;
      25'b0000000000000000000100000: n891 = voice_3_freq_hi;
      25'b0000000000000000000010000: n891 = voice_3_freq_hi;
      25'b0000000000000000000001000: n891 = voice_3_freq_hi;
      25'b0000000000000000000000100: n891 = voice_3_freq_hi;
      25'b0000000000000000000000010: n891 = voice_3_freq_hi;
      25'b0000000000000000000000001: n891 = voice_3_freq_hi;
      default: n891 = voice_3_freq_hi;
    endcase
  /* sid6581.vhd:300:41  */
  always @*
    case (n875)
      25'b1000000000000000000000000: n892 = voice_3_pw_lo;
      25'b0100000000000000000000000: n892 = voice_3_pw_lo;
      25'b0010000000000000000000000: n892 = voice_3_pw_lo;
      25'b0001000000000000000000000: n892 = voice_3_pw_lo;
      25'b0000100000000000000000000: n892 = voice_3_pw_lo;
      25'b0000010000000000000000000: n892 = voice_3_pw_lo;
      25'b0000001000000000000000000: n892 = voice_3_pw_lo;
      25'b0000000100000000000000000: n892 = voice_3_pw_lo;
      25'b0000000010000000000000000: n892 = di;
      25'b0000000001000000000000000: n892 = voice_3_pw_lo;
      25'b0000000000100000000000000: n892 = voice_3_pw_lo;
      25'b0000000000010000000000000: n892 = voice_3_pw_lo;
      25'b0000000000001000000000000: n892 = voice_3_pw_lo;
      25'b0000000000000100000000000: n892 = voice_3_pw_lo;
      25'b0000000000000010000000000: n892 = voice_3_pw_lo;
      25'b0000000000000001000000000: n892 = voice_3_pw_lo;
      25'b0000000000000000100000000: n892 = voice_3_pw_lo;
      25'b0000000000000000010000000: n892 = voice_3_pw_lo;
      25'b0000000000000000001000000: n892 = voice_3_pw_lo;
      25'b0000000000000000000100000: n892 = voice_3_pw_lo;
      25'b0000000000000000000010000: n892 = voice_3_pw_lo;
      25'b0000000000000000000001000: n892 = voice_3_pw_lo;
      25'b0000000000000000000000100: n892 = voice_3_pw_lo;
      25'b0000000000000000000000010: n892 = voice_3_pw_lo;
      25'b0000000000000000000000001: n892 = voice_3_pw_lo;
      default: n892 = voice_3_pw_lo;
    endcase
  /* sid6581.vhd:300:41  */
  always @*
    case (n875)
      25'b1000000000000000000000000: n893 = voice_3_pw_hi;
      25'b0100000000000000000000000: n893 = voice_3_pw_hi;
      25'b0010000000000000000000000: n893 = voice_3_pw_hi;
      25'b0001000000000000000000000: n893 = voice_3_pw_hi;
      25'b0000100000000000000000000: n893 = voice_3_pw_hi;
      25'b0000010000000000000000000: n893 = voice_3_pw_hi;
      25'b0000001000000000000000000: n893 = voice_3_pw_hi;
      25'b0000000100000000000000000: n893 = n858;
      25'b0000000010000000000000000: n893 = voice_3_pw_hi;
      25'b0000000001000000000000000: n893 = voice_3_pw_hi;
      25'b0000000000100000000000000: n893 = voice_3_pw_hi;
      25'b0000000000010000000000000: n893 = voice_3_pw_hi;
      25'b0000000000001000000000000: n893 = voice_3_pw_hi;
      25'b0000000000000100000000000: n893 = voice_3_pw_hi;
      25'b0000000000000010000000000: n893 = voice_3_pw_hi;
      25'b0000000000000001000000000: n893 = voice_3_pw_hi;
      25'b0000000000000000100000000: n893 = voice_3_pw_hi;
      25'b0000000000000000010000000: n893 = voice_3_pw_hi;
      25'b0000000000000000001000000: n893 = voice_3_pw_hi;
      25'b0000000000000000000100000: n893 = voice_3_pw_hi;
      25'b0000000000000000000010000: n893 = voice_3_pw_hi;
      25'b0000000000000000000001000: n893 = voice_3_pw_hi;
      25'b0000000000000000000000100: n893 = voice_3_pw_hi;
      25'b0000000000000000000000010: n893 = voice_3_pw_hi;
      25'b0000000000000000000000001: n893 = voice_3_pw_hi;
      default: n893 = voice_3_pw_hi;
    endcase
  /* sid6581.vhd:300:41  */
  always @*
    case (n875)
      25'b1000000000000000000000000: n894 = voice_3_control;
      25'b0100000000000000000000000: n894 = voice_3_control;
      25'b0010000000000000000000000: n894 = voice_3_control;
      25'b0001000000000000000000000: n894 = voice_3_control;
      25'b0000100000000000000000000: n894 = voice_3_control;
      25'b0000010000000000000000000: n894 = voice_3_control;
      25'b0000001000000000000000000: n894 = di;
      25'b0000000100000000000000000: n894 = voice_3_control;
      25'b0000000010000000000000000: n894 = voice_3_control;
      25'b0000000001000000000000000: n894 = voice_3_control;
      25'b0000000000100000000000000: n894 = voice_3_control;
      25'b0000000000010000000000000: n894 = voice_3_control;
      25'b0000000000001000000000000: n894 = voice_3_control;
      25'b0000000000000100000000000: n894 = voice_3_control;
      25'b0000000000000010000000000: n894 = voice_3_control;
      25'b0000000000000001000000000: n894 = voice_3_control;
      25'b0000000000000000100000000: n894 = voice_3_control;
      25'b0000000000000000010000000: n894 = voice_3_control;
      25'b0000000000000000001000000: n894 = voice_3_control;
      25'b0000000000000000000100000: n894 = voice_3_control;
      25'b0000000000000000000010000: n894 = voice_3_control;
      25'b0000000000000000000001000: n894 = voice_3_control;
      25'b0000000000000000000000100: n894 = voice_3_control;
      25'b0000000000000000000000010: n894 = voice_3_control;
      25'b0000000000000000000000001: n894 = voice_3_control;
      default: n894 = voice_3_control;
    endcase
  /* sid6581.vhd:300:41  */
  always @*
    case (n875)
      25'b1000000000000000000000000: n895 = voice_3_att_dec;
      25'b0100000000000000000000000: n895 = voice_3_att_dec;
      25'b0010000000000000000000000: n895 = voice_3_att_dec;
      25'b0001000000000000000000000: n895 = voice_3_att_dec;
      25'b0000100000000000000000000: n895 = voice_3_att_dec;
      25'b0000010000000000000000000: n895 = di;
      25'b0000001000000000000000000: n895 = voice_3_att_dec;
      25'b0000000100000000000000000: n895 = voice_3_att_dec;
      25'b0000000010000000000000000: n895 = voice_3_att_dec;
      25'b0000000001000000000000000: n895 = voice_3_att_dec;
      25'b0000000000100000000000000: n895 = voice_3_att_dec;
      25'b0000000000010000000000000: n895 = voice_3_att_dec;
      25'b0000000000001000000000000: n895 = voice_3_att_dec;
      25'b0000000000000100000000000: n895 = voice_3_att_dec;
      25'b0000000000000010000000000: n895 = voice_3_att_dec;
      25'b0000000000000001000000000: n895 = voice_3_att_dec;
      25'b0000000000000000100000000: n895 = voice_3_att_dec;
      25'b0000000000000000010000000: n895 = voice_3_att_dec;
      25'b0000000000000000001000000: n895 = voice_3_att_dec;
      25'b0000000000000000000100000: n895 = voice_3_att_dec;
      25'b0000000000000000000010000: n895 = voice_3_att_dec;
      25'b0000000000000000000001000: n895 = voice_3_att_dec;
      25'b0000000000000000000000100: n895 = voice_3_att_dec;
      25'b0000000000000000000000010: n895 = voice_3_att_dec;
      25'b0000000000000000000000001: n895 = voice_3_att_dec;
      default: n895 = voice_3_att_dec;
    endcase
  /* sid6581.vhd:300:41  */
  always @*
    case (n875)
      25'b1000000000000000000000000: n896 = voice_3_sus_rel;
      25'b0100000000000000000000000: n896 = voice_3_sus_rel;
      25'b0010000000000000000000000: n896 = voice_3_sus_rel;
      25'b0001000000000000000000000: n896 = voice_3_sus_rel;
      25'b0000100000000000000000000: n896 = di;
      25'b0000010000000000000000000: n896 = voice_3_sus_rel;
      25'b0000001000000000000000000: n896 = voice_3_sus_rel;
      25'b0000000100000000000000000: n896 = voice_3_sus_rel;
      25'b0000000010000000000000000: n896 = voice_3_sus_rel;
      25'b0000000001000000000000000: n896 = voice_3_sus_rel;
      25'b0000000000100000000000000: n896 = voice_3_sus_rel;
      25'b0000000000010000000000000: n896 = voice_3_sus_rel;
      25'b0000000000001000000000000: n896 = voice_3_sus_rel;
      25'b0000000000000100000000000: n896 = voice_3_sus_rel;
      25'b0000000000000010000000000: n896 = voice_3_sus_rel;
      25'b0000000000000001000000000: n896 = voice_3_sus_rel;
      25'b0000000000000000100000000: n896 = voice_3_sus_rel;
      25'b0000000000000000010000000: n896 = voice_3_sus_rel;
      25'b0000000000000000001000000: n896 = voice_3_sus_rel;
      25'b0000000000000000000100000: n896 = voice_3_sus_rel;
      25'b0000000000000000000010000: n896 = voice_3_sus_rel;
      25'b0000000000000000000001000: n896 = voice_3_sus_rel;
      25'b0000000000000000000000100: n896 = voice_3_sus_rel;
      25'b0000000000000000000000010: n896 = voice_3_sus_rel;
      25'b0000000000000000000000001: n896 = voice_3_sus_rel;
      default: n896 = voice_3_sus_rel;
    endcase
  /* sid6581.vhd:300:41  */
  always @*
    case (n875)
      25'b1000000000000000000000000: n897 = filter_fc_lo;
      25'b0100000000000000000000000: n897 = filter_fc_lo;
      25'b0010000000000000000000000: n897 = filter_fc_lo;
      25'b0001000000000000000000000: n897 = di;
      25'b0000100000000000000000000: n897 = filter_fc_lo;
      25'b0000010000000000000000000: n897 = filter_fc_lo;
      25'b0000001000000000000000000: n897 = filter_fc_lo;
      25'b0000000100000000000000000: n897 = filter_fc_lo;
      25'b0000000010000000000000000: n897 = filter_fc_lo;
      25'b0000000001000000000000000: n897 = filter_fc_lo;
      25'b0000000000100000000000000: n897 = filter_fc_lo;
      25'b0000000000010000000000000: n897 = filter_fc_lo;
      25'b0000000000001000000000000: n897 = filter_fc_lo;
      25'b0000000000000100000000000: n897 = filter_fc_lo;
      25'b0000000000000010000000000: n897 = filter_fc_lo;
      25'b0000000000000001000000000: n897 = filter_fc_lo;
      25'b0000000000000000100000000: n897 = filter_fc_lo;
      25'b0000000000000000010000000: n897 = filter_fc_lo;
      25'b0000000000000000001000000: n897 = filter_fc_lo;
      25'b0000000000000000000100000: n897 = filter_fc_lo;
      25'b0000000000000000000010000: n897 = filter_fc_lo;
      25'b0000000000000000000001000: n897 = filter_fc_lo;
      25'b0000000000000000000000100: n897 = filter_fc_lo;
      25'b0000000000000000000000010: n897 = filter_fc_lo;
      25'b0000000000000000000000001: n897 = filter_fc_lo;
      default: n897 = filter_fc_lo;
    endcase
  /* sid6581.vhd:300:41  */
  always @*
    case (n875)
      25'b1000000000000000000000000: n898 = filter_fc_hi;
      25'b0100000000000000000000000: n898 = filter_fc_hi;
      25'b0010000000000000000000000: n898 = di;
      25'b0001000000000000000000000: n898 = filter_fc_hi;
      25'b0000100000000000000000000: n898 = filter_fc_hi;
      25'b0000010000000000000000000: n898 = filter_fc_hi;
      25'b0000001000000000000000000: n898 = filter_fc_hi;
      25'b0000000100000000000000000: n898 = filter_fc_hi;
      25'b0000000010000000000000000: n898 = filter_fc_hi;
      25'b0000000001000000000000000: n898 = filter_fc_hi;
      25'b0000000000100000000000000: n898 = filter_fc_hi;
      25'b0000000000010000000000000: n898 = filter_fc_hi;
      25'b0000000000001000000000000: n898 = filter_fc_hi;
      25'b0000000000000100000000000: n898 = filter_fc_hi;
      25'b0000000000000010000000000: n898 = filter_fc_hi;
      25'b0000000000000001000000000: n898 = filter_fc_hi;
      25'b0000000000000000100000000: n898 = filter_fc_hi;
      25'b0000000000000000010000000: n898 = filter_fc_hi;
      25'b0000000000000000001000000: n898 = filter_fc_hi;
      25'b0000000000000000000100000: n898 = filter_fc_hi;
      25'b0000000000000000000010000: n898 = filter_fc_hi;
      25'b0000000000000000000001000: n898 = filter_fc_hi;
      25'b0000000000000000000000100: n898 = filter_fc_hi;
      25'b0000000000000000000000010: n898 = filter_fc_hi;
      25'b0000000000000000000000001: n898 = filter_fc_hi;
      default: n898 = filter_fc_hi;
    endcase
  /* sid6581.vhd:300:41  */
  always @*
    case (n875)
      25'b1000000000000000000000000: n899 = filter_res_filt;
      25'b0100000000000000000000000: n899 = di;
      25'b0010000000000000000000000: n899 = filter_res_filt;
      25'b0001000000000000000000000: n899 = filter_res_filt;
      25'b0000100000000000000000000: n899 = filter_res_filt;
      25'b0000010000000000000000000: n899 = filter_res_filt;
      25'b0000001000000000000000000: n899 = filter_res_filt;
      25'b0000000100000000000000000: n899 = filter_res_filt;
      25'b0000000010000000000000000: n899 = filter_res_filt;
      25'b0000000001000000000000000: n899 = filter_res_filt;
      25'b0000000000100000000000000: n899 = filter_res_filt;
      25'b0000000000010000000000000: n899 = filter_res_filt;
      25'b0000000000001000000000000: n899 = filter_res_filt;
      25'b0000000000000100000000000: n899 = filter_res_filt;
      25'b0000000000000010000000000: n899 = filter_res_filt;
      25'b0000000000000001000000000: n899 = filter_res_filt;
      25'b0000000000000000100000000: n899 = filter_res_filt;
      25'b0000000000000000010000000: n899 = filter_res_filt;
      25'b0000000000000000001000000: n899 = filter_res_filt;
      25'b0000000000000000000100000: n899 = filter_res_filt;
      25'b0000000000000000000010000: n899 = filter_res_filt;
      25'b0000000000000000000001000: n899 = filter_res_filt;
      25'b0000000000000000000000100: n899 = filter_res_filt;
      25'b0000000000000000000000010: n899 = filter_res_filt;
      25'b0000000000000000000000001: n899 = filter_res_filt;
      default: n899 = filter_res_filt;
    endcase
  /* sid6581.vhd:300:41  */
  always @*
    case (n875)
      25'b1000000000000000000000000: n900 = di;
      25'b0100000000000000000000000: n900 = filter_mode_vol;
      25'b0010000000000000000000000: n900 = filter_mode_vol;
      25'b0001000000000000000000000: n900 = filter_mode_vol;
      25'b0000100000000000000000000: n900 = filter_mode_vol;
      25'b0000010000000000000000000: n900 = filter_mode_vol;
      25'b0000001000000000000000000: n900 = filter_mode_vol;
      25'b0000000100000000000000000: n900 = filter_mode_vol;
      25'b0000000010000000000000000: n900 = filter_mode_vol;
      25'b0000000001000000000000000: n900 = filter_mode_vol;
      25'b0000000000100000000000000: n900 = filter_mode_vol;
      25'b0000000000010000000000000: n900 = filter_mode_vol;
      25'b0000000000001000000000000: n900 = filter_mode_vol;
      25'b0000000000000100000000000: n900 = filter_mode_vol;
      25'b0000000000000010000000000: n900 = filter_mode_vol;
      25'b0000000000000001000000000: n900 = filter_mode_vol;
      25'b0000000000000000100000000: n900 = filter_mode_vol;
      25'b0000000000000000010000000: n900 = filter_mode_vol;
      25'b0000000000000000001000000: n900 = filter_mode_vol;
      25'b0000000000000000000100000: n900 = filter_mode_vol;
      25'b0000000000000000000010000: n900 = filter_mode_vol;
      25'b0000000000000000000001000: n900 = filter_mode_vol;
      25'b0000000000000000000000100: n900 = filter_mode_vol;
      25'b0000000000000000000000010: n900 = filter_mode_vol;
      25'b0000000000000000000000001: n900 = filter_mode_vol;
      default: n900 = filter_mode_vol;
    endcase
  /* sid6581.vhd:339:49  */
  assign n902 = addr == 5'b11001;
  /* sid6581.vhd:340:49  */
  assign n904 = addr == 5'b11010;
  /* sid6581.vhd:341:49  */
  assign n906 = addr == 5'b11011;
  /* sid6581.vhd:342:49  */
  assign n908 = addr == 5'b11100;
  /* sid6581.vhd:337:41  */
  assign n909 = {n908, n906, n904, n902};
  /* sid6581.vhd:337:41  */
  always @*
    case (n909)
      4'b1000: n910 = misc_env3;
      4'b0100: n910 = misc_osc3_random;
      4'b0010: n910 = misc_poty;
      4'b0001: n910 = misc_potx;
      default: n910 = do_buf;
    endcase
  /* sid6581.vhd:297:25  */
  assign n911 = n937 ? n876 : voice_1_freq_lo;
  /* sid6581.vhd:297:25  */
  assign n912 = n938 ? n877 : voice_1_freq_hi;
  /* sid6581.vhd:297:25  */
  assign n913 = n939 ? n878 : voice_1_pw_lo;
  /* sid6581.vhd:297:25  */
  assign n914 = n940 ? n879 : voice_1_pw_hi;
  /* sid6581.vhd:297:25  */
  assign n915 = n941 ? n880 : voice_1_control;
  /* sid6581.vhd:297:25  */
  assign n916 = n942 ? n881 : voice_1_att_dec;
  /* sid6581.vhd:297:25  */
  assign n917 = n943 ? n882 : voice_1_sus_rel;
  /* sid6581.vhd:297:25  */
  assign n918 = n944 ? n883 : voice_2_freq_lo;
  /* sid6581.vhd:297:25  */
  assign n919 = n945 ? n884 : voice_2_freq_hi;
  /* sid6581.vhd:297:25  */
  assign n920 = n946 ? n885 : voice_2_pw_lo;
  /* sid6581.vhd:297:25  */
  assign n921 = n947 ? n886 : voice_2_pw_hi;
  /* sid6581.vhd:297:25  */
  assign n922 = n948 ? n887 : voice_2_control;
  /* sid6581.vhd:297:25  */
  assign n923 = n949 ? n888 : voice_2_att_dec;
  /* sid6581.vhd:297:25  */
  assign n924 = n950 ? n889 : voice_2_sus_rel;
  /* sid6581.vhd:297:25  */
  assign n925 = n951 ? n890 : voice_3_freq_lo;
  /* sid6581.vhd:297:25  */
  assign n926 = n952 ? n891 : voice_3_freq_hi;
  /* sid6581.vhd:297:25  */
  assign n927 = n953 ? n892 : voice_3_pw_lo;
  /* sid6581.vhd:297:25  */
  assign n928 = n954 ? n893 : voice_3_pw_hi;
  /* sid6581.vhd:297:25  */
  assign n929 = n955 ? n894 : voice_3_control;
  /* sid6581.vhd:297:25  */
  assign n930 = n956 ? n895 : voice_3_att_dec;
  /* sid6581.vhd:297:25  */
  assign n931 = n957 ? n896 : voice_3_sus_rel;
  /* sid6581.vhd:297:25  */
  assign n932 = n958 ? n897 : filter_fc_lo;
  /* sid6581.vhd:297:25  */
  assign n933 = n959 ? n898 : filter_fc_hi;
  /* sid6581.vhd:297:25  */
  assign n934 = n960 ? n899 : filter_res_filt;
  /* sid6581.vhd:297:25  */
  assign n935 = n961 ? n900 : filter_mode_vol;
  /* sid6581.vhd:298:33  */
  assign n936 = we ? do_buf : n910;
  /* sid6581.vhd:297:25  */
  assign n937 = we & cs;
  /* sid6581.vhd:297:25  */
  assign n938 = we & cs;
  /* sid6581.vhd:297:25  */
  assign n939 = we & cs;
  /* sid6581.vhd:297:25  */
  assign n940 = we & cs;
  /* sid6581.vhd:297:25  */
  assign n941 = we & cs;
  /* sid6581.vhd:297:25  */
  assign n942 = we & cs;
  /* sid6581.vhd:297:25  */
  assign n943 = we & cs;
  /* sid6581.vhd:297:25  */
  assign n944 = we & cs;
  /* sid6581.vhd:297:25  */
  assign n945 = we & cs;
  /* sid6581.vhd:297:25  */
  assign n946 = we & cs;
  /* sid6581.vhd:297:25  */
  assign n947 = we & cs;
  /* sid6581.vhd:297:25  */
  assign n948 = we & cs;
  /* sid6581.vhd:297:25  */
  assign n949 = we & cs;
  /* sid6581.vhd:297:25  */
  assign n950 = we & cs;
  /* sid6581.vhd:297:25  */
  assign n951 = we & cs;
  /* sid6581.vhd:297:25  */
  assign n952 = we & cs;
  /* sid6581.vhd:297:25  */
  assign n953 = we & cs;
  /* sid6581.vhd:297:25  */
  assign n954 = we & cs;
  /* sid6581.vhd:297:25  */
  assign n955 = we & cs;
  /* sid6581.vhd:297:25  */
  assign n956 = we & cs;
  /* sid6581.vhd:297:25  */
  assign n957 = we & cs;
  /* sid6581.vhd:297:25  */
  assign n958 = we & cs;
  /* sid6581.vhd:297:25  */
  assign n959 = we & cs;
  /* sid6581.vhd:297:25  */
  assign n960 = we & cs;
  /* sid6581.vhd:297:25  */
  assign n961 = we & cs;
  /* sid6581.vhd:297:25  */
  assign n962 = cs ? n936 : do_buf;
  /* sid6581.vhd:265:17  */
  assign n964 = reset ? 8'b00000000 : n911;
  /* sid6581.vhd:265:17  */
  assign n966 = reset ? 8'b00000000 : n912;
  /* sid6581.vhd:265:17  */
  assign n968 = reset ? 8'b00000000 : n913;
  /* sid6581.vhd:265:17  */
  assign n970 = reset ? 4'b0000 : n914;
  /* sid6581.vhd:265:17  */
  assign n972 = reset ? 8'b00000000 : n915;
  /* sid6581.vhd:265:17  */
  assign n974 = reset ? 8'b00000000 : n916;
  /* sid6581.vhd:265:17  */
  assign n976 = reset ? 8'b00000000 : n917;
  /* sid6581.vhd:265:17  */
  assign n978 = reset ? 8'b00000000 : n918;
  /* sid6581.vhd:265:17  */
  assign n980 = reset ? 8'b00000000 : n919;
  /* sid6581.vhd:265:17  */
  assign n982 = reset ? 8'b00000000 : n920;
  /* sid6581.vhd:265:17  */
  assign n984 = reset ? 4'b0000 : n921;
  /* sid6581.vhd:265:17  */
  assign n986 = reset ? 8'b00000000 : n922;
  /* sid6581.vhd:265:17  */
  assign n988 = reset ? 8'b00000000 : n923;
  /* sid6581.vhd:265:17  */
  assign n990 = reset ? 8'b00000000 : n924;
  /* sid6581.vhd:265:17  */
  assign n992 = reset ? 8'b00000000 : n925;
  /* sid6581.vhd:265:17  */
  assign n994 = reset ? 8'b00000000 : n926;
  /* sid6581.vhd:265:17  */
  assign n996 = reset ? 8'b00000000 : n927;
  /* sid6581.vhd:265:17  */
  assign n998 = reset ? 4'b0000 : n928;
  /* sid6581.vhd:265:17  */
  assign n1000 = reset ? 8'b00000000 : n929;
  /* sid6581.vhd:265:17  */
  assign n1002 = reset ? 8'b00000000 : n930;
  /* sid6581.vhd:265:17  */
  assign n1004 = reset ? 8'b00000000 : n931;
  /* sid6581.vhd:265:17  */
  assign n1006 = reset ? 8'b00000000 : n932;
  /* sid6581.vhd:265:17  */
  assign n1008 = reset ? 8'b00000000 : n933;
  /* sid6581.vhd:265:17  */
  assign n1010 = reset ? 8'b00000000 : n934;
  /* sid6581.vhd:265:17  */
  assign n1012 = reset ? 8'b00000000 : n935;
  /* sid6581.vhd:265:17  */
  assign n1014 = reset ? 8'b00000000 : n962;
  /* sid6581.vhd:264:9  */
  always @(posedge clk_1mhz)
    n1042 <= n964;
  initial
    n1042 = 8'b00000000;
  /* sid6581.vhd:264:9  */
  always @(posedge clk_1mhz)
    n1043 <= n966;
  initial
    n1043 = 8'b00000000;
  /* sid6581.vhd:264:9  */
  always @(posedge clk_1mhz)
    n1044 <= n968;
  initial
    n1044 = 8'b00000000;
  /* sid6581.vhd:264:9  */
  always @(posedge clk_1mhz)
    n1045 <= n970;
  initial
    n1045 = 4'b0000;
  /* sid6581.vhd:264:9  */
  always @(posedge clk_1mhz)
    n1046 <= n972;
  initial
    n1046 = 8'b00000000;
  /* sid6581.vhd:264:9  */
  always @(posedge clk_1mhz)
    n1047 <= n974;
  initial
    n1047 = 8'b00000000;
  /* sid6581.vhd:264:9  */
  always @(posedge clk_1mhz)
    n1048 <= n976;
  initial
    n1048 = 8'b00000000;
  /* sid6581.vhd:264:9  */
  always @(posedge clk_1mhz)
    n1049 <= n978;
  initial
    n1049 = 8'b00000000;
  /* sid6581.vhd:264:9  */
  always @(posedge clk_1mhz)
    n1050 <= n980;
  initial
    n1050 = 8'b00000000;
  /* sid6581.vhd:264:9  */
  always @(posedge clk_1mhz)
    n1051 <= n982;
  initial
    n1051 = 8'b00000000;
  /* sid6581.vhd:264:9  */
  always @(posedge clk_1mhz)
    n1052 <= n984;
  initial
    n1052 = 4'b0000;
  /* sid6581.vhd:264:9  */
  always @(posedge clk_1mhz)
    n1053 <= n986;
  initial
    n1053 = 8'b00000000;
  /* sid6581.vhd:264:9  */
  always @(posedge clk_1mhz)
    n1054 <= n988;
  initial
    n1054 = 8'b00000000;
  /* sid6581.vhd:264:9  */
  always @(posedge clk_1mhz)
    n1055 <= n990;
  initial
    n1055 = 8'b00000000;
  /* sid6581.vhd:264:9  */
  always @(posedge clk_1mhz)
    n1056 <= n992;
  initial
    n1056 = 8'b00000000;
  /* sid6581.vhd:264:9  */
  always @(posedge clk_1mhz)
    n1057 <= n994;
  initial
    n1057 = 8'b00000000;
  /* sid6581.vhd:264:9  */
  always @(posedge clk_1mhz)
    n1058 <= n996;
  initial
    n1058 = 8'b00000000;
  /* sid6581.vhd:264:9  */
  always @(posedge clk_1mhz)
    n1059 <= n998;
  initial
    n1059 = 4'b0000;
  /* sid6581.vhd:264:9  */
  always @(posedge clk_1mhz)
    n1060 <= n1000;
  initial
    n1060 = 8'b00000000;
  /* sid6581.vhd:264:9  */
  always @(posedge clk_1mhz)
    n1061 <= n1002;
  initial
    n1061 = 8'b00000000;
  /* sid6581.vhd:264:9  */
  always @(posedge clk_1mhz)
    n1062 <= n1004;
  initial
    n1062 = 8'b00000000;
  /* sid6581.vhd:264:9  */
  always @(posedge clk_1mhz)
    n1063 <= n1006;
  initial
    n1063 = 8'b00000000;
  /* sid6581.vhd:264:9  */
  always @(posedge clk_1mhz)
    n1064 <= n1008;
  initial
    n1064 = 8'b00000000;
  /* sid6581.vhd:264:9  */
  always @(posedge clk_1mhz)
    n1065 <= n1010;
  initial
    n1065 = 8'b00000000;
  /* sid6581.vhd:264:9  */
  always @(posedge clk_1mhz)
    n1066 <= n1012;
  initial
    n1066 = 8'b00000000;
  /* sid6581.vhd:264:9  */
  always @(posedge clk_1mhz)
    n1067 <= n1014;
  initial
    n1067 = 8'b00000000;
endmodule

module rs232v2_Bbehavioral_40000000_0_115200
  (input  clk,
   input  sysclk,
   input  reset,
   input  rx,
   output tx,
   output rw,
   output en,
   input  [7:0] d_in,
   output [7:0] d_out,
   output [7:0] adr);
  wire [3:0] dec;
  wire [7:0] bcount;
  wire btick;
  wire [7:0] adr_i;
  wire [1:0] rstate;
  wire [7:0] rshift_reg;
  wire [3:0] rs_cnt;
  wire [3:0] rb_cnt;
  wire rx_rdy;
  wire [7:0] tstate;
  wire [8:0] tshift_reg;
  wire [3:0] ts_cnt;
  wire [3:0] tb_cnt;
  wire rw_int;
  wire en_int;
  wire [1:0] pstate;
  wire pen_int;
  wire prw_int;
  wire n74;
  wire [7:0] n76;
  wire [7:0] n78;
  wire n81;
  wire n91;
  wire [3:0] n92;
  wire n95;
  wire [3:0] n96;
  wire n99;
  wire [3:0] n100;
  wire n103;
  wire [3:0] n104;
  wire n107;
  wire [3:0] n108;
  wire n111;
  wire [3:0] n112;
  wire n115;
  wire [3:0] n116;
  wire n119;
  wire [3:0] n120;
  wire n123;
  wire [3:0] n124;
  wire n127;
  wire [3:0] n128;
  wire n131;
  wire n133;
  wire n134;
  wire [3:0] n135;
  wire n138;
  wire n140;
  wire n141;
  wire [3:0] n142;
  wire n145;
  wire n147;
  wire n148;
  wire [3:0] n149;
  wire n152;
  wire n154;
  wire n155;
  wire [3:0] n156;
  wire n159;
  wire n161;
  wire n162;
  wire [3:0] n163;
  wire n166;
  wire n168;
  wire n169;
  wire [3:0] n170;
  wire n175;
  wire [1:0] n177;
  wire n179;
  wire n181;
  wire [6:0] n182;
  wire [7:0] n183;
  wire [3:0] n185;
  wire n187;
  wire [1:0] n189;
  wire n191;
  wire [3:0] n193;
  wire n194;
  wire [7:0] n195;
  wire [3:0] n197;
  wire [3:0] n198;
  wire n199;
  wire n201;
  wire [3:0] n203;
  wire n205;
  wire [1:0] n207;
  wire n209;
  wire [2:0] n210;
  reg [1:0] n212;
  reg [7:0] n213;
  reg [3:0] n215;
  reg [3:0] n217;
  reg n220;
  wire n242;
  wire n247;
  wire n249;
  wire n251;
  wire [7:0] n253;
  wire n255;
  wire [7:0] n257;
  wire n259;
  wire [7:0] n261;
  wire n263;
  wire [7:0] n264;
  wire n266;
  wire n268;
  wire [3:0] n269;
  wire [3:0] n270;
  wire [7:0] n272;
  wire n274;
  wire n275;
  wire [7:0] n278;
  wire n280;
  wire [3:0] n281;
  wire [3:0] n282;
  wire [7:0] n283;
  wire n284;
  wire n286;
  wire [3:0] n287;
  wire [3:0] n288;
  wire [7:0] n290;
  wire n292;
  wire [3:0] n293;
  wire [3:0] n294;
  wire [7:0] n296;
  wire n298;
  wire n300;
  wire [7:0] n301;
  wire [7:0] n303;
  wire n305;
  wire [7:0] n306;
  wire [7:0] n308;
  wire n310;
  wire n312;
  wire [3:0] n313;
  wire [8:0] n321;
  wire n323;
  wire n325;
  wire [7:0] n326;
  wire [8:0] n328;
  wire [3:0] n330;
  wire n332;
  wire [7:0] n334;
  wire [3:0] n336;
  wire n337;
  wire [8:0] n338;
  wire [3:0] n340;
  wire [3:0] n341;
  wire n343;
  wire [3:0] n344;
  wire [8:0] n351;
  wire n353;
  wire n355;
  wire [7:0] n356;
  wire [8:0] n358;
  wire [3:0] n360;
  wire n362;
  wire [7:0] n364;
  wire [3:0] n366;
  wire n367;
  wire [8:0] n368;
  wire [3:0] n370;
  wire [3:0] n371;
  wire n373;
  wire [10:0] n374;
  wire [3:0] n375;
  wire [3:0] n376;
  reg [3:0] n377;
  wire [3:0] n378;
  wire [3:0] n379;
  reg [3:0] n380;
  wire [3:0] n381;
  wire [3:0] n382;
  reg [3:0] n383;
  wire [3:0] n384;
  wire [3:0] n385;
  reg [3:0] n386;
  reg [7:0] n390;
  reg [8:0] n391;
  reg [3:0] n394;
  reg [3:0] n397;
  reg n398;
  reg n402;
  wire [7:0] n403;
  wire [7:0] n405;
  wire [1:0] n442;
  wire n444;
  wire n445;
  wire [1:0] n447;
  wire n449;
  wire n450;
  wire n452;
  wire [1:0] n454;
  wire n456;
  wire n457;
  wire n458;
  wire n459;
  wire [1:0] n461;
  wire n463;
  wire n465;
  wire [3:0] n466;
  reg [1:0] n468;
  reg n470;
  reg n472;
  wire [7:0] n484;
  reg [7:0] n485;
  reg [7:0] n486;
  reg n487;
  wire [7:0] n488;
  reg [7:0] n489;
  wire [1:0] n490;
  reg [1:0] n491;
  wire [7:0] n492;
  reg [7:0] n493;
  wire [3:0] n494;
  reg [3:0] n495;
  wire [3:0] n496;
  reg [3:0] n497;
  wire n498;
  reg n499;
  wire [7:0] n500;
  reg [7:0] n501;
  wire [8:0] n502;
  reg [8:0] n503;
  wire [3:0] n504;
  reg [3:0] n505;
  wire [3:0] n506;
  reg [3:0] n507;
  wire n508;
  reg n509;
  wire n510;
  reg n511;
  reg [1:0] n512;
  reg n513;
  reg n514;
  wire [7:0] n517; // mem_rd
  wire [7:0] n518; // mem_rd
  assign tx = n242; //(module output)
  assign rw = prw_int; //(module output)
  assign en = pen_int; //(module output)
  assign d_out = n485; //(module output)
  assign adr = adr_i; //(module output)
  /* RS232v2.vhd:50:10  */
  assign dec = n92; // (signal)
  /* RS232v2.vhd:53:10  */
  assign bcount = n486; // (signal)
  /* RS232v2.vhd:54:10  */
  assign btick = n487; // (signal)
  /* RS232v2.vhd:56:10  */
  assign adr_i = n489; // (signal)
  /* RS232v2.vhd:58:10  */
  assign rstate = n491; // (signal)
  /* RS232v2.vhd:59:10  */
  assign rshift_reg = n493; // (signal)
  /* RS232v2.vhd:60:10  */
  assign rs_cnt = n495; // (signal)
  /* RS232v2.vhd:61:10  */
  assign rb_cnt = n497; // (signal)
  /* RS232v2.vhd:62:10  */
  assign rx_rdy = n499; // (signal)
  /* RS232v2.vhd:64:10  */
  assign tstate = n501; // (signal)
  /* RS232v2.vhd:65:10  */
  assign tshift_reg = n503; // (signal)
  /* RS232v2.vhd:66:10  */
  assign ts_cnt = n505; // (signal)
  /* RS232v2.vhd:67:10  */
  assign tb_cnt = n507; // (signal)
  /* RS232v2.vhd:68:10  */
  assign rw_int = n509; // (signal)
  /* RS232v2.vhd:69:10  */
  assign en_int = n511; // (signal)
  /* RS232v2.vhd:71:10  */
  assign pstate = n512; // (signal)
  /* RS232v2.vhd:72:10  */
  assign pen_int = n513; // (signal)
  /* RS232v2.vhd:73:10  */
  assign prw_int = n514; // (signal)
  /* RS232v2.vhd:87:26  */
  assign n74 = $unsigned(bcount) > $unsigned(8'b00101001);
  /* RS232v2.vhd:91:38  */
  assign n76 = bcount + 8'b00000001;
  /* RS232v2.vhd:87:17  */
  assign n78 = n74 ? 8'b00000000 : n76;
  /* RS232v2.vhd:87:17  */
  assign n81 = n74 ? 1'b1 : 1'b0;
  /* RS232v2.vhd:125:28  */
  assign n91 = rshift_reg == 8'b00110000;
  /* RS232v2.vhd:125:13  */
  assign n92 = n91 ? 4'b0000 : n96;
  /* RS232v2.vhd:126:28  */
  assign n95 = rshift_reg == 8'b00110001;
  /* RS232v2.vhd:125:32  */
  assign n96 = n95 ? 4'b0001 : n100;
  /* RS232v2.vhd:127:28  */
  assign n99 = rshift_reg == 8'b00110010;
  /* RS232v2.vhd:126:32  */
  assign n100 = n99 ? 4'b0010 : n104;
  /* RS232v2.vhd:128:28  */
  assign n103 = rshift_reg == 8'b00110011;
  /* RS232v2.vhd:127:32  */
  assign n104 = n103 ? 4'b0011 : n108;
  /* RS232v2.vhd:129:28  */
  assign n107 = rshift_reg == 8'b00110100;
  /* RS232v2.vhd:128:32  */
  assign n108 = n107 ? 4'b0100 : n112;
  /* RS232v2.vhd:130:28  */
  assign n111 = rshift_reg == 8'b00110101;
  /* RS232v2.vhd:129:32  */
  assign n112 = n111 ? 4'b0101 : n116;
  /* RS232v2.vhd:131:28  */
  assign n115 = rshift_reg == 8'b00110110;
  /* RS232v2.vhd:130:32  */
  assign n116 = n115 ? 4'b0110 : n120;
  /* RS232v2.vhd:132:28  */
  assign n119 = rshift_reg == 8'b00110111;
  /* RS232v2.vhd:131:32  */
  assign n120 = n119 ? 4'b0111 : n124;
  /* RS232v2.vhd:133:28  */
  assign n123 = rshift_reg == 8'b00111000;
  /* RS232v2.vhd:132:32  */
  assign n124 = n123 ? 4'b1000 : n128;
  /* RS232v2.vhd:134:28  */
  assign n127 = rshift_reg == 8'b00111001;
  /* RS232v2.vhd:133:32  */
  assign n128 = n127 ? 4'b1001 : n135;
  /* RS232v2.vhd:135:28  */
  assign n131 = rshift_reg == 8'b01000001;
  /* RS232v2.vhd:135:45  */
  assign n133 = rshift_reg == 8'b01100001;
  /* RS232v2.vhd:135:32  */
  assign n134 = n131 | n133;
  /* RS232v2.vhd:134:32  */
  assign n135 = n134 ? 4'b1010 : n142;
  /* RS232v2.vhd:136:28  */
  assign n138 = rshift_reg == 8'b01000010;
  /* RS232v2.vhd:136:45  */
  assign n140 = rshift_reg == 8'b01100010;
  /* RS232v2.vhd:136:32  */
  assign n141 = n138 | n140;
  /* RS232v2.vhd:135:49  */
  assign n142 = n141 ? 4'b1011 : n149;
  /* RS232v2.vhd:137:28  */
  assign n145 = rshift_reg == 8'b01000011;
  /* RS232v2.vhd:137:45  */
  assign n147 = rshift_reg == 8'b01100011;
  /* RS232v2.vhd:137:32  */
  assign n148 = n145 | n147;
  /* RS232v2.vhd:136:49  */
  assign n149 = n148 ? 4'b1100 : n156;
  /* RS232v2.vhd:138:28  */
  assign n152 = rshift_reg == 8'b01000100;
  /* RS232v2.vhd:138:45  */
  assign n154 = rshift_reg == 8'b01100100;
  /* RS232v2.vhd:138:32  */
  assign n155 = n152 | n154;
  /* RS232v2.vhd:137:49  */
  assign n156 = n155 ? 4'b1101 : n163;
  /* RS232v2.vhd:139:28  */
  assign n159 = rshift_reg == 8'b01000101;
  /* RS232v2.vhd:139:45  */
  assign n161 = rshift_reg == 8'b01100101;
  /* RS232v2.vhd:139:32  */
  assign n162 = n159 | n161;
  /* RS232v2.vhd:138:50  */
  assign n163 = n162 ? 4'b1110 : n170;
  /* RS232v2.vhd:140:28  */
  assign n166 = rshift_reg == 8'b01000110;
  /* RS232v2.vhd:140:45  */
  assign n168 = rshift_reg == 8'b01100110;
  /* RS232v2.vhd:140:32  */
  assign n169 = n166 | n168;
  /* RS232v2.vhd:139:50  */
  assign n170 = n169 ? 4'b1111 : 4'b0000;
  /* RS232v2.vhd:159:26  */
  assign n175 = ~rx;
  /* RS232v2.vhd:159:21  */
  assign n177 = n175 ? 2'b01 : rstate;
  /* RS232v2.vhd:155:29  */
  assign n179 = rstate == 2'b00;
  /* RS232v2.vhd:163:30  */
  assign n181 = rs_cnt == 4'b0000;
  /* RS232v2.vhd:165:54  */
  assign n182 = rshift_reg[7:1]; // extract
  /* RS232v2.vhd:165:42  */
  assign n183 = {rx, n182};
  /* RS232v2.vhd:166:42  */
  assign n185 = rb_cnt - 4'b0001;
  /* RS232v2.vhd:167:34  */
  assign n187 = rb_cnt == 4'b0000;
  /* RS232v2.vhd:163:21  */
  assign n189 = n194 ? 2'b10 : rstate;
  /* RS232v2.vhd:163:21  */
  assign n191 = n199 ? 1'b1 : rx_rdy;
  /* RS232v2.vhd:171:43  */
  assign n193 = rs_cnt - 4'b0001;
  /* RS232v2.vhd:163:21  */
  assign n194 = n187 & n181;
  /* RS232v2.vhd:163:21  */
  assign n195 = n181 ? n183 : rshift_reg;
  /* RS232v2.vhd:163:21  */
  assign n197 = n181 ? 4'b0111 : n193;
  /* RS232v2.vhd:163:21  */
  assign n198 = n181 ? n185 : rb_cnt;
  /* RS232v2.vhd:163:21  */
  assign n199 = n187 & n181;
  /* RS232v2.vhd:162:29  */
  assign n201 = rstate == 2'b01;
  /* RS232v2.vhd:176:38  */
  assign n203 = rs_cnt - 4'b0001;
  /* RS232v2.vhd:177:30  */
  assign n205 = rs_cnt == 4'b0000;
  /* RS232v2.vhd:177:21  */
  assign n207 = n205 ? 2'b00 : rstate;
  /* RS232v2.vhd:174:29  */
  assign n209 = rstate == 2'b10;
  /* RS232v2.vhd:154:21  */
  assign n210 = {n209, n201, n179};
  /* RS232v2.vhd:154:21  */
  always @*
    case (n210)
      3'b100: n212 = n207;
      3'b010: n212 = n189;
      3'b001: n212 = n177;
      default: n212 = 2'b00;
    endcase
  /* RS232v2.vhd:154:21  */
  always @*
    case (n210)
      3'b100: n213 = rshift_reg;
      3'b010: n213 = n195;
      3'b001: n213 = rshift_reg;
      default: n213 = rshift_reg;
    endcase
  /* RS232v2.vhd:154:21  */
  always @*
    case (n210)
      3'b100: n215 = n203;
      3'b010: n215 = n197;
      3'b001: n215 = 4'b1011;
      default: n215 = rs_cnt;
    endcase
  /* RS232v2.vhd:154:21  */
  always @*
    case (n210)
      3'b100: n217 = rb_cnt;
      3'b010: n217 = n198;
      3'b001: n217 = 4'b0111;
      default: n217 = rb_cnt;
    endcase
  /* RS232v2.vhd:154:21  */
  always @*
    case (n210)
      3'b100: n220 = 1'b0;
      3'b010: n220 = n191;
      3'b001: n220 = 1'b0;
      default: n220 = rx_rdy;
    endcase
  /* RS232v2.vhd:186:17  */
  assign n242 = tshift_reg[0]; // extract
  /* RS232v2.vhd:208:38  */
  assign n247 = rshift_reg == 8'b01010010;
  /* RS232v2.vhd:211:41  */
  assign n249 = rshift_reg == 8'b01010111;
  /* RS232v2.vhd:214:41  */
  assign n251 = rshift_reg == 8'b01110111;
  /* RS232v2.vhd:214:25  */
  assign n253 = n251 ? 8'b00100101 : tstate;
  /* RS232v2.vhd:214:25  */
  assign n255 = n251 ? 1'b1 : rw_int;
  /* RS232v2.vhd:211:25  */
  assign n257 = n249 ? 8'b00010000 : n253;
  /* RS232v2.vhd:211:25  */
  assign n259 = n249 ? 1'b1 : n255;
  /* RS232v2.vhd:208:25  */
  assign n261 = n247 ? 8'b00010000 : n257;
  /* RS232v2.vhd:208:25  */
  assign n263 = n247 ? 1'b0 : n259;
  /* RS232v2.vhd:207:21  */
  assign n264 = rx_rdy ? n261 : tstate;
  /* RS232v2.vhd:207:21  */
  assign n266 = rx_rdy ? n263 : 1'b0;
  /* RS232v2.vhd:205:29  */
  assign n268 = tstate == 8'b00000000;
  /* RS232v2.vhd:56:10  */
  assign n269 = adr_i[7:4]; // extract
  /* RS232v2.vhd:222:21  */
  assign n270 = rx_rdy ? dec : n269;
  /* RS232v2.vhd:222:21  */
  assign n272 = rx_rdy ? 8'b00010001 : tstate;
  /* RS232v2.vhd:221:29  */
  assign n274 = tstate == 8'b00010000;
  /* RS232v2.vhd:230:34  */
  assign n275 = ~rw_int;
  /* RS232v2.vhd:230:25  */
  assign n278 = n275 ? 8'b00110000 : 8'b00100000;
  /* RS232v2.vhd:228:21  */
  assign n280 = n284 ? 1'b1 : en_int;
  /* RS232v2.vhd:56:10  */
  assign n281 = adr_i[3:0]; // extract
  /* RS232v2.vhd:228:21  */
  assign n282 = rx_rdy ? dec : n281;
  /* RS232v2.vhd:228:21  */
  assign n283 = rx_rdy ? n278 : tstate;
  /* RS232v2.vhd:228:21  */
  assign n284 = n275 & rx_rdy;
  /* RS232v2.vhd:227:29  */
  assign n286 = tstate == 8'b00010001;
  /* RS232v2.vhd:35:10  */
  assign n287 = n485[7:4]; // extract
  /* RS232v2.vhd:238:21  */
  assign n288 = rx_rdy ? dec : n287;
  /* RS232v2.vhd:238:21  */
  assign n290 = rx_rdy ? 8'b00100011 : tstate;
  /* RS232v2.vhd:237:29  */
  assign n292 = tstate == 8'b00100000;
  /* RS232v2.vhd:35:10  */
  assign n293 = n485[3:0]; // extract
  /* RS232v2.vhd:244:21  */
  assign n294 = rx_rdy ? dec : n293;
  /* RS232v2.vhd:244:21  */
  assign n296 = rx_rdy ? 8'b00000000 : tstate;
  /* RS232v2.vhd:244:21  */
  assign n298 = rx_rdy ? 1'b1 : en_int;
  /* RS232v2.vhd:243:29  */
  assign n300 = tstate == 8'b00100011;
  /* RS232v2.vhd:252:21  */
  assign n301 = rx_rdy ? rshift_reg : adr_i;
  /* RS232v2.vhd:252:21  */
  assign n303 = rx_rdy ? 8'b00100110 : tstate;
  /* RS232v2.vhd:251:29  */
  assign n305 = tstate == 8'b00100101;
  /* RS232v2.vhd:258:21  */
  assign n306 = rx_rdy ? rshift_reg : n485;
  /* RS232v2.vhd:258:21  */
  assign n308 = rx_rdy ? 8'b00000000 : tstate;
  /* RS232v2.vhd:258:21  */
  assign n310 = rx_rdy ? 1'b1 : en_int;
  /* RS232v2.vhd:257:29  */
  assign n312 = tstate == 8'b00100110;
  /* RS232v2.vhd:269:56  */
  assign n313 = d_in[7:4]; // extract
  /* RS232v2.vhd:269:71  */
  assign n321 = {n518, 1'b0};
  /* RS232v2.vhd:265:29  */
  assign n323 = tstate == 8'b00110000;
  /* RS232v2.vhd:273:30  */
  assign n325 = ts_cnt == 4'b0000;
  /* RS232v2.vhd:275:55  */
  assign n326 = tshift_reg[8:1]; // extract
  /* RS232v2.vhd:275:43  */
  assign n328 = {1'b1, n326};
  /* RS232v2.vhd:276:42  */
  assign n330 = tb_cnt - 4'b0001;
  /* RS232v2.vhd:277:34  */
  assign n332 = tb_cnt == 4'b0000;
  /* RS232v2.vhd:273:21  */
  assign n334 = n337 ? 8'b00110110 : tstate;
  /* RS232v2.vhd:279:43  */
  assign n336 = ts_cnt - 4'b0001;
  /* RS232v2.vhd:273:21  */
  assign n337 = n332 & n325;
  /* RS232v2.vhd:273:21  */
  assign n338 = n325 ? n328 : tshift_reg;
  /* RS232v2.vhd:273:21  */
  assign n340 = n325 ? 4'b0111 : n336;
  /* RS232v2.vhd:273:21  */
  assign n341 = n325 ? n330 : tb_cnt;
  /* RS232v2.vhd:272:29  */
  assign n343 = tstate == 8'b00110001;
  /* RS232v2.vhd:286:56  */
  assign n344 = d_in[3:0]; // extract
  /* RS232v2.vhd:286:71  */
  assign n351 = {n517, 1'b0};
  /* RS232v2.vhd:282:29  */
  assign n353 = tstate == 8'b00110110;
  /* RS232v2.vhd:290:30  */
  assign n355 = ts_cnt == 4'b0000;
  /* RS232v2.vhd:292:55  */
  assign n356 = tshift_reg[8:1]; // extract
  /* RS232v2.vhd:292:43  */
  assign n358 = {1'b1, n356};
  /* RS232v2.vhd:293:42  */
  assign n360 = tb_cnt - 4'b0001;
  /* RS232v2.vhd:294:34  */
  assign n362 = tb_cnt == 4'b0000;
  /* RS232v2.vhd:290:21  */
  assign n364 = n367 ? 8'b00000000 : tstate;
  /* RS232v2.vhd:296:43  */
  assign n366 = ts_cnt - 4'b0001;
  /* RS232v2.vhd:290:21  */
  assign n367 = n362 & n355;
  /* RS232v2.vhd:290:21  */
  assign n368 = n355 ? n358 : tshift_reg;
  /* RS232v2.vhd:290:21  */
  assign n370 = n355 ? 4'b0111 : n366;
  /* RS232v2.vhd:290:21  */
  assign n371 = n355 ? n360 : tb_cnt;
  /* RS232v2.vhd:289:29  */
  assign n373 = tstate == 8'b00110111;
  /* RS232v2.vhd:204:21  */
  assign n374 = {n373, n353, n343, n323, n312, n305, n300, n292, n286, n274, n268};
  /* RS232v2.vhd:258:21  */
  assign n375 = n306[3:0]; // extract
  /* RS232v2.vhd:35:10  */
  assign n376 = n485[3:0]; // extract
  /* RS232v2.vhd:204:21  */
  always @*
    case (n374)
      11'b10000000000: n377 = n376;
      11'b01000000000: n377 = n376;
      11'b00100000000: n377 = n376;
      11'b00010000000: n377 = n376;
      11'b00001000000: n377 = n375;
      11'b00000100000: n377 = n376;
      11'b00000010000: n377 = n294;
      11'b00000001000: n377 = n376;
      11'b00000000100: n377 = n376;
      11'b00000000010: n377 = n376;
      11'b00000000001: n377 = n376;
      default: n377 = n376;
    endcase
  /* RS232v2.vhd:258:21  */
  assign n378 = n306[7:4]; // extract
  /* RS232v2.vhd:35:10  */
  assign n379 = n485[7:4]; // extract
  /* RS232v2.vhd:204:21  */
  always @*
    case (n374)
      11'b10000000000: n380 = n379;
      11'b01000000000: n380 = n379;
      11'b00100000000: n380 = n379;
      11'b00010000000: n380 = n379;
      11'b00001000000: n380 = n378;
      11'b00000100000: n380 = n379;
      11'b00000010000: n380 = n379;
      11'b00000001000: n380 = n288;
      11'b00000000100: n380 = n379;
      11'b00000000010: n380 = n379;
      11'b00000000001: n380 = n379;
      default: n380 = n379;
    endcase
  /* RS232v2.vhd:252:21  */
  assign n381 = n301[3:0]; // extract
  /* RS232v2.vhd:56:10  */
  assign n382 = adr_i[3:0]; // extract
  /* RS232v2.vhd:204:21  */
  always @*
    case (n374)
      11'b10000000000: n383 = n382;
      11'b01000000000: n383 = n382;
      11'b00100000000: n383 = n382;
      11'b00010000000: n383 = n382;
      11'b00001000000: n383 = n382;
      11'b00000100000: n383 = n381;
      11'b00000010000: n383 = n382;
      11'b00000001000: n383 = n382;
      11'b00000000100: n383 = n282;
      11'b00000000010: n383 = n382;
      11'b00000000001: n383 = n382;
      default: n383 = n382;
    endcase
  /* RS232v2.vhd:252:21  */
  assign n384 = n301[7:4]; // extract
  /* RS232v2.vhd:56:10  */
  assign n385 = adr_i[7:4]; // extract
  /* RS232v2.vhd:204:21  */
  always @*
    case (n374)
      11'b10000000000: n386 = n385;
      11'b01000000000: n386 = n385;
      11'b00100000000: n386 = n385;
      11'b00010000000: n386 = n385;
      11'b00001000000: n386 = n385;
      11'b00000100000: n386 = n384;
      11'b00000010000: n386 = n385;
      11'b00000001000: n386 = n385;
      11'b00000000100: n386 = n385;
      11'b00000000010: n386 = n270;
      11'b00000000001: n386 = n385;
      default: n386 = n385;
    endcase
  /* RS232v2.vhd:204:21  */
  always @*
    case (n374)
      11'b10000000000: n390 = n364;
      11'b01000000000: n390 = 8'b00110111;
      11'b00100000000: n390 = n334;
      11'b00010000000: n390 = 8'b00110001;
      11'b00001000000: n390 = n308;
      11'b00000100000: n390 = n303;
      11'b00000010000: n390 = n296;
      11'b00000001000: n390 = n290;
      11'b00000000100: n390 = n283;
      11'b00000000010: n390 = n272;
      11'b00000000001: n390 = n264;
      default: n390 = 8'bX;
    endcase
  /* RS232v2.vhd:204:21  */
  always @*
    case (n374)
      11'b10000000000: n391 = n368;
      11'b01000000000: n391 = n351;
      11'b00100000000: n391 = n338;
      11'b00010000000: n391 = n321;
      11'b00001000000: n391 = tshift_reg;
      11'b00000100000: n391 = tshift_reg;
      11'b00000010000: n391 = tshift_reg;
      11'b00000001000: n391 = tshift_reg;
      11'b00000000100: n391 = tshift_reg;
      11'b00000000010: n391 = tshift_reg;
      11'b00000000001: n391 = tshift_reg;
      default: n391 = tshift_reg;
    endcase
  /* RS232v2.vhd:204:21  */
  always @*
    case (n374)
      11'b10000000000: n394 = n370;
      11'b01000000000: n394 = 4'b0111;
      11'b00100000000: n394 = n340;
      11'b00010000000: n394 = 4'b0111;
      11'b00001000000: n394 = ts_cnt;
      11'b00000100000: n394 = ts_cnt;
      11'b00000010000: n394 = ts_cnt;
      11'b00000001000: n394 = ts_cnt;
      11'b00000000100: n394 = ts_cnt;
      11'b00000000010: n394 = ts_cnt;
      11'b00000000001: n394 = ts_cnt;
      default: n394 = ts_cnt;
    endcase
  /* RS232v2.vhd:204:21  */
  always @*
    case (n374)
      11'b10000000000: n397 = n371;
      11'b01000000000: n397 = 4'b1010;
      11'b00100000000: n397 = n341;
      11'b00010000000: n397 = 4'b1010;
      11'b00001000000: n397 = tb_cnt;
      11'b00000100000: n397 = tb_cnt;
      11'b00000010000: n397 = tb_cnt;
      11'b00000001000: n397 = tb_cnt;
      11'b00000000100: n397 = tb_cnt;
      11'b00000000010: n397 = tb_cnt;
      11'b00000000001: n397 = tb_cnt;
      default: n397 = tb_cnt;
    endcase
  /* RS232v2.vhd:204:21  */
  always @*
    case (n374)
      11'b10000000000: n398 = rw_int;
      11'b01000000000: n398 = rw_int;
      11'b00100000000: n398 = rw_int;
      11'b00010000000: n398 = rw_int;
      11'b00001000000: n398 = rw_int;
      11'b00000100000: n398 = rw_int;
      11'b00000010000: n398 = rw_int;
      11'b00000001000: n398 = rw_int;
      11'b00000000100: n398 = rw_int;
      11'b00000000010: n398 = rw_int;
      11'b00000000001: n398 = n266;
      default: n398 = rw_int;
    endcase
  /* RS232v2.vhd:204:21  */
  always @*
    case (n374)
      11'b10000000000: n402 = en_int;
      11'b01000000000: n402 = 1'b0;
      11'b00100000000: n402 = en_int;
      11'b00010000000: n402 = 1'b0;
      11'b00001000000: n402 = n310;
      11'b00000100000: n402 = en_int;
      11'b00000010000: n402 = n298;
      11'b00000001000: n402 = en_int;
      11'b00000000100: n402 = n280;
      11'b00000000010: n402 = en_int;
      11'b00000000001: n402 = 1'b0;
      default: n402 = en_int;
    endcase
  /* RS232v2.vhd:203:9  */
  assign n403 = {n380, n377};
  /* RS232v2.vhd:203:9  */
  assign n405 = {n386, n383};
  /* RS232v2.vhd:321:17  */
  assign n442 = en_int ? 2'b01 : pstate;
  /* RS232v2.vhd:318:21  */
  assign n444 = pstate == 2'b00;
  /* RS232v2.vhd:326:26  */
  assign n445 = ~sysclk;
  /* RS232v2.vhd:326:17  */
  assign n447 = n445 ? 2'b10 : pstate;
  /* RS232v2.vhd:326:17  */
  assign n449 = n445 ? 1'b1 : pen_int;
  /* RS232v2.vhd:326:17  */
  assign n450 = n445 ? rw_int : prw_int;
  /* RS232v2.vhd:325:21  */
  assign n452 = pstate == 2'b01;
  /* RS232v2.vhd:333:17  */
  assign n454 = sysclk ? 2'b11 : pstate;
  /* RS232v2.vhd:332:21  */
  assign n456 = pstate == 2'b10;
  /* RS232v2.vhd:338:26  */
  assign n457 = ~sysclk;
  /* RS232v2.vhd:338:41  */
  assign n458 = ~en_int;
  /* RS232v2.vhd:338:31  */
  assign n459 = n458 & n457;
  /* RS232v2.vhd:338:17  */
  assign n461 = n459 ? 2'b00 : pstate;
  /* RS232v2.vhd:338:17  */
  assign n463 = n459 ? 1'b0 : pen_int;
  /* RS232v2.vhd:337:21  */
  assign n465 = pstate == 2'b11;
  /* RS232v2.vhd:317:13  */
  assign n466 = {n465, n456, n452, n444};
  /* RS232v2.vhd:317:13  */
  always @*
    case (n466)
      4'b1000: n468 = n461;
      4'b0100: n468 = n454;
      4'b0010: n468 = n447;
      4'b0001: n468 = n442;
      default: n468 = 2'b00;
    endcase
  /* RS232v2.vhd:317:13  */
  always @*
    case (n466)
      4'b1000: n470 = n463;
      4'b0100: n470 = pen_int;
      4'b0010: n470 = n449;
      4'b0001: n470 = 1'b0;
      default: n470 = pen_int;
    endcase
  /* RS232v2.vhd:317:13  */
  always @*
    case (n466)
      4'b1000: n472 = prw_int;
      4'b0100: n472 = prw_int;
      4'b0010: n472 = n450;
      4'b0001: n472 = 1'b0;
      default: n472 = prw_int;
    endcase
  /* RS232v2.vhd:202:9  */
  assign n484 = btick ? n403 : n485;
  /* RS232v2.vhd:202:9  */
  always @(posedge clk or posedge reset)
    if (reset)
      n485 <= 8'b00000000;
    else
      n485 <= n484;
  /* RS232v2.vhd:86:17  */
  always @(posedge clk or posedge reset)
    if (reset)
      n486 <= 8'b00000000;
    else
      n486 <= n78;
  /* RS232v2.vhd:86:17  */
  always @(posedge clk or posedge reset)
    if (reset)
      n487 <= 1'b0;
    else
      n487 <= n81;
  /* RS232v2.vhd:202:9  */
  assign n488 = btick ? n405 : adr_i;
  /* RS232v2.vhd:202:9  */
  always @(posedge clk or posedge reset)
    if (reset)
      n489 <= 8'b00000000;
    else
      n489 <= n488;
  /* RS232v2.vhd:152:9  */
  assign n490 = btick ? n212 : rstate;
  /* RS232v2.vhd:152:9  */
  always @(posedge clk or posedge reset)
    if (reset)
      n491 <= 2'b00;
    else
      n491 <= n490;
  /* RS232v2.vhd:152:9  */
  assign n492 = btick ? n213 : rshift_reg;
  /* RS232v2.vhd:152:9  */
  always @(posedge clk or posedge reset)
    if (reset)
      n493 <= 8'b00000000;
    else
      n493 <= n492;
  /* RS232v2.vhd:152:9  */
  assign n494 = btick ? n215 : rs_cnt;
  /* RS232v2.vhd:152:9  */
  always @(posedge clk or posedge reset)
    if (reset)
      n495 <= 4'b0000;
    else
      n495 <= n494;
  /* RS232v2.vhd:152:9  */
  assign n496 = btick ? n217 : rb_cnt;
  /* RS232v2.vhd:152:9  */
  always @(posedge clk or posedge reset)
    if (reset)
      n497 <= 4'b0000;
    else
      n497 <= n496;
  /* RS232v2.vhd:152:9  */
  assign n498 = btick ? n220 : rx_rdy;
  /* RS232v2.vhd:152:9  */
  always @(posedge clk or posedge reset)
    if (reset)
      n499 <= 1'b0;
    else
      n499 <= n498;
  /* RS232v2.vhd:202:9  */
  assign n500 = btick ? n390 : tstate;
  /* RS232v2.vhd:202:9  */
  always @(posedge clk or posedge reset)
    if (reset)
      n501 <= 8'b00000000;
    else
      n501 <= n500;
  /* RS232v2.vhd:202:9  */
  assign n502 = btick ? n391 : tshift_reg;
  /* RS232v2.vhd:202:9  */
  always @(posedge clk or posedge reset)
    if (reset)
      n503 <= 9'b111111111;
    else
      n503 <= n502;
  /* RS232v2.vhd:202:9  */
  assign n504 = btick ? n394 : ts_cnt;
  /* RS232v2.vhd:202:9  */
  always @(posedge clk or posedge reset)
    if (reset)
      n505 <= 4'b0000;
    else
      n505 <= n504;
  /* RS232v2.vhd:202:9  */
  assign n506 = btick ? n397 : tb_cnt;
  /* RS232v2.vhd:202:9  */
  always @(posedge clk or posedge reset)
    if (reset)
      n507 <= 4'b0000;
    else
      n507 <= n506;
  /* RS232v2.vhd:202:9  */
  assign n508 = btick ? n398 : rw_int;
  /* RS232v2.vhd:202:9  */
  always @(posedge clk or posedge reset)
    if (reset)
      n509 <= 1'b0;
    else
      n509 <= n508;
  /* RS232v2.vhd:202:9  */
  assign n510 = btick ? n402 : en_int;
  /* RS232v2.vhd:202:9  */
  always @(posedge clk or posedge reset)
    if (reset)
      n511 <= 1'b0;
    else
      n511 <= n510;
  /* RS232v2.vhd:316:9  */
  always @(posedge clk or posedge reset)
    if (reset)
      n512 <= 2'b00;
    else
      n512 <= n468;
  /* RS232v2.vhd:316:9  */
  always @(posedge clk or posedge reset)
    if (reset)
      n513 <= 1'b0;
    else
      n513 <= n470;
  /* RS232v2.vhd:316:9  */
  always @(posedge clk or posedge reset)
    if (reset)
      n514 <= 1'b0;
    else
      n514 <= n472;
  /* RS232v2.vhd:269:39  */
  reg [7:0] n515[15:0] ; // memory
  initial begin
    n515[15] = 8'b01000110;
    n515[14] = 8'b01000101;
    n515[13] = 8'b01000100;
    n515[12] = 8'b01000011;
    n515[11] = 8'b01000010;
    n515[10] = 8'b01000001;
    n515[9] = 8'b00111001;
    n515[8] = 8'b00111000;
    n515[7] = 8'b00110111;
    n515[6] = 8'b00110110;
    n515[5] = 8'b00110101;
    n515[4] = 8'b00110100;
    n515[3] = 8'b00110011;
    n515[2] = 8'b00110010;
    n515[1] = 8'b00110001;
    n515[0] = 8'b00110000;
    end
  assign n517 = n515[n344];
  assign n518 = n515[n313];
  /* RS232v2.vhd:286:39  */
  /* RS232v2.vhd:269:39  */
endmodule

module sid (
    input  RESET,
    input  clk_25,
    output Aout,
    input  RX,
    output TX
  );

  // Clock 40MHz
  wire OSC;
  wire locked_pll;

  pll pll_inst (
    .clkin(clk_25),
    .clkout0(OSC),
    .locked(locked_pll)
  );

  reg [2:0] div;
  reg clk1;
  reg clk2;
  reg clk4;
  reg [7:0] adr;
  reg [7:0] d_in;
  reg [7:0] d_out;
  reg en;
  reg rw;
  reg we;
  reg rst;
  wire n14;
  wire n15;
  wire n20;
  wire n21;
  wire n22;
  wire n23;
  wire n24;
  wire n25;
  wire n27;
  wire [2:0] n30;
  wire [2:0] n32;
  wire n33;
  wire n34;
  wire \rxtx.tx ;
  wire \rxtx.rw ;
  wire \rxtx.en ;
  wire [7:0] \rxtx.d_out ;
  wire [7:0] \rxtx.adr ;
  wire \audio.audio_out ;
  localparam n54 = 1'b1;
  wire [4:0] n55;
  reg [2:0] n58;
  wire n59;
  reg n60;
  wire n61;
  reg n62;
  wire n63;
  reg n64;
  wire [7:0] n1778;
  assign Aout = \audio.audio_out ; //(module output)
  assign TX = \rxtx.tx ; //(module output)
  /* SID.vhd:29:16  */
  always @*
    div = n58; // (isignal)
  initial
    div = 3'b000;
  /* SID.vhd:30:16  */
  always @*
    clk1 = n60; // (isignal)
  initial
    clk1 = 1'b0;
  /* SID.vhd:31:16  */
  always @*
    clk2 = n62; // (isignal)
  initial
    clk2 = 1'b0;
  /* SID.vhd:32:16  */
  always @*
    clk4 = n64; // (isignal)
  initial
    clk4 = 1'b0;
  /* SID.vhd:34:16  */
  always @*
    adr = \rxtx.adr ; // (isignal)
  initial
    adr = 8'b00000000;
  /* SID.vhd:35:16  */
  always @*
    d_in = n1778; // (isignal)
  initial
    d_in = 8'b00000000;
  /* SID.vhd:36:16  */
  always @*
    d_out = \rxtx.d_out ; // (isignal)
  initial
    d_out = 8'b00000000;
  /* SID.vhd:37:16  */
  always @*
    en = \rxtx.en ; // (isignal)
  initial
    en = 1'b0;
  /* SID.vhd:38:16  */
  always @*
    rw = \rxtx.rw ; // (isignal)
  initial
    rw = 1'b0;
  /* SID.vhd:40:16  */
  always @*
    we = n15; // (isignal)
  initial
    we = 1'b0;
  /* SID.vhd:42:16  */
  always @*
    rst = n14; // (isignal)
  initial
    rst = 1'b0;
  /* SID.vhd:50:28  */
  assign n14 = RESET;
  /* SID.vhd:51:19  */
  assign n15 = en & rw;
  /* SID.vhd:65:19  */
  assign n20 = div == 3'b000;
  /* SID.vhd:66:25  */
  assign n21 = ~clk4;
  /* SID.vhd:68:24  */
  assign n22 = ~clk4;
  /* SID.vhd:69:29  */
  assign n23 = ~clk2;
  /* SID.vhd:70:28  */
  assign n24 = ~clk2;
  /* SID.vhd:71:33  */
  assign n25 = ~clk1;
  /* SID.vhd:68:17  */
  assign n27 = n24 & n22;
  /* SID.vhd:75:28  */
  assign n30 = div + 3'b001;
  /* SID.vhd:65:13  */
  assign n32 = n20 ? 3'b100 : n30;
  /* SID.vhd:65:13  */
  assign n33 = n27 & n20;
  /* SID.vhd:65:13  */
  assign n34 = n22 & n20;
  /* SID.vhd:83:9  */
  rs232v2_Bbehavioral_40000000_0_115200 rxtx (
    .clk(OSC),
    .sysclk(clk1),
    .reset(rst),
    .rx(RX),
    .d_in(d_in),
    .tx(\rxtx.tx ),
    .rw(\rxtx.rw ),
    .en(\rxtx.en ),
    .d_out(\rxtx.d_out ),
    .adr(\rxtx.adr ));
  /* SID.vhd:100:5  */
  sid6581_Bbehavioral audio (
    .clk_1mhz(clk1),
    .clk_dac(clk4),
    .reset(rst),
    .cs(1'b1),
    .we(we),
    .addr(n55),
    .di(d_out),
    .\do (n1778),
    .audio_out(\audio.audio_out ));
  /* SID.vhd:107:63  */
  assign n55 = adr[4:0]; // extract
  /* SID.vhd:64:9  */
  always @(posedge OSC or posedge rst)
    if (rst)
      n58 <= 3'b000;
    else
      n58 <= n32;
  /* SID.vhd:64:9  */
  assign n59 = n33 ? n25 : clk1;
  /* SID.vhd:64:9  */
  always @(posedge OSC or posedge rst)
    if (rst)
      n60 <= 1'b0;
    else
      n60 <= n59;
  /* SID.vhd:64:9  */
  assign n61 = n34 ? n23 : clk2;
  /* SID.vhd:64:9  */
  always @(posedge OSC or posedge rst)
    if (rst)
      n62 <= 1'b0;
    else
      n62 <= n61;
  /* SID.vhd:64:9  */
  assign n63 = n20 ? n21 : clk4;
  /* SID.vhd:64:9  */
  always @(posedge OSC or posedge rst)
    if (rst)
      n64 <= 1'b0;
    else
      n64 <= n63;
endmodule

