# 项目上下文摘要（我方单位主动进攻）

生成时间：2026-12-26 04:00:00

## 1. 相似实现分析
- `disasm/arm64/_ZN5CUnit4DoAIEv.asm`（0x72bf8）：DoAI 在 AI 启用、非编辑模式且
  `[unit+0x35c]==0` 时调用 `CActionAI::UnitMainCore(g_AI, unit)`（0x72cfc），返回后按
  `[unit+0x64]` 状态分派移动（2/4）、攻击（0x10）、待机（1）。
- `disasm/arm64/_ZN9CActionAI19PlayerNodeListOrderEP5CUnit.asm`（0x750f4）：
  消费 `CActionAI` 命令队列（每项 16 字节 `{gx, gy, CUnit*}`），对目标格被占用的
  camp==2 单位生成攻击态，对空目标格/射程外生成移动态；0x75254 的 `b.lo` 会拦截
  camp==1 单位向被占用格下令。
- `disasm/arm64/_ZN9CActionAI12UnitMainCoreEP5CUnit.asm`（0x7927c）：每帧清理 AI 字段，
  移动态沿路径推进，其余状态调用 `PlayerNodeListOrder` 与兵种 Core 后写回 unit；
  0x79814 对攻击态持续校验目标存活与射程。
- `CObjectManager::FindEnemyUnit`（0x649ec）：遍历 CObjectManager 链表，取 camp==2 且存活、
  世界坐标距离平方小于 maxDist² 的最近单位，可直接用于自动索敌。
- 既有补丁 `src/hook.s` / `tools/patch_arm64.py`：采用单块代码洞 + 字面池 `ldr x16, =地址`
  的位置无关注入写法，并内置 capstone 断言与原始字节校验。

## 2. 项目约定
- 注入代码用 Qt clang 交叉汇编（`--target=aarch64-linux-android -c`）；
  `ldr x16, =常量` 生成字面池，目标为绝对 VA，与代码洞运行地址无关。
- 新代码洞选在 `0x800a0..0x81094`（GUIMainMenuD 对齐间隙，原始全零，无重定位引用）。
- 状态与数据不得写到项目外；打包、签名密钥、输出均在项目内 `.tools/`、`.keys/`、`build/`、`dist/`。

## 3. 可复用组件清单
- `tools/patch_arm64.py`：扩展为同时加载 `hook.o` 与 `auto_hook.o`，新增两处补丁点与第二代码洞校验。
- `tools/build_apk.py`：重打包、zipalign、apksigner v1+v2+v3、verify 与 zipalign -c。
- `.tools/build-tools/android-14/`：zipalign、apksigner、aapt。
- 原游戏 PLT：`0x3ea00 CObjectManager::Instance`、`0x3f770 FindEnemyUnit`、
  `0x3b920 CActionAI::SerPlayerOrder`、`0x3e060 CActionAI::UnitMainCore`。

## 4. 测试策略
- 本地静态验证：
  - `patch_arm64.py` 断言原始指令字、代码洞零填充、越界与补丁后指令；
  - 反汇编核对 auto_hook 全文、字面池 5 个常量与禁止 `adrp/adr`；
  - APK 内 .so 与 build 一致性、apksigner verify、zipalign -c、原文件哈希保护；
  - `adb install -r` 与 `dumpsys package` 核对安装结果。
- 无法实机运行验证：平板处于 Dozing + NotificationShade 锁屏状态，按约束不绕过锁屏。

## 5. 依赖和集成点
- 补丁点：0x72cfc（UnitMainCore 调用点 -> auto_hook）、0x75254（占用格拦截 -> nop）。
- 代码洞二：0x800a0..0x80208（360 字节），上限 0x81094。
- 依赖现有数据：`g_AI` 指针槽 0x1497a8、CUnit 偏移 +0x10/+0x14 格坐标、
  +0x50 camp、+0x54/+0x58 世界坐标、+0x64 状态、+0x2cd 错误倒计时、+0x2d8 兵种、
  +0x420 UnitDef*、UnitDef+0x30 攻击射程；CActionAI 命令 vector +0x0/+0x8。

## 6. 技术选型理由
- 不重写 AI，只把自动索敌结果写入原 `SerPlayerOrder` 命令队列，由原
  PlayerNodeListOrder/UnitMainCore/兵种 Core 完成寻路、移动、攻击与动画，最大化复用且风险最小。
- 仅放宽占用格拦截并钩住 DoAI 调用点，不改敌方逻辑（camp==2 在 PlayerNodeListOrder 入口直接返回）。
- auto_hook 仅在单位空闲（state==1）且无待处理玩家指令时触发，保证玩家手动命令优先与撤退可行。
- 搜索半径 300 像素（15 格），弓手仅在射程内自动射击以沿用原逻辑，避免每帧产生错误码。

## 7. 关键风险点
- 状态值 1 是否覆盖所有实战空闲玩家单位需实机确认；若存在其他待机状态需扩展判断。
- 300 像素半径与行为节奏需实机试玩调整（可改 auto_hook.s 常量 0x43960000 重新汇编）。
- 弓手不会自动追击；敌人站在墙/不可达格时近战单位可能反复尝试并被错误倒计时节流。
- NOP 占用拦截后，玩家手动点击拥挤友方格时可能产生靠近后停步的新行为，需实机观察。
- 平板锁屏，尚未验证真正的战斗循环、目标切换、攻击动画与性能。
