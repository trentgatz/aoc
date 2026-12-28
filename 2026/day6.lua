-- DAY6
--

-- really, might be nice to store all adjList meta data within the table,
--  such as: size, corners, edges, ect.
--  but for just this problem, going to keep them out as seperate variables
--  something like:
--  Graph = {
--      adjList = {} -- the actual data
--      size = 0  -- total number of nodes
--      corners = {}   --
--      edges   = {}
--  }
--
--

puzzle_input = [[
1401-1480,1570,1007
534-1163
1633-1094
1203-1219,800,541
1217-1403,502,424
775-973
950-1514
2-786,1015
920-1355,886,180
119-361
999-686
1279-315
1656-393,1312,1543
721-664,84,228
1546-717
1434-698
543-440
1227-297,470,851
1263-951,709
1628-212,1674,621
1057-1383,1253
146-1454,1621,1174,207
276-613,1547,1356
1275-1023,1262
1391-275
765-159,277
1397-654,754,118
1389-184,494,1061
1213-841,1098
643-1584,1333,751
45-1479,705
497-1509
1111-1286,749,174
646-1554,312
427-1531,492,1440
925-479
1657-283,1363,1138
15-992,1608,1386
549-814,975
51-1403
152-451
628-1079,626,1562
1648-228
899-1450,750,447
723-388,706
264-1115,1315,679,1301
188-426,608,888,1594
482-927
774-503,194,1222,1133
557-675,1296
1554-535,1266
1466-834
1123-690
811-842,706,1441
1232-401,337,1620
1465-576,609,45,1574
799-1570,1007,1195
1003-380
1608-112,485
1346-1467,95,253,251
939-777,1664,864
1010-1300,1657
948-1469,788
1220-1605,1454
258-364,397,549
151-528,1518
128-588,672,324
888-321
661-503,1103
1161-724,37,397,1522
706-1344
1248-591
657-1649
344-1379,1535,139,1573
204-922,608,1466
729-1598,1271
453-1556,115
985-1485,51
608-504,334
547-1069
450-1613,542
1180-587,824,17,1288
345-550,1654
848-820,942
676-868,1291,837
1043-471,926
558-1144
419-999,224
519-418,270,8
606-1203,546
1136-1596,66,806
1497-432,1100
751-218,1489
1630-560,1364
1162-558,893
1253-1338
1037-135,1193
733-765,689
1178-907,1085
275-133
441-998,824,276
731-370
241-455,854,769
394-1472,1235,431
1108-645,1326
671-606,1219
1323-1366,35,266
964-607
254-167,1167
777-262,349
629-1112,843,168
141-633
1021-669
1286-988,184
1671-1369
763-780,373
1534-1674,990,1193
907-1139,954
1531-339,796,9
810-1422
1067-819
342-1287
1536-41,884
1411-625
211-1542,1267
12-1412,752
1605-90
1410-1399,930,1252
185-328,640
440-83
1040-1516,1252,1361
57-814,513,1108
379-498,336
568-1600,725
1080-1087,1003,309
590-357,1583
1612-1457,753
747-1581,1168
987-1446,85,805
1456-1477,1550,985
1050-482
820-359,1024,1248
280-197,968
1394-1460,803,1537
1135-1176
626-335,1500
876-1208,166,1234
1065-182,1426,225,1640
672-473
567-267,670,845
65-260
1516-154
246-31,116
82-1225,51,1025
513-645
223-1231
76-1612,1679,1314,1599
1189-1267
725-405,902
285-1313,629,398,322
803-772,1107,532
30-1361,967
650-533,257,1050,1410
1500-440,1079
114-124,1652,1147,274
24-678,1125,406
1480-1642
1306-152,1393,105,1106
28-362,1106,1280
658-1666,805
1492-1005,646,1541
1408-4,52
11-1226
717-844
1283-195,255,36
1381-289,755,1611
1366-682,766,641
1504-1256,1054,973
1007-352
433-679,1436
484-538
825-694,1251
1658-2026
912-1201,1486,1671,256
1164-872
449-1036,1107
1412-838,908,162
269-1429
625-1530,187,374
798-935
1469-131,730
1496-1372,1129
266-287,641
754-122,50
870-867,372,71
1482-797
456-618,119
1196-1072,801,62
1218-688,245
1276-1165,227
1566-796,9
1499-1011,905,100
1571-1247,1278,1424
890-1400,261
1425-732
1015-192
895-1292,826
1659-949,1647
806-103,1120
400-1019,593,33
326-1391,853
531-84,580
1528-1142,1316
767-1549,1404
681-278
1055-1311
682-1156
1624-698
1210-34,896
1034-993,790
707-1092,353,163
953-1319,1468
1406-1551,786,480
1601-251,95,329
1099-1640,182
1298-943,744,1122,860
1168-123
334-1466
107-697
978-1564,632
1433-109,1295
410-931,252,1582
1061-749
570-584,1621,207,1045
785-183,231,1377
605-1364,1067
1303-137,127
136-1338,481
813-789
208-714
1616-778,706
165-1080,265
142-972,1151
1018-879,396,321
1590-635
1149-1063
823-1592,729,1202
836-1220,211,1672,90
78-566,531,1374,1439
1140-948
1561-1210,485
644-434,453,1593
894-1428,1159,715
88-926,719
981-436,1113
110-953,136
1259-372,1591,71
600-255,553,36
696-866,811,410,1344
980-1152,325,382
231-1250,762
102-334,1042,1230
150-619
1540-1549,1379
171-305,116
1641-1487,508,978,1510
126-1365,417
986-1616,1670,792,1344
955-1207
1506-843,1112,272
1478-631,22
1282-35,266,108
475-438,571,1496
429-1162
1294-1480,1453
372-1597
779-773,1088,140
1322-1574,1086,798
100-1646,229,740
801-1629,1650
1165-859,576
1495-470
8-69,92
815-225,430,1367
471-1083
1481-323,1028,547,1008
826-838
84-113
117-601,971
284-1229,45
1017-1175,1526
947-810,1035
1216-175
1120-338,67,469
106-227,1179,70
1247-822,326
1363-512,1300,1476
1233-1615,342
190-769,528,129
518-1478
46-18,158
791-744,943,682
60-1348,749
773-1134
1547-74,743
649-999
553-877
1307-44,1532,237
1652-969,544,842
782-1432,41,1655
1035-602,1090,622
599-1660,305,955
200-1391
853-507,153
1163-1463,1082
1439-488,1329
1617-864,206,21,164
778-69,58
831-72,443
728-550
365-793,118
267-195,255
651-1663,1335
1437-1330,609,1229
115-760,555
1258-720,404
144-1417,1172
1598-1592,914
1088-1651
81-566,1135,5,595
1580-1636,1648
143-42,1339,1250
1468-1121,1385,425
1222-1264,1146,150
1638-222,918,1621,1174
583-1464,147,319
357-1365
1254-362,663
924-1095,1622,502
709-929,377
149-952
922-504,1321
915-772
718-1169,1207,927
885-1020,581,461
1402-44
23-315,128
1226-477,205
1427-886
265-813
1529-1122,703
1110-950,1353
356-1134,299
1005-446,557
1311-1031,1258
678-1015
1105-577
506-802,1197
4-846
1618-1026,1620,1524
1629-378,62
614-419,1002,483
816-348,856,1173,318
1228-709
245-589,620,226
477-256,1249
652-662,77,1245
1240-179,1464
616-741,598,282
166-1020,1130
452-1576,1127,1077
582-553,571,1149
1295-521
1236-1,19
1403-1482
1013-662
1054-1656
1238-1003
1404-319
977-1163,837,230
677-733,277,1062
1647-518,22
762-183,422,1057
1539-336,1243,292
1089-1125,1619
771-508,1510,365,1555
195-670
1660-244,1644,171
1265-1373,215,1479
180-1409,924
766-652,120
680-1181
945-684,283,891,1185
1146-708,619,194
1205-1124,996
1645-962
135-1545,1458
587-459
131-751,1333,710
198-3,950,249
121-1178,1573,1549
1563-94
1209-271,383,512
500-288,436,712
158-858,550
1145-226
1486-1150,656
743-1505,669
370-468,876,1016
1360-1229
1542-1033,90
1435-702
1396-790,346
1664-1588,337,349
1198-385,1516,1627
850-497,987,1624
634-1591,386
363-246,171,1585
1118-1655,975
835-819,1137,407
101-1083,1190
444-1513,780,1667
1620-21,164
1315-1521,510,1331
849-30,1501
712-1001,1557
332-1233,923
515-279,1123,151
548-350
1484-742,547,1008
715-704
210-1142,654
1304-354,812
63-1416,1623
43-409,976,1663
913-597,1635,306
349-138
962-1404,852
307-1236,462
1585-826,161
640-286,808,634
253-303
753-1599,1256
209-655,107
1655-57
465-407,1600,1137
385-1634,940
1600-405
376-656,963
139-1477,104
232-1667,1206,548
261-657
1613-141,1153,415
425-466
965-1605,1601,1056,68
1127-1488
1305-1036
824-1356
790-638
1354-236,775
1142-1394
1418-588,1436,259
29-724,1370
624-1032,208
120-682
667-1606,221,955
432-1268,1325
1047-899,369
1475-1128,483,495
290-172,1546,450
397-735
1349-49,1461
1023-821,1244
983-661,1633
1637-674
79-175,734,55,821
1579-964,99
1440-1678,796
621-665
784-291,1588
39-176,406,678
1150-902,568
858-1431
669-489,1376
315-515
1372-1543
960-1562,1420,911
1345-1511,480
403-495,281,1257
1148-998,701,454
1112-398
1548-1635,306,394
520-1239,970
697-930,1375,1603
1268-297,856
1436-510
1293-16,220
296-1144,80,719
1147-1606,1533
458-389
1187-149,1176
173-1537
693-335,1061,724
1242-399,1014,1200
1512-217,1623
317-900,485
993-177
55-1216,98
1093-1164,165
96-968,197,1517
800-989,1134,825
809-237,1139,784
1308-1291,868
212-1534,1545,1044
829-80,1455,526,591
615-458
1519-1,307
963-423,1449
85-1384
26-1054,1127,247,1256
399-674,395
1452-142,1419
971-938,653,882
1175-941
435-43,970
604-396,879,27
155-962,319
322-54,520
1102-961
958-828,381
1577-1326
1446-1117,658
1000-1022,960
225-391,1626
27-186,995
1101-1541
454-1525
610-350,232,579
1078-750
1241-1071,1223
1208-1130
1581-1068
490-443
1667-759
461-830,861
412-1244,1189,862,1275
839-1577,1411,374,1108
1564-1096
1143-388,243
1595-46,458
1532-40,242,639
1447-1078,219,86
1001-584,207
6-1519,216,202,1484
1627-1143
812-665
1623-779
1653-1512,1031,379,537
1201-1369,308
1071-341,505
1593-490,1556,1386
1449-123
1625-1245,1205,1293
854-1088
1395-249,817
586-178,499
97-932,728,8,418
240-794,910,907
1517-596,901,595
1666-1586,1304
602-390
1375-578,1314
366-478,737,777
257-1252,1516
476-387,744,860,516
464-1187,952
802-1521,1418,510
865-964
219-554,157
1159-1561,317,804
351-521,324,588
633-415,1025
1610-268
867-271,909
226-1128,483
1679-1375
1350-254,1387
1330-896,1360,1529
320-808,539,213
1476-1209,1318
408-458
869-196,1155,1563,982
1327-1014,1200,882
1059-594,1074
897-149,1582,587
887-874,1294,1425
430-1416,1290
19-1191,1407,1506
47-1177,1190
159-357
554-86
889-1529
1589-1507,1467
31-1287
1373-1661,871
1104-874,1425
891-523
884-236,849
1131-1658,375,707,1218
1458-548,980
1058-956
758-413,105,861
1573-1540
1444-1140,1665,715
339-181,1592
1347-311,1297
1004-748,984
909-684,891
619-657
1290-946,1055
711-882,1200
132-358,1270
635-1497,208
1083-1021
1188-1073,1334
1223-1321,928
857-408
1014-56
757-10,577
630-729,1435,594
821-1493
552-722,1165
392-731,402,1058,368
343-1212,1419,449,1305
698-1607
638-1096
1646-110
984-1257,561
1329-425
1442-209,1544
1422-1502
632-1528,1188
647-468,1395
1270-400
95-303
1680-602,813
486-195,787
49-1518,470
1413-995
1640-89
213-488
167-713,1411
1169-338
752-162,1669,1148
235-994,1077
1331-429
1639-767,349,414
1460-738,1036
1663-970,1313
483-1042
551-936
1471-1358,192,1572
900-277
949-1231
1662-267
1430-422,464,183
525-311,565
291-1333,384
448-1498,185,1563,982
1415-1044,1545
1237-890,1645,546,1378
248-1013,1408,479
229-1011,1327
997-1183,105
522-1274,1175
1544-469,403
859-227,1382,935
1423-1351,176,1263
834-269,1285,14
414-954,1549,138
1606-124
1151-1028
514-1018,173,50,1397
494-29,693
769-781,1123
164-939,337
529-1455,1365
123-1581
364-13
1470-551,193
1420-301,680
1340-1295,942,472
1185-1274,880,367
215-153,53
786-1345
903-126,1618
916-671,741
623-1596,1032
527-1594
1076-265,1093
637-383,213
918-681
438-501,327
134-1487,1662
1525-252,544
808-328
838-1448
1353-1538,484
1212-1452,457
1098-691,508,365
789-1402,1483
295-80,719,47
989-223,356,694
1278-1358,1572
1097-538,435
856-1227
881-49,1461
330-636,1675
840-289
663-1324,1347,1064
273-1559,1006
338-1302,103
177-1157
247-250,38,793
1622-745,1217
1335-1104
333-561,1260,623
426-235,527
1352-1443,621
287-108
759-764
293-1135,1253,5
1491-1295,559
768-273,545,889
346-1073
692-1610,1058
691-1063,250
1377-1250,1339
1464-741
1572-1154
91-1099,89
1523-72,295
304-144,1238,141
817-551
1559-1102,545,360
846-1548
1355-1427
1382-576,798
1029-61,984,759,763
595-111,580
56-229,740
1351-39,316
562-196,125,1406,798
536-170,395
1398-1433,1240
1046-1511,1591,892
748-495,1257
746-203,166
1455-463
387-156,445
302-70,992,603
347-1228,523,726,377
1255-840,883
727-1317,327,364
336-537
378-1105
1565-905,601,143
1155-227,935
207-1557
932-668
44-40
926-586
383-1318
906-1194,578,209,419
1012-822,200
72-47,1062
700-91,189,1578
1063-1213
994-754,452,38
1074-575
618-736,36
33-837,1296
597-390,310
148-910,1402,1076,813
73-1528,210,1510
1251-1378,957
641-791
18-187,1530
1371-1624,685,497
1125-1015,1471
1568-1077,649
1642-887,1191
10-275
74-908,441
1643-1491,259
466-1253
1239-1183,830
294-658,692,1586
1334-346
358-726,377,1552
648-253,1467
929-593,316,1019
7-356,498,223
832-411,610,2026,467
1173-1204
538-569,1110
532-915,1142,1316
316-1263
742-1570,1519
1489-1009,1469
620-1128,1004
716-954,1139,784
83-1459,1181,1079
1141-560
147-741,155
396-173
406-371
972-1212,1028,323
52-220,846,1013
930-1314
1339-1126,823
216-1241,307,505
1426-815,1075
1602-812,368
434-992
1438-1184,715,1140
607-313,1470
178-558,88
186-1413,928,1321
292-1357,379,7
1313-1166,520
805-497,268
1562-680
560-605
675-316,1019,371
1230-1466,1145,14
579-764,1667,2026
278-1244
699-429,617
954-121
182-1075
1079-680
94-1648,1498
819-201
533-930,482
431-1483,16
183-1074
1062-689
1358-1089,1012
244-826,363
1312-250,1063
409-340,1097,484
230-1101,534,33
1392-1435,858,668,550
1555-73,118,654
234-959,144,450,141
1287-332,611
69-59,932
571-214
1077-527
162-74
1190-831,471
764-375,61
704-1428,765,1184
990-861,413
1530-1167,167
488-991,1374
310-602,947
1224-454,252
795-1636,106,1451,302
593-132
1668-116,66,305,806
473-1436,588,64
1280-1254
395-1637
1316-1116,1188
1292-908,838
1249-486,11
1518-1495
1100-1152,1590,382
202-1008,1241,928
260-1291
340-1542
98-821
563-1419,904,449
501-13,1496,491
1103-1633
1154-125,1571,1086
1011-882,117
48-425,1439
996-75,1102
1085-240
1273-1260,281
255-877
251-1589
1560-42,136
719-1177
642-848
566-48
505-525,462
103-1246,305
1006-788,1140,1665
161-586,898,246
418-513,1654
389-492,857
539-71,637
1421-665,1445,1628,1602
1156-943
1379-1649
451-105,1037,413
1299-841,877,134
274-1362,969
792-464
541-825
1167-783
1122-1360,1558
1509-685,268
1250-1560
1551-192,1572
502-415,1025
384-401,1588
1289-726,1274,1175
863-1372,1129
1494-1560,1057,231
1243-1520,1357
508-1049
386-1345,982,185
524-1105
976-340,651,1033
71-286
321-50,426
138-1588,716
1301-127
589-1145
530-478,1240,583
598-300,1473
1119-781,1088,1473
1537-210
841-553,1149
1362-1053,1147,1050
545-1558,1156
335-517
919-257,154,274,1050
528-1123,1171
348-314,325
1116-1334,915
35-925
113-1170,328
1317-456,1000
390-1635
1039-1084
1505-1021,1292,574
377-593
163-1218,1429,589
573-1353,68,950
308-787,1249
300-282,1279
189-1352,1304,665
125-1322,1551
259-506,351
740-1186,1010
491-1129,1536
108-1650
783-615,18,1595
576-1604
1183-758,461
921-372,892,1423
1257-1273
1341-1611,1101,369,534
1262-732,1189
1086-705
639-1584
299-773,1623
1130-885,917
411-1106,350,152
1160-1164,985
656-1671
54-997,1239
609-1604,284
169-618,11,486,1283
1300-1319,1186
830-970
1235-1635,1109,1483
1678-857,492
1326-814
1490-249,817,936
674-1587,1014
1674-1445
3-1110
738-1342,396,1537
446-406,646,535
416-1443,881,1578,1173
968-613
272-1236,462
1675-1281,584
1569-1552,65,1526
1082-883
521-1643,109
1428-277,317
99-1610,1058
133-157,200,554
662-1625
64-756,433,1284
460-916,147,606
982-480
1524-1232,1583
1417-1238
1586-812,402
1042-1002,1145
1399-770,1314,1599
224-1679,578,649
886-1153
878-875,440
967-1040,1198,1501
1319-1385,1476
1172-959
217-946,63
16-1269
193-647,817
474-145
237-639
157-10
896-703
1356-968
898-178,31
1095-920,1153
37-1562
1459-878,725
1578-1461,1352
496-1402,1307
154-385,969
1582-1224
405-407,878
578-107
780-759
468-511
933-367,536,1637
1184-590,159
1599-775
331-540,694,708,1251
1124-1269,1293
1288-897,1224
1632-616,916,673
181-9,601,1126
908-743
129-89
187-158,345
1041-254,1389
1636-1309
720-537
542-959,1546
611-558,898
1069-1405,1030
1129-884
1557-1056
1388-657,1535,150
256-308,1150
1197-699,1503
864-366
1604-659,552
556-326,507,757,275
1186-953,1646
1214-1279,23
581-435,917,830
206-942,642
735-549,1522,1326
574-1043,895,1083
660-1434,1384,827,1607
613-1515
1072-516,1650,287
843-1324
1234-368,746,731
5-48,466
1195-1030,742,547
1206-444,1590,1152
1056-1220
1144-88,893
17-96,1356,901
951-921,1228
281-67,469
1424-153,1086
966-708,194,1647
1193-413,1545
664-1332,531
852-767,1540
462-311
1677-1162,611,1331,342
883-1463,474
1026-126,1583,357
1052-13,491
734-352,1294
946-1311,1416
1038-1527,1332,280
313-1579,193
420-1321,27,879
1441-723,940
679-510
1338-1494
1343-590,730,948,1438
34-552
1376-1547,760,613
1594-1553,334
1431-914,46,585
382-348
1245-818,120
1514-249
1614-624,1513,780
233-900,485,15
814-1118
437-190,1626,241
956-468,731
75-218,1124
168-322
1522-1577,29
1049-1487,1299,1213
931-792
1461-91
1002-999,1553
585-389,1595
222-681,862
1113-1001,500,1675
1527-1309,1580,228
1092-1280,1658,1297
1634-1441,1627
1121-466,110,1338
627-313,647,99,956
504-888,420
312-750,1266
353-1429
760-1515,489
659-896,34,1437
1344-931
914-937,1271
872-104,1085
14-1429,589
179-1340,1433
130-736,1420,1226
402-692,1602
1274-891
236-30,863
818-1102,1205,360
53-1373,524,853
1380-1386,490,233
535-1089,24
572-433,1325,1070
1060-34,1608,1561,722
974-155,1645,460
1553-102,686
1450-312,1492
509-1039,1216
1487-1564
952-931,1582
36-119
455-1416
544-124
516-445
1611-1047,1215
973-753,1027
1597-951,867,1114
329-712,1056
1584-291,809
350-1390
1649-890
880-933,522
354-1099,700
153-1247
1463-840,1215
1453-1425,1262
596-197,664
1609-474,1308,1082
1367-1290
67-1136,1260
793-691,122
1654-728,645
145-1255
944-211,732,1189
398-1166,874
127-1233,1115
1432-1052,1536,1118
262-1639,478,1404
1513-208,1590
407-875
1128-748
373-1032,333,1614
957-708,261,619
910-496,428
861-1020
196-480
580-566,596
975-364,1052
205-1181,1459,902
1271-858,1435
40-1269,431
439-383,539,870
1091-889,1665,703
489-453,20
935-196
673-1651,1119,671
375-2026
685-865
871-378,62,524
1031-217,720
905-117
688-375,620
70-1276
523-1289
445-1661,1196
176-855
499-1043,1585,895
355-785,594,1074
270-513,1655
309-1238,1485
1073-978
1665-768
1244-222
421-1265,1661,387,1199
1448-12,244
59-92,1616,723
1117-1666,354,182
1284-851,297,672
822-1391,1278
1166-651,1104
1596-1260
875-543,1336
487-113,1374,808,213
617-591
686-527,1568
1-1407,1570
1087-1160,1093
842-866
268-294
214-361,438,1462
1202-355,630,1377
1025-1403
360-1156,120
1511-2,634
1357-223,949
393-1372,1504
1277-936,648
1673-676,260,1270,1261
1096-134
314-1173,1443,1415
653-711
1393-997,28,1048
1215-289,534
1644-1448,221,955
220-662
122-118
689-1523,1081
1075-1446,85
991-637,1329
1302-1158,1442,469
923-1596,66,1615
1374-84
1364-543
1009-996,218
654-173
1462-582,600,119
498-1512,299
866-252,544
242-1269,1474,75
32-516,641,744,287
569-3,1208
1336-835,1067,1364
1158-442,1169,927
1024-1455,591,417
1028-1069
1191-1112
238-23,672
1051-925,77,766,1323
1181-130
1541-557,369
845-25,1662,1096
404-1328,1055
1261-1552,132,65
517-724,37,628
61-1004,688
1359-1007,509
1574-705,1382
1587-1010,56
1053-718,482
695-1041,1350,988
892-176,1259
851-238,1495
1109-390,1680,789
934-1039,1359,799
655-1544,1194
50-235
1508-1312,1149,571
417-529
1669-1606,221
443-1062
1670-778,575,1059
1246-1207,599,1169
713-1370,494,1041
1676-554,200,1619
804-1210,703
68-95,1538
428-1085,1164,1076
877-1662
1281-981,636
1457-1679,1576,649
124-701
286-1591,320
192-786
1328-1434
137-624,714,1301
337-384
1520-949
736-301,11
194-22
1414-98,1023,278
1171-129,1349,1518
1036-1342
1474-639,643,218
776-865,1579,1610,1509
1378-541,261
631-983,1133
457-1305,323,1413
687-525,1071,269,1285
415-1095
201-1137,747
781-690,854
42-905,481
112-70,992,722
1019-1296
807-1495,315,238,151
1550-1482,51,191
1114-909,1228,523
1567-928,1008,1413,323
62-1661
20-1021,101
243-92,592,519
1510-632
1503-617,1248
1400-852,1379,1645
702-594
1485-82,1087
837-1270
41-849
288-251,329
561-1273,763
21-903,642
1454-1672,1557
722-1276
1445-746
481-1646,1499
279-598,1279,690
1296-1101
1409-1094,1622,1103
1603-533,927
282-1464,1398
467-1658,1106,1280
111-1135,901
1032-1303
1543-1508,475
1619-1012,1554
263-1355,180,1094
325-1415,135
575-1430,792
1387-958,1167,615
1368-900,1380,443,677
603-434,555,1636
493-567,993,1157
1126-1592,1565
732-1335
1558-889,943
1179-1563,1155
174-1141,60
1672-1174,1267
1176-1383
58-932,1059,702
9-938
1318-1385,991
1152-548
1177-471,926
1576-1488,1568
1473-690,1632
745-503,1103,424
1107-1460
526-296,617
1090-265,1192,1680
352-1480
942-1491
868-1082,977
87-1045,584,330
761-1398,109,1214,300
901-587
1521-1197,429
1211-894,804,1444,1091
191-1477,1388
770-775,1361
1498-328
66-1575
271-684,439
1225-304,309,633
89-1349
683-522,170,1017
1204-470,856,881
873-1520,1659,518
1081-833,529
860-1360,156
1483-44
1607-850,85
361-1317,327
1348-1141,1630
937-239,585,492
1272-177,1369
447-1078,755
388-92,1634
1515-280
160-1396,638,1073,1564
1016-1208,511,3
794-1139,496,237
203-990,1020,1674
1266-1676
298-101,490,831,1556
1386-434
1199-156,284,1479
787-979
512-684,283
961-273,788,1009
511-198,1395
1651-773
1501-1627
710-1524,730,401
1472-846,220,16
1264-503
1182-484,340,1538
239-427,339,1598
1502-1417,1172
381-408,615
879-888
1132-115,1515,1038,1309
622-1192,810
86-750,1266
564-1621,918,1045
788-1489
979-1201,1157,1272
374-345,645
756-432,297,572
184-695,749
694-1231
38-1127,122
1153-290
995-1342,1305
666-335,60,1061
1324-311,272
1022-727,258
172-886,717,1320
1027-1354,393,863
1066-1643,506,1503
1405-1151,1084
359-417,903,642
893-526,699
1533-667,1053,1207
904-772,1107
104-1160,1456
1332-228,197
319-478
1221-1566,653
1333-401
998-1310,162
495-655
369-1450
463-1523,80,1081
25-1034,493,638
1575-116,332,31
1170-1498,721,1648
1538-1605
1252-770
917-1097,569
327-13
442-107,1442,1603
472-206,864
612-1277,253,1514,1490
833-159,1365,733
1320-1427,844
1337-93,543,1500,1630
911-397,1022,37
324-1214,109
1493-1275,734,1453
1133-22,661
855-1046,678,2
391-437,430,455
755-1047
701-1669,1525
1115-342,1331
221-12
1064-843,168,362
1370-1411,1577
371-1005,1351
341-922,1223
380-1417,622,1422
1384-1367,1426
77-1013,479
1138-1637,1587
705-1631
797-150,1264,191
1033-944,1335
1194-1475,614
1383-293
423-739,1068,1600
170-880
1068-1449,465
1342-604
1044-1443,621
1192-1003,165
1070-679,1301,714
827-1328,1367,1055
1361-1354
301-1000,456
1310-824,1288,454
559-1066,1248,848
670-787,1157
303-1514,573
250-1054
318-382,1497,1268
1488-1256,1612
565-353,1347,269
739-1486,568,376
546-974,541
306-4
1626-1640,129
422-1383,1187
199-139,872,1178,1573
1137-1581
1297-353,1254
847-1143,1501,41
1615-623,1303
862-1267,1174
938-1221,601
507-577,524
941-1526,1552,726
1407-1642,1401
1219-1651,1134
1325-635,714
424-1264,1482
90-1182
940-842,969
828-1350,988
668-728,702
737-472,179,530
1048-168,54,362
592-270,847,782
1556-20
1390-152,1037,1458
1030-1084,934
902-477
368-1445
1451-1179,1580,94
1385-1329
1535-1649,1477
1583-730
555-1309,644
93-626,666,1348
1229-156
175-352,1359
1285-204,341
874-1191
367-1138,283
140-854,63,455
1631-1479,215,1424
540-1659,966,1231
1507-288,436
459-1176,111,149
]]



local function str2AdjList(input)
    local adjList = {}
    
    local unique_nodes = {}

    -- process each partial adjacency list
    for row in string.gmatch(input, '[^\n]+') do
        local i = 1
        local node = nil
        local neighbors = {}

        -- extract all the numbers in the given partial list
        for match in string.gmatch(row,'(%d+)') do 
            -- we want to use match as an int, not str for easier indexing
            local match_int = tonumber(match) 
            -- first digit is start node
            if i == 1 then
                node = match_int
            else
                -- table.insert(neighbors, )
                neighbors[match_int] = true
            end
            i = i+1
        end
    
        -- bi-directionally connect nodes
        for this_neighbor, _ in pairs(neighbors) do
            -- initialize numbers in list
            if adjList[node] == nil then
                adjList[node] = {}
                table.insert(unique_nodes, node)
            end
            if adjList[this_neighbor] == nil then
                adjList[this_neighbor] = {}
                table.insert(unique_nodes, this_neighbor)
            end

            -- append numbers to list
            adjList[node][this_neighbor] = true
            adjList[this_neighbor][node] = true  
        end
    end

    print('unique nodes : ' .. #unique_nodes) --> this reports 1681
    table.sort(unique_nodes)
    -- for i, n in ipairs(unique_nodes) do print(n) end
    -- print('\n\n\n\n\n====================')
    return adjList
end

-- this might be better to do above during creation? not sure
-- that's a lot of table appending? but so is this?
local function sortNodes(adjList)
    local corners = {}
    local edges = {}
    local size = 0

    for node, _ in pairs(adjList) do -- node is just a number (node number)
        local i =0

        for k, _ in pairs(adjList[node]) do i = i+1 end -- table expected, got string
        if i == 2 then
            corners[node] = true
        elseif i == 3 then
            edges[node] = true
        elseif i == 4 then
            -- nothing
        else
            print('ERROR: impossible configuration detected. i=' .. i)
        end
        size = size + 1
    end

    return corners, edges, size
end

local function findMidpoint(adjList, corners, edges, num_nodes)
-- find midpoint of 1 dimensions
-- don't want to assume square. will need to go all the way from one corner to another
-- along the way, save off all the points which are connected to edges (this
--      will indicate a bad path toward the center

    local start = next(corners) -- just get any corner
    --
    -- continue until we find a second unique node
    local node = start --> start node as any neighbor of the first ocrner

    node = next(adjList[node])
    local nextNode = 1
    local neighbors = {}

    -- index of visited: node number
    --  - value of visited: order in which it was found
    local visited = {} -- make sure we keep moving in the correct direction
    --> pre-populate with start node
    table.insert(visited, start)

    while corners[node] == nil or node == start do
        -- step from current node to next edge node
        neighbors = adjList[node]

        -- figure out what type of node each neighbor is
        for n, _ in pairs(neighbors) do
            -- print('\t\tAssessing neighbor: ' .. n)
            if corners[n] then
                -- is a corner node
                nextNode = n
            elseif edges[n] and n ~=visited[#visited] then
                -- is an un-visited edge node
                nextNode = n
            end
        end

        -- for visited, I both want to know the order & be able to easily index
        -- just use #visited. think this is a bug
        table.insert(visited, node)
        visited[node] = width -- index of visited 
        node = nextNode
        -- print('\tCurrent Node: ' .. node)
    end
    -- add final node to list
    table.insert(visited, node)
    local width = #visited
    print('--> width is: ' .. width)

    for _, n in ipairs(visited) do 
        local str = ''
        if edges[n] then str = ' edge'
        elseif corners[n] then str = 'corner'
        else str = 'how?'
        end
        print('\t' .. n .. ' --> ' .. str) 
    end


    -- clean up, remove the edge attached to the center from the "bad nodes" list
    -- we now know this is the correct first step

    local mid_node = visited[(#visited-1)/2+1]
    print('\nMidpoint Summary:')
    print('============================')
    print('Grid Width: ' .. width)
    print('Node at middle of width: ' .. mid_node)

    -- perhaps add edge_adjacent_nodes later, but I don't think it really matters
    -- they're going to get removed so quick anyway, 2 passes

    local grid = {
        path = visited,
        mid = mid_node,
        w = width,
        h = num_nodes/width,
        center = nil,
        center_depth = (num_nodes/width+1)/2,
        report = function(self)
            print('\nGrid Report: ')
            print('===============')
            print('Width: ' .. self.w)
            print('Height: ' .. self.h)
            print('Center: ' .. tostring(self.center))
            print('Center depth: ' .. self.center_depth)
        end

    }
    return grid

end


local function findCenter(start, adjList, corners, edges, center_depth)
    local bad_nodes = {} -- nodes not to consider
    local path = {} 
    table.insert(path, start)

    -- Initialize queue with start node's neighbors
    local queue = {}
    for node, _ in pairs(adjList[start]) do
        -- may as well elimnate the initilal edges
        if edges[n] == nil then
            table.insert(queue, node)
        end
    end

    -- handle case of a 1x1
    -- midpoint finding function probably doesn't work for this yet
    if #queue == 0 then print('1x1 grid') return start end

    -- handle case of a 3x3
    if #adjList == 9 then print('3x3 grid') return table.remove(queue) end


    print('\nBEGINNING SEARCH')
    print('Starting Node: ' .. start)
    print('Starting Queue: ')
    print('Target Depth: ' .. center_depth)
    print('===========================')

    local debug = false
    while #queue > 0 do
        local node = table.remove(queue, 1) -- first in, first out
        if debug then
            print('Current Path Length: ' .. #path)
            print('Evaluating Node: ' .. node)
            print('\tQueue Size: ' .. #queue)
            print('\tPrevious Path Node: ' .. path[#path])
        end
        --print('this node is: ' .. node)
        local neighbors = adjList[node]
        
        -- 1. is the current node an edge, corner, or bad_node?
        --      --> add all neighbors to the exclusion list
        --      --> EXCEPT the most recent node added to the path, known good
        if corners[node] or edges[node] or bad_nodes[node] then
            if debug then
                print('\t\tCurrent node is corner, edge, or bad node')
            end
            for n, _ in pairs(neighbors) do 
                if n ~= path[#path] then
                    bad_nodes[n] = true
                end
            end
        -- 2. in this case, node is known good.
        ---     --> add all neighbors to the queue (EXCEPT last item on the path)
            --- --> add this node to the path
        else
            if debug then
                print('\t\tCurrent node is being added to path')
            end
            for n, _ in pairs(neighbors) do
                if n~=path[#path] then
                    if debug then
                        print('\t\t\tAppending queue with: ' .. n)
                    end 
                    table.insert(queue, n)
                end
            end
            table.insert(path, node)
        end
        --io.read() --> pause for debugging

        if #path == center_depth then
            print('path length == center_depth')
            break
        end
    end

    print('Path Length: ' .. #path)
    print('The Path is: ' )
    for i, v in ipairs(path) do print('\t' .. v) end
    
    return path[#path], path
end
--
-- puzzle_input = [[
-- 7-8
-- 6-9,8
-- 1-4,6
-- 5-7,6,2
-- 9-2,4
-- 3-1
-- 8-3
-- ]]
--

adjList = str2AdjList(puzzle_input)
print('adjList size: ' .. #adjList)
corners, edges, size = sortNodes(adjList)


count = 0
for a, _ in pairs(adjList) do count = count + 1 end
print('Total nodes: ' .. count) -- this reports 1681, #adjList reports 1680....
                                -- using number of edges / corners says 1591 = 37 * 43... why would # be differnet?
num_nodes= count


print('-----')
grid = findMidpoint(adjList, corners, edges, num_nodes)
grid:report()

-- > looks like midnode should be 1566
-- ans: 246
print('PART 1: ' .. tostring(findCenter(grid.mid, adjList, corners, edges, grid.center_depth)))


---------------- part 2
--welp, think I need to build the full grid out now
-- puzzle provides the coordinates of 3 points, but I think that 2 are sufficent
-- the only way I see to do less than the full grid is to at least build it out until I see
-- 2026 and 2 of [1,2,3]. Think it makes the most sense to just build the full grid
-- possible poerations I see:
--  translation     (align first point to its coordinates with x, y offset)
--  rotation        (align second point by rotating the matrix about the first point) 
--      - must be 90, 180, or 270 deg
--
--
-- 1. convert adjacency list into table
-- 2 find offset for (1)
-- 3. rotate so (2) is correct
-- 4. verify (3) is correct
-- 5. give position of 2026


-- Repeat the findCenter with depth == width?, could potentially reconstruct the whole grid this way
-- vary start nodes, like with findMidpoint)

-- building the table
    -- uses similar logic from findMidpoint to traverse from any corner to another cornerW.
    -- --> treated as first column of data
    -- for each node in this path, uses findCenter logic to build the row until we hit the opposite end
    -- --> findCenter normally stops if it hits an edge, but last item in the row will certainly be an edge
    -- --> could stil use
--

-- use the midpoint finding path as column 1
--
--
--

function Node(num)
    return {
        in_nodes = {},
        out_nodes = {},
        x = nil,
        y = nil,
        num = num,
        add_edge = function(self, node)
            --> edges must only be one directional. do NOT add the edge if 
            --  the new node is already in the parent node's out_nodes list
            local doAdd = true
            for _, n in ipairs(self.in_nodes) do
                if n == node then doAdd = false end
            end
            if doAdd then
                --print('Adding edge: ' .. self.num .. ' --> ' .. node.num)
                table.insert(self.out_nodes, node)
                table.insert(node.in_nodes, self)


            else
                --print('cannot add')
            end


            return doAdd
        end,
        calc_coords = function(self)
            if #self.in_nodes ==2 then
                --print('\tThis node has 2 in-nodes')
                -- this will fail if nil, add check if necessary
                self.x = math.max(self.in_nodes[1].x, self.in_nodes[2].x)
                self.y = math.max(self.in_nodes[1].y, self.in_nodes[2].y)

            -- this handles the top and left edges of the matrix 
            elseif #self.in_nodes == 1 then
                --print('\tThis node has 1 in-node')
                if self.in_nodes[1].x == 1 then
                    self.x = 1
                    self.y = self.in_nodes[1].y+1
                elseif self.in_nodes[1].y == 1 then
                    self.x = self.in_nodes[1].x+1
                    self.y = 1
                else
                    print('impossibly defined edge')
                end
            else
                print('impossible number of in_nodes')
            end
        end,
        print = function(self)
            print('\tx: ' .. tostring(self.x))
            print('\ty: ' .. tostring(self.y))
            print('\tnum: ' .. tostring(self.num)) 
        end
    }
end


all_nodes= {}
local function get_node(num)
    if all_nodes[num] == nil then
        local n = Node(num)
        all_nodes[num] = n
        return n
    else
        return all_nodes[num]
    end
end


-- test cases to make sure adding edges is working... it is
-- a = Node(5)
-- b = Node(7)
-- c = Node(9)
-- a:add_edge(b)
-- c:add_edge(b)

-- seems to work exactly like I would anticipate
-- for _, n in ipairs(b.in_nodes) do print(n.num) end
-- print(#b.in_nodes)

local function part2(adjList, corners, edges, N)
    -- N ==> width of square
    -- start at any corner, assume this is (1,1)
    local start = next(corners)
    local startNode = get_node(start)
    startNode.out = adjList[start]
    startNode.x = 1
    startNode.y = 1

    -- we know we have a square matrix, MxM. Store as an array
    -- indicies 1->N == row 1, N+1->2N == row 2, ect.
    -- M[(x-1)*N+y] --> method of indexing

    -- initialize matrix with starting corner at (1,1)
    -- #TODO: give m a function to get, set indicies?
    local M = {
        get_num = function(self,x,y)
            return self[(x-1)*N+y]
        end,
        set_num = function(self,x,y, value)
            self[(x-1)*N+y] = value
        end
    }
    local _used_indicies = {}
    local seen = {}
    
    print('********')
    print("Starting with node: " .. startNode.num)
    seen[startNode.num] = true
    M[1] = startNode.num
    _used_indicies[1]=true

    -- Initialize Queue with neighbors of starting node
    local queue = {}
    for num, _ in pairs(adjList[startNode.num]) do 
        local this_node = get_node(num)
        startNode:add_edge(this_node)
        table.insert(queue, this_node)
        seen[this_node.num] = true
    end

    print("queue size: " .. #queue)
    --print(adjList[startNode.num])
    local first2 = 0
    local iters = 0
    while #queue > 0 do
        local node = table.remove(queue,1) -- first in, first out
        -- print("Processing: " .. node.num)
        -- print("\tIn-nodes: ")
        -- for _, x in ipairs(node.in_nodes) do print('\t' .. x.num) end
        seen[node.num] = true --> this might be redundant? not sure
        local _preset = false

        -- handle first edges. arbitrarily select one to by X and one to be Y
        if first2 < 2 then
            if M[2] == nil then
                M[2] = node.num
                _used_indicies[2] = true
                --print('adding M[2] ' .. tostring(node.num))
                node.x = 2
                node.y = 1
            else
                M[(2-1)*N+1] = node.num
                _used_indicies[(2-1)*N+1]=true
                --print('adding other M[..]')
                node.y = 2
                node.x = 1
            end
            first2 = first2+1
            _preset = true

        else
            node:calc_coords()
        end


        -- update queue with next to be assessed values
        for num, _ in pairs(adjList[node.num]) do
            local this_node = get_node(num)
            local wasAdded = node:add_edge(this_node)
            if wasAdded and (seen[num] == nil) then
                --print('able to add: ' .. num)
                --print('\tAdding to queue: ' .. num)
                table.insert(queue, this_node)
                seen[this_node.num] = true --> was added check is probably pointless. seen should be all that matters
            end
        end
        -- set this value in M
        -- to change Y is to change the row
        -- M[(y-1)*N + x)
        --
        --node:print()
        -- maximum possible x or y should only be 41
        -- print('Position: (' .. node.x .. ', ' .. node.y .. ')')
        -- print('Value: ' .. node.num)
        -- print('Index: ' .. (node.y-1)*N + node.x)
        --
        -- print("\n")
        --
        --
        if _preset then
            -- nothing
        else
            local idx = (node.x-1)*N + node.y
            if _used_indicies[idx] then
                print('Node: ' .. node.num .. ' is attempting to reuse idx: ' .. idx)
                print('Node: ' .. M[idx] .. ' currently lives here')
                os.exit()
            end
            _used_indicies[idx]  = true
            M[(node.x-1)*N + node.y] = node.num
        end

        -- iters = iters+1
        -- if iters > 5 then os.exit() end
    end
    return M
end


          
print('PART 2\n')
M = part2(adjList, corners, edges, grid.w)


--issues without output M
-- --> starting node is missing?
-- --> "5" is just above everything else?


--pretty print out of the whole grid
print('Length of M: ' .. #M)
--print("N is " .. grid.w) --> 41
print('**********************************************')
io.write('ROW: ')
for i, num in ipairs(M) do
    -- also don't do this on the first print out
    if ((i-1)%grid.w == 0) and (i ~=1) then 
        io.write("\nROW: ")
        io.write(string.format('%-5d', num))
    else
        io.write(string.format('%-5d', num) .. ',')
    end
end
io.write("\n")
print('**********************************************')
N = (grid.w+1)/2
W = grid.w
print('CENTER NODE (PT1): ' .. M:get_num(N,N)) --> 246.. correct
-----------------------------
--- PART 2
-----------------------------
--- if sign of x delta is correct & y delta is wrong ( magnitudes correct),
--- 90 degree clockwise rotation
---     --> dx ==> dy
---     --> dy ==> -dx
--- 
--> additional puzzle information
light_coords= {}
light_coords[1] = {x=47, y=30}
light_coords[2] = {x=29, y=59}
light_coords[3] = {x=56, y=35}

id_list = {1,2,3,2026}


-- translation for first light
light1 = get_node(1)
x_offset = light_coords[1].x - light1.x
y_offset = light_coords[1].y - light1.y
print('x offset: ' .. x_offset)
print('y offset: ' .. y_offset)

-- rotation for second light
light2 = get_node(2)
dx= light_coords[2].x - light1.x
dy= light_coords[2].y - light1.y
print('dx: ' .. dx)
print('dy: ' .. dy)

actual = {}
actual.dx = light2.x - light1.x
actual.dy = light2.y - light1.y

req = {}
req.dx = light_coords[2].x - light_coords[1].x
req.dy = light_coords[2].y - light_coords[1].y

-- BOTH of these are true
print('TEST: ' .. tostring(actual.dx == req.dy))
print('TEST: ' .. tostring(actual.dy == req.dx))

print('light 1 to light 2 deltas:')
print('\tRequired:')
print('\t\tdx: ' .. req.dx)
print('\t\tdy: ' .. req.dy)
print('\tActual:')
print('\t\tdx: ' .. actual.dx)
print('\t\tdy: ' .. actual.dy)


local function flip()
    -- copy of table to perform the flip in
    -- we already know this table is WxW
    --local temp = { unpack(M) }

    for _, id in ipairs(id_list) do 
        local node = get_node(id)
        -- print('\tflipping: ' .. id)
        node.x = (W-(node.x-1))
    end
    -- for weird cheat method, also need to update actuals
    -- not exactly sure why I needed to negate these, but it seemed to work
    actual.dx = -(light2.x - light1.x)
    actual.dy = -(light2.y - light1.y)



    -- this would flip the whole table, but I'm trying to cheat and only use a few nodes
    --
    -- local temp = {}
    -- for k, v in pairs(M) do
    --     temp[k] = v
    -- end
    --
    -- for x = 1, (W-1)/2 do 
    --     for y = 1,W do
    --         M:set_num( (W-(x-1)), y, temp:get_num(x,y))
    --     end
    -- end

end

local function rotate()
    -- PERFORM ROTATION (only on required nodes)
    -- ===================================================
    -- 90 degree clockwise rotation
    if (actual.dx == req.dy) and (actual.dy == -req.dx) then
        print('90 deg clockwise')
        for _, id in ipairs(id_list) do 
            local node = get_node(id)
            local temp = node.y
            node.y = (W-node.x)
            node.x = temp
        end
    -- 90 degree coutner clockwise rotation
    elseif (actual.dx == -req.dy) and (actual.dy == req.dx) then
        print('90 deg counter clockwise')
        for _, id in ipairs(id_list) do 
            local node = get_node(id)
            local temp = node.y
            node.y = node.x
            node.x = W-temp
        end

    -- 180 degree rotation
    elseif (actual.dx == -req.dx) and (actual.dy == -req.dy) then
        print("180")
        for _, id in ipairs(id_list) do 
            local node = get_node(id)
            node.x = W-node.x
            node.y = W-node.y
        end

    elseif (actual.dx == req.dy) and (actual.dy == req.dx) then
        -- requires a flip, then recall this function
        -- should be able to flip in either direction, then try again
        print('flip required. flipping and trying again')
        -- perform an arbitrary roation, flip, then try again
        -- for _, id in ipairs(id_list) do 
        --     local node = get_node(id)
        --     local temp = node.y
        --     node.y = node.x
        --     node.x = W-temp
        -- end
        flip()
        rotate()
    else
        print('already oriented')
    end
    -- ===================================================
end

rotate()

--> temp to validate rotation was correct
for id = 2,3 do 
    print(id .. ' --> ' .. id-1)
    local node = get_node(id)
    local refNode = get_node(id-1)
    print('dx: ' .. node.x-refNode.x)
    print('dy: ' .. node.y-refNode.y)

    local req = light_coords[id]
    local reqRef = light_coords[id-1]

    print('req dx: ' .. req.x - reqRef.x)
    print('req dy: ' .. req.y - reqRef.y)
    print("============")
end


-- PERFORM TRNALSATION
light1 = get_node(1)
print('light 1 current position:')
print('x: ' .. light1.x .. ' y: ' .. light1.y)
x_offset = light_coords[1].x - light1.x
y_offset = light_coords[1].y - light1.y
print('x offset: ' .. x_offset)
print('y offset: ' .. y_offset)


-- Display Results
for _, id in ipairs(id_list) do 
    local node = get_node(id)
    node.x = node.x+x_offset
    node.y = node.y+y_offset
end





--print('Verify Lights are in correct positions')
print("%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%")
id_list = {1,2,3,2026}
for _, id in ipairs(id_list) do
    n = get_node(id)
    print('ID: ' .. n.num)
    print('\tx: ' .. n.x)
    print('\ty: ' .. n.y)
end
-- correct final answer 46,38



