"""Generate a panel glyph atlas from vector fonts, without reading any image."""

import io
import json
import os
import re
import struct
from pathlib import Path

from project_paths import ROOT

FONT_ENTRY = "assets/feature_panel_cn_hd.fnt"
ATLAS_ENTRY = "assets/feature_panel_cn_hd.png"


def panel_characters():
    source = (ROOT / "src/feature_hook.c").read_text(encoding="utf-8")
    characters = set(chr(code) for code in range(32, 127))
    for value in re.findall(r'u8"((?:\\.|[^"\\])*)"', source):
        characters.update(json.loads('"' + value + '"'))
    return sorted(ord(char) for char in characters if 32 <= ord(char) <= 0xffff)


def font_payloads():
    from PIL import Image, ImageDraw, ImageFont

    font_path = Path(os.environ.get("FORTRESS_PANEL_FONT", r"C:\Windows\Fonts\simsun.ttc"))
    if not font_path.is_file():
        raise RuntimeError("Panel vector font unavailable; set FORTRESS_PANEL_FONT to a CJK font")
    font = ImageFont.truetype(str(font_path), 32)
    codes = panel_characters()
    width = 1024
    records, glyphs = [], []
    x = y = 2
    row_height = 0
    for code in codes:
        char = chr(code)
        box = font.getbbox(char, anchor="lt")
        glyph_width = max(1, box[2] - box[0] + 4)
        glyph_height = max(1, box[3] - box[1] + 4)
        if x + glyph_width + 2 > width:
            x = 2
            y += row_height + 2
            row_height = 0
        advance = max(1, round(font.getlength(char)))
        assert glyph_width < 128 and glyph_height < 128 and advance < 256
        records.append(struct.pack("<HhhBBbbBB", code, x, y, glyph_width,
                                   glyph_height, -2, -2, advance, 0))
        glyphs.append((x + 2 - box[0], y + 2, char))
        x += glyph_width + 2
        row_height = max(row_height, glyph_height)
    height = 1
    while height < y + row_height + 2:
        height *= 2
    atlas = Image.new("RGBA", (width, height), (0, 0, 0, 0))
    painter = ImageDraw.Draw(atlas)
    for x, y, char in glyphs:
        painter.text((x, y), char, font=font, anchor="lt", fill=(255, 255, 255, 255),
                     stroke_width=1, stroke_fill=(25, 19, 13, 220))
    encoded = io.BytesIO()
    atlas.save(encoded, format="PNG", optimize=False)
    metadata = struct.pack("<II", len(codes), 38) + b"".join(records)
    return {FONT_ENTRY: metadata, ATLAS_ENTRY: encoded.getvalue()}
