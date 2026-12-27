# 项目上下文摘要（尸体持久化与箭矢燃烧）

生成时间：2026-12-27

## 1. 需求

1. 死亡单位尸体不自动消失（原版死亡动画播完 2 秒后 `ChangeState(0x4000)` 移除）。
2. 弓箭手的箭矢射到尸体上后，像沥青（`CPitch`）一样燃烧起来，燃烧结束后尸体才消失。

## 2. 相似实现分析

- **CPitch::Burn 0x665d0**：`ecEffectManager::Instance()` → `CreateEffect("effect_burn.eff" @0x103fa8)` →
  `[pitch+0x40]`；`ecEffect::FireAt(x+10, y+16, 0, 0)`；PlaySE 0x15/0x16 在箭矢命中处
  （CFlyObject::Update 0x7c6f4）。
- **CUnit::SetAddState 0x729a8（w1==1 分支 0x72adc）**：`ChangeState(0x400)` +
  `CreateEffect("effect_blood.eff" @0x103fe8)` → `[unit+0x2f0]` + `FireAt(x, y, 0, 0)`。
  证明 `[unit+0x2f0]` 是单位自带特效槽，由 `CUnit::Update` 0x7373c 每帧 `Update(dt)+IsLive()`
  驱动并在不活跃时 `D1 + operator delete + 置 0`，由 `CUnit::Render` 0x70a6c 渲染。
- **CFlyObject::Update 0x7c37c 的 para(arrow) 路径 0x7c610**：命中判定在 0x7c4e0
  （`[fly+0x64] < z` 未命中；`[fly+0xc0]` 已命中衰减）；0x7c610 `ldr w3,[x19,#0x7c]` 取
  fly camp → `GetGridEnemy(scene, gx, gy, camp)` → 墙反弹检查（cell+0x20 && fly+0x98 &&
  fly+0x9a）→ 命中单位 `BeAttacked` → `[fly+0xc0]=1;[fly+0x28]=1` → 0x7c560；
  命中沥青（obj type 9）→ PlaySE(0x15/0x16) + `CPitch::Burn` → 同上；
  否则随机未命中（0x7c7bc 墙则移除）。
- **CUnit::Update 0x73680 的 state 0x2000 分支 0x73854**：`fmov s0,s8; mov x0,x19;
  bl OnDead`（0x7385c 原字 0x97FF319D）→ `b 0x7373c` 继续特效槽更新。
- **CUnit::OnDead 0x727c8**：更新死亡动画、累加 `[0x36c]`、1.6~2.0 闪烁 `[0x43f]`、
  timer>2.0（w2）后结算金币（camp==2：`g_GameManager+0x98/+0x64` 各加 max(1,价格/10)；
  camp!=2：`+0x94+=1`）→ 0x72898/0x7295c `b ChangeState(0x4000)`。
  **w2 = (timer>2.0) 与动画是否结束无关，不阻断重入会每帧重复结算金币**。
- **ChangeState 0x2000 分支 0x71774**：`ClearAddState`（释放 `[0x2f0]`、`[0x2e0]=4`）→
  `GetMotionAnim(7, [0x370])` 或 `(7,-1)` → `SetLoop(1)`（播放一次停末帧）→
  0x717a8 `fmov s0,wzr`（原字 0x1E2703E0）→ 0x717ac `str s0,[x19,#0x36c]`（原字 0xBD036E60）→
  `b 0x716ec` 统一写 `[0x378]=anim`、`[0x2dc]=0x2000`、调 OnChangeState。
  两种 GetMotionAnim 都为空时 → `ChangeState(0x4000)` 直接移除（无尸体，保持原行为）。
- **ChangeState 0x4000 分支 0x718cc**：camp==1 且 def+0x49!=0 → FindMapKeyElement；
  `RemoveUnit`；0x718f0 `strb w0,[x19,#0x28]`（死亡标记=1）；b 0x716a4。
- **CObjectManager::Update 0x653d0**：每帧对 12 条链表每个对象调 `vptr+0x10`(CanFree 0x456c8 =
  `ldrb w0,[x0,#0x28]`)；非 0 → `vptr+0x08` 析构 D0 + 释放节点。

## 3. 项目约定

- 注入汇编：`src/auto_hook.s`（第二代码洞 CAVE2=0x800A0，上限 0x81094；当前已用至 0x809CC）。
- 外部地址写 `ext_<十六进制VA>`，条件分支只跳本地标签，外部跳转只能是无条件 `b`/`bl`。
- 浮点常量：`movz w16, #0x4000, lsl #16; fmov s2, w16` 表示 2.0f；`movz w1,#0xbf80,lsl #16` = -1.0f。
- 所有指令必须是纯指令（auto .text 全部反汇编校验），不能放 `.byte` 数据。
- 补丁脚本：`tools/patch_arm64.py` 的 `AUTO_SYMBOLS` 顺序须与源码一致；守卫校验循环
  `(("guard_pair1","guard_skip"),("guard_skip",None))` 要改末项为 `("guard_skip","corpse_update")`。
- `tools/verify_reloc_sim.py` 硬编码 `CAVE2_END` 与分支/数据白名单。

## 4. 可复用组件

- `ecEffectManager::Instance` 0x3FDa0 / `CreateEffect` 0x3E300 / `ecEffect::FireAt` 0x3AFE0 /
  `ecEffect::~ecEffect D1` 0x40080 / `operator delete` 0x3B4E0 / `CSoundRes::PlaySE` 0x3E5F0。
- `CUnit::ChangeState` 0x3D440 / `CUnit::OnDead` 0x3FED0 / `CUnit::OnDead` 尾调点 0x7385C。
- `"effect_burn.eff"` 0x103FA8（已确认存在，`apk/assets/effect_burn.eff`，粒子寿命 0.4~0.55s，
  `ecEffect::IsLive` 在粒子全部消亡后返回 0 → CUnit::Update 自动释放 `[0x2f0]`）。
- `CSoundRes` 实例 `g_SoundRes` 0x149918（0x7c6f4 处同样读取）。
- 原生命令 `0x7C560`（箭矢命中后清理路径：`[0x64]==0` 置 `[0xc0]=1`，`[0xc0]!=0` 释放 `[0xb0]`，
  z>0 → 0x7c3f0 移除，否则计时到期置 `[0x28]=1`）。

## 5. 设计

### 5.1 字段分配

- `CUnit+0x444`（float，原版无引用，仅在 0xe4db0 的另一结构体出现）：燃烧倒计时；
  `0` = 未燃烧未结算，`>0` = 燃烧剩余秒数，`-1.0f` = 已结算未燃烧（哨兵）。
- `CUnit+0x36c`：死亡计时（原版字段，ChangeState 0x2000 时清零）。
- `CUnit+0x43f`：可见性字节（Render 0x70944 读取；OnDead 1.6~2.0 闪烁会清/置）。

### 5.2 五处补丁点

| 补丁点 | 原指令 | 改为 | 作用 |
|---|---|---|---|
| 0x7385C | `bl OnDead` 0x97FF319D | `bl corpse_update` | 替代每帧 OnDead，控制尸体保留/燃烧倒计时 |
| 0x72898 | `b ChangeState(0x4000)` 0x17FF2AEA | `b corpse_dead_tail` | camp!=2 结算尾部：保留尸体并写哨兵 |
| 0x7295C | `b ChangeState(0x4000)` 0x17FF2AB9 | `b corpse_dead_tail` | camp==2 结算尾部：保留尸体并写哨兵 |
| 0x717AC | `str s0,[x19,#0x36c]` 0xBD036E60 | `bl corpse_init` | 进入死亡状态时同时清零 `[0x444]` 与 `[0x36c]` |
| 0x7C610 | `ldr w3,[x19,#0x7c]` 0xB9407E63 | `bl corpse_arrow_hook` | 箭矢落点优先检查尸体并点燃 |

### 5.3 corpse_update（x0=unit, s0=dt）

1. `t=[x0+0x444]`；`t>0` → 燃烧：`t-=dt`；写回；`t<=0` → `ChangeState(0x4000)` 移除；
   否则置 `[0x43f]=1`；若死亡计时 `[0x36c]<=2.0` 尾调 OnDead 继续动画/结算，否则 ret。
2. `t<=0`（0 或 -1 哨兵）：若 `[0x36c]<=2.0` → 尾调 OnDead；否则（timer>2.0 已结算）：
   置 `[0x43f]=1`，若 `t==0` 兜底写 -1.0f 哨兵，ret。

### 5.4 corpse_dead_tail（OnDead 两处结算尾部替代）

置 `[0x43f]=1`；若 `[0x444]==0` 写 -1.0f 哨兵；ret。燃烧中（>0）不动计时。
（原版 OnDead 的 w2=timer>2.0 与动画无关；首帧 >2.0 时经哨兵写一次后不再重复结算。）

### 5.5 corpse_init（x19=unit）

`str wzr,[x19,#0x36c]`；`str wzr,[x19,#0x444]`；ret。

### 5.6 corpse_arrow_hook（x19=fly, x20=gy, x21=gx, x22=scene, x23=cell, x24=objtype）

1. 保存 x29/x30，栈帧 0x20。
2. 先按原版判断墙反弹条件（cell+0x20 && fly+0x98 && fly+0x9a）→ 走原路径。
3. 扫 `cell+0x10` 链表：若存在存活敌方（hp>0、state 非 0x2000/0x4000、camp==fly[0x7c]）→ 原路径；
   同时记录首个 state==0x2000 且 `[0x444]<=0` 的尸体候选（x6）。
4. 无活敌且有候选 → 点燃：`[0x444]=3.0f`、`[0x43f]=1`；若已有 `[0x2f0]` 先 D1+delete+置 0；
   `ecEffectManager::Instance` → `CreateEffect("effect_burn.eff")` → `[0x2f0]`；
   `FireAt([0x54],[0x58],0,0)`；PlaySE(0x15,0)、PlaySE(0x16,0)；`fly[0xc0]=1`、`fly[0x28]=1`；
   `b ext_7C560`。
5. 原路径：`ldr w3,[x19,#0x7c]`；恢复 x29/x30；ret。

### 5.7 已知行为与限制

- 尸体保留在 cell+0x10 链表使 cell flags 位 0x80 不消失 → 尸体格暂时不能放兵/建筑
  （CheckPlaceUnit/CheckPlaceBuilding 以 flags 判占用），燃烧消失后恢复。
- `CPitch::Update` 对燃烧沥青格上 `[0x2e0]==4` 的单位会调 `SetAddState(0,9.0,150)`，
  会释放 `[0x2f0]` 燃烧特效；仅当尸体位于正在燃烧的沥青格上时出现，属边缘情况。
- 无死亡动画的单位（GetMotionAnim(7) 两种都为空）保持原版直接移除，不留尸体。
- 尸体不参与索敌/寻路/胜负判定（FindEnemyUnit/GetGridEnemy/FindMapKeyElement/CGameState
  均过滤 state 0x2000）。

## 6. 测试策略

- 本地静态：`clang` 交叉汇编 → `patch_arm64.py`（原始字断言、重定位回填、反汇编复核、
  守卫函数体校验）→ `verify_reloc_sim.py`（ASLR 基址模拟、无字面量加载）。
- 实机（平板 HA1F1T81）：第 1 关开战 → 击杀敌方 → 尸体停留不消失；我方/敌方弓箭命中尸体
  → 出现燃烧特效与音效 → 约 3 秒后尸体消失；金币只结算一次；无新崩溃（`logcat -b crash`）。

## 7. 依赖与集成点

- `tools/patch_arm64.py`：新增 5 个补丁点常量/原始字/写入与复核；`AUTO_SYMBOLS` 追加
  `corpse_update`、`corpse_dead_tail`、`corpse_init`、`corpse_arrow_hook`；
  `AUTO_EXPECTED_BRANCH` 追加 `0x3FED0,0x3D440,0x40080,0x3B4E0,0x3FDA0,0x3E300,0x3AFE0,
  0x3E5F0,0x7C560`；`AUTO_EXPECTED_DATA` 追加 `0x103FA8,0x149918`；守卫循环末项改
  `("guard_skip","corpse_update")`。
- `tools/verify_reloc_sim.py`：`CAVE2_END` 更新为新末尾；分支/数据白名单同步追加。
- 不改 `src/hook.s`（CAVE1 不动）。

## 8. 关键风险点

- 浮点比较 `fcmpe s1, #0.0` 在 clang 汇编下应可编码（`fcmpe s1, #0.0` 是合法 A64 立即数 0）。
- `str wzr, [x19, #0x444]` 与 `ldr s1, [x19, #0x444]` 的立即数 0x444 在无缩放范围（0..4095）内，合法。
- 条件分支全部只跳本地标签；外部跳转仅 `b`/`bl`。
- 新增符号后 `AUTO_CODE_END_SYMBOL=None` 会对整个 auto .text 反汇编，必须全部是有效指令。
