EESchema Schematic File Version 4
EELAYER 30 0
EELAYER END
$Descr A4 11693 8268
encoding utf-8
Sheet 1 1
Title ""
Date ""
Rev ""
Comp ""
Comment1 ""
Comment2 ""
Comment3 ""
Comment4 ""
$EndDescr
$Comp
L Connector:Conn_01x20_Female J6
U 1 1 624DD42E
P 2250 2188
F 0 "J6" H 2480 3330 50  0000 L CNN
F 1 "BLUEPILL_GND-VB_DIR_01x20" H 1450 3238 50  0000 L CNN
F 2 "Connector_PinHeader_2.54mm:PinHeader_1x20_P2.54mm_Vertical" H 2250 2188 50  0001 C CNN
F 3 "~" H 2250 2188 50  0001 C CNN
	1    2250 2188
	-1   0    0    -1  
$EndComp
$Comp
L Connector:Conn_01x06_Female J1
U 1 1 624E7718
P 4186 3118
F 0 "J1" H 4156 3516 50  0000 C CNN
F 1 "FTDI_DTR-GND_01x06" H 3794 3428 50  0000 C CNN
F 2 "Connector_PinSocket_2.54mm:PinSocket_1x06_P2.54mm_Vertical" H 4186 3118 50  0001 C CNN
F 3 "~" H 4186 3118 50  0001 C CNN
	1    4186 3118
	-1   0    0    -1  
$EndComp
$Comp
L Connector:Conn_01x04_Female J9
U 1 1 624FAD7D
P 9388 4308
F 0 "J9" H 8538 4482 50  0000 L CNN
F 1 "BME280_GND-SCL_ESQ_01x04" H 8538 4558 50  0000 L CNN
F 2 "Connector_JST:JST_XH_B4B-XH-A_1x04_P2.50mm_Vertical" H 9388 4308 50  0001 C CNN
F 3 "~" H 9388 4308 50  0001 C CNN
	1    9388 4308
	1    0    0    -1  
$EndComp
$Comp
L Connector:Conn_01x08_Female J2
U 1 1 6250A8E0
P 10514 5640
F 0 "J2" H 10856 6172 50  0000 C CNN
F 1 "MPU6050_VCC-INT_01x08" H 10414 6090 50  0000 C CNN
F 2 "Connector_PinHeader_2.54mm:PinHeader_1x08_P2.54mm_Vertical" H 10514 5640 50  0001 C CNN
F 3 "~" H 10514 5640 50  0001 C CNN
	1    10514 5640
	-1   0    0    -1  
$EndComp
Text GLabel 1326 1788 0    50   Input ~ 0
A9-RX(FTDI)(1)
Text GLabel 4386 3018 2    50   Input ~ 0
A9-RX(FTDI)(1)
Text GLabel 4386 3118 2    50   Input ~ 0
A10-TX(FTDI)(1)
Text GLabel 10714 5540 2    50   Input ~ 0
B6-SCL
Text GLabel 10714 5640 2    50   Input ~ 0
B7-SDA
Text GLabel 10714 5340 2    50   Input ~ 0
3V3
Text GLabel 9188 4508 0    50   Input ~ 0
B6-SCL
Text GLabel 9188 4408 0    50   Input ~ 0
B7-SDA
NoConn ~ 10714 5740
NoConn ~ 10714 5840
NoConn ~ 10714 5940
NoConn ~ 4386 3318
NoConn ~ 4386 2918
NoConn ~ 1326 1388
NoConn ~ 1326 1488
NoConn ~ 1326 1588
NoConn ~ 1326 2188
Text GLabel 2450 2388 2    50   Input ~ 0
A4-NSS(1)
Text GLabel 4782 1712 0    50   Input ~ 0
A4-NSS(1)
Text GLabel 2450 2288 2    50   Input ~ 0
A5-SCK(1)
Text GLabel 4782 1412 0    50   Input ~ 0
A5-SCK(1)
Text GLabel 2450 2188 2    50   Input ~ 0
A6-MISO(1)
Text GLabel 4782 1612 0    50   Input ~ 0
A6-MISO(1)
Text GLabel 2450 2088 2    50   Input ~ 0
A7-MOSI(1)
Text GLabel 4782 1512 0    50   Input ~ 0
A7-MOSI(1)
Text GLabel 5316 1192 2    50   Input ~ 0
3V3
NoConn ~ 2450 2788
NoConn ~ 2450 2888
NoConn ~ 2450 2988
NoConn ~ 2450 3088
Text GLabel 5782 2112 2    50   Input ~ 0
B9-DIO0(1)
Text GLabel 2450 1988 2    50   Input ~ 0
B0-LORA_RST(1)
Text GLabel 4782 1912 0    50   Input ~ 0
B0-LORA_RST(1)
NoConn ~ 5782 1912
NoConn ~ 5782 1812
NoConn ~ 5782 1712
NoConn ~ 5782 1612
Text GLabel 1326 2988 0    50   Input ~ 0
5V
$Comp
L Mechanical:MountingHole Hole_MPU1
U 1 1 62543B5F
P 9874 5398
F 0 "Hole_MPU1" H 9974 5444 50  0000 L CNN
F 1 "M3" H 9974 5353 50  0000 L CNN
F 2 "MountingHole:MountingHole_3.2mm_M3" H 9874 5398 50  0001 C CNN
F 3 "~" H 9874 5398 50  0001 C CNN
	1    9874 5398
	1    0    0    -1  
$EndComp
$Comp
L Mechanical:MountingHole Hole_MPU2
U 1 1 62544743
P 9874 5598
F 0 "Hole_MPU2" H 9974 5644 50  0000 L CNN
F 1 "M3" H 9974 5553 50  0000 L CNN
F 2 "MountingHole:MountingHole_3.2mm_M3" H 9874 5598 50  0001 C CNN
F 3 "~" H 9874 5598 50  0001 C CNN
	1    9874 5598
	1    0    0    -1  
$EndComp
NoConn ~ 2450 1488
Text GLabel 9188 4308 0    50   Input ~ 0
3V3
$Comp
L Device:Battery_Cell BT2
U 1 1 625E75E8
P 3108 2726
F 0 "BT2" H 2888 2734 50  0000 L CNN
F 1 "CR2032" H 2784 2654 50  0000 L CNN
F 2 "Battery:BatteryHolder_Keystone_1058_1x2032" V 3108 2786 50  0001 C CNN
F 3 "~" V 3108 2786 50  0001 C CNN
	1    3108 2726
	1    0    0    -1  
$EndComp
Text GLabel 2450 3188 2    50   Input ~ 0
VB1
Wire Wire Line
	3108 2526 3108 2412
Wire Wire Line
	3108 2826 3108 2948
$Comp
L Device:C C4
U 1 1 625FCE8B
P 3382 2674
F 0 "C4" H 3497 2720 50  0000 L CNN
F 1 "12pF" H 3497 2629 50  0000 L CNN
F 2 "Capacitor_SMD:C_0805_2012Metric_Pad1.18x1.45mm_HandSolder" H 3420 2524 50  0001 C CNN
F 3 "~" H 3382 2674 50  0001 C CNN
	1    3382 2674
	1    0    0    -1  
$EndComp
Wire Wire Line
	3382 2524 3382 2412
Text GLabel 3686 2412 2    50   Input ~ 0
VB1
Wire Wire Line
	3108 2412 3382 2412
Wire Wire Line
	3108 2948 3382 2948
Wire Wire Line
	3382 2824 3382 2948
Wire Wire Line
	3686 2412 3382 2412
Connection ~ 3382 2412
$Comp
L Device:Antenna_Chip AE1
U 1 1 625EC7C9
P 5882 1312
F 0 "AE1" H 6020 1438 50  0000 L CNN
F 1 "Antenna_Chip" H 6016 1346 50  0000 L CNN
F 2 "Connector_Coaxial:U.FL_Hirose_U.FL-R-SMT-1_Vertical" H 5782 1487 50  0001 C CNN
F 3 "~" H 5782 1487 50  0001 C CNN
	1    5882 1312
	1    0    0    -1  
$EndComp
$Comp
L power:GND #PWR0101
U 1 1 625F5C3F
P 3108 3028
F 0 "#PWR0101" H 3108 2778 50  0001 C CNN
F 1 "GND" H 3108 2876 50  0000 C CNN
F 2 "" H 3108 3028 50  0001 C CNN
F 3 "" H 3108 3028 50  0001 C CNN
	1    3108 3028
	1    0    0    -1  
$EndComp
Wire Wire Line
	3108 3028 3108 2948
Connection ~ 3108 2948
Text GLabel 4386 3218 2    50   Input ~ 0
3V3
Wire Notes Line
	4080 988  4080 2566
Text Notes 5510 2508 0    197  ~ 0
RFM95
Wire Notes Line
	4080 988  6544 988 
Wire Notes Line
	6544 988  6544 2564
Wire Notes Line
	6544 2564 4080 2564
Text Notes 3004 1476 0    118  ~ 0
BLUEPILL
Wire Notes Line
	574  950  574  3348
Wire Notes Line
	574  3348 3964 3348
Wire Notes Line
	3964 3348 3964 950 
Wire Notes Line
	3964 950  574  950 
Text Notes 8520 4778 0    157  ~ 0
BME280
Text Notes 9780 6292 0    118  ~ 0
ACCEL + GYRO
Wire Notes Line
	9754 6326 9754 5032
Wire Notes Line
	9754 5032 11156 5032
Wire Notes Line
	11156 5032 11156 6326
Wire Notes Line
	11156 6326 9754 6326
Text Notes 4562 3706 0    157  ~ 0
FTDI
Wire Notes Line
	4128 2658 5050 2658
Wire Notes Line
	5050 2658 5050 3720
Wire Notes Line
	5050 3720 4128 3720
Wire Notes Line
	4128 3720 4128 2658
Text GLabel 1326 2888 0    50   Input ~ 0
B9-DIO0(1)
Text GLabel 1326 1288 0    50   Input ~ 0
B12-DOP_PED
Text GLabel 1326 1988 0    50   Input ~ 0
RELAY
Wire Wire Line
	2450 1288 2654 1288
Wire Wire Line
	2654 1288 2654 1334
Wire Wire Line
	2450 1388 2654 1388
$Comp
L power:GND #PWR0111
U 1 1 62EBC948
P 2740 1362
F 0 "#PWR0111" H 2740 1112 50  0001 C CNN
F 1 "GND" H 2740 1228 50  0000 C CNN
F 2 "" H 2740 1362 50  0001 C CNN
F 3 "" H 2740 1362 50  0001 C CNN
	1    2740 1362
	1    0    0    -1  
$EndComp
$Comp
L power:GND #PWR0112
U 1 1 62EC36A0
P 808 3148
F 0 "#PWR0112" H 808 2898 50  0001 C CNN
F 1 "GND" H 808 3014 50  0000 C CNN
F 2 "" H 808 3148 50  0001 C CNN
F 3 "" H 808 3148 50  0001 C CNN
	1    808  3148
	1    0    0    -1  
$EndComp
Wire Wire Line
	808  3148 808  3088
Wire Wire Line
	808  3088 1326 3088
$Comp
L power:GND #PWR0113
U 1 1 62ECDF68
P 11028 5318
F 0 "#PWR0113" H 11028 5068 50  0001 C CNN
F 1 "GND" H 11028 5184 50  0000 C CNN
F 2 "" H 11028 5318 50  0001 C CNN
F 3 "" H 11028 5318 50  0001 C CNN
	1    11028 5318
	1    0    0    -1  
$EndComp
Wire Wire Line
	10714 5440 10934 5440
Wire Wire Line
	10934 5440 10934 5254
Wire Wire Line
	10934 5254 11028 5254
Wire Wire Line
	11028 5254 11028 5318
$Comp
L power:GND #PWR0115
U 1 1 62EEDF96
P 5284 2378
F 0 "#PWR0115" H 5284 2128 50  0001 C CNN
F 1 "GND" H 5284 2244 50  0000 C CNN
F 2 "" H 5284 2378 50  0001 C CNN
F 3 "" H 5284 2378 50  0001 C CNN
	1    5284 2378
	1    0    0    -1  
$EndComp
$Comp
L power:GND #PWR0116
U 1 1 62EF3AC1
P 6064 1448
F 0 "#PWR0116" H 6064 1198 50  0001 C CNN
F 1 "GND" H 6064 1314 50  0000 C CNN
F 2 "" H 6064 1448 50  0001 C CNN
F 3 "" H 6064 1448 50  0001 C CNN
	1    6064 1448
	1    0    0    -1  
$EndComp
Wire Wire Line
	6064 1412 6064 1448
Wire Wire Line
	5982 1412 6064 1412
$Comp
L power:GND #PWR0118
U 1 1 62F14399
P 4458 3474
F 0 "#PWR0118" H 4458 3224 50  0001 C CNN
F 1 "GND" H 4458 3340 50  0000 C CNN
F 2 "" H 4458 3474 50  0001 C CNN
F 3 "" H 4458 3474 50  0001 C CNN
	1    4458 3474
	1    0    0    -1  
$EndComp
Wire Wire Line
	4458 3418 4386 3418
Wire Wire Line
	4458 3418 4458 3474
$Comp
L Device:LED_Small D3
U 1 1 62CE6BD8
P 1602 4566
F 0 "D3" V 1638 4736 50  0000 R CNN
F 1 "LED_Small" V 1552 5044 50  0000 R CNN
F 2 "LED_SMD:LED_0805_2012Metric_Pad1.15x1.40mm_HandSolder" V 1602 4566 50  0001 C CNN
F 3 "~" V 1602 4566 50  0001 C CNN
	1    1602 4566
	0    -1   -1   0   
$EndComp
$Comp
L Device:R_Small R7
U 1 1 62CE6BDE
P 1602 4312
F 0 "R7" H 1458 4358 50  0000 L CNN
F 1 "330" H 1402 4274 50  0000 L CNN
F 2 "Resistor_SMD:R_0805_2012Metric_Pad1.20x1.40mm_HandSolder" H 1602 4312 50  0001 C CNN
F 3 "~" H 1602 4312 50  0001 C CNN
	1    1602 4312
	1    0    0    -1  
$EndComp
Wire Wire Line
	1602 4466 1602 4412
$Comp
L Transistor_FET:2N7002 Q2
U 1 1 62CE6BE5
P 1742 5088
F 0 "Q2" H 1946 5134 50  0000 L CNN
F 1 "2N7002" H 1946 5043 50  0000 L CNN
F 2 "Package_TO_SOT_SMD:SOT-23" H 1942 5013 50  0001 L CIN
F 3 "https://www.onsemi.com/pub/Collateral/NDS7002A-D.PDF" H 1742 5088 50  0001 L CNN
	1    1742 5088
	1    0    0    -1  
$EndComp
$Comp
L Device:C_Small C7
U 1 1 62CE6BEB
P 1448 5340
F 0 "C7" V 1382 5370 50  0000 L CNN
F 1 "22nF" V 1562 5244 50  0000 L CNN
F 2 "Capacitor_SMD:C_0805_2012Metric_Pad1.18x1.45mm_HandSolder" H 1448 5340 50  0001 C CNN
F 3 "~" H 1448 5340 50  0001 C CNN
	1    1448 5340
	0    -1   1    0   
$EndComp
$Comp
L Device:R_Small R6
U 1 1 62CE6BF1
P 1282 5088
F 0 "R6" V 1210 5148 50  0000 C CNN
F 1 "1k" V 1208 5056 50  0000 C CNN
F 2 "Resistor_SMD:R_0805_2012Metric_Pad1.20x1.40mm_HandSolder" H 1282 5088 50  0001 C CNN
F 3 "~" H 1282 5088 50  0001 C CNN
	1    1282 5088
	0    1    1    0   
$EndComp
Wire Wire Line
	1382 5088 1542 5088
Wire Wire Line
	1548 5340 1842 5340
Wire Wire Line
	1842 5340 1842 5288
Wire Wire Line
	1348 5340 1106 5340
Wire Wire Line
	1106 5340 1106 5088
Wire Wire Line
	1106 5088 1182 5088
Connection ~ 1842 5340
$Comp
L Diode:1N4148WS D4
U 1 1 62CE6BFE
P 1842 4430
F 0 "D4" V 1738 4450 50  0000 L CNN
F 1 "1N4148WS" H 1654 4336 50  0000 L CNN
F 2 "Diode_SMD:D_SOD-323" H 1842 4255 50  0001 C CNN
F 3 "https://www.vishay.com/docs/85751/1n4148ws.pdf" H 1842 4430 50  0001 C CNN
	1    1842 4430
	0    1    1    0   
$EndComp
Wire Wire Line
	1842 4280 1842 4056
Wire Wire Line
	1842 4056 2228 4056
Wire Wire Line
	2228 4056 2228 4132
Wire Wire Line
	1602 4212 1602 4056
Wire Wire Line
	1602 4056 1842 4056
Connection ~ 1842 4056
Wire Wire Line
	1602 4666 1602 4822
Wire Wire Line
	1602 4822 1842 4822
Wire Wire Line
	2228 4822 2228 4732
Wire Wire Line
	1842 4580 1842 4822
Connection ~ 1842 4822
Wire Wire Line
	1842 4822 2228 4822
Wire Wire Line
	1842 4822 1842 4888
Wire Wire Line
	2728 4132 2952 4132
Wire Wire Line
	3046 4132 3046 4438
Wire Wire Line
	2528 4132 2528 4020
Wire Wire Line
	2528 4020 2872 4020
Text GLabel 1066 5088 0    50   Input ~ 0
RELAY
Wire Wire Line
	1066 5088 1106 5088
Connection ~ 1106 5088
Text GLabel 1550 4056 0    50   Input ~ 0
3V3
Wire Wire Line
	1550 4056 1602 4056
Connection ~ 1602 4056
Wire Wire Line
	1842 5340 1842 5410
$Comp
L power:GND #PWR0126
U 1 1 62CE6C31
P 1842 5410
F 0 "#PWR0126" H 1842 5160 50  0001 C CNN
F 1 "GND" H 1842 5258 50  0000 C CNN
F 2 "" H 1842 5410 50  0001 C CNN
F 3 "" H 1842 5410 50  0001 C CNN
	1    1842 5410
	1    0    0    -1  
$EndComp
$Comp
L Relay:FINDER-40.11-2016 K1
U 1 1 62BA9534
P 2428 4432
F 0 "K1" H 2036 5022 50  0000 L CNN
F 1 "FINDER-40.11-2016" H 2032 4914 50  0000 L CNN
F 2 "Relay_THT:Relay_SPDT_Schrack-RT1-16A-FormC_RM5mm" H 3568 4392 50  0001 C CNN
F 3 "https://www.finder-relais.net/de/finder-relais-serie-40.pdf" H 2428 4432 50  0001 C CNN
	1    2428 4432
	1    0    0    -1  
$EndComp
NoConn ~ 2450 2688
$Comp
L power:GND #PWR0106
U 1 1 62C228E0
P 9236 6070
F 0 "#PWR0106" H 9236 5820 50  0001 C CNN
F 1 "GND" H 9236 5918 50  0000 C CNN
F 2 "" H 9236 6070 50  0001 C CNN
F 3 "" H 9236 6070 50  0001 C CNN
	1    9236 6070
	1    0    0    -1  
$EndComp
$Comp
L power:GND #PWR0107
U 1 1 62C24C9F
P 9222 5446
F 0 "#PWR0107" H 9222 5196 50  0001 C CNN
F 1 "GND" H 9222 5294 50  0000 C CNN
F 2 "" H 9222 5446 50  0001 C CNN
F 3 "" H 9222 5446 50  0001 C CNN
	1    9222 5446
	1    0    0    -1  
$EndComp
$Comp
L power:GND #PWR0108
U 1 1 62C275E5
P 8912 4188
F 0 "#PWR0108" H 8912 3938 50  0001 C CNN
F 1 "GND" H 8912 4052 50  0000 C CNN
F 2 "" H 8912 4188 50  0001 C CNN
F 3 "" H 8912 4188 50  0001 C CNN
	1    8912 4188
	1    0    0    -1  
$EndComp
Wire Wire Line
	9188 4188 9188 4208
Wire Notes Line
	750  3732 3856 3732
Wire Notes Line
	3856 3732 3856 5650
Wire Notes Line
	3856 5650 750  5650
Wire Notes Line
	750  5650 750  3732
Text GLabel 9284 5326 0    50   Input ~ 0
5V
Text GLabel 9316 5950 0    50   Input ~ 0
5V
Text Notes 8550 4988 0    79   ~ 0
DOPPLER SENSORS
Wire Notes Line
	9704 4862 9704 6332
Text Notes 9014 3828 0    157  ~ 0
SENSORS
Text Notes 1352 3656 0    157  ~ 0
LIGHT ACTIVATION
Text Notes 4894 872  0    157  ~ 0
COMM. 1
Text Notes 1302 888  0    157  ~ 0
MCU - LIGHT
Wire Wire Line
	8912 4188 9188 4188
Wire Notes Line
	8534 3998 8534 4786
Wire Notes Line
	8534 4786 9692 4786
Wire Notes Line
	9692 4786 9692 3998
Wire Notes Line
	9692 3998 8532 3998
Text GLabel 9316 5850 0    50   Input ~ 0
B11-TX(DOP_CAR)
Text GLabel 9284 5226 0    50   Input ~ 0
B12-DOP_PED
Wire Notes Line
	8494 4862 8494 6332
Wire Notes Line
	8494 4862 9704 4862
Wire Notes Line
	8494 6332 9704 6332
$Comp
L RF_Module:RFM95W-868S2 U1
U 1 1 62510147
P 5282 1712
F 0 "U1" H 5030 2386 50  0000 C CNN
F 1 "RFM95W-868S2" H 5280 2310 50  0000 C CNN
F 2 "RF_Module:HOPERF_RFM9XW_SMD" H 1982 3362 50  0001 C CNN
F 3 "https://www.hoperf.com/data/upload/portal/20181127/5bfcbea20e9ef.pdf" H 1982 3362 50  0001 C CNN
	1    5282 1712
	1    0    0    -1  
$EndComp
Wire Wire Line
	5182 2312 5182 2378
Wire Wire Line
	5182 2378 5284 2378
Wire Wire Line
	5284 2378 5382 2378
Wire Wire Line
	5382 2378 5382 2312
Connection ~ 5284 2378
Wire Wire Line
	5282 2312 5282 2378
Wire Wire Line
	5282 2378 5284 2378
NoConn ~ 10714 6040
NoConn ~ 1326 1688
Text GLabel 1326 1888 0    50   Input ~ 0
A10-TX(FTDI)(1)
NoConn ~ 1326 2788
NoConn ~ 2450 1788
NoConn ~ 2450 1888
NoConn ~ 1326 2088
Wire Wire Line
	9222 5446 9222 5426
Wire Wire Line
	9222 5426 9284 5426
Wire Wire Line
	9316 6050 9236 6050
Wire Wire Line
	9236 6050 9236 6070
Wire Wire Line
	5282 1212 5282 1192
Wire Wire Line
	5282 1192 5316 1192
Wire Notes Line
	1734 7182 1734 6188
Text Notes 1754 6370 0    118  ~ 0
BUCK 5V
Wire Wire Line
	2848 6532 2878 6532
Wire Wire Line
	2848 6706 2848 6532
Wire Wire Line
	2426 6970 2772 6970
Text Notes 2670 6632 0    50   ~ 0
+5V
Text GLabel 2878 6532 2    50   Input ~ 0
5V
Wire Wire Line
	2772 6706 2848 6706
$Comp
L DFRobot:DFR0571 BU1
U 1 1 62C8447B
P 2422 6756
F 0 "BU1" H 2422 7071 50  0000 C CNN
F 1 "DFR0571" H 2422 6980 50  0000 C CNN
F 2 "DFRobot:DFR0571" H 2472 6656 50  0001 C CNN
F 3 "" H 2472 6656 50  0001 C CNN
	1    2422 6756
	-1   0    0    -1  
$EndComp
Connection ~ 2426 6970
Wire Wire Line
	2072 6970 2426 6970
$Comp
L power:GND #PWR0104
U 1 1 62C1DDDF
P 2426 6970
F 0 "#PWR0104" H 2426 6720 50  0001 C CNN
F 1 "GND" H 2426 6818 50  0000 C CNN
F 2 "" H 2426 6970 50  0001 C CNN
F 3 "" H 2426 6970 50  0001 C CNN
	1    2426 6970
	1    0    0    -1  
$EndComp
Wire Wire Line
	1958 6606 1958 6706
Wire Wire Line
	2072 6806 2072 6970
Wire Wire Line
	2772 6970 2772 6806
Text Notes 752  6118 0    197  ~ 0
FEED
$Comp
L power:+12V #PWR0102
U 1 1 62C5F221
P 1958 6606
F 0 "#PWR0102" H 1958 6456 50  0001 C CNN
F 1 "+12V" H 1973 6779 50  0000 C CNN
F 2 "" H 1958 6606 50  0001 C CNN
F 3 "" H 1958 6606 50  0001 C CNN
	1    1958 6606
	1    0    0    -1  
$EndComp
$Comp
L Connector:Conn_01x02_Female J3
U 1 1 6369E8DA
P 1380 6614
F 0 "J3" H 1298 6786 50  0000 L CNN
F 1 "Conn.Bat.12V" H 1118 6714 50  0000 L CNN
F 2 "Connector_Phoenix_MSTB:PhoenixContact_MSTBA_2,5_2-G-5,08_1x02_P5.08mm_Horizontal" H 1380 6614 50  0001 C CNN
F 3 "~" H 1380 6614 50  0001 C CNN
	1    1380 6614
	1    0    0    -1  
$EndComp
$Comp
L power:+12V #PWR0105
U 1 1 636AB9CC
P 754 6548
F 0 "#PWR0105" H 754 6398 50  0001 C CNN
F 1 "+12V" H 768 6698 50  0000 C CNN
F 2 "" H 754 6548 50  0001 C CNN
F 3 "" H 754 6548 50  0001 C CNN
	1    754  6548
	1    0    0    -1  
$EndComp
$Comp
L power:GND #PWR0109
U 1 1 636AE791
P 1102 6756
F 0 "#PWR0109" H 1102 6506 50  0001 C CNN
F 1 "GND" H 1098 6624 50  0000 C CNN
F 2 "" H 1102 6756 50  0001 C CNN
F 3 "" H 1102 6756 50  0001 C CNN
	1    1102 6756
	1    0    0    -1  
$EndComp
Text Notes 656  6358 0    118  ~ 0
CONN. BAT.
Wire Notes Line
	658  6190 1694 6190
Wire Notes Line
	1694 6190 1694 6930
Wire Notes Line
	1694 6930 658  6930
Wire Notes Line
	658  6930 658  6190
$Comp
L Connector:Conn_01x20_Female J7
U 1 1 63A11C1E
P 8646 2216
F 0 "J7" H 7796 3366 50  0000 L CNN
F 1 "BLUEPILL_A9-RX(FTDI)(2)-3V3_ESQ_01x20" H 7796 3266 50  0000 L CNN
F 2 "Connector_PinHeader_2.54mm:PinHeader_1x20_P2.54mm_Vertical" H 8646 2216 50  0001 C CNN
F 3 "~" H 8646 2216 50  0001 C CNN
	1    8646 2216
	1    0    0    -1  
$EndComp
$Comp
L Connector:Conn_01x20_Female J8
U 1 1 63A11C24
P 9370 2216
F 0 "J8" H 9600 3358 50  0000 L CNN
F 1 "BLUEPILL_GND-VB_DIR_01x20" H 8570 3266 50  0000 L CNN
F 2 "Connector_PinHeader_2.54mm:PinHeader_1x20_P2.54mm_Vertical" H 9370 2216 50  0001 C CNN
F 3 "~" H 9370 2216 50  0001 C CNN
	1    9370 2216
	-1   0    0    -1  
$EndComp
Text GLabel 8446 1816 0    50   Input ~ 0
A9-RX(FTDI)(2)
Text GLabel 8446 2616 0    50   Input ~ 0
B6-SCL
Text GLabel 8446 2716 0    50   Input ~ 0
B7-SDA
Text GLabel 9570 1716 2    50   Input ~ 0
B11-TX(DOP_CAR)
NoConn ~ 8446 1416
NoConn ~ 8446 1516
NoConn ~ 8446 1616
NoConn ~ 8446 2216
NoConn ~ 8446 2316
NoConn ~ 8446 2416
NoConn ~ 9570 1616
Text GLabel 9570 2416 2    50   Input ~ 0
A4-NSS(2)
Text GLabel 9570 2316 2    50   Input ~ 0
A5-SCK(2)
Text GLabel 9570 2216 2    50   Input ~ 0
A6-MISO(2)
Text GLabel 9570 2116 2    50   Input ~ 0
A7-MOSI(2)
NoConn ~ 9570 2816
NoConn ~ 9570 2916
NoConn ~ 9570 3016
NoConn ~ 9570 3116
Text GLabel 9570 2016 2    50   Input ~ 0
B0-LORA_RST(2)
Text GLabel 8446 3016 0    50   Input ~ 0
5V
NoConn ~ 9570 1516
$Comp
L Device:Battery_Cell BT1
U 1 1 63A11C40
P 10228 2754
F 0 "BT1" H 9976 2856 50  0000 L CNN
F 1 "CR2032" H 9824 2750 50  0000 L CNN
F 2 "Battery:BatteryHolder_Keystone_1058_1x2032" V 10228 2814 50  0001 C CNN
F 3 "~" V 10228 2814 50  0001 C CNN
	1    10228 2754
	1    0    0    -1  
$EndComp
Text GLabel 9570 3216 2    50   Input ~ 0
VB2
Wire Wire Line
	10228 2554 10228 2440
Wire Wire Line
	10228 2854 10228 2976
$Comp
L Device:C C1
U 1 1 63A11C49
P 10502 2702
F 0 "C1" H 10617 2748 50  0000 L CNN
F 1 "12pF" H 10617 2657 50  0000 L CNN
F 2 "Capacitor_SMD:C_0805_2012Metric_Pad1.18x1.45mm_HandSolder" H 10540 2552 50  0001 C CNN
F 3 "~" H 10502 2702 50  0001 C CNN
	1    10502 2702
	1    0    0    -1  
$EndComp
Wire Wire Line
	10502 2552 10502 2440
Text GLabel 10806 2440 2    50   Input ~ 0
VB2
Wire Wire Line
	10228 2440 10502 2440
Wire Wire Line
	10228 2976 10502 2976
Wire Wire Line
	10502 2852 10502 2976
Wire Wire Line
	10806 2440 10502 2440
Connection ~ 10502 2440
$Comp
L power:GND #PWR0103
U 1 1 63A11C56
P 10228 3056
F 0 "#PWR0103" H 10228 2806 50  0001 C CNN
F 1 "GND" H 10228 2904 50  0000 C CNN
F 2 "" H 10228 3056 50  0001 C CNN
F 3 "" H 10228 3056 50  0001 C CNN
	1    10228 3056
	1    0    0    -1  
$EndComp
Wire Wire Line
	10228 3056 10228 2976
Connection ~ 10228 2976
NoConn ~ 9570 2616
NoConn ~ 9570 2516
Text Notes 10124 1504 0    118  ~ 0
BLUEPILL
Wire Notes Line
	7694 978  7694 3376
Wire Notes Line
	7694 3376 11084 3376
Wire Notes Line
	11084 3376 11084 978 
Wire Notes Line
	11084 978  7694 978 
Text GLabel 8446 2516 0    50   Input ~ 0
B5-DIO1(2)
Text GLabel 8446 2916 0    50   Input ~ 0
B9-DIO0(2)
Wire Wire Line
	9570 1316 9774 1316
Wire Wire Line
	9774 1316 9774 1416
Wire Wire Line
	9570 1416 9774 1416
$Comp
L power:GND #PWR0110
U 1 1 63A11C6D
P 9774 1476
F 0 "#PWR0110" H 9774 1226 50  0001 C CNN
F 1 "GND" H 9774 1342 50  0000 C CNN
F 2 "" H 9774 1476 50  0001 C CNN
F 3 "" H 9774 1476 50  0001 C CNN
	1    9774 1476
	1    0    0    -1  
$EndComp
Wire Wire Line
	9774 1476 9774 1416
Connection ~ 9774 1416
$Comp
L power:GND #PWR0114
U 1 1 63A11C75
P 7928 3176
F 0 "#PWR0114" H 7928 2926 50  0001 C CNN
F 1 "GND" H 7928 3042 50  0000 C CNN
F 2 "" H 7928 3176 50  0001 C CNN
F 3 "" H 7928 3176 50  0001 C CNN
	1    7928 3176
	1    0    0    -1  
$EndComp
Wire Wire Line
	7928 3176 7928 3116
Wire Wire Line
	7928 3116 8446 3116
NoConn ~ 9570 2716
Text Notes 8398 878  0    157  ~ 0
MCU - SENSORS
NoConn ~ 8446 1716
Text GLabel 8446 1916 0    50   Input ~ 0
A10-TX(FTDI)(2)
NoConn ~ 8446 2816
NoConn ~ 9570 1816
NoConn ~ 8446 2116
NoConn ~ 1326 2588
NoConn ~ 1326 2688
NoConn ~ 8446 2016
Text GLabel 6514 5464 0    50   Input ~ 0
A4-NSS(2)
Text GLabel 6514 5164 0    50   Input ~ 0
A5-SCK(2)
Text GLabel 6514 5364 0    50   Input ~ 0
A6-MISO(2)
Text GLabel 6514 5264 0    50   Input ~ 0
A7-MOSI(2)
Text GLabel 7048 4944 2    50   Input ~ 0
3V3
Text GLabel 7514 5764 2    50   Input ~ 0
B5-DIO1(2)
Text GLabel 7514 5864 2    50   Input ~ 0
B9-DIO0(2)
Text GLabel 6514 5664 0    50   Input ~ 0
B0-LORA_RST(2)
NoConn ~ 7514 5664
NoConn ~ 7514 5564
NoConn ~ 7514 5464
NoConn ~ 7514 5364
$Comp
L Device:Antenna_Chip AE2
U 1 1 63A451F8
P 7614 5064
F 0 "AE2" H 7752 5190 50  0000 L CNN
F 1 "Antenna_Chip" H 7748 5098 50  0000 L CNN
F 2 "Connector_Coaxial:U.FL_Hirose_U.FL-R-SMT-1_Vertical" H 7514 5239 50  0001 C CNN
F 3 "~" H 7514 5239 50  0001 C CNN
	1    7614 5064
	1    0    0    -1  
$EndComp
Wire Notes Line
	5812 4740 5812 6318
Text Notes 7242 6260 0    197  ~ 0
RFM95
Wire Notes Line
	5812 4740 8276 4740
Wire Notes Line
	8276 4740 8276 6316
Wire Notes Line
	8276 6316 5812 6316
$Comp
L power:GND #PWR0117
U 1 1 63A45203
P 7016 6130
F 0 "#PWR0117" H 7016 5880 50  0001 C CNN
F 1 "GND" H 7016 5996 50  0000 C CNN
F 2 "" H 7016 6130 50  0001 C CNN
F 3 "" H 7016 6130 50  0001 C CNN
	1    7016 6130
	1    0    0    -1  
$EndComp
$Comp
L power:GND #PWR0119
U 1 1 63A45209
P 7796 5200
F 0 "#PWR0119" H 7796 4950 50  0001 C CNN
F 1 "GND" H 7796 5066 50  0000 C CNN
F 2 "" H 7796 5200 50  0001 C CNN
F 3 "" H 7796 5200 50  0001 C CNN
	1    7796 5200
	1    0    0    -1  
$EndComp
Wire Wire Line
	7796 5164 7796 5200
Wire Wire Line
	7714 5164 7796 5164
$Comp
L RF_Module:RFM95W-868S2 U2
U 1 1 63A45211
P 7014 5464
F 0 "U2" H 6762 6138 50  0000 C CNN
F 1 "RFM95W-868S2" H 7012 6062 50  0000 C CNN
F 2 "RF_Module:HOPERF_RFM9XW_SMD" H 3714 7114 50  0001 C CNN
F 3 "https://www.hoperf.com/data/upload/portal/20181127/5bfcbea20e9ef.pdf" H 3714 7114 50  0001 C CNN
	1    7014 5464
	1    0    0    -1  
$EndComp
Wire Wire Line
	6914 6064 6914 6130
Wire Wire Line
	6914 6130 7016 6130
Wire Wire Line
	7016 6130 7114 6130
Wire Wire Line
	7114 6130 7114 6064
Connection ~ 7016 6130
Wire Wire Line
	7014 6064 7014 6130
Wire Wire Line
	7014 6130 7016 6130
Wire Wire Line
	7014 4964 7014 4944
Wire Wire Line
	7014 4944 7048 4944
$Comp
L Connector:Conn_01x06_Female J5
U 1 1 63A4AA46
P 6764 3072
F 0 "J5" H 6734 3470 50  0000 C CNN
F 1 "FTDI_DTR-GND_01x06" H 6372 3382 50  0000 C CNN
F 2 "Connector_PinSocket_2.54mm:PinSocket_1x06_P2.54mm_Vertical" H 6764 3072 50  0001 C CNN
F 3 "~" H 6764 3072 50  0001 C CNN
	1    6764 3072
	-1   0    0    -1  
$EndComp
Text GLabel 6964 2972 2    50   Input ~ 0
A9-RX(FTDI)(2)
Text GLabel 6964 3072 2    50   Input ~ 0
A10-TX(FTDI)(2)
NoConn ~ 6964 3272
NoConn ~ 6964 2872
Text GLabel 6964 3172 2    50   Input ~ 0
3V3
Text Notes 7140 3660 0    157  ~ 0
FTDI
Wire Notes Line
	6706 2612 7628 2612
Wire Notes Line
	7628 2612 7628 3674
Wire Notes Line
	7628 3674 6706 3674
Wire Notes Line
	6706 3674 6706 2612
$Comp
L power:GND #PWR0120
U 1 1 63A4AA56
P 7036 3428
F 0 "#PWR0120" H 7036 3178 50  0001 C CNN
F 1 "GND" H 7036 3294 50  0000 C CNN
F 2 "" H 7036 3428 50  0001 C CNN
F 3 "" H 7036 3428 50  0001 C CNN
	1    7036 3428
	1    0    0    -1  
$EndComp
Wire Wire Line
	7036 3372 6964 3372
Wire Wire Line
	7036 3372 7036 3428
$Comp
L Connector:Conn_01x06_Female J10
U 1 1 63A50625
P 9796 4394
F 0 "J10" H 9748 4796 50  0000 C CNN
F 1 "TSL2591_VIN-INT_01x06" H 9350 4706 50  0000 C CNN
F 2 "Connector_JST:JST_XH_B6B-XH-A_1x06_P2.50mm_Vertical" H 9796 4394 50  0001 C CNN
F 3 "~" H 9796 4394 50  0001 C CNN
	1    9796 4394
	-1   0    0    -1  
$EndComp
Text GLabel 9996 4494 2    50   Input ~ 0
B6-SCL
Text GLabel 9996 4594 2    50   Input ~ 0
B7-SDA
Text GLabel 9996 4194 2    50   Input ~ 0
3V3
$Comp
L power:GND #PWR0121
U 1 1 63A61D91
P 10490 4468
F 0 "#PWR0121" H 10490 4218 50  0001 C CNN
F 1 "GND" H 10490 4334 50  0000 C CNN
F 2 "" H 10490 4468 50  0001 C CNN
F 3 "" H 10490 4468 50  0001 C CNN
	1    10490 4468
	1    0    0    -1  
$EndComp
Wire Wire Line
	9996 4394 10490 4394
Wire Wire Line
	10490 4394 10490 4468
NoConn ~ 9996 4694
NoConn ~ 9996 4294
Text Notes 9784 4922 0    118  ~ 0
TSL2591
Wire Notes Line
	10736 3942 10736 4964
Wire Notes Line
	10736 4964 9768 4964
Wire Notes Line
	9768 4964 9768 3942
Wire Notes Line
	9768 3942 10736 3942
$Comp
L Device:Fuse F1
U 1 1 63B7415C
P 974 6614
F 0 "F1" V 836 6612 50  0000 C CNN
F 1 "Fuse" V 894 6616 50  0000 C CNN
F 2 "Fuse:Fuseholder_Cylinder-5x20mm_Stelvio-Kontek_PTF78_Horizontal_Open" V 904 6614 50  0001 C CNN
F 3 "~" H 974 6614 50  0001 C CNN
	1    974  6614
	0    1    1    0   
$EndComp
Text GLabel 4154 6644 2    50   Input ~ 0
3V3
Text Notes 6636 4666 0    157  ~ 0
COMM. 2
$Comp
L Mechanical:MountingHole H1
U 1 1 63B5E31C
P 5760 6686
F 0 "H1" H 5860 6732 50  0000 L CNN
F 1 "MountingHole" H 5860 6641 50  0000 L CNN
F 2 "MountingHole:MountingHole_3.2mm_M3_Pad_Via" H 5760 6686 50  0001 C CNN
F 3 "~" H 5760 6686 50  0001 C CNN
	1    5760 6686
	1    0    0    -1  
$EndComp
$Comp
L Mechanical:MountingHole H2
U 1 1 63B5EF07
P 5766 6886
F 0 "H2" H 5866 6932 50  0000 L CNN
F 1 "MountingHole" H 5866 6841 50  0000 L CNN
F 2 "MountingHole:MountingHole_3.2mm_M3_Pad_Via" H 5766 6886 50  0001 C CNN
F 3 "~" H 5766 6886 50  0001 C CNN
	1    5766 6886
	1    0    0    -1  
$EndComp
$Comp
L Mechanical:MountingHole H3
U 1 1 63B637F0
P 5768 7074
F 0 "H3" H 5868 7120 50  0000 L CNN
F 1 "MountingHole" H 5868 7029 50  0000 L CNN
F 2 "MountingHole:MountingHole_3.2mm_M3_Pad_Via" H 5768 7074 50  0001 C CNN
F 3 "~" H 5768 7074 50  0001 C CNN
	1    5768 7074
	1    0    0    -1  
$EndComp
$Comp
L Mechanical:MountingHole H4
U 1 1 63B6806C
P 5772 7268
F 0 "H4" H 5872 7314 50  0000 L CNN
F 1 "MountingHole" H 5872 7223 50  0000 L CNN
F 2 "MountingHole:MountingHole_3.2mm_M3_Pad_Via" H 5772 7268 50  0001 C CNN
F 3 "~" H 5772 7268 50  0001 C CNN
	1    5772 7268
	1    0    0    -1  
$EndComp
Wire Wire Line
	1180 6614 1124 6614
Wire Wire Line
	1102 6756 1102 6714
Wire Wire Line
	1102 6714 1180 6714
Wire Wire Line
	754  6548 754  6614
Wire Wire Line
	754  6614 824  6614
Wire Wire Line
	1958 6706 2072 6706
Wire Notes Line
	1734 6188 3072 6188
Wire Notes Line
	3072 6188 3072 7182
Wire Notes Line
	3072 7182 1734 7182
$Comp
L Connector:Conn_01x20_Female J4
U 1 1 624D777F
P 1526 2188
F 0 "J4" H 676 3338 50  0000 L CNN
F 1 "BLUEPILL_B12-3V3_ESQ_01x20" H 676 3238 50  0000 L CNN
F 2 "Connector_PinHeader_2.54mm:PinHeader_1x20_P2.54mm_Vertical" H 1526 2188 50  0001 C CNN
F 3 "~" H 1526 2188 50  0001 C CNN
	1    1526 2188
	1    0    0    -1  
$EndComp
Text GLabel 1326 3188 0    50   Input ~ 0
3V3
Text GLabel 8446 3216 0    50   Input ~ 0
3V3
NoConn ~ 5782 2012
NoConn ~ 1326 2488
Text GLabel 3370 6644 0    50   Input ~ 0
5V
$Comp
L Regulator_Linear:AMS1117-3.3 U3
U 1 1 63BDA97B
P 3766 6644
F 0 "U3" H 3766 6886 50  0000 C CNN
F 1 "AMS1117-3.3" H 3766 6795 50  0000 C CNN
F 2 "Package_TO_SOT_SMD:SOT-223-3_TabPin2" H 3766 6844 50  0001 C CNN
F 3 "http://www.advanced-monolithic.com/pdf/ds1117.pdf" H 3866 6394 50  0001 C CNN
	1    3766 6644
	1    0    0    -1  
$EndComp
$Comp
L Device:C_Small C2
U 1 1 63BE7400
P 3408 6810
F 0 "C2" H 3258 6748 50  0000 L CNN
F 1 "22uF" H 3196 6912 50  0000 L CNN
F 2 "Capacitor_SMD:C_0805_2012Metric_Pad1.18x1.45mm_HandSolder" H 3408 6810 50  0001 C CNN
F 3 "~" H 3408 6810 50  0001 C CNN
	1    3408 6810
	1    0    0    1   
$EndComp
Wire Wire Line
	3370 6644 3408 6644
Wire Wire Line
	4154 6644 4112 6644
Wire Wire Line
	3408 6710 3408 6644
Connection ~ 3408 6644
Wire Wire Line
	3408 6644 3466 6644
$Comp
L Device:C_Small C3
U 1 1 63BFB667
P 4112 6804
F 0 "C3" H 4174 6748 50  0000 L CNN
F 1 "22uF" H 4152 6900 50  0000 L CNN
F 2 "Capacitor_SMD:C_0805_2012Metric_Pad1.18x1.45mm_HandSolder" H 4112 6804 50  0001 C CNN
F 3 "~" H 4112 6804 50  0001 C CNN
	1    4112 6804
	1    0    0    1   
$EndComp
Wire Wire Line
	4112 6704 4112 6644
Connection ~ 4112 6644
Wire Wire Line
	4112 6644 4066 6644
Wire Wire Line
	4112 6904 4112 6996
Wire Wire Line
	4112 6996 3766 6996
Wire Wire Line
	3408 6996 3408 6910
Wire Wire Line
	3766 6944 3766 6996
Connection ~ 3766 6996
Wire Wire Line
	3766 6996 3408 6996
$Comp
L power:GND #PWR0122
U 1 1 63C0E9A6
P 3766 6996
F 0 "#PWR0122" H 3766 6746 50  0001 C CNN
F 1 "GND" H 3766 6856 50  0000 C CNN
F 2 "" H 3766 6996 50  0001 C CNN
F 3 "" H 3766 6996 50  0001 C CNN
	1    3766 6996
	1    0    0    -1  
$EndComp
Wire Notes Line
	3160 7182 3160 6326
Wire Notes Line
	3160 6326 4388 6326
Wire Notes Line
	4388 6326 4388 7182
Wire Notes Line
	4388 7182 3160 7182
$Comp
L Connector:Conn_01x03_Female J11
U 1 1 63CC98A9
P 9484 5326
F 0 "J11" H 9418 5524 50  0000 L CNN
F 1 "PED" H 9362 5604 50  0000 L CNN
F 2 "Connector_JST:JST_XH_B3B-XH-A_1x03_P2.50mm_Vertical" H 9484 5326 50  0001 C CNN
F 3 "~" H 9484 5326 50  0001 C CNN
	1    9484 5326
	1    0    0    -1  
$EndComp
$Comp
L Connector:Conn_01x03_Female J12
U 1 1 63CCB2A1
P 9516 5950
F 0 "J12" H 9446 6132 50  0000 L CNN
F 1 "CAR" H 9388 6210 50  0000 L CNN
F 2 "Connector_JST:JST_XH_B3B-XH-A_1x03_P2.50mm_Vertical" H 9516 5950 50  0001 C CNN
F 3 "~" H 9516 5950 50  0001 C CNN
	1    9516 5950
	1    0    0    -1  
$EndComp
Wire Wire Line
	2872 4020 2872 4826
Connection ~ 2872 4020
Wire Wire Line
	2872 4020 3184 4020
Wire Wire Line
	2952 4132 2952 4926
Connection ~ 2952 4132
Wire Wire Line
	2952 4132 3046 4132
Text GLabel 8446 1316 0    50   Input ~ 0
B12-DOP_PED
Text GLabel 9570 1916 2    50   Input ~ 0
B1-LED_RFM95
Text GLabel 5954 5804 2    50   Input ~ 0
B1-LED_RFM95
$Comp
L Device:LED_Small D1
U 1 1 64127CEB
P 6160 6108
F 0 "D1" H 6234 5962 50  0000 R CNN
F 1 "LED_Small" H 6234 6030 50  0000 R CNN
F 2 "LED_SMD:LED_0805_2012Metric_Pad1.15x1.40mm_HandSolder" V 6160 6108 50  0001 C CNN
F 3 "~" V 6160 6108 50  0001 C CNN
	1    6160 6108
	-1   0    0    1   
$EndComp
$Comp
L Device:R_Small R1
U 1 1 64127CF1
P 5894 5992
F 0 "R1" H 5926 6054 50  0000 L CNN
F 1 "470" H 5930 5984 50  0000 L CNN
F 2 "Resistor_SMD:R_0805_2012Metric_Pad1.20x1.40mm_HandSolder" H 5894 5992 50  0001 C CNN
F 3 "~" H 5894 5992 50  0001 C CNN
	1    5894 5992
	1    0    0    -1  
$EndComp
Wire Wire Line
	5894 5892 5894 5804
Wire Wire Line
	5894 5804 5954 5804
$Comp
L power:GND #PWR0123
U 1 1 6413C780
P 6340 6142
F 0 "#PWR0123" H 6340 5892 50  0001 C CNN
F 1 "GND" H 6340 6008 50  0000 C CNN
F 2 "" H 6340 6142 50  0001 C CNN
F 3 "" H 6340 6142 50  0001 C CNN
	1    6340 6142
	1    0    0    -1  
$EndComp
Wire Wire Line
	6260 6108 6340 6108
Wire Wire Line
	6340 6108 6340 6142
Wire Wire Line
	6060 6108 5894 6108
Wire Wire Line
	5894 6092 5894 6108
Wire Wire Line
	3020 4732 3020 5026
Wire Wire Line
	3020 4732 3046 4732
Wire Wire Line
	2628 4732 3020 4732
Connection ~ 3020 4732
Text Notes 2470 5586 0    236  ~ 0
STROBO
Wire Wire Line
	3046 4732 3046 4538
Wire Wire Line
	3046 4438 3348 4438
Wire Wire Line
	3184 4338 3348 4338
Wire Wire Line
	3046 4538 3114 4538
Text Notes 3180 4538 0    50   ~ 0
COM
Text Notes 3240 4436 0    50   ~ 0
NO
Text Notes 3236 4338 0    50   ~ 0
NC
Wire Wire Line
	3184 4020 3184 4338
Wire Wire Line
	2872 4826 3356 4826
Wire Wire Line
	2952 4926 3356 4926
Wire Wire Line
	3020 5026 3356 5026
Text Notes 3252 4822 0    50   ~ 0
NC
Text Notes 3252 4924 0    50   ~ 0
NO
Text Notes 3198 5022 0    50   ~ 0
COM
$Comp
L Connector_Generic:Conn_01x03 J13
U 1 1 63BD8DFA
P 3556 4926
F 0 "J13" H 3554 5136 50  0000 C CNN
F 1 "STROBO 3" H 3564 5226 50  0000 C CNN
F 2 "Connector_Phoenix_MSTB:PhoenixContact_MSTBVA_2,5_3-G-5,08_1x03_P5.08mm_Vertical" H 3556 4926 50  0001 C CNN
F 3 "~" H 3556 4926 50  0001 C CNN
	1    3556 4926
	1    0    0    1   
$EndComp
$Comp
L Connector_Generic:Conn_01x03 J14
U 1 1 62CE6C11
P 3546 4062
F 0 "J14" H 3556 3786 50  0000 C CNN
F 1 "STROBO 1" H 3586 3862 50  0000 C CNN
F 2 "Connector_Phoenix_MSTB:PhoenixContact_MSTBVA_2,5_3-G-5,08_1x03_P5.08mm_Vertical" H 3546 4062 50  0001 C CNN
F 3 "~" H 3546 4062 50  0001 C CNN
	1    3546 4062
	1    0    0    1   
$EndComp
$Comp
L Connector_Generic:Conn_01x03 J15
U 1 1 6442ECA8
P 3548 4438
F 0 "J15" H 3550 4640 50  0000 C CNN
F 1 "STROBO 2" H 3546 4720 50  0000 C CNN
F 2 "Connector_Phoenix_MSTB:PhoenixContact_MSTBVA_2,5_3-G-5,08_1x03_P5.08mm_Vertical" H 3548 4438 50  0001 C CNN
F 3 "~" H 3548 4438 50  0001 C CNN
	1    3548 4438
	1    0    0    1   
$EndComp
Text Notes 3226 3952 0    50   ~ 0
NC
Text Notes 3224 4058 0    50   ~ 0
NO
Text Notes 3188 4150 0    50   ~ 0
COM
Wire Wire Line
	3184 4020 3184 3962
Wire Wire Line
	3184 3962 3346 3962
Connection ~ 3184 4020
Wire Wire Line
	3046 4132 3118 4132
Wire Wire Line
	3118 4132 3118 4062
Wire Wire Line
	3118 4062 3346 4062
Connection ~ 3046 4132
Wire Wire Line
	3346 4162 3114 4162
Wire Wire Line
	3114 4162 3114 4538
Connection ~ 3114 4538
Wire Wire Line
	3114 4538 3348 4538
$Comp
L Connector:Conn_01x03_Female J17
U 1 1 644898CE
P 4716 4100
F 0 "J17" H 4372 4286 50  0000 L CNN
F 1 "555 - 5V" H 4316 4350 50  0000 L CNN
F 2 "Connector_JST:JST_XH_B3B-XH-A_1x03_P2.50mm_Vertical" H 4716 4100 50  0001 C CNN
F 3 "~" H 4716 4100 50  0001 C CNN
	1    4716 4100
	1    0    0    -1  
$EndComp
$Comp
L Connector:Conn_01x03_Female J16
U 1 1 6448FF08
P 4674 4582
F 0 "J16" H 4398 4764 50  0000 L CNN
F 1 "555 - 3V3" H 4328 4828 50  0000 L CNN
F 2 "Connector_JST:JST_XH_B3B-XH-A_1x03_P2.50mm_Vertical" H 4674 4582 50  0001 C CNN
F 3 "~" H 4674 4582 50  0001 C CNN
	1    4674 4582
	1    0    0    -1  
$EndComp
Text GLabel 4516 4000 0    50   Input ~ 0
5V
Text GLabel 4474 4482 0    50   Input ~ 0
3V3
Text GLabel 2450 2588 2    50   Input ~ 0
A2-RX(555)
Text GLabel 2450 2488 2    50   Input ~ 0
A3-TX(555)
Text GLabel 4474 4582 0    50   Input ~ 0
A2-RX(555)
Text GLabel 4474 4682 0    50   Input ~ 0
A3-TX(555)
Text GLabel 1326 2288 0    50   Input ~ 0
B3-RX(555)
Text GLabel 1326 2388 0    50   Input ~ 0
B4-TX(555)
Wire Wire Line
	2740 1362 2740 1334
Wire Wire Line
	2740 1334 2654 1334
Connection ~ 2654 1334
Wire Wire Line
	2654 1334 2654 1388
NoConn ~ 2450 1588
NoConn ~ 2450 1688
Text GLabel 4516 4100 0    50   Input ~ 0
B3-RX(555)
Text GLabel 4516 4200 0    50   Input ~ 0
B4-TX(555)
Wire Notes Line
	4812 3784 4812 5086
Wire Notes Line
	4812 3784 3948 3784
Wire Notes Line
	3948 3784 3948 5086
Wire Notes Line
	3948 5086 4812 5086
Text Notes 4228 5044 0    197  ~ 0
555
$EndSCHEMATC
