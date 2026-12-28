"""Execute the combined C engine/gateways, with USB-only gameplay verification."""

import io
import json
import re
import struct
import unittest

from test_native_locking import AutoFixture, native, BASE, RAM, STACK
from unicorn.arm64_const import *

DESCRIPTOR = json.loads((native.OBJECTS / "feature.json").read_text(encoding="utf-8"))
native.SYMBOLS.update({name: BASE + va for name, va in DESCRIPTOR["symbols"].items()})
native.SYMBOLS.update(on_add_state=BASE + 0x72e98,
                      touch_fire=BASE + 0x18403c, burn_probe=BASE + 0x184034,
                      fire_hit_probe=BASE + 0x184048)


class BundleFixture(AutoFixture):
    SCENE = RAM + 0x2c400
    STATE_MANAGER = RAM + 0x2b000
    GAME_STATE = RAM + 0x2d000
    GAME = RAM + 0x2e000
    WIDTH = HEIGHT = 8

    def __init__(self):
        self.callback = False
        self.files, self.handles, self.texts, self.draws = {}, {}, {}, []
        self.native_moves, self.transfers, self.placed = [], [], []
        self.effects, self.ids = [], {}
        self.rectangles, self.skin_names, self.skin_draws, self.animation_steps = [], [], [], []
        self.original_bytes = b"NATIVE SAVE " * 8
        super().__init__()
        self.state = native.SYMBOLS["feature_state"]
        self.panel = native.SYMBOLS["feature_panel"]
        self.GUI = RAM + 0x2f600
        self.floating(self.GUI + 0x3c, 960)
        self.floating(self.GUI + 0x40, 640)
        self.u64(BASE + 0x149d90, RAM + 0x2f900)
        self.u64(BASE + 0x149770, self.SCENE)
        self.u64(self.SCENE + 0x28, self.ROWS)
        self.u32(self.SCENE + 0x30, self.WIDTH)
        self.u32(self.SCENE + 0x34, self.HEIGHT)
        self.u32(self.AI + 0x400, self.WIDTH)
        self.u32(self.AI + 0x404, self.HEIGHT)
        self.u64(BASE + 0x149ea8, self.GAME)
        self.u64(BASE + 0x149990, RAM + 0x2f000)
        self.u64(self.STATE_MANAGER + 0x38, self.GAME_STATE)
        self.u64(self.GAME_STATE, BASE + 0x144410)
        self.u64(BASE + 0x149888, RAM + 0x2f800)
        self.uc.mem_write(RAM + 0x2f800, b"\x01")
        for y in range(self.HEIGHT):
            self.u64(self.ROWS + y * 8, self.GRID + y * self.WIDTH * 40)
            for x in range(self.WIDTH):
                cell = self.GRID + (y * self.WIDTH + x) * 40
                self.cells[x, y] = cell
                self.u64(cell + 0x10, cell + 0x10)
                self.u64(cell + 0x18, cell + 0x10)

    def cstring(self, pointer):
        data = bytearray()
        while pointer and len(data) < 2048:
            value = bytes(self.uc.mem_read(pointer, 1))[0]
            if not value:
                break
            data.append(value)
            pointer += 1
        return data.decode("utf-8")

    def wstring(self, pointer):
        data = bytearray()
        for _ in range(512):
            value = bytes(self.uc.mem_read(pointer, 2))
            if value == b"\0\0": break
            data.extend(value); pointer += 2
        return data.decode("utf-16-le")

    def string(self, value, address=RAM + 0x2fa00):
        self.uc.mem_write(address, value.encode() + b"\0")
        return address

    def rebuild(self):
        grouped = {}
        for unit in self.units:
            x, y = self.u32(unit + 0x10), self.u32(unit + 0x14)
            if (x, y) in self.cells and self.u32(unit + 0x2dc) != 0x4000:
                grouped.setdefault((x, y), []).append(unit)
        index = 0
        for position, cell in self.cells.items():
            members = grouped.get(position, [])
            nodes = [RAM + 0x90000 + (index + i) * 32 for i in range(len(members))]
            index += len(members)
            end = cell + 0x10
            self.u64(end, nodes[0] if nodes else end)
            self.u64(end + 8, nodes[-1] if nodes else end)
            for i, (node, unit) in enumerate(zip(nodes, members)):
                self.u64(node, nodes[i + 1] if i + 1 < len(nodes) else end)
                self.u64(node + 8, nodes[i - 1] if i else end)
                self.u64(node + 16, unit)
            flags = self.u32(cell) & ~0x80
            if any(self.u32(u + 0x30) and self.u32(u + 0x2dc) not in (0x2000, 0x4000) for u in members):
                flags |= 0x80
            self.u32(cell, flags)

    def add_unit(self, index, camp, x, y, kind=4, hp=1000, state=1, wall=0, attack_range=6):
        unit = super().add_unit(index, camp, x, y, kind, hp, state, wall, attack_range)
        self.ids[unit] = 100 + index
        self.u32(unit + 0x2e0, 4)
        self.floating(unit + 0x2f8, 1.0)
        if not self.callback:
            self.register(unit)
        self.rebuild()
        return unit

    def call(self, name, *arguments, dt=None, stops=None):
        regs = {UC_ARM64_REG_X0 + i: value for i, value in enumerate(arguments)}
        return self.run(name, regs, stops=stops, floats=[] if dt is None else [dt])[UC_ARM64_REG_X0]

    def pool(self, x, y):
        return self.u64(self.state + 16) + (y * self.WIDTH + x) * 32

    def ignite(self, x, y):
        return self.call("features_ignite", x, y)

    def frame(self, dt=1.0, damage=False):
        self.call("features_tick", self.MANAGER, dt=dt)
        if damage:
            for unit in list(self.units):
                if self.u32(unit + 0x30) and self.u32(unit + 0x2dc) not in (0x2000, 0x4000):
                    self.call("on_add_state", unit, dt=dt)

    def formatted(self, fmt):
        integers = [self.uc.reg_read(UC_ARM64_REG_X3 + i) for i in range(5)]
        integer_index = float_index = 0
        def replace(match):
            nonlocal integer_index, float_index
            code = match.group(0)
            if code == "%.1f":
                bits = self.uc.reg_read(UC_ARM64_REG_D0 + float_index)
                float_index += 1
                return "%.1f" % struct.unpack("<d", struct.pack("<Q", bits))[0]
            value = integers[integer_index]
            integer_index += 1
            if code == "%s":
                return self.cstring(value)
            if code == "%d" and value & 0x80000000:
                value = (value & 0xffffffff) - 0x100000000
            return str(value)
        return re.sub(r"%llu|%u|%d|%s|%\.1f", replace, fmt)

    def hook(self, uc, address, size, data):
        if address in self.stops:
            return super().hook(uc, address, size, data)
        offset = address - BASE
        x = lambda i: uc.reg_read(UC_ARM64_REG_X0 + i)
        if address == native.SYMBOLS["original_move"]:
            self.animation_steps.append(x(0))
            super().hook(uc, address, size, data)
        elif address == native.SYMBOLS["original_change_grid"]:
            unit, gx, gy = x(1), x(2), x(3)
            self.transfers.append((unit, gx, gy))
            self.u32(unit + 0x10, gx); self.u32(unit + 0x14, gy)
            self.floating(unit + 0x54, gx * 20 + 10)
            self.floating(unit + 0x58, gy * 20 + 10)
            self.rebuild()
            self.set_pc_return(0)
        elif address == native.SYMBOLS["original_place"]:
            unit, gx, gy = x(1), x(2), x(3)
            self.placed.append((unit, gx, gy))
            self.u32(unit + 0x10, gx); self.u32(unit + 0x14, gy)
            self.floating(unit + 0x54, gx * 20 + 10)
            self.floating(unit + 0x58, gy * 20 + 10)
            self.rebuild()
            self.set_pc_return(0)
        elif address == native.SYMBOLS["original_save"]:
            self.files[self.cstring(x(1))] = self.original_bytes
            self.set_pc_return(0)
        elif address == native.SYMBOLS["original_load"]:
            self.set_pc_return(1)
        elif offset == 0x3ec70:
            uc.reg_write(UC_ARM64_REG_PC, native.SYMBOLS["features_change_grid"])
        elif offset == 0x3c490:
            uc.reg_write(UC_ARM64_REG_PC, BASE + 0x729a8)
        elif offset == 0x3e7d0:
            uc.reg_write(UC_ARM64_REG_PC, BASE + 0x715a4)
        elif offset == 0x70810:
            self.set_pc_return(self.ids.get(x(0), 0))
        elif offset == 0x6477c:
            identifier = x(1)
            self.callback = True
            unit = self.add_unit(len(self.units), 1, 0, 0)
            self.callback = False
            self.ids[unit] = identifier
            self.set_pc_return(unit)
        elif offset == 0x71bb4:
            uc.mem_write(x(0) + 0x43e, bytes([x(1) & 1]))
            self.set_pc_return(0)
        elif offset == 0x75f08:
            self.roads.append((x(1), x(2), x(3)))
            self.u32(x(1) + 0x68, 3)
            self.set_pc_return(3)
        elif offset == 0x3d440:
            unit, state = x(0), x(1)
            self.u32(unit + 0x2dc, state)
            if state == 0x2000:
                self.floating(unit + 0x444, 0)
                uc.mem_write(unit + 0x443, b"\0")
            self.events.append(("state", unit, state))
            # Native removal changes the list; keep linked node addresses stable here.
            self.set_pc_return(0)
        elif offset == 0x3e300:
            pointer = RAM + 0x50000 + len(self.effects) * 0x100
            self.effects.append((pointer, self.cstring(x(1))))
            self.set_pc_return(pointer)
        elif offset == 0x3d610:
            self.set_pc_return(self.STATE_MANAGER)
        elif offset == 0x3c080:
            self.set_pc_return(RAM + 0x2f400)
        elif offset == 0x40370:
            coords = [struct.unpack("<f", struct.pack("<I", uc.reg_read(UC_ARM64_REG_S0 + i)))[0]
                      for i in range(4)]
            self.rectangles.append((x(1), *coords))
            self.set_pc_return(0)
        elif offset in (0x3f200, 0x3db00, 0x3cd20, 0x3c980, 0x3c9f0):
            self.set_pc_return(0)
        elif offset == 0x3f290:
            self.set_pc_return(1)
        elif offset == 0x3df10:
            self.set_pc_return(self.GUI)
        elif offset == 0x3bfc0:
            self.skin_names.append(self.cstring(x(1)))
            self.set_pc_return(RAM + 0x55000)
        elif offset == 0x8b6c8:
            self.skin_draws.append(x(0)); self.set_pc_return(0)
        elif offset == 0x945bc:
            self.texts[x(0)] = self.wstring(x(1)); self.set_pc_return(0)
        elif offset == 0x3e250:
            uc.mem_write(x(0) + 0x48, b"\x01")
            self.events.append(("pitch_burn", x(0))); self.set_pc_return(0)
        elif offset in (0x3cca0, 0x3e830, 0x3c900):
            self.set_pc_return(0)
        elif offset == 0x3b5f0:
            self.texts[x(0)] = self.cstring(x(1)); self.set_pc_return(0)
        elif offset == 0x3e280:
            self.draws.append(self.texts.get(x(0), "")); self.set_pc_return(0)
        elif offset == 0x3d4e0:
            value = self.formatted(self.cstring(x(2))).encode()
            uc.mem_write(x(0), value[:x(1) - 1] + b"\0")
            self.set_pc_return(len(value))
        elif offset == 0x3d510:
            self.set_pc_return(x(0))
        elif offset == 0x3afd0:
            name, mode = self.cstring(x(0)), self.cstring(x(1))
            if "r" in mode and name not in self.files:
                self.set_pc_return(0); return
            handle = RAM + 0x70000 + len(self.handles) * 32
            self.handles[handle] = (name, mode, io.BytesIO(self.files.get(name, b"") if "r" in mode else b""))
            self.set_pc_return(handle)
        elif offset in (0x3c210, 0x3e070):
            pointer, item_size, count, handle = [x(i) for i in range(4)]
            stream = self.handles[handle][2]
            if offset == 0x3c210:
                value = stream.read(item_size * count)
                if value: uc.mem_write(pointer, value)
                self.set_pc_return(len(value) // item_size if item_size else 0)
            else:
                stream.write(bytes(uc.mem_read(pointer, item_size * count)))
                self.set_pc_return(count)
        elif offset == 0x3cda0:
            name, mode, stream = self.handles[x(0)]
            if "w" in mode: self.files[name] = stream.getvalue()
            self.set_pc_return(0)
        elif offset == 0x3ecb0:
            self.handles[x(0)][2].seek(x(1), x(2)); self.set_pc_return(0)
        elif offset == 0x3d7a0:
            self.set_pc_return(self.handles[x(0)][2].tell())
        else:
            super().hook(uc, address, size, data)


class FireTests(unittest.TestCase):
    def test_same_tile_fuel_is_seven_seconds_per_distinct_corpse(self):
        for count in (1, 2, 3):
            f = BundleFixture()
            for i in range(count): f.add_unit(i, 2, 3, 3, hp=0, state=0x2000)
            self.assertEqual(f.ignite(3, 3), 1)
            self.assertEqual(f.floating(f.pool(3, 3)), count * 7)
            self.assertEqual(len(f.effects), 1)

    def test_repeated_ignition_and_chain_revisits_never_duplicate_fuel(self):
        f = BundleFixture(); f.add_unit(0, 2, 3, 3, hp=0, state=0x2000)
        f.ignite(3, 3); f.frame(0.25)
        for _ in range(8): f.ignite(3, 3)
        self.assertAlmostEqual(f.floating(f.pool(3, 3)), 6.75)

    def test_new_death_adds_fuel_once_to_an_existing_fire(self):
        f = BundleFixture(); f.add_unit(0, 2, 3, 3, hp=0, state=0x2000)
        f.ignite(3, 3); f.frame(1)
        f.add_unit(1, 1, 3, 3, hp=0, state=0x2000); f.frame(0)
        self.assertEqual(f.floating(f.pool(3, 3)), 13)
        f.frame(0); self.assertEqual(f.floating(f.pool(3, 3)), 13)

    def test_diagonal_and_cardinal_chains_spread_but_disconnected_tiles_do_not(self):
        f = BundleFixture()
        for i, (x, y) in enumerate(((1, 1), (2, 2), (3, 2), (7, 7))):
            f.add_unit(i, 2, x, y, hp=0, state=0x2000)
        f.ignite(1, 1); f.frame(0.1)
        self.assertEqual(f.u32(f.pool(2, 2) + 12), 0)
        f.frame(0.15); f.frame(0.2)
        self.assertEqual(f.u32(f.pool(2, 2) + 12), 1)
        self.assertEqual(f.u32(f.pool(3, 2) + 12), 1)
        self.assertEqual(f.u32(f.pool(7, 7) + 12), 0)

    def test_fixed_native_damage_hits_both_camps_and_not_neighboring_units(self):
        for corpses in (1, 3):
            f = BundleFixture()
            for i in range(corpses): f.add_unit(i, 2, 3, 3, hp=0, state=0x2000)
            ally = f.add_unit(corpses, 1, 3, 3)
            enemy = f.add_unit(corpses + 1, 2, 3, 3)
            outside = f.add_unit(corpses + 2, 2, 4, 3)
            f.ignite(3, 3); f.frame(1, damage=True)
            self.assertEqual((f.u32(ally + 0x30), f.u32(enemy + 0x30)), (850, 850))
            self.assertEqual(f.u32(outside + 0x30), 1000)
            self.assertEqual(f.u64(f.state + 88), 300)

    def test_other_additive_states_do_not_grant_fire_immunity_or_double_damage(self):
        f = BundleFixture(); f.add_unit(0, 2, 3, 3, hp=0, state=0x2000)
        unit = f.add_unit(1, 1, 3, 3); f.u32(unit + 0x2e0, 1)
        f.ignite(3, 3); f.frame(1)
        self.assertEqual(f.u32(unit + 0x30), 850)
        self.assertEqual(f.u32(unit + 0x2e0), 1)

    def test_death_on_last_fire_tick_supplies_new_fuel_without_recounting_old_corpse(self):
        f = BundleFixture(); f.add_unit(0, 2, 3, 3, hp=0, state=0x2000)
        unit = f.add_unit(1, 1, 3, 3, hp=1050)
        f.ignite(3, 3)
        for _ in range(7): f.frame(1)
        self.assertEqual(f.u32(unit + 0x2dc), 0x2000)
        self.assertEqual(f.floating(f.pool(3, 3)), 7)
        f.frame(0); self.assertEqual(f.floating(f.pool(3, 3)), 7)

    def test_exhaustion_removes_all_fueled_corpses_and_stops_damage(self):
        f = BundleFixture(); dead = f.add_unit(0, 2, 3, 3, hp=0, state=0x2000)
        live = f.add_unit(1, 1, 3, 3, hp=5000)
        f.ignite(3, 3)
        for _ in range(6): f.frame(1)
        self.assertEqual(f.u32(dead + 0x2dc), 0x2000)
        f.frame(1, damage=True)
        self.assertEqual(f.u32(dead + 0x2dc), 0x4000)
        self.assertEqual(f.u32(live + 0x30), 3950)
        f.frame(1, damage=True)
        self.assertEqual(f.u32(live + 0x30), 3950)

    def test_normal_arrow_prefers_live_enemy_but_fire_arrow_ignites_shared_tile(self):
        f = BundleFixture(); f.add_unit(0, 2, 3, 3, hp=0, state=0x2000)
        f.add_unit(1, 2, 3, 3); fly = RAM + 0x2fc00
        f.u32(fly + 0x7c, 1)
        self.assertEqual(f.call("features_arrow", fly, f.cells[3, 3]), 0)
        f.uc.mem_write(fly + 0x81, b"\x01")
        self.assertEqual(f.call("features_arrow", fly, f.cells[3, 3]), 1)
        self.assertEqual(f.uc.mem_read(fly + 0x28, 1), b"\x01")

    def test_scene_reset_discards_pool_and_stats_without_touching_xp_table(self):
        f = BundleFixture(); unit = f.add_unit(0, 1, 3, 3)
        meta = f.metadata(unit); f.u32(meta + 16, 45)
        f.u64(f.state + 48, 500); f.call("features_reset")
        self.assertEqual(f.u64(f.state + 16), 0)
        self.assertEqual(f.u64(f.state + 48), 0)
        self.assertEqual(f.u32(meta + 16), 45)

    def test_allocation_failure_does_not_mutate_corpse_or_native_metadata(self):
        f = BundleFixture(); dead = f.add_unit(0, 2, 3, 3, hp=0, state=0x2000)
        f.fail_allocate = True
        self.assertEqual(f.ignite(3, 3), 0)
        self.assertEqual(f.floating(dead + 0x444), 0)


class OccupancyTests(unittest.TestCase):
    def test_placement_rejects_live_occupant_and_allows_corpses(self):
        for hp, state, expected in ((1000, 1, 0), (0, 0x2000, 1)):
            f = BundleFixture(); unit = f.add_unit(0, 1, 3, 3, hp=hp, state=state)
            definition = f.u64(unit + 0x420)
            self.assertEqual(f.call("features_check", f.SCENE, definition, 3, 3), expected)

    def test_stale_live_flag_on_corpse_tile_is_refreshed_before_native_placement(self):
        f = BundleFixture(); corpse = f.add_unit(0, 2, 3, 3, hp=0, state=0x2000)
        f.u32(f.cells[3, 3], 0x80)
        self.assertEqual(f.call("features_check", f.SCENE, f.u64(corpse + 0x420), 3, 3), 1)
        self.assertFalse(f.u32(f.cells[3, 3]) & 0x80)

    def test_placement_keeps_original_bounds_and_terrain_rejections(self):
        f = BundleFixture(); unit = f.add_unit(0, 1, 3, 3)
        definition = f.u64(unit + 0x420)
        self.assertEqual(f.call("features_check", f.SCENE, definition, -1 & 0xffffffff, 3), 0)
        f.u32(f.cells[4, 4], 1)
        self.assertEqual(f.call("features_check", f.SCENE, definition, 4, 4), 0)

    def test_overlapping_spawn_is_relocated_without_losing_other_unit(self):
        f = BundleFixture(); first = f.add_unit(0, 1, 3, 3); second = f.add_unit(1, 2, 0, 0)
        f.call("features_place", f.SCENE, second, 3, 3)
        self.assertEqual((f.u32(first + 0x10), f.u32(first + 0x14)), (3, 3))
        self.assertNotEqual((f.u32(second + 0x10), f.u32(second + 0x14)), (3, 3))
        self.assertEqual(f.u32(second + 0x30), 1000)

    def test_native_movement_waits_before_entering_live_occupied_tile(self):
        f = BundleFixture(); mover = f.add_unit(0, 1, 2, 3); f.add_unit(1, 2, 3, 3)
        f.floating(mover + 0x30c, 40)
        f.call("features_move", mover, dt=0.5)
        self.assertEqual(f.floating(mover + 0x54), 50)
        self.assertEqual(f.transfers, [])

    def test_native_movement_enters_corpse_tile_and_keeps_live_flags(self):
        f = BundleFixture(); mover = f.add_unit(0, 1, 2, 3)
        f.add_unit(1, 2, 3, 3, hp=0, state=0x2000)
        f.floating(mover + 0x30c, 40)
        f.call("features_move", mover, dt=0.5)
        self.assertEqual(f.u32(mover + 0x10), 3)
        self.assertTrue(f.u32(f.cells[3, 3]) & 0x80)
        self.assertFalse(f.u32(f.cells[2, 3]) & 0x80)

    def test_reservation_blocks_second_transfer_in_same_frame(self):
        f = BundleFixture(); first = f.add_unit(0, 1, 2, 3); second = f.add_unit(1, 1, 4, 3)
        f.frame(0)
        f.call("features_change_grid", f.SCENE, first, 3, 3)
        f.call("features_change_grid", f.SCENE, second, 3, 3)
        self.assertEqual((f.u32(first + 0x10), f.u32(second + 0x10)), (3, 4))

    def test_waiting_does_not_clear_target_or_automatic_intention(self):
        f = BundleFixture(); mover = f.add_unit(0, 1, 2, 3); target = f.add_unit(1, 2, 3, 3)
        f.u64(mover + 0x2d0, target); f.uc.mem_write(mover + 0x443, b"\x02")
        f.floating(mover + 0x30c, 40); f.call("features_move", mover, dt=0.5)
        self.assertEqual(f.u64(mover + 0x2d0), target)
        self.assertEqual(f.uc.mem_read(mover + 0x443, 1), b"\x02")

    def test_removed_unit_releases_tile_on_next_frame(self):
        f = BundleFixture(); mover = f.add_unit(0, 1, 2, 3); other = f.add_unit(1, 2, 3, 3)
        f.floating(mover + 0x30c, 40); f.call("features_move", mover, dt=0.5)
        f.u32(other + 0x30, 0); f.u32(other + 0x2dc, 0x2000)
        f.rebuild(); f.frame(0); f.call("features_move", mover, dt=0.5)
        self.assertEqual(f.u32(mover + 0x10), 3)


class ProgressionTests(unittest.TestCase):
    def test_actual_melee_hook_records_damage_and_xp_without_burn_overlap(self):
        f = BundleFixture(); attacker = f.add_unit(0, 1, 2, 3); target = f.add_unit(1, 2, 3, 3)
        f.floating(attacker + 0x444, 12.5)
        f.run("melee_exp_hook", {UC_ARM64_REG_X0: target, UC_ARM64_REG_W1: 25, UC_ARM64_REG_X19: attacker})
        meta = f.metadata(attacker)
        self.assertEqual((f.u32(meta + 16), f.u32(meta + 20)), (25, 25))
        self.assertEqual(f.floating(attacker + 0x444), 12.5)

    def test_enemy_melee_statistics_do_not_change_enemy_level(self):
        f = BundleFixture(); attacker = f.add_unit(0, 2, 2, 3); target = f.add_unit(1, 1, 3, 3)
        f.run("melee_exp_hook", {UC_ARM64_REG_X0: target, UC_ARM64_REG_W1: 25, UC_ARM64_REG_X19: attacker})
        meta = f.metadata(attacker)
        self.assertEqual((f.u32(meta + 16), f.u32(meta + 20)), (0, 25))
        self.assertEqual(f.u32(attacker + 0x430), 1)

    def test_kill_statistics_and_death_settlement_are_counted_once(self):
        f = BundleFixture(); attacker = f.add_unit(0, 1, 2, 3); target = f.add_unit(1, 2, 3, 3, hp=25)
        f.run("melee_exp_hook", {UC_ARM64_REG_X0: target, UC_ARM64_REG_W1: 25, UC_ARM64_REG_X19: attacker})
        for _ in range(3): f.call("features_corpse_update", target, dt=1)
        self.assertEqual(f.u32(f.metadata(attacker) + 24), 1)
        self.assertEqual(f.u32(f.state + 64), 1)
        self.assertEqual(f.u32(f.state + 84), 1)
        self.assertEqual(f.events.count(("settle", target)), 1)

    def test_selected_information_draws_current_hp_xp_and_stats(self):
        f = BundleFixture(); unit = f.add_unit(0, 1, 3, 3)
        meta = f.metadata(unit); f.u32(meta + 16, 45); f.u32(meta + 20, 123)
        f.u64(f.GAME_STATE + 0x48, unit); f.frame(0); f.call("features_draw")
        self.assertTrue(any("\u7ecf\u9a8c\uff1a45/100" in text for text in f.draws), f.draws)
        self.assertTrue(any("\u751f\u547d\uff1a1000/1000" in text for text in f.draws), f.draws)
        self.assertTrue(any("\u4e2a\u4eba\u4f24\u5bb3\uff1a123" in text for text in f.draws), f.draws)

    def test_stale_selected_pointer_is_not_dereferenced(self):
        f = BundleFixture(); f.frame(0); f.u64(f.GAME_STATE + 0x48, 0xdeadbeef)
        f.call("features_draw")
        self.assertEqual(len(f.draws), 7)

    def test_archer_corpse_order_uses_fire_intent_without_corrupting_path_bytes(self):
        f = BundleFixture(); archer = f.add_unit(0, 1, 2, 3)
        f.add_unit(1, 2, 3, 3, hp=0, state=0x2000)
        self.assertEqual(f.call("features_order", archer, 3, 3), 1)
        f.u64(archer + 0x2d0, 0xdeadbeef11223344)
        self.assertEqual(f.call("features_manual", archer), 1)
        self.assertEqual(f.u64(archer + 0x2d0), 0)
        self.assertEqual(f.uc.mem_read(archer + 0x443, 1), b"\x05")
        self.assertEqual(f.uc.mem_read(archer + 0x43c, 1), b"\x01")

    def test_new_corpse_order_supersedes_old_movement_and_preserves_manual_pursuit(self):
        f = BundleFixture(); archer = f.add_unit(0, 1, 0, 0, attack_range=1)
        f.add_unit(1, 2, 7, 7, hp=0, state=0x2000)
        f.u32(archer + 0x64, 2); f.u32(archer + 0x68, 10); f.u32(archer + 0x6c, 8)
        self.assertEqual(f.call("features_order", archer, 7, 7), 1)
        self.assertEqual(f.u32(archer + 0x6c), 0)
        self.assertEqual(f.call("features_manual", archer), 2)
        self.assertEqual(f.roads, [(archer, 7, 7)])
        self.assertEqual(f.uc.mem_read(archer + 0x72, 2), b"\0\0")

    def test_crowded_collective_targeting_still_marks_every_friendly_unit(self):
        f = BundleFixture()
        friendlies = [f.add_unit(i, 1, i % 4, i // 4, kind=0 if i % 2 else 4) for i in range(16)]
        f.add_unit(16, 2, 7, 7)
        for unit in friendlies:
            f.tick(unit)
            self.assertEqual(f.uc.mem_read(unit + 0x443, 1), b"\x02")
        self.assertEqual(len(f.orders), 0)

    def test_fire_cursor_gateway_preserves_native_live_registers(self):
        f = BundleFixture(); f.add_unit(0, 2, 3, 3, hp=0, state=0x2000)
        marker = RAM + 0x3000
        result = f.run("touch_fire", {UC_ARM64_REG_X0: marker, UC_ARM64_REG_W1: 1,
            UC_ARM64_REG_W2: 0, UC_ARM64_REG_X23: f.cells[3, 3]}, stops=[BASE + 0x480f4, BASE + 0x47fa0])
        self.assertEqual(f.stopped, BASE + 0x480f4)
        self.assertEqual(result[UC_ARM64_REG_X0], marker)
        self.assertEqual(result[UC_ARM64_REG_X1], 1)
        self.assertEqual(result[UC_ARM64_REG_SP], STACK + 0x1ff00)


class PersistenceTests(unittest.TestCase):
    def saved(self):
        f = BundleFixture(); unit = f.add_unit(0, 1, 2, 3)
        dead = f.add_unit(1, 2, 3, 3, hp=0, state=0x2000)
        f.uc.mem_write(dead + 0x443, b"\x01")
        f.u32(unit + 0x430, 4); meta = f.metadata(unit)
        f.u32(meta + 16, 77); f.u32(meta + 20, 456); f.u32(meta + 24, 3)
        f.ignite(3, 3); f.frame(0.5)
        name = f.string("/virtual/save.map")
        f.call("features_save", f.SCENE, name)
        return f, unit, dead, name

    def test_sidecar_save_does_not_change_native_save_format(self):
        f, _, _, _ = self.saved()
        self.assertEqual(f.files["/virtual/save.map"], f.original_bytes)
        self.assertIn("/virtual/save.map.f123", f.files)
        self.assertEqual(struct.unpack_from("<I", f.files["/virtual/save.map.f123"])[0], 0x33323146)

    def test_level_xp_stats_corpse_and_remaining_fuel_restore(self):
        f, unit, dead, name = self.saved()
        f.call("features_reset"); meta = f.metadata(unit)
        for offset in (16, 20, 24): f.u32(meta + offset, 0)
        f.u32(unit + 0x430, 1); f.u32(dead + 0x30, 1000); f.u32(dead + 0x2dc, 1)
        f.floating(dead + 0x444, 0); f.rebuild()
        self.assertEqual(f.call("features_load", f.SCENE, name, 1), 1)
        self.assertEqual(f.u32(unit + 0x430), 4)
        self.assertEqual(tuple(f.u32(meta + n) for n in (16, 20, 24)), (77, 456, 3))
        self.assertEqual(f.u32(dead + 0x2dc), 0x2000)
        self.assertAlmostEqual(f.floating(f.pool(3, 3)), 6.5)
        f.frame(0); self.assertAlmostEqual(f.floating(f.pool(3, 3)), 6.5)

    def test_post_load_ai_initialize_preserves_restored_state_exactly_once(self):
        f, _, _, name = self.saved(); f.call("features_reset")
        f.call("features_load", f.SCENE, name, 1)
        f.run("ai_initialize", {UC_ARM64_REG_X0: f.AI}, stops=[BASE + 0x78d78])
        self.assertAlmostEqual(f.floating(f.pool(3, 3)), 6.5)
        f.run("ai_initialize", {UC_ARM64_REG_X0: f.AI}, stops=[BASE + 0x78d78])
        self.assertEqual(f.u64(f.state + 16), 0)

    def test_living_fire_damage_clock_is_preserved_across_save_load(self):
        f = BundleFixture(); unit = f.add_unit(0, 1, 3, 3)
        f.add_unit(1, 2, 3, 3, hp=0, state=0x2000)
        f.ignite(3, 3); f.frame(0.5)
        name = f.string("/virtual/clock.map"); f.call("features_save", f.SCENE, name)
        f.call("features_reset"); f.floating(unit + 0x444, 0)
        f.call("features_load", f.SCENE, name, 1); f.frame(0.5)
        self.assertEqual(f.u32(unit + 0x30), 850)

    def test_corrupt_truncated_or_wrong_native_save_sidecar_is_ignored(self):
        for mode in ("checksum", "truncated", "native"):
            f, unit, _, name = self.saved()
            if mode == "native": f.files["/virtual/save.map"] += b"changed"
            else:
                value = bytearray(f.files["/virtual/save.map.f123"])
                if mode == "checksum": value[-1] ^= 0xff
                else: value = value[:-3]
                f.files["/virtual/save.map.f123"] = bytes(value)
            f.call("features_reset"); f.u32(f.metadata(unit) + 16, 0)
            self.assertEqual(f.call("features_load", f.SCENE, name, 1), 1)
            self.assertEqual(f.u32(f.metadata(unit) + 16), 0)

    def test_legacy_save_load_separates_live_stack_and_ignores_corpse_occupancy(self):
        f = BundleFixture(); first = f.add_unit(0, 1, 3, 3); second = f.add_unit(1, 1, 3, 3)
        f.add_unit(2, 2, 3, 3, hp=0, state=0x2000)
        name = f.string("/virtual/legacy.map")
        self.assertEqual(f.call("features_load", f.SCENE, name, 1), 1)
        self.assertEqual((f.u32(first + 0x10), f.u32(first + 0x14)), (3, 3))
        self.assertNotEqual((f.u32(second + 0x10), f.u32(second + 0x14)), (3, 3))


if __name__ == "__main__":
    unittest.main(verbosity=2)
