# PattayaKings.com

Portable HTML/CSS/JavaScript landing page and Godot 4.7.2 single-threaded Web
shell. The full game runs at `/play/`; the landing page never loads engine/data
payloads. No accounts, analytics, mailing list, database or cloud saves.

## Build and publish

- `tools/build-web.sh`: exports the pinned engine and creates `dist/site/` plus
  `dist/PattayaAfterHours-web.zip`. The native release workflow publishes this ZIP
  with the same tested commit/version as the APK and desktop builds.
- Serve `dist/site/` on any static HTTPS host with WebAssembly MIME support. The
  raw game package is approximately 58 MiB and the engine 38 MiB.
- Cloudflare Pages caps individual uploads at 25 MiB. `tools/package-cloudflare.py`
  produces `dist/cloudflare/`: the WASM is gzip-compressed to about 10 MB and the
  PCK split into 20 MiB pieces. A small Pages Function streams these through the
  normal engine URLs with backpressure, without duplicating the whole payload in
  worker memory. Native `pipeTo` transfers join the pieces through a
  `FixedLengthStream`; avoid per-chunk JavaScript, which can exhaust the Pages CPU
  allowance and truncate downloads. No R2 account, paid service purchase or separate origin is used.
  This transport uses Pages Functions request quotas; ordinary site assets stay static.
- `tools/deploy-cloudflare.sh preview` uses the existing Wrangler login (or an
  explicitly configured Cloudflare token) and existing project
  `farm-brb-pattaya-kings`. It packages and uploads an atomic preview.
- Run `python3 tools/test-web.py PREVIEW_URL` and browser checks. Then use
  `tools/deploy-cloudflare.sh main` to publish the same portable release. Deployment
  is explicit; native CI publishes the web ZIP but does not hold Cloudflare credentials.
- Before each deploy, the script checks the existing domain association and
  preserves prior build IDs mapped to their immutable Pages deployment URLs.
  Engine, data, worklets and player shell resources have one content-hashed path;
  old open tabs route directly to the earlier complete deployment. Do not delete
  historical Pages deployments that remain in `deployment-history.json`.
- HTML is revalidated. No service worker/PWA cache. `/play/` stays stable for local
  saves. The www site redirects to the apex before loading the game.
- Original holding-page rollback: `d914de9c-a2f5-459a-9cd3-9700fa39827a`, immutable
  URL `https://d914de9c.farm-brb-pattaya-kings.pages.dev`. Pages supports rollback
  without altering DNS; use its deployment dashboard/API if needed.

For local Cloudflare transport checks, run
`npx --yes wrangler@4.86.0 pages dev --port 8788` after packaging. Restart this
server after rebuilding because replacing the output directory can invalidate
its file watcher. `python3 tools/test-web.py` compares HTTP bytes with the raw
export, checks MIME/caching/HEAD and local links. Wrangler's compatibility date
is pinned to a runtime supported by that CLI. Its local state is ignored by Git.

## Browser behavior

The start button initiates loading; game controls retain Sound/Muted and the
shell offers user-triggered fullscreen. A portrait hint does not reset progress.
An IndexedDB write probe, persistent-storage request and Godot's own persistence
check expose blocked/evictable storage. Clearing site data can still remove saves.
The browser report branch downloads JSON; native save pickers are unchanged.

`web_lifecycle.gd` pauses the whole tree on visibility/pagehide events, discards
the first return frame and delegates eligible normal play to the existing AFK/
offline path once. Menu, creation, tutorial and explicit decisions stay paused;
prior pauses survive. The saved campaign schema and economy rules are unchanged.
The adapter is tested in the isolated game suite, including rapid duplicate events.

## Artwork and provenance

All art is existing game artwork; no new third-party images or fonts are used.
- `public/assets/logo.png`, `social.png`, favicon/touch icon: `art/brand/web/`;
  original generation prompts/receipts and source images remain in `art/brand/`.
- Blue Hour: `assets/art/beer-1.png`; Anong: `title-anong.png` and
  `portrait-anong.png`; Gabby/Daisy: their existing `portrait-*.png` files.
  Original character/environment provenance remains under `art/`.
- Serving/party screenshots: fresh `tests/preview_economy.gd` captures
  `economy-opening` and `party-live-scene` on 2 December 2026.
- Staff screenshot: fresh `tests/preview_staff_talents.gd`, `talents-onyx-card`.
- Expansion screenshot: fresh economy `finance-leases` capture.
These are actual engine-rendered test scenarios, not photographs or recorded
player sessions. Local verification results and unavailable device checks are
recorded in `docs/TESTING.md`.
