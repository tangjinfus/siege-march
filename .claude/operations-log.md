# 操作日志

## 编码前检查 - 阵法批量放置与人口上限
时间：2026-12-26 03:34:00
- 已查阅上下文摘要：本任务上下文在前期会话完成分析，本轮按最新修改复核。
- 可复用组件：`tools/patch_arm64.py`、`.tools/hook.o`、`.tools/build-tools/android-14/`。
- 命名约定：汇编标签英文小写下划线；注释与文档简体中文。
- 代码风格：与 `src/hook.s` 既有寄存器分配与标签风格一致。

## 本轮操作
时间：2026-12-26 03:34 ~ 03:39
1. 重新运行 `tools/patch_arm64.py`，将修复后的 `hook.o`（坐标保存改 `str w0/w1`、状态区迁至 bss 尾页）
   写入 `build/lib/arm64-v8a/libfortress-under-siege.so`，静态校验通过。
   - 代码洞 0x132870..0x132fc8（1880 字节），页上限 0x133000。
   - batch_hook=0x132870、draw_hook=0x132c20、touch_hook=0x132e0c、tramp=0x132ea8。
2. 反汇编确认 `try_place` 入参 `str w0,[sp,#0x10]` / `str w1,[sp,#0x14]`，读取使用对应槽位正确。
3. 22 处 `ldr x16` 字面池目标逐一核对，全部命中预期函数地址，无异常目标。
4. Python 模拟六种阵法（含中心单位）：81/100/80/100/71/50，坐标唯一且不含重复中心。
5. 下载 build-tools r34：Google 源 TLS 握手失败，改用腾讯镜像续传完成（58,253,258 字节），
   校验 zip 并通过，解压到 `.tools/build-tools/android-14/`。
6. 使用 JDK17 keytool 在 `.keys/fortress.p12` 生成项目内签名密钥（别名 fortress）。
7. 新增 `tools/build_apk.py`：重打包（替换 arm64 .so、剔除旧 v1 签名条目）→ zipalign →
   apksigner 签名（v1+v2+v3，禁用 v4）→ verify 与 zipalign -c 校验。
   - 首次仅 v2 签名时 apksigner verify 因 minSdk=14 报缺少 MANIFEST.MF，改为 v1+v2 后通过。
8. 清理测试残留 `src/test*.s`、`.tools/t.*`、`.tools/test*.o` 与中间 APK。
9. 输出 `dist/要塞围城-阵法和批量放置-1.4.6.apk`（48,796,635 字节）。
   - APK 内 arm64 .so sha256 与 build 一致：`e4108fe960659c2b9d445b2878d4acee296c5699989f5ede7a72c5a511d0a118`
   - APK sha256：`a92ea7889dea7922ce4108e02ab9bedc93bc8414650a8b6dd4e1c83cad06b37c`
   - 原 APK sha256 保持 `addbc138c32c499cff366c93d0bf599dbf0f1405844b7e415ff4dcabafecf27c`（未修改）。
10. aapt dump badging 确认：`com.easytech.fortresshd` 1.4.6(8)，minSdk 14，targetSdk 33。

## 编码后声明
- 复用：沿用既有 `hook.s` 落兵流程与原游戏 `AddEditElment`/`PlaceUnit`/`DelEditElment` 机制，
  未新增游戏逻辑重复实现；打包直接调用官方 build-tools。
- 遵循项目约定：注入代码使用已验证的位置无关写法，状态区位于 bss 尾页保证清零。
- 写入范围：全部位于 `D:\github\my\test-c\fortress-mod\` 内（含 `.claude/`、`.tools/`、`.keys/`、`build/`、`dist/`）。

## 编码前检查 - 我方单位主动进攻
时间：2026-12-26 03:52:00
- 已查阅上下文摘要：`context-summary-auto-attack.md` 与既有阵法摘要。
- 可复用组件：`tools/patch_arm64.py`、`tools/build_apk.py`、原游戏 `SerPlayerOrder`/`UnitMainCore`/
  `PlayerNodeListOrder`/`FindEnemyUnit`，不重复实现寻路、攻击或动画。
- 命名约定：汇编标签英文小写下划线，注释与文档简体中文。
- 代码风格：与 `src/hook.s` 相同的帧保存、字面池 `ldr x16, =地址` 与 `blr/br` 写法；新文件独立汇编
  放入第二代码洞，不改动旧代码洞布局。
- 不重复造轮子证明：确认现有 DoAI→UnitMainCore→PlayerNodeListOrder 已具备攻击/追击状态机，
  仅缺少自动索敌入口与占用格放行，因此只新增 360 字节钩子与一条 nop。

## 本轮操作 - 主动进攻（2026-12-26 03:52 ~ 04:00）
1. 核对原始指令：0x72cfc=`0x97ff2cd9`（bl 0x3e060 UnitMainCore），
   0x75254=`0x54000883`（b.lo 0x75364 占用格拦截）。
2. 新增 `src/auto_hook.s` 并汇编为 `.tools/auto_hook.o`（.text 360 字节，0x168）：
   - camp==1、非城墙、state==1、无错误倒计时、兵种过滤（排除 7/8/大于 0xa）；
   - 命令队列扫描：存在该单位待处理指令时跳过自动索敌（玩家命令优先）；
   - `CObjectManager::Instance` → `FindEnemyUnit(x,y,300.0f)` → 弓手(4/5)射程判定 →
     `SerPlayerOrder(g_AI, unit, enemy_gx, enemy_gy)` → 尾调 `UnitMainCore`。
3. 更新 `tools/patch_arm64.py`：支持两个目标文件与第二代码洞 `0x800a0..0x81094`（360 字节），
   新增 0x72cfc `bl 0x800a0`、0x75254 `nop` 两处补丁及其原始字校验、字面池与禁止 adrp/adr 校验。
4. 运行补丁脚本，静态校验通过：
   - 输出 .so sha256 `5226ccf36c44183ce58c768b58ca5fb3ad19d192274e65eb58fe5932f323e261`
   - 字面池 `0x1497a8/0x3ea00/0x3f770/0x3b920/0x3e060` 全部符合预期。
5. 反汇编补丁后 .so 核对 DoAI 钩子点、PlayerNodeListOrder 8 字节窗口与 auto_hook 全文。
6. 更新 `tools/build_apk.py` 输出名为 `dist/要塞围城-阵法与主动进攻-1.4.6.apk` 并重打包签名：
   - APK 48,796,635 字节，sha256 `9e1c3619ed2cffc01c7a9af9c6c99752ee5e7e8f5265af3b2e714af261192e22`
   - apksigner verify 显示 v1/v2/v3 通过，zipalign -c 通过，APK 内 .so 与 build 一致。
7. `adb install -r` 覆盖安装到平板 HA1F1T81 成功（Success）；`dumpsys package` 显示
   versionName 1.4.6、lastUpdateTime 2026-12-26 03:57:58。平板仍为 Dozing/NotificationShade，
   未绕过锁屏，实机战斗未验证。
8. 原始 APK 与 `apk/` 下原始 .so 哈希未变。

## 编码后声明 - 主动进攻
- 复用：自动索敌结果走原 `CActionAI::SerPlayerOrder` 命令队列，由原 `PlayerNodeListOrder`、
  `UnitMainCore` 与各兵种 Core 完成状态切换、寻路、移动与攻击；未实现新的寻路或伤害逻辑。
- 遵循约定：所有新增代码/文档/产物位于 `D:\github\my\test-c\fortress-mod` 内；未修改旧代码洞；
  新代码无 adrp/adr，字面池常量经脚本断言。
- 写入范围：`src/auto_hook.s`、`tools/patch_arm64.py`、`tools/build_apk.py`、`.tools/auto_hook.o`、
  `build/`、`dist/`、`.claude/`；无项目外写入。

## 编码前检查 - 攻城与占领（阶段一）
时间：2026-12-26 05:10:00
- 已查阅上下文摘要：`.claude/context-summary-city-siege-phase1.md`。
- 将使用的可复用组件：
  - `tools/patch_arm64.py` - 组装两处代码洞与补丁点、静态校验；
  - `tools/build_apk.py` - 重打包签名；
  - 原游戏 `UnitMainCore`/`SerPlayerOrder`/`PlayerNodeListOrder`/`MeleeAttack`/`RangeAttack`/
    `CBuilding::BeAttacked`/`SetGridElment`/`PlaceBase`/`PlaceBuilding` - 攻防、寻路、占领生成。
- 命名约定：汇编标签英文小写下划线（`.Lsiege_handle`、`.cap_loop1` 等），文档与注释简体中文。
- 代码风格：与 `src/auto_hook.s` 相同帧保存、字面池 `ldr x16, =地址`、`blr/br x16` 尾调约定。
- 不重复造轮子证明：已查 `full_arm64.asm` 确认原生攻击循环对 camp==2 建筑有效、
  `PlayerNodeListOrder` 具备建筑旁空闲格重定位、`SetGridElment` 具备原生基地生成链路，故不新写
  寻路、伤害或生成逻辑，仅新增 2000 余字节钩子代码并更新字面池断言。

## 本轮操作 - 攻城与占领（阶段一，2026-12-26 05:10 ~ 05:25）
1. 逐一核对关键地址与字段：`0x3c9c0 memmove`、`0x3bd20 CScene::SetGridElment`、
   `0x3b920 SerPlayerOrder`、`0x3e060 UnitMainCore`、`0x3ea00 Instance`、`0x3f770 FindEnemyUnit`；
   CBuilding::Init 确认 `obj+0x18=def+0x14`(宽)、`obj+0x1c=def+0x18`(高)；PlaceBuilding 确认
   足迹原点 `obj+0x10/+0x14`；`CUnit::Attack` 真实 0x71d70 仅检查 hp>0 后 ChangeState(0x10)，
   不解引用 `+0x2d0`；`SetGridElment` 调用点确认参数 `x0=scene,w1=x,w2=y,w3=type,w4=id,
   s0=percentHP,w5=flag`；玩家点击下令路径（0x47f50）确认对任意点击格调用 SerPlayerOrder，
   点敌方建筑格可被钩子拦截。
2. 重写 `src/auto_hook.s`（2392→2528 字节，代码洞二 0x800a0..0x80a80，上限 0x81094）：
   - 入口调用 `siege_tick`；保留 camp==1、非城墙、兵种过滤、命令队列扫描；
   - 命令队列命中敌方存活 CBuilding 时记入 `unit+0x441/442/443` 并用 memmove 移除条目；
   - `siege_handle` 矩形最小格距² ≤ max(trunc(def+0x30²),2) 时写原生攻击态并直接 ret 回 DoAI；
     射程外移动态(2/4)交回 UnitMainCore，空闲时 SerPlayerOrder 后交回 UnitMainCore；
   - 自动索敌保留 300 像素近敌逻辑；无近敌或弓手超射程时 `find_near_building` ±12 格设意图；
   - `city_scan`（mode 0 收集原点候选 ≤48，mode 1 早退）、`capture_city`（候选周围环半径
     0..6 由近及远调用 SetGridElment 放 Wooden Keep 150，失败回退 Big Church 110，验证
     flags&0x200/obj 或 obj type==3）、`siege_tick` 按 CScene* 变化重置状态机。
3. 一次汇编发现的修正：模拟显示 map01 唯一帐篷 (10,38) 下方紧邻 barrier 行，±1 偏移放不下
   5×4 基地，故改为切比雪夫环半径 0..6 搜索；Python 占位模型验证 13 张含敌城地图所有候选均
   存在 5×4 可放位置（最大所需半径 2，map01 为 2）。
4. 更新 `tools/patch_arm64.py`：`AUTO_LITERALS` 改为 9 项
   `0x1497A8,0x3C9C0,0x3B920,0x3EA00,0x3F770,0x3E060,0x17ADC8,0x149770,0x3BD20`，
   字面池校验改为按实际 `ldr x16` 目标解析并限制 adrp/adr 检查在代码区；补丁脚本运行通过：
   - 代码洞一 1880 字节；代码洞二 2528 字节（0x800a0..0x80a80）；
   - 输出 .so sha256 `3c3b512efcd9bf145d1db803df638ac1cfb350cfb4d44f5b43330d68af39aff6`。
5. 更新 `tools/build_apk.py` 输出名 `dist/要塞围城-攻城与占领-1.4.6.apk` 并重打包：
   - 48,796,635 字节，sha256 `5f834b87d464c1b47b8c44f710ebf44d9f606f6d64e9aae10aace03c1c88f5a5`；
   - 条目 879；apksigner verify v1/v2/v3 均 true；zipalign -c -p 4 通过；
   - APK 内 arm64 .so 与 build 一致；原 APK、原 .so 哈希未变。
6. `adb install -r` 覆盖安装到平板 HA1F1T81 成功（Success）；`dumpsys package` 显示
   versionName 1.4.6、lastUpdateTime 2026-12-26 05:20:25；平板 mWakefulness=Dozing 仍锁屏，
   未绕过锁屏，实机战斗与占领未验证。

## 编码后声明 - 攻城与占领（阶段一）
- 复用：攻城状态写入原生 attack 态后由 DoAI→Attack→OnAttack→MeleeAttack/RangeAttack→
  CBuilding::BeAttacked 完成伤害；移动由 SerPlayerOrder→PlayerNodeListOrder→UnitMainCore 寻路；
  占领由 CScene::SetGridElment→CheckPlaceBase/CreateBase/PlaceBase 原生生成；未新写寻路、
  伤害、动画或建筑生成逻辑。
- 遵循约定：位置无关、无 adrp/adr、字面池 9 项经脚本断言；状态放 bss 尾页未用空间
  0x17adc8..0x17adf4（状态 + 48×4 候选）；CUnit 意图使用全文零引用的 +0x441..+0x443。
- 写入范围：`src/auto_hook.s`、`tools/patch_arm64.py`、`tools/build_apk.py`、`.tools/auto_hook.o`、
  `build/`、`dist/`、`.claude/`；无项目外写入（内联 Python 仅只读分析，无落盘）。

## 编码前检查 - 大地图与敌城（阶段二）
时间：2026-12-26 05:40:00
- 已查阅上下文摘要：`.claude/context-summary-big-map-phase2.md`。
- 将使用的可复用组件：
  - `apk/assets/map01.map` / `map01.xml` - 玩家城堡区域（x≥39）整块复制并右移 +28；
  - `apk/assets/*def*.xml` - 帐篷/装饰名称与足迹尺寸、阵营；
  - `tools/build_apk.py` - 重打包签名链路，扩展为 .so + assets 替换表；
  - 阶段一 `siege_tick` 占领机制 - 不改代码，仅用 Python 占位模型复测本图 19 个候选。
- 命名约定：Python 小写下划线；输出沿用游戏原格式（.map 头 12 int + 0x18 字节记录，
  XML `<Map ...><Grid .../></Map>`）；注释与文档简体中文。
- 代码风格：与 `tools/build_apk.py` 一致（标准库、显式路径、assert 断言、中文输出）。
- 不重复造轮子证明：未新写地图编辑器或打包器，仅用 Python 标准库 struct/xml 解析原图与
  定义 XML 并按既定布局输出；打包复用既有 build-apk 流程与 build-tools。

## 本轮操作 - 大地图与敌城（阶段二，2026-12-26 05:40 ~ 05:47）
1. 复核原图与资源：`bg01..03` 仅 2 张共 32 子块，`bg04..14` 3 张；其中 `bg09..14` 第三张
   仅子块 0..7 有内容 → 有效子块上限 40（8 列 x 5 行 = 96x60 格）。map01 二进制与 XML 830 条
   一一对应，type/名称/ID 对应关系核对一致（单位 19、装饰 19、建筑 3、塔 2、基地 1、门 2、
   墙 30、坑 16、障碍 718、栅栏 20）。
2. 新增 `tools/gen_big_map.py`（标准库 struct/xml/deque，无外部依赖），定稿参数：
   - 头 `(96, 60, 68, 0, 26, 44, 58, 0, 36, 44, 10, 863)`；背景 bg=10/XML bg=11，
     cols=ceil(96/12)=8、rows=ceil(60/12)=5、blocks=40 与 bg11 已绘制子块一致；
   - 玩家城堡复制原 map01 x>=39 的 454 条记录并右移 +28（x 67..93），保留既有重叠不动；
   - 补边界 barrier 375 格：顶行 y=0 x0..66、右列 x=94/95、底两行 y=58/59，左列开放；
   - 敌营 5 座 Big Enemy Tent(109,3x3)：(27,48)(19,43)(33,43)(19,51)(33,51) 与
     14 座 Enemy Tent(108,2x2)：(20,39)(24,39)(28,39)(32,39)(20,54)(24,54)(28,54)(32,54)
     (15,43)(15,47)(15,51)(38,43)(38,47)(38,51)，总 HP 10800，候选 19<=48；
   - 装饰 15 个（tree 6/well/broken well/sign/broken house/corpse/flag enemy），barrier=0 可通行；
   - XML 逐条镜像同序输出，无 BOM、LF 换行。
3. 运行 `tools/gen_big_map.py`（首次两处断言修正：复制记录保留原图既有重叠；背景块数按
   12 格/块计算），最终全部断言通过：
   - 记录 863 条（边界 375 + 复制 454 + 帐篷 19 + 装饰 15）、占用 988/5760 格；
   - 文件大小 48+863*24=20760 字节；map01.map sha256
     `a782763a78495edbbc5f586de8ce69d62c8bcdd5169c86a9bb5b6cdddf2c1d0d`；
     map01.xml 43486 字节 sha256 `9acb7e851cf34ee9118bc765ca1d44da99ecf7ae19c178e9c63609170fed36f7`；
   - level01.xml 波次 gy 7..36 共 29 个值，入口 (0,gy)→城堡前 (66,23) BFS 29/29 可达；
   - 城堡外 (69,23)→19 座帐篷邻格 BFS 全部可达；城门可通行假设下城内 (79,25)→城外可达；
   - 占领模拟：19 个候选全部在环半径 0 即可放 5x4 Wooden Keep，不侵入波次通道。
4. 扩展 `tools/build_apk.py`：新增原始 APK sha256 断言、`REPLACEMENTS` 替换表（.so +
   assets/map01.map + assets/map01.xml）、命中完整性断言、显式剔除残留 `stamp-cert-sha256`、
   签名后回读 APK 核对条目数与替换条目逐字节一致；输出改为 `dist/要塞围城-大地图-1.4.6.apk`。
   - 打包结果：48,796,635 字节 sha256
     `d2572b2bf6c5365e5f4689c14a19fb0c130a4847a8fe8eed3c4bb1d6e19fb3f1`；
   - 条目 879（含 v1 签名条目 3）；apksigner verify v1/v2/v3 均 true；zipalign -c -p 4 通过；
   - APK 内 map01.map/xml 与 build 一致，level01.xml 与 apk/assets 原文件一致，.so 为阶段一
     补丁 `3c3b512e…`；原始 APK 哈希保持 `addbc138…` 未变。
5. `adb install -r` 覆盖安装到平板 HA1F1T81 成功（Success）；`dumpsys package` 显示
   versionName 1.4.6、lastUpdateTime 2026-12-26 05:43:55；平板 mWakefulness=Dozing、
   mCurrentFocus=NotificationShade 仍锁屏，未绕过锁屏，实机未验证。

## 编码后声明 - 大地图与敌城（阶段二）
- 复用：玩家城堡 454 条记录、名称与障碍/门/墙布局全部来自原 map01；帐篷/装饰名称与足迹
  尺寸来自既有定义 XML；打包复用 `tools/build_apk.py` 与官方 build-tools；占领与波次未改
  任何游戏代码，仅用 Python 占位模型按阶段一逻辑模拟验证。
- 遵循约定：脚本位于 `tools/`，输出位于 `build/bigmap/` 与 `dist/`；XML 无 BOM、LF 换行；
  记录顺序二进制与 XML 一致；生成脚本内置全部断言，可重复运行。
- 写入范围：`tools/gen_big_map.py`、`tools/build_apk.py`、`build/bigmap/map01.map`、
  `build/bigmap/map01.xml`、`build/fortress-mod-unsigned.apk`、
  `build/fortress-mod-aligned.apk`、`dist/要塞围城-大地图-1.4.6.apk`、
  `.claude/context-summary-big-map-phase2.md`、`.claude/operations-log.md`、
  `.claude/verification-report.md`；全部位于 `D:\github\my\test-c\fortress-mod` 内，无项目外写入。

## 补充操作 - 实机验证尝试（2026-12-26 05:45，用户授权）
1. `input keyevent WAKEUP` + 上滑 + MENU + `cmd window dismiss-keyguard` 后屏幕已亮
   （mWakefulness=Awake），但 `dumpsys trust` 显示机主 `deviceLocked=1`（安全锁屏，需凭据），
   焦点仍为 NotificationShade，`screencap` 返回 0 字节（安全锁屏禁止截屏）。
2. `monkey -p com.easytech.fortresshd 1` 后游戏进程存活（pid 21925）、
   ResumedActivity 为 `com.easytech.fortresshd/.FortressActivity`、SurfaceFlinger 有对应
   Activity 记录，logcat 无 FATAL/SIGSEGV/tombstone。游戏已置顶等待解锁后直接查看。
3. 未获知锁屏凭据，未尝试猜测/绕过，实机画面与玩法验证仍待用户解锁或提供解锁方式后继续。
   验证尝试产物：`.cache/acceptance/lock.png`、`game01.png` 均为 0 字节空文件（安全锁屏所致）。

## 编码前检查 - 全图索敌与放置限制（2026-12-26 15:20 ~ 15:47，历史会话补记）
时间：2026-12-26 15:20:00
- 依据：用户五项需求中的第 1 项（自动索敌取消 300px 半径、远程兵也追击、去掉 ±12 格范围）、
  第 2 项（取消准备阶段士兵放置范围限制）、第 3 项（取消建筑布设区域限制）。
- 可复用组件：`src/auto_hook.s` 既有 `siege_tick`/`city_scan`/`siege_target_info`/`find_near_building`、
  `tools/patch_arm64.py` 原始字断言与反汇编校验、`tools/verify_reloc_sim.py`、`tools/build_apk.py`。
- 命名约定：汇编标签英文小写下划线，注释与文档简体中文；沿用 ext_<VA> 重定位约定。
- 不重复造轮子证明：`FindEnemyUnit` 已有距离过滤与 camp==2 过滤（0x649ec：`fmul s8,s2,s2` 后
  `fcmpe s3,s8`，距离平方严格小于 maxDist²），只改传入 maxDist 即可全图；放置限制只需改写两处
  条件分支，保留 `CheckPlaceUnit` 与足迹格循环的地形/占用校验，不新增校验逻辑。

## 本轮操作 - 全图索敌与放置限制（2026-12-26 15:20 ~ 15:47）
1. `src/auto_hook.s`：
   - `.Lauto_target`：`FindEnemyUnit` 的 maxDist 由 `movz w16,#0x4396,lsl#16`（300.0f）改为
     `movz w16,#0x4980,lsl#16`（0x49800000=1048576.0f，2^20，远超 96x60 大地图对角约 2264px）；
     删除弓手(4/5)射程判定分支与 `.Lorder_enemy` 标签，所有兵种统一
     `SerPlayerOrder(g_AI, unit, enemy_gx, enemy_gy)`；修正取 g_AI 后 `mov x0,x16; mov x1,x19`
     的调用寄存器顺序。
   - `find_near_building` 重写：不再扫 ±12 格包围盒（原 rows/flags 扫描），改为遍历攻城状态区
     候选表（`ext_17adc8`：`+0x0c` 候选数、`+0x18` 起每项 4 字节 `{byte x, byte y}`），逐项调用
     `siege_target_info` 校验存活后取全图最近建筑；栈帧改为 0x60 保存 x20..x28。
   - 汇编 `.tools/auto_hook.o`：`.text` 2204 字节（0x89c），代码洞二 `0x800a0..0x8093c`。
2. `tools/patch_arm64.py` 新增两个补丁点（含原始字断言、写入、反汇编复核与 `enc_b` 双重校验）：
   - `PATCH_UNIT_PITCH=0x708E4`：`0x35FFFE80`（cbnz w0, 0x708b4）→ `0x17FFFFF4`（b 0x708b4），
     `CUnit::CheckPlace` 不再调用 `IsInPitchRect`（0x3c790）部署区域校验；
   - `PATCH_BUILDING_RECT=0x6A0BC`：`0x540004C0`（b.eq 0x6a154）→ `0xD503201F`（nop），
     `CScene::CheckPlaceBuilding` 跳过 camp==1 的场地矩形检查。
3. `tools/verify_reloc_sim.py`：`CAVE2_END` 0x80A18 → 0x8093C；外部目标元组未变。
4. 运行 `patch_arm64.py` 与 `verify_reloc_sim.py` 均通过：
   - 代码洞一 1648 字节（384 指令），代码洞二 2204 字节（551 指令，外部分支 8、adrp+lo12 11）；
   - 输出 .so sha256 `ce8c716150c6d3fcb732d487930fd5ee76ac44a31b1d9649686980656421ba7f`。
5. 运行 `tools/build_apk.py` 重打包为 `dist/要塞围城-大地图-1.4.6.apk`（48,796,635 字节，
   sha256 `5e3841ee4b22f94e0eb6b0e38adfa9a7c8d3c9134c9e725e4281733e9b51c35a`），APK 内 .so 哈希一致。
6. `adb install -r` 安装到平板 HA1F1T81 成功；游戏启动到主菜单并进入故事模式大地图关卡；
   截图显示蓝方单位已出城主动追击红方（全图索敌生效）。

## 编码后声明 - 全图索敌与放置限制
- 复用：自动索敌结果仍走原 `SerPlayerOrder`→`PlayerNodeListOrder`→`UnitMainCore` 状态机；
  建筑候选来自既有 `siege_tick`/`city_scan`；放置限制仅跳过范围判断，仍由原 `CheckPlaceUnit`
  与 `CheckPlaceBuilding` 足迹循环做地形/占用校验。
- 遵循约定：无 adrp 字面池裸地址，新增分支编码经 `enc_b` 校验；状态区与候选表沿用既有布局。
- 写入范围：`src/auto_hook.s`、`tools/patch_arm64.py`、`tools/verify_reloc_sim.py`、
  `.tools/auto_hook.o`、`build/`、`dist/`、`.claude/`；无项目外写入。

## 补充操作 - 实机后续问题记录（2026-12-26 16:00 ~ 18:00，只读观察）
1. 实机试玩反馈：全图追击仅个别单位响应（上墙/驻守单位未动）；游戏在 16:17:10（pid 15188）与
   16:51:54（pid 27914）两次原生崩溃，崩溃点 `CActionAI::FindMapKeyElement()+612`（0x78a00），
   由 `CGameManager::Update+712`（0x454d8）调用，`[g_AI+0x3f8]` rows 指针为 -1。
2. 该问题由另一会话继续排查（只读分析，尚未修改代码或提交修复）；本会话未做任何修改。
3. 用户后续提出：死亡单位尸体不自动消失、被箭矢射中后燃烧消失；战斗经验值与实时升级/去等级上限；
   批量指挥模式——均未实施。

## 补充操作 - 仓库补全上传（2026-12-26 18:00 ~ ）
1. 用户指出远端仓库缺少解包资源与未提交改动，要求整理上传。
2. 新增 `.gitattributes`（`apk/** -text`、二进制类型、`build/bigmap/map01.xml eol=lf`）；
   调整 `.gitignore`：放开 `apk/`、`orig/`、`build/bigmap/`、`build/lib/arm64-v8a/libfortress-under-siege.so`，
   新增忽略 `.cc-connect/`、`build/` 其余中间 APK。
3. 新增 `orig/fortress-1.4.6-original.apk`（从项目上级目录原包复制，sha256 `addbc138…` 一致，
   供 `build_apk.py` 脱离外部路径复现）；新增 `docs/screenshots/` 5 张干净实机截图；
   更新 `README.md` 目录结构、功能列表（全图索敌与两个放置限制补丁）与构建说明。
4. 验证：`apk/` 880 文件与原始 APK 逐条目逐字节一致；`patch_arm64.py` 与 `verify_reloc_sim.py`
   重跑通过（.so sha256 `ce8c7161…`）。
5. 提交并推送 `tangjinfus/siege-march` main（含代码改动、`apk/`、`orig/`、`build/bigmap/`、
   `build/lib/arm64-v8a/`、`disasm/full_x86_64.asm`、`docs/screenshots/`、文档更新）。
   未入库：`dist/`（APK 大文件）、`.keys/`、`.cache/`（含设备令牌）、`.cc-connect/`、`.tools/build-tools/`。

## 本轮操作 - 去等级限制（2026-12-27 00:30 ~ 01:50）
1. 只读调查结论（沿用并修正）：
   - 等级限制来源仅为 `CUpgradeManager::Upgrade` 0x73b70（0x73bb4 `cmp w1,w0` + 0x73bb8 `b.lt`）
     与 `IsMaxLevel` 0x73c34（0x73c78 `cmp w1,w0` + 0x73c80 `cset w0,eq`），比较对象为
     `upgradedef.xml` 的 `maxlevel` 属性（解析器 0x594c0 写入 def+0x24）。
   - 属性公式（`CUnit::SetLevel` 0x70bfc 与 GUI 两处预览 0x532a0/0x52858）无上限；
     `csel w4,w4,w5,gt` 语义为 `max(bonus,10)`（下限 10），不是封顶 10。
   - base/building/stronghold 不放开：basedef 仅 1..4 级，GUI base 分支 0x5364c/0x52900
     读 def 后无判空。
2. 实施方案（数据驱动，不改 .so）：
   - 新增 `tools/gen_upgradedef.py`：只读 `apk/assets/upgradedef.xml`，仅改写 unit 组 16 项
     （id 0..15，含 Arthur）`maxlevel` 为 9999，保持 CRLF/无 BOM/其余字节不变，输出
     `build/xml/upgradedef.xml`（6760 字节，sha256 c77be66f…）。
   - `tools/build_apk.py` 的 `REPLACEMENTS` 新增 `assets/upgradedef.xml` 条目。
   - `.gitignore` 放开 `!build/xml/`；`.gitattributes` 新增 `build/xml/upgradedef.xml text eol=crlf`。
3. 构建与安装：
   - `python tools/gen_upgradedef.py` 通过（16 项 9999，building/stronghold 未动）。
   - `python tools/build_apk.py` 通过：替换条目 4 个（.so、map01.map、map01.xml、upgradedef.xml），
     输出 `dist/要塞围城-大地图-1.4.6.apk` 48,796,635 字节，sha256
     `9ff263002136b50ddc1a0da00ca028d12c10b137bf71506a5ce12394944ce653`；APK 内 .so 仍为
     `b610ba8a…`、upgradedef 为 `c77be66f…`。
   - `adb install -r` 成功（lastUpdateTime 2026-12-27 01:33:26）。
4. 实机验证（平板 HA1F1T81）：
   - 升级界面长矛兵（Spearman，base hp75/atk18）从 LV1 连续点到 LV20、LV60、LV100，
     按钮始终可点、等级文本 l20/l60/l100 正常；LV20 显示 hp217/atk53，与公式
     hp=75+trunc(75*0.1*19)=217、atk=18+ceil(18*0.1*19)=53 一致；LV100 显示 hp817/atk197，
     与 75+742=817、18+179=197 一致。原上限 10 级已突破。
   - 第 1 关（96x60 大地图）开始战斗：友军自动出城迎击并取得 Victory（战术等级专家），
     正常进入第 2 天部署界面；全程无新崩溃（`logcat -b crash` 12-27 01:36:53 后无新增）。
5. 已知既有崩溃（非本次改动引入）：`draw_hook` 在非战斗/无选中建筑界面调用
   `GUIBuildPanel::GetSelectedItemType()`（0x4bbd8）时 x0 为空，导致 12-27 00:27:53 与
   01:36:53 两次崩溃（`#01 pc 0x132c4c`）。该问题用户已明确取消修复（第40条），本次未处理。

## 编码前检查 - 去等级限制
- 已查阅上下文摘要：`.claude/context-summary-去等级限制.md`
- 复用组件：`tools/build_apk.py` 的 REPLACEMENTS 机制；`tools/gen_big_map.py` 的生成脚本风格。
- 命名/风格：沿用脚本小写命名、中文注释、断言失败即退出、输出仅写 build/ 与 dist/。
- 不重复造轮子：确认无现有脚本改写 upgradedef；build_apk.py 替换表机制可直接复用。

## 编码后声明 - 去等级限制
- 复用：APK 替换表（build_apk.py）与既有 assets 替换验证路径（map01 已实证）。
- 遵循约定：未修改 `apk/` 原始资源；生成副本放 `build/xml/`；中文注释与输出；脚本内置断言。
- 对比相似实现：`gen_big_map.py` 输出 map01.*，本脚本输出 upgradedef.xml，结构一致。
- 未重复造轮子：未新增任何 .so 代码洞或重定位逻辑，无需改 patch_arm64.py/verify_reloc_sim.py。
- 写入范围：`tools/gen_upgradedef.py`、`tools/build_apk.py`、`.gitignore`、`.gitattributes`、
  `build/xml/upgradedef.xml`、`dist/`、`.claude/`、`.cache/`；无项目外写入。

## 本轮操作 - 尸体持久化与箭矢燃烧（2026-12-27 10:00 ~ 12:00）
1. 只读调查结论：
   - `CUnit::OnDead` 0x727c8 的 w2=(timer>2.0) 与死亡动画无关，不阻断会每帧重复结算金币；
     结算尾部 0x72898/0x7295c 原为 `b ChangeState(0x4000)` 直接移除尸体。
   - `CUnit::Update` 0x73854 `bl OnDead`（0x7385c 原字 0x97FF319D）是每帧死亡状态入口。
   - `ChangeState` 0x2000 分支 0x717ac `str s0,[x19,#0x36c]`（0xBD036E60）清零死亡计时。
   - `CFlyObject::Update` 0x7c610 `ldr w3,[x19,#0x7c]`（0xB9407E63）是箭矢落点判定入口；
     原生沥青点燃路径 0x7c6f4 调 PlaySE(0x15/0x16) + `CPitch::Burn`（effect_burn.eff @0x103fa8）。
   - `CUnit+0x444` 全二进制无 CUnit 引用，用作燃烧计时字段；`[0x2f0]` 为单位特效槽，
     由 `CUnit::Update` 0x7373c 每帧 Update+IsLive 回收、`CUnit::Render` 0x70a6c 渲染。
2. 实施方案（`src/auto_hook.s` 追加 4 个函数 + 5 个补丁点，CAVE2 用至 0x80BD4）：
   - `corpse_update`：0x7385c 替代 `bl OnDead`，按 `[0x444]` 状态机控制燃烧倒计时与保留。
   - `corpse_dead_tail`：0x72898/0x7295c 替代 `b ChangeState(0x4000)`，保留尸体并写 -1.0f 哨兵。
   - `corpse_init`：0x717ac 清零 `[0x36c]` 与 `[0x444]`。
   - `corpse_arrow_hook`：0x7c610 替代 `ldr w3,[x19,#0x7c]`，无活敌时点燃同格尸体并走 0x7c560。
3. 构建与静态校验：
   - clang 交叉汇编 `.tools/auto_hook.o` .text 0xb34；`patch_arm64.py` 通过（auto_hook 717 条指令、
     外部分支 15、adrp 页 3；hook 384 条）；`verify_reloc_sim.py` 通过（cave1 384、cave2 717）。
   - `.so` sha256 `6dc6d9f794a07583a2badb9d53314ce0fa5cbd8f7cdba655aee458433f2e320d`。
   - APK 48,796,635 字节 sha256 `6494f3d0c8b0fb2d41b35c998a70d451b6a4605dba7b8e4409796efc80fbebae`，
     `adb install -r` 成功。
4. 实机验证（平板 HA1F1T81，第 1 关 96x60 大地图）：
   - 第 2/3 天战斗自动索敌接战、Victory 专家/大师正常进入下一天；混战后多具敌方尸体
     （持斧维京人等）持续可见不消失（`verify43_16.png`→`verify43_18.png` 间隔 4 秒以上）。
   - 第 4 天部署批量放置 81 名弓箭手（竖阵，97→16/1001 显示，金币 9897060→98950580），
     开战后弓手齐射，Victory 专家 +186。
   - 第 5 天弓手齐射 + 近战接战，`verify43_d5_5/6/7/8` 可见箭矢飞行与敌方尸体，
     Victory 专家 +386；全程 pid 6195 存活，`logcat -b crash` 无新增。
   - 金币只结算一次：第 5 天从 98950766 递增至 98951152（+386），未见重复结算。
5. 已知行为与限制（记入上下文摘要）：尸体留在 cell+0x10 链表使 flags 0x80 置位，
   尸体格暂不能放兵/建筑，燃烧消失后恢复；无死亡动画单位保持原版直接移除。

## 编码前检查 - 尸体持久化与箭矢燃烧
- 已查阅上下文摘要：`.claude/context-summary-尸体与燃烧.md`
- 复用组件：`ecEffectManager::Instance`/`CreateEffect`/`FireAt`、`ecEffect::~ecEffect` D1、
  `operator delete`、`CSoundRes::PlaySE`、`CUnit::ChangeState`/`OnDead`。
- 命名/风格：沿用 `ext_<VA>` 外部符号、本地标签 `.cah_*`/`.cu_*`/`.cdt_*`、中文注释。
- 不重复造轮子：复用原生 `[0x2f0]` 特效槽与 `CUnit::Update` 回收逻辑，未新增特效管理代码。

## 编码后声明 - 尸体持久化与箭矢燃烧
- 复用：尸体保留复用原 `OnDead` 结算与 `ChangeState(0x2000)` 死亡动画；燃烧特效复用
  `effect_burn.eff` 与原生 `[0x2f0]` 槽；箭矢命中复用原生 0x7c560 清理路径。
- 遵循约定：全部外部分支为无条件 `b`/`bl`，条件分支仅跳本地标签；无字面量绝对地址；
  auto .text 全量反汇编校验通过。
- 对比相似实现：`SetAddState` 0x72adc 的 `CreateEffect → [0x2f0] → FireAt` 路径与
  `CPitch::Burn` 0x665d0 的 `effect_burn.eff` 路径均被直接复用。
- 写入范围：`src/auto_hook.s`、`tools/patch_arm64.py`、`tools/verify_reloc_sim.py`、
  `.tools/auto_hook.o`、`build/`、`dist/`、`.claude/`、`.cache/`；无项目外写入。
