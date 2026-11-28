# Illustrated opening — 29 November 2026

Title-only Anong and Gabby artwork, generated with the user's existing local GTA
image-to-image API at `http://127.0.0.1:8093/gta/api`. Both jobs were private.
No custom prompts, seeds or workflow settings were sent; the server owns them.
The gameplay atlases, portraits, identities and animation frames are unchanged.

[View all six variants](variants.jpg).

## Sources and results

The supplied originals and their hash manifest are retained under `inputs/`.
`59.jpg` is Anong's idle pose; `58.jpg` is Gabby's red-dress tray pose. The uploaded
PNGs are lossless decodes of these JPEGs, not enlarged runtime atlas frames.
Each upload produced three full-resolution PNGs, retained under `results/` with
job IDs and SHA-256 hashes in its receipt. The downloaded ZIPs remain beside them
locally and are gitignored because they duplicate those PNGs. Private session
cookies and expiring signed download URLs are excluded in `private/`.

The first variant of each job was selected: it preserves the plain background,
pose, outfit and recognisable character while replacing the pixel treatment with
smooth inked shading. The coastal and neon-street variants remain source options.
A preliminary atlas-derived job is retained under `private/atlas-trial/`; it is
not used in the game.

## Runtime packing

Run `python3 art/intro-gta/prepare.py` (Pillow, NumPy, SciPy). It removes the
magenta backdrop, retains the main connected silhouette, applies a narrow edge
matte, and crops with transparent padding. The original downloads, including
studio marks, remain unedited. `cutouts.json` records source/output hashes and
crop bounds. Runtime assets are `assets/art/title-anong.png` and
`assets/art/title-gabby.png`; they are preloaded only by `title_screen.gd` and
rendered with linear filtering. They are not added to the gameplay art manifest.

The 3.6-second opening fades in Gabby with her tray while Anong enters on the
right, then slowly brings Anong closer as the title settles and the menu appears.
No generated-pose loop or character swap runs on the menu. Its presentation clock
survives Sound/confirmation redraws; campaign state and RNG remain paused.
