# Pattaya Kings brand assets

Created 2 December 2026 with the built-in ImageGen tool. The wordmark follows the
approved neon crown direction: cream/gold block lettering, plum outlines and
restrained mint/pink edges. The illustrated title and existing pixel-art bar
informed the brief; characters and room plates were not repainted.

## Sources and reproducible packing

- [Wordmark master](sources/wordmark.png): transparent, two-line PATTAYA KINGS.
- [Crown/PK master](sources/monogram.png): transparent companion app mark.
- [Social master](sources/social.png): promotional illustration, **not gameplay**.
- [Receipt](receipt.json): exact prompts, reference relationship and built-in tool outputs.
- Style references retained before refreshing public screenshots:
  [former title](references/title-menu-before.png) and
  [former gameplay overview](references/blue-hour-before.png).

Run `godot --headless --path . --script tools/prepare_brand.gd` from the repository
to fit the masters to runtime/export sizes and update only their manifest entries.
The packer preserves transparency and aspect ratio for both marks. It produces:

| Use | Asset |
| --- | --- |
| Title/menu | `assets/art/pattaya-kings-logo.png`, 1200×448 |
| Game/app icon | `assets/art/icon.png`, 192×192 |
| Android adaptive | `assets/art/adaptive-{background,foreground}.png`, 432×432 |
| Website logo | [web/pattaya-kings-logo.png](web/pattaya-kings-logo.png) |
| Website favicon | [32px](web/icon-32.png), [48px](web/icon-48.png) |
| Website touch/app icons | [180px](web/icon-180.png), [192px](web/icon-192.png), [512px](web/icon-512.png) |
| Social preview | [web/social-1200x630.png](web/social-1200x630.png) |

The adaptive foreground is centered inside the circular Android safe area; its
background is opaque plum. The game logo has an accessible Pattaya Kings name.
The title retains its 3.6-second intro, skip inputs, native controls and cast.

`art/` is authoring-only and excluded from game exports. Website assets are ready
for the planned site, not deployed. The former icon master remains in
`art/sources/icon.png` as historical provenance; the general art packer no longer
overwrites these brand icons with it. Existing room/cast asset recipes remain
unchanged. Current promotional screenshots are rendered from the game, separately
from the generated social card.
