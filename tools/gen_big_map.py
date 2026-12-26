#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""大地图（阶段二）生成脚本。

生成 96x60 格（世界 1920x1200）的 map01.map / map01.xml 源：
  - 玩家城堡：整块复制原 map01 中 x>=39 的记录并右移 +28 格（x 67..93），
    保留原城门/塔/基地/守军/城墙/装饰与障碍不变；
  - 边界：顶行 y=0（x 0..66）、底两行 y=58/59、右两列 x=94/95 以 barrier 封边，
    左列开放供 level01 负 gx 波次进入；
  - 敌城：左下方 19 座 camp==2 帐篷（5 座 Big Enemy Tent + 14 座 Enemy Tent），
    位于波次通道（gy<=36）下方；周边装饰为可通行 doodad；
  - 背景：bg=10（XML bg="11"，即 bg11_*.pkm），8 列 x 5 行 = 40 块与资源已绘制
    子块一一对应。

脚本内置断言（任一失败即退出）：
  - 输出文件长度 == 0x30 + count*0x18、记录未越界、足迹互不重叠；
  - 背景块数不超过 bg11 有效子块数 40；
  - level01.xml 全部波次 gy 在范围内，且刷兵入口到城堡前、城堡外到各帐篷邻格 BFS 可达；
  - 阶段一占领模拟：全部 camp2 建筑清除后，对每个候选原点在环半径 0..6 内
    均能找到可放 5x4 Wooden Keep（缺陷格 flags==0 语义）的位置；
  - 输出 XML 与二进制记录一一对应。

所有输入只读，输出仅写入 build/bigmap/。
"""

import hashlib
import os
import re
import struct
import sys
import xml.etree.ElementTree as ET
from collections import deque

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
ASSETS = os.path.join(ROOT, "apk", "assets")
OUT_DIR = os.path.join(ROOT, "build", "bigmap")
SRC_MAP = os.path.join(ASSETS, "map01.map")
SRC_XML = os.path.join(ASSETS, "map01.xml")
LEVEL_XML = os.path.join(ASSETS, "level01.xml")

GW, GH = 96, 60
DX = 28
BG_BIN = 10
BG_XML = 11
HEADER = (GW, GH, 68, 0, 26, 44, 58, 0, 36, 44, BG_BIN)
CLONE_MIN_X = 39
KEEP_ID, KEEP_W, KEEP_H = 150, 5, 4
BIG_TENT, SMALL_TENT = 109, 108
BG11_DRAWN_SUBBLOCKS = 40  # bg11 第三张仅子块 0..7 有内容：16+16+8
CANDIDATE_CAP = 48         # 阶段一候选上限

TYPE_NAMES = {
    0: "unit", 1: "doodad", 2: "building", 3: "tower", 4: "base",
    5: "gate", 6: "wall", 7: "pit", 8: "water", 9: "wetland",
    10: "pitch", 11: "barrier", 12: "fence",
}
# 影响格子 flags 的类型（占位/不可站立）：建筑、塔、基地、门、墙、坑、水、湿地、坡地、障碍、栅栏
BLOCKING_TYPES = {2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12}
HARD_BLOCK_TYPES = {2, 3, 4, 5, 6, 7, 11, 12}  # 通行 BFS 中视为不可走的类型

BIG_TENTS = [(27, 48), (19, 43), (33, 43), (19, 51), (33, 51)]
SMALL_TENTS = [
    (20, 39), (24, 39), (28, 39), (32, 39),
    (20, 54), (24, 54), (28, 54), (32, 54),
    (15, 43), (15, 47), (15, 51),
    (38, 43), (38, 47), (38, 51),
]
# (x, y, doodad id)：约 15 个，避开营帐、边界与波次主通道
DOODADS = [
    (2, 42, 315), (4, 48, 315), (7, 44, 307), (8, 53, 309), (3, 55, 315), (9, 40, 315),
    (44, 42, 315), (48, 49, 308), (52, 40, 306), (55, 53, 302), (58, 45, 304),
    (60, 56, 315), (46, 56, 300), (62, 40, 304), (63, 50, 315),
]

DEF_FILES = ["buildingdef.xml", "basedef.xml", "towerdef.xml", "gatedef.xml", "doodaddef.xml"]


def load_defs():
    """读取各定义 XML，返回 {(type, id): (name, gw, gh, camp)}。"""
    dims = {}
    for fname, typ in (("buildingdef.xml", 2), ("basedef.xml", 4), ("towerdef.xml", 3),
                       ("gatedef.xml", 5), ("doodaddef.xml", 1)):
        root = ET.parse(os.path.join(ASSETS, fname)).getroot()
        for el in root:
            if el.get("id") is None:
                continue
            dims[(typ, int(el.get("id")))] = (
                el.get("name"), int(el.get("gw", "1")), int(el.get("gh", "1")),
                int(el.get("camp", "0")),
            )
    # 城墙在 XML 中无独立定义文件，均为单格
    dims[(6, 201)] = ("Wooden Wall", 1, 1, 1)
    dims[(6, 202)] = ("Stone Wall", 1, 1, 1)
    assert dims[(2, BIG_TENT)][3] == 2 and dims[(2, BIG_TENT)][1:3] == (3, 3)
    assert dims[(2, SMALL_TENT)][3] == 2 and dims[(2, SMALL_TENT)][1:3] == (2, 2)
    assert dims[(4, KEEP_ID)][1:3] == (KEEP_W, KEEP_H)
    return dims


def load_src():
    b = open(SRC_MAP, "rb").read()
    hdr = struct.unpack("<12i", b[:48])
    n = hdr[11]
    assert len(b) == 48 + n * 24, "原 map01.map 长度不符"
    recs = [struct.unpack("<Iiiifi", b[48 + i * 24:48 + (i + 1) * 24]) for i in range(n)]
    xml = open(SRC_XML, encoding="utf-8").read()
    grids = re.findall(r'<Grid x="(-?\d+)" y="(-?\d+)" type="([^"]+)" name="([^"]*)" />', xml)
    assert len(grids) == n
    for i, (r, g) in enumerate(zip(recs, grids)):
        assert (r[1], r[2]) == (int(g[0]), int(g[1])), i
        assert TYPE_NAMES[r[0]] == g[2], i
    names = [g[3] for g in grids]
    return hdr, recs, names


def footprint(rec, dims):
    typ, x, y, id_, _hp, _fl = rec
    if typ in (0, 6, 7, 8, 9, 10, 11, 12):
        return x, y, 1, 1
    name, w, h, _camp = dims[(typ, id_)]
    return x, y, w, h


def cells_of(fp):
    x, y, w, h = fp
    for yy in range(y, y + h):
        for xx in range(x, x + w):
            yield xx, yy


def build_map(hdr, src_recs, src_names, dims):
    out = []  # (rec, name)

    # 1) 玩家城堡：复制 x>=39 的记录并右移
    clone = []
    for rec, name in zip(src_recs, src_names):
        if rec[1] >= CLONE_MIN_X:
            typ, x, y, id_, hp, fl = rec
            clone.append(((typ, x + DX, y, id_, hp, fl), name))
    assert clone, "未复制到任何记录"

    occ = set()
    for rec, _name in clone:
        fp = footprint(rec, dims)
        x, y, w, h = fp
        assert x >= 67 and x + w <= 94 and 0 <= y and y + h <= GH, ("城堡记录越界", rec, fp)
        for c in cells_of(fp):
            # 原图本身存在记录重叠（如单位站在建筑/门格上），复制记录原样保留
            occ.add(c)

    # 2) 边界 barrier（补齐未被占用的边界格）
    boundary = []
    boundary_added = []
    for x in range(0, 67):
        boundary.append((x, 0))
    for y in range(0, GH):
        boundary.append((94, y))
        boundary.append((95, y))
    for x in range(0, GW):
        boundary.append((x, 58))
        boundary.append((x, 59))
    seen_b = set()
    for (x, y) in boundary:
        if (x, y) in seen_b:
            continue
        seen_b.add((x, y))
        if (x, y) in occ:
            continue
        rec = (11, x, y, 0, 0.0, 0)
        out.append((rec, ""))
        boundary_added.append((x, y))
        occ.add((x, y))

    # 3) 复制记录
    out.extend(clone)

    # 4) 敌营帐篷
    for (x, y) in BIG_TENTS:
        rec = (2, x, y, BIG_TENT, 1.0, 0)
        for c in cells_of(footprint(rec, dims)):
            assert c not in occ, ("大帐篷重叠", (x, y), c)
            occ.add(c)
        out.append((rec, dims[(2, BIG_TENT)][0]))
    for (x, y) in SMALL_TENTS:
        rec = (2, x, y, SMALL_TENT, 1.0, 0)
        for c in cells_of(footprint(rec, dims)):
            assert c not in occ, ("小帐篷重叠", (x, y), c)
            occ.add(c)
        out.append((rec, dims[(2, SMALL_TENT)][0]))

    # 5) 装饰
    for (x, y, id_) in DOODADS:
        rec = (1, x, y, id_, 1.0, 0)
        fp = footprint(rec, dims)
        for c in cells_of(fp):
            assert c not in occ, ("装饰重叠", (x, y, id_), c)
            assert 0 <= c[0] < GW and 0 <= c[1] < GH
            occ.add(c)
        out.append((rec, dims[(1, id_)][0]))

    return out, clone, len(boundary_added)


def bfs_reach(blocked, start, goals):
    """在 (GW,GH) 网格上 4 邻域 BFS，blocked 为不可进入格集合，返回可达的 goals 子集。"""
    if start in blocked:
        return set()
    seen = {start}
    dq = deque([start])
    goals = set(goals)
    found = set()
    if start in goals:
        found.add(start)
    while dq:
        x, y = dq.popleft()
        for nx, ny in ((x + 1, y), (x - 1, y), (x, y + 1), (x, y - 1)):
            if 0 <= nx < GW and 0 <= ny < GH and (nx, ny) not in seen and (nx, ny) not in blocked:
                seen.add((nx, ny))
                if (nx, ny) in goals:
                    found.add((nx, ny))
                dq.append((nx, ny))
    return found


def main():
    dims = load_defs()
    src_hdr, src_recs, src_names = load_src()
    records, clone, n_boundary = build_map(src_hdr, src_recs, src_names, dims)
    clone_range = range(n_boundary, n_boundary + len(clone))
    print("生成记录数: %d（边界 %d，复制自原图 %d）" % (len(records), n_boundary, len(clone)))

    # ---------- 静态校验 ----------
    n = len(records)
    occ = {}
    for idx, (rec, _name) in enumerate(records):
        typ, x, y, id_, hp, fl = rec
        assert typ in TYPE_NAMES, typ
        assert 0 <= x < GW and 0 <= y < GH, ("越界", idx, rec)
        fp = footprint(rec, dims)
        assert fp[0] + fp[2] <= GW and fp[1] + fp[3] <= GH, ("越界", idx, rec, fp)
        for c in cells_of(fp):
            if c in occ and idx in clone_range and occ[c] in clone_range:
                continue  # 原图复制记录之间的既有重叠
            assert c not in occ, ("非法重叠", idx, rec, c)
            occ[c] = idx
        assert (hp == 0.0) == (typ == 11), ("percentHP 约定", rec)
        assert fl in (0, 1)
    print("占用格: %d / %d 格" % (len(occ), GW * GH))

    # 背景块数校验
    # 背景块按世界像素 240（=12 格）划分，cols=ceil(gw/12)、rows=ceil(gh/12)
    cols = (GW + 11) // 12
    rows = (GH + 11) // 12
    blocks = cols * rows
    assert blocks == 40 and blocks <= BG11_DRAWN_SUBBLOCKS, (cols, rows, blocks)
    print("背景: cols=%d rows=%d blocks=%d（上限 %d，bg=%d/XML bg=%d）" % (
        cols, rows, blocks, BG11_DRAWN_SUBBLOCKS, BG_BIN, BG_XML))

    # 分类统计
    camp2_buildings = [(r[1], r[2]) for r, _ in records if r[0] == 2 and dims[(2, r[3])][3] == 2]
    assert len(camp2_buildings) == len(BIG_TENTS) + len(SMALL_TENTS) == 19
    assert len(camp2_buildings) <= CANDIDATE_CAP
    hp_total = sum(900 for _ in BIG_TENTS) + sum(450 for _ in SMALL_TENTS)
    barrier_n = sum(1 for r, _ in records if r[0] == 11)
    print("敌营帐篷: %d 座（大 %d + 小 %d），总 HP %d；候选 %d <= %d" % (
        len(camp2_buildings), len(BIG_TENTS), len(SMALL_TENTS), hp_total,
        len(camp2_buildings), CANDIDATE_CAP))
    print("记录分类: 单位 %d 装饰 %d 建筑 %d 塔 %d 基地 %d 门 %d 墙 %d 坑 %d 障碍 %d 栅栏 %d" % tuple(
        sum(1 for r, _ in records if r[0] == t)
        for t in (0, 1, 2, 3, 4, 5, 6, 7, 11, 12)))
    print("总记录 %d，障碍 barrier %d（对照 map01=830/718, map14=754, map11=2622）" % (n, barrier_n))

    # ---------- level01 波次校验 ----------
    lv = open(LEVEL_XML, encoding="utf-8").read()
    m = re.search(r'<level[^>]*map="(\d+)"', lv)
    assert m and m.group(1) == "1", "level01.xml 未引用 map=1"
    gys = sorted({int(y) for _, y in re.findall(r'<unit[^>]*gx="(-?\d+)" gy="(-?\d+)"', lv)})
    gxs = {int(x) for x, _ in re.findall(r'<unit[^>]*gx="(-?\d+)" gy="(-?\d+)"', lv)}
    assert gys and max(gys) <= 36, gys
    assert min(gxs) < 0, "预期存在负 gx 画外刷兵点"
    print("level01 波次 gy 范围: %d..%d（gh=%d），gx 含负值=%s" % (min(gys), max(gys), GH, min(gxs) < 0))

    hard = {c for c, idx in occ.items() if records[idx][0][0] in HARD_BLOCK_TYPES}
    # 仅波次刷兵入口到城堡门前（(66,23) 为城堡左外侧空地）
    gate_front = (66, 23)
    for gy in gys:
        assert (0, gy) not in hard, ("刷兵入口被占", gy)
        got = bfs_reach(hard, (0, gy), {gate_front})
        assert gate_front in got, ("刷兵入口不可达城堡前", gy)
    print("刷兵入口->城堡前 BFS: %d/%d 条 gy 全部可达" % (len(gys), len(gys)))

    # 城堡外集结点 (69,23)（原 map01 (41,23)，玩家 Spearman 所在列）-> 每座帐篷邻格
    anchor = (69, 23)
    assert anchor not in hard
    for (cx, cy) in camp2_buildings:
        w = 3 if any((cx, cy) == t for t in BIG_TENTS) else 2
        goals = set()
        for yy in range(cy - 1, cy + w + 1):
            for xx in range(cx - 1, cx + w + 1):
                if not (cx <= xx < cx + w and cy <= yy < cy + w):
                    if 0 <= xx < GW and 0 <= yy < GH and (xx, yy) not in hard:
                        goals.add((xx, yy))
        got = bfs_reach(hard, anchor, goals)
        assert got, ("帐篷不可达", (cx, cy))
    print("城堡外 %s -> 19 座帐篷邻格 BFS 全部可达" % (anchor,))

    # 城门通行假设检验：城堡内 Arthur 原 (51,25)->(79,25)，允许穿门(type 5)时可达城外
    soft = {c for c, idx in occ.items() if records[idx][0][0] in (HARD_BLOCK_TYPES - {5})}
    inside = (79, 25)
    got_soft = bfs_reach(soft, inside, {gate_front})
    print("城门可通行假设下 城内%s -> 城外%s: %s" % (
        inside, gate_front, "可达" if gate_front in got_soft else "不可达（沿用原图门逻辑）"))

    # ---------- 阶段一占领模拟 ----------
    # 全部 camp2 建筑被摧毁后：排除 camp2 建筑足迹，其余占位保留
    camp2_idx = {idx for idx, (rec, _) in enumerate(records)
                 if rec[0] == 2 and dims[(2, rec[3])][3] == 2}
    static_block = {c for c, idx in occ.items() if idx not in camp2_idx}
    min_radii = []
    worst = None
    for (cx, cy) in camp2_buildings:
        placed = None
        for r in range(0, 7):
            for dy in range(-r, r + 1):
                for dx in range(-r, r + 1):
                    if max(abs(dx), abs(dy)) != r:
                        continue
                    bx, by = cx + dx, cy + dy
                    if bx < 0 or by < 0 or bx + KEEP_W > GW or by + KEEP_H > GH:
                        continue
                    if any((xx, yy) in static_block
                           for yy in range(by, by + KEEP_H) for xx in range(bx, bx + KEEP_W)):
                        continue
                    placed = (r, bx, by)
                    break
                if placed:
                    break
            if placed:
                break
        assert placed, ("占领失败", (cx, cy))
        assert placed[0] <= 1 and placed[2] >= 38, ("占领基地侵入波次通道/半径过大", (cx, cy), placed)
        min_radii.append(placed[0])
        worst = placed if worst is None or placed[0] > worst[0] else worst
    print("占领模拟: 19 个候选全部可放 5x4 Wooden Keep；最小半径分布 %s，最差 %s" % (
        {r: min_radii.count(r) for r in sorted(set(min_radii))}, worst))

    # ---------- 写出 ----------
    os.makedirs(OUT_DIR, exist_ok=True)
    out_map = os.path.join(OUT_DIR, "map01.map")
    out_xml = os.path.join(OUT_DIR, "map01.xml")
    body = b"".join(struct.pack("<Iiiifi", *rec) for rec, _ in records)
    blob = struct.pack("<12i", *(HEADER + (n,))) + body
    assert len(blob) == 48 + n * 24
    with open(out_map, "wb") as f:
        f.write(blob)

    lines = ['<Map gw="%d" gh="%d" buildx="%d" buildy="%d" buildw="%d" buildh="%d" '
             'pitchx="%d" pitchy="%d" pitchw="%d" pitchh="%d" bg="%d">' % (
                 HEADER[0], HEADER[1], HEADER[2], HEADER[3], HEADER[4], HEADER[5],
                 HEADER[6], HEADER[7], HEADER[8], HEADER[9], BG_XML)]
    for rec, name in records:
        lines.append('    <Grid x="%d" y="%d" type="%s" name="%s" />' % (
            rec[1], rec[2], TYPE_NAMES[rec[0]], name))
    lines.append("</Map>")
    with open(out_xml, "w", encoding="utf-8", newline="\n") as f:
        f.write("\n".join(lines) + "\n")
    assert open(out_xml, "rb").read(3) != b"\xef\xbb\xbf", "XML 不得带 BOM"

    # 回读自检
    rb = open(out_map, "rb").read()
    assert struct.unpack("<12i", rb[:48]) == HEADER + (n,)
    assert rb[48:] == body
    rb_xml = open(out_xml, encoding="utf-8").read()
    assert rb_xml.count("<Grid ") == n
    print("输出 %s: %d 字节 sha256 %s" % (out_map, len(rb), hashlib.sha256(rb).hexdigest()))
    xb = open(out_xml, "rb").read()
    print("输出 %s: %d 字节 sha256 %s" % (out_xml, len(xb), hashlib.sha256(xb).hexdigest()))
    print("完成。")


if __name__ == "__main__":
    sys.exit(main())
