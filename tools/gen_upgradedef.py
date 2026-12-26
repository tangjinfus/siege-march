#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""去等级限制：生成 unit 组 maxlevel 放大后的 upgradedef.xml。

输入（只读）：
  - apk/assets/upgradedef.xml（原始 APK 解包副本，逐字节一致，禁止直接修改）
输出：
  - build/xml/upgradedef.xml（供 tools/build_apk.py 替换 APK 内同名条目）

规则：
  - 仅处理 <Upgrade type="unit"> 组内 16 个 <Item>（id 0..15，含 Arthur）：
    把 maxlevel 属性改写为 9999（原值须为 15 项 "10" + Arthur 1 项 "50"）；
  - building / stronghold 两组逐字节保持不变（basedef 仅 4 级、GUI 无判空，
    且非本次放开范围）；
  - 保持原始 CRLF 换行与 UTF-8 无 BOM 编码，仅替换 maxlevel 属性值。

脚本内置断言，任一失败即退出；重复运行结果一致。
"""

import hashlib
import os
import re
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
SRC = os.path.join(ROOT, "apk", "assets", "upgradedef.xml")
OUT_DIR = os.path.join(ROOT, "build", "xml")
OUT = os.path.join(OUT_DIR, "upgradedef.xml")
SRC_SHA256 = "47623e8f6f0d2d7b1334b19fcec29aca3b953a174365dcf8dd9f93bb538b184e"
NEW_MAXLEVEL = 9999
UNIT_ITEM_COUNT = 16
UNIT_ITEM_IDS = list(range(0, 16))
ARTHUR_ID = 15


def main():
    raw = open(SRC, "rb").read()
    sha = hashlib.sha256(raw).hexdigest()
    assert sha == SRC_SHA256, "原始 upgradedef.xml 哈希异常: " + sha
    assert raw.count(b"\r\n") == raw.count(b"\n"), "原始文件应全为 CRLF 换行"

    text = raw.decode("utf-8")
    m = re.search(r'(<Upgrade type="unit">\r\n)(.*?)(\t</Upgrade>\r\n)', text, re.S)
    assert m, "未找到 unit 组"
    head, body, tail = m.group(1), m.group(2), m.group(3)

    items = re.findall(r'<Item [^>]*/>', body)
    assert len(items) == UNIT_ITEM_COUNT, ("unit 组项数异常", len(items))
    ids = []
    new_items = []
    for item in items:
        idm = re.search(r'id="(\d+)"', item)
        mlm = re.search(r'maxlevel="(\d+)"', item)
        assert idm and mlm, "Item 缺少 id/maxlevel 属性: " + item
        iid = int(idm.group(1))
        old_ml = int(mlm.group(1))
        ids.append(iid)
        expect_old = 50 if iid == ARTHUR_ID else 10
        assert old_ml == expect_old, ("unit 项原 maxlevel 与预期不符", iid, old_ml)
        new_item = item[:mlm.start(1)] + str(NEW_MAXLEVEL) + item[mlm.end(1):]
        # 除 maxlevel 属性值外，该 Item 其余文本必须与原始完全一致
        assert new_item.replace('maxlevel="%d"' % NEW_MAXLEVEL, 'maxlevel="%d"' % old_ml) == item
        new_items.append(new_item)
    assert ids == UNIT_ITEM_IDS, ("unit 组 id 顺序异常", ids)

    # 用逐项替换重建 unit 组正文，保证其余字符（缩进/属性顺序/换行）不变
    new_body = body
    for old, new in zip(items, new_items):
        assert new_body.count(old) == 1, "Item 文本不唯一: " + old[:60]
        new_body = new_body.replace(old, new, 1)
    out_text = text[:m.start()] + head + new_body + tail + text[m.end():]
    out_raw = out_text.encode("utf-8")

    # 复核：行数、CRLF 数、非 unit 组逐字节一致、unit 组 16 项均为 9999
    assert out_raw.count(b"\r\n") == raw.count(b"\r\n") == 48
    assert out_raw.count(b"\n") == out_raw.count(b"\r\n")
    assert not out_raw.startswith(b"\xef\xbb\xbf"), "输出不得带 BOM"
    tail_orig = text[m.end():]
    assert out_text.endswith(tail_orig), "unit 组之后内容被改动"
    out_unit_items = re.findall(r'<Item [^>]*/>', new_body)
    assert len(out_unit_items) == UNIT_ITEM_COUNT
    for it in out_unit_items:
        assert re.search(r'maxlevel="%d"' % NEW_MAXLEVEL, it), "maxlevel 未改写: " + it[:80]
        assert 'maxlevel="10"' not in it and 'maxlevel="50"' not in it
    # 仅 16 处 maxlevel 值变化，长度差 = 16 * (4 - 2) 或含 Arthur 差
    old_vals = [10 if i != ARTHUR_ID else 50 for i in UNIT_ITEM_IDS]
    delta = sum(len(str(NEW_MAXLEVEL)) - len(str(v)) for v in old_vals)
    assert len(out_raw) == len(raw) + delta, (len(out_raw), len(raw), delta)

    os.makedirs(OUT_DIR, exist_ok=True)
    with open(OUT, "wb") as f:
        f.write(out_raw)
    # 回读核对
    back = open(OUT, "rb").read()
    assert back == out_raw, "回读与生成内容不一致"
    print("已生成 %s（%d 字节，sha256 %s）" % (
        os.path.relpath(OUT, ROOT), len(back), hashlib.sha256(back).hexdigest()))
    print("unit 组 16 项 maxlevel 10/50 -> %d；building/stronghold 组未改动" % NEW_MAXLEVEL)


if __name__ == "__main__":
    sys.exit(main())
