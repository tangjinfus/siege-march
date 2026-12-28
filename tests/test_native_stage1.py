"""Execute the injected AArch64 instructions with native-call fixtures.

These tests validate memory lifetime, ABI and mixed-cell behavior. They are
not a substitute for installation and actual gameplay on the tablet.
"""

import io
import os
import struct
import sys
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path[:0] = [str(ROOT / "tools"), str(ROOT / ".tools/python-libs")]

from elftools.elf.elffile import ELFFile
from unicorn import Uc, UC_ARCH_ARM64, UC_MODE_ARM, UC_HOOK_CODE, UC_PROT_ALL
from unicorn.arm64_const import *
import patch_arm64 as patch
from project_paths import output_path

BASE = 0x7000000000
RAM = 0x50000000
HEAP = 0x52000000
STACK = 0x60000000
RETURN = 0x10000
STAGE = int(os.environ.get("FORTRESS_STAGE", "1"))
BUNDLE = os.environ.get("FORTRESS_BUNDLE") == "1"
RAW = output_path(os.environ.get(
    "FORTRESS_TEST_SO", "build/stage-%d/lib/arm64-v8a/libfortress-under-siege.so" % STAGE)).read_bytes()
OBJECTS = output_path(os.environ.get("FORTRESS_TEST_OBJECTS", ".tools/stage-%d" % STAGE))


def object_symbols(name, base):
    with (OBJECTS / (name + ".o")).open("rb") as source:
        elf = ELFFile(source)
        return {s.name: BASE + base + s["st_value"]
                for s in elf.get_section_by_name(".symtab").iter_symbols()
                if s["st_shndx"] != "SHN_UNDEF" and s.name}


SYMBOLS = dict(object_symbols("auto_hook", patch.CAVE2),
               **object_symbols("exp_hook", patch.CAVE3))
if BUNDLE:
    import json
    feature_descriptor = json.loads((OBJECTS / "feature.json").read_text(encoding="utf-8"))
    SYMBOLS.update({name: BASE + address for name, address in feature_descriptor["symbols"].items()})


class Fixture:
    def __init__(self):
        self.uc = Uc(UC_ARCH_ARM64, UC_MODE_ARM)
        elf = ELFFile(io.BytesIO(RAW))
        for segment in elf.iter_segments():
            if segment["p_type"] != "PT_LOAD":
                continue
            start = BASE + (segment["p_vaddr"] & ~0xfff)
            end = BASE + ((segment["p_vaddr"] + segment["p_memsz"] + 0xfff) & ~0xfff)
            self.uc.mem_map(start, end - start, UC_PROT_ALL)
            self.uc.mem_write(BASE + segment["p_vaddr"], segment.data())
        self.uc.mem_map(RAM, 0x400000)
        self.uc.mem_map(HEAP, 0x800000)
        self.uc.mem_map(STACK, 0x20000)
        self.uc.mem_map(RETURN, 0x1000)
        self.next_heap = HEAP
        self.fail_allocate = False
        self.stops = {RETURN}
        self.stopped = None
        self.cells = {}
        self.events = []
        self.forced_max_hp = None
        self.uc.hook_add(UC_HOOK_CODE, self.hook)
        self.u64(BASE + 0x149de0, BASE + 0x145010)
        self.u64(BASE + 0x149770, RAM + 0x8000)
        if BUNDLE:
            self.u64(RAM + 0x8028, RAM + 0xe000)
            self.u32(RAM + 0x8030, 8)
            self.u32(RAM + 0x8034, 8)

    def u32(self, address, value=None):
        if value is None:
            return struct.unpack("<I", self.uc.mem_read(address, 4))[0]
        self.uc.mem_write(address, struct.pack("<I", value & 0xffffffff))

    def u64(self, address, value=None):
        if value is None:
            return struct.unpack("<Q", self.uc.mem_read(address, 8))[0]
        self.uc.mem_write(address, struct.pack("<Q", value & 0xffffffffffffffff))

    def floating(self, address, value=None):
        if value is None:
            return struct.unpack("<f", self.uc.mem_read(address, 4))[0]
        self.uc.mem_write(address, struct.pack("<f", value))

    def unit(self, address, camp=1, hp=100, state=1, level=1, wall=0):
        self.uc.mem_write(address, bytes(0x500))
        self.u64(address, BASE + 0x145020)
        for offset, value in [(0x2c, max(hp, 100)), (0x30, hp), (0x50, camp),
                              (0x2dc, state), (0x430, level)]:
            self.u32(address + offset, value)
        self.u64(address + 0x420, RAM + 0x6000)
        self.uc.mem_write(address + 0x43e, bytes([wall]))
        return address

    def cell(self, units, flags=0x280, x=3, y=4):
        cell = RAM + 0x7000
        self.uc.mem_write(cell, bytes(0x100))
        self.u32(cell, flags)
        sentinel = cell + 0x10
        nodes = [RAM + 0x9000 + index * 0x20 for index in range(len(units))]
        links = [sentinel] + nodes + [sentinel]
        self.u64(sentinel, nodes[0] if nodes else sentinel)
        self.u64(sentinel + 8, nodes[-1] if nodes else sentinel)
        for index, (node, unit) in enumerate(zip(nodes, units)):
            self.u64(node, links[index + 2])
            self.u64(node + 8, links[index])
            self.u64(node + 16, unit)
            self.u32(unit + 0x10, x)
            self.u32(unit + 0x14, y)
        self.cells[(x, y)] = cell
        return cell, sentinel, nodes

    def set_pc_return(self, result=None):
        if result is not None:
            self.uc.reg_write(UC_ARM64_REG_X0, result)
        self.uc.reg_write(UC_ARM64_REG_PC, self.uc.reg_read(UC_ARM64_REG_LR))

    def hook(self, uc, address, _size, _data):
        if address in self.stops:
            self.stopped = address
            uc.emu_stop()
            return
        offset = address - BASE
        if offset == 0x3c300:
            size = uc.reg_read(UC_ARM64_REG_X0) * uc.reg_read(UC_ARM64_REG_X1)
            result = 0 if self.fail_allocate else self.next_heap
            if result:
                assert result + size <= HEAP + 0x800000
                self.next_heap = (result + size + 15) & ~15
                uc.mem_write(result, bytes(size))
            # A conforming allocator may clobber every caller-saved argument.
            for register in range(UC_ARM64_REG_X0, UC_ARM64_REG_X0 + 18):
                uc.reg_write(register, 0xdead0000 + register)
            for index in range(8):
                uc.reg_write(UC_ARM64_REG_Q0 + index, (0xdeadbeef << 96) + index)
            self.set_pc_return(result)
        elif offset == 0x3e570:
            target = uc.reg_read(UC_ARM64_REG_X0)
            value = uc.reg_read(UC_ARM64_REG_W1) & 255
            count = uc.reg_read(UC_ARM64_REG_X2)
            uc.mem_write(target, bytes([value]) * count)
            self.set_pc_return(target)
        elif offset == 0x3c140:
            self.set_pc_return(0)
        elif offset == 0x71d98:
            target = uc.reg_read(UC_ARM64_REG_X0)
            damage = uc.reg_read(UC_ARM64_REG_W1)
            hp = self.u32(target + 0x30)
            state = self.u32(target + 0x2dc)
            if hp and state not in (0x2000, 0x4000):
                hp = max(hp - damage, 0)
                self.u32(target + 0x30, hp)
                if not hp:
                    self.u32(target + 0x2dc, 0x2000)
            self.set_pc_return(0x12345678)
        elif offset == 0x70bfc:
            unit = uc.reg_read(UC_ARM64_REG_X0)
            level = uc.reg_read(UC_ARM64_REG_W1)
            new_max = self.forced_max_hp or (100 + max(10 * (level - 1), 10))
            self.u32(unit + 0x430, level)
            self.u32(unit + 0x2c, new_max)
            self.u32(unit + 0x30, 0xffffffff)  # simulate native 32-bit overflow
            self.events.append(("level", unit, level))
            self.set_pc_return(0)
        elif offset == 0x7ca60:
            values = [uc.reg_read(UC_ARM64_REG_X0 + i) for i in range(8)]
            vectors = [uc.reg_read(UC_ARM64_REG_Q0 + i) for i in range(8)]
            self.events.append(("fire", values, vectors))
            self.u32(values[0] + 0x7c, values[1])
            self.set_pc_return(0)
        elif offset == 0x3edf0:
            x = uc.reg_read(UC_ARM64_REG_W1)
            y = uc.reg_read(UC_ARM64_REG_W2)
            self.events.append(("grid", x, y))
            self.set_pc_return(self.cells.get((x, y), 0))
        elif offset == 0x3fed0:
            unit = uc.reg_read(UC_ARM64_REG_X0)
            dt = struct.unpack("<f", struct.pack("<I", uc.reg_read(UC_ARM64_REG_S0)))[0]
            timer = self.floating(unit + 0x36c) + dt
            self.floating(unit + 0x36c, timer)
            if timer > 2:
                self.events.append(("settle", unit))
                uc.reg_write(UC_ARM64_REG_PC, SYMBOLS["corpse_dead_tail"])
            else:
                self.set_pc_return()
        elif offset == 0x3d440:
            unit = uc.reg_read(UC_ARM64_REG_X0)
            state = uc.reg_read(UC_ARM64_REG_W1)
            self.u32(unit + 0x2dc, state)
            self.events.append(("state", unit, state))
            self.set_pc_return()
        elif offset in (0x3fda0, 0x3dc30):
            self.set_pc_return(RAM + 0xb000)
        elif offset in (0x3e300, 0x3afe0, 0x3ec30, 0x3e5f0, 0x3b4e0, 0x40080):
            self.events.append(("native", offset))
            self.set_pc_return(0)

    def run(self, name, registers=None, stops=None, vectors=None, floats=None):
        self.stops = set(stops or [RETURN])
        self.stopped = None
        sp = STACK + 0x1ff00
        for index in range(19, 29):
            self.uc.reg_write(UC_ARM64_REG_X0 + index, 0xabc000 + index)
        self.uc.reg_write(UC_ARM64_REG_X29, 0xabc01d)
        self.uc.reg_write(UC_ARM64_REG_SP, sp)
        self.uc.reg_write(UC_ARM64_REG_LR, RETURN)
        for register, value in (registers or {}).items():
            self.uc.reg_write(register, value)
        for index, value in enumerate(vectors or []):
            self.uc.reg_write(UC_ARM64_REG_Q0 + index, value)
        for index, value in enumerate(floats or []):
            bits = struct.unpack("<I", struct.pack("<f", value))[0]
            self.uc.reg_write(UC_ARM64_REG_S0 + index, bits)
        self.uc.emu_start(SYMBOLS[name], 0, timeout=10_000_000, count=5_000_000)
        if self.stopped is None:
            raise AssertionError("Instruction/time limit before return: " + name)
        return {register: self.uc.reg_read(register) for register in
                (UC_ARM64_REG_X0, UC_ARM64_REG_X1, UC_ARM64_REG_X2,
                 UC_ARM64_REG_X16, UC_ARM64_REG_X17, UC_ARM64_REG_X19,
                 UC_ARM64_REG_X20, UC_ARM64_REG_X28, UC_ARM64_REG_X29,
                 UC_ARM64_REG_SP, UC_ARM64_REG_LR, UC_ARM64_REG_W27)}

    def metadata(self, unit, create=0):
        return self.run("unit_meta_get", {UC_ARM64_REG_X0: unit,
                                         UC_ARM64_REG_W1: create})[UC_ARM64_REG_X0]

    def register(self, unit):
        return self.run("unit_register", {UC_ARM64_REG_X0: unit})[UC_ARM64_REG_X0]


class LifetimeTests(unittest.TestCase):
    def test_independent_entries_and_same_address_generation(self):
        f = Fixture()
        a = f.register(RAM)
        b = f.register(RAM + 0x1000)
        self.assertNotEqual(a, b)
        first = f.u64(a + 8)
        f.u32(a + 16, 77)
        self.assertEqual(f.u32(b + 16), 0)
        self.assertEqual(f.metadata(RAM), a)
        f.register(RAM)
        self.assertGreater(f.u64(a + 8), first)
        self.assertEqual(f.u32(a + 16), 0)

    def test_collision_survives_tombstone_and_lookup_never_dereferences(self):
        f = Fixture()
        a, b = RAM, RAM + 0x200010
        hash_key = lambda key: ((key >> 4) ^ (key >> 21)) & 0x1ffff
        self.assertEqual(hash_key(a), hash_key(b))
        ea, eb = f.register(a), f.register(b)
        f.run("unit_dtor_hook", {UC_ARM64_REG_X0: a}, [BASE + 0x70d78])
        self.assertEqual(f.metadata(a), 0)
        self.assertEqual(f.metadata(b), eb)
        ec = f.register(a)
        self.assertEqual(ea, ec)
        self.assertEqual(f.metadata(0x777777777777), 0)

    def test_allocation_failure_and_full_table_do_not_overwrite(self):
        f = Fixture()
        f.fail_allocate = True
        self.assertEqual(f.metadata(RAM, 1), 0)
        self.assertEqual(f.u64(BASE + 0x17aeb0), 0)
        f.fail_allocate = False
        f.register(RAM)
        table = f.u64(BASE + 0x17aeb0)
        record = struct.pack("<QQIIII", 2, 99, 123, 0, 0, 0)
        f.uc.mem_write(table, record * 131072)
        self.assertEqual(f.metadata(RAM, 1), 0)
        self.assertEqual(f.u32(table + 16), 123)
        f.u64(table + 57 * 32, 1)
        self.assertEqual(f.metadata(RAM, 1), table + 57 * 32)
        self.assertEqual(f.u32(table + 16), 123)

    def test_init_and_destructor_replay_correct_native_instructions(self):
        f = Fixture()
        f.unit(RAM)
        result = f.run("unit_init_hook", {UC_ARM64_REG_X0: RAM,
                                         UC_ARM64_REG_X1: RAM + 0x6000},
                       [BASE + 0x71218])
        self.assertEqual(result[UC_ARM64_REG_X0], RAM)
        self.assertEqual(result[UC_ARM64_REG_X1], RAM + 0x6000)
        self.assertEqual(result[UC_ARM64_REG_SP], STACK + 0x1ff00 - 0x30)
        self.assertEqual(result[UC_ARM64_REG_LR], RETURN)
        self.assertNotEqual(f.metadata(RAM), 0)
        result = f.run("unit_dtor_hook", {UC_ARM64_REG_X0: RAM},
                       [BASE + 0x70d78])
        self.assertEqual(result[UC_ARM64_REG_X1], BASE + 0x149000)
        self.assertEqual(result[UC_ARM64_REG_SP], STACK + 0x1ff00)
        self.assertEqual(f.metadata(RAM), 0)


class ExperienceTests(unittest.TestCase):
    def fixture(self, hp=200):
        f = Fixture()
        f.unit(RAM, camp=1)
        f.unit(RAM + 0x1000, camp=2, hp=hp)
        f.unit(RAM + 0x2000, camp=1)
        f.register(RAM)
        f.register(RAM + 0x2000)
        return f

    def melee(self, f, damage):
        return f.run("melee_exp_hook", {UC_ARM64_REG_X0: RAM + 0x1000,
                                        UC_ARM64_REG_W1: damage,
                                        UC_ARM64_REG_X19: RAM,
                                        UC_ARM64_REG_X20: BASE + 0x149000})

    def test_damage_kill_and_independent_xp_never_touch_burn_float(self):
        f = self.fixture()
        f.floating(RAM + 0x444, 1.25)
        f.floating(RAM + 0x1000 + 0x444, -1.0)
        result = self.melee(f, 40)
        self.assertEqual(result[UC_ARM64_REG_X0], 0x12345678)
        self.assertEqual(result[UC_ARM64_REG_X19], RAM)
        self.assertEqual(result[UC_ARM64_REG_X20], BASE + 0x149000)
        self.assertEqual(result[UC_ARM64_REG_SP], STACK + 0x1ff00)
        entry = f.metadata(RAM)
        self.assertEqual(f.u32(entry + 16), 40)
        self.assertEqual(f.u32(f.metadata(RAM + 0x2000) + 16), 0)
        f.u32(RAM + 0x1000 + 0x30, 30)
        self.melee(f, 100)
        self.assertEqual(f.u32(RAM + 0x430), 2)
        self.assertEqual(f.u32(entry + 16), 20)
        self.assertEqual(f.floating(RAM + 0x444), 1.25)
        self.assertEqual(f.floating(RAM + 0x1000 + 0x444), -1)
        self.melee(f, 100)
        self.assertEqual(f.u32(entry + 16), 20)  # no repeated corpse kill XP

    def test_multiple_levels_and_64_bit_health_rescale(self):
        f = self.fixture(hp=600)
        self.mlee_assert(f, 600, 4, 200)
        f = self.fixture(hp=5_000_000)
        f.u32(RAM + 0x430, 9998)
        f.u32(RAM + 0x1000 + 0x430, 9998)
        f.u32(RAM + 0x30, 6_000_000)
        f.u32(RAM + 0x2c, 9_000_000)
        f.forced_max_hp = 9_007_200
        self.melee(f, 5_000_000)
        self.assertEqual(f.u32(RAM + 0x430), 9999)
        self.assertEqual(f.u32(RAM + 0x30), 6_004_800)

    def mlee_assert(self, f, damage, level, xp):
        self.melee(f, damage)
        self.assertEqual(f.u32(RAM + 0x430), level)
        self.assertEqual(f.u32(f.metadata(RAM) + 16), xp)

    def test_first_projectile_allocation_preserves_all_fire_arguments(self):
        f = self.fixture()
        fly = RAM + 0x3000
        args = [fly, 1, 25, 10, 12, 13, 14, 15]
        vectors = [((i + 1) << 96) + 0x123456789abc for i in range(8)]
        registers = {UC_ARM64_REG_X0 + i: value for i, value in enumerate(args)}
        registers[UC_ARM64_REG_X19] = RAM
        registers[UC_ARM64_REG_X20] = fly
        result = f.run("fire_exp_hook", registers, vectors=vectors)
        self.assertEqual(f.events[-1], ("fire", args, vectors))
        self.assertEqual(result[UC_ARM64_REG_SP], STACK + 0x1ff00)
        table = f.u64(BASE + 0x17aea0)
        self.assertEqual(f.u64(table), fly)
        self.assertEqual(f.u64(table + 8), RAM)
        self.assertEqual(f.u64(table + 16), f.u64(f.metadata(RAM) + 8))

    def test_arrow_awards_only_current_living_attacker_generation(self):
        f = self.fixture()
        fly = RAM + 0x3000
        f.run("fire_exp_hook", {UC_ARM64_REG_X0: fly, UC_ARM64_REG_W1: 1,
                               UC_ARM64_REG_X19: RAM})
        f.run("arrow_exp_hook", {UC_ARM64_REG_X0: RAM + 0x1000,
                                UC_ARM64_REG_W1: 25, UC_ARM64_REG_X19: fly})
        self.assertEqual(f.u32(f.metadata(RAM) + 16), 25)
        f.run("unit_dtor_hook", {UC_ARM64_REG_X0: RAM}, [BASE + 0x70d78])
        f.uc.mem_unmap(RAM, 0x1000)  # stale pointer must not be dereferenced
        f.run("arrow_exp_hook", {UC_ARM64_REG_X0: RAM + 0x1000,
                                UC_ARM64_REG_W1: 25, UC_ARM64_REG_X19: fly})
        f.uc.mem_map(RAM, 0x1000)
        f.unit(RAM)
        f.register(RAM)
        f.run("arrow_exp_hook", {UC_ARM64_REG_X0: RAM + 0x1000,
                                UC_ARM64_REG_W1: 25, UC_ARM64_REG_X19: fly})
        self.assertEqual(f.u32(f.metadata(RAM) + 16), 0)

    def test_building_fire_clears_reused_projectile_attribution(self):
        f = self.fixture()
        fly = RAM + 0x3000
        f.u32(fly + 0xc4, 42)
        f.run("fire_bldg_hook", {UC_ARM64_REG_X0: fly, UC_ARM64_REG_W1: 1})
        self.assertEqual(f.u32(fly + 0xc4), 0xffffffff)


class CorpseTests(unittest.TestCase):
    def fixture(self, include_friend=False, include_enemy=False):
        f = Fixture()
        units = [f.unit(RAM, camp=2, hp=0, state=0x2000)]
        if include_friend:
            units.append(f.unit(RAM + 0x1000, camp=1))
        if include_enemy:
            units.append(f.unit(RAM + 0x2000, camp=2))
        return (f,) + f.cell(units)

    def test_flags_are_live_only_and_keep_all_other_bits(self):
        for friend, enemy, expected in [(False, False, 0x200),
                                         (True, False, 0x280),
                                         (False, True, 0x280)]:
            with self.subTest(friend=friend, enemy=enemy):
                f, cell, _, _ = self.fixture(friend, enemy)
                f.run("cell_refresh_flags", {UC_ARM64_REG_X0: cell})
                self.assertEqual(f.u32(cell), expected)
        f, cell, _, _ = self.fixture(True)
        f.uc.mem_write(RAM + 0x1000 + 0x43e, b"\x01")
        f.run("cell_refresh_flags", {UC_ARM64_REG_X0: cell})
        self.assertEqual(f.u32(cell), 0x280)  # wall units are still live

    def test_native_remove_does_not_leave_corpse_only_cell_occupied(self):
        f, cell, _, _ = self.fixture(True)
        f.run("remove_unit_hook", {UC_ARM64_REG_X0: RAM + 0x8000,
                                  UC_ARM64_REG_X1: RAM + 0x1000})
        self.assertEqual(f.u32(cell), 0x200)
        self.assertEqual(f.events[0], ("grid", 3, 4))

    def test_settlement_runs_once_even_if_death_timer_already_exceeds_two(self):
        f, cell, _, _ = self.fixture()
        f.floating(RAM + 0x36c, 2.01)
        f.run("corpse_update", {UC_ARM64_REG_X0: RAM}, floats=[0.1])
        for _ in range(4):
            f.run("corpse_update", {UC_ARM64_REG_X0: RAM}, floats=[0.1])
        self.assertEqual(f.events.count(("settle", RAM)), 1)
        self.assertEqual(f.u32(cell), 0x200)
        self.assertEqual(f.floating(RAM + 0x444), -1)

    def test_burn_timer_removes_settled_corpse_only_when_finished(self):
        f, cell, _, _ = self.fixture()
        f.run("corpse_dead_tail", {UC_ARM64_REG_X0: RAM})
        if BUNDLE:
            f.run("features_ignite", {UC_ARM64_REG_W0: 3, UC_ARM64_REG_W1: 4})
        else:
            f.floating(RAM + 0x444, 3.0)
        for _ in range(6 if BUNDLE else 2):
            f.run("features_tick" if BUNDLE else "corpse_update", {UC_ARM64_REG_X0: RAM}, floats=[1.0])
            self.assertEqual(f.u32(RAM + 0x2dc), 0x2000)
        f.run("features_tick" if BUNDLE else "corpse_update", {UC_ARM64_REG_X0: RAM}, floats=[1.0])
        self.assertEqual(f.u32(RAM + 0x2dc), 0x4000)
        self.assertEqual(f.u32(cell), 0x200)

    def test_projectile_prefers_live_enemy_behind_a_corpse_and_friend(self):
        f, cell, _, _ = self.fixture(True, True)
        fly = RAM + 0x3000
        f.u32(fly + 0x7c, 1)
        result = f.run("corpse_arrow_hook", {UC_ARM64_REG_X19: fly,
                                            UC_ARM64_REG_X23: cell})
        self.assertEqual(result[UC_ARM64_REG_SP], STACK + 0x1ff00)
        self.assertEqual(f.floating(RAM + 0x444), 0)
        f, cell, _, _ = self.fixture(True)
        f.u32(fly + 0x7c, 1)
        f.run("corpse_arrow_hook", {UC_ARM64_REG_X19: fly,
                                    UC_ARM64_REG_X23: cell}, [BASE + 0x7c560])
        self.assertEqual(f.floating(RAM + 0x444), 7 if BUNDLE else 3)
        self.assertEqual(f.uc.mem_read(fly + 0x28, 1), b"\x01")


class TargetFilterTests(unittest.TestCase):
    fixture = CorpseTests.fixture
    def test_enemy_and_role_queries_exclude_dead_states(self):
        for hp, state in [(0, 1), (100, 0x2000), (100, 0x4000), (100, 1)]:
            for symbol, target, result_register, camp in [
                    ("fe_alive_camp", 0x64a3c, UC_ARM64_REG_X1, 2),
                    ("findrole_alive_check", 0x64adc, UC_ARM64_REG_X2, 1),
                    ("pit_camp_check", 0x661f0, UC_ARM64_REG_X2, 2)]:
                with self.subTest(symbol=symbol, hp=hp, state=state):
                    f = Fixture()
                    f.unit(RAM, camp=camp, hp=hp, state=state)
                    result = f.run(symbol, {UC_ARM64_REG_X0: RAM,
                                           UC_ARM64_REG_X16: 0x88776655},
                                   [BASE + target])
                    self.assertEqual(result[result_register],
                                     camp if hp and state == 1 else 0)
                    self.assertEqual(result[UC_ARM64_REG_X16], 0x88776655)
                    self.assertEqual(result[UC_ARM64_REG_SP], STACK + 0x1ff00)

    def test_cell_enemy_query_sees_enemy_after_corpse_and_friend_for_both_camps(self):
        for own_camp in (1, 2):
            f, cell, sentinel, _ = self.fixture(True, True)
            f.u32(RAM + 0x1000 + 0x50, own_camp)
            f.u32(RAM + 0x2000 + 0x50, 3 - own_camp)
            result = f.run("cell_enemy_check", {UC_ARM64_REG_X5: cell,
                                                UC_ARM64_REG_X3: sentinel,
                                                UC_ARM64_REG_W6: own_camp,
                                                UC_ARM64_REG_X16: 77,
                                                UC_ARM64_REG_X17: 88},
                           [BASE + 0x793c8])
            self.assertEqual(result[UC_ARM64_REG_X2], 3 - own_camp)
            self.assertEqual(result[UC_ARM64_REG_X16], 77)
            self.assertEqual(result[UC_ARM64_REG_X17], 88)
        f, cell, sentinel, _ = self.fixture()
        result = f.run("cell_enemy_check", {UC_ARM64_REG_X5: cell,
                                            UC_ARM64_REG_X3: sentinel,
                                            UC_ARM64_REG_W6: 1}, [BASE + 0x793c8])
        self.assertEqual(result[UC_ARM64_REG_X2], 1)

    def test_smallmap_skips_dead_first_node_and_hides_corpse_only_cells(self):
        for symbol, live, empty in [("smap_node_hook1", 0x689c8, 0x689fc),
                                    ("smap_node_hook2", 0x68c4c, 0x68c80)]:
            for has_live in (False, True):
                f, cell, _, nodes = self.fixture(has_live)
                result = f.run(symbol, {UC_ARM64_REG_X19: cell,
                                       UC_ARM64_REG_X1: nodes[0]},
                               [BASE + live, BASE + empty])
                self.assertEqual(f.stopped, BASE + (live if has_live else empty))
                if has_live:
                    self.assertEqual(result[UC_ARM64_REG_X0], RAM + 0x1000)

    def test_gumr_scans_whole_cell_and_preserves_live_scratch_registers(self):
        for symbol, live, empty in [("gumr_node_hook_a", 0x7799c, 0x77a88),
                                    ("gumr_node_hook_b", 0x77d48, 0x77878)]:
            for has_enemy in (False, True):
                f, cell, _, nodes = self.fixture(True, has_enemy)
                ai, rows, fp = RAM + 0xc000, RAM + 0xd000, STACK + 0x10000
                f.u64(ai + 0x3f8, rows)
                f.u64(rows, cell)
                f.u32(fp + 0xec, 1)
                registers = {UC_ARM64_REG_X5: ai, UC_ARM64_REG_X1: nodes[0],
                             UC_ARM64_REG_X2: 123456789, UC_ARM64_REG_X9: 0,
                             UC_ARM64_REG_X23: 0, UC_ARM64_REG_X27: cell,
                             UC_ARM64_REG_X29: fp, UC_ARM64_REG_X16: 77,
                             UC_ARM64_REG_X17: 88}
                if symbol.endswith("_b"):
                    registers[UC_ARM64_REG_X9] = nodes[0]
                result = f.run(symbol, registers, [BASE + live, BASE + empty])
                self.assertEqual(f.stopped, BASE + (live if has_enemy else empty))
                self.assertEqual(result[UC_ARM64_REG_X2], 123456789)
                self.assertEqual(result[UC_ARM64_REG_X16], 77)
                self.assertEqual(result[UC_ARM64_REG_X17], 88)
                self.assertEqual(result[UC_ARM64_REG_SP], STACK + 0x1ff00)
                if has_enemy:
                    self.assertEqual(result[UC_ARM64_REG_X0], RAM + 0x2000)

    def test_player_order_prefers_live_enemy_and_uses_original_empty_path(self):
        for has_live in (False, True):
            f, _, sentinel, nodes = self.fixture(has_live, has_live)
            result = f.run("pnl_camp_check", {UC_ARM64_REG_X5: nodes[0],
                                             UC_ARM64_REG_X7: sentinel,
                                             UC_ARM64_REG_X1: 1,
                                             UC_ARM64_REG_W2: 1,
                                             UC_ARM64_REG_W4: 1},
                           [BASE + 0x75298, BASE + 0x75668])
            self.assertEqual(f.stopped, BASE + (0x75298 if has_live else 0x75668))
            self.assertEqual(result[UC_ARM64_REG_X1], 1)
            self.assertEqual(result[UC_ARM64_REG_X2], 1)
            if has_live:
                self.assertEqual(result[UC_ARM64_REG_X28], RAM + 0x2000)
                self.assertEqual(result[UC_ARM64_REG_W27], 2)

    def test_stand_grid_counts_and_camp_flags_exclude_corpses(self):
        f, _, sentinel, nodes = self.fixture(True, True)
        count = 0
        for node in nodes:
            f.run("vsg_count_hook", {UC_ARM64_REG_X3: node,
                                     UC_ARM64_REG_X4: count,
                                     UC_ARM64_REG_X0: sentinel}, [BASE + 0x773e8])
            count = f.uc.reg_read(UC_ARM64_REG_X4)
        self.assertEqual(count, 2)
        f.run("vsg_camp_check", {UC_ARM64_REG_X5: RAM,
                                 UC_ARM64_REG_W24: 1}, [BASE + 0x77408])
        self.assertEqual(f.uc.reg_read(UC_ARM64_REG_W5), 1)


if __name__ == "__main__":
    suite = unittest.defaultTestLoader.loadTestsFromModule(sys.modules[__name__])
    result = unittest.TextTestRunner(verbosity=2).run(suite)
    print("TEST_COUNT=%d" % result.testsRun)
    print("RESULT=" + ("success" if result.wasSuccessful() else "failed"))
    sys.exit(0 if result.wasSuccessful() else 1)
