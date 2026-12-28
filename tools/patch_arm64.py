#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""《要塞围城》arm64 补丁脚本。

输入：
  - 原始 .so：apk/lib/arm64-v8a/libfortress-under-siege.so
  - 汇编产物：.tools/hook.o（由 src/hook.s 经 Qt clang 交叉汇编生成）
              .tools/auto_hook.o（由 src/auto_hook.s 交叉汇编生成）
              .tools/exp_hook.o（由 src/exp_hook.s 交叉汇编生成）
输出：
  - 补丁后 .so：build/lib/arm64-v8a/libfortress-under-siege.so

补丁内容：
  1. 0x65408：人口基础上限 5 -> 9999（CObjectManager::Update）
  2. 0x6b644：bl PlaceUnit -> bl batch_hook（批量阵法落兵）
  3. 0x42b60：bl GUIManager::Render -> bl draw_hook（绘制阵法选择框）
  4. 0x4a214：CGameState::TouchBegin 入口 -> b touch_hook（点击选择阵法）
  5. 0x132870 起写入代码洞（≤0x790 字节，必须在 0x133000 页边界之前）
  6. 0x72cfc：bl UnitMainCore -> bl auto_hook（自动索敌、攻城指令拦截与占地攻城）
  7. 0x75254：b.lo（占用格拦截）-> nop，允许玩家单位向敌方占据格下达攻击指令
  8. 0x800a0 起写入第二代码洞（≤0xff4 字节，GUIMainMenuD 对齐间隙，原始全零）
  9. 0x708e4：cbnz w0, 0x708b4 -> b 0x708b4，CUnit::CheckPlace 不再调用 IsInPitchRect
     校验部署区域（保留 CheckPlaceUnit 的地形/占用校验）
 10. 0x6a0bc：b.eq 0x6a154 -> nop，CScene::CheckPlaceBuilding 跳过 camp==1 的场地矩形
     检查（保留足迹格循环的占位与地形校验）
 11. 0x78a2c/0x78a30/0x78a88/0x78a8c：FindMapKeyElement +0x2a8 表写越界守卫（bl 守卫 + nop）
 12. 0x72c28：cbz w0, 0x72ce0 -> b 0x72ce0，DoAI 入口冷却锁不再阻断 auto_hook
 13. 0x0a9344 起写入第三代码洞（≤0xff4 字节，至 0xaa338 前的原始零区）：战斗经验与实时升级
     - 0x71214：CUnit::Init 首条 stp -> b unit_init_hook（清零 24 位经验，重放 stp 回 0x71218）
     - 0x73188：MeleeAttack 内 bl BeAttacked -> bl melee_exp_hook
     - 0x7c6ac/0x7c7f8：CFlyObject::Update 两处 bl BeAttacked -> bl arrow_exp_hook
     - 0x73364：RangeAttack 内 bl Fire -> bl fire_exp_hook（记录我方箭矢攻击者槽位）
     - 0x702c4：建筑开火 bl Fire -> bl fire_bldg_hook（清除非我方槽位）

重定位：
  Android 以随机基址加载 .so，注入代码不得把绝对虚拟地址写进字面池
  （旧写法 ldr xN, =0x3c5c0 会在运行时跳到未映射的裸 VA 导致 SIGSEGV）。
  源文件中的外部地址一律写成 ext_<十六进制VA> 符号，由 clang 产生 .rela.text
  的重定位项（CALL26/JUMP26/ADRP_PREL_PG_HI21/ADD_ABS_LO12_NC/LDST*_ABS_LO12_NC）；
  本脚本在把 .text 复制到代码洞前后，按最终放置地址 P = 代码洞VA + 偏移 将
  操作数回填为 PC 相对编码。本地标签/本地数据由汇编器直接解析为 PC 相对，不变。

脚本只读原始输入，不修改原 APK 与原始 .so；重复运行结果一致。
"""

import argparse
import hashlib
import io
import json
import os
import re
import struct
import sys

from capstone import Cs, CS_ARCH_ARM64, CS_MODE_ARM
from elftools.elf.elffile import ELFFile

from project_paths import output_path

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
SRC_SO = os.path.join(ROOT, "apk", "lib", "arm64-v8a", "libfortress-under-siege.so")
HOOK_OBJ = os.path.join(ROOT, ".tools", "hook.o")
AUTO_OBJ = os.path.join(ROOT, ".tools", "auto_hook.o")
EXP_OBJ = os.path.join(ROOT, ".tools", "exp_hook.o")
OUT_SO = os.path.join(ROOT, "build", "lib", "arm64-v8a", "libfortress-under-siege.so")

CAVE = 0x132870
CAVE_FILE_END = 0x133070  # 下一 PT_LOAD 数据起始文件偏移（代码洞可写区间为 0x132864..0x133000）
CAVE_PAGE_END = 0x133000

CAVE2 = 0x180000
CAVE2_END = 0x190000  # Separate RX PT_LOAD, not a writable/executable segment.

CAVE3 = 0xA9344
CAVE3_LIMIT = 0xAA338  # 第三零区上界（0xaa338 起为原代码 stp x29,x30,[sp,#-0xc0]!）

PATCH_POP_CAP = 0x65408
PATCH_BATCH_CALL = 0x6B644
PATCH_DRAW_CALL = 0x42B60
PATCH_TOUCH_BEGIN = 0x4A214
PATCH_AI_CALL = 0x72CFC
PATCH_OCC_CHECK = 0x75254
PATCH_UNIT_PITCH = 0x708E4        # CUnit::CheckPlace：跳过 IsInPitchRect 部署区域限制
PATCH_BUILDING_RECT = 0x6A0BC     # CScene::CheckPlaceBuilding：跳过 camp==1 的场地矩形限制
# FindMapKeyElement +0x2a8 表写越界守卫（大地图多 base 足迹崩溃修复）：
#   0x78a2c/0x78a30 为 str w1,[x0,#0x2a8] + str w10,[x0,#0x2ac]
#   0x78a88/0x78a8c 为 str w4,[x0,#0x2a8] + str w4,[x0,#0x2ac]
PATCH_TABLE1_STR = 0x78A2C        # -> bl guard_pair1
PATCH_TABLE1_STR2 = 0x78A30       # -> nop
PATCH_TABLE2_STR = 0x78A88        # -> bl guard_skip
PATCH_TABLE2_STR2 = 0x78A8C       # -> nop
# DoAI 入口冷却锁门控：0x72c28 原为 cbz w0, 0x72ce0（锁==0 才进入 auto_hook 路径）。
# 锁只在 state 0x10 分支清除，带锁且 state==1 时原逻辑 ChangeState(1) 同状态空操作，
# 导致单位攻击一次后永久不再调用 auto_hook / UnitMainCore。改为无条件 b 0x72ce0。
PATCH_AI_LOCK = 0x72C28
# 尸体持久化与箭矢点燃（任务③）：
#   0x7385c：CUnit::Update state 0x2000 分支 bl OnDead -> bl corpse_update
#   0x72898/0x7295c：OnDead 两处结算尾部 b ChangeState(0x4000) -> b corpse_dead_tail
#   0x717ac：ChangeState state 0x2000 分支 str s0,[x19,#0x36c] -> bl corpse_init
#   0x7c610：CFlyObject::Update 箭矢落点 ldr w3,[x19,#0x7c] -> bl corpse_arrow_hook
PATCH_ONDEAD_CALL = 0x7385C
PATCH_ONDEAD_TAIL1 = 0x72898
PATCH_ONDEAD_TAIL2 = 0x7295C
PATCH_DEAD_INIT = 0x717AC
PATCH_ARROW_PARA = 0x7C610
# 战斗经验与实时升级（任务④）：
#   0x71214：CUnit::Init 首条 stp x29,x30,[sp,#-0x30]! -> b unit_init_hook（必须用 b，x30 保持返回地址）
#   0x73188：CUnit::MeleeAttack 内 bl BeAttacked -> bl melee_exp_hook
#   0x7c6ac/0x7c7f8：CFlyObject::Update 两处 bl BeAttacked -> bl arrow_exp_hook
#   0x73364：CUnit::RangeAttack 内 bl Fire -> bl fire_exp_hook
#   0x702c4：建筑开火 bl Fire -> bl fire_bldg_hook
PATCH_UNIT_INIT = 0x71214
PATCH_MELEE_CALL = 0x73188
PATCH_ARROW_HIT1 = 0x7C6AC
PATCH_ARROW_HIT2 = 0x7C7F8
PATCH_FIRE_CALL = 0x73364
PATCH_BLDG_FIRE_CALL = 0x702C4

# Equal-size entry/call-site replacements, checked against the original ELF.
EXTRA_PATCHES = {
    0x78D74: (0xA9BB7BFD, "auto", "ai_initialize_hook"),
    0x64A38: (0xB9405001, "auto", "fe_alive_camp"),
    0x793C4: (0xB9405042, "auto", "cell_enemy_check"),
    0x689C4: (0xF9400820, "auto", "smap_node_hook1"),
    0x68C48: (0xF9400820, "auto", "smap_node_hook2"),
    0x75294: (0xB940539B, "auto", "pnl_camp_check"),
    0x77998: (0xF9400820, "auto", "gumr_node_hook_a"),
    0x77D44: (0xF9400920, "auto", "gumr_node_hook_b"),
    0x64AD8: (0xB9405002, "auto", "findrole_alive_check"),
    0x773E0: (0xF9400063, "auto", "vsg_count_hook"),
    0x77404: (0xB94050A5, "auto", "vsg_camp_check"),
    0x661EC: (0xB9405002, "auto", "pit_camp_check"),
    0x69B38: (0xA9BD7BFD, "auto", "remove_unit_hook"),
    0x70D74: (0xB00006C1, "exp", "unit_dtor_hook"),
}
EXTRA_WORD_PATCHES = {0x773E4: (0x91000484, 0xD503201F)}
# Remove only deployment-rectangle rejection branches. Native footprint,
# terrain and occupancy checks through GetGrid remain intact for every family.
EXTRA_WORD_PATCHES.update({
    0x68F10: (0x5400048C, 0xD503201F),
    0x68F24: (0x540003EA, 0xD503201F),
    0x68F30: (0x5400038C, 0xD503201F),
    0x68F44: (0x540002EA, 0xD503201F),
    0x6A458: (0x540004EC, 0xD503201F),
    0x6A470: (0x5400042C, 0xD503201F),
    0x6A47C: (0x540003CC, 0xD503201F),
    0x6A494: (0x5400030C, 0xD503201F),
    0x6AB28: (0x540004EC, 0xD503201F),
    0x6AB40: (0x5400042C, 0xD503201F),
    0x6AB4C: (0x540003CC, 0xD503201F),
    0x6AB64: (0x5400030C, 0xD503201F),
    0x69288: (0x5400018C, 0xD503201F),
    0x69298: (0x5400010A, 0xD503201F),
    0x692A4: (0x540000AC, 0xD503201F),
    0x692B4: (0x5400008B, 0x14000004),
    0x6B178: (0x5400018C, 0xD503201F),
    0x6B188: (0x5400010A, 0xD503201F),
    0x6B194: (0x540000AC, 0xD503201F),
    0x6B1A4: (0x5400008B, 0x14000004),
    0x6B478: (0x5400018C, 0xD503201F),
    0x6B488: (0x5400010A, 0xD503201F),
    0x6B494: (0x540000AC, 0xD503201F),
    0x6B4A4: (0x5400008B, 0x14000004),
})
INJECTED_BSS_END = 0x17AF00

ORIG_POP_CAP_WORD = 0x528000A1        # mov w1, #5
NEW_POP_CAP_WORD = 0x5284E1E1         # movz w1, #0x270f (9999)
ORIG_BATCH_CALL_WORD = 0x97FF4067     # bl 0x3b7e0 (CScene::PlaceUnit)
ORIG_DRAW_CALL_WORD = 0x97FFE698      # bl 0x3c5c0 (GUIManager::Render)
ORIG_TOUCH_WORDS = [0xA9B87BFD, 0x910003FD, 0xA90153F3, 0xF00007F4]
ORIG_AI_CALL_WORD = 0x97FF2CD9        # bl 0x3e060 (CActionAI::UnitMainCore)
ORIG_OCC_CHECK_WORD = 0x54000883      # b.lo 0x75364
NEW_OCC_CHECK_WORD = 0xD503201F       # nop
ORIG_UNIT_PITCH_WORD = 0x35FFFE80     # cbnz w0, 0x708b4（IsInPitchRect 通过才继续）
NEW_UNIT_PITCH_WORD = 0x17FFFFF4      # b 0x708b4（无条件继续，交由 CheckPlaceUnit 校验地形/占用）
ORIG_BUILDING_RECT_WORD = 0x540004C0  # b.eq 0x6a154（camp==1 进入场地矩形检查）
NEW_BUILDING_RECT_WORD = 0xD503201F   # nop（跳过矩形检查，保留足迹格循环）
ORIG_TABLE1_STR_WORD = 0xB902A801     # str w1, [x0, #0x2a8]
ORIG_TABLE1_STR2_WORD = 0xB902AC0A    # str w10, [x0, #0x2ac]
ORIG_TABLE2_STR_WORD = 0xB902A804     # str w4, [x0, #0x2a8]
ORIG_TABLE2_STR2_WORD = 0xB902AC04    # str w4, [x0, #0x2ac]
ORIG_AI_LOCK_WORD = 0x340005C0        # cbz w0, 0x72ce0（+0x35c 冷却锁为 0 才进入 auto_hook）
NEW_AI_LOCK_WORD = 0x1400002E         # b 0x72ce0（无条件进入，锁不再阻断 auto_hook）
NEW_NOP_WORD = 0xD503201F             # nop
ORIG_ONDEAD_CALL_WORD = 0x97FF319D    # bl 0x3fed0 (CUnit::OnDead)
ORIG_ONDEAD_TAIL1_WORD = 0x17FF2AEA   # b 0x3d440 (ChangeState 0x4000，camp!=2 结算尾部)
ORIG_ONDEAD_TAIL2_WORD = 0x17FF2AB9   # b 0x3d440 (ChangeState 0x4000，camp==2 结算尾部)
ORIG_DEAD_INIT_WORD = 0xBD036E60      # str s0, [x19, #0x36c]
ORIG_ARROW_PARA_WORD = 0xB9407E63     # ldr w3, [x19, #0x7c]
ORIG_UNIT_INIT_WORD = 0xA9BD7BFD      # stp x29, x30, [sp, #-0x30]!（CUnit::Init 首条）
ORIG_MELEE_CALL_WORD = 0x97FF34A6     # bl 0x40420 (CUnit::BeAttacked)
ORIG_ARROW_HIT1_WORD = 0x97FF0F5D     # bl 0x40420 (箭矢命中路径1)
ORIG_ARROW_HIT2_WORD = 0x97FF0F0A     # bl 0x40420 (箭矢命中路径2)
ORIG_FIRE_CALL_WORD = 0x97FF271F      # bl 0x3cfe0 (CFlyObject::Fire，RangeAttack)
ORIG_BLDG_FIRE_CALL_WORD = 0x97FF3347 # bl 0x3cfe0 (CFlyObject::Fire，建筑开火)

SYMBOLS = ["batch_hook", "draw_hook", "touch_hook", "tramp_touch_begin",
           "circle_blocks", "form_strings"]
AUTO_SYMBOLS = ["auto_hook", "guard_pair1", "guard_skip", "corpse_update",
                "corpse_dead_tail", "corpse_init", "corpse_arrow_hook"]
AUTO_SYMBOLS += [symbol for _, module, symbol in EXTRA_PATCHES.values() if module == "auto"]
AUTO_SYMBOLS += ["cell_refresh_flags"]
EXP_SYMBOLS = ["unit_init_hook", "melee_exp_hook", "arrow_exp_hook", "fire_exp_hook",
               "fire_bldg_hook", "exp_slot_set", "exp_award"]
EXP_SYMBOLS += ["unit_meta_get", "unit_register", "unit_dtor_hook"]
# 代码区结束符号：其后为静态数据（.byte / .asciz），不参与反汇编指令校验
HOOK_CODE_END_SYMBOL = "circle_blocks"
AUTO_CODE_END_SYMBOL = None  # auto_hook 全部为指令，代码区即整个 .text

# AArch64 .rela.text 重定位类型编号（ELF for the ARM 64-bit Architecture）
RELOC_ADR_PREL_PG_HI21 = 275
RELOC_ADD_ABS_LO12_NC = 277
RELOC_LDST8_ABS_LO12_NC = 278
RELOC_JUMP26 = 282
RELOC_CALL26 = 283
RELOC_LDST16_ABS_LO12_NC = 284
RELOC_LDST32_ABS_LO12_NC = 285
RELOC_LDST64_ABS_LO12_NC = 286
LDST_SHIFT = {
    RELOC_LDST8_ABS_LO12_NC: 0,
    RELOC_LDST16_ABS_LO12_NC: 1,
    RELOC_LDST32_ABS_LO12_NC: 2,
    RELOC_LDST64_ABS_LO12_NC: 3,
}
SUPPORTED_RELOCS = {RELOC_CALL26, RELOC_JUMP26, RELOC_ADR_PREL_PG_HI21,
                    RELOC_ADD_ABS_LO12_NC} | set(LDST_SHIFT)

# 由源码 ext_<VA> 符号声明的预期外部目标，用于静态校验（防止误引用/漏引用）
HOOK_EXPECTED_BRANCH = {
    0x499B4, 0x4A224, 0x3B7E0, 0x3D610, 0x3DEE0, 0x3EA00, 0x3E2B0, 0x3B750,
    0x3D1C0, 0x3C5C0, 0x3D480, 0x3CCA0, 0x3E830, 0x3B5F0, 0x3C900, 0x3C080,
    0x40370, 0x3E280, 0x3CD20, 0x3C980, 0x3C9F0,
}
HOOK_EXPECTED_DATA = {
    0x499B4, 0x149EA8, 0x17ADC0, 0x17ADC4, 0x149990, 0x17AB80, 0x149000,
}
AUTO_EXPECTED_BRANCH = {
    0x3C9C0, 0x3B920, 0x3EA00, 0x3F770, 0x3E060, 0x3BD20,
    0x3FED0, 0x3D440, 0x40080, 0x3B4E0, 0x3FDA0, 0x3E300, 0x3AFE0, 0x3E5F0, 0x7C560,
}
AUTO_EXPECTED_BRANCH.add(0x3C3D0)
AUTO_EXPECTED_BRANCH.update({0x184004, 0x184008, 0x184014, 0x184018, 0x18401C})
HOOK_EXPECTED_BRANCH.add(0x18400C)
HOOK_EXPECTED_BRANCH.add(0x18404C)
AUTO_EXPECTED_BRANCH.update({
    0x78D78,
    0x3EDF0, 0x69B3C, 0x64A3C, 0x793C8, 0x689C8, 0x689FC,
    0x68C4C, 0x68C80, 0x75298, 0x75668, 0x7799C, 0x77A88,
    0x77D48, 0x77878, 0x64ADC, 0x773E8, 0x77408, 0x661F0,
})
AUTO_EXPECTED_DATA = {0x1497A8, 0x149770, 0x17ADC8, 0x103FA8, 0x149918}
EXP_EXPECTED_BRANCH = {
    0x71218, 0x71D98, 0x7CA60, 0x70BFC, 0x3F570, 0x3FDA0, 0x3E300, 0x3AFE0,
    0x3DC30, 0x3EC30,
}
EXP_EXPECTED_BRANCH.update({0x3C300, 0x70D78})
EXP_EXPECTED_BRANCH.update({0x184010, 0x184020})
EXP_EXPECTED_DATA = {0x17AEA0, 0x17AEA8, 0x149DE0, 0x103C98, 0x104000}
EXP_EXPECTED_DATA.update({0x17AEB0, 0x17AEB8})


def enc_bl(src, dst):
    delta = dst - src
    assert delta % 4 == 0, "bl 目标未对齐"
    assert -(1 << 27) <= delta < (1 << 27), "bl 超出 ±128MB 范围"
    return 0x94000000 | ((delta >> 2) & 0x03FFFFFF)


def enc_b(src, dst):
    delta = dst - src
    assert delta % 4 == 0, "b 目标未对齐"
    assert -(1 << 27) <= delta < (1 << 27), "b 超出 ±128MB 范围"
    return 0x14000000 | ((delta >> 2) & 0x03FFFFFF)


def load_object(path, symbols):
    elf = ELFFile(open(path, "rb"))
    text = elf.get_section_by_name(".text")
    data = text.data()
    syms = {}
    for s in elf.get_section_by_name(".symtab").iter_symbols():
        if s.name and s.name not in syms:
            syms[s.name] = s["st_value"]
    missing = [n for n in symbols if n not in syms]
    assert not missing, f"{os.path.basename(path)} 缺少符号: {missing}"
    relocs = []
    rela = elf.get_section_by_name(".rela.text")
    if rela is not None and rela["sh_size"]:
        symtab = elf.get_section_by_name(".symtab")
        for r in rela.iter_relocations():
            sym = symtab.get_symbol(r["r_info_sym"])
            relocs.append((r["r_offset"], r["r_info_type"], sym.name, r["r_addend"]))
    return data, syms, relocs


def extract_ext_va(sym_name):
    """ext_<十六进制VA> -> 目标虚拟地址（原 .so 的静态地址）。"""
    m = re.fullmatch(r"ext_([0-9a-f]+)", sym_name)
    assert m, "重定位符号不是 ext_<VA> 形式: " + repr(sym_name)
    return int(m.group(1), 16)


def encode_reloc(word, rtype, p, s):
    """把一条 AArch64 重定位按最终位置 p、目标地址 s 编码后返回新指令字。"""
    if rtype in (RELOC_CALL26, RELOC_JUMP26):
        delta = s - p
        assert delta % 4 == 0, ("分支目标未对齐", hex(p), hex(s))
        assert -(1 << 27) <= delta < (1 << 27), ("分支超出 ±128MB", hex(p), hex(s))
        opcode = 0x94000000 if rtype == RELOC_CALL26 else 0x14000000
        assert (word & 0xFC000000) == opcode, ("分支指令字异常", hex(word))
        return opcode | ((delta >> 2) & 0x03FFFFFF)
    if rtype == RELOC_ADR_PREL_PG_HI21:
        page_delta = ((s & ~0xFFF) - (p & ~0xFFF)) >> 12
        assert -(1 << 20) <= page_delta < (1 << 20), ("adrp 页差超范围", hex(p), hex(s))
        assert (word & 0x9F000000) == 0x90000000, ("adrp 指令字异常", hex(word))
        imm21 = page_delta & 0x1FFFFF
        return (word & 0x9F00001F) | ((imm21 & 3) << 29) | (((imm21 >> 2) & 0x7FFFF) << 5)
    if rtype == RELOC_ADD_ABS_LO12_NC:
        assert (word & 0x7F800000) == 0x11000000, ("add 指令字异常", hex(word))
        return (word & 0xFFC003FF) | ((s & 0xFFF) << 10)
    if rtype in LDST_SHIFT:
        shift = LDST_SHIFT[rtype]
        assert s & ((1 << shift) - 1) == 0, ("ldst 目标未按访问宽度对齐", hex(s), shift)
        return (word & 0xFFC003FF) | (((s & 0xFFF) >> shift) << 10)
    raise AssertionError("不支持的重定位类型: %d" % rtype)


def apply_relocations(buf, base_va, obj_len, relocs, expected_branch, expected_data, label):
    """按最终放置地址回填重定位，并校验每个 ext_ 符号都在预期目标集合内。"""
    counts = {}
    for off, rtype, sym_name, addend in relocs:
        assert rtype in SUPPORTED_RELOCS, (label, hex(off), rtype)
        assert addend == 0, (label, hex(off), sym_name, addend)
        s = extract_ext_va(sym_name)
        if rtype in (RELOC_CALL26, RELOC_JUMP26):
            assert s in expected_branch, (label, hex(off), hex(s))
        else:
            assert s in expected_data, (label, hex(off), hex(s))
        assert 0 <= off <= obj_len - 4 and off % 4 == 0, (label, hex(off), obj_len)
        p = base_va + off
        word = struct.unpack_from("<I", buf, p)[0]
        struct.pack_into("<I", buf, p, encode_reloc(word, rtype, p, s))
        counts[rtype] = counts.get(rtype, 0) + 1
    print("%s 重定位回填 %d 项: %s" % (
        label, len(relocs), {hex(k): v for k, v in sorted(counts.items())}))


def verify_relocated(buf, base_va, code_len, relocs, expected_branch, expected_data, label):
    """静态校验：重定位后的每条引用反汇编目标正确，且代码区不存在字面量绝对地址。"""
    md = Cs(CS_ARCH_ARM64, CS_MODE_ARM)
    data_pages = {s & ~0xFFF for s in expected_data}

    def dis1(va):
        out = list(md.disasm(bytes(buf[va:va + 4]), va))
        assert len(out) == 1, (label, hex(va))
        return out[0]

    for off, rtype, sym_name, _addend in relocs:
        va = base_va + off
        s = extract_ext_va(sym_name)
        ins = dis1(va)
        if rtype == RELOC_CALL26:
            assert ins.mnemonic == "bl" and ins.op_str == "#" + hex(s), (
                label, hex(va), ins.mnemonic, ins.op_str, hex(s))
        elif rtype == RELOC_JUMP26:
            assert ins.mnemonic == "b" and ins.op_str == "#" + hex(s), (
                label, hex(va), ins.mnemonic, ins.op_str, hex(s))
        elif rtype == RELOC_ADR_PREL_PG_HI21:
            assert ins.mnemonic == "adrp" and ins.op_str.endswith(", #" + hex(s & ~0xFFF)), (
                label, hex(va), ins.mnemonic, ins.op_str, hex(s & ~0xFFF))
        elif rtype == RELOC_ADD_ABS_LO12_NC:
            # capstone 对 lo12==0 输出 "#0" 而非 "#0x0"，需同时接受
            lo = s & 0xFFF
            assert ins.mnemonic == "add" and (
                ins.op_str.endswith(", #" + hex(lo)) or (lo == 0 and ins.op_str.endswith(", #0"))), (
                label, hex(va), ins.mnemonic, ins.op_str, hex(lo))
        else:
            assert ins.mnemonic in ("ldr", "str") and ("#" + hex(s & 0xFFF)) in ins.op_str, (
                label, hex(va), ins.mnemonic, ins.op_str, hex(s & 0xFFF))

    code = bytes(buf[base_va:base_va + code_len])
    insns = list(md.disasm(code, base_va))
    assert len(insns) * 4 == code_len, ("代码区无法完整反汇编", label, len(insns) * 4, code_len)
    ext_targets = set()
    adrp_pages = set()
    for ins in insns:
        ops = ins.op_str
        if ins.mnemonic.startswith("ldr") and "#" in ops and "[" not in ops:
            raise AssertionError("%s 存在字面量加载（绝对地址池）: %#x %s %s" % (
                label, ins.address, ins.mnemonic, ops))
        if ins.mnemonic in ("bl", "b") and ops.startswith("#"):
            tgt = int(ops[1:], 16)
            if base_va <= tgt < base_va + code_len:
                assert (tgt - base_va) % 4 == 0, (label, hex(ins.address), hex(tgt))
            else:
                assert tgt in expected_branch, (label, hex(ins.address), ins.mnemonic, hex(tgt))
                ext_targets.add(tgt)
        if ins.mnemonic == "adrp":
            page = int(ops.split(", ")[1][1:], 16)
            assert page in data_pages, (label, hex(ins.address), ops)
            adrp_pages.add(page)
    print("%s 校验通过: %d 条指令，外部分支目标 %d 个，adrp 页 %d 个，无字面量绝对地址" % (
        label, len(insns), len(ext_targets), len(adrp_pages)))


def declare_injected_memory(raw, buf, auto_size):
    elf = ELFFile(io.BytesIO(raw))
    # Retain the build-id NOTE and replace only the optional compiler NOTE.
    note = elf.get_segment(4)
    assert note["p_type"] == "PT_NOTE" and note["p_offset"] == 0x1327CC
    assert note["p_filesz"] == 0x98 and len(raw) < CAVE2
    at = elf.header["e_phoff"] + 4 * elf.header["e_phentsize"]
    struct.pack_into("<IIQQQQQQ", buf, at, 1, 5, CAVE2, CAVE2, CAVE2,
                     auto_size, auto_size, 0x1000)
    buf.extend(bytes(CAVE2 + auto_size - len(buf)))
    for index, segment in enumerate(elf.iter_segments()):
        if segment["p_type"] != "PT_LOAD":
            continue
        at = elf.header["e_phoff"] + index * elf.header["e_phentsize"]
        if segment["p_flags"] == 5:
            assert segment["p_vaddr"] == 0 and segment["p_filesz"] == 0x132864
            assert segment["p_memsz"] == segment["p_filesz"]
            struct.pack_into("<QQ", buf, at + 32, CAVE_PAGE_END, CAVE_PAGE_END)
        elif segment["p_flags"] == 6:
            assert segment["p_vaddr"] + segment["p_memsz"] == 0x17AB78
            assert INJECTED_BSS_END <= 0x180000
            struct.pack_into("<Q", buf, at + 40,
                             INJECTED_BSS_END - segment["p_vaddr"])
    for index, section in enumerate(elf.iter_sections()):
        if section.name == ".bss":
            assert section["sh_addr"] + section["sh_size"] == 0x17AB78
            at = elf.header["e_shoff"] + index * elf.header["e_shentsize"]
            struct.pack_into("<Q", buf, at + 32,
                             INJECTED_BSS_END - section["sh_addr"])
            break
    else:
        raise AssertionError("Original BSS section missing")
    print("Declared RX tail and injected BSS through %#x" % INJECTED_BSS_END)


def main():
    global HOOK_OBJ, AUTO_OBJ, EXP_OBJ, OUT_SO, INJECTED_BSS_END
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--stage", type=int, choices=range(1, 7), default=1)
    parser.add_argument("--objects-dir")
    parser.add_argument("--output")
    parser.add_argument("--bundle-123", action="store_true")
    args = parser.parse_args()
    objects = output_path(args.objects_dir or ".tools/stage-%d" % args.stage)
    HOOK_OBJ, AUTO_OBJ, EXP_OBJ = (str(objects / name) for name in
                                 ("hook.o", "auto_hook.o", "exp_hook.o"))
    OUT_SO = str(output_path(args.output or
                            "build/stage-%d/lib/arm64-v8a/libfortress-under-siege.so" % args.stage))
    print("PRECHECK", OUT_SO)
    raw = open(SRC_SO, "rb").read()
    hook, syms, hook_relocs = load_object(HOOK_OBJ, SYMBOLS)
    auto, auto_syms, auto_relocs = load_object(AUTO_OBJ, AUTO_SYMBOLS)
    exp, exp_syms, exp_relocs = load_object(EXP_OBJ, EXP_SYMBOLS)
    feature, feature_descriptor = None, None
    if args.bundle_123:
        import feature_module
        feature, feature_descriptor = feature_module.pack(objects, sys.modules[__name__], auto_syms, exp_syms)
        INJECTED_BSS_END = feature_descriptor["bss_end"]
        assert CAVE2 + len(auto) <= feature_module.FEATURE_BASE
    assert CAVE + len(hook) <= CAVE_PAGE_END, (
        f"代码洞超页: {hex(CAVE + len(hook))} > {hex(CAVE_PAGE_END)}"
    )
    assert all(b == 0 for b in raw[0x132864:CAVE_FILE_END]), "代码洞区域非零，拒绝覆盖"
    assert len(hook) % 4 == 0, "代码洞长度未按 4 字节对齐"
    assert CAVE2 + len(auto) <= CAVE2_END, (
        f"第二代码洞超界: {hex(CAVE2 + len(auto))} > {hex(CAVE2_END)}"
    )
    assert all(b == 0 for b in raw[0x800A0:0x81094]), "原控制代码洞非零"
    assert len(auto) % 4 == 0, "第二代码洞长度未按 4 字节对齐"
    assert CAVE3 + len(exp) <= CAVE3_LIMIT, (
        f"第三代码洞超界: {hex(CAVE3 + len(exp))} > {hex(CAVE3_LIMIT)}"
    )
    assert all(b == 0 for b in raw[CAVE3:CAVE3_LIMIT]), "第三代码洞区域非零，拒绝覆盖"
    assert len(exp) % 4 == 0, "第三代码洞长度未按 4 字节对齐"

    buf = bytearray(raw)
    declared_size = len(auto) if feature is None else feature_descriptor["end"] - CAVE2
    declare_injected_memory(raw, buf, declared_size)

    # 先把三份注入代码写入各自代码洞的最终位置，再按最终位置回填重定位
    buf[CAVE:CAVE + len(hook)] = hook
    buf[CAVE2:CAVE2 + len(auto)] = auto
    buf[CAVE3:CAVE3 + len(exp)] = exp
    if feature is not None:
        buf[feature_module.FEATURE_BASE:feature_descriptor["end"]] = feature
        feature_patches = {
            0x653D0: (0xA9BB7BFD, 0x00),
            0x69368: (0xA9BE7BFD, 0x24),
            0x69564: (0xA9BD7BFD, 0x28),
            0x713A8: (0xA9BC7BFD, 0x2C),
            0x69638: (0xA9BB7BFD, 0x30),
            0x72F70: (0xB40000C0, 0x34),
            0x72FE0: (0xB5FFFCA0, 0x38),
            0x480F0: (0x361FF582, 0x3C),
            0x6829C: (0xA9B37BFD, 0x40),
            0x6BCC4: (0xA9B57BFD, 0x44),
            0x73044: (0x4B010000, 0x48),
            0x475E0: (0xA9B87BFD, 0x50),
            0x47D14: (0xA9B87BFD, 0x54),
        }
        for address, (original_word, offset) in feature_patches.items():
            assert struct.unpack_from("<I", raw, address)[0] == original_word, hex(address)
            struct.pack_into("<I", buf, address, enc_b(address, feature_module.FEATURE_BASE + offset))
    apply_relocations(buf, CAVE, len(hook), hook_relocs,
                      HOOK_EXPECTED_BRANCH, HOOK_EXPECTED_DATA, "hook")
    apply_relocations(buf, CAVE2, len(auto), auto_relocs,
                      AUTO_EXPECTED_BRANCH, AUTO_EXPECTED_DATA, "auto_hook")
    apply_relocations(buf, CAVE3, len(exp), exp_relocs,
                      EXP_EXPECTED_BRANCH, EXP_EXPECTED_DATA, "exp_hook")

    def rd32(off):
        return struct.unpack_from("<I", buf, off)[0]

    # 校验原始指令，避免误判版本
    assert rd32(PATCH_POP_CAP) == ORIG_POP_CAP_WORD, "0x65408 原始指令不匹配"
    assert rd32(PATCH_BATCH_CALL) == ORIG_BATCH_CALL_WORD, "0x6b644 原始指令不匹配"
    assert rd32(PATCH_DRAW_CALL) == ORIG_DRAW_CALL_WORD, "0x42b60 原始指令不匹配"
    for i, w in enumerate(ORIG_TOUCH_WORDS):
        assert rd32(PATCH_TOUCH_BEGIN + i * 4) == w, f"0x4a214+{i*4:#x} 原始指令不匹配"
    assert rd32(PATCH_AI_CALL) == ORIG_AI_CALL_WORD, "0x72cfc 原始指令不匹配"
    assert rd32(PATCH_OCC_CHECK) == ORIG_OCC_CHECK_WORD, "0x75254 原始指令不匹配"
    assert rd32(PATCH_UNIT_PITCH) == ORIG_UNIT_PITCH_WORD, "0x708e4 原始指令不匹配"
    assert rd32(PATCH_BUILDING_RECT) == ORIG_BUILDING_RECT_WORD, "0x6a0bc 原始指令不匹配"
    assert rd32(PATCH_TABLE1_STR) == ORIG_TABLE1_STR_WORD, "0x78a2c 原始指令不匹配"
    assert rd32(PATCH_TABLE1_STR2) == ORIG_TABLE1_STR2_WORD, "0x78a30 原始指令不匹配"
    assert rd32(PATCH_TABLE2_STR) == ORIG_TABLE2_STR_WORD, "0x78a88 原始指令不匹配"
    assert rd32(PATCH_TABLE2_STR2) == ORIG_TABLE2_STR2_WORD, "0x78a8c 原始指令不匹配"
    assert rd32(PATCH_AI_LOCK) == ORIG_AI_LOCK_WORD, "0x72c28 原始指令不匹配"
    assert rd32(PATCH_ONDEAD_CALL) == ORIG_ONDEAD_CALL_WORD, "0x7385c 原始指令不匹配"
    assert rd32(PATCH_ONDEAD_TAIL1) == ORIG_ONDEAD_TAIL1_WORD, "0x72898 原始指令不匹配"
    assert rd32(PATCH_ONDEAD_TAIL2) == ORIG_ONDEAD_TAIL2_WORD, "0x7295c 原始指令不匹配"
    assert rd32(PATCH_DEAD_INIT) == ORIG_DEAD_INIT_WORD, "0x717ac 原始指令不匹配"
    assert rd32(PATCH_ARROW_PARA) == ORIG_ARROW_PARA_WORD, "0x7c610 原始指令不匹配"
    assert rd32(PATCH_UNIT_INIT) == ORIG_UNIT_INIT_WORD, "0x71214 原始指令不匹配"
    assert rd32(PATCH_MELEE_CALL) == ORIG_MELEE_CALL_WORD, "0x73188 原始指令不匹配"
    assert rd32(PATCH_ARROW_HIT1) == ORIG_ARROW_HIT1_WORD, "0x7c6ac 原始指令不匹配"
    assert rd32(PATCH_ARROW_HIT2) == ORIG_ARROW_HIT2_WORD, "0x7c7f8 原始指令不匹配"
    assert rd32(PATCH_FIRE_CALL) == ORIG_FIRE_CALL_WORD, "0x73364 原始指令不匹配"
    assert rd32(PATCH_BLDG_FIRE_CALL) == ORIG_BLDG_FIRE_CALL_WORD, "0x702c4 原始指令不匹配"
    for address, (word, _module, _symbol) in EXTRA_PATCHES.items():
        assert rd32(address) == word, ("Original entry mismatch", hex(address))
    for address, (word, _replacement) in EXTRA_WORD_PATCHES.items():
        assert rd32(address) == word, ("Original word mismatch", hex(address))

    # 1. 人口上限 5 -> 9999
    struct.pack_into("<I", buf, PATCH_POP_CAP, NEW_POP_CAP_WORD)

    # 2. 批量落兵调用点
    batch_va = CAVE + syms["batch_hook"]
    struct.pack_into("<I", buf, PATCH_BATCH_CALL, enc_bl(PATCH_BATCH_CALL, batch_va))

    # 3. 渲染钩子调用点
    draw_va = CAVE + syms["draw_hook"]
    struct.pack_into("<I", buf, PATCH_DRAW_CALL, enc_bl(PATCH_DRAW_CALL, draw_va))

    # 4. 触摸入口跳转（仅覆盖首条；其余 3 条由 tramp_touch_begin 重放）
    touch_va = CAVE + syms["touch_hook"]
    struct.pack_into("<I", buf, PATCH_TOUCH_BEGIN, enc_b(PATCH_TOUCH_BEGIN, touch_va))

    # 重放写入：上面已提前写入代码洞并回填重定位
    # 5. 代码洞一（已写入并重定位）
    # 6. 自动索敌钩子：DoAI 内 UnitMainCore 调用点改为 bl auto_hook
    auto_va = CAVE2 + auto_syms["auto_hook"]
    struct.pack_into("<I", buf, PATCH_AI_CALL, enc_bl(PATCH_AI_CALL, auto_va))

    # 7. 放开占用格拦截，允许玩家单位向敌方占据格下达攻击指令
    struct.pack_into("<I", buf, PATCH_OCC_CHECK, NEW_OCC_CHECK_WORD)

    # 9. 士兵放置范围限制：CUnit::CheckPlace 跳过 IsInPitchRect
    struct.pack_into("<I", buf, PATCH_UNIT_PITCH, NEW_UNIT_PITCH_WORD)

    # 10. 建筑布设区域限制：CScene::CheckPlaceBuilding 跳过 camp==1 矩形检查
    struct.pack_into("<I", buf, PATCH_BUILDING_RECT, NEW_BUILDING_RECT_WORD)

    # 11. FindMapKeyElement +0x2a8 表写越界守卫：两处 str 对改为 bl 守卫 + nop
    gp1_va = CAVE2 + auto_syms["guard_pair1"]
    gsk_va = CAVE2 + auto_syms["guard_skip"]
    struct.pack_into("<I", buf, PATCH_TABLE1_STR, enc_bl(PATCH_TABLE1_STR, gp1_va))
    struct.pack_into("<I", buf, PATCH_TABLE1_STR2, NEW_NOP_WORD)
    struct.pack_into("<I", buf, PATCH_TABLE2_STR, enc_bl(PATCH_TABLE2_STR, gsk_va))
    struct.pack_into("<I", buf, PATCH_TABLE2_STR2, NEW_NOP_WORD)

    # 12. DoAI 入口冷却锁门控：cbz -> 无条件 b 0x72ce0，带锁单位也进入 auto_hook 路径
    struct.pack_into("<I", buf, PATCH_AI_LOCK, NEW_AI_LOCK_WORD)

    # 13. 尸体持久化与箭矢点燃
    cu_va = CAVE2 + auto_syms["corpse_update"]
    cdt_va = CAVE2 + auto_syms["corpse_dead_tail"]
    ci_va = CAVE2 + auto_syms["corpse_init"]
    cah_va = CAVE2 + auto_syms["corpse_arrow_hook"]
    struct.pack_into("<I", buf, PATCH_ONDEAD_CALL, enc_bl(PATCH_ONDEAD_CALL, cu_va))
    struct.pack_into("<I", buf, PATCH_ONDEAD_TAIL1, enc_b(PATCH_ONDEAD_TAIL1, cdt_va))
    struct.pack_into("<I", buf, PATCH_ONDEAD_TAIL2, enc_b(PATCH_ONDEAD_TAIL2, cdt_va))
    struct.pack_into("<I", buf, PATCH_DEAD_INIT, enc_bl(PATCH_DEAD_INIT, ci_va))
    struct.pack_into("<I", buf, PATCH_ARROW_PARA, enc_bl(PATCH_ARROW_PARA, cah_va))

    # 14. 战斗经验与实时升级（第三代码洞）
    ui_va = CAVE3 + exp_syms["unit_init_hook"]
    me_va = CAVE3 + exp_syms["melee_exp_hook"]
    ae_va = CAVE3 + exp_syms["arrow_exp_hook"]
    fe_va = CAVE3 + exp_syms["fire_exp_hook"]
    fb_va = CAVE3 + exp_syms["fire_bldg_hook"]
    # 0x71214 必须用 b 进入：bl 会覆盖 x30，导致 CUnit::Init 返回 0x71218 死循环
    struct.pack_into("<I", buf, PATCH_UNIT_INIT, enc_b(PATCH_UNIT_INIT, ui_va))
    struct.pack_into("<I", buf, PATCH_MELEE_CALL, enc_bl(PATCH_MELEE_CALL, me_va))
    struct.pack_into("<I", buf, PATCH_ARROW_HIT1, enc_bl(PATCH_ARROW_HIT1, ae_va))
    struct.pack_into("<I", buf, PATCH_ARROW_HIT2, enc_bl(PATCH_ARROW_HIT2, ae_va))
    struct.pack_into("<I", buf, PATCH_FIRE_CALL, enc_bl(PATCH_FIRE_CALL, fe_va))
    struct.pack_into("<I", buf, PATCH_BLDG_FIRE_CALL, enc_bl(PATCH_BLDG_FIRE_CALL, fb_va))

    extra_targets = {}
    for address, (_word, module, symbol) in EXTRA_PATCHES.items():
        base, symbols = (CAVE2, auto_syms) if module == "auto" else (CAVE3, exp_syms)
        target = base + symbols[symbol]
        struct.pack_into("<I", buf, address, enc_b(address, target))
        extra_targets[address] = target
    for address, (_word, replacement) in EXTRA_WORD_PATCHES.items():
        struct.pack_into("<I", buf, address, replacement)

    # ---- 静态校验 ----
    md = Cs(CS_ARCH_ARM64, CS_MODE_ARM)

    def dis(va, nbytes=4):
        return next(iter(md.disasm(bytes(buf[va:va + nbytes]), va)))

    print("代码洞一: %#x..%#x (%d 字节)" % (CAVE, CAVE + len(hook), len(hook)))
    print("  batch_hook=%#x draw_hook=%#x touch_hook=%#x tramp=%#x" % (
        batch_va, draw_va, touch_va, CAVE + syms["tramp_touch_begin"]))
    print("代码洞二: %#x..%#x (%d 字节) auto_hook=%#x" % (
        CAVE2, CAVE2 + len(auto), len(auto), auto_va))
    print("代码洞三: %#x..%#x (%d 字节) unit_init=%#x melee=%#x arrow=%#x fire=%#x bldg_fire=%#x" % (
        CAVE3, CAVE3 + len(exp), len(exp), ui_va, me_va, ae_va, fe_va, fb_va))
    i = dis(PATCH_POP_CAP)
    assert i.mnemonic == "mov" and i.op_str == "w1, #0x270f", (i.mnemonic, i.op_str)
    print("开上限:", hex(PATCH_POP_CAP), i.mnemonic, i.op_str)
    for va, target, name in (
        (PATCH_BATCH_CALL, batch_va, "批量落兵"),
        (PATCH_DRAW_CALL, draw_va, "绘制阵法框"),
    ):
        i = dis(va)
        assert i.mnemonic == "bl" and i.op_str == "#" + hex(target), (i.mnemonic, i.op_str)
        print(name + ":", hex(va), i.mnemonic, i.op_str)
    i = dis(PATCH_TOUCH_BEGIN)
    assert i.mnemonic == "b" and i.op_str == "#" + hex(touch_va), (i.mnemonic, i.op_str)
    print("触摸接管:", hex(PATCH_TOUCH_BEGIN), i.mnemonic, i.op_str)
    i = dis(PATCH_AI_CALL)
    assert i.mnemonic == "bl" and i.op_str == "#" + hex(auto_va), (i.mnemonic, i.op_str)
    print("自动索敌:", hex(PATCH_AI_CALL), i.mnemonic, i.op_str)
    i = dis(PATCH_OCC_CHECK)
    assert i.mnemonic == "nop", (i.mnemonic, i.op_str)
    print("占用格拦截:", hex(PATCH_OCC_CHECK), i.mnemonic)
    i = dis(PATCH_UNIT_PITCH)
    assert i.mnemonic == "b" and i.op_str == "#0x708b4", (i.mnemonic, i.op_str)
    print("士兵放置范围:", hex(PATCH_UNIT_PITCH), i.mnemonic, i.op_str)
    i = dis(PATCH_BUILDING_RECT)
    assert i.mnemonic == "nop", (i.mnemonic, i.op_str)
    print("建筑布设区域:", hex(PATCH_BUILDING_RECT), i.mnemonic)
    for va, target, name in (
        (PATCH_TABLE1_STR, gp1_va, "表守卫1"),
        (PATCH_TABLE2_STR, gsk_va, "表守卫2"),
    ):
        i = dis(va)
        assert i.mnemonic == "bl" and i.op_str == "#" + hex(target), (i.mnemonic, i.op_str)
        print(name + ":", hex(va), i.mnemonic, i.op_str)
    for va in (PATCH_TABLE1_STR2, PATCH_TABLE2_STR2):
        i = dis(va)
        assert i.mnemonic == "nop", (i.mnemonic, i.op_str)
        print("表守卫占位:", hex(va), i.mnemonic)
    i = dis(PATCH_AI_LOCK)
    assert i.mnemonic == "b" and i.op_str == "#0x72ce0", (i.mnemonic, i.op_str)
    print("AI 冷却锁门控:", hex(PATCH_AI_LOCK), i.mnemonic, i.op_str)
    # 守卫函数体静态复核：只允许保存/恢复 LR、计算 delta、条件写表、还原 cmp 标志
    for sym, nxt_sym in (("guard_pair1", "guard_skip"), ("guard_skip", "corpse_update")):
        start = auto_syms[sym]
        nxt = auto_syms[nxt_sym] if nxt_sym else len(auto)
        code = bytes(buf[CAVE2 + start:CAVE2 + nxt])
        insns = list(md.disasm(code, CAVE2 + start))
        assert insns[0].mnemonic == "str" and insns[0].op_str == "x30, [sp, #-0x10]!", (
            sym, insns[0].mnemonic, insns[0].op_str)
        assert insns[-2].mnemonic == "ldr" and insns[-2].op_str == "x30, [sp], #0x10", (
            sym, insns[-2].mnemonic, insns[-2].op_str)
        assert insns[-1].mnemonic == "ret", (sym, insns[-1].mnemonic)
        for ins in insns[1:-2]:
            assert ins.mnemonic in ("sub", "cmp", "b.hi", "str"), (sym, ins.mnemonic, ins.op_str)
            if ins.mnemonic == "str":
                assert ins.op_str.endswith(("#0x2a8]", "#0x2ac]")), (sym, ins.mnemonic, ins.op_str)
    print("表守卫函数体校验通过: guard_pair1=%#x guard_skip=%#x" % (gp1_va, gsk_va))
    # 尸体持久化与箭矢点燃补丁点复核
    for va, target, mnem, name in (
        (PATCH_ONDEAD_CALL, cu_va, "bl", "尸体更新"),
        (PATCH_ONDEAD_TAIL1, cdt_va, "b", "死亡尾部1"),
        (PATCH_ONDEAD_TAIL2, cdt_va, "b", "死亡尾部2"),
        (PATCH_DEAD_INIT, ci_va, "bl", "死亡初始化"),
        (PATCH_ARROW_PARA, cah_va, "bl", "箭矢尸体钩子"),
    ):
        i = dis(va)
        assert i.mnemonic == mnem and i.op_str == "#" + hex(target), (name, i.mnemonic, i.op_str)
        print(name + ":", hex(va), i.mnemonic, i.op_str)
    # 战斗经验与实时升级补丁点复核（0x71214 必须是 b，其余为 bl）
    for va, target, mnem, name in (
        (PATCH_UNIT_INIT, ui_va, "b", "单位初始化"),
        (PATCH_MELEE_CALL, me_va, "bl", "近战经验"),
        (PATCH_ARROW_HIT1, ae_va, "bl", "箭矢经验1"),
        (PATCH_ARROW_HIT2, ae_va, "bl", "箭矢经验2"),
        (PATCH_FIRE_CALL, fe_va, "bl", "远程开火"),
        (PATCH_BLDG_FIRE_CALL, fb_va, "bl", "建筑开火"),
    ):
        i = dis(va)
        assert i.mnemonic == mnem and i.op_str == "#" + hex(target), (name, i.mnemonic, i.op_str)
        print(name + ":", hex(va), i.mnemonic, i.op_str)
    assert dis(PATCH_UNIT_INIT).mnemonic == "b", "0x71214 必须为 b 而非 bl"
    for address, target in extra_targets.items():
        ins = dis(address)
        assert ins.mnemonic == "b" and ins.op_str == "#" + hex(target)
        print("Foundation hook:", hex(address), EXTRA_PATCHES[address][2], hex(target))
    for address, (_word, replacement) in EXTRA_WORD_PATCHES.items():
        assert rd32(address) == replacement
    # 分支编码应与 enc_b 计算一致（双重校验）
    assert NEW_UNIT_PITCH_WORD == enc_b(PATCH_UNIT_PITCH, 0x708B4)
    assert NEW_AI_LOCK_WORD == enc_b(PATCH_AI_LOCK, 0x72CE0)

    # 校验钩子入口各关键指令
    def insn_at(off):
        return dis(CAVE + off)

    assert insn_at(syms["batch_hook"]).mnemonic == "stp"
    assert insn_at(syms["draw_hook"]).mnemonic == "stp"
    assert insn_at(syms["touch_hook"]).mnemonic == "sub"
    assert insn_at(syms["tramp_touch_begin"]).mnemonic == "stp"
    assert dis(CAVE2 + auto_syms["auto_hook"]).mnemonic == "stp"
    assert dis(CAVE3 + exp_syms["unit_init_hook"]).mnemonic == "stp"
    assert dis(CAVE3 + exp_syms["melee_exp_hook"]).mnemonic == "stp"
    assert dis(CAVE3 + exp_syms["arrow_exp_hook"]).mnemonic == "stp"
    assert dis(CAVE3 + exp_syms["fire_exp_hook"]).mnemonic == "stp"
    assert dis(CAVE3 + exp_syms["fire_bldg_hook"]).mnemonic == "mov"
    assert dis(CAVE3 + exp_syms["exp_slot_set"]).mnemonic == "stp"
    assert dis(CAVE3 + exp_syms["exp_award"]).mnemonic == "stp"

    # 逐条重定位复核 + 代码区无字面量绝对地址（ASLR 安全）
    verify_relocated(buf, CAVE, syms[HOOK_CODE_END_SYMBOL], hook_relocs,
                     HOOK_EXPECTED_BRANCH, HOOK_EXPECTED_DATA, "hook")
    verify_relocated(buf, CAVE2, len(auto), auto_relocs,
                     AUTO_EXPECTED_BRANCH, AUTO_EXPECTED_DATA, "auto_hook")
    verify_relocated(buf, CAVE3, len(exp), exp_relocs,
                     EXP_EXPECTED_BRANCH, EXP_EXPECTED_DATA, "exp_hook")

    os.makedirs(os.path.dirname(OUT_SO), exist_ok=True)
    with open(OUT_SO, "wb") as f:
        f.write(buf)
    if feature_descriptor is not None:
        descriptor = output_path(objects / "feature.json")
        descriptor.write_text(json.dumps(feature_descriptor, indent=2), encoding="utf-8")
    print("原 .so 大小: %d -> 输出大小: %d" % (len(raw), len(buf)))
    print("原 .so  sha256:", hashlib.sha256(raw).hexdigest())
    print("输出 .so sha256:", hashlib.sha256(buf).hexdigest())
    print("补丁输出:", OUT_SO)
    print("静态校验通过")
    print("RESULT=patched")


if __name__ == "__main__":
    sys.exit(main())
