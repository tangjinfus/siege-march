"""Native traffic arbitration, bounded displacement and pitch interoperation."""

import unittest

from test_native_bundle import BundleFixture, RAM


class TrafficTests(unittest.TestCase):
    def moving(self, camp=1, x=2, y=3, vx=40, vy=0, index=0):
        f = BundleFixture()
        unit = f.add_unit(index, camp, x, y, kind=0, attack_range=1)
        f.floating(unit + 0x30c, vx); f.floating(unit + 0x310, vy)
        f.frame(0)
        return f, unit

    def assert_unique(self, f):
        positions = [(f.u32(u + 0x10), f.u32(u + 0x14)) for u in f.units
                     if f.u32(u + 0x30) and f.u32(u + 0x2dc) not in (0x2000, 0x4000)]
        self.assertEqual(len(positions), len(set(positions)), positions)

    def test_faster_arrival_wins_even_when_slower_unit_is_processed_first(self):
        for camp in (1, 2):
            f, slow = self.moving(camp=camp, vx=20)
            fast = f.add_unit(1, camp, 4, 3, kind=0, attack_range=1)
            f.floating(fast + 0x30c, -40)
            self.assertEqual(f.call("features_claim", slow, 3, 3, dt=0.5), 0)
            self.assertEqual(f.call("features_claim", fast, 3, 3, dt=0.5), 1)

    def test_equal_arrival_uses_generation_uid_not_camp_or_update_order(self):
        for first_camp, second_camp in ((1, 2), (2, 1)):
            f, first = self.moving(camp=first_camp)
            second = f.add_unit(1, second_camp, 4, 3, kind=0, attack_range=1)
            f.floating(second + 0x30c, -40)
            self.assertEqual(f.call("features_claim", second, 3, 3, dt=0.5), 0)
            self.assertEqual(f.call("features_claim", first, 3, 3, dt=0.5), 1)

    def test_corpse_is_neither_a_collision_body_nor_a_claimant(self):
        f, unit = self.moving()
        dead = f.add_unit(1, 2, 3, 3, hp=0, state=0x2000)
        f.floating(dead + 0x30c, -100)
        self.assertEqual(f.call("features_claim", unit, 3, 3, dt=0.5), 1)
        f.call("features_move", unit, dt=0.5)
        self.assertEqual(f.u32(unit + 0x10), 3)

    def test_far_unit_cannot_reserve_intermediate_tiles_ahead_of_arrival(self):
        f, near = self.moving()
        far = f.add_unit(1, 1, 5, 3, kind=0)
        f.floating(far + 0x30c, -80)
        self.assertEqual(f.call("features_claim", near, 3, 3, dt=0.5), 1)

    def test_eight_simultaneous_contenders_choose_one_stable_winner(self):
        f = BundleFixture(); units = []
        for index, (dx, dy) in enumerate(((1,0),(-1,0),(0,1),(0,-1),(1,1),(1,-1),(-1,1),(-1,-1))):
            unit = f.add_unit(index, 1 if index % 2 else 2, 4 + dx, 4 + dy, kind=0, attack_range=1)
            f.floating(unit + 0x30c, -40 * dx); f.floating(unit + 0x310, -40 * dy)
            units.append(unit)
        f.frame(0)
        winners = [unit for unit in reversed(units) if f.call("features_claim", unit, 4, 4, dt=0.5)]
        self.assertEqual(winners, [units[0]])

    def test_fast_follower_detours_around_slow_friendly_in_both_camps(self):
        for camp in (1, 2):
            f, follower = self.moving(camp=camp)
            f.add_unit(1, camp, 3, 3, kind=0, attack_range=1)
            f.uc.mem_write(follower + 0x70, bytes((6, 3)))
            for _ in range(5):
                f.frame(0.2); f.call("features_move", follower, dt=0.2)
            self.assertNotEqual(f.floating(follower + 0x58), 70)
            self.assert_unique(f)
            self.assertTrue(f.animation_steps)

    def test_front_unit_can_move_away_even_if_rear_body_is_too_close(self):
        f, front = self.moving(x=3)
        rear = f.add_unit(1, 1, 2, 3)
        f.floating(rear + 0x54, 59)
        f.call("features_move", front, dt=0.2)
        self.assertGreater(f.floating(front + 0x54), 70)
        self.assert_unique(f)

    def test_single_lane_queue_approaches_blocker_and_resumes_after_release(self):
        for camp in (1, 2):
            f, follower = self.moving(camp=camp)
            front = f.add_unit(1, camp, 3, 3, kind=0)
            f.uc.mem_write(follower + 0x70, bytes((6, 3)))
            for (x, y), cell in f.cells.items():
                if y != 3: f.u32(cell, 1)
            f.call("features_move", follower, dt=0.5)
            self.assertGreater(f.floating(follower + 0x54), 50)
            self.assertLessEqual(f.floating(follower + 0x54), 55.01)
            self.assertEqual(f.u32(follower + 0x10), 2)
            f.floating(front + 0x30c, 40)
            f.frame(0.5); f.call("features_move", front, dt=0.5)
            f.frame(0.5); f.call("features_move", follower, dt=0.5)
            self.assertGreater(f.u32(follower + 0x10), 2)
            self.assert_unique(f)

    def test_head_on_enemies_engage_instead_of_freezing_both(self):
        f, first = self.moving()
        second = f.add_unit(1, 2, 3, 3, kind=0, attack_range=1)
        f.floating(second + 0x30c, -40)
        f.call("features_move", first, dt=0.5)
        f.call("features_move", second, dt=0.5)
        self.assertEqual(f.u64(first + 0x2d0), second)
        self.assertEqual(f.u64(second + 0x2d0), first)
        self.assertEqual((f.u32(first + 0x64), f.u32(second + 0x64)), (0x10, 0x10))
        self.assert_unique(f)

    def test_late_arrival_displacement_moves_whole_chain_from_empty_end(self):
        f, root = self.moving(x=3)
        middle = f.add_unit(1, 1, 3, 4, kind=0)
        outer = f.add_unit(2, 2, 3, 5, kind=0)
        for (x, y), cell in f.cells.items():
            if not (x == 3 and 3 <= y <= 6): f.u32(cell, 1)
        self.assertEqual(f.call("features_push", root, 3, 2), 1)
        self.assertEqual([f.u32(u + 0x14) for u in (root, middle, outer)], [4, 5, 6])
        self.assert_unique(f)
        self.assertEqual([u for u, _, _ in f.transfers], [outer, middle, root])

    def test_chain_without_legal_exit_does_not_move_anybody_or_cross_walls(self):
        f, root = self.moving(x=3)
        middle = f.add_unit(1, 1, 3, 4, kind=0)
        for (x, y), cell in f.cells.items():
            if not (x == 3 and y in (3, 4)): f.u32(cell, 1)
        self.assertEqual(f.call("features_push", root, 3, 2), 0)
        self.assertEqual(f.transfers, [])
        self.assertEqual((f.u32(root + 0x14), f.u32(middle + 0x14)), (3, 4))

    def test_chain_never_displaces_wall_units_or_active_attackers(self):
        for wall, task in ((1, 1), (0, 0x10)):
            f, root = self.moving(x=3)
            other = f.add_unit(1, 1, 3, 4, kind=0, wall=wall)
            f.u32(other + 0x64, task)
            for (x, y), cell in f.cells.items():
                if not (x == 3 and y in (3, 4, 5)): f.u32(cell, 1)
            self.assertEqual(f.call("features_push", root, 3, 2), 0)

    def test_queue_preserves_manual_intent_and_native_walk_animation(self):
        f, unit = self.moving()
        f.add_unit(1, 1, 3, 3, kind=0)
        for (x, y), cell in f.cells.items():
            if y != 3: f.u32(cell, 1)
        f.uc.mem_write(unit + 0x443, b"\x04")
        f.u32(unit + 0x434, 6); f.u32(unit + 0x438, 3)
        f.uc.mem_write(unit + 0x70, bytes((6, 3)))
        f.call("features_move", unit, dt=0.5)
        self.assertEqual(f.uc.mem_read(unit + 0x443, 1), b"\x04")
        self.assertEqual((f.u32(unit + 0x434), f.u32(unit + 0x438)), (6, 3))
        self.assertGreater(len(f.animation_steps), 0)

    def test_detour_does_not_cut_diagonally_through_wall_corners(self):
        f, unit = self.moving(x=2, y=2)
        f.u32(f.cells[3, 2], 1); f.u32(f.cells[2, 3], 1)
        x, y = RAM + 0x71000, RAM + 0x71004
        self.assertEqual(f.call("features_detour", unit, 4, 4, x, y), 1)
        self.assertNotEqual((f.u32(x), f.u32(y)), (3, 3))


class PitchInteroperationTests(unittest.TestCase):
    def pitch(self, f, x, y, active=False, age=0, index=0):
        pitch = RAM + 0x58000 + index * 128
        f.u32(pitch + 0xc, 9); f.u32(pitch + 0x10, x); f.u32(pitch + 0x14, y)
        f.uc.mem_write(pitch + 0x48, bytes((int(active),)))
        f.floating(pitch + 0x4c, age); f.u64(f.cells[x, y] + 8, pitch)
        return pitch

    def test_burning_corpse_ignites_adjacent_native_pitch_exactly_once(self):
        f = BundleFixture(); f.add_unit(0, 2, 3, 3, hp=0, state=0x2000)
        pitch = self.pitch(f, 4, 3)
        f.ignite(3, 3); f.frame(0.21); f.frame(0.21)
        self.assertEqual(f.uc.mem_read(pitch + 0x48, 1), b"\x01")
        self.assertEqual(f.events.count(("pitch_burn", pitch)), 1)

    def test_burning_pitch_ignites_adjacent_corpse_diagonally(self):
        f = BundleFixture(); f.add_unit(0, 2, 3, 3, hp=0, state=0x2000)
        self.pitch(f, 4, 4, active=True, age=1)
        f.frame(0.1)
        self.assertEqual(f.u32(f.pool(3, 3) + 12), 1)

    def test_native_pitch_in_earlier_map_order_still_receives_corpse_fire(self):
        f = BundleFixture(); f.add_unit(0, 2, 4, 4, hp=0, state=0x2000)
        pitch = self.pitch(f, 3, 3)
        f.ignite(4, 4); f.frame(0.21); f.frame(0.21)
        self.assertEqual(f.uc.mem_read(pitch + 0x48, 1), b"\x01")

    def test_unlit_and_disconnected_pitch_does_not_spontaneously_burn(self):
        f = BundleFixture(); f.add_unit(0, 2, 3, 3, hp=0, state=0x2000)
        near = self.pitch(f, 4, 3); far = self.pitch(f, 7, 7, index=1)
        f.frame(1); self.assertEqual(f.uc.mem_read(near + 0x48, 1), b"\0")
        f.ignite(3, 3); f.frame(0.21)
        self.assertEqual(f.uc.mem_read(far + 0x48, 1), b"\0")


if __name__ == "__main__":
    unittest.main(verbosity=2)
