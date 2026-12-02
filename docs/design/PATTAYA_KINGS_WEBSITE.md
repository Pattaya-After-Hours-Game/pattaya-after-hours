# PattayaKings.com — landing page and browser game

Approved direction, 2 December 2026. Implementation is now in `website/` and
the single-threaded Web export. See [build/deployment notes](../../website/README.md)
and [verification](../TESTING.md#browser-game-and-website--2-december-2026).
The initial rebrand kept the holding page; the subsequent owner-authorised task
replaces it on the existing Cloudflare Pages project without a DNS move.

## Experience and content

The primary action is **Play in browser**, opening the full game at `/play/`.
Secondary **Download the game** scrolls to Android and desktop downloads. Progress
is local to the browser/device; there are no accounts or cloud saves in v1.

1. **Hero:** Pattaya Kings wordmark, existing Blue Hour environment and Anong.
   Headline: **From six stools to the whole street.** Supporting copy:
   “Rescue the Blue Hour with Anong. Keep the drinks cold, build your crew and
   turn one little bar into a whole street of questionable business plans.”
2. **Real gameplay:** current in-engine screenshots of serving, team management
   and street expansion. Explain attract → serve → profit → reinvest, using
   actual orders, stock and expenses. No staged crowds presented as live revenue.
3. **Meet your crew:** introduce Anong and discoverable staff with existing art
   and implemented talents. Hiring is random; do not imply named direct purchases.
4. **Growing chaos:** opening-week parties, street incidents, the festival and
   optional prestige seasons. Avoid promises based only on future story hooks.
5. **Downloads and FAQ:** verified published Android/desktop downloads, controls,
   browser storage limits, adult nightlife themes and the existing GitHub issue
   reporting route. Explain how the version control exports a debugging report.

Use the [brand assets](../../art/brand/README.md), plum `#100f1c`, cream `#fff0d4`,
gold `#ffcf83` and mint `#8ff5d8`. Reserve pink for neon accents. Use a readable
sans-serif body face at least 16px; the illustrated wordmark supplies the display
typography. Mobile sections stack naturally. Include visible focus, proper
headings, alt text, reduced-motion support and adequately sized touch controls.
No autoplay sound, invented reviews, download counts, accounts, analytics,
mailing list or backend. The social image is promotional artwork, not a screenshot.

## Static delivery and interfaces

Keep the landing page in a separate `website/` directory, excluded from native
game exports. Buildless HTML/CSS/JavaScript produces a portable `dist/site/`
directory. `/` contains the landing page; `/play/` contains the Godot export and
its custom shell. Use the existing apex HTTPS domain as the canonical origin;
redirect any www alias before the game loads so saves use one origin. The landing
page must not fetch `.wasm` or `.pck` files before the visitor chooses Play.

Add page title, description, canonical URL, favicon/touch icons and Open Graph
metadata using the supplied 1200×630 social image. Downloads point to verified
GitHub release assets. Retain the existing repository and technical filenames;
link labels say Pattaya Kings. Do not advertise an unpublished build as available.

## Browser port

- Add a **single-threaded Web preset** using the pinned Godot 4.7.2 templates,
  GDScript and Compatibility renderer. Export to `dist/site/play/index.html`.
  Keep Godot's generated filenames together; use a source custom HTML shell
  rather than modifying generated HTML. Do not change the engine version.
- Shell states: initial Play button, progress with downloaded/total bytes when
  available, ready canvas, and a recoverable failure with Retry and Downloads.
  Launch/audio and Fullscreen must follow a user gesture. Preserve Sound/Muted.
  On portrait phones show a rotate-for-landscape prompt without discarding state.
- Use browser-persistent `user://` storage. Explain that progress is specific to
  this browser/device and clearing site data can delete it. Detect unavailable
  persistence and show a clear session-only notice; do not claim cloud backup.
- Add a web branch in the existing report exporter using JavaScriptBridge's
  browser download API for the captured JSON. Preserve native report paths,
  pauses, cancellation behavior and prohibition on altering campaign state.
- Map browser visibility/page lifecycle events to one idempotent suspend/resume
  adapter. Persist before suspension when eligible, stop foreground simulation
  while hidden, then invoke the existing checkpointed AFK/offline path once on
  return. Never feed the entire hidden duration into a single live frame.
  Startup menus, practice and explicit decisions stay paused. The eight-hour cap
  and repeat-safe pending catch-up ownership remain in the existing model.
- Keep native update checks native-only. Exclude PWA/service-worker caching from
  v1 to avoid introducing another update/cache lifecycle. No cloud-save schema
  or gameplay changes are required.

## Build, hosting and acceptance

Add a web packaging command and CI artifact tied to the same tested game commit
and version as the native releases. Serve WebAssembly with `application/wasm`;
keep HTML revalidated and stage each complete build before an atomic switch.
Keep old versioned payloads available to already-open tabs. Never mix engine JS,
WASM and PCK from different releases. No DNS/hosting migration is planned.

Before deployment, establish the current hosting provider and upload/access
method; verify HTTPS, payload limits, MIME handling, compression, cache rules and
atomic deployment support against the actual exported package. These details
were not supplied during the rebrand and are a deployment prerequisite, not a
reason to replace the current host. Preserve a rollback copy of the holding page.

Run `tools/test.sh` for the port. Test the actual hosted-style export on desktop
Chrome, Firefox and Safari plus Android Chrome and iOS Safari: startup, touch,
audio, fullscreen where supported, saves across reloads and version updates,
storage unavailable, JSON downloads, failures/retries and repeated hide/show.
Exercise both AFK modes, pending catch-up reload, midnight/parties, startup menu
and explicit decisions. Ensure no duplicate money, time or contracts. Measure
first-load size/time and sustained memory on mobile; retain a download fallback
where the browser cannot run the game. Mark unavailable device/browser checks
unverified rather than treating an export as proof of playability.

Verify the landing page separately at narrow/desktop widths with keyboard and
reduced motion, and check every CTA/download link, metadata image and error state.
The browser-play CTA becomes public only after the browser build passes these
checks. Website publishing is a separate stage from the initial rebrand.

References: [Godot web exports](https://docs.godotengine.org/en/stable/tutorials/export/exporting_for_web.html)
and [project/save-path settings](https://docs.godotengine.org/en/stable/classes/class_projectsettings.html).


## Implemented hosting adaptation

The raw PCK is about 58 MiB and WASM 38 MiB, beyond Pages' 25 MiB file cap.
The portable release remains an ordinary static export. Cloudflare packaging
adds a small streaming Pages Function and 20 MiB pieces, compressing WASM to
about 10 MB. This is stateless delivery infrastructure, with no player-data
backend or R2 service. Actual hosted byte hashes, WASM MIME and cache headers
are checked against the portable release. Previous immutable deployment URLs
retain older content-hashed game builds for open tabs. No service worker is used.
