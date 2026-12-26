# 要塞围城（Fortress Under Siege）二进制补丁工程

面向 EasyTech 2011 年 Android 游戏《要塞围城》（`com.easytech.fortresshd` v1.4.6 build 8，
arm64-v8a）的 arm64 二进制补丁与注入工程。原游戏仅有已剥离符号的 `libfortress-under-siege.so`，
本工程通过反汇编定位 + 代码洞注入汇编实现新功能，并重打包为可安装 APK。

## 目录结构

| 路径 | 说明 |
|---|---|
| `src/hook.s` | 第一注入模块：批量阵法落兵、阵法选择面板绘制、触摸拦截 |
| `src/auto_hook.s` | 第二注入模块：自动索敌、攻城指令拦截、敌方城池全灭后占领 |
| `tools/patch_arm64.py` | 补丁脚本：写入两个代码洞、回填 PC 相对重定位、静态校验 |
| `tools/verify_reloc_sim.py` | ASLR 基址模拟校验（重放代码洞，断言所有引用目标） |
| `tools/build_apk.py` | 重打包 APK（zipalign + apksigner v1/v2/v3）到 `dist/` |
| `tools/gen_big_map.py` | 生成 96x60 大地图 `map01`（含敌营帐篷与可达性断言） |
| `tools/armanno.py` | 按符号或地址反汇编辅助工具 |
| `tools/plt_map.txt` | PLT 与导出符号地址表 |
| `analysis/so_dynsym_demangled.txt` | `.so` 动态符号表（demangle） |
| `disasm/arm64/` | 关键函数反汇编（CUnit/CActionAI/CGameState 等） |
| `.claude/` | 上下文摘要、操作日志、验证报告 |

## 已实现功能

1. 人口上限 5 → 9999（0x65408）
2. 阵法批量落兵（6 种阵法：坚阵/枪阵/长阵/箭形阵/人形阵/圆阵）+ 左侧阵法选择面板
3. 我方单位自动索敌（300px）与手动攻城指令拦截、敌方城池全灭后占领生成玩家基地
4. 放开占用格拦截，允许对敌方占据格下达攻击指令
5. 第一关 96x60 大地图与 19 座敌方帐篷

## 构建流程

依赖：Qt clang（`--target=aarch64-linux-android`）、Python 3 + pyelftools + capstone、
Android build-tools（zipalign / apksigner）、JDK17。

```bash
CLANG="D:/install/QT/Tools/QtCreator/bin/clang/bin/clang.exe"
$CLANG --target=aarch64-linux-android -c src/hook.s -o .tools/hook.o
$CLANG --target=aarch64-linux-android -c src/auto_hook.s -o .tools/auto_hook.o
python tools/patch_arm64.py
python tools/verify_reloc_sim.py
python tools/build_apk.py
```

输入原始 APK 位于 `apk/`（不入库），输出 APK 位于 `dist/`。

## 关键约束

- 注入代码不得使用 `ldr xN, =绝对地址` 字面池（ASLR 下裸 VA 会 SIGSEGV）；
  外部地址一律写 `ext_<十六进制VA>` 符号，经 `.rela.text` 重定位回填 PC 相对编码。
- 新增补丁点/外部引用必须同步更新 `patch_arm64.py` 的 `*_EXPECTED_*` 集合与
  `verify_reloc_sim.py` 的允许集合。
- 代码洞：CAVE1 `0x132870`（≤0x790 字节至 0x133000）、CAVE2 `0x800A0..0x81094`、
  第三零区 `0xA9344..0xAA338`。
