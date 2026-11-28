"""Pack title-only cutouts from reviewed local GTA results (never gameplay atlases)."""
from pathlib import Path
import hashlib
import json
import numpy as np
from PIL import Image, ImageFilter
from scipy import ndimage

ROOT = Path(__file__).resolve().parent
PROJECT = ROOT.parents[1]

def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()

def pack(name):
    source = ROOT / 'results' / f'{name}-original' / 'variant-1.png'
    im = Image.open(source).convert('RGB')
    rgb = np.asarray(im).astype(float)
    r, g, b = rgb.transpose(2, 0, 1)
    # The server's first look preserves the supplied magenta studio backdrop.
    # Reject that color, then retain the character's connected silhouette only.
    background = (r > 95) & (b > 95) & (g < r * .67) & (b > r * .7)
    labels, _ = ndimage.label(~background)
    sizes = np.bincount(labels.ravel()); sizes[0] = 0
    mask = labels == int(sizes.argmax())
    # A subpixel matte suppresses pink fringes when the illustration is reduced.
    mask = ndimage.binary_erosion(mask, iterations=1)
    alpha = Image.fromarray((mask * 255).astype('uint8')).filter(ImageFilter.GaussianBlur(.6))
    rgba = im.convert('RGBA'); rgba.putalpha(alpha)
    bounds = alpha.getbbox()
    crop = (max(0,bounds[0]-6), max(0,bounds[1]-6), min(im.width,bounds[2]+6), min(im.height,bounds[3]+6))
    rgba = rgba.crop(crop)
    destination = PROJECT / 'assets' / 'art' / f'title-{name}.png'
    rgba.save(destination, optimize=True)
    return {'input': str(source.relative_to(PROJECT)), 'source_sha256': sha(source), 'output': str(destination.relative_to(PROJECT)), 'output_sha256': sha(destination), 'size': list(rgba.size), 'source_crop': list(crop)}

if __name__ == '__main__':
    entries = [pack(name) for name in ['anong', 'gabby']]
    (ROOT / 'cutouts.json').write_text(json.dumps(entries, indent=2) + '\n')
    print(json.dumps(entries, indent=2))
