# 要塞围城（Fortress Under Siege）二进制补丁工程

面向 EasyTech 2011 年 Android 游戏《要塞围城》（`com.easytech.fortresshd` v1.4.6 build 8，
arm64-v8a）的 arm64 二进制补丁与注入工程。原游戏仅有已剥离符号的 `libfortress-under-siege.so`，
本工程通过反汇编定位 + 代码洞注入汇编实现新功能，并重打包为可安装 APK。

## 当前已验收基线（2026-12-28）

当前任务继续维护原生 arm64 APK 补丁，不是 Godot 重写。`combat-3` 的我方集体索敌、
首局/第二局远程追击及防御工事区域限制修复，已经由用户实机复测并报告没有剩余问题。
自动验证包含 48 项原生执行/打包测试、4 个 ASLR 基址及 ELF/签名检查；USB 只检查
安装指纹和 300 秒冷启动存活，不代替用户的玩法验收。禁止截图、读取图片或盲点 UI。

- APK：[fortress-repair-combat-3.apk](https://github.com/tangjinfus/siege-march/releases/download/fortress-combat-3-20261228/fortress-repair-combat-3.apk)。
- APK SHA256：`80844d0c056b7707331dfbb31377c6e4760eae6f383612f6de349b195703bcc9`。
- 原生库 SHA256：`3417d8c993d01f324bcd199d8149f620e9ce53de185ea5515545d893ef07d152`。
- 修复与验收记录：`docs/repair-friendly-acquisition.md`；总体状态：`docs/implementation-state.md`。
- 该已验收基线不含单格活体占位、完整尸体沥青或新信息面板；这些功能已在下方独立候选实现，
  不应把新候选的自动检查当作用户验收。

复现当前基线使用 `python -B tools/build_repair.py --name repair-local-checkpoint`，每次选择
尚不存在的产物名。该脚本组装 `hook.s`、`auto_hook.s`、`exp_hook.s`，执行测试后独立打包；
不会覆盖已验收 APK。未替换资源按不透明 ZIP 记录复制，不打开或解码图片。
依赖包括下文工具链及 Unicorn。运行前仍须检查全部输出和工具缓存位于活动 Git 根目录。

下文保留早期实现与构建记录，不能当作当前注入布局或全部六阶段已完成的证明。

## 当前前三项修复候选（2026-12-28，待用户玩法验收）

`fortress-repair-bundle-123-3.apk` 修复上一版整合候选的拥堵卡死与信息窗问题：
敌我双方按到达顺序占格、绕开慢行单位、在单通道靠近排队，并支持有合法出口的有限连锁推让。
等待仍保留原生行走更新，不通过提前返回冻结单位。尸体火焰与原生沥青可相互引燃。
信息窗使用中文标签和冒号，显示实际兵种名称（例如“长矛兵”），可拖动标题、收起和展开，
复用原游戏单位面板边框并补充独立中文字库；菜单中不会绘制或拦截该面板。

115 项原生执行/打包测试与 4 组 ASLR 检查通过。平板覆盖安装的 APK 指纹一致，
300 秒冷启动监测未发现目标崩溃/ANR，进程未重启。该检查不证明战斗无卡死或界面正常，
玩法与视觉仍由用户验收；本次没有读取图片、截图或盲点 UI。

- APK：[fortress-repair-bundle-123-3.apk](https://github.com/tangjinfus/siege-march/releases/download/fortress-traffic-panel-20261228/fortress-repair-bundle-123-3.apk)。
- APK SHA256：`100efb48d90101855eb0a7ae23462775f99d71b5007946f82de20ed22565191a`。
- 原生库 SHA256：`dbb12f8779bccd647b1480d8bea6f5d07c94353252d09bf7e8632cf5fa36f493`。
- 本次修复与验收清单：`docs/traffic-panel-repair.md`；前三项整体规格：`docs/first-three-bundle.md`。
- 原先 `bundle-123-1` 已被用户报告存在拥堵与信息窗缺陷，不能称作已验收基线。
  保留所有旧 Release 与 APK，已验收回退版本仍是上方的 `combat-3`；阶段 4、5、6 未实现。

## 历史前三项整合候选（2026-12-28）

`fortress-repair-bundle-123-1.apk` 将前三项作为整体交付：活单位单格占位、尸体沥青燃烧、
个人经验与实时升级、选中单位信息及战斗统计。保留已验收的索敌、远程追击、全部建筑自由布设
和渲染修复。尸体每具提供 7 秒燃料，同格只增加时间，不增加伤害；敌我活单位都会受伤，
支持相邻尸体连锁、弓手主动点燃，以及独立存档附加数据。

该旧候选有 83 项原生执行/打包测试与 4 组 ASLR 检查通过，同流水线对照构建与已验收 combat-3 的
原生库、APK 均逐字节同指纹。整合候选的 USB 安装指纹与冷启动存活检查不代替玩法验收。
规格、边界与验收清单见 `docs/first-three-bundle.md`；阶段 4、5、6 尚未实现。

复现整合候选：`python -B tools/build_repair.py --name repair-bundle-local --bundle-123`，
每次使用不存在的名字。当前整合构建另需 Pillow 与 CJK 矢量字体，详见修复文档。
USB 入口为 `tools/device_stage.py`，仅支持安装、启动、状态及日志，
已移除截图和坐标输入。产物与缓存仍须在活动 Git 根目录内预检。

> 历史复刻讨论（2026-12-26）：用原游戏美术/音乐/地图资源在 **Godot 4** 重写游戏逻辑，
> 目标平台 **Android**。架构简报见 `.claude/remake-architecture-report.md`，
> 论坛经验整理见 `.claude/remake-experience-linuxdo-nodeseek.md`。

## 目录结构

| 路径 | 说明 |
|---|---|
| `src/hook.s` | 第一注入模块：批量阵法落兵、阵法选择面板绘制、触摸拦截 |
| `src/auto_hook.s` | 第二注入模块：全图自动索敌、攻城指令拦截、敌方城池全灭后占领 |
| `src/exp_hook.s` | 独立经验表、原生目标/尸体过滤及单位与投射物生命周期钩子 |
| `tools/build_repair.py` / `tools/project_paths.py` | 当前独立修复构建入口与项目内输出边界 |
| `tests/` | 原生生命周期、完整索敌/渲染、建筑布设与不透明 ZIP 测试 |
| `tools/patch_arm64.py` | 补丁脚本：写入两个代码洞与全部补丁点、回填 PC 相对重定位、静态校验 |
| `tools/verify_reloc_sim.py` | ASLR 基址模拟校验（重放代码洞，断言所有引用目标） |
| `tools/build_apk.py` | 重打包 APK（zipalign + apksigner v1/v2/v3）到 `dist/` |
| `tools/gen_big_map.py` | 生成 96x60 大地图 `map01`（含敌营帐篷与可达性断言）到 `build/bigmap/` |
| `tools/gen_upgradedef.py` | 生成去等级限制版 `upgradedef.xml`（unit 组 maxlevel=9999）到 `build/xml/` |
| `tools/armanno.py` / `tools/armdis.py` | 按符号或地址反汇编辅助工具 |
| `tools/plt_map.txt` | PLT 与导出符号地址表 |
| `analysis/so_dynsym_demangled.txt` | `.so` 动态符号表（demangle） |
| `disasm/arm64/` | 关键函数反汇编（CUnit/CActionAI/CGameState 等） |
| `disasm/full_x86_64.asm` | 全量 x86_64 反汇编（14.7MB，分析资料） |
| `apk/` | 原 APK 逐字节解包目录（880 文件，含 `assets/` 560 个原游戏资源，供复刻取用） |
| `orig/fortress-1.4.6-original.apk` | 原始 APK 副本（48,801,261 字节，sha256 `addbc138…`） |
| `build/bigmap/` | 大地图产物 `map01.map` / `map01.xml` |
| `build/xml/` | 去等级限制版 `upgradedef.xml`（unit 组 maxlevel=9999） |
| `build/lib/arm64-v8a/` | 补丁后 arm64 `.so`（`patch_arm64.py` 输出） |
| `docs/screenshots/` | 实机截图（主菜单、大地图战斗、敌营战斗、阵法提示） |
| `.claude/` | 上下文摘要、操作日志、验证报告、复刻架构简报与论坛经验整理 |

不入库（`.gitignore`）：`dist/`（4 个重打包 APK，48.8MB/个）、`build/` 其余中间 APK、
`.tools/build-tools/`、`.keys/`（签名密钥）、`.cache/`（本机缓存、验收截图、GitHub 设备令牌）、
`.cc-connect/`（会话附件）。

## 历史实现功能

1. 人口上限 5 → 9999（`0x65408`）
2. 阵法批量落兵（6 种阵法：坚阵/枪阵/长阵/箭形阵/人形阵/圆阵）+ 左侧阵法选择面板
3. 我方单位全图自动索敌：`FindEnemyUnit` 搜索半径 300px → 1048576px（等价全图），
   所有兵种（含弓手）统一追击；无存活敌单位时遍历候选表全图找最近 `camp==2` 建筑（不再限 ±12 格）
4. 手动攻城指令拦截、敌方城池全灭后在敌建筑原点附近占领生成玩家基地（Wooden Keep，回退 Big Church）
5. 放开占用格拦截，允许对敌方占据格下达攻击指令（`0x75254` nop）
6. 取消士兵放置范围限制：`CUnit::CheckPlace` 跳过 `IsInPitchRect` 部署区域校验（`0x708e4` → `b 0x708b4`，保留地形/占用校验）
7. 取消建筑布设区域限制：`CScene::CheckPlaceBuilding` 跳过 `camp==1` 的场地矩形检查（`0x6a0bc` → `nop`，保留足迹格占位/地形校验）
8. 第一关 96x60 大地图与 19 座敌方帐篷（5 座 3x3 + 14 座 2x2，总 HP 10800）
9. 去士兵等级上限：`assets/upgradedef.xml` 中 unit 组 16 项（含 Arthur）`maxlevel` 改为 9999，
   超出原 10/50 级后仍可升级，属性沿用原公式（hp=base+max(trunc(base×0.1×(level-1)),10)，
   atk/def=base+ceil(base×0.1×(level-1))）
10. 死亡尸体持久化与箭矢点燃：`CUnit+0x444` 燃烧倒计时（0=未燃未结算、>0=燃烧剩余秒数、
    -1.0f=已结算未燃）；死亡结算尾部保留尸体并置可见；箭矢落点无活敌时点燃同格尸体
    （`effect_burn.eff` + PlaySE 0x15/0x16，3 秒后 `ChangeState(0x4000)` 原生移除）。
    补丁点：`0x7385c`(bl corpse_update)、`0x72898`/`0x7295c`(b corpse_dead_tail)、
    `0x717ac`(bl corpse_init)、`0x7c610`(bl corpse_arrow_hook)。

## 历史构建流程

依赖：Qt clang（`--target=aarch64-linux-android`）、Python 3 + pyelftools + capstone、
Android build-tools（zipalign / apksigner）、JDK17。

```bash
CLANG="D:/install/QT/Tools/QtCreator/bin/clang/bin/clang.exe"
$CLANG --target=aarch64-linux-android -c src/hook.s -o .tools/hook.o
$CLANG --target=aarch64-linux-android -c src/auto_hook.s -o .tools/auto_hook.o
python tools/patch_arm64.py
python tools/verify_reloc_sim.py
python tools/gen_big_map.py
python tools/gen_upgradedef.py
python tools/build_apk.py
```

`patch_arm64.py` 读取 `apk/lib/arm64-v8a/libfortress-under-siege.so`（原始 .so，sha256
`91028147…`）与 `.tools/*.o`，输出 `build/lib/arm64-v8a/libfortress-under-siege.so`
（当前 sha256 `6dc6d9f7…`）。`build_apk.py` 读取原始 APK（`orig/fortress-1.4.6-original.apk`
或项目上级目录的同名原包，脚本先断言 sha256 `addbc138…`）并替换 `.so`、
`build/bigmap/map01.*` 与 `build/xml/upgradedef.xml`，输出到 `dist/`（不入库）。

## 历史布局与约束

- 注入代码不得使用 `ldr xN, =绝对地址` 字面池（ASLR 下裸 VA 会 SIGSEGV）；
  外部地址一律写 `ext_<十六进制VA>` 符号，经 `.rela.text` 重定位回填 PC 相对编码。
- 新增补丁点/外部引用必须同步更新 `patch_arm64.py` 的 `*_EXPECTED_*` 集合与
  `verify_reloc_sim.py` 的允许集合。
- 早期代码洞：CAVE1 `0x132870`（≤0x790 字节至 0x133000）、CAVE2 `0x800A0..0x81094`
  （当前使用到 `0x80BD4`）、第三零区 `0xA9344..0xAA338`。
  当前注入区与可写内存声明以 `tools/patch_arm64.py` 为准，不要沿用这些历史地址。
- `apk/` 与 `orig/` 为原版文件，禁止提交任何修改；`.gitattributes` 已禁止对 `apk/**` 做换行转换。
