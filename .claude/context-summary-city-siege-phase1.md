# 项目上下文摘要（攻城与占领 - 阶段一）

生成时间：2026-12-26 05:10:00

## 1. 相似实现分析
- `src/auto_hook.s`（既有主动进攻钩子）：替换 DoAI 中 `0x72cfc bl UnitMainCore`，
  采用「在钩子内做少量增强 → 尾调原 UnitMainCore」的结构，帧保存与字面池 `ldr x16, =地址` 写法可直接复用。
- `disasm/arm64/full_arm64.asm` 中 `0x72bf8 CUnit::DoAI`：`[unit+0x35c]==0` 时调用
  `UnitMainCore(g_AI, unit)`，返回后按 `[unit+0x64]` 分派：2/4 移动、0x10 攻击（`0x72d0c`
  计时 → `CUnit::Attack` → `OnAttack` → `MeleeAttack/RangeAttack`）、1 待机；攻击锁置 1 后
  跳过 UnitMainCore 直接分派，因此「射程内自行设置攻击态并直接 ret」可完整沿用原攻击循环。
- `0x750f4 PlayerNodeListOrder`：消费命令队列条目，目标格被 camp==2 建筑（flags 0x40）占用时
  经 `0x1e60` 分支的 Bresenham 扫描重定位到附近空闲可走格并生成移动态；未找到时保留原目标。
- `0x6a250 PlaceBuilding`：`SetGridPos(obj,x,y)` 后按 `def+0x14`(x 宽) × `def+0x18`(y 高)
  写每格 `obj` 与 flags=0x40；`0x6a314 RemoveBuilding` 用 `obj+0x10/+0x14` 原点反向清理。
- `0x7af24 CBuilding::Init`：`obj+0x18=def+0x14`（宽）、`obj+0x1c=def+0x18`（高）、
  `obj+0x64=def+0x2c`（camp）、`obj+0x68=maxhp`、`obj+0x6c=hp`、`obj+0x30=def`。
- `0x7b088 CBuilding::BeAttacked`：对 camp==2 建筑直接扣血，归零后调用链外
  `RemoveBuilding`、写 `[obj+0x28]=1` 死亡标记；`0x73150 MeleeAttack`（`[unit+0x2d0]==0`
  时打目标格 obj）与 `0x73248 RangeAttack` + `CFlyObject::Update` 落地均可命中 camp==2 建筑。
- `0x6b798 CScene::SetGridElment`：type=4 走 `CheckPlaceBase → CreateBase → SetLevel →
  SetPercentHP → PlaceBase` 生成基地；type=2 走 `CheckPlaceBuilding → CreateBuilding →
  SetPercentHP → PlaceBuilding` 生成建筑；是占领后生成玩家建筑的最简原生路径。

## 2. 项目约定
- 注入代码由 Qt clang 交叉汇编（`--target=aarch64-linux-android -c`）生成 `.tools/auto_hook.o`，
  由 `tools/patch_arm64.py` 写入代码洞，禁止 `adrp/adr`，全局地址一律字面池 `ldr x16, =常量`。
- 第二代码洞 `0x800a0..0x81094`（原始全零，上限 4084 字节），当前仅使用前 360 字节。
- 新增全局状态放 bss 尾页空闲区 `0x17adc8..0x17affc`（564 字节，页映射内可读写）。
- 标签英文小写下划线，注释与文档简体中文；所有产物位于 `fortress-mod` 项目目录内。

## 3. 可复用组件清单
- `tools/patch_arm64.py`：原始指令校验、代码洞零填充与越界检查、补丁后反汇编断言、字面池校验。
- `tools/build_apk.py`：重打包 + zipalign + apksigner v1/v2/v3 + verify。
- 原游戏函数（PLT）：`0x3e060 UnitMainCore`、`0x3b920 SerPlayerOrder`、`0x3c9c0 memmove`、
  `0x3ea00 CObjectManager::Instance`、`0x3f770 FindEnemyUnit`、`0x3bd20 SetGridElment`。
- 数据地址：`0x1497a8 g_AI`、`0x149770 CScene*`、`0x17adc8` 占领状态区。
- CUnit 空闲字段：`+0x441` 意图目标 gx、`+0x442` 意图目标 gy、`+0x443` 意图有效标志
  （全文反汇编确认无其他引用；`+0x440` 为选中字节）。

## 4. 测试策略
- `tools/patch_arm64.py` 运行断言（原始字、代码洞、字面池、无 adrp/adr、长度上限）。
- 反汇编核对 auto_hook 全部函数、寄存器与栈偏移。
- Python 模拟验证：占领状态机（state 0/1/2 转换）、占领候选表与基地放置回退逻辑。
- 重打包后核对 APK 内 .so 哈希、apksigner verify、zipalign -c、原始 APK/.so 哈希不变。
- `adb install -r` 尝试安装；平板锁屏时如实记录未实机验证。

## 5. 依赖和集成点
- 补丁点不变：`0x72cfc`（auto_hook）、`0x75254`（nop）。
- 钩子入口被 DoAI 以 `x0=g_AI, x1=unit` 调用；返回后 DoAI 读取 `[unit+0x64]` 分派。
- 队列条目：`{u32 gx, u32 gy, CUnit* unit}` 16 字节，`g_AI+0x00` begin、`+0x08` end。
- 网格：`g_AI+0x3f8` rows、`+0x400` gw、`+0x404` gh，cell 步长 0x28，`+0x00` flags、
  `+0x08` obj。建筑对象：`+0x0c` type==3、`+0x64` camp、`+0x28` dead、`+0x10/+0x14` 原点。

## 6. 技术选型理由
- 攻城不新建状态机：玩家点敌方建筑下达的指令在钩子内拦截，记录到 CUnit 填充字节，并将单位
  置为原生攻击态（`0x64=0x10, 0x70/71=最近足迹格, 0x2d0=0`）后直接返回 DoAI，复用原生
  Attack/OnAttack/MeleeAttack/RangeAttack 对 camp==2 建筑的伤害路径。
- 射程判定复用原生公式 `dist² ≤ trunc(def+0x30²)`，并放宽到至少 2（允许斜向相邻），
  避免重定位落点斜角时无法开打。
- 射程外且空闲时以 `SerPlayerOrder` 向建筑格下原生指令，由 `PlayerNodeListOrder` 重定位到
  可达空闲格并生成移动态；移动中交回 UnitMainCore 沿路径推进。
- 自动索敌：保留近敌 300 像素自动攻击；无近敌时在 ±12 格包围盒内扫描最近 camp==2 生存建筑设意图。
- 占领：bss 状态机检测全图 camp==2 存活建筑清零 → 按候选原点（敌方建筑足迹原点）调用
  `SetGridElment(scene, x, y, 4, 150, 1.0f, 0)` 生成玩家 Wooden Keep 基地（候选原点周围
  切比雪夫环半径 0..6 由近及远重试，全部失败回退 Big Church 110），成功以网格 flags&0x200、
  obj 非空验证；每关仅一次，场景指针变化即重置。全部 13 张含敌城地图经 Python 模拟确认
  至少一个候选在半径 ≤2 内可放置 5×4 基地（帐篷清除后按记录占位模型）。

## 7. 关键风险点
- 平板锁屏，所有运行时行为未实机验证；伤害、射程、动画与占领生成需试玩确认。
- 占领基地对 FindMapKeyElement 关键元素与胜负判定的影响未实机验证。
- 若所有候选位置 CheckPlaceBase 均失败则回退 Big Church；仍失败则不生成，仅置已占领状态。
- 自动索敌建筑扫描每次 DoAI 调用执行，需实机关注性能。
- 弓手攻建筑依赖 RangeAttack 目标格取 `unit+0x70/71`（最近足迹格），视觉落点需实机确认。
