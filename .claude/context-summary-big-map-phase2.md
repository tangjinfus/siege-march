# 项目上下文摘要（大地图与敌城 - 阶段二）

生成时间：2026-12-26 05:40:00

## 1. 相似实现分析
- `apk/assets/map01.map` / `map01.xml`：原版二进制地图（12 项 int 头 + N 条 0x18 字节记录）
  与同序 XML 源（记录顺序一一对应）。`CScene::LoadBinMap`（0x6bcc4）严格校验
  `文件长度 == 0x30 + count*0x18`，逐条调用 `SetGridElment(scene,x,y,type,id,percentHP,flag)`；
  不读取 XML。原图 14 张尺寸 66x44..90x60、bg 0..13 一一对应 `bgNN_*.pkm`。
- `tools/build_apk.py`（阶段一版）：逐条复刻原 APK 条目，仅替换 `lib/arm64-v8a/*.so`
  并剔除旧 v1 签名 → zipalign → apksigner v1/v2/v3 → verify/zipalign -c。本次扩展为
  “替换表（.so + assets 条目）”，其余流程与断言全部复用。
- 原游戏区域/占位机制：`CheckPlaceBuilding`（0x6a098）对 camp==1 建筑要求整个足迹落于
  build 矩形内（`buildx≤x 且 x+w≤buildx+buildw`，y 同理）；`CheckPlaceBase`（0x6a7c0）
  要求 5x4 足迹每格 flags==0。`CUnit::CheckPlace`（0x70894）用 `IsInPitchRect`
  限定玩家单位布防区。故大地图 build/pitch 矩形须与平移后的玩家城堡对齐。

## 2. 项目约定
- 生成脚本放 `tools/`，Python 3.13 以 `-I -X utf8` 运行；中间产物放 `build/`，最终 APK 放 `dist/`。
- 文本文件 UTF-8 无 BOM；注释、文档简体中文；数据文件字段沿用游戏原格式。
- 所有写入只允许位于 `D:\github\my\test-c\fortress-mod` 内。

## 3. 可复用组件清单
- `tools/build_apk.py`：重打包/签名/校验链路（本次增加 assets 替换表与原始 APK 哈希断言）。
- `apk/assets/map01.map` / `map01.xml`：玩家城堡区域（x≥39 的全部记录）原样复制并平移。
- 定义 XML：`buildingdef.xml`（108 Enemy Tent 2x2/450hp、109 Big Enemy Tent 3x3/900hp，
  camp=2）、`basedef.xml`（150 Wooden Keep 5x4）、`towerdef.xml`、`gatedef.xml`、
  `doodaddef.xml`（全部 barrier="0" 可通行）、`unitdef.xml`（camp 归属）。
- 背景纹理：`bg11_1..3.pkm`（各 16 个 240x240 世界像素子块，共 40 个已绘制子块，
  恰好对应 8 列 x 5 行 = 96x60 格地图）；44 个原图记录中仅 x≥39 被沿用。

## 4. 测试策略
- 生成脚本内置断言：头字段/文件长度/越界/重复占位/定义尺寸校验；
  背景块数 ≤ 40 且与 bg11 已绘制子块一致；波次 gy 范围与左列刷兵通道无阻挡；
  玩家城外集合点到全部敌帐邻格 BFS 可达；波次入口 (0,gy) 至城前 BFS 可达；
  阶段一占领模拟（全部 camp2 清除后，候选原点环半径 0..6 的 5x4 Wooden Keep 放置）；
  记录条数/障碍格数与小地图每帧 GetMapGrid 预算对比。
- 重打包后核对 APK 内 `assets/map01.map/.xml` 哈希、条目数、签名、zipalign、原 APK 哈希不变。
- `adb install -r` 覆盖安装并核对 `lastUpdateTime`。

## 5. 依赖和集成点
- 二进制地图由 `CScene::LoadBinMap` 在关卡加载时读入；`level01.xml` 通过 `map="1"` 引用。
- 阶段一 `siege_tick` 依赖全图 camp==2 建筑清零；候选上限 48（本图 19 个，满足）。
- 小地图 `RenderSmallMap` 每帧遍历 gw*gh 格；本图 96x60=5760 格（map01 为 2904）。
- 相机夹取范围 [0, mapW-480] x [0, mapH-320] = [0,1440] x [0,880]，向上滚动 2.75 屏。

## 6. 技术选型理由
- 尺寸 96x60（世界 1920x1200）：受背景纹理已绘制子块上限 40（8 列 x 5 行）约束，
  在可用范围内取最大布局；同 bg11 原 8x5 子块排列一致，避免背景错位；面积约原图 2 倍。
- 玩家城堡：整块复制原 map01 x≥39 记录并右移 +28（x 67..93），保留原城门/塔/基地/守军/
  城墙与背景原位；补顶端/底端/右侧 barrier 封边，左列保持开放供负 gx 波次进入。
- 敌城：左下方 19 座 camp==2 帐篷（5 座 109 主营 + 14 座 108 小帐），不放置 camp2 驻军
  （原图 14 张均无驻军记录，避免未验证的 camp2 单位 AI）；位于波次通道 y≤36 下方
  （y 39..55），不阻挡刷兵与行军路线；周边开阔，满足阶段一占领基地 5x4 放置。
- `level01.xml` 不改：全部 gy 7..36 在 gh=60 内且不与敌城冲突。

## 7. 关键风险点
- 平板锁屏，实机未验证：像素级视觉（背景块接缝、敌城观感）、大图寻路与小地图性能、
  城门通行、波次行军、阶段一攻城/占领在大图上的实际表现均待解锁后测试。
- 背景为 bg11 的 8x5 子块排列，与地图尺寸严格匹配；若换尺寸须同步核对已绘制子块数。
- A* 在 96x66 开阔区的开销较原图增大，自动索敌每帧扫描的建筑数增加（19 座）。
- 敌城无驻军，毁灭 19 座帐篷需时较长；数值平衡需试玩后调整。
