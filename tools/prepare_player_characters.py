#!/usr/bin/env python3
"""Pack the eight generated owner sheets; skin-only masks never recolour clothes.

Sources and exact prompts live in art/recipes/player-characters.json. Uses the
production alpha cutoff (160), nearest-neighbour resizing and four-pixel feet.
"""
import colorsys
import hashlib
import json
from pathlib import Path

from PIL import Image

ROOT = Path(__file__).resolve().parents[1]
RUNTIME = ROOT / 'assets/art'
CELL = (160, 192)


def skin_mask(image):
    mask = Image.new('RGBA', image.size)
    for y in range(image.height):
        for x in range(image.width):
            r, g, b, a = image.getpixel((x, y))
            h, s, v = colorsys.rgb_to_hsv(r / 255, g / 255, b / 255)
            # Generated wardrobe/hair use only cool hues. Exclude dark outlines,
            # red mouths, white eyes and the yellow beer with this narrow range.
            if a and .025 <= h <= .093 and s > .22 and r > 95 and r - b > 36:
                shade = 0 if v < .57 else 128 if v < .80 else 255
                mask.putpixel((x, y), (shade, shade, shade, 255))
    return mask


def main():
    manifest_path = RUNTIME / 'manifest.json'
    manifest = json.loads(manifest_path.read_text())
    recipes = json.loads((ROOT / 'art/recipes/player-characters.json').read_text())
    review = Image.new('RGBA', (640, 8 * 220), '#241d2e')
    packing = {}
    for row, item in enumerate(recipes):
        source = Image.open(ROOT / item['source']).convert('RGBA')
        source.putalpha(source.getchannel('A').point(lambda v: 255 if v >= 160 else 0))
        parts, cuts = [], []
        for i in range(4):
            x0, x1 = round(i * source.width / 4), round((i + 1) * source.width / 4)
            region = source.crop((x0, 0, x1, source.height))
            box = region.getbbox()
            if box is None:
                raise ValueError(f'Empty pose: {item["id"]} {i}')
            cuts.append([x0 + box[0], box[1], x0 + box[2], box[3]])
            parts.append(region.crop(box))
        scale = min(180 / max(p.height for p in parts), 150 / max(p.width for p in parts))
        atlas = Image.new('RGBA', (640, 192))
        for i, part in enumerate(parts):
            resized = part.resize((round(part.width * scale), round(part.height * scale)), Image.Resampling.NEAREST)
            atlas.alpha_composite(resized, (i * 160 + (160 - resized.width) // 2, 188 - resized.height))
        idle = atlas.crop((0, 0, 160, 192))
        box = idle.getbbox()
        # Bust crop: same identity as the scene, not a separately generated face.
        bust = idle.crop((box[0], box[1], box[2], box[1] + 54))
        portrait_scale = min(88 / bust.width, 88 / bust.height)
        bust = bust.resize((round(bust.width * portrait_scale), round(bust.height * portrait_scale)), Image.Resampling.NEAREST)
        portrait = Image.new('RGBA', (96, 96))
        portrait.alpha_composite(bust, ((96 - bust.width) // 2, (96 - bust.height) // 2))
        name = 'owner-' + item['id']
        for key, image in [(name, atlas), ('portrait-' + name, portrait)]:
            for suffix, packed in [('', image), ('-skin', skin_mask(image))]:
                path = RUNTIME / (key + suffix + '.png')
                packed.save(path)
                manifest[key + suffix] = {'file': 'res://assets/art/' + path.name, 'size': list(packed.size), 'sha256': hashlib.sha256(path.read_bytes()).hexdigest()}
        review.alpha_composite(atlas, (0, row * 220))
        packing[name] = {'source': item['source'], 'cuts': cuts, 'cell': [160, 192], 'frames': ['idle', 'serve', 'welcome', 'chat'], 'pivot': [80, 188]}
    manifest_path.write_text(json.dumps(manifest, indent=2, sort_keys=True) + '\n')
    (ROOT / 'art/recipes/player-packing.json').write_text(json.dumps(packing, indent=2) + '\n')
    review.convert('RGB').save(ROOT / 'art/player-pose-review.png')


if __name__ == '__main__':
    main()
