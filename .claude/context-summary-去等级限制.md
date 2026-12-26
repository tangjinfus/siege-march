# 项目上下文摘要（去等级限制）

生成时间：2026-12-27 00:35:00

## 1. 相似实现分析
- **实现1**: `tools/gen_big_map.py`（阶段二大地图生成）
  - 模式：只读 `apk/assets/` 原始资源 → 断言 → 输出到 `build/bigmap/`；脚本内置逐项断言，失败即退出。
  - 可复用：`ROOT` 路径推导、`hashlib` 校验、`assert` 风格、中文输出。
  - 需注意：输出目录必须在项目内且被 `.gitignore` 放开（`!build/bigmap/`）。
- **实现2**: `tools/build_apk.py`（重打包）
  - 模式：`REPLACEMENTS` 字典把 APK 条目名映射到项目内源文件，逐条目命中断言、回读逐字节核对。
  - 可复用：直接新增 `assets/upgradedef.xml` 条目即可；`assets/map01.*` 替换已被实机证实生效。
  - 需注意：`apk/` 是原始 APK 解包副本（逐字节一致、已跟踪），不得直接修改；只能改生成副本。
- **实现3**: `tools/patch_arm64.py`（arm64 补丁）
  - 模式：原始字断言 + 写入 + 反汇编复核；仅作为备选方案参考（若 XML 方案实机不生效）。

## 2. 项目约定
- 命名约定：脚本 `tools/*.py` 小写下划线；输出 `build/<子目录>/`；注释/文档简体中文。
- 文件组织：`apk/` 原始解包只读；`build/` 生成产物；`dist/` APK 输出；`src/` 汇编源码。
- 代码风格：`#!/usr/bin/env python3` + `# -*- coding: utf-8 -*-`，docstring 说明输入输出与断言。
- 换行：原始 `upgradedef.xml` 为 CRLF、无 BOM、6728 字节；生成副本保持 CRLF。
- `.gitattributes`：`apk/** -text` 保护原始资源；新增 `build/xml/upgradedef.xml text eol=crlf`。

## 3. 可复用组件清单
- `tools/build_apk.py`: `REPLACEMENTS` 机制、`run()`、哈希断言、回读核对。
- `tools/gen_big_map.py`: 生成脚本模板（断言风格、输出目录处理）。
- `tools/verify_reloc_sim.py`: 重定位校验（本次不改 .so，仅重跑确认）。

## 4. 测试策略
- 静态：生成脚本内置断言（unit 组 16 项 maxlevel=9999、其它组逐字节不变、id 0..15 顺序）。
- 构建：`patch_arm64.py` 重跑确认 .so 哈希不变；`build_apk.py` 断言 APK 内条目逐字节一致。
- 实机：adb 安装到平板 HA1F1T81，进入升级界面检查满级后仍可继续升级、l11+ 文本与属性正常。
- 溢出核对：最大 base maxhp 9000 × 9998 = 89,982,000 < 2^31；max attack 160 × 9998 = 1,599,680 < 2^31。

## 5. 依赖和集成点
- 外部依赖：Python 3 标准库（hashlib/os/re/sys/xml.etree）。
- 内部依赖：`apk/assets/upgradedef.xml`（只读输入）→ `build/xml/upgradedef.xml` → `build_apk.py` → `dist/要塞围城-大地图-1.4.6.apk`。
- 集成点：APK `assets/upgradedef.xml` 条目；游戏 `GetPath` 从 APK assets 读取（map01 替换已实证）。

## 6. 技术选型理由
- **为什么用 XML 数据驱动**：`CUpgradeManager::Upgrade`(0x73b70) 的闸门是 `cmp w1,w0; b.lt`（当前等级 vs
  `def+0x24` maxlevel），`IsMaxLevel`(0x73c34) 同理；maxlevel 直接来自 `upgradedef.xml` 的 `maxlevel` 属性
  （解析器 0x594c0：`QueryIntAttribute("maxlevel")` → `+0x24`）。属性公式（`CUnit::SetLevel` 0x70bfc 与
  GUI 两处预览 0x532a0/0x52858）对任意等级连续有效，无上限。因此只改 XML 即可，无需改 .so。
- **优势**：不改代码、无 ASLR 风险、无需改 `patch_arm64.py`/`verify_reloc_sim.py` 白名单、可回滚（恢复原 XML 条目即可）。
- **劣势和风险**：若游戏对 assets 有缓存则可能不生效（map01 已证明无缓存）；价格线性增长（`price*(level+1)`）在高等级会很高，但不溢出。

## 7. 关键风险点
- **数值溢出**：32 位 `mul` 在 `SetLevel` 的 `maxhp*(level-1)` 与 `attack*(level-1)`；9999 级下最大 89,982,000 / 1,599,680，安全。当前血量按比例 `w3*w6/w5` 也安全（同量级）。
- **文本缓冲**：`"l%d"` 两处 sprintf 到栈缓冲（`x29+0x68` / `x29+0x48`），"l9999" 仅 5 字节，安全。
- **base/building/stronghold 不放开**：basedef 只有 1..4 级且 GUI base 分支 `0x5364c`/`0x52900` 读 def 后无判空，
  放开会崩溃；本次仅改 unit 组（用户关注的是士兵等级）。
- **回滚**：删除 `build_apk.py` 中 `assets/upgradedef.xml` 条目并重打包即可恢复原 maxlevel。
