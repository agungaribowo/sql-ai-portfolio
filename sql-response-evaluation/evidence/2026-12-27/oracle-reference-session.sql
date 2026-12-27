-- Reproducibility template for a fresh dedicated local Oracle lab only.
-- Replace placeholder in memory; never commit a password.
set echo off verify off feedback on pagesize 100 linesize 160
whenever sqlerror exit sql.sqlcode rollback
alter session set container=ORCLPDB;
create user PORTFOLIO_EVAL identified by "<generated-password>" default tablespace USERS quota 32M on USERS;
grant create session,create table to PORTFOLIO_EVAL;
connect PORTFOLIO_EVAL/"<generated-password>"@localhost:1521/ORCLPDB
whenever sqlerror exit sql.sqlcode rollback
whenever sqlerror exit sql.sqlcode rollback
CREATE TABLE eval_customers (customer_id NUMBER PRIMARY KEY, region_id NUMBER NOT NULL);
CREATE TABLE eval_orders (order_id NUMBER PRIMARY KEY, customer_id NUMBER NOT NULL REFERENCES eval_customers(customer_id), month_no NUMBER NOT NULL, status VARCHAR2(10) NOT NULL, amount_cents NUMBER NOT NULL);
CREATE TABLE eval_payments (payment_id NUMBER PRIMARY KEY, order_id NUMBER NOT NULL REFERENCES eval_orders(order_id), amount_cents NUMBER NOT NULL, status VARCHAR2(10) NOT NULL);
INSERT INTO eval_customers VALUES (1,1);
INSERT INTO eval_customers VALUES (2,2);
INSERT INTO eval_customers VALUES (3,3);
INSERT INTO eval_customers VALUES (4,4);
INSERT INTO eval_customers VALUES (5,5);
INSERT INTO eval_customers VALUES (6,6);
INSERT INTO eval_customers VALUES (7,7);
INSERT INTO eval_customers VALUES (8,8);
INSERT INTO eval_customers VALUES (9,9);
INSERT INTO eval_customers VALUES (10,10);
INSERT INTO eval_customers VALUES (11,1);
INSERT INTO eval_customers VALUES (12,2);
INSERT INTO eval_customers VALUES (13,3);
INSERT INTO eval_customers VALUES (14,4);
INSERT INTO eval_customers VALUES (15,5);
INSERT INTO eval_customers VALUES (16,6);
INSERT INTO eval_customers VALUES (17,7);
INSERT INTO eval_customers VALUES (18,8);
INSERT INTO eval_customers VALUES (19,9);
INSERT INTO eval_customers VALUES (20,10);
INSERT INTO eval_customers VALUES (21,1);
INSERT INTO eval_customers VALUES (22,2);
INSERT INTO eval_customers VALUES (23,3);
INSERT INTO eval_customers VALUES (24,4);
INSERT INTO eval_customers VALUES (25,5);
INSERT INTO eval_customers VALUES (26,6);
INSERT INTO eval_customers VALUES (27,7);
INSERT INTO eval_customers VALUES (28,8);
INSERT INTO eval_customers VALUES (29,9);
INSERT INTO eval_customers VALUES (30,10);
INSERT INTO eval_customers VALUES (31,1);
INSERT INTO eval_customers VALUES (32,2);
INSERT INTO eval_customers VALUES (33,3);
INSERT INTO eval_customers VALUES (34,4);
INSERT INTO eval_customers VALUES (35,5);
INSERT INTO eval_customers VALUES (36,6);
INSERT INTO eval_customers VALUES (37,7);
INSERT INTO eval_customers VALUES (38,8);
INSERT INTO eval_customers VALUES (39,9);
INSERT INTO eval_customers VALUES (40,10);
INSERT INTO eval_orders VALUES (1,8,12,'PENDING',237);
INSERT INTO eval_orders VALUES (2,15,11,'CANCELLED',374);
INSERT INTO eval_orders VALUES (3,22,10,'COMPLETE',511);
INSERT INTO eval_orders VALUES (4,29,9,'PENDING',648);
INSERT INTO eval_orders VALUES (5,36,8,'CANCELLED',785);
INSERT INTO eval_orders VALUES (6,7,7,'COMPLETE',922);
INSERT INTO eval_orders VALUES (7,14,6,'PENDING',1059);
INSERT INTO eval_orders VALUES (8,21,5,'CANCELLED',1196);
INSERT INTO eval_orders VALUES (9,28,4,'COMPLETE',1333);
INSERT INTO eval_orders VALUES (10,35,3,'PENDING',1470);
INSERT INTO eval_orders VALUES (11,6,2,'CANCELLED',1607);
INSERT INTO eval_orders VALUES (12,13,1,'COMPLETE',1744);
INSERT INTO eval_orders VALUES (13,20,12,'PENDING',1881);
INSERT INTO eval_orders VALUES (14,27,11,'CANCELLED',2018);
INSERT INTO eval_orders VALUES (15,34,10,'COMPLETE',2155);
INSERT INTO eval_orders VALUES (16,5,9,'PENDING',2292);
INSERT INTO eval_orders VALUES (17,12,8,'CANCELLED',2429);
INSERT INTO eval_orders VALUES (18,19,7,'COMPLETE',2566);
INSERT INTO eval_orders VALUES (19,26,6,'PENDING',2703);
INSERT INTO eval_orders VALUES (20,33,5,'CANCELLED',2840);
INSERT INTO eval_orders VALUES (21,4,4,'COMPLETE',2977);
INSERT INTO eval_orders VALUES (22,11,3,'PENDING',3114);
INSERT INTO eval_orders VALUES (23,18,2,'CANCELLED',3251);
INSERT INTO eval_orders VALUES (24,25,1,'COMPLETE',3388);
INSERT INTO eval_orders VALUES (25,32,12,'PENDING',3525);
INSERT INTO eval_orders VALUES (26,3,11,'CANCELLED',3662);
INSERT INTO eval_orders VALUES (27,10,10,'COMPLETE',3799);
INSERT INTO eval_orders VALUES (28,17,9,'PENDING',3936);
INSERT INTO eval_orders VALUES (29,24,8,'CANCELLED',4073);
INSERT INTO eval_orders VALUES (30,31,7,'COMPLETE',4210);
INSERT INTO eval_orders VALUES (31,2,6,'PENDING',4347);
INSERT INTO eval_orders VALUES (32,9,5,'CANCELLED',4484);
INSERT INTO eval_orders VALUES (33,16,4,'COMPLETE',4621);
INSERT INTO eval_orders VALUES (34,23,3,'PENDING',4758);
INSERT INTO eval_orders VALUES (35,30,2,'CANCELLED',4895);
INSERT INTO eval_orders VALUES (36,1,1,'COMPLETE',5032);
INSERT INTO eval_orders VALUES (37,8,12,'PENDING',5169);
INSERT INTO eval_orders VALUES (38,15,11,'CANCELLED',5306);
INSERT INTO eval_orders VALUES (39,22,10,'COMPLETE',5443);
INSERT INTO eval_orders VALUES (40,29,9,'PENDING',5580);
INSERT INTO eval_orders VALUES (41,36,8,'CANCELLED',5717);
INSERT INTO eval_orders VALUES (42,7,7,'COMPLETE',5854);
INSERT INTO eval_orders VALUES (43,14,6,'PENDING',5991);
INSERT INTO eval_orders VALUES (44,21,5,'CANCELLED',6128);
INSERT INTO eval_orders VALUES (45,28,4,'COMPLETE',6265);
INSERT INTO eval_orders VALUES (46,35,3,'PENDING',6402);
INSERT INTO eval_orders VALUES (47,6,2,'CANCELLED',6539);
INSERT INTO eval_orders VALUES (48,13,1,'COMPLETE',6676);
INSERT INTO eval_orders VALUES (49,20,12,'PENDING',6813);
INSERT INTO eval_orders VALUES (50,27,11,'CANCELLED',6950);
INSERT INTO eval_orders VALUES (51,34,10,'COMPLETE',7087);
INSERT INTO eval_orders VALUES (52,5,9,'PENDING',7224);
INSERT INTO eval_orders VALUES (53,12,8,'CANCELLED',7361);
INSERT INTO eval_orders VALUES (54,19,7,'COMPLETE',7498);
INSERT INTO eval_orders VALUES (55,26,6,'PENDING',7635);
INSERT INTO eval_orders VALUES (56,33,5,'CANCELLED',7772);
INSERT INTO eval_orders VALUES (57,4,4,'COMPLETE',7909);
INSERT INTO eval_orders VALUES (58,11,3,'PENDING',8046);
INSERT INTO eval_orders VALUES (59,18,2,'CANCELLED',8183);
INSERT INTO eval_orders VALUES (60,25,1,'COMPLETE',8320);
INSERT INTO eval_orders VALUES (61,32,12,'PENDING',8457);
INSERT INTO eval_orders VALUES (62,3,11,'CANCELLED',8594);
INSERT INTO eval_orders VALUES (63,10,10,'COMPLETE',8731);
INSERT INTO eval_orders VALUES (64,17,9,'PENDING',8868);
INSERT INTO eval_orders VALUES (65,24,8,'CANCELLED',9005);
INSERT INTO eval_orders VALUES (66,31,7,'COMPLETE',9142);
INSERT INTO eval_orders VALUES (67,2,6,'PENDING',9279);
INSERT INTO eval_orders VALUES (68,9,5,'CANCELLED',9416);
INSERT INTO eval_orders VALUES (69,16,4,'COMPLETE',9553);
INSERT INTO eval_orders VALUES (70,23,3,'PENDING',9690);
INSERT INTO eval_orders VALUES (71,30,2,'CANCELLED',9827);
INSERT INTO eval_orders VALUES (72,1,1,'COMPLETE',9964);
INSERT INTO eval_orders VALUES (73,8,12,'PENDING',10101);
INSERT INTO eval_orders VALUES (74,15,11,'CANCELLED',10238);
INSERT INTO eval_orders VALUES (75,22,10,'COMPLETE',10375);
INSERT INTO eval_orders VALUES (76,29,9,'PENDING',10512);
INSERT INTO eval_orders VALUES (77,36,8,'CANCELLED',10649);
INSERT INTO eval_orders VALUES (78,7,7,'COMPLETE',10786);
INSERT INTO eval_orders VALUES (79,14,6,'PENDING',10923);
INSERT INTO eval_orders VALUES (80,21,5,'CANCELLED',11060);
INSERT INTO eval_orders VALUES (81,28,4,'COMPLETE',11197);
INSERT INTO eval_orders VALUES (82,35,3,'PENDING',11334);
INSERT INTO eval_orders VALUES (83,6,2,'CANCELLED',11471);
INSERT INTO eval_orders VALUES (84,13,1,'COMPLETE',11608);
INSERT INTO eval_orders VALUES (85,20,12,'PENDING',11745);
INSERT INTO eval_orders VALUES (86,27,11,'CANCELLED',11882);
INSERT INTO eval_orders VALUES (87,34,10,'COMPLETE',12019);
INSERT INTO eval_orders VALUES (88,5,9,'PENDING',156);
INSERT INTO eval_orders VALUES (89,12,8,'CANCELLED',293);
INSERT INTO eval_orders VALUES (90,19,7,'COMPLETE',430);
INSERT INTO eval_orders VALUES (91,26,6,'PENDING',567);
INSERT INTO eval_orders VALUES (92,33,5,'CANCELLED',704);
INSERT INTO eval_orders VALUES (93,4,4,'COMPLETE',841);
INSERT INTO eval_orders VALUES (94,11,3,'PENDING',978);
INSERT INTO eval_orders VALUES (95,18,2,'CANCELLED',1115);
INSERT INTO eval_orders VALUES (96,25,1,'COMPLETE',1252);
INSERT INTO eval_orders VALUES (97,32,12,'PENDING',1389);
INSERT INTO eval_orders VALUES (98,3,11,'CANCELLED',1526);
INSERT INTO eval_orders VALUES (99,10,10,'COMPLETE',1663);
INSERT INTO eval_orders VALUES (100,17,9,'PENDING',1800);
INSERT INTO eval_orders VALUES (101,24,8,'CANCELLED',1937);
INSERT INTO eval_orders VALUES (102,31,7,'COMPLETE',2074);
INSERT INTO eval_orders VALUES (103,2,6,'PENDING',2211);
INSERT INTO eval_orders VALUES (104,9,5,'CANCELLED',2348);
INSERT INTO eval_orders VALUES (105,16,4,'COMPLETE',2485);
INSERT INTO eval_orders VALUES (106,23,3,'PENDING',2622);
INSERT INTO eval_orders VALUES (107,30,2,'CANCELLED',2759);
INSERT INTO eval_orders VALUES (108,1,1,'COMPLETE',2896);
INSERT INTO eval_orders VALUES (109,8,12,'PENDING',3033);
INSERT INTO eval_orders VALUES (110,15,11,'CANCELLED',3170);
INSERT INTO eval_orders VALUES (111,22,10,'COMPLETE',3307);
INSERT INTO eval_orders VALUES (112,29,9,'PENDING',3444);
INSERT INTO eval_orders VALUES (113,36,8,'CANCELLED',3581);
INSERT INTO eval_orders VALUES (114,7,7,'COMPLETE',3718);
INSERT INTO eval_orders VALUES (115,14,6,'PENDING',3855);
INSERT INTO eval_orders VALUES (116,21,5,'CANCELLED',3992);
INSERT INTO eval_orders VALUES (117,28,4,'COMPLETE',4129);
INSERT INTO eval_orders VALUES (118,35,3,'PENDING',4266);
INSERT INTO eval_orders VALUES (119,6,2,'CANCELLED',4403);
INSERT INTO eval_orders VALUES (120,13,1,'COMPLETE',4540);
INSERT INTO eval_orders VALUES (121,20,12,'PENDING',4677);
INSERT INTO eval_orders VALUES (122,27,11,'CANCELLED',4814);
INSERT INTO eval_orders VALUES (123,34,10,'COMPLETE',4951);
INSERT INTO eval_orders VALUES (124,5,9,'PENDING',5088);
INSERT INTO eval_orders VALUES (125,12,8,'CANCELLED',5225);
INSERT INTO eval_orders VALUES (126,19,7,'COMPLETE',5362);
INSERT INTO eval_orders VALUES (127,26,6,'PENDING',5499);
INSERT INTO eval_orders VALUES (128,33,5,'CANCELLED',5636);
INSERT INTO eval_orders VALUES (129,4,4,'COMPLETE',5773);
INSERT INTO eval_orders VALUES (130,11,3,'PENDING',5910);
INSERT INTO eval_orders VALUES (131,18,2,'CANCELLED',6047);
INSERT INTO eval_orders VALUES (132,25,1,'COMPLETE',6184);
INSERT INTO eval_orders VALUES (133,32,12,'PENDING',6321);
INSERT INTO eval_orders VALUES (134,3,11,'CANCELLED',6458);
INSERT INTO eval_orders VALUES (135,10,10,'COMPLETE',6595);
INSERT INTO eval_orders VALUES (136,17,9,'PENDING',6732);
INSERT INTO eval_orders VALUES (137,24,8,'CANCELLED',6869);
INSERT INTO eval_orders VALUES (138,31,7,'COMPLETE',7006);
INSERT INTO eval_orders VALUES (139,2,6,'PENDING',7143);
INSERT INTO eval_orders VALUES (140,9,5,'CANCELLED',7280);
INSERT INTO eval_orders VALUES (141,16,4,'COMPLETE',7417);
INSERT INTO eval_orders VALUES (142,23,3,'PENDING',7554);
INSERT INTO eval_orders VALUES (143,30,2,'CANCELLED',7691);
INSERT INTO eval_orders VALUES (144,1,1,'COMPLETE',7828);
INSERT INTO eval_orders VALUES (145,8,12,'PENDING',7965);
INSERT INTO eval_orders VALUES (146,15,11,'CANCELLED',8102);
INSERT INTO eval_orders VALUES (147,22,10,'COMPLETE',8239);
INSERT INTO eval_orders VALUES (148,29,9,'PENDING',8376);
INSERT INTO eval_orders VALUES (149,36,8,'CANCELLED',8513);
INSERT INTO eval_orders VALUES (150,7,7,'COMPLETE',8650);
INSERT INTO eval_orders VALUES (151,14,6,'PENDING',8787);
INSERT INTO eval_orders VALUES (152,21,5,'CANCELLED',8924);
INSERT INTO eval_orders VALUES (153,28,4,'COMPLETE',9061);
INSERT INTO eval_orders VALUES (154,35,3,'PENDING',9198);
INSERT INTO eval_orders VALUES (155,6,2,'CANCELLED',9335);
INSERT INTO eval_orders VALUES (156,13,1,'COMPLETE',9472);
INSERT INTO eval_orders VALUES (157,20,12,'PENDING',9609);
INSERT INTO eval_orders VALUES (158,27,11,'CANCELLED',9746);
INSERT INTO eval_orders VALUES (159,34,10,'COMPLETE',9883);
INSERT INTO eval_orders VALUES (160,5,9,'PENDING',10020);
INSERT INTO eval_orders VALUES (161,12,8,'CANCELLED',10157);
INSERT INTO eval_orders VALUES (162,19,7,'COMPLETE',10294);
INSERT INTO eval_orders VALUES (163,26,6,'PENDING',10431);
INSERT INTO eval_orders VALUES (164,33,5,'CANCELLED',10568);
INSERT INTO eval_orders VALUES (165,4,4,'COMPLETE',10705);
INSERT INTO eval_orders VALUES (166,11,3,'PENDING',10842);
INSERT INTO eval_orders VALUES (167,18,2,'CANCELLED',10979);
INSERT INTO eval_orders VALUES (168,25,1,'COMPLETE',11116);
INSERT INTO eval_orders VALUES (169,32,12,'PENDING',11253);
INSERT INTO eval_orders VALUES (170,3,11,'CANCELLED',11390);
INSERT INTO eval_orders VALUES (171,10,10,'COMPLETE',11527);
INSERT INTO eval_orders VALUES (172,17,9,'PENDING',11664);
INSERT INTO eval_orders VALUES (173,24,8,'CANCELLED',11801);
INSERT INTO eval_orders VALUES (174,31,7,'COMPLETE',11938);
INSERT INTO eval_orders VALUES (175,2,6,'PENDING',12075);
INSERT INTO eval_orders VALUES (176,9,5,'CANCELLED',212);
INSERT INTO eval_orders VALUES (177,16,4,'COMPLETE',349);
INSERT INTO eval_orders VALUES (178,23,3,'PENDING',486);
INSERT INTO eval_orders VALUES (179,30,2,'CANCELLED',623);
INSERT INTO eval_orders VALUES (180,1,1,'COMPLETE',760);
INSERT INTO eval_payments VALUES (6,3,255,'PAID');
INSERT INTO eval_payments VALUES (12,6,461,'PAID');
INSERT INTO eval_payments VALUES (18,9,666,'PAID');
INSERT INTO eval_payments VALUES (24,12,872,'PAID');
INSERT INTO eval_payments VALUES (30,15,1077,'PAID');
INSERT INTO eval_payments VALUES (36,18,1283,'PAID');
INSERT INTO eval_payments VALUES (42,21,1488,'PAID');
INSERT INTO eval_payments VALUES (48,24,1694,'PAID');
INSERT INTO eval_payments VALUES (54,27,1899,'PAID');
INSERT INTO eval_payments VALUES (60,30,2105,'PAID');
INSERT INTO eval_payments VALUES (66,33,2310,'PAID');
INSERT INTO eval_payments VALUES (72,36,2516,'PAID');
INSERT INTO eval_payments VALUES (78,39,2721,'PAID');
INSERT INTO eval_payments VALUES (84,42,2927,'PAID');
INSERT INTO eval_payments VALUES (90,45,3132,'PAID');
INSERT INTO eval_payments VALUES (96,48,3338,'PAID');
INSERT INTO eval_payments VALUES (102,51,3543,'PAID');
INSERT INTO eval_payments VALUES (108,54,3749,'PAID');
INSERT INTO eval_payments VALUES (114,57,3954,'PAID');
INSERT INTO eval_payments VALUES (120,60,4160,'PAID');
INSERT INTO eval_payments VALUES (126,63,4365,'PAID');
INSERT INTO eval_payments VALUES (132,66,4571,'PAID');
INSERT INTO eval_payments VALUES (138,69,4776,'PAID');
INSERT INTO eval_payments VALUES (144,72,4982,'PAID');
INSERT INTO eval_payments VALUES (150,75,5187,'PAID');
INSERT INTO eval_payments VALUES (156,78,5393,'PAID');
INSERT INTO eval_payments VALUES (162,81,5598,'PAID');
INSERT INTO eval_payments VALUES (168,84,5804,'PAID');
INSERT INTO eval_payments VALUES (174,87,6009,'PAID');
INSERT INTO eval_payments VALUES (180,90,215,'PAID');
INSERT INTO eval_payments VALUES (186,93,420,'PAID');
INSERT INTO eval_payments VALUES (192,96,626,'PAID');
INSERT INTO eval_payments VALUES (198,99,831,'PAID');
INSERT INTO eval_payments VALUES (204,102,1037,'PAID');
INSERT INTO eval_payments VALUES (210,105,1242,'PAID');
INSERT INTO eval_payments VALUES (216,108,1448,'PAID');
INSERT INTO eval_payments VALUES (222,111,1653,'PAID');
INSERT INTO eval_payments VALUES (228,114,1859,'PAID');
INSERT INTO eval_payments VALUES (234,117,2064,'PAID');
INSERT INTO eval_payments VALUES (240,120,2270,'PAID');
INSERT INTO eval_payments VALUES (246,123,2475,'PAID');
INSERT INTO eval_payments VALUES (252,126,2681,'PAID');
INSERT INTO eval_payments VALUES (258,129,2886,'PAID');
INSERT INTO eval_payments VALUES (264,132,3092,'PAID');
INSERT INTO eval_payments VALUES (270,135,3297,'PAID');
INSERT INTO eval_payments VALUES (276,138,3503,'PAID');
INSERT INTO eval_payments VALUES (282,141,3708,'PAID');
INSERT INTO eval_payments VALUES (288,144,3914,'PAID');
INSERT INTO eval_payments VALUES (294,147,4119,'PAID');
INSERT INTO eval_payments VALUES (300,150,4325,'PAID');
INSERT INTO eval_payments VALUES (306,153,4530,'PAID');
INSERT INTO eval_payments VALUES (312,156,4736,'PAID');
INSERT INTO eval_payments VALUES (318,159,4941,'PAID');
INSERT INTO eval_payments VALUES (324,162,5147,'PAID');
INSERT INTO eval_payments VALUES (330,165,5352,'PAID');
INSERT INTO eval_payments VALUES (336,168,5558,'PAID');
INSERT INTO eval_payments VALUES (342,171,5763,'PAID');
INSERT INTO eval_payments VALUES (348,174,5969,'PAID');
INSERT INTO eval_payments VALUES (354,177,174,'PAID');
INSERT INTO eval_payments VALUES (360,180,380,'PAID');
INSERT INTO eval_payments VALUES (13,6,461,'PAID');
INSERT INTO eval_payments VALUES (25,12,872,'PAID');
INSERT INTO eval_payments VALUES (37,18,1283,'PAID');
INSERT INTO eval_payments VALUES (49,24,1694,'PAID');
INSERT INTO eval_payments VALUES (61,30,2105,'PAID');
INSERT INTO eval_payments VALUES (73,36,2516,'PAID');
INSERT INTO eval_payments VALUES (85,42,2927,'PAID');
INSERT INTO eval_payments VALUES (97,48,3338,'PAID');
INSERT INTO eval_payments VALUES (109,54,3749,'PAID');
INSERT INTO eval_payments VALUES (121,60,4160,'PAID');
INSERT INTO eval_payments VALUES (133,66,4571,'PAID');
INSERT INTO eval_payments VALUES (145,72,4982,'PAID');
INSERT INTO eval_payments VALUES (157,78,5393,'PAID');
INSERT INTO eval_payments VALUES (169,84,5804,'PAID');
INSERT INTO eval_payments VALUES (181,90,215,'PAID');
INSERT INTO eval_payments VALUES (193,96,626,'PAID');
INSERT INTO eval_payments VALUES (205,102,1037,'PAID');
INSERT INTO eval_payments VALUES (217,108,1448,'PAID');
INSERT INTO eval_payments VALUES (229,114,1859,'PAID');
INSERT INTO eval_payments VALUES (241,120,2270,'PAID');
INSERT INTO eval_payments VALUES (253,126,2681,'PAID');
INSERT INTO eval_payments VALUES (265,132,3092,'PAID');
INSERT INTO eval_payments VALUES (277,138,3503,'PAID');
INSERT INTO eval_payments VALUES (289,144,3914,'PAID');
INSERT INTO eval_payments VALUES (301,150,4325,'PAID');
INSERT INTO eval_payments VALUES (313,156,4736,'PAID');
INSERT INTO eval_payments VALUES (325,162,5147,'PAID');
INSERT INTO eval_payments VALUES (337,168,5558,'PAID');
INSERT INTO eval_payments VALUES (349,174,5969,'PAID');
INSERT INTO eval_payments VALUES (361,180,380,'PAID');
INSERT INTO eval_payments VALUES (1001,1,237,'PENDING');
INSERT INTO eval_payments VALUES (1002,2,374,'PENDING');
INSERT INTO eval_payments VALUES (1004,4,648,'PENDING');
INSERT INTO eval_payments VALUES (1005,5,785,'PENDING');
INSERT INTO eval_payments VALUES (1007,7,1059,'PENDING');
INSERT INTO eval_payments VALUES (1008,8,1196,'PENDING');
INSERT INTO eval_payments VALUES (1010,10,1470,'PENDING');
INSERT INTO eval_payments VALUES (1011,11,1607,'PENDING');
INSERT INTO eval_payments VALUES (1013,13,1881,'PENDING');
INSERT INTO eval_payments VALUES (1014,14,2018,'PENDING');
INSERT INTO eval_payments VALUES (1016,16,2292,'PENDING');
INSERT INTO eval_payments VALUES (1017,17,2429,'PENDING');
INSERT INTO eval_payments VALUES (1019,19,2703,'PENDING');
INSERT INTO eval_payments VALUES (1020,20,2840,'PENDING');
INSERT INTO eval_payments VALUES (1022,22,3114,'PENDING');
INSERT INTO eval_payments VALUES (1023,23,3251,'PENDING');
INSERT INTO eval_payments VALUES (1025,25,3525,'PENDING');
INSERT INTO eval_payments VALUES (1026,26,3662,'PENDING');
INSERT INTO eval_payments VALUES (1028,28,3936,'PENDING');
INSERT INTO eval_payments VALUES (1029,29,4073,'PENDING');
INSERT INTO eval_payments VALUES (1031,31,4347,'PENDING');
INSERT INTO eval_payments VALUES (1032,32,4484,'PENDING');
INSERT INTO eval_payments VALUES (1034,34,4758,'PENDING');
INSERT INTO eval_payments VALUES (1035,35,4895,'PENDING');
INSERT INTO eval_payments VALUES (1037,37,5169,'PENDING');
INSERT INTO eval_payments VALUES (1038,38,5306,'PENDING');
INSERT INTO eval_payments VALUES (1040,40,5580,'PENDING');
INSERT INTO eval_payments VALUES (1041,41,5717,'PENDING');
INSERT INTO eval_payments VALUES (1043,43,5991,'PENDING');
INSERT INTO eval_payments VALUES (1044,44,6128,'PENDING');
INSERT INTO eval_payments VALUES (1046,46,6402,'PENDING');
INSERT INTO eval_payments VALUES (1047,47,6539,'PENDING');
INSERT INTO eval_payments VALUES (1049,49,6813,'PENDING');
INSERT INTO eval_payments VALUES (1050,50,6950,'PENDING');
INSERT INTO eval_payments VALUES (1052,52,7224,'PENDING');
INSERT INTO eval_payments VALUES (1053,53,7361,'PENDING');
INSERT INTO eval_payments VALUES (1055,55,7635,'PENDING');
INSERT INTO eval_payments VALUES (1056,56,7772,'PENDING');
INSERT INTO eval_payments VALUES (1058,58,8046,'PENDING');
INSERT INTO eval_payments VALUES (1059,59,8183,'PENDING');
INSERT INTO eval_payments VALUES (1061,61,8457,'PENDING');
INSERT INTO eval_payments VALUES (1062,62,8594,'PENDING');
INSERT INTO eval_payments VALUES (1064,64,8868,'PENDING');
INSERT INTO eval_payments VALUES (1065,65,9005,'PENDING');
INSERT INTO eval_payments VALUES (1067,67,9279,'PENDING');
INSERT INTO eval_payments VALUES (1068,68,9416,'PENDING');
INSERT INTO eval_payments VALUES (1070,70,9690,'PENDING');
INSERT INTO eval_payments VALUES (1071,71,9827,'PENDING');
INSERT INTO eval_payments VALUES (1073,73,10101,'PENDING');
INSERT INTO eval_payments VALUES (1074,74,10238,'PENDING');
INSERT INTO eval_payments VALUES (1076,76,10512,'PENDING');
INSERT INTO eval_payments VALUES (1077,77,10649,'PENDING');
INSERT INTO eval_payments VALUES (1079,79,10923,'PENDING');
INSERT INTO eval_payments VALUES (1080,80,11060,'PENDING');
INSERT INTO eval_payments VALUES (1082,82,11334,'PENDING');
INSERT INTO eval_payments VALUES (1083,83,11471,'PENDING');
INSERT INTO eval_payments VALUES (1085,85,11745,'PENDING');
INSERT INTO eval_payments VALUES (1086,86,11882,'PENDING');
INSERT INTO eval_payments VALUES (1088,88,156,'PENDING');
INSERT INTO eval_payments VALUES (1089,89,293,'PENDING');
INSERT INTO eval_payments VALUES (1091,91,567,'PENDING');
INSERT INTO eval_payments VALUES (1092,92,704,'PENDING');
INSERT INTO eval_payments VALUES (1094,94,978,'PENDING');
INSERT INTO eval_payments VALUES (1095,95,1115,'PENDING');
INSERT INTO eval_payments VALUES (1097,97,1389,'PENDING');
INSERT INTO eval_payments VALUES (1098,98,1526,'PENDING');
INSERT INTO eval_payments VALUES (1100,100,1800,'PENDING');
INSERT INTO eval_payments VALUES (1101,101,1937,'PENDING');
INSERT INTO eval_payments VALUES (1103,103,2211,'PENDING');
INSERT INTO eval_payments VALUES (1104,104,2348,'PENDING');
INSERT INTO eval_payments VALUES (1106,106,2622,'PENDING');
INSERT INTO eval_payments VALUES (1107,107,2759,'PENDING');
INSERT INTO eval_payments VALUES (1109,109,3033,'PENDING');
INSERT INTO eval_payments VALUES (1110,110,3170,'PENDING');
INSERT INTO eval_payments VALUES (1112,112,3444,'PENDING');
INSERT INTO eval_payments VALUES (1113,113,3581,'PENDING');
INSERT INTO eval_payments VALUES (1115,115,3855,'PENDING');
INSERT INTO eval_payments VALUES (1116,116,3992,'PENDING');
INSERT INTO eval_payments VALUES (1118,118,4266,'PENDING');
INSERT INTO eval_payments VALUES (1119,119,4403,'PENDING');
INSERT INTO eval_payments VALUES (1121,121,4677,'PENDING');
INSERT INTO eval_payments VALUES (1122,122,4814,'PENDING');
INSERT INTO eval_payments VALUES (1124,124,5088,'PENDING');
INSERT INTO eval_payments VALUES (1125,125,5225,'PENDING');
INSERT INTO eval_payments VALUES (1127,127,5499,'PENDING');
INSERT INTO eval_payments VALUES (1128,128,5636,'PENDING');
INSERT INTO eval_payments VALUES (1130,130,5910,'PENDING');
INSERT INTO eval_payments VALUES (1131,131,6047,'PENDING');
INSERT INTO eval_payments VALUES (1133,133,6321,'PENDING');
INSERT INTO eval_payments VALUES (1134,134,6458,'PENDING');
INSERT INTO eval_payments VALUES (1136,136,6732,'PENDING');
INSERT INTO eval_payments VALUES (1137,137,6869,'PENDING');
INSERT INTO eval_payments VALUES (1139,139,7143,'PENDING');
INSERT INTO eval_payments VALUES (1140,140,7280,'PENDING');
INSERT INTO eval_payments VALUES (1142,142,7554,'PENDING');
INSERT INTO eval_payments VALUES (1143,143,7691,'PENDING');
INSERT INTO eval_payments VALUES (1145,145,7965,'PENDING');
INSERT INTO eval_payments VALUES (1146,146,8102,'PENDING');
INSERT INTO eval_payments VALUES (1148,148,8376,'PENDING');
INSERT INTO eval_payments VALUES (1149,149,8513,'PENDING');
INSERT INTO eval_payments VALUES (1151,151,8787,'PENDING');
INSERT INTO eval_payments VALUES (1152,152,8924,'PENDING');
INSERT INTO eval_payments VALUES (1154,154,9198,'PENDING');
INSERT INTO eval_payments VALUES (1155,155,9335,'PENDING');
INSERT INTO eval_payments VALUES (1157,157,9609,'PENDING');
INSERT INTO eval_payments VALUES (1158,158,9746,'PENDING');
INSERT INTO eval_payments VALUES (1160,160,10020,'PENDING');
INSERT INTO eval_payments VALUES (1161,161,10157,'PENDING');
INSERT INTO eval_payments VALUES (1163,163,10431,'PENDING');
INSERT INTO eval_payments VALUES (1164,164,10568,'PENDING');
INSERT INTO eval_payments VALUES (1166,166,10842,'PENDING');
INSERT INTO eval_payments VALUES (1167,167,10979,'PENDING');
INSERT INTO eval_payments VALUES (1169,169,11253,'PENDING');
INSERT INTO eval_payments VALUES (1170,170,11390,'PENDING');
INSERT INTO eval_payments VALUES (1172,172,11664,'PENDING');
INSERT INTO eval_payments VALUES (1173,173,11801,'PENDING');
INSERT INTO eval_payments VALUES (1175,175,12075,'PENDING');
INSERT INTO eval_payments VALUES (1176,176,212,'PENDING');
INSERT INTO eval_payments VALUES (1178,178,486,'PENDING');
INSERT INTO eval_payments VALUES (1179,179,623,'PENDING');
COMMIT;

prompt === ORACLE SQL REFERENCE BENCHMARK ===
select user,sys_context('USERENV','CON_NAME') from dual;
select 'CUSTOMERS' table_name,count(*) row_count from eval_customers union all select 'ORDERS',count(*) from eval_orders union all select 'PAYMENTS',count(*) from eval_payments;
set heading off feedback off pagesize 0
set markup csv on delimiter | quote off
prompt BEGIN|SQL-001
SELECT order_id FROM eval_orders WHERE month_no=1 ORDER BY order_id;
prompt END|SQL-001
prompt BEGIN|SQL-002
SELECT COUNT(*), COALESCE(SUM(amount_cents),0) FROM eval_orders WHERE month_no=1;
prompt END|SQL-002
prompt BEGIN|SQL-003
SELECT c.customer_id,COUNT(o.order_id) FROM eval_customers c LEFT JOIN eval_orders o ON c.customer_id=o.customer_id WHERE c.region_id=1 GROUP BY c.customer_id ORDER BY c.customer_id;
prompt END|SQL-003
prompt BEGIN|SQL-004
SELECT COALESCE(SUM(CASE WHEN status='COMPLETE' THEN 1 ELSE 0 END),0),COALESCE(SUM(CASE WHEN status='CANCELLED' THEN 1 ELSE 0 END),0) FROM eval_orders WHERE month_no=1;
prompt END|SQL-004
prompt BEGIN|SQL-005
SELECT o.order_id FROM eval_orders o WHERE o.month_no=1 AND EXISTS (SELECT 1 FROM eval_payments p WHERE p.order_id=o.order_id AND p.status='PAID') ORDER BY o.order_id;
prompt END|SQL-005
prompt BEGIN|SQL-006
SELECT o.order_id FROM eval_orders o WHERE o.month_no=1 AND NOT EXISTS (SELECT 1 FROM eval_payments p WHERE p.order_id=o.order_id AND p.status='PAID') ORDER BY o.order_id;
prompt END|SQL-006
prompt BEGIN|SQL-007
SELECT o.order_id,o.amount_cents,COALESCE(p.paid,0) FROM eval_orders o LEFT JOIN (SELECT order_id,SUM(amount_cents) paid FROM eval_payments WHERE status='PAID' GROUP BY order_id) p ON p.order_id=o.order_id WHERE o.month_no=1 ORDER BY o.order_id;
prompt END|SQL-007
prompt BEGIN|SQL-008
SELECT order_id,amount_cents,rn FROM (SELECT order_id,amount_cents,ROW_NUMBER() OVER(ORDER BY amount_cents DESC,order_id) rn FROM eval_orders WHERE month_no=1) t WHERE rn<=3 ORDER BY rn;
prompt END|SQL-008
prompt BEGIN|SQL-009
SELECT order_id,SUM(amount_cents) OVER(ORDER BY order_id ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) FROM eval_orders WHERE month_no=1 ORDER BY order_id;
prompt END|SQL-009
prompt BEGIN|SQL-010
SELECT customer_id,SUM(amount_cents) FROM eval_orders WHERE month_no=1 GROUP BY customer_id HAVING SUM(amount_cents)>9000 ORDER BY customer_id;
prompt END|SQL-010
prompt BEGIN|SQL-011
SELECT order_id FROM eval_orders WHERE month_no=2 ORDER BY order_id;
prompt END|SQL-011
prompt BEGIN|SQL-012
SELECT COUNT(*), COALESCE(SUM(amount_cents),0) FROM eval_orders WHERE month_no=2;
prompt END|SQL-012
prompt BEGIN|SQL-013
SELECT c.customer_id,COUNT(o.order_id) FROM eval_customers c LEFT JOIN eval_orders o ON c.customer_id=o.customer_id WHERE c.region_id=2 GROUP BY c.customer_id ORDER BY c.customer_id;
prompt END|SQL-013
prompt BEGIN|SQL-014
SELECT COALESCE(SUM(CASE WHEN status='COMPLETE' THEN 1 ELSE 0 END),0),COALESCE(SUM(CASE WHEN status='CANCELLED' THEN 1 ELSE 0 END),0) FROM eval_orders WHERE month_no=2;
prompt END|SQL-014
prompt BEGIN|SQL-015
SELECT o.order_id FROM eval_orders o WHERE o.month_no=2 AND EXISTS (SELECT 1 FROM eval_payments p WHERE p.order_id=o.order_id AND p.status='PAID') ORDER BY o.order_id;
prompt END|SQL-015
prompt BEGIN|SQL-016
SELECT o.order_id FROM eval_orders o WHERE o.month_no=2 AND NOT EXISTS (SELECT 1 FROM eval_payments p WHERE p.order_id=o.order_id AND p.status='PAID') ORDER BY o.order_id;
prompt END|SQL-016
prompt BEGIN|SQL-017
SELECT o.order_id,o.amount_cents,COALESCE(p.paid,0) FROM eval_orders o LEFT JOIN (SELECT order_id,SUM(amount_cents) paid FROM eval_payments WHERE status='PAID' GROUP BY order_id) p ON p.order_id=o.order_id WHERE o.month_no=2 ORDER BY o.order_id;
prompt END|SQL-017
prompt BEGIN|SQL-018
SELECT order_id,amount_cents,rn FROM (SELECT order_id,amount_cents,ROW_NUMBER() OVER(ORDER BY amount_cents DESC,order_id) rn FROM eval_orders WHERE month_no=2) t WHERE rn<=3 ORDER BY rn;
prompt END|SQL-018
prompt BEGIN|SQL-019
SELECT order_id,SUM(amount_cents) OVER(ORDER BY order_id ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) FROM eval_orders WHERE month_no=2 ORDER BY order_id;
prompt END|SQL-019
prompt BEGIN|SQL-020
SELECT customer_id,SUM(amount_cents) FROM eval_orders WHERE month_no=2 GROUP BY customer_id HAVING SUM(amount_cents)>9000 ORDER BY customer_id;
prompt END|SQL-020
prompt BEGIN|SQL-021
SELECT order_id FROM eval_orders WHERE month_no=3 ORDER BY order_id;
prompt END|SQL-021
prompt BEGIN|SQL-022
SELECT COUNT(*), COALESCE(SUM(amount_cents),0) FROM eval_orders WHERE month_no=3;
prompt END|SQL-022
prompt BEGIN|SQL-023
SELECT c.customer_id,COUNT(o.order_id) FROM eval_customers c LEFT JOIN eval_orders o ON c.customer_id=o.customer_id WHERE c.region_id=3 GROUP BY c.customer_id ORDER BY c.customer_id;
prompt END|SQL-023
prompt BEGIN|SQL-024
SELECT COALESCE(SUM(CASE WHEN status='COMPLETE' THEN 1 ELSE 0 END),0),COALESCE(SUM(CASE WHEN status='CANCELLED' THEN 1 ELSE 0 END),0) FROM eval_orders WHERE month_no=3;
prompt END|SQL-024
prompt BEGIN|SQL-025
SELECT o.order_id FROM eval_orders o WHERE o.month_no=3 AND EXISTS (SELECT 1 FROM eval_payments p WHERE p.order_id=o.order_id AND p.status='PAID') ORDER BY o.order_id;
prompt END|SQL-025
prompt BEGIN|SQL-026
SELECT o.order_id FROM eval_orders o WHERE o.month_no=3 AND NOT EXISTS (SELECT 1 FROM eval_payments p WHERE p.order_id=o.order_id AND p.status='PAID') ORDER BY o.order_id;
prompt END|SQL-026
prompt BEGIN|SQL-027
SELECT o.order_id,o.amount_cents,COALESCE(p.paid,0) FROM eval_orders o LEFT JOIN (SELECT order_id,SUM(amount_cents) paid FROM eval_payments WHERE status='PAID' GROUP BY order_id) p ON p.order_id=o.order_id WHERE o.month_no=3 ORDER BY o.order_id;
prompt END|SQL-027
prompt BEGIN|SQL-028
SELECT order_id,amount_cents,rn FROM (SELECT order_id,amount_cents,ROW_NUMBER() OVER(ORDER BY amount_cents DESC,order_id) rn FROM eval_orders WHERE month_no=3) t WHERE rn<=3 ORDER BY rn;
prompt END|SQL-028
prompt BEGIN|SQL-029
SELECT order_id,SUM(amount_cents) OVER(ORDER BY order_id ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) FROM eval_orders WHERE month_no=3 ORDER BY order_id;
prompt END|SQL-029
prompt BEGIN|SQL-030
SELECT customer_id,SUM(amount_cents) FROM eval_orders WHERE month_no=3 GROUP BY customer_id HAVING SUM(amount_cents)>9000 ORDER BY customer_id;
prompt END|SQL-030
prompt BEGIN|SQL-031
SELECT order_id FROM eval_orders WHERE month_no=4 ORDER BY order_id;
prompt END|SQL-031
prompt BEGIN|SQL-032
SELECT COUNT(*), COALESCE(SUM(amount_cents),0) FROM eval_orders WHERE month_no=4;
prompt END|SQL-032
prompt BEGIN|SQL-033
SELECT c.customer_id,COUNT(o.order_id) FROM eval_customers c LEFT JOIN eval_orders o ON c.customer_id=o.customer_id WHERE c.region_id=4 GROUP BY c.customer_id ORDER BY c.customer_id;
prompt END|SQL-033
prompt BEGIN|SQL-034
SELECT COALESCE(SUM(CASE WHEN status='COMPLETE' THEN 1 ELSE 0 END),0),COALESCE(SUM(CASE WHEN status='CANCELLED' THEN 1 ELSE 0 END),0) FROM eval_orders WHERE month_no=4;
prompt END|SQL-034
prompt BEGIN|SQL-035
SELECT o.order_id FROM eval_orders o WHERE o.month_no=4 AND EXISTS (SELECT 1 FROM eval_payments p WHERE p.order_id=o.order_id AND p.status='PAID') ORDER BY o.order_id;
prompt END|SQL-035
prompt BEGIN|SQL-036
SELECT o.order_id FROM eval_orders o WHERE o.month_no=4 AND NOT EXISTS (SELECT 1 FROM eval_payments p WHERE p.order_id=o.order_id AND p.status='PAID') ORDER BY o.order_id;
prompt END|SQL-036
prompt BEGIN|SQL-037
SELECT o.order_id,o.amount_cents,COALESCE(p.paid,0) FROM eval_orders o LEFT JOIN (SELECT order_id,SUM(amount_cents) paid FROM eval_payments WHERE status='PAID' GROUP BY order_id) p ON p.order_id=o.order_id WHERE o.month_no=4 ORDER BY o.order_id;
prompt END|SQL-037
prompt BEGIN|SQL-038
SELECT order_id,amount_cents,rn FROM (SELECT order_id,amount_cents,ROW_NUMBER() OVER(ORDER BY amount_cents DESC,order_id) rn FROM eval_orders WHERE month_no=4) t WHERE rn<=3 ORDER BY rn;
prompt END|SQL-038
prompt BEGIN|SQL-039
SELECT order_id,SUM(amount_cents) OVER(ORDER BY order_id ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) FROM eval_orders WHERE month_no=4 ORDER BY order_id;
prompt END|SQL-039
prompt BEGIN|SQL-040
SELECT customer_id,SUM(amount_cents) FROM eval_orders WHERE month_no=4 GROUP BY customer_id HAVING SUM(amount_cents)>9000 ORDER BY customer_id;
prompt END|SQL-040
prompt BEGIN|SQL-041
SELECT order_id FROM eval_orders WHERE month_no=5 ORDER BY order_id;
prompt END|SQL-041
prompt BEGIN|SQL-042
SELECT COUNT(*), COALESCE(SUM(amount_cents),0) FROM eval_orders WHERE month_no=5;
prompt END|SQL-042
prompt BEGIN|SQL-043
SELECT c.customer_id,COUNT(o.order_id) FROM eval_customers c LEFT JOIN eval_orders o ON c.customer_id=o.customer_id WHERE c.region_id=5 GROUP BY c.customer_id ORDER BY c.customer_id;
prompt END|SQL-043
prompt BEGIN|SQL-044
SELECT COALESCE(SUM(CASE WHEN status='COMPLETE' THEN 1 ELSE 0 END),0),COALESCE(SUM(CASE WHEN status='CANCELLED' THEN 1 ELSE 0 END),0) FROM eval_orders WHERE month_no=5;
prompt END|SQL-044
prompt BEGIN|SQL-045
SELECT o.order_id FROM eval_orders o WHERE o.month_no=5 AND EXISTS (SELECT 1 FROM eval_payments p WHERE p.order_id=o.order_id AND p.status='PAID') ORDER BY o.order_id;
prompt END|SQL-045
prompt BEGIN|SQL-046
SELECT o.order_id FROM eval_orders o WHERE o.month_no=5 AND NOT EXISTS (SELECT 1 FROM eval_payments p WHERE p.order_id=o.order_id AND p.status='PAID') ORDER BY o.order_id;
prompt END|SQL-046
prompt BEGIN|SQL-047
SELECT o.order_id,o.amount_cents,COALESCE(p.paid,0) FROM eval_orders o LEFT JOIN (SELECT order_id,SUM(amount_cents) paid FROM eval_payments WHERE status='PAID' GROUP BY order_id) p ON p.order_id=o.order_id WHERE o.month_no=5 ORDER BY o.order_id;
prompt END|SQL-047
prompt BEGIN|SQL-048
SELECT order_id,amount_cents,rn FROM (SELECT order_id,amount_cents,ROW_NUMBER() OVER(ORDER BY amount_cents DESC,order_id) rn FROM eval_orders WHERE month_no=5) t WHERE rn<=3 ORDER BY rn;
prompt END|SQL-048
prompt BEGIN|SQL-049
SELECT order_id,SUM(amount_cents) OVER(ORDER BY order_id ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) FROM eval_orders WHERE month_no=5 ORDER BY order_id;
prompt END|SQL-049
prompt BEGIN|SQL-050
SELECT customer_id,SUM(amount_cents) FROM eval_orders WHERE month_no=5 GROUP BY customer_id HAVING SUM(amount_cents)>9000 ORDER BY customer_id;
prompt END|SQL-050
prompt BEGIN|SQL-051
SELECT order_id FROM eval_orders WHERE month_no=6 ORDER BY order_id;
prompt END|SQL-051
prompt BEGIN|SQL-052
SELECT COUNT(*), COALESCE(SUM(amount_cents),0) FROM eval_orders WHERE month_no=6;
prompt END|SQL-052
prompt BEGIN|SQL-053
SELECT c.customer_id,COUNT(o.order_id) FROM eval_customers c LEFT JOIN eval_orders o ON c.customer_id=o.customer_id WHERE c.region_id=6 GROUP BY c.customer_id ORDER BY c.customer_id;
prompt END|SQL-053
prompt BEGIN|SQL-054
SELECT COALESCE(SUM(CASE WHEN status='COMPLETE' THEN 1 ELSE 0 END),0),COALESCE(SUM(CASE WHEN status='CANCELLED' THEN 1 ELSE 0 END),0) FROM eval_orders WHERE month_no=6;
prompt END|SQL-054
prompt BEGIN|SQL-055
SELECT o.order_id FROM eval_orders o WHERE o.month_no=6 AND EXISTS (SELECT 1 FROM eval_payments p WHERE p.order_id=o.order_id AND p.status='PAID') ORDER BY o.order_id;
prompt END|SQL-055
prompt BEGIN|SQL-056
SELECT o.order_id FROM eval_orders o WHERE o.month_no=6 AND NOT EXISTS (SELECT 1 FROM eval_payments p WHERE p.order_id=o.order_id AND p.status='PAID') ORDER BY o.order_id;
prompt END|SQL-056
prompt BEGIN|SQL-057
SELECT o.order_id,o.amount_cents,COALESCE(p.paid,0) FROM eval_orders o LEFT JOIN (SELECT order_id,SUM(amount_cents) paid FROM eval_payments WHERE status='PAID' GROUP BY order_id) p ON p.order_id=o.order_id WHERE o.month_no=6 ORDER BY o.order_id;
prompt END|SQL-057
prompt BEGIN|SQL-058
SELECT order_id,amount_cents,rn FROM (SELECT order_id,amount_cents,ROW_NUMBER() OVER(ORDER BY amount_cents DESC,order_id) rn FROM eval_orders WHERE month_no=6) t WHERE rn<=3 ORDER BY rn;
prompt END|SQL-058
prompt BEGIN|SQL-059
SELECT order_id,SUM(amount_cents) OVER(ORDER BY order_id ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) FROM eval_orders WHERE month_no=6 ORDER BY order_id;
prompt END|SQL-059
prompt BEGIN|SQL-060
SELECT customer_id,SUM(amount_cents) FROM eval_orders WHERE month_no=6 GROUP BY customer_id HAVING SUM(amount_cents)>9000 ORDER BY customer_id;
prompt END|SQL-060
prompt BEGIN|SQL-061
SELECT order_id FROM eval_orders WHERE month_no=7 ORDER BY order_id;
prompt END|SQL-061
prompt BEGIN|SQL-062
SELECT COUNT(*), COALESCE(SUM(amount_cents),0) FROM eval_orders WHERE month_no=7;
prompt END|SQL-062
prompt BEGIN|SQL-063
SELECT c.customer_id,COUNT(o.order_id) FROM eval_customers c LEFT JOIN eval_orders o ON c.customer_id=o.customer_id WHERE c.region_id=7 GROUP BY c.customer_id ORDER BY c.customer_id;
prompt END|SQL-063
prompt BEGIN|SQL-064
SELECT COALESCE(SUM(CASE WHEN status='COMPLETE' THEN 1 ELSE 0 END),0),COALESCE(SUM(CASE WHEN status='CANCELLED' THEN 1 ELSE 0 END),0) FROM eval_orders WHERE month_no=7;
prompt END|SQL-064
prompt BEGIN|SQL-065
SELECT o.order_id FROM eval_orders o WHERE o.month_no=7 AND EXISTS (SELECT 1 FROM eval_payments p WHERE p.order_id=o.order_id AND p.status='PAID') ORDER BY o.order_id;
prompt END|SQL-065
prompt BEGIN|SQL-066
SELECT o.order_id FROM eval_orders o WHERE o.month_no=7 AND NOT EXISTS (SELECT 1 FROM eval_payments p WHERE p.order_id=o.order_id AND p.status='PAID') ORDER BY o.order_id;
prompt END|SQL-066
prompt BEGIN|SQL-067
SELECT o.order_id,o.amount_cents,COALESCE(p.paid,0) FROM eval_orders o LEFT JOIN (SELECT order_id,SUM(amount_cents) paid FROM eval_payments WHERE status='PAID' GROUP BY order_id) p ON p.order_id=o.order_id WHERE o.month_no=7 ORDER BY o.order_id;
prompt END|SQL-067
prompt BEGIN|SQL-068
SELECT order_id,amount_cents,rn FROM (SELECT order_id,amount_cents,ROW_NUMBER() OVER(ORDER BY amount_cents DESC,order_id) rn FROM eval_orders WHERE month_no=7) t WHERE rn<=3 ORDER BY rn;
prompt END|SQL-068
prompt BEGIN|SQL-069
SELECT order_id,SUM(amount_cents) OVER(ORDER BY order_id ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) FROM eval_orders WHERE month_no=7 ORDER BY order_id;
prompt END|SQL-069
prompt BEGIN|SQL-070
SELECT customer_id,SUM(amount_cents) FROM eval_orders WHERE month_no=7 GROUP BY customer_id HAVING SUM(amount_cents)>9000 ORDER BY customer_id;
prompt END|SQL-070
prompt BEGIN|SQL-071
SELECT order_id FROM eval_orders WHERE month_no=8 ORDER BY order_id;
prompt END|SQL-071
prompt BEGIN|SQL-072
SELECT COUNT(*), COALESCE(SUM(amount_cents),0) FROM eval_orders WHERE month_no=8;
prompt END|SQL-072
prompt BEGIN|SQL-073
SELECT c.customer_id,COUNT(o.order_id) FROM eval_customers c LEFT JOIN eval_orders o ON c.customer_id=o.customer_id WHERE c.region_id=8 GROUP BY c.customer_id ORDER BY c.customer_id;
prompt END|SQL-073
prompt BEGIN|SQL-074
SELECT COALESCE(SUM(CASE WHEN status='COMPLETE' THEN 1 ELSE 0 END),0),COALESCE(SUM(CASE WHEN status='CANCELLED' THEN 1 ELSE 0 END),0) FROM eval_orders WHERE month_no=8;
prompt END|SQL-074
prompt BEGIN|SQL-075
SELECT o.order_id FROM eval_orders o WHERE o.month_no=8 AND EXISTS (SELECT 1 FROM eval_payments p WHERE p.order_id=o.order_id AND p.status='PAID') ORDER BY o.order_id;
prompt END|SQL-075
prompt BEGIN|SQL-076
SELECT o.order_id FROM eval_orders o WHERE o.month_no=8 AND NOT EXISTS (SELECT 1 FROM eval_payments p WHERE p.order_id=o.order_id AND p.status='PAID') ORDER BY o.order_id;
prompt END|SQL-076
prompt BEGIN|SQL-077
SELECT o.order_id,o.amount_cents,COALESCE(p.paid,0) FROM eval_orders o LEFT JOIN (SELECT order_id,SUM(amount_cents) paid FROM eval_payments WHERE status='PAID' GROUP BY order_id) p ON p.order_id=o.order_id WHERE o.month_no=8 ORDER BY o.order_id;
prompt END|SQL-077
prompt BEGIN|SQL-078
SELECT order_id,amount_cents,rn FROM (SELECT order_id,amount_cents,ROW_NUMBER() OVER(ORDER BY amount_cents DESC,order_id) rn FROM eval_orders WHERE month_no=8) t WHERE rn<=3 ORDER BY rn;
prompt END|SQL-078
prompt BEGIN|SQL-079
SELECT order_id,SUM(amount_cents) OVER(ORDER BY order_id ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) FROM eval_orders WHERE month_no=8 ORDER BY order_id;
prompt END|SQL-079
prompt BEGIN|SQL-080
SELECT customer_id,SUM(amount_cents) FROM eval_orders WHERE month_no=8 GROUP BY customer_id HAVING SUM(amount_cents)>9000 ORDER BY customer_id;
prompt END|SQL-080
prompt BEGIN|SQL-081
SELECT order_id FROM eval_orders WHERE month_no=9 ORDER BY order_id;
prompt END|SQL-081
prompt BEGIN|SQL-082
SELECT COUNT(*), COALESCE(SUM(amount_cents),0) FROM eval_orders WHERE month_no=9;
prompt END|SQL-082
prompt BEGIN|SQL-083
SELECT c.customer_id,COUNT(o.order_id) FROM eval_customers c LEFT JOIN eval_orders o ON c.customer_id=o.customer_id WHERE c.region_id=9 GROUP BY c.customer_id ORDER BY c.customer_id;
prompt END|SQL-083
prompt BEGIN|SQL-084
SELECT COALESCE(SUM(CASE WHEN status='COMPLETE' THEN 1 ELSE 0 END),0),COALESCE(SUM(CASE WHEN status='CANCELLED' THEN 1 ELSE 0 END),0) FROM eval_orders WHERE month_no=9;
prompt END|SQL-084
prompt BEGIN|SQL-085
SELECT o.order_id FROM eval_orders o WHERE o.month_no=9 AND EXISTS (SELECT 1 FROM eval_payments p WHERE p.order_id=o.order_id AND p.status='PAID') ORDER BY o.order_id;
prompt END|SQL-085
prompt BEGIN|SQL-086
SELECT o.order_id FROM eval_orders o WHERE o.month_no=9 AND NOT EXISTS (SELECT 1 FROM eval_payments p WHERE p.order_id=o.order_id AND p.status='PAID') ORDER BY o.order_id;
prompt END|SQL-086
prompt BEGIN|SQL-087
SELECT o.order_id,o.amount_cents,COALESCE(p.paid,0) FROM eval_orders o LEFT JOIN (SELECT order_id,SUM(amount_cents) paid FROM eval_payments WHERE status='PAID' GROUP BY order_id) p ON p.order_id=o.order_id WHERE o.month_no=9 ORDER BY o.order_id;
prompt END|SQL-087
prompt BEGIN|SQL-088
SELECT order_id,amount_cents,rn FROM (SELECT order_id,amount_cents,ROW_NUMBER() OVER(ORDER BY amount_cents DESC,order_id) rn FROM eval_orders WHERE month_no=9) t WHERE rn<=3 ORDER BY rn;
prompt END|SQL-088
prompt BEGIN|SQL-089
SELECT order_id,SUM(amount_cents) OVER(ORDER BY order_id ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) FROM eval_orders WHERE month_no=9 ORDER BY order_id;
prompt END|SQL-089
prompt BEGIN|SQL-090
SELECT customer_id,SUM(amount_cents) FROM eval_orders WHERE month_no=9 GROUP BY customer_id HAVING SUM(amount_cents)>9000 ORDER BY customer_id;
prompt END|SQL-090
prompt BEGIN|SQL-091
SELECT order_id FROM eval_orders WHERE month_no=10 ORDER BY order_id;
prompt END|SQL-091
prompt BEGIN|SQL-092
SELECT COUNT(*), COALESCE(SUM(amount_cents),0) FROM eval_orders WHERE month_no=10;
prompt END|SQL-092
prompt BEGIN|SQL-093
SELECT c.customer_id,COUNT(o.order_id) FROM eval_customers c LEFT JOIN eval_orders o ON c.customer_id=o.customer_id WHERE c.region_id=10 GROUP BY c.customer_id ORDER BY c.customer_id;
prompt END|SQL-093
prompt BEGIN|SQL-094
SELECT COALESCE(SUM(CASE WHEN status='COMPLETE' THEN 1 ELSE 0 END),0),COALESCE(SUM(CASE WHEN status='CANCELLED' THEN 1 ELSE 0 END),0) FROM eval_orders WHERE month_no=10;
prompt END|SQL-094
prompt BEGIN|SQL-095
SELECT o.order_id FROM eval_orders o WHERE o.month_no=10 AND EXISTS (SELECT 1 FROM eval_payments p WHERE p.order_id=o.order_id AND p.status='PAID') ORDER BY o.order_id;
prompt END|SQL-095
prompt BEGIN|SQL-096
SELECT o.order_id FROM eval_orders o WHERE o.month_no=10 AND NOT EXISTS (SELECT 1 FROM eval_payments p WHERE p.order_id=o.order_id AND p.status='PAID') ORDER BY o.order_id;
prompt END|SQL-096
prompt BEGIN|SQL-097
SELECT o.order_id,o.amount_cents,COALESCE(p.paid,0) FROM eval_orders o LEFT JOIN (SELECT order_id,SUM(amount_cents) paid FROM eval_payments WHERE status='PAID' GROUP BY order_id) p ON p.order_id=o.order_id WHERE o.month_no=10 ORDER BY o.order_id;
prompt END|SQL-097
prompt BEGIN|SQL-098
SELECT order_id,amount_cents,rn FROM (SELECT order_id,amount_cents,ROW_NUMBER() OVER(ORDER BY amount_cents DESC,order_id) rn FROM eval_orders WHERE month_no=10) t WHERE rn<=3 ORDER BY rn;
prompt END|SQL-098
prompt BEGIN|SQL-099
SELECT order_id,SUM(amount_cents) OVER(ORDER BY order_id ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) FROM eval_orders WHERE month_no=10 ORDER BY order_id;
prompt END|SQL-099
prompt BEGIN|SQL-100
SELECT customer_id,SUM(amount_cents) FROM eval_orders WHERE month_no=10 GROUP BY customer_id HAVING SUM(amount_cents)>9000 ORDER BY customer_id;
prompt END|SQL-100
prompt === ORACLE BENCHMARK COMPLETE ===
exit
