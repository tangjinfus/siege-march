"""Text/geometry/ABI checks for the panel; never read or inspect an image."""

import io
import struct
import unittest
import zipfile

from test_native_bundle import BundleFixture, native, BASE, RAM, STACK
from unicorn.arm64_const import *

native.SYMBOLS.update(panel_begin=BASE + 0x18404c, panel_move=BASE + 0x184050,
                      panel_end=BASE + 0x184054)


class PanelTests(unittest.TestCase):
    def fixture(self, selected=False):
        f = BundleFixture()
        unit = f.add_unit(0, 1, 3, 3)
        f.ids[unit] = 0
        if selected: f.u64(f.GAME_STATE + 0x48, unit)
        f.frame(0); f.call("features_draw")
        return f, unit

    def touch(self, f, kind, x, y, identifier=1):
        return f.run("features_panel_touch", {UC_ARM64_REG_W0: kind, UC_ARM64_REG_W1: identifier},
                     floats=[x, y])[UC_ARM64_REG_X0]

    def test_selected_unit_shows_actual_chinese_spearman_name_and_colons(self):
        f, _ = self.fixture(True)
        self.assertIn("\u5175\u79cd\uff1a\u957f\u77db\u5175", f.draws)
        self.assertTrue(any("\u7b49\u7ea7\uff1a" in line for line in f.draws))
        self.assertTrue(any("\u751f\u547d\uff1a" in line for line in f.draws))
        self.assertFalse(any("Battle:" in line or "Unit camp" in line for line in f.draws))

    def test_name_mapping_includes_enemy_variants_and_special_units(self):
        f, unit = self.fixture()
        for identifier, expected in [(0, "\u957f\u77db\u5175"), (16, "\u957f\u77db\u5175"),
            (27, "\u94c1\u9524\u5175"), (28, "\u9a91\u58eb"), (33, "\u5f29\u5175"),
            (99, "\u4e9a\u745f\uff08\u9a91\u4e58\uff09")]:
            f.ids[unit] = identifier
            self.assertEqual(f.cstring(f.call("features_unit_name", unit)), expected)

    def test_panel_reuses_original_three_part_unit_board(self):
        f, _ = self.fixture()
        self.assertEqual(f.skin_names, ["board_unit1.png", "board_unit2.png", "board_unit3.png"])
        self.assertEqual(len(f.skin_draws), 3)
        self.assertEqual(f.u64(RAM + 0x2f400 + 0x28), 0)

    def test_drag_moves_panel_and_stays_inside_screen(self):
        f, _ = self.fixture(True)
        x, y = f.floating(f.panel + 32), f.floating(f.panel + 36)
        self.assertEqual(self.touch(f, 0, x + 20, y + 10), 1)
        self.assertEqual(self.touch(f, 1, 40, 40), 1)
        self.assertAlmostEqual(f.floating(f.panel + 32), 20)
        self.assertAlmostEqual(f.floating(f.panel + 36), 30)
        self.touch(f, 1, -100, -100)
        self.assertEqual((f.floating(f.panel + 32), f.floating(f.panel + 36)), (4, 4))
        self.touch(f, 1, 5000, 5000)
        self.assertLessEqual(f.floating(f.panel + 32) + f.floating(f.panel + 40), 956)
        self.assertLessEqual(f.floating(f.panel + 36) + f.floating(f.panel + 44), 636)
        self.touch(f, 2, 5000, 5000)
        self.assertEqual(f.u32(f.panel + 12), 0)

    def test_fold_and_expand_keep_header_and_position(self):
        f, _ = self.fixture(True)
        x, y = f.floating(f.panel + 32), f.floating(f.panel + 36)
        button_x = x + f.floating(f.panel + 40) - 20
        self.touch(f, 0, button_x, y + 10); self.touch(f, 2, button_x, y + 10)
        self.assertEqual(f.u32(f.panel + 8), 0)
        f.draws.clear(); f.call("features_draw")
        self.assertEqual(len(f.draws), 2)
        self.assertIn("\u5c55\u5f00", f.draws)
        self.touch(f, 0, button_x, y + 10); self.touch(f, 2, button_x, y + 10)
        self.assertEqual(f.u32(f.panel + 8), 1)
        self.assertEqual((f.floating(f.panel + 32), f.floating(f.panel + 36)), (x, y))

    def test_body_touches_are_consumed_but_do_not_drag_or_issue_map_orders(self):
        f, _ = self.fixture()
        x, y = f.floating(f.panel + 32), f.floating(f.panel + 36)
        self.assertEqual(self.touch(f, 0, x + 50, y + 70), 1)
        self.touch(f, 1, x + 100, y + 100); self.touch(f, 2, x + 100, y + 100)
        self.assertEqual((f.floating(f.panel + 32), f.floating(f.panel + 36)), (x, y))
        self.assertEqual(f.orders, [])

    def test_unrelated_touch_id_does_not_steal_or_release_active_drag(self):
        f, _ = self.fixture()
        x, y = f.floating(f.panel + 32), f.floating(f.panel + 36)
        self.touch(f, 0, x + 20, y + 10, 3)
        self.assertEqual(self.touch(f, 2, x + 20, y + 10, 4), 0)
        self.assertEqual(f.u32(f.panel + 12), 1)
        self.touch(f, 2, x + 20, y + 10, 3)
        self.assertEqual(f.u32(f.panel + 12), 0)

    def test_native_touch_move_gateway_consumes_drag_and_preserves_arguments(self):
        f, _ = self.fixture()
        x, y = f.floating(f.panel + 32), f.floating(f.panel + 36)
        self.touch(f, 0, x + 20, y + 10)
        result = f.run("panel_move", {UC_ARM64_REG_X0: f.GAME_STATE, UC_ARM64_REG_X1: 1}, floats=[40, 40])
        self.assertEqual(result[UC_ARM64_REG_X0], f.GAME_STATE)
        self.assertEqual(result[UC_ARM64_REG_X1], 1)
        self.assertEqual(result[UC_ARM64_REG_SP], STACK + 0x1ff00)
        self.assertEqual(f.floating(f.panel + 32), 20)

    def test_native_touch_end_outside_panel_replays_original_stack_entry(self):
        f, _ = self.fixture()
        result = f.run("panel_end", {UC_ARM64_REG_X0: f.GAME_STATE, UC_ARM64_REG_X1: 5},
                       stops=[BASE + 0x47d18], floats=[10, 10])
        self.assertEqual(result[UC_ARM64_REG_SP], STACK + 0x1ff00 - 0x80)
        self.assertEqual(result[UC_ARM64_REG_X0], f.GAME_STATE)

    def test_new_round_clears_traffic_but_keeps_panel_position(self):
        f, _ = self.fixture()
        x, y = f.floating(f.panel + 32), f.floating(f.panel + 36)
        self.touch(f, 0, x + 20, y + 10); self.touch(f, 1, 100, 100); self.touch(f, 2, 100, 100)
        expected = f.floating(f.panel + 32), f.floating(f.panel + 36)
        f.call("features_reset")
        self.assertEqual((f.floating(f.panel + 32), f.floating(f.panel + 36)), expected)

    def test_round_reset_cancels_interrupted_drag_and_invalidates_borrowed_skin(self):
        f, _ = self.fixture()
        x, y = f.floating(f.panel + 32), f.floating(f.panel + 36)
        self.touch(f, 0, x + 20, y + 10)
        f.call("features_reset")
        self.assertEqual(f.u32(f.panel + 12), 0)
        self.assertEqual(f.u64(f.panel + 64), 0)

    def test_menu_state_never_draws_or_consumes_statistics_panel(self):
        f, _ = self.fixture()
        f.u64(f.GAME_STATE, BASE + 0x123450)
        f.draws.clear(); f.call("features_draw")
        self.assertEqual(f.draws, [])
        self.assertEqual(self.touch(f, 0, 650, 65), 0)


class FontAndPackagingTests(unittest.TestCase):
    def test_generated_font_metadata_covers_all_panel_text_and_names(self):
        from panel_font import FONT_ENTRY, font_payloads, panel_characters
        payload = font_payloads()[FONT_ENTRY]
        count, height = struct.unpack_from("<II", payload)
        codes = [struct.unpack_from("<H", payload, 8 + index * 12)[0] for index in range(count)]
        self.assertEqual(codes, panel_characters())
        self.assertEqual(len(payload), 8 + 12 * count)
        self.assertEqual(height, 38)
        self.assertTrue(all(ord(c) in codes for c in "\u7edf\u8ba1\u957f\u77db\u5175\uff1a0123456789/"))

    def test_opaque_zip_adds_only_explicitly_allowed_font_members(self):
        from build_apk import raw_zip_repack
        original = io.BytesIO()
        with zipfile.ZipFile(original, "w") as archive: archive.writestr("original.txt", "unchanged")
        output = io.BytesIO()
        raw_zip_repack(original.getvalue(), {"font.fnt": b"metadata"}, output, ("font.fnt",))
        with zipfile.ZipFile(io.BytesIO(output.getvalue())) as archive:
            self.assertEqual(archive.namelist(), ["original.txt", "font.fnt"])
            self.assertEqual(archive.read("original.txt"), b"unchanged")
        with self.assertRaises(AssertionError):
            raw_zip_repack(original.getvalue(), {"unrelated.txt": b"x"}, io.BytesIO())


if __name__ == "__main__":
    unittest.main(verbosity=2)
