#!/usr/bin/env python3
"""Pack the buffalo festival source plate and six aligned sprite cells."""
from pathlib import Path

from PIL import Image, ImageDraw, ImageFilter, ImageOps

ROOT = Path(__file__).resolve().parents[1]
SOURCE = ROOT / "art/sources"
OUTPUT = ROOT / "assets/art"

with Image.open(SOURCE / "buffalo-track.png") as plate:
    plate.convert("RGB").resize((960, 320), Image.Resampling.LANCZOS).save(
        OUTPUT / "buffalo-track.png", optimize=True
    )

atlas = Image.new("RGBA", (384, 64))
with Image.open(SOURCE / "buffalo-runners.png") as reference:
    for frame in range(6):
        left, top = frame % 3 * 512, frame // 3 * 512
        cell = reference.crop((left, top, left + 512, top + 512)).convert("RGBA")
        # The generated alpha contains a translucent neutral matte. Remove the
        # light exterior while keeping enclosed cream cloth, eyes and horns.
        solid = Image.new("L", cell.size)
        solid.putdata([
            255 if max(r, g, b) < 235 and (min(r, g, b) < 129 or max(r, g, b) - min(r, g, b) > 58)
            else 0
            for r, g, b, _ in cell.getdata()
        ])
        solid = ImageOps.expand(solid.filter(ImageFilter.MaxFilter(3)), 1)
        ImageDraw.floodfill(solid, (0, 0), 127)
        mask = solid.point(lambda value: 0 if value == 127 else 255).crop((1, 1, 513, 513))
        cell.putalpha(mask)
        bounds = mask.getbbox()
        cell = cell.crop(bounds)
        # Preserve scale and the same muzzle anchor across all frames.
        cell = cell.resize(
            (round(cell.width * 0.116), round(cell.height * 0.116)),
            Image.Resampling.LANCZOS,
        )
        atlas.alpha_composite(cell, (frame * 64 + 61 - cell.width, 60 - cell.height))
atlas.save(OUTPUT / "buffalo-runners.png", optimize=True)
