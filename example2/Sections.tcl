# --- 单位已转换为 (kN, m, s, 吨) ---
# --- 截面定义 (RCRectSectionOne/BeamOne/BeamTwo) 和 Aggregator 编号 (24-45) 均来自您的原始版本 ---
# --- 几何尺寸 (h, b, c, 钢筋直径, bf, hf) 已从 mm 转换为 m (除以 1000) ---

########### for columns ///////////////////////////////////////////////////////////////////////      
#截面编号 长边长度 短边长度 保护层厚度 保护层材料 核心区材料钢筋材料 长向划分数目 短向划分数目 沿z轴顶部钢筋直径 数目 沿z轴底部钢筋直径 数目
RCRectSectionOne  1   0.7 0.7 0.03     102        101       103        20        4    0.025   7  0.025   7   0.025   4    0.025   4
RCRectSectionOne  2   0.7 0.7 0.03     102        101       103        20        4    0.025   6  0.025   6   0.025   4    0.025   4
RCRectSectionOne  3   0.7 0.7 0.03     102        101       103        20        4    0.025   5  0.025   5   0.025   3    0.025   3
RCRectSectionOne  4   0.7 0.7 0.03     102        101       103        20        4    0.022   6  0.022   6   0.022   4    0.022   4
RCRectSectionOne  5   0.6 0.6 0.03     102        101       103        20        4    0.018   5  0.018   5   0.018   3    0.018   3
RCRectSectionOne  6   0.6 0.6 0.03     102        101       103        20        4    0.025   4  0.025   4   0.020   2    0.020   2
RCRectSectionOne  7   0.6 0.6 0.03     102        101       103        20        4    0.020   4  0.020   4   0.020   3    0.020   3
RCRectSectionOne  8   0.6 0.6 0.03     102        101       103        20        4    0.022   4  0.022   4   0.022   2    0.022   2
RCRectSectionOne  9   0.6 0.6 0.03     102        101       103        20        4    0.025   4  0.025   4   0.025   2    0.025   2

########### for beams ///////////////////////////////////////////////////////////////////////      
#截面编号 长边长度 短边长度 保护层厚度 保护层材料 核心区材料钢筋材料 长向划分数目 短向划分数目 沿z轴顶部钢筋直径 数目 沿z轴底部钢筋直径 数目
foreach {secID   h    b    c    coverMat coreMat rebarMat fineMesh looseMesh sdzT nszT sdzB  nszB  sdyT  nsyT   sdyB  nsyB   bf hf fineMeshf looseMeshf} {
           10	0.6	0.4	0.03	102	101	103	20	4	0.012	2	0.012	2	0.025	4	0.022	4	1.74 0.12 40 8
           11	0.6	0.4	0.03	102	101	103	20	4	0.012	2	0.012	2	0.025	4	0.020	4	1.74 0.12 40 8
           17	0.6	0.4	0.03	102	101	103	20	4	0.012	2	0.012	2	0.022	5	0.022	4	1.74 0.12 40 8
           18	0.6	0.4	0.03	102	101	103	20	4	0.012	2	0.012	2	0.022	4	0.020	4	1.74 0.12 40 8
           19	0.6	0.4	0.03	102	101	103	20	4	0.012	2	0.012	2	0.018	4	0.018	4	1.74 0.12 40 8
           20	0.6	0.4	0.03	102	101	103	20	4	0.012	2	0.012	2	0.020	4	0.018	4	1.74 0.12 40 8
           21	0.6	0.4	0.03	102	101	103	20	4	0.012	2	0.012	2	0.020	4	0.016	4	1.74 0.12 40 8
           22	0.6	0.4	0.03	102	101	103	20	4	0.012	2	0.012	2	0.016	4	0.016	4	1.74 0.12 40 8
	} {
	RCRectSectionBeamOne $secID $h $b $c $coverMat $coreMat $rebarMat $fineMesh $looseMesh $sdzT $nszT $sdzB $nszB $sdyT $nsyT $sdyB $nsyB $bf $hf $fineMeshf $looseMeshf
}

foreach {secID   h    b    c    coverMat coreMat rebarMat fineMesh looseMesh sdzT nszT sdzB  nszB  sdyT  nsyT1 nsyT2   sdyB  nsyB   bf hf fineMeshf looseMeshf} {
           12	0.6	0.4	0.03	102	101	103	20	4	0.012	2	0.012	2	0.018	5	4	0.025	4	1.74 0.12 40 8
           13	0.6	0.4	0.03	102	101	103	20	4	0.012	2	0.012	2	0.018	5	4	0.022	4	1.74 0.12 40 8
           14	0.6	0.4	0.03	102	101	103	20	4	0.012	2	0.012	2	0.018	5	4	0.020	4	1.74 0.12 40 8
           15	0.6	0.4	0.03	102	101	103	20	4	0.012	2	0.012	2	0.018	5	5	0.025	4	1.74 0.12 40 8
           16	0.6	0.4	0.03	102	101	103	20	4	0.012	2	0.012	2	0.022	5	2	0.025	4	1.74 0.12 40 8
	} {
	RCRectSectionBeamTwo $secID $h $b $c $coverMat $coreMat $rebarMat $fineMesh $looseMesh $sdzT $nszT $sdzB $nszB $sdyT $nsyT1 $nsyT2 $sdyB $nsyB $bf $hf $fineMeshf $looseMeshf
}

# ---------------设置混凝土扭转刚度--------------------------------
# (已从循环内部移出 - 修正TCL语法)

# 原 (N*mm^2): set GJ 721250000000000000
# 新 (kN*m^2): set GJ 721250000.0
set GJ 721250000.0

# 10^3kg * m/s^2   10^3 Pa  10^3 N*m^2   10^9 N mm^2
# ---------------定义线弹性扭转特性-------------------------------

 uniaxialMaterial Elastic  23      $GJ
# ---------------把扭转特性并入混凝土截面---------------------------
# (已从循环内部移出 - 修正TCL语法)

#---------定义非弹性柱截面   截面号 扭转特性材料号          钢筋混凝土截面号
section	Aggregator	24	23	T	-section	1
section	Aggregator	25	23	T	-section	2
section	Aggregator	26	23	T	-section	3
section	Aggregator	27	23	T	-section	4
section	Aggregator	28	23	T	-section	5
section	Aggregator	29	23	T	-section	6
section	Aggregator	30	23	T	-section	7
section	Aggregator	31	23	T	-section	8
section	Aggregator	32	23	T	-section	9
section	Aggregator	33	23	T	-section	10
section	Aggregator	34	23	T	-section	11
section	Aggregator	35	23	T	-section	12
section	Aggregator	36	23	T	-section	13
section	Aggregator	37	23	T	-section	14
section	Aggregator	38	23	T	-section	15
section	Aggregator	39	23	T	-section	16
section	Aggregator	40	23	T	-section	17
section	Aggregator	41	23	T	-section	18
section	Aggregator	42	23	T	-section	19
section	Aggregator	43	23	T	-section	20
section	Aggregator	44	23	T	-section	21
section	Aggregator	45	23	T	-section	22