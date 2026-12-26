# 《要塞围城》原游戏架构与复刻难点简报

> 生成时间：2026-12-26
> 用途：转交其他 Agent 评估“用原资源复刻自研版本”的可行性
> 来源：对 `apk/`、`analysis/`、`disasm/`、`tools/` 的只读检查

## 1. 项目背景

- **原游戏**：EasyTech《要塞围城》（Fortress Under Siege）Android v1.4.6，包名 `com.easytech.fortresshd`，arm64-v8a 等 5 个 ABI。
- **类型**：2D 俯视网格塔防 / 城堡防守 + 即时战术。玩家在城内布兵、造建筑、升级、放魔法，抵御一波波敌人。
- **当前工程现状**：`D:\github\my\test-c\fortress-mod` 是**二进制补丁工程**——向原版 `.so` 固定地址写跳转，把汇编塞进代码洞（CAVE1 仅 `0x790` 字节），实现阵法、自动索敌、攻城占领、大地图。局限：空间极小、符号被剥离、强绑定 v1.4.6 二进制、只能改已有逻辑的接缝，不能新增系统。
- **复刻方向（已确定）**：用原游戏美术/音乐/地图资源，在 **Godot 4** 里重写游戏逻辑，目标平台 **Android**，第一阶段交付“资源解析器 + 单关可玩闭环”。

## 2. 原游戏技术架构

**引擎：EasyTech 自研 C++ 引擎，不是 Unity / Cocos / Godot。**

| 层 | 构成 | 说明 |
|---|---|---|
| 原生层 | `libfortress-under-siege.so`（arm64 约 1.29MB，已 stripped，动态符号表 2556 条） | 全部游戏逻辑；依赖 `libGLESv1_CM.so`（OpenGL ES 1.x）、`libstdc++.so`、`libandroid.so`、`liblog.so`、`libdl.so`、`libm.so`、`libc.so` |
| Java 层 | `classes.dex`（4.9MB） | 只有 `FortressActivity` 和 `Billing`（计费），**无游戏逻辑**，无法靠反编译 dex 拿逻辑 |
| 渲染层 | `ecGraphics` / `ecImage` / `ecElement` / `ecStatistics`（自研 2D 渲染封装） | 2D 精灵绘制、纹理、统计 |
| 资源解析 | TinyXML（`TiXmlDocument` / `TiXmlElement` 等） | 配置表都是 XML |
| 音频 | `CCSoundBox` | 音效/音乐播放 |

**核心类（按动态符号方法数）**：`CScene`(99) `CUnit`(63) `CObjectDef`(56) `CObjectManager`(40) `CActionAI`(25) `CTower`(24) `CGameObject`(24) `CWall`(22) `CGate`(22) `CGameState`(22) `CBuilding`(22) `CBase`(22) `CGameRes`(21) `CPathFinder`(19) `CGameManager`(19) `CUpgradeManager`(18) `CStateManager`(17) `CEditState`(16) `CPitch`(15) `GUIBuildPanel`(15) `GUIElement`(29) `GUIManager`(20)。

**已逆向出的运行时模型**（来自 `analysis/prev_summary.txt`，x86_64 偏移）：

- `CUnit` 字段：`+0x10` gx、`+0x14` gy（格坐标）、`+0x30` hp、`+0x50` camp（1 玩家 / 2 敌方）、`+0x54/+0x58` 世界坐标、`+0x64/+0x2dc` UNIT_STATE、`+0x68` 路径点数、`+0x6c` 路径索引、`+0x70/+0x72` 目标格/自身格、`+0x74..` 路径点、`+0x2d0` 攻击目标 `CUnit*`、`+0x2d8` 单位类型、`+0x420` UnitDef*、`+0x430` 等级、`+0x43e` onWall、`+0x440` 选中标志。
- 命令/状态机：`CActionAI::PlayerNodeListOrder` 处理移动/攻击命令，UNIT_STATE `2/4`=移动、`0x10`=攻击；状态值 `0xc3`、动画状态 `0xb` 等。
- 网格地图：每格有 flags 字节（`bit0` 不可通行、`0x1e60` 阻挡类、`0x8` CPitch）和占用字节（`+0x20`）。
- 寻路：`CPathFinder`；AI：`CActionAI`。

## 3. 资源体系（57MB，560 个文件）

| 类别 | 格式与数量 | 说明 |
|---|---|---|
| 单位/建筑美术 | 180 PNG + 126 XML 图集 | XML 可读，部件拼装式（如 `archer_1.xml`：头盔/身体/弓弦/前脚…），含 `x/y/w/h/refx/refy` |
| 单位动画 | 59 个 `.bin`（`BILE`/`ABELE` 块，自研二进制） | 与同名 PNG/XML 配对；`motiondef.xml` 定义动作名、类型（walk/run/stand/attack/dead/hurt/cheer）、攻击命中时间 `at`、`index`、尺寸 `l/w/h` |
| 背景 | 39 个 `.pkm`（PKM 10 / ETC1 压缩） | 240×240 子块拼接，可解成 PNG |
| 地图 | 14 个 `.map`（二进制）+ 对应 `.xml` 文本 | 头 48 字节 = 12 个 int（gw, gh, buildx/y/w/h, pitchx/y/w/h, bg, count），之后 N 条 24 字节记录 `<Iiiifi>`（type, x, y, id, hp, flags）；type：0 单位 1 装饰 2 建筑 3 塔 4 基地 5 门 6 墙 7 坑 8 水 9 湿地 10 火油 11 障碍 12 栅栏 |
| 关卡 | 14 个 `levelNN.xml` | `<level mode goldrate map award>`，`<wave>` 内 `<group time>` 刷 `<unit name gx gy lv>` + `<dialog>` |
| 配置表 | `unitdef.xml`、`buildingdef.xml`、`basedef.xml`、`towerdef.xml`、`gatedef.xml`、`doodaddef.xml`、`upgradedef.xml`、`magicdef.xml`、`fortress.xml`、`storydef.xml`、`obj.xml`、`Charge.xml` 等 | 单位数值：maxhp/price/attack/defense/speed/animspeed/cd/attackrange/guardrange/scale/motions/weapon/runspeed/arrowpenetration |
| 特效 | 11 个 `.eff`（XML 粒子发射器） | emitter、image、life、angle、blend 等 |
| 字体 | 5 个 `.fnt`（自定义二进制位图字体：currency、font1_cn/en/ja/tw） | 中文渲染需解析 |
| 文案 | `stringtable_*.xml`、`*.lproj` plist、剧情 `.txt` | 中/英/日/繁 |
| 音频 | 8 个 mp3（BGM）+ 29 个 wav | 直接可用 |

## 4. 复刻目标（已与用户确认）

- 引擎：**Godot 4**（免费开源，2D 精灵/动画/TileMap/寻路/Android 导出齐全）。
- 目标平台：**Android**（用户 2026-12-26 确认）。
- 第一阶段交付：**资源解析器 + 单关可玩闭环**（`map01 + level01`：布阵 → 出兵 → 寻路 → 战斗 → 敌方城池全灭 → 占领生成我方基地），数值读原配置 XML。
- 后续：把现有补丁功能（阵法批量落兵、自动索敌、96×60 大地图、占领）做成原生功能，再自由扩展。

## 5. 主要难点（按优先级）

| 优先级 | 难点 | 现状与应对 |
|---|---|---|
| 高 | **`.bin` 动画格式逆向**（BILE/ABELE 自研二进制，无文档） | XML 提供部件图集，motiondef 提供动作语义；需写解析器并对照原游戏截图验证。退路：用 PNG 部件 + XML 自建关键帧动画 |
| 高 | **原版战斗/AI 规则精确还原** | 伤害公式、防御减伤、兵种克制、索敌、攻击间隔/前摇、射程判定需靠反汇编 + 实机对照；`disasm/` 与 `analysis/prev_summary.txt` 已有部分 `CActionAI`/`CUnit` 结论 |
| 中 | **地图格 flags 与占用规则** | 已知 bit0 不可通行、0x1e60 阻挡、0x8 pitch、占用字节；`gen_big_map.py` 已能读写地图并做可达性校验 |
| 中 | **单位渲染**：部件拼装、层级、阴影、缩放、朝向 | 依赖 `.bin` 解析或自建动画；原版 `ecGraphics` 是 2D 精灵绘制 |
| 中 | **字体 `.fnt` 自定义格式与中文渲染** | 5 个二进制字体文件，需解析 glyph 表与图集 |
| 中 | **UI 与交互** | `ui.xml`/`ui2.xml`/`uinum.xml`/`uioptions.xml` 布局、选中、建造面板、升级、指令队列，需重做 |
| 中 | **性能**：96×60 大地图、数百单位 | Godot 2D 节点/精灵批处理 + 网格 A* |
| 低中 | **配置表批量解析**（20+ XML） | 结构简单，写统一加载器 |
| 低中 | **特效 `.eff` 粒子** | XML 可读，映射到 Godot 粒子系统 |
| 低 | **关卡波次/剧情对话** | level XML 结构简单 |
| 非技术 | **版权**：美术/音乐/地图版权属 EasyTech | 自用可接受；公开发布/上架有侵权风险 |

## 6. 现有可复用成果

- `tools/gen_big_map.py`：地图二进制格式读写与可达性断言（含 header/记录布局、type 映射）。
- `analysis/so_dynsym_demangled.txt`、`tools/plt_map.txt`：符号与 PLT 地址表。
- `disasm/`（`DoAI.asm`、`GameStateUpdate.asm`、`GeneralOffensive.asm`、`PlayerNodeListOrder_full.asm`、`UnitMainCore_full.asm` 等）：关键函数反汇编。
- `analysis/prev_summary.txt`：CUnit 字段偏移、命令状态机、寻路/战斗分支分析。
- `.claude/context-summary-*.md`：已有补丁功能的上下文摘要，可作为行为参考。

## 7. 建议另一个 Agent 优先核查的问题

1. `.bin` 动画格式（BILE/ABELE 块）的完整结构与播放语义，以及它与 `motiondef.xml` 动作名的对应关系。
2. 战斗数值公式：`attack`/`defense`/`maxhp`/`cd`/`attackrange`/`guardrange`/`arrowpenetration` 的实际计算方式。
3. 网格寻路规则与格 flags 全部位的含义（`CPathFinder` 反汇编）。
4. 单位渲染：部件层级/偏移/朝向/阴影如何从 XML + `.bin` 还原。
5. UI 布局与操作流程（选兵、布阵、建造、升级、施法）。

## 8. 论坛经验补充（2026-12-26，来源：linux.do + NodeSeek 检索整理）

### 8.1 路线印证
- 老 C++ 自研引擎游戏的标准打法是“拿素材在新引擎重写”；“美术资源 + APK 是最难拿到的两样东西，已经齐了”（linux.do/t/topic/2142614）。
- 同类型案例：linux.do/t/topic/2902726（把游戏复刻到 Godot，无开源解析器的格式由 AI 自写解析器）。

### 8.2 方法参考（对应难点 1、2）
- 二进制格式逆向方法（linux.do/t/topic/1327717）：先写 plan 与 todolist、每步更新已知信息、做最小 example 文件、小步迭代写 parser 并测试——适用于 `.bin`（BILE/ABELE）与 `.fnt`。
- GhidraMCP（linux.do/t/topic/686434）：AI 通过 MCP 直接操作 Ghidra 读反汇编/伪代码，可再配 FridaMCP 做动态 hook——适用于战斗公式、`CPathFinder`、`CActionAI` 的剩余分析。
- 逆向 skill 汇总（linux.do/t/topic/2837984）：android-reverse-engineering、ghidra-rpc、reverse-skill 等；回复提醒不要盲目堆 skill。

### 8.3 Godot 开源参考
- Praytic/youtd2：Godot 开源塔防（复刻魔兽 3 YOUTD），造塔、升级、波次可参考（linux.do/t/topic/585010）。
- firstRTS：Godot 4.2 RTS，含占用网格 `MapSystem.gd`、路径规划 + 局部避障；作者结论“网格寻路 + 单位避障是最大坑，A* 解决不了近距离避障，调了两天没完全搞定”——96×60 大地图数百单位需预留避障调试时间（linux.do/t/topic/1696843）。
- Godogen（htdt/godogen，国内版 liangdabiao/Godogen）：Claude Code 构建 Godot 4 项目的 skill，含运行截图自检闭环（linux.do/t/topic/1973689）。

### 8.4 工具与注意事项
- `.pkm`（ETC1）属标准格式，用 etcpack / PVRTexTool / Python etc1 解码库即可；论坛无专门经验帖。
- Godot 锁定版本，避免中途升级破坏工程（nodeseek.com/post-786938-1）。
- AI 直接手写 `.tscn` 对骨骼动画、TileMap 等编辑类内容易出错（linux.do/t/topic/1666762）；本项目是 2D 无骨骼部件拼装，相对适合，但场景文件仍应程序化生成并小步验证。
- UI 完整复刻无法一键可用，需人工调（linux.do/t/topic/3406904）。
- 性能后备：Godot 性能敏感部分可用 GDScript + C++ 扩展混合（linux.do/t/topic/3002523）。

### 8.5 风险与边界
- 版权：自用、朋友局域网基本无人管；公开运营或收费风险高（linux.do/t/topic/3367256、linux.do/t/topic/3137628）。
- 模型账号：离线小游戏逆向相对安全，不涉及在线服务、付费破解、反作弊；仍有事后 abuse 封号个案（nodeseek.com/post-975278-1 回复）。

### 8.6 论坛文档第 8 节“待确认问题”在本项目的答案
- 类型：2D 俯视网格塔防 / 城堡防守 + 即时战术。
- 引擎：EasyTech 自研 C++（已确认，非 Unity/Cocos）。
- 单机/联网：单机离线，无服务端。
- 素材形态：PNG + XML 部件图集、ETC1 `.pkm` 背景、BILE/ABELE `.bin` 动画、自定义 `.fnt` 字体；资源完整（57MB / 560 文件）。
- 目标平台：**Android**（用户已确认，2026-12-26；仅 Android，不含 PC）。
- 用途：个人自用（默认）。

### 8.7 未找到的内容
- 无《要塞围城》/EasyTech 相关逆向或复刻帖。
- 无 Godot 大量单位性能优化的成体系帖子。
