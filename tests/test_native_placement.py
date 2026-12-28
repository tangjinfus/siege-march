"""Exercise every constructible family outside its former deployment rectangle."""

import sys
import unittest
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
from test_native_locking import AutoFixture, native, BASE, RAM, STACK
from unicorn.arm64_const import UC_ARM64_REG_X0, UC_ARM64_REG_X1, UC_ARM64_REG_W1
from unicorn.arm64_const import UC_ARM64_REG_W2, UC_ARM64_REG_W3, UC_ARM64_REG_SP, UC_ARM64_REG_PC

FAMILIES = {
    "wall": (0x68ef4, None, (2, 2)),
    "fence": (0x69278, None, (1, 1)),
    "pitch": (0x6b168, None, (1, 1)),
    "pit": (0x6b468, None, (1, 1)),
    "tower": (0x6a438, (0x10, 0x14), (2, 2)),
    "gate": (0x6ab08, (0xc, 0x10), (2, 2)),
    "base": (0x6a7c0, (0x10, 0x14), (2, 2)),
    "building": (0x6a098, (0x14, 0x18), (2, 2)),
    "doodad": (0x69dd0, (0xc, 0x10), (2, 2)),
}
native.SYMBOLS.update({"place_" + name: BASE + data[0] for name, data in FAMILIES.items()})


class PlacementFixture(AutoFixture):
    SCENE = RAM + 0x2c400
    DEFINITION = RAM + 0x2d000

    def __init__(self):
        super().__init__()
        self.queries = []
        self.u64(self.SCENE + 0x28, self.ROWS)
        self.u32(self.SCENE + 0x30, 96)
        self.u32(self.SCENE + 0x34, 60)
        for origin in (0x38, 0x48):
            for offset, value in [(0, 5), (4, 5), (8, 8), (12, 8)]:
                self.u32(self.SCENE + origin + offset, value)

    def hook(self, uc, address, size, data):
        if address - BASE == 0x3edf0:
            x, y = uc.reg_read(UC_ARM64_REG_W1), uc.reg_read(UC_ARM64_REG_W2)
            self.queries.append((x, y))
            uc.reg_write(UC_ARM64_REG_PC, BASE + 0x6758c)
        else:
            super().hook(uc, address, size, data)

    def place(self, family, x, y, shape=None):
        _, offsets, default_shape = FAMILIES[family]
        registers = {UC_ARM64_REG_X0: self.SCENE}
        if offsets:
            self.uc.mem_write(self.DEFINITION, bytes(0x100))
            for offset, value in zip(offsets, shape or default_shape):
                self.u32(self.DEFINITION + offset, value)
            self.u32(self.DEFINITION + 0x2c, 1)
            registers.update({UC_ARM64_REG_X1: self.DEFINITION,
                              UC_ARM64_REG_W2: x & 0xffffffff, UC_ARM64_REG_W3: y & 0xffffffff})
        else:
            registers.update({UC_ARM64_REG_W1: x & 0xffffffff, UC_ARM64_REG_W2: y & 0xffffffff})
        result = self.run("place_" + family, registers)
        assert result[UC_ARM64_REG_SP] == STACK + 0x1ff00
        return result[UC_ARM64_REG_X0]


class UnrestrictedPlacementTests(unittest.TestCase):
    def test_all_nine_families_accept_empty_cells_outside_old_rectangles(self):
        for family in FAMILIES:
            with self.subTest(family=family):
                f = PlacementFixture()
                self.assertEqual(f.place(family, 30, 30), 1)
                self.assertTrue(f.queries)

    def test_all_families_reject_live_occupants_outside_old_rectangles(self):
        for family in FAMILIES:
            with self.subTest(family=family):
                f = PlacementFixture()
                f.u32(f.GRID + (30 * 96 + 30) * 40, 0x80)
                self.assertEqual(f.place(family, 30, 30), 0)

    def test_all_families_still_reject_out_of_map_footprints(self):
        for family, (_, _, shape) in FAMILIES.items():
            points = [(-1, 30), (30, -1), (96, 30), (30, 60)]
            if shape != (1, 1):
                points.append((95, 59))
            for point in points:
                with self.subTest(family=family, point=point):
                    self.assertEqual(PlacementFixture().place(family, *point), 0)

    def test_original_terrain_rules_and_multi_cell_dimensions_are_preserved(self):
        for family in FAMILIES:
            with self.subTest(family=family):
                f = PlacementFixture()
                f.u32(f.GRID + (30 * 96 + 30) * 40, 1)
                self.assertEqual(f.place(family, 30, 30), 1 if family == "doodad" else 0)
        for family, (_, offsets, _) in FAMILIES.items():
            if not offsets:
                continue
            for shape in [(1, 1), (3, 2)]:
                with self.subTest(family=family, shape=shape):
                    f = PlacementFixture()
                    self.assertEqual(f.place(family, 30, 30, shape), 1)
                    self.assertEqual(len(f.queries), shape[0] * shape[1])


if __name__ == "__main__":
    result = unittest.TextTestRunner(verbosity=2).run(
        unittest.defaultTestLoader.loadTestsFromModule(sys.modules[__name__]))
    print("TEST_COUNT=%d" % result.testsRun)
    print("RESULT=" + ("success" if result.wasSuccessful() else "failed"))
    raise SystemExit(0 if result.wasSuccessful() else 1)
