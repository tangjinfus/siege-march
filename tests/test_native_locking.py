"""Exercise complete targeting hooks, not just individual corpse predicates."""

import sys
import unittest
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import test_native_stage1 as native
from unicorn.arm64_const import *

native.SYMBOLS.update(native.object_symbols("hook", native.patch.CAVE))
BASE, RAM, STACK = native.BASE, native.RAM, native.STACK
native.SYMBOLS.update(do_ai=BASE + 0x72bf8, ai_initialize=BASE + 0x78d74)


class AutoFixture(native.Fixture):
    AI = RAM + 0x20000
    MANAGER = RAM + 0x24000
    ROWS = RAM + 0x25000
    COMMANDS = RAM + 0x28000
    GRID = RAM + 0x30000
    UNIT_BASE = RAM + 0x100000
    DEFINITIONS = RAM + 0x200000
    BUILDINGS = RAM + 0x260000

    def __init__(self):
        super().__init__()
        self.units = []
        self.buildings = []
        self.orders = []
        self.roads = []
        self.road_origins = []
        self.road_failure = False
        self.u64(BASE + 0x1497a8, self.AI)
        self.u32(self.AI + 0x400, 96)
        self.u32(self.AI + 0x404, 60)
        self.u64(self.AI + 0x3f8, self.ROWS)
        self.u64(self.AI, self.COMMANDS)
        self.u64(self.AI + 8, self.COMMANDS)
        for y in range(60):
            self.u64(self.ROWS + y * 8, self.GRID + y * 96 * 40)
        self.u64(self.MANAGER, self.MANAGER)

    def add_unit(self, index, camp, x, y, kind=4, hp=100, state=1, wall=0,
                 attack_range=6):
        unit = self.unit(self.UNIT_BASE + index * 0x1000, camp, hp, state, wall=wall)
        for offset, value in [(0x10, x), (0x14, y), (0x64, 1),
                              (0x68, -1), (0x2d8, kind)]:
            self.u32(unit + offset, value)
        self.floating(unit + 0x54, x * 20 + 10)
        self.floating(unit + 0x58, y * 20 + 10)
        definition = self.DEFINITIONS + index * 0x100
        self.u64(unit + 0x420, definition)
        self.floating(definition + 0x30, attack_range)
        self.uc.mem_write(unit + 0x43d, b"\x01")
        self.units.append(unit)
        nodes = [RAM + 0x80000 + i * 32 for i in range(len(self.units))]
        self.u64(self.MANAGER, nodes[0])
        for i, address in enumerate(self.units):
            self.u64(nodes[i], nodes[i + 1] if i + 1 < len(nodes) else self.MANAGER)
            self.u64(nodes[i] + 16, address)
        if 0 <= x < 96 and 0 <= y < 60 and hp > 0 and state not in (0x2000, 0x4000):
            self.u32(self.GRID + (y * 96 + x) * 40, 0x80)
        return unit

    def add_building(self, x, y, width=2, height=2):
        building = self.BUILDINGS + len(self.buildings) * 0x500
        self.uc.mem_write(building, bytes(0x500))
        for offset, value in [(0xc, 3), (0x10, x), (0x14, y),
                              (0x18, width), (0x1c, height), (0x64, 2)]:
            self.u32(building + offset, value)
        for gy in range(y, y + height):
            for gx in range(x, x + width):
                cell = self.GRID + (gy * 96 + gx) * 40
                self.u32(cell, 0x40)
                self.u64(cell + 8, building)
        self.buildings.append(building)
        return building

    def hook(self, uc, address, size, data):
        offset = address - BASE
        if address in self.stops:
            return super().hook(uc, address, size, data)
        if offset == 0x3ea00:
            self.set_pc_return(self.MANAGER)
        elif offset == 0x3f770:
            # Original global search is player-only. Keep this control faithful.
            targets = [u for u in self.units if self.u32(u + 0x50) == 2
                       and self.u32(u + 0x30) > 0
                       and self.u32(u + 0x2dc) not in (0x2000, 0x4000)]
            self.set_pc_return(targets[0] if targets else 0)
        elif offset == 0x3b920:
            self.orders.append((uc.reg_read(UC_ARM64_REG_X1),
                                uc.reg_read(UC_ARM64_REG_W2),
                                uc.reg_read(UC_ARM64_REG_W3)))
            self.set_pc_return(0)
        elif offset == 0x3e060:
            self.events.append(("core", uc.reg_read(UC_ARM64_REG_X1)))
            self.set_pc_return(0)
        elif offset == 0x3c3d0:
            unit = uc.reg_read(UC_ARM64_REG_X1)
            x, y = uc.reg_read(UC_ARM64_REG_W2), uc.reg_read(UC_ARM64_REG_W3)
            origin = tuple(uc.mem_read(unit + 0x72, 2))
            self.road_origins.append(origin)
            assert origin == (self.u32(unit + 0x10), self.u32(unit + 0x14)), (
                "UnitFindRoad reads the origin bytes, not the grid coordinates", origin)
            assert origin[0] < 96 and origin[1] < 60, "Out-of-map native path origin"
            self.roads.append((unit, x, y))
            self.u32(unit + 0x68, -1 if self.road_failure else 3)
            self.uc.mem_write(unit + 0x74, bytes([x, y]))
            self.set_pc_return(0xffffffff if self.road_failure else 3)
        else:
            super().hook(uc, address, size, data)

    def tick(self, unit):
        result = self.run("auto_hook", {UC_ARM64_REG_X0: self.AI,
                                        UC_ARM64_REG_X1: unit})
        assert result[UC_ARM64_REG_SP] == STACK + 0x1ff00
        assert result[UC_ARM64_REG_X19] == 0xabc013
        return result


class AutoTargetTests(unittest.TestCase):
    def test_both_friendly_ranged_types_lock_in_range_without_player_orders(self):
        for kind in (4, 5):
            with self.subTest(kind=kind):
                f = AutoFixture()
                actor = f.add_unit(0, 1, 10, 10, kind)
                target = f.add_unit(1, 2, 15, 10)
                f.tick(actor)
                self.assertEqual(f.u32(actor + 0x64), 0x10)
                self.assertEqual(f.u64(actor + 0x2d0), target)
                self.assertEqual(f.uc.mem_read(actor + 0x70, 2), b"\x0f\x0a")
                self.assertEqual(f.orders, [])

    def test_enemy_melee_and_ranged_lock_friendly_units(self):
        for kind in (0, 4, 5):
            with self.subTest(kind=kind):
                f = AutoFixture()
                actor = f.add_unit(0, 2, 10, 10, kind)
                target = f.add_unit(1, 1, 11, 10)
                f.tick(actor)
                self.assertEqual(f.u32(actor + 0x64), 0x10)
                self.assertEqual(f.u64(actor + 0x2d0), target)
                self.assertEqual(f.orders, [])

    def test_ranged_chases_then_stops_at_its_own_range(self):
        f = AutoFixture()
        actor = f.add_unit(0, 1, 10, 10)
        target = f.add_unit(1, 2, 30, 10)
        f.tick(actor)
        self.assertEqual(f.orders, [])
        self.assertEqual(len(f.roads), 1)
        self.assertEqual(f.u32(actor + 0x64), 2)
        self.assertEqual(f.uc.mem_read(actor + 0x443, 1), b"\x02")
        f.u32(actor + 0x64, 2)
        f.u32(actor + 0x68, 3)
        f.u32(actor + 0x10, 25)
        f.tick(actor)
        self.assertEqual(f.u32(actor + 0x64), 0x10)
        self.assertEqual(f.u64(actor + 0x2d0), target)
        self.assertEqual(len(f.roads), 1)

    def test_moving_ranged_target_repaths_but_does_not_spam_unchanged_orders(self):
        f = AutoFixture()
        actor = f.add_unit(0, 1, 10, 10)
        target = f.add_unit(1, 2, 30, 10)
        f.tick(actor)
        f.u32(actor + 0x64, 2)
        f.u32(actor + 0x68, 3)
        f.tick(actor)
        self.assertEqual(len(f.roads), 1)
        f.u32(target + 0x10, 35)
        f.tick(actor)
        self.assertEqual(len(f.roads), 2)
        self.assertEqual(f.orders, [])

    def test_corpse_friend_and_off_map_units_do_not_hide_valid_enemy(self):
        f = AutoFixture()
        actor = f.add_unit(0, 1, 10, 10)
        f.add_unit(1, 2, 11, 10, hp=0, state=0x2000)
        f.add_unit(2, 1, 11, 11)
        f.add_unit(3, 2, -1, 10)
        target = f.add_unit(4, 2, 14, 11)
        f.tick(actor)
        self.assertEqual(f.u64(actor + 0x2d0), target)
        self.assertEqual(f.u32(actor + 0x64), 0x10)

    def test_locked_target_death_reacquires_without_dereferencing_stale_pointer(self):
        f = AutoFixture()
        actor = f.add_unit(0, 1, 10, 10)
        first = f.add_unit(1, 2, 12, 10)
        second = f.add_unit(2, 2, 15, 10)
        f.tick(actor)
        self.assertEqual(f.u64(actor + 0x2d0), first)
        f.u32(first + 0x30, 0)
        f.u32(first + 0x2dc, 0x2000)
        f.u64(actor + 0x2d0, 0x777777777777)
        f.tick(actor)
        self.assertEqual(f.u64(actor + 0x2d0), second)

    def test_existing_lock_preserves_attack_cooldown(self):
        f = AutoFixture()
        actor = f.add_unit(0, 1, 10, 10)
        f.add_unit(1, 2, 12, 10)
        f.tick(actor)
        f.uc.mem_write(actor + 0x35c, b"\x01")
        f.tick(actor)
        self.assertEqual(f.uc.mem_read(actor + 0x35c, 1), b"\x01")

    def test_enemy_pursuit_uses_free_goal_and_native_path_not_player_queue(self):
        f = AutoFixture()
        actor = f.add_unit(0, 2, 10, 10)
        f.add_unit(1, 1, 30, 10)
        f.tick(actor)
        self.assertEqual(f.orders, [])
        self.assertEqual(len(f.roads), 1)
        _, x, y = f.roads[0]
        self.assertNotEqual((x, y), (30, 10))
        self.assertEqual(f.u32(f.GRID + (y * 96 + x) * 40), 0)
        self.assertEqual(f.u32(actor + 0x64), 2)

    def test_failed_enemy_path_does_not_create_invalid_movement(self):
        f = AutoFixture()
        f.road_failure = True
        actor = f.add_unit(0, 2, 10, 10)
        f.add_unit(1, 1, 30, 10)
        f.tick(actor)
        self.assertEqual(f.u32(actor + 0x64), 1)
        self.assertEqual(f.orders, [])

    def test_enemy_path_initializes_native_origin_even_if_old_bytes_are_poisoned(self):
        f = AutoFixture()
        actor = f.add_unit(0, 2, 10, 10)
        f.add_unit(1, 1, 30, 10)
        f.uc.mem_write(actor + 0x72, b"\x20\x72")
        f.tick(actor)
        self.assertEqual(f.road_origins, [(10, 10)])

    def test_off_map_spawning_enemies_keep_original_entry_logic(self):
        for x, y in [(-2, 10), (10, -1), (96, 10), (10, 60)]:
            with self.subTest(x=x, y=y):
                f = AutoFixture()
                actor = f.add_unit(0, 2, x, y)
                f.add_unit(1, 1, 30, 10)
                f.tick(actor)
                self.assertEqual(f.roads, [])
                self.assertEqual(f.orders, [])
                self.assertEqual(f.events[-1], ("core", actor))

    def test_manual_order_and_manual_movement_win_over_auto_targeting(self):
        for queued in (False, True):
            with self.subTest(queued=queued):
                f = AutoFixture()
                actor = f.add_unit(0, 1, 10, 10)
                f.add_unit(1, 2, 12, 10)
                if queued:
                    f.uc.mem_write(actor + 0x443, b"\x02")
                    f.u32(f.COMMANDS, 20)
                    f.u32(f.COMMANDS + 4, 20)
                    f.u64(f.COMMANDS + 8, actor)
                    f.u64(f.AI + 8, f.COMMANDS + 16)
                else:
                    f.uc.mem_write(actor + 0x443, b"\x04")
                    f.u32(actor + 0x64, 2)
                    f.u32(actor + 0x68, 3)
                f.tick(actor)
                self.assertEqual(f.orders, [])

                self.assertEqual(f.u64(actor + 0x2d0), 0)
                self.assertEqual(f.events[-1], ("core", actor))

    def test_wall_units_and_unsupported_camps_keep_original_logic(self):
        for camp, wall in [(1, 1), (2, 1), (0, 0), (3, 0)]:
            with self.subTest(camp=camp, wall=wall):
                f = AutoFixture()
                actor = f.add_unit(0, camp, 10, 10, wall=wall)
                f.add_unit(1, 2 if camp != 2 else 1, 12, 10)
                f.tick(actor)
                self.assertEqual(f.u32(actor + 0x64), 1)
                self.assertEqual(f.orders, [])


class DoAIFixture(AutoFixture):
    def __init__(self):
        super().__init__()
        self.attacks = []
        self.moves = []
        self.u64(BASE + 0x149ea8, RAM + 0x2c000)
        self.u64(BASE + 0x149888, RAM + 0x2c100)
        self.uc.mem_write(RAM + 0x2c100, b"\x01")

    def hook(self, uc, address, size, data):
        offset = address - BASE
        if address in self.stops:
            return super().hook(uc, address, size, data)
        if offset == 0x3ef90:
            self.attacks.append(uc.reg_read(UC_ARM64_REG_X0))
            self.set_pc_return(0)
        elif offset == 0x3f7e0:
            self.moves.append(uc.reg_read(UC_ARM64_REG_X0))
            self.set_pc_return(0)
        elif offset in (0x3b130, 0x3d440):
            self.set_pc_return(0)
        else:
            super().hook(uc, address, size, data)

    def tick_do_ai(self, unit):
        result = self.run("do_ai", {UC_ARM64_REG_X0: unit})
        assert result[UC_ARM64_REG_SP] == STACK + 0x1ff00
        assert result[UC_ARM64_REG_X19] == 0xabc013
        return result


class CollectiveTargetTests(unittest.TestCase):
    def add_army(self, fixture, count, camp=1):
        return [fixture.add_unit(i, camp, 10, 10, kind=(0, 4, 5)[i % 3],
                                 attack_range=1 if i % 3 == 0 else 6)
                for i in range(count)]

    def test_all_128_friendly_units_lock_and_dispatch_attack_in_first_iteration(self):
        f = DoAIFixture()
        army = self.add_army(f, 128)
        target = f.add_unit(128, 2, 11, 10)
        for actor in army:
            f.tick_do_ai(actor)
        self.assertEqual([f.u64(actor + 0x2d0) for actor in army], [target] * len(army))
        self.assertEqual(f.attacks, army)
        self.assertEqual(f.orders, [])

    def test_all_64_friendly_units_begin_pursuit_without_shared_player_orders(self):
        f = DoAIFixture()
        army = self.add_army(f, 64)
        f.add_unit(64, 2, 50, 10)
        for actor in army:
            f.tick_do_ai(actor)
        self.assertEqual(f.orders, [])
        self.assertEqual([road[0] for road in f.roads], army)
        self.assertEqual([f.u32(actor + 0x64) for actor in army], [2] * len(army))
        self.assertEqual(f.moves, army)

    def test_cold_round_automatic_building_goal_never_blocks_new_enemy_acquisition(self):
        f = DoAIFixture()
        f.add_building(0, 0)
        army = self.add_army(f, 32)
        for actor in army:
            f.tick_do_ai(actor)
        target = f.add_unit(32, 2, 11, 10)
        f.attacks.clear()
        for actor in army:
            f.tick_do_ai(actor)
        self.assertEqual([f.u64(actor + 0x2d0) for actor in army], [target] * len(army))
        self.assertEqual(f.attacks, army)
        self.assertEqual(f.orders, [])

    def test_automatic_building_pursuit_does_not_enqueue_player_commands(self):
        f = AutoFixture()
        f.add_building(0, 0)
        actor = f.add_unit(0, 1, 10, 10)
        f.tick(actor)
        self.assertEqual(f.uc.mem_read(actor + 0x443, 1), b"\x03")
        self.assertEqual(f.orders, [])
        self.assertEqual(len(f.roads), 1)

    def test_warm_round_native_friendly_movement_does_not_masquerade_as_manual_order(self):
        f = DoAIFixture()
        army = self.add_army(f, 48)
        target = f.add_unit(48, 2, 11, 10)
        for actor in army:
            f.u32(actor + 0x64, 2)
            f.u32(actor + 0x68, 3)
            f.uc.mem_write(actor + 0x443, b"\x00")
            f.tick_do_ai(actor)
        self.assertEqual([f.u64(actor + 0x2d0) for actor in army], [target] * len(army))
        self.assertEqual(f.attacks, army)

    def test_manual_movement_and_manual_siege_still_take_priority(self):
        for siege in (False, True):
            with self.subTest(siege=siege):
                f = AutoFixture()
                actor = f.add_unit(0, 1, 10, 10)
                f.add_unit(1, 2, 11, 10)
                if siege:
                    f.add_building(12, 10)
                    f.uc.mem_write(actor + 0x441, b"\x0c\x0a\x01")
                else:
                    f.uc.mem_write(actor + 0x443, b"\x04")
                    f.u32(actor + 0x64, 2)
                    f.u32(actor + 0x68, 3)
                f.tick(actor)
                self.assertEqual(f.u64(actor + 0x2d0), 0)
                self.assertEqual(f.orders, [])

    def test_enemy_native_movement_behavior_is_unchanged(self):
        f = AutoFixture()
        actor = f.add_unit(0, 2, 10, 10)
        f.add_unit(1, 1, 11, 10)
        f.u32(actor + 0x64, 2)
        f.u32(actor + 0x68, 3)
        f.tick(actor)
        self.assertEqual(f.u64(actor + 0x2d0), 0)
        self.assertEqual(f.events[-1], ("core", actor))

    def test_reinitialize_same_scene_and_rows_clears_only_custom_siege_cache(self):
        f = AutoFixture()
        cache = BASE + 0x17adc8
        f.u64(cache, RAM + 0x8000)
        f.u32(cache + 8, 1)
        f.u32(cache + 0xc, 48)
        xp_table = BASE + 0x17aea0
        f.u64(xp_table, 0x123456789)
        result = f.run("ai_initialize", {UC_ARM64_REG_X0: f.AI,
                                         UC_ARM64_REG_X1: f.ROWS,
                                         UC_ARM64_REG_W2: 96, UC_ARM64_REG_W3: 60},
                       stops=[BASE + 0x78d78])
        self.assertEqual(f.u64(cache), 0)
        self.assertEqual(f.u64(cache + 8), 0)
        self.assertEqual(f.u64(xp_table), 0x123456789)
        self.assertEqual(result[UC_ARM64_REG_X0], f.AI)
        self.assertEqual(result[UC_ARM64_REG_X1], f.ROWS)
        self.assertEqual(result[UC_ARM64_REG_X2], 96)
        self.assertEqual(f.uc.reg_read(UC_ARM64_REG_W3), 60)
        self.assertEqual(result[UC_ARM64_REG_SP], STACK + 0x1ff00 - 0x50)


class RenderFixture(native.Fixture):
    GRAPHICS = RAM + 0x50000
    GUI = RAM + 0x20000

    def __init__(self):
        super().__init__()
        self.u64(BASE + 0x149ea8, RAM + 0x30000)
        self.u64(self.GRAPHICS + 0x28, RAM + 0x31000)
        self.gui_calls = []
        self.flushes = []

    def hook(self, uc, address, size, data):
        if address in self.stops:
            return super().hook(uc, address, size, data)
        offset = address - BASE
        if offset == 0x3c080:
            self.set_pc_return(self.GRAPHICS)
        elif offset == 0x3cd20:
            self.flushes.append(self.u64(self.GRAPHICS + 0x28))
            self.set_pc_return()
        elif offset in (0x3c980, 0x3c9f0):
            self.events.append(("enable", offset, uc.reg_read(UC_ARM64_REG_W0)))
            self.set_pc_return()
        elif offset == 0x3c5c0:
            self.gui_calls.append((uc.reg_read(UC_ARM64_REG_X0),
                                   self.u64(self.GRAPHICS + 0x28)))
            self.set_pc_return()
        else:
            super().hook(uc, address, size, data)


class RenderStateTests(unittest.TestCase):
    def test_gui_forces_real_texture_rebind_after_flushing_scene_batch(self):
        f = RenderFixture()
        result = f.run("draw_hook", {UC_ARM64_REG_X0: f.GUI})
        self.assertEqual(f.flushes, [RAM + 0x31000])
        self.assertEqual(f.gui_calls, [(f.GUI, 0)])
        self.assertEqual(result[UC_ARM64_REG_SP], STACK + 0x1ff00)


if __name__ == "__main__":
    suite = unittest.defaultTestLoader.loadTestsFromModule(sys.modules[__name__])
    result = unittest.TextTestRunner(verbosity=2).run(suite)
    print("TEST_COUNT=%d" % result.testsRun)
    print("RESULT=" + ("success" if result.wasSuccessful() else "failed"))
    raise SystemExit(0 if result.wasSuccessful() else 1)
