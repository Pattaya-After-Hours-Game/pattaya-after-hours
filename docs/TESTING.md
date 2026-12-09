# Testing and release checks

## Prestige controls — 7 December 2026

The complete isolated `tools/test.sh` suite passed, including the existing save,
UI, AFK and pacing checks. `tests/prestige_controls_check.gd` adds live warning →
active → finished transitions, prepared-event gating, adjacent reason/action
visibility, one-star eligibility with undeveloped venues, live objective rewards,
untimed rat status, and stale Review/final confirmation rejection.

Real mouse press/release crosses the normal automatic HUD refresh path while
checking button identity, focus and scroll. An additional isolated replay of the
supplied day-72 report completed 90 boundary-aligned pointer attempts without a
lost click; the pre-fix reproduction lost nine. This stress result is not an
estimate of normal user failure frequency.

`tests/preview_prestige.gd` through `tools/preview-art.sh` was inspected at 960×540
and an 844×390 requested window. Captures include warning, active, available,
blocked confirmation, successful confirmation, returning crew and legacy benefits.
The event explanation and action fit in the same visible panel.

The production Web export was exercised in an isolated Chrome profile with a
copy of the supplied day-72 report. Ordinary live ticks moved Songkran from warning
to active to finished while the panel stayed open. Real pointer input opened
Review and confirmed season two: one Legacy Star, one venue and all 29 colleagues
in the career roster. IndexedDB retained the eight-venue pre-prestige archive.
A fresh browser launch loaded season two, one star and 29 retained colleagues;
the in-game debug export confirmed that state while paused on the menu.
No original campaign or source report was modified. Physical mobile touch,
Safari and Firefox remain unverified.


## AFK two-hour limit — 2 December 2026

`afk_offline_check.gd` exercises the 7,200-second cap, one window across active
and suspended AFK, interrupted catch-up, saved deadline validation, and old
eight-hour checkpoints. It also checks the foreground pause and Resume
controls, one reminder per pause, and cancellation on return. The full
Godot 4.7.2 suite including the pacing checks passed.

The AFK catch-up and pause screens were previewed at 960×540 and 844×390. Android debug
and locally signed release APKs exported successfully with the notification
permission and receiver. An API 35 emulator with a 30-second QA window verified
the permission prompt, delivery after Android reclaimed the game's process,
and reopening from the notification. The production-duration build scheduled
the reminder at the two-hour deadline and canceled it on an early return.
Physical Android hardware remains unverified.

## Browser download delivery — 9 December 2026

Publishing v1.0.104 exposed truncated downloads on production: Cloudflare tail
reported `exceededCpu` in the per-chunk JavaScript stream. Native `pipeTo`
transfers through a `FixedLengthStream` now join the payload pieces with
backpressure and enforce the advertised total length. The hosted preview passed
`tools/test-web.py` and a fresh Chrome launch with an exported v1.0.104 debug
report, paused startup menu and no engine/page errors. A repeated integrity run
recorded successful worker outcomes with 0 ms WASM and 1 ms PCK CPU time.
This changes the hosting transport only; game data and saved campaigns are untouched.

## Browser game and website — 2 December 2026

The complete isolated `tools/test.sh` suite passed after the browser adapter,
report download branch and Web preset were added. The suite includes the old-name
save-directory upgrade, updater asset selection, campaign/settings safety and
all economy pacing checks. `web_lifecycle_check.gd` verifies menu reads, full-tree
suspension, duplicate hide/return, rapid hide/show/hide, existing AFK catch-up,
explicit decisions and preservation of an existing pause. `git diff --check`
and JavaScript syntax checks passed.

The single-threaded Godot 4.7.2 export loaded in Chrome through the actual local
Pages transport. New Game/owner creation, a real drink sale, stock reduction,
JSON report download (parsed successfully), saved progress after reload, Resume
availability and replacement-game confirmation were inspected. The fullscreen
request was declined by the automated browser; its fallback message worked.
Storage was available but not eviction-protected, and the dismissible notice
was shown. The toolbar no longer overlaps the game canvas.

`tools/test-web.py` passed against the local server and the hosted Cloudflare
preview: exact decoded WASM/PCK SHA-256 equality, WebAssembly MIME, immutable
payload caching, HEAD responses, local page/image links and no game preloading
from the landing page. All four advertised native download URLs returned 200.
Fresh engine screenshots cover serving, staff, expansion and a live party.
Desktop, 844×390 landscape and 390×844 responsive layouts were inspected in
Chrome. Browser saves are separate from native save locations.

Not verified on physical Android/iOS devices, Safari or Firefox in this session.
Actual audio output, mobile touch/keyboards, fullscreen success, browser-storage
denial and mobile memory pressure remain device/browser acceptance checks; an
export is not proof of those outcomes. Native exports remain distinct from
native-device playtests. See [deployment procedure](../website/README.md).

## Player character creation — 2 December 2026

The final combined `tools/test.sh` run completed with exit code 0 in 337.5 seconds,
including branding compatibility, gameplay/save/UI regressions and every pacing
suite. The final focused owner-profile run also returned zero failures. Rendered
previews and routed pointer/touch/Back/Escape checks passed at 960×540, 1280×720
and 844×390. All 48 appearances, the nine venue/stage layouts, populated prestige
counters, manual poses and closures were visually inspected. Runtime manifest
hashes/dimensions, local documentation links and `git diff --check` passed.

`player_profile_check.gd` covers Unicode and invalid names, malformed optional
schema-17 profiles, legacy saves, independent profile-save failure, failed
new-game rename/backup restoration, persistence through copies and prestige,
paused menu/editor/lifecycle handling, stale confirmations, normal opening
resources and free editing/cancellation. It checks action poses, failed service,
venue changes, closures, catch-up and practice restrictions. All 48 profile
combinations load; mask checks assert non-skin pixels are unchanged.

Updated boot/menu and pointer tests follow New Game → creator → replacement
warning, preserving the separate intro-skip and existing gameplay regressions.
`preview_player.gd` drives pointer/touch controls and Back/Escape, captures all
48 combinations, all nine venue/stage combinations, populated prestige counters,
four poses and closure. Run through `tools/preview-art.sh`; use
`PATTAYA_PREVIEW_RESOLUTION=1280x720` or `844x390` for other layouts.
Physical-device touch, software-keyboard and native desktop platform playtests
remain separate from routed engine input and rendered previews.

## Pattaya Kings branding — 2 December 2026

The full pinned Godot 4.7.2 `tools/test.sh` completed successfully, including
branding upgrade, gameplay/save/UI, Buffalo Derby and every pacing suite.
The original run included concurrent character-creation and UI-help work.
The isolated branding-only release candidate also passed the complete suite
with exit code 0 before publication. Unrelated local changes are excluded.

`tools/test-branding.sh` first creates a campaign, backup, pre-prestige archive
and muted settings in a disposable project named Pattaya After Hours. It then
boots Pattaya Kings against the same isolated data root and verifies the exact
same user path, Resume availability, cash/day, mute, accessible logo name,
unchanged file hashes and no campaign/RNG advance during menu time or intro skip.
Android/macOS identifiers and Windows updater filenames remain unchanged.

Rendered `tests/preview_title.gd` through `tools/preview-art.sh` at 960×540 and
844×390: inspected the illustrated intro, New Game, Resume, reset confirmation
and save-error states. Matching economy previews cover opening, Empire, festival
guidance/warning/completion; the longer festival name fits the event banner and
controls. The title still lasts 3.6 seconds and supports the existing skip inputs.
Current title/menu/Blue Hour promotional captures were refreshed.

Checked generated-master alpha, runtime/web image dimensions and Android's
circular adaptive-icon safe zone (foreground maximum radius 104.9px within the
132px safe radius). Inspected the 192px app icon and 32px favicon. Runtime
manifest hashes, local documentation links, shell syntax and `git diff --check`
passed. Exact prompts and source hashes live in the [brand pack](../art/brand/README.md).

This verifies Linux runtime save compatibility and desktop/landscape rendering.
Native Windows/macOS/physical Android upgrade playtests remain unverified.
The [website/browser-game plan](design/PATTAYA_KINGS_WEBSITE.md) is documentation
only; no browser export, browser support claim, hosting change or publication is
included. A successful source check is not a published release.

## AFK background continuation — 29 November 2026

`afk_offline_check.gd` compares 2,000 simulated away seconds against identical
foreground play, including midnight, a weekly celebration, rats, contract
renewal, fractional timers, FIFO stock, tips and ledgers. It also covers partial
save/reload, automatic nightly checkpoints, completed-claim reload, repeat and
backwards-clock claims, the complete eight-hour cap, interrupted capped claims,
malformed pending state, old saves, explicit decisions and practice. UI checks
exercise Resume, incremental progress, Android pause/resume, duplicate lifecycle
notifications and blocked debug export during catch-up. Fixtures use isolated
save directories; the new checks run in `tools/test.sh`.

A copy of the uploaded eight-venue day-13 report validated and completed an
8,831-second AFK simulation: day 13 → 24, cash ฿7,458,764 → ฿14,491,842.
Repeating the claim changed nothing and the result saved/reloaded successfully.
The synchronous headless run took about 32.4 seconds on this development machine;
mobile catch-up yields between batches and has no claimed device-time target.
The original attachment and personal campaign were not changed.

`PATTAYA_PREVIEW_SCRIPT=tests/preview_afk_catchup.gd tools/preview-art.sh`
captures start, halfway and resumed street. The 960×540 desktop and 844×390
landscape previews passed and were visually inspected. The focused model/UI
regressions passed. A debug APK on the Android 16/API-36 emulator was loaded
with a copy of the eight-venue report near midnight. Home suspended it on day 13
at 23:15; returning after 52 seconds caught up to day 14 at 00:07, with an actual
฿46,048 balance increase, no remaining work and a persisted AFK report. The
ordinary live UI resumed. Physical Android hardware remains unverified.

The full isolated Godot 4.7.2 `tools/test.sh` passed with zero failures, including
all pacing, party, opening-week and lease routes. Final focused catch-up checks,
local documentation links and `git diff --check` also passed. The release workflow
repeats verification and builds signed packages before publication.

## Downloadable debugging report — 29 November 2026

The version button now exports a dated `.json` file rather than copying text.
`debug_report_check.gd` covers complete file round trips, fixed capture-time
snapshots, repeated clicks/callbacks, cancellation, write errors, protected
campaign/settings paths, and both Android pause/resume callback orders. Export
preserves model state, RNG, campaign saves and prior pause state.

The updated `preview_debug_report.gd` drives version clicks and the filesystem
picker's Save button on the menu, live bar, Upgrades, district and Toybox; it
parses each resulting file and checks that gameplay resumes. Overlay touch and
Cancel also run through the real controls. Desktop and short landscape previews
passed at 960×540 and 844×390.

Built a debug APK using the pinned 4.7.2 templates and tested it in a fresh Android
16/API-36 emulator. The real system picker saved both menu and live-campaign
reports to Downloads; files were pulled back and parsed (8,516 and 9,498 bytes).
The native document URI remained intact, with no additional storage permission.
The menu export created no campaign save; the live save remained byte-identical
through an extended picker pause. Android Back cancelled a subsequent export
without creating a third file. The emulator's software GLES renderer exceeded
its shader uniform limit, so these checks used its host-GPU renderer. Physical
Android hardware and native Windows/macOS pickers remain unverified.

The isolated gameplay/save/UI check passed. Every suite in the local full wrapper
reported zero failures, including all pacing and lease routes; the wrapper ended
with SIGTERM after the final lease summary. Release CI repeats the complete
wrapper and must pass before publication. Documentation links and diff checks
are also checked before pushing.

## Copyable debugging report — 29 November 2026

`tests/debug_report_check.gd` exercises the version button and JSON export on
the startup menu and in play, including multiple venues, upgrades, fractional
timers, current RNG, practice identification and repeated copies. It verifies
that campaign state, RNG, save and backup files remain unchanged, and that
unavailable clipboards are reported honestly. It runs through `tools/test.sh`.

`PATTAYA_PREVIEW_SCRIPT=tests/preview_debug_report.gd tools/preview-art.sh`
tests actual viewport clicks and clipboard round trips, then captures the title,
live bar, Upgrades, district and Toybox before/after copying. Overlay touch events
also exercise the input interception needed above minigames. These passed at 960×540, 1280×720
and 844×390; the captured confirmation fits the footer. The preview restores
the previous clipboard and uses isolated save/config paths. Physical Android,
Windows and macOS clipboard behavior remains unverified.

The full isolated Godot 4.7.2 `tools/test.sh` passed, including every pacing and
lease suite. After the overlay input fix, the final isolated import and complete
gameplay/save/UI regression pass also passed. Local documentation links and
`git diff --check` passed. Source changes are not a published release.

## Staff sprite refresh — 29 November 2026

Verified the supplied 13 gameplay atlases: twelve four-pose staff sheets plus
Anong's sixteen directional walking poses. Dimensions and frame counts match
the previous release; all 64 cells have nonempty transparency bounds, no edge
clipping and the existing four-pixel foot baseline. Runtime manifest hashes and
the staff-pack atlas/source/portrait hashes match the files; the four restyled
recruit atlases are identical in the authoring pack and runtime directory.

Rendered every changed pose through the production `Art.frame` helper on light
and dark backgrounds using `tools/preview-art.sh`. Inspected staff-talent previews
and the economy runner's `gabby-*` / `staff-ready-*` states at 960×540 and
1280×720: real sales, hiring, all venue types, off duty, expired contracts,
renewal, closure and reload. No sprite mapping or clipping issue was found.

The full isolated Godot 4.7.2 `tools/test.sh` passed, including gameplay/save/UI
regressions and every pacing suite. Local documentation links and
`git diff --check` passed.

This change updates artwork and documentation only. Story, economy, saves,
portraits, entertainer sheets and animation indices retain their existing rules.
The original source sheets and historical preview images remain documented as
older outfits; regenerating those sources restores the older artwork.
Physical Android, Windows and macOS play remains unverified. Publication is
confirmed separately by the main release workflow.


## UI readability audit — 29 November 2026

Audited the opening/resume/reset menus, all five management tabs, drawer tops
and bottoms, Team hiring/roster/member/expired contracts, host settings, fridge
and recovery, upgrades and renovation, help, finance, tours, reports, events,
parties, night closure, practice/guided shifts, newspaper/supplier/offline
popups, district destinations, Godzilla, Cart Jam, Bed Race and Toybox controls.
The production art and economic model are unchanged.

The new `tests/preview_ui.gd` produced 53 states each at 960×540, 1280×720 and
844×390 landscape, with zero drawer horizontal-overflow or button-height
findings. The existing economy preview added 99 targeted captures; street
previews added 83 desktop and 61 phone event/tutorial/district/arcade captures.
Inspected screenshot contact sheets and full-size problem states, iterating on
contrast, wrapped messages, fixed control heights, money widths and disabled
property labels. [Before/after fridge comparison](ui-polish.png).

`ui_layout_check.gd` runs in the normal isolated suite. It checks read-only
navigation and RNG, complete street-update reading across refreshes, drawer
bounds, text-height/touch-target sizes, compact money through billions and
4.5:1 contrast for menu states and disabled property labels. The full isolated
`tools/test.sh` passed, including every pacing suite and all nine lease routes.
The final gameplay/UI regression and focused UI audit passed again after the
last visual fixes. All 17 newspaper variants were captured and inspected.
Desktop `tools/release.sh` exports, archive integrity and all SHA-256 checks
passed, including the Linux/AppImage smoke starts. The exported Linux game also
completed a graphical title/intro recording with isolated save/config paths.
Changed-document links and
`git diff --check` pass. Phone captures
exercise the existing aspect-preserving landscape viewport; they do not
establish physical Android touch, display cutouts, audio or platform play.


## Navy-event sailors — 28 November 2026

`tests/navy_guests_check.gd`, included in the normal suite, covers all three
venue types, real admissions and paid service, identical economic fields/RNG,
active and expired-event save round trips, invalid appearances, full/closed
venues, other audiences/events, opening/practice visits, offline claims and
read-only live animation. It also verifies the named poses and alternate walk
frames. The focused gameplay run, customer-art builder test and full `tools/test.sh`
passed, including every pacing suite. Linux, Windows and macOS exports, Linux
AppImage creation, isolated Linux startup and local package checksum checks
passed through `tools/release.sh`. Signed Android publication runs in CI.

Generated and inspected all 75 authored poses on light/dark backgrounds, plus
11 live states at both 960×540 and 1280×720 through
`PATTAYA_PREVIEW_SCRIPT=tests/preview_navy_guests.gd tools/preview-art.sh`.
These cover warnings, arrivals, orders, beer walks, drinking, pool, reload,
all venue types, event expiry and closure. A scoped atlas rebuild is
byte-identical; all pre-existing manifest/catalog entries remain unchanged.
[In-game preview](navy-visitors.png). Physical-device play remains unverified.


## Release and sync audit — 28 November 2026

Gameplay commit `97eaacb320445af632613b56bf3d8f4cb6a7c343` is integrated into
main and published as [v1.0.86](https://github.com/Pattaya-After-Hours-Game/pattaya-after-hours/releases/tag/v1.0.86).
The [campaign workflow](https://github.com/Pattaya-After-Hours-Game/pattaya-after-hours/actions/runs/46091732633)
and [release workflow](https://github.com/Pattaya-After-Hours-Game/pattaya-after-hours/actions/runs/46091732641)
both passed, including the full isolated suite and release export/signing checks.

Downloaded all five published packages and verified every entry in
`SHA256SUMS.txt`. The Linux, Windows and macOS ZIPs and Android APK also pass
archive integrity checks. The APK reports version `1.0.86`, version code `87`,
the existing `io.github.rknell.pattayaafterhours` package identity and the expected
release certificate SHA-256
`4a72524dbe76197f4c5122f0f99c6967f7c969ac978fcae37d48dbd6432827c0`.
The downloaded Linux executable and AppImage both start successfully in headless
mode using temporary save/config directories. Personal campaigns are untouched.

All fetched branch tips are ancestors of main; every secondary worktree is
clean and no pull request or issue is open. Earlier entries describing
uncommitted recovery work, failed intermediate integration or unpublished source
are historical, superseded by this combined release evidence.

These checks do not establish physical Android/Windows/macOS play, touch/audio
behavior or the enjoyment of a human first-week replay. Those remain unverified.
No gameplay or production assets changed during this audit.

## Contracts pause while away — 27 November 2026

All staff contracts now retain their remaining term during offline absence,
including Nida, off-duty staff and time beyond the eight-hour earnings cap.
Offline forecasts use saved eligibility throughout; already expired workers
stay expired. No migration restores time or grants free renewals. Live closed
hours and skipped nights still age contracts.

`staff_check.gd` covers unchanged terms, rotas, training and fractional service
deadlines across absence, repeated claims and save/reload, plus exact expiry
when live time resumes. `afk_check.gd` verifies absence cannot renew or age staff.

The complete pinned Godot 4.7.2 `tools/test.sh` suite passes in an isolated
checkout containing only this fix, including all pacing and lease routes.
The shared checkout passes gameplay/save/UI, baseline, promoter, automation,
celebration and club checks, but retains the previously documented recovery-work
cadence failure (balanced seed 291: 128s versus the 140s floor). Its lease routes
pass separately. Unfinished recovery changes are excluded from this fix.
Local Markdown links and `git diff --check` pass. Device play and release
publication remain unverified.

## Hidden Shotgun Easter egg — 27 November 2026

Removed the cooldown label and the “Everyone +5s patience” message. Only the
original ribs animation and “Shotgun BBQ!” shout/bubble remain visible.
The model's +5-second street bonus and saved 30-second cooldown are unchanged;
the ordinary action result also reveals only the shout. Removed discovery
instructions and mechanical spoilers from README, the player guide and cast prose.

The shared `tools/test.sh` run passed gameplay/save/UI/art, baseline pacing,
promoter, automation, celebration and club checks. Concurrent balance edits
failed the profit-cycle cadence bound (balanced seed 291: 128s median); the
wrapper was interrupted before lease checks. A snapshot containing only the
Shotgun changes passed the focused Shotgun tests, all 120 profit-cycle paired
scenarios/nine fresh campaigns, and all nine lease routes. The concurrent
changes remain untouched and need their own combined verification.

Ran `tests/preview_shotgun.gd` through the existing art preview runner. Inspected
active eating and early/last-second cooldown states in all three venue types
at 960×540 and 1280×720: no countdown or bonus label appears. Existing model
and pointer tests retain coverage of the hidden bonus, reload and cooldown.
Changed-document links and `git diff --check` pass. Device play and release
publication remain unverified. This supersedes the visible-feedback description
in the earlier patience-boost record.



## Shotgun patience boost — 27 November 2026

A successful click/tap now adds five seconds of patience to every current
street visitor and starts one shared 30-second foreground cooldown. The model
owns eligibility, the additive visit allowance and fractional saved deadline.
Legacy visits also extend their lifetime cap; modern drinking deadlines and
round plans remain intact. City presents the granted bonus and live countdown.
This supersedes the presentation-only behavior in the original Shotgun entry.

Verification on Godot 4.7.2:

- All gameplay/save/UI/art regression checks and pacing, promoter, automation,
  celebration, club and profit-cycle suites passed through `tools/test.sh`.
  The wrapper was interrupted during its final lease suite; that suite was
  rerun separately in the isolated Shotgun-only source snapshot.
- `shotgun_patience_check.gd` covers all current customers across two venues,
  multiple Shotguns sharing a cooldown, exact fractional boundaries, cumulative
  per-visit bonuses, no retroactive bonus for new arrivals, save/reload,
  legacy lifetime caps, real order expiry and malformed optional save fields.
  Exact model snapshots verify no extra stock, money, orders or RNG changes.
- Updated pointer tests cover mouse/touch, cooldown lockout after the eating
  animation ends, repeat clicks, mute, HUD retention and campaign reset.
  The focused tests passed both in the shared checkout and a snapshot containing
  only this change, preserving concurrent tour work.
- The existing art preview runner produced 21 states each at 960×540 and
  1280×720. Inspected the bonus bubble, early/last-second cooldown and ready
  state in all three venue types. Existing character art stays unchanged.
- Changed-document local links and `git diff --check` passed.

[Preview](shotgun.png). Device touch/play and release publication remain
unverified.


## Shotgun customer and ribs reaction — 27 November 2026

Shotgun joins through normal admissions as a saved optional cosmetic identity,
using the supplied photograph and the existing customer art style. A single
mouse click or real touch plays his 3.2-second ribs-eating animation, displays
“Shotgun BBQ!” and triggers an original synthetic shout through Sound / Muted.
Repeated input during the reaction does not restart it or overlap the voice.
Only his visual route pauses; normal orders, stock, money and visit/service
clocks keep their model behavior. Old visitors keep their original appearances.

Verified on Godot 4.7.2:

- `tools/test.sh` passed the full isolated gameplay/save/UI/art and pacing suites.
  The complete `tests/check.gd` regression runner passed again after adding the
  Shotgun checks and final animation timing.
- `tests/shotgun_check.gd` covers real admission, complete saved-visit round-trip,
  old appearance stability, single-click/touch input, emulated duplicate rejection,
  both rib poses, fixed feet, reaction expiry, HUD retention, campaign reset,
  muted playback and unchanged model/RNG. Shared catalog checks include Shotgun.
- `python3 tests/test_customer_art_build.py` passed. Only Shotgun's runtime PNG
  was built; existing character PNGs remain unchanged.
- `PATTAYA_PREVIEW_SCRIPT=tests/preview_shotgun.gd tools/preview-art.sh` produced
  15 captures each at 960×540 and 1280×720. Inspected idle, showing ribs, biting
  and post-reaction states across all three venue types, including bubble fit.
- `git diff --check` and changed-document local links passed.

[In-game preview](shotgun.png). The [art receipt](../art/recipes/customer-shotgun.json)
contains the exact built-in ImageGen prompt and synthetic-speech commands.
Android touch/device play, listening quality and Windows/macOS execution remain
unverified. Source verification does not confirm release publication.


## Continuous customer motion and individual templates — 27 November 2026

The real Serve path rebuilt City with the HUD, losing route/pose state and
placing actors directly at new destinations. The live room now survives HUD
redraws. `customer_continuity_check.gd` drives the actual enabled Serve button,
refreshes the UI repeatedly during 480 motion frames, and checks exact position
continuity, distance budgets, retained clocks, posture only after arrival,
management navigation, repeat orders, pool rerouting, known-venue re-entry and
bounded movement after a stalled frame. Full seated silhouettes, companions and
beer poses have twelve-pixel clearance in all nine room layouts.

Fifteen new generated sheets add 240 beer-carrying/rest/sip poses. A glass requires
a real paid drinking phase; empty orders keep empty hands. Catalog tests cover
named semantic lookup, all individual sheets, optional-pose fallback, walking
with a paid beer, lowering/sipping while seated and no extra sales or timer
changes. Existing capybara, sunglasses and kiss interactions remain covered.

Every customer owns an independent complete runtime atlas and definition.
`tests/test_customer_art_build.py` creates another person and adds a pose in a
temporary tree, proving unrelated PNG bytes and modification times remain
unchanged. A selected production rebuild also left the other fourteen PNGs
untouched with identical hashes. The full packer uses the same definitions.
A Linux resource-pack export was checked from outside the source checkout:
the exported runtime catalog and all fifteen atlases load successfully.

The isolated `tools/test.sh` suite passes gameplay/save/UI/art regressions and
all pacing suites. The final source also preserves the concurrent AFK update;
its combined checks pass. Target-device play remains unverified.

Visual review covers eighteen counter/seated states in all nine rooms at both
960×540 and 1280×720, all beer-pose identities on light/dark backgrounds, and a
360-frame 30fps clip using the real Serve callback with a HUD rebuild every
fifteen frames. Later floor-space refinements were recaptured at both sizes.
The video preserves 30fps; the GIF is sampled for a smaller review artifact.

```sh
python3 tests/test_customer_art_build.py
PATTAYA_PREVIEW_SCRIPT=tests/preview_customer_continuity.gd tools/preview-art.sh /tmp/pattaya-continuity
python3 tools/review_customer_continuity.py /tmp/pattaya-review --captures /tmp/pattaya-continuity
```

[Return walk video](customer-return.webm) · [GIF](customer-return.gif) ·
[Beer pose lineup](customer-beer-cast.png).
Sources, exact prompts and the [individual template guide](../art/characters/README.md)
are committed with the runtime assets. Source checks do not confirm release
publication.


## AFK mode — 27 November 2026

`tests/afk_check.gd` verifies exact incident prices, no duplicate payments after
reload, paid/unpaid Godzilla and festival outcomes, normal rat sweep plus final
stragglers, unaffordable rat closure, every preparation gate, all-venue staff
renewal, retained duty/training/deadlines, affordable retries and no new assets.
A 14,400-second live run crosses multiple nights and contract renewals without
input. Offline claims never pay incident or renewal fees. Optional schema-17
fields default off and reject malformed values.

UI checks cover saved-AFK startup pause, read-only Events navigation, visible
stop control, news/supplier/welcome-back suppression, ordinary popups after
switching off, and the tutorial explanation. The full isolated `tools/test.sh` suite passes with zero failures, including all
pacing/balance routes. The expanded regression run also passes. AFK off/on, prepared Godzilla, rat
stragglers and tutorial closeout have been inspected at 960×540 and 1280×720 via:

```sh
PATTAYA_PREVIEW_FILTER='afk-*' PATTAYA_PREVIEW_SCRIPT=tests/preview_economy.gd tools/preview-art.sh /tmp/pattaya-afk-preview
```

Device play remains unverified. Release publication is tracked by the workflow,
not inferred from the local source or previews.

## Illustrated title update — 29 November 2026

The local GTA image-to-image generator processed the supplied `59.jpg` (Anong)
and `58.jpg` (Gabby) privately, returning three variants each. All six downloaded
PNGs and both ZIP archives were retained; source/result hashes and a repeatable
cutout packer are in [the intro art record](../art/intro-gta/README.md).

The revised 3.6-second opening uses two dedicated title textures with linear
filtering, a slow Anong zoom and a soft lower portrait edge. Gameplay atlases are
unchanged by this update. `tools/preview-art.sh` with `tests/preview_title.gd`
produced 53 frames/states at each of 960×540 and 1280×720. Inspected the cast
reveal, intermediate transition, fresh/saved menus, Sound/Muted, reset warning,
long save summary and save-error text. Updated [menu](title-menu.png) and
[animation](title-intro.gif) are captured from the engine.

The combined checkout's complete `tools/test.sh` run passed on pinned Godot 4.7.2:
core regressions plus every pacing suite reported zero failures. This includes
mouse/touch/key skip protection, menu/RNG/save purity and Sound/confirmation
continuity. The completed shared run also includes the concurrent staff-art
alignment changes; the earlier duplicate intro run was interrupted after its
core checks passed. `git diff --check` is clean. Physical device input and audio
playback have not been retested.

## Animated title and splash — 27 November 2026

The complete isolated `tools/test.sh` passed on pinned Godot 4.7.2 with zero
failures, including every pacing suite. A subsequent combined regression pass
includes the concurrent AFK work and routed touch/key skip checks. The final
transition-timing refinement also passed the focused boot-menu suite.

`boot_menu_check.gd` covers the opening (originally 2.6 seconds), mouse/touch/key skipping,
focused New Game or Resume, saved summary, Cancel-first reset confirmation and
Sound without replaying the intro. The existing checks retain exact campaign,
RNG, primary save and backup purity while the menu animates, plus corruption
recovery, replacement and repeat-safe offline claims on Resume. Real routed
mouse, touch and Enter events in `art_interaction_check.gd` verify that skipping
cannot activate the underlying button. The combined regression suite also
passes with the concurrent AFK controls: saved AFK still does nothing at boot.

The isolated title preview produced 43 captures each at 960×540 and 1280×720:
continuous intro frames, fresh and saved menus, mute, reset confirmation, a long
day/money summary and a save error. Inspected transitions keep menu text hidden
until the moving title has settled. Original room/character art is reused.
[Title menu](title-menu.png) · [Animation](title-intro.gif).

```sh
PATTAYA_PREVIEW_SCRIPT=tests/preview_title.gd tools/preview-art.sh /tmp/pattaya-title
```

Device input/audio playback and release publication remain unverified.

## Walking cadence and button continuity — 27 November 2026

The animation fix follows the integrated customer social routines at `7745ea7`.
Regression checks exercise actual tab, Back, Sound and Serve handlers mid-walk,
preserving position, frame, route, reserved chairs, dwell and gesture clocks.
Serving can change a destination without teleporting the guest. New campaigns
discard old transient records. Walking cadence follows distance, remains stable
across frame rates and does not advance during stationary redraws. Outdoor
checks distinguish short/long street routes and the slower perspective walkers.

The isolated Godot 4.7.2 regression suite passes. The `tools/test.sh` process
completed regressions, baseline, promoter and automation pacing before ending
with signal 15. The four remaining balance suites then completed separately with
isolated data/configuration directories: zero failures across 60 celebration
pairs, 80 club scenarios, 120 profit-cycle pairs plus nine fresh campaigns, and
nine lease routes. Every suite in the wrapper passed across these runs; the
wrapper itself did not complete uninterrupted. Personal saves are untouched.

`preview_customer_routine.gd` now opens/closes Service and toggles Sound during
arrival, then invokes the actual Serve handler. Its 199 captures at each of
960×540 and 1280×720 cover all nine layouts, walking through button redraws,
seating, mingling, TV watching, pool and closure. Street activity previews at
both sizes and the economy runner's `staff-ready-*` captures also pass. Reviewed
sequential frames confirm continuity and slower gait; bartender sale feedback
still follows actual service. No production texture or save schema changes.
Device play and release publication remain unverified.

## Customer social routines — 27 November 2026

The full isolated `tools/test.sh` passed on Godot 4.7.2 with zero failures across
regressions and every pacing suite. The feature was rebased onto the concurrent
schema-17 shared-account update, preserving its model, tests and documentation;
the combined wrapper passed again. Final isolated regressions also passed after
the hosted-round placement and packed counter-line refinements.

`customer_routine_check.gd` exercises real counter orders, paid stock and sales,
returning to seats, reserving adjacent places for the duo, stable chairs after
reordering/departure, genuine partners, two-viewer limits, purchased-screen
ownership, repeat orders interrupting leisure, service during walks, active
pool/host priority, lone visitors, closure/departure cleanup, all nine layouts,
public floor queues, aisle routes and exact campaign/RNG purity through complete
social cycles. Existing service clocks, visits, save migrations and companion
pointer/touch reactions remain covered by the combined regression suite.

The fifteen new atlases add sixty nonempty padded poses with valid bounds,
manifest hashes and smaller seated proportions. Two scoped packing runs produced
identical hashes. Light/dark alpha-edge review and the full pose lineup preserve
all identities and companions. No existing production PNG was changed.

`preview_customer_routine.gd` produced 199 captures each at 960×540 and 1280×720:
counter, seated, mingling, TV watching, repeat orders and no-screen states in all
nine layouts; continuous arrival/return and actual paid-pool transitions; closure.
All nine room comparisons were reviewed at both sizes. The documentation clip
samples actual Godot captures and ends with seated/mingle/watch stills.

```sh
PATTAYA_PREVIEW_SCRIPT=tests/preview_customer_routine.gd tools/preview-art.sh /tmp/pattaya-routines
python3 tools/review_customer_routine.py /tmp/pattaya-routine-review /tmp/pattaya-routines
```

[Routine animation](customer-routines.gif) · [Activity comparison](customer-routines.png).
Exact built-in ImageGen prompts and receipts are in
[the art guide](../art/README.md#customer-social-routines--27-november-2026).
Device play and release publication remain unverified.


## One shared account and closing tips — 27 November 2026

This revision supersedes the separate-finance and local-tour-funding records
below. It was built on main after syncing the latest upstream commit `eb96a48`,
preserving the full customer animation cast. Verification uses pinned Godot 4.7.2
and isolated saves; personal campaigns were not used as fixtures.

The complete `tools/test.sh` passed with zero failures: gameplay/save/UI/art
regressions, nine baseline campaigns and six no-chat comparisons, twelve promoter
routes, twenty-one automation routes, sixty birthday pairs, eighty club scenarios,
120 profit-cycle paired scenarios plus nine fresh campaigns, and nine expansion
routes. The fresh-campaign suites total 66 runs.

The finance regressions cover one shared starting balance, exact-price purchases
without reserve gates, shared cross-venue receipts and costs, named cashbook
entries and reconciliation, lease prices without floats, schema-16 bank/till/
reserve conservation, earlier shared saves, and repeat-safe schema-17 reloads.
Existing paid inventory, staff deadlines, earned bonuses and offline limits
remain covered by the combined suite.

The UI regression closes an empty bar with a real earned ฿240 tip jar, buys six
drinks for ฿228 while shut, reopens with ฿12, and saves/reloads the resulting
money, stock and empty jar. Repeated closing, ordinary nightly settlement and
reload cannot duplicate tips. Closed venues stop running bills. An insufficient
jar still permits existing consignment recovery; a carried unpaid bill pauses
collection during cover and remains payable afterward.

The user explicitly accepted faster investment cadence with unchanged prices.
The stage-two active flagship median floor is now **140 seconds**, previously
150; the retained baseline measures a minimum of **146 seconds**. This changes
the acceptance target, not a game timer. Other milestone windows and exact
saving-gap ceilings remain unchanged. Pacing policies use actual closing tips,
stock purchases and existing consignment, with no money grants.

Measured fresh click-heavy/balanced baseline ranges (six campaigns):

| Measure | Actual elapsed time |
| --- | --- |
| First pool table | 13m42s–17m56s |
| Stage two | 28m47s–32m56s |
| Second property | 96m18s–110m04s |
| Stage three | 129m54s–141m49s |
| First-manager saving gap | 1m54s–3m12s |
| Longest between-investment gap | 27m25s–29m31s |

Eight finance/recovery previews were rendered through `tools/preview-art.sh` at
960×540 and 1280×720 and visually inspected: shared account, transactions,
upgrades, renovation, leases, marketing, empty fridge and counted tips.

```sh
PATTAYA_PREVIEW_SCRIPT=tests/preview_economy.gd PATTAYA_PREVIEW_FILTER='finance-*' tools/preview-art.sh /tmp/pattaya-shared-money
```

A local Linux debug export started successfully with isolated data/configuration.
Target-device play and release publication remain unverified. The local build
does not establish that release downloads contain these changes.

## Full customer animation cast — 27 November 2026

The complete isolated `tools/test.sh` passed on pinned Godot 4.7.2 with zero
failures, including all gameplay/save/UI/art regressions and pacing suites.
`customer_motion_check.gd` covers all fifteen catalog identities, real
model-driven action poses, stable floor positions after queue reordering,
interpolated arrival and pool movement, immediate service eligibility while
walking, closure and campaign reset, and complete campaign/RNG purity.
Existing companion pointer/touch reactions and charcoal save checks still pass.

Art integrity covers all forty-two new runtime atlases, all nonempty transparent
cells, bounds and manifest hashes. Street checks now exercise nineteen walker
identities plus both scooters and the car in front/rear views, with unchanged
activity limits and deterministic paths. Two scoped packing runs produced
identical hashes for every new atlas. Existing production PNGs remain unchanged.

`preview_customer_motion.gd` produced 83 views each at 960×540 and 1280×720:
bar actions across all three venue types, arrival and pool-walk sequences,
closure, district walking and bar depth traffic. Runtime sheets and alpha edges
were reviewed on light/dark backgrounds. Direction cycles share a body scale
within each row and normalize to the same adult height between directions.

```sh
PATTAYA_PREVIEW_SCRIPT=tests/preview_customer_motion.gd tools/preview-art.sh /tmp/pattaya-customer-motion
python3 tools/review_customer_motion.py /tmp/pattaya-customer-review
```

[Cast animation](customer-walks.gif) · [Arrival in the bar](customer-arrival.gif).
Built-in image generation prompts and source receipts are in
[the art guide](../art/README.md#full-customer-animation-cast--27-november-2026).
Target-device play remains unverified; these checks do not establish release
publication.


## Shared notification badges — 27 November 2026

Service upgrade counts, Events warnings and Tours counts/alerts use the same
`scripts/status_badge.gd` component. UI regressions check the common 21×21
logical size, shared component, distinct warning/alert fills and matching green
counts after a real tour booking. Existing badge navigation, visibility and
agreement-expiry checks still apply.

Focused in-engine previews cover green single/two-digit counts, yellow warnings
and red exclamation alerts at 960×540 and 1280×720:

```sh
PATTAYA_PREVIEW_SCRIPT=tests/preview_economy.gd PATTAYA_PREVIEW_FILTER='badges-*' tools/preview-art.sh /tmp/pattaya-badges
```

The full isolated `tools/test.sh` suite passed with zero failures. Both preview
sizes were visually reviewed. Target-device touch play remains unverified.

## Charcoal reference guest — 27 November 2026

The full isolated `tools/test.sh` suite passed on Godot 4.7.2, including pacing.
A final isolated regression run also passed against the concurrent tour edits.

`charcoal_guest_check.gd` covers ordinary admission, old-guest appearance,
model-driven idle/drinking/Chat/pool poses, independent scene/model clocks,
closure, pure reads and save/reload preservation of identity, quote, budget,
visit plan and RNG. Street checks cover all five walkers and both depth views;
art integrity checks include all 16 bar and twelve outdoor frames, alpha,
atlas bounds and manifest hashes. Scoped packing is deterministic and preserves
all previous runtime PNGs.

`preview_charcoal_guest.gd`, run through `tools/preview-art.sh`, covers four
bar poses in each venue type, district side walking and bar approach traffic.
The affected states were inspected at 960×540 and 1280×720. Device play remains
unverified. The exact prompt and built-in ImageGen receipt are in
[the art recipe](../art/recipes/customer-charcoal.json).

## Tour funding clarity — 27 November 2026

`tests/check.gd` checks a funded company bank cannot cover an empty local till,
insufficient till funds and guide refusal leave state unchanged, navigation is
pure, and one tap starts an agreement while charging only the selected till.
The ฿670 example leaves ฿525 after guide pay, with no bank transfer. Weekly costs
count pay once; the trading sample excludes it. Cancellation adds no charge or
refund. Legacy tour checks remain in the combined suite.

The `tour-funding-*` economy previews cover guides, a funded local route with an
empty bank, an active agreement after one tap and a local-cash shortfall.
Affected states were inspected at 960×540 and 1280×720. The complete isolated
`tools/test.sh` suite passed on Godot 4.7.2, including all pacing suites and the
concurrent charcoal-guest changes. Documentation links and `git diff --check`
pass. Target-device play remains unverified.

## Outdoor layers and animated traffic — 27 November 2026

The bar's front/rear follow-up adds 56 authored frames across four walkers,
two scooters and one car. Direction checks select native front rows on approach
and rear rows on departure, with no horizontal mirroring. All 14 identity/view
combinations are reachable; a single car also alternates direction. The district
continues to select its original side-profile assets. The final isolated
regression run passed after this direction change. All nine openings and motion
were reviewed at 960×540 and 1280×720; the existing staff-service preview was
recaptured. Original room and district sprite PNGs remain unchanged.

The complete isolated `tools/test.sh` passes on pinned Godot 4.7.2, including
all pacing suites. `street_activity_check.gd` covers all eight guest boundaries,
multi-venue aggregation, owner/temporary/raid/scheduled closures, late permission,
clock periods across midnight, atlas bounds, deterministic animated motion,
increasing pedestrian/scooter/car counts and read-only navigation/RNG.
It also checks travel facing and that increasing activity adds traffic without
teleporting existing actors. The final motion adjustment passed the isolated
regression suite again. Existing `staff-ready-*` economy previews were also
captured and reviewed for real service, readiness and closure.

Pixel checks cover all nine room shells: every pixel outside the outdoor mask
matches the original room exactly, every aperture pixel is transparent and the
cached source texture remains unchanged. The final beer bar's terrace uses its
own smaller mask. All existing source and runtime room PNG files remain unchanged.

`preview_street_activity.gd`, launched via `tools/preview-art.sh`, was reviewed at
960×540 and 1280×720. It captures eight district activity bands, closure/rain,
eight bar lighting periods, eight traffic levels, all nine room apertures and
24 animation frames for each view. Fixtures use actual admitted campaign guests
within venue capacity. [District comparison](street-activity.png),
[bar lighting](street-underlays.png), [bar motion](street-motion.gif) and
[district motion](district-motion.gif) show the resulting layers. Android device
and Windows/macOS execution remain unverified; no export is claimed as a device test.

## Linux AppImage packaging — 27 November 2026

The release script now produces `PattayaAfterHours-linux-x86_64.AppImage`
alongside the existing ZIP, adds it to `SHA256SUMS.txt`, and the main release
workflow uploads it. Pinned appimagetool/runtime downloads passed SHA-256
verification. The local Linux export packaged successfully (about 42 MB).
Isolated startup passed through FUSE, extraction mode, and a relocated AppRun
in a path containing spaces, without creating a campaign save. Desktop-entry
validation, included license comparison, shell syntax, documentation links and
`git diff --check` passed. No gameplay or save code changes are part of this work.

The full local desktop export stopped at missing Windows templates, after
successfully exporting Linux. CI installs the complete templates and verifies
all release checksums before publishing. These packaging checks do not establish
compatibility across Linux distributions or replace a graphical playtest.

## Separate finance and growth — 27 November 2026 (superseded)

The release gate remains the isolated `tools/test.sh` on pinned Godot 4.7.2,
including all existing balance suites. At that revision, acceptance windows were stage 2
28–45 minutes, second property 75–115, stage 3 110–210, manager-saving gap ≤21,
longest investment gap ≤38 and active profit-cycle median 2.5–5 minutes. Older
measurements and acceptance windows below are historical.

`finance_check.gd` verifies separate fresh balances, exact transfer conservation,
no invalid/foreign transfers, lease floats, atomic Fund & buy, stale-price
rejection, local insolvency, FIFO-margin bonuses and fractional carry, paid/free
pool, consignment repayment counted once, loyalty, all ten marketing tiers,
save conservation/reload, malformed finances, local offline credit and repeat
safety. Its four-venue ฿700k scenario funds three new renovations with no local
loyalty and verifies that marketing creates no sales. UI coverage checks the
funding control, custom-transfer controls and pure navigation.

All legacy regression fixtures now distinguish venue money from company funding.
Pre-schema-16 fixtures reconstruct their old shared wallet explicitly. Balance
policies deposit actual earned money for leases/preparations/marketing, hire into
new-property floats, and choose useful investments from forecast improvements.
They receive no extra starting cash. Rat-catching and Bo's overnight cleanup
from main `4cfc7e4` are included in the combined scenarios.

Fresh baseline active policies, seeds 11/72/291, measured:

| Milestone | Observed elapsed active play |
| --- | --- |
| First small investment | 2m37s–3m40s |
| First pool table | 13m00s–17m56s |
| Stage two | 29m03s–33m32s |
| First manager | 46m56s–51m52s |
| Second property | 96m41s–109m24s |
| Stage three | 131m53s–143m39s |
| Manager saving gap | 2m16s–3m20s |
| Longest investment gap | 19m35s–23m08s |

`finance-*` economy previews cover Cash & Bank, the rich-company upgrade list,
Ready-only renovation and per-venue marketing forecasts at 960×540 and 1280×720.
Production graphics are retained. The full isolated suite passed; the final
stock-return cashflow regression also passed. Active profit-cycle median
investment gaps were 164–196.5 seconds (2m44s–3m16.5s), within 2.5–5 minutes.
These checks are not an Android device playtest.

## Rat Plague

The street checks cover guests fleeing with and without the patrol, Bo
sweeping the full swarm down to six, clearing on the last catch, ongoing swarms
surviving reload, and overnight cleanup before and after midnight. The UI
check sends a mouse click and a touch through the viewport with Events open,
checks the counter, and uses the overnight action. The `event-10-*` previews
cover the warning, Dispatch, full swarm, patrol, stragglers and cleanup.

## Celebration notices — 27 November 2026

Celebration checks cover no day-five notice, **Tomorrow** on day six, **Today**
before noon, live details at opening, and the report after the 1am close. They
also cover opening via the overnight skip and keeping a separate street alert
visible during the celebration. The `party-*` economy previews cover these
states at 960 × 540 and 1280 × 720.

## Cobalt-shirt sunglasses — 27 November 2026

The art check covers raising the sunglasses, fitting them, wearing them, removing
them and repeating the loop. The `sunglasses-*` previews show each pose in the
Blue Hour at 960 × 540 and 1280 × 720. The nine original atlas cells and the
animated guest's lower body were checked for pixel-for-pixel alignment.

## Adaptive fridge art

The art checks compare the starter and consecutive fridge upgrades at all
three renovation stages for each venue type. The UI check buys each allowed
tier in Blue Hour, a second beer bar, a hostess bar and a gogo. It checks the
Upgrades drawer staying open with its filter and scroll position, the thumbnail,
the extra stock room and the saved cabinet on reload. The `fridge-upgrade-menu-*`
economy previews cover purchases in both All and Ready only views, followed by
manually closing the drawer to inspect the cabinet.
The 2 December 2026 menu fix passed `tools/test.sh` and these previews at
960×540 and 844×390. Physical-device touch testing remains unverified.
The `venue-fridge-*` economy previews show empty and full starter
and tier-two cabinets in all nine rooms. The `blue-hour-fridge-*` previews
also cover intermediate beer-bar tiers and the cold drawer.

## Demand-aware action refills — 27 November 2026

The isolated Godot 4.7.2 `tools/test.sh` suite passes. Action checks cover
grey refill progress without orders, an eligible Chat guest or a free seat,
and a live switch to green at the same refill progress when demand changes.
The `actions-*` economy previews were inspected at 960×540 and 1280×720.
The Linux export passed isolated startup and opened on the local desktop.

## Companion animations — 27 November 2026

The isolated `tools/test.sh` suite passes on Godot 4.7.2, including the
capybara frame sequence, mouse double-click, simulated touch tap, return to
idle, and unchanged order and campaign state. The `companion-*` art previews
were checked at 960×540 and 1280×720. The Linux export starts headless and
opens a desktop window. Physical touch-device play remains unverified.

## Upgrade blocker visibility — 27 November 2026

Synced through `860b56c`, retaining price ordering and live cash shortfalls.
`tools/test.sh` passes with zero failures across the gameplay/save/UI suite,
66 fresh campaigns, 60 celebration scenarios, 80 club scenarios and 120 paired
profit-cycle scenarios. Final isolated `tests/check.gd` passes after navigation
polish. No economy values or save fields changed.

Guidance checks cover a rich street with an unqualified new hostess venue,
selected-venue counts, Ready-only visibility, live progress while still locked,
exact renovation reserve, purchase-to-stage-three progress and final-stage
suppression. Navigation and display preserve the model and RNG. Existing price
sorting, locked training, pointer navigation and supplier-shortcut checks pass.

Five `renovation-*` economy previews were inspected at 960×540 and 1280×720:
local progress, Ready-only, help, renovation blockers and a one-baht reserve
shortfall. The renovation shortcut brings its explanation into view. Production
art is unchanged. Local doc links and `git diff --check` pass. Android/device
play remains unverified; the main release workflow builds and publishes packages.

## Combined release verification — 26 November 2026

The combined hosted-drinks / Daisy source was reconciled with simplified Service,
supplier specials and pinned Back navigation through `d2d40e8`. The full isolated
`tools/test.sh` run passed: gameplay/save/UI checks, 66 fresh campaigns, 60 paired
celebration scenarios, 80 club scenarios and 120 paired profit-cycle scenarios.
A final isolated `tests/check.gd` pass verifies the last Back integration and the
Good Company arrow opening Team. Daisy hire/rota/renewal and sponsored-drink
automation checks use the new Team navigation.

Regenerated seven hosted-drink and ten Daisy previews at 960×540. Inspected the
combined room, hire control and Team view; the final Team view includes the pinned
Back control. Earlier 1280×720 hosted previews remain documented below. Local
documentation links and `git diff --check` pass. The release workflow independently
repeats the full suite, exports all four platforms, smoke-tests Linux and verifies
the Android signing certificate and release checksums before publication. These
checks do not substitute for Android, Windows or macOS device play.

## Hosted drinks / Good Company — 26 November 2026

Started from synced main `7c28019`, preserving concurrent Daisy roster/art work.
Godot 4.7.2 `tools/test.sh` passes the combined gameplay/save/UI/art checks, 66
fresh campaigns, 60 celebration scenarios, 80 club scenarios and 120 paired
profit-cycle scenarios. A final isolated regression run passed after UI polish,
fractional-hosting and duplicate-order save checks; focused hosted-model checks
also pass after the zero-sized service guard.

`hosted_drinks_check.gd` covers pure topic/price offers, one real sponsor per round,
stock and entertainment-budget settlement, no extra visit tips/personal rounds,
unchanged accepted quotes, normal bartender clocks, fractional paid-round reload,
bounded stockouts/timeouts, once-only Buzz, finite shared traffic, automation
priority/toggles, booking conflicts, offline exclusion, closure and schema-14
migration. Actual HUD invitation, Serve and automation purchase are exercised.

Seven `hosted-*` economy states were reviewed at 960×540 and 1280×720: matching,
waiting, paid company, Buzz, Service, upgrades and closure. Final small-meter
polish was recaptured at 960×540. Existing production art is retained, alongside
the separate Daisy addition. Local links and `git diff --check` pass.

Thirty controlled ten-minute scenarios compare ten identical seeds for each
policy, with a stage-three hostess bar, three hosts, one twice-trained bartender,
stock delivery, owner auto-serve and auto-barfines. The other venue is closed and
random events are suppressed equally. Starting setup purchases are excluded;
these are operating comparisons, not fresh-campaign pacing or guaranteed returns.

| Policy | Total net cashflow | Hosted sales | Hosted receipts | Service misses |
| --- | ---: | ---: | ---: | ---: |
| Barfines only | ฿72,708 | 0 | ฿0 | 37 |
| Also auto-host | ฿79,492 | 175 | ฿35,620 | 64 |
| Also train each host once | ฿96,302 | 188 | ฿45,320 | 86 |

Extra company improves aggregate net by about 9%; adding training reaches about
32% over barfines alone, but increases service pressure. Every scenario keeps
sales bounded by orders and arrivals bounded by offered traffic. Device play,
long-run human balance/retention and publication remain unverified.

## Daisy verification — 26 November 2026

Godot 4.7.2 `tools/test.sh` completed with zero failures in the shared checkout.
An additional isolated `tests/check.gd` run passed after the concurrent hosted-drink
checks joined the runner. Daisy regressions cover venue/affordability gates,
paid hiring, one street-wide roster place, coexistence with Gabby, no bartender
sales or bonus, rota attraction, host training, actual booking fees, save/load,
retained return deadlines and the visible hire/renewal controls.

`PATTAYA_PREVIEW_SCRIPT=tests/preview_daisy.gd tools/preview-art.sh` produced ten
960×540 captures, visually reviewed for hiring, roster, all three hostess stages,
off-duty/away/closed states, expiry and renewal. The hire view was recaptured to
include its button. Atlas and portrait were inspected directly. All 79 pre-existing
runtime manifest entries remain identical; only Daisy's atlas and portrait were
added. Local documentation links and `git diff --check` pass. Device play and
release publication were not performed for this addition. These checks cover the
checkout at verification time; further concurrent changes need their own checks.

## Lease ladder and Hostess Bar verification — 26 November 2026

Godot 4.7.2 `tools/test.sh` passes with zero failures on the isolated pricing
branch and again after merging host/HUD checkpoint `ef17ddc`: gameplay/save/UI
checks, 66 fresh campaigns and the existing 60 party,
80 club and 120 profit-cycle scenarios. New lease tests verify the inherited-bar
exemption, non-compounding repeat prices, exact reserve boundaries, actual
payment, rotating offers, reload preservation and stage-one manager gating.

Across three matched balanced seeds, second-property opening takes 84.2–92.2
minutes for beer bars, 92.5–103.5 for hostess bars and 129.8–139.3 for gogos.
Their first stage-three flagship takes 123.6–134.3, 129.9–142.8 and 165.4–175.6
minutes respectively. All remain solvent and demand-limited. The cheaper beer
route is intentionally useful; stage-two managers still need earned venue
progress, and later story chapters still require a mixed street. No manager
income, renovation price or existing pacing criterion changed.

The baseline active hostess route reaches property two in 92.5–103.5 minutes
and stage three in 129.9–142.8, with longest investment gaps 33.9–36.2 minutes.
Empire previews at 960×540 and 1280×720 cover the three leases, repeat surcharge,
shortfall and an explicit retiring-owner offer. No production assets were replaced.
The final UI regression rerun also verifies live affordability and offer expiry
without reopening Empire. Combined previews include the Hostess room/badge and
the preserved portrait HUD. Device play and full-festival balancing remain
unverified; source verification is separate from publication.

This document separates automated checks, visual review and platform testing.
It is a handover checklist, not a claim that every platform has been played.

## Bar-fine controls verification — 26 November 2026

Synced main to `654a60b` before implementation and restored the local bartender
HUD without conflicts. Godot 4.7.2 `tools/test.sh` passes with zero failures:
gameplay/save/UI/art regressions, 57 fresh campaigns, 60 celebration scenarios,
80 club scenarios and 120 paired profit-cycle scenarios. This includes the
pulled Soi Dispatch events and both full-screen event minigames.

`bar_fine_check.gd` verifies real affordable requests, consent, a once-only ฿500
base receipt, appeal loss, no fabricated drink/tip receipts, exact fractional
thirty-second returns, report boundaries, save/reload and schema-13 migration.
It also checks stage/reserve limits, ฿750/1,000 trained fees, increased expected
customer share without increased street traffic, retained skills, rota/expiry/
rehire, offline exclusion, auto-accept/toggle behavior, malformed save rejection,
visible UI acceptance and independent returns for the bed-race runner.

Nine `barfine-*` economy previews at 960×540 and 1280×720 cover acceptance,
absence, return, Service, upgrades, automation, a full host roster and closure.
Existing production portraits and room art are retained. Documentation links and
`git diff --check` pass. Changes are local and unpublished; Android/touch-device
playtesting and long-run player balance feedback remain unverified.

## Bartender HUD verification — 26 November 2026

The top-right portrait list replaces the old aggregate indicator. UI regressions
cover six bartenders with Nida excluded, Gabby's portrait, fractional recovery,
training during an existing cooldown, off-duty/expired states, the shared bonus
jar, pure rendering and navigation to Service without campaign changes.

The isolated Godot 4.7.2 `tools/test.sh` suite passes, including gameplay, saves,
UI/art and all pacing scenarios. Economy previews were inspected at 960×540 for
recovery, readiness, six-person scrolling and closure, and at 1280×720 for the
full roster. Existing production portraits are retained. Documentation links and
`git diff --check` pass. Android/touch-device playtesting and publication of this
working-tree update remain unverified.

## Profit-cycle verification — 26 November 2026

Main integration includes `codex/profit-cycle` (`b48b427`) and the separate Gabby
checkpoint `1a23e49`, based on `cc30403`. Source and release status are distinct.

Gameplay/save/UI regressions pass, including variable visit plans, final-drink
occupancy, happy one-drink departures, budget/stock limits, pool completion and
bounded waiting, locked tiers, paid upgrades, preserved cooldowns, schema-13 and
legacy visits, malformed tiers and read-only profit/visit views. Existing Gabby,
nightly tips, commission-free Nida and thirty-second pool checks remain included.

All promoter, automation, celebration and Regulars Club suites pass separately.
The new 120 paired bottleneck scenarios pass: ten seeds × four bottlenecks ×
three choices, each trading for 600 seconds. Total operating contribution:

| Bottleneck | Baseline | Matching purchase | Unrelated purchase |
| --- | ---: | ---: | ---: |
| Seats | ฿27,632 | ฿36,608 | ฿29,084 |
| Drinking turnover | ฿27,632 | ฿34,980 | ฿29,084 |
| Service | ฿14,300 | ฿19,756 | ฿14,300 |
| Appeal | ฿27,764 | ฿38,984 | ฿27,764 |

These are paired test businesses, not fresh-game earnings or guaranteed returns;
purchase prices are excluded from operating contribution. No scenario bypasses
orders, stock, cash or shared visitor supply.

Fresh active routes across three seeds each:

| Measure | Original baseline policy | New profit-cycle policy |
| --- | ---: | ---: |
| First purchase | 2.6–3.7 min | 2.6–3.7 min |
| First pool | 13.0–17.9 | 13.0–17.9 |
| Stage two | 27.9–33.3 | 27.9–33.3 |
| First manager | 71.7–81.9 | 80.0–87.3 |
| Second property | 86.7–95.8 | 92.1–101.9 |
| Stage three | 121.8–132.3 | 118.9–129.7 |
| Saving gap before manager | 15.3–20.9 | 3.2–9.8 |
| Longest gap between investments | 32.5–35.4 | 24.3–25.4 |

The new policy reinvests more before management, so it reaches management later
but has useful purchases during the wait. Its stage-two flagship purchase median
is **160–189 seconds** (2m40s–3m09s). All gaps are printed, including occasional
5–11-minute gaps and much longer late idle-route gaps. Mostly-idle routes remain
slower and solvent; their cadence is not held to the active-player target.

**Confirmed acceptance:** the user confirmed keeping prices and accepting stage
two from 28 minutes and an active flagship purchase median of 150–300 seconds.
This explicitly resolves the two earlier stage-two lower-bound failures (1676s
and 1769s, compared at nearest-minute precision) and five cadence medians below
180s. Other targets remain unchanged. The complete Godot 4.7.2 `tools/test.sh` wrapper passes with zero failures:
gameplay/save/UI regressions, 57 fresh campaigns, 60 celebration scenarios, 80
club scenarios and 120 profit-cycle scenarios. Prior failures are retained here
as the reason for this agreed change.

Production-art previews at 960×540 and 1280×720 cover locked/unlocked tiers,
waiting/drinking/finishing-pool details, customer profit and 32/34-person capacity.
Linux, Windows and macOS exports and isolated Linux startup were checked locally.
Android device play, Windows/macOS execution, human retention and a published
release of this feature remain unverified. Previous dated records below are
historical and do not replace this feature's combined verification.

## Gabby verification — 26 November 2026

Godot 4.7.2 `tools/test.sh` passes the combined gameplay/save/UI/art suite,
48 fresh campaigns, 60 celebration scenarios and 80 stage-two scenarios.
Additional isolated regression/UI checks pass for Gabby's paid hiring, named
rota and renewal controls, actual-service tips, stacking with matched drinks,
repeat rounds, stockouts, empty queues, offline exclusion, saved identity and
training, retained deadlines, and once-nightly payment across reloads.

Nine `gabby-*` economy previews at 960×540 cover hiring, roster, the three venue
types, actual serving, the tip jar, off duty and expiry/renewal. Packed sprites
were inspected against light/dark backgrounds and the portrait in the production
UI. Existing worker artwork is preserved. Device playtesting and Gabby-specific
full-campaign pacing remain unverified; existing baseline routes do not hire her.
This is local source verification, not a release publication receipt.

## Current commission/pool verification — 26 November 2026

The isolated Godot 4.7.2 wrapper passes gameplay/save/UI regressions, 48 fresh
campaigns, 60 paired celebration scenarios and 80 stage-two income scenarios.
Promoter checks cover commission-free ordinary/premium/Happy Hour/offline sales,
old quoted orders and fractional carry, retained historical payments, no refunds,
repeat claims, unchanged contracts and renewal. Pool checks require thirty-second
paid and free games, once-only ฿50 settlement, saved timers, and free-game identity
after a promotion ends. A legacy 45-second game reloads and completes without a
second fee. New games and forecast throughput use thirty seconds.

Active baseline runs reach stage two in 29.9–32.9 minutes, management in
70.5–73.2, property two in 86.2–89.0 and stage three in 121.2–126.1. Nearest-minute
milestone comparisons remain unchanged. The manager-saving gap is 17.4–20.48
minutes; the user explicitly approved a **21-minute** ceiling instead of 20,
keeping all prices unchanged. The longest investment gap remains 31.9–34.9
minutes, below the unchanged exact 38-minute ceiling. No unrelated price or
progression-gate adjustment was made to accommodate the shorter pool timer.

The Nida hire forecast/contract and active pool presentation were inspected at
960×540 against production artwork: no 10% fee on the hire controls, and a new
paid pool game showing 29 seconds after one tick. Android device play remains
unverified. Prior measurements below describe their respective source versions.

## Previous stage-two income verification — 26 November 2026

Godot 4.7.2 `tools/test.sh` passes gameplay/save/UI regressions, **48 fresh
campaigns**, **60 paired celebration scenarios** and **80 stage-two scenarios**.
The latter compare club tiers across ten matched seeds, music/training options
and service-limited controls. The fresh routes add club-first and the combined
stage-two purchases to the existing baseline, promoter and automation policies.

`regulars_club_check.gd` covers local gates, exact purchase reserves, no retroactive
visit rewards, real third-drink settlement, birthday cap, finite budgets,
stockouts, repeat-safe offline projection, schema-eleven migration, saved
membership/music/training, retained cooldowns through rehire, and actual advanced
staff service. UI checks buy club level one from a ฿2,611 till, then purchase
better sound and advanced training through the actual Upgrades drawer.

| Baseline active milestone | Three seeds, click-heavy and balanced |
| --- | ---: |
| First purchase | 2.5–3.6 min |
| First pool table | 13.8–16.4 min |
| Stage two | 31.7–33.7 min |
| First manager | 69.9–73.7 min |
| Second property | 86.0–89.8 min |
| Stage three | 121.4–126.1 min |
| Saving specifically for first manager | 16.5–19.5 min |
| Longest gap between investments | 33.0–34.2 min |

The full stage-two bundle reaches management in 85.6–87.8 minutes, the second
property in 100.8–103.0 and stage three in 133.7–136.6. Buying every optional
upgrade costs time; the baseline does not buy them all. Both routes finish
solvent with bounded traffic and sales no greater than orders. Current targets
are 30–45 / 75–115 / 110–210 minutes for stage two/property two/stage three,
with exact 20/38-minute saving-gap ceilings. This intentionally supersedes the
previous longer curve in response to the day-eight player report.

Matched day-eight contribution rises from ฿38,486 to ฿51,912 across ten
600-second runs at club level zero versus three: about 35%, or ฿2.24/sec.
Music and training benefits depend on the bottleneck; the
[design note](design/STAGE_TWO_INCOME.md) records separate results and costs.
These estimates exclude purchase fees and do not guarantee human play outcomes.

Four `club-*` states rendered at **960×540 and 1280×720** show the affordable
club offer, next tier, better sound and advanced training against the production
art. New purchase controls are exercised in the UI suite. No production assets
were replaced. Android device play, Windows/macOS execution and full-festival
pacing remain unverified; CI exports are not device playtests.

## Previous venue-price verification — 26 November 2026

`tools/test.sh` passes on Godot 4.7.2: gameplay/save/UI regressions, 42 fresh
campaigns and sixty paired celebration scenarios. Existing minute-based targets remain; comparisons now round to the
nearest minute. The integrated run’s 129m51s stage-three result meets the
130-minute target; exact raw times remain reported. Saving gaps remain exact. The added `drink_prices_check.gd` settles real ฿80/100/120 orders,
checks renovation/premium/Happy Hour rules, then loads an old ฿55 waiting quote
and mixed ฿6/14 inventory: both settle at their recorded values without revaluing
cash, budgets or stock. Updated boundary tests cover ฿228 six-packs and
฿432 bulk packs, supplier reserves, commission carry and three-sale recovery.

Baseline active timings across three seeds and two play styles:

| Milestone | Time |
| --- | ---: |
| First small purchase | 2.5–3.6 min |
| Pool table | 13.8–16.4 min |
| Beer-bar stage two | 31.7–33.7 min |
| First manager | 78.9–83.1 min |
| Second property | 93.4–98.0 min |
| First stage three | 129.85–136.1 min |

The manager-saving gap is 25.4–28.9 minutes and the longest between-investment
gap 32.9–34.7, within the existing 30/38-minute ceilings. All alternate purchase
routes and mostly-idle policies finish solvent. Celebration comparison inventory
valuation now uses the current stock cost rather than the former fixed ฿14;
the focused suite and then the full integrated suite are rerun after correcting
its reporting formula. Integration includes main through `6003191`, preserving
the drink inventory, tutorial, bonus tips, upgrade UI and mobile controls.

Three `prices-*` previews at 960 × 540 verify the prices and delivery control
against each production interior; the gogo state is also inspected at 1280 × 720.
Pricing changes preserve Ryan’s merged production artwork and UI. Android device play and full-festival pacing
remain unverified; these tests establish the opening-arc balance and settlement.

## Previous nightly tips and recovery verification — 26 November 2026

Godot 4.7.2 `tools/test.sh` passes all gameplay/save/UI regressions, 42 fresh
campaigns and sixty paired celebration scenarios. `tips_check.gd` covers real
first-sale visit counting, repeated drinks, no-order/stockout calls, staff and
owner automation, separate commission/accounting, late multi-venue closure,
Stay/reload/skip repeat safety, schema-ten migration, malformed saves and offline
exclusion. Its UI test clicks the recovery button in the reported ฿39/zero-stock
state. Two regular beer sales repay Bo and leave ฿121; a normal six-pack then
costs ฿84. Bulk supplier recovery uses the current pack's affordability.

Baseline active results: stage two 31.6–34.0 minutes, second property 93.8–98.0,
first stage three 130.7–135.9. The active stage-three lower acceptance bound is
explicitly relaxed from 135 to 130 minutes for earned tips; all other bounds are
unchanged. Earlier tables below are historical, before tips.

Five `tips-*` economy previews at 960 × 540 and 1280 × 720 show the stockout,
consignment delivery, pending jar, closing payout and prep report. The actual
customer art, stock count, till and cancellation control remain visible. No
production artwork changed. Device play and human retention feedback remain
unverified; automated exports do not establish either.

## Previous automatic night-prep verification — 26 November 2026

`tools/test.sh` passes gameplay/save/UI regressions, 42 fresh campaigns and sixty
paired party scenarios on Godot 4.7.2. Existing pacing bounds are unchanged.
`night_prep_check.gd` verifies fifteen full seconds, cancellation on the final
second, continued cleaning, no overnight revenue/stock purchase/extra date,
manual skip, active/cancelled reloads, offline exclusion, hidden-control pause,
late venue/flood guards, daytime closure, schema-nine migration and malformed
schema-ten rejection. Existing cleaning fixtures now explicitly cancel automatic
advancement when testing prolonged manual prep. The UI test clicks the visible
street cancellation button and checks the saved model outcome.

Four `night-prep-*` economy previews at 960 × 540 cover the countdown, last second
with Service open, cancelled clean prep and noon. The last-second state is also
checked at 1280 × 720. No production assets changed. Android device play remains
unverified; export success is separate from device testing.

## Previous opening-arc balance verification — 26 November 2026

Godot 4.7.2 `tools/test.sh` passes all regressions, 42 fresh campaigns and sixty
paired celebration scenarios. Before/after baseline runs compare against v1.0.19
(`e644c55`) with the same seeds/policies. First renovation stays at 33.6–36.8
minutes; the second property moves from 117.7–122.2 to 102.2–104.7, and stage three
from 166.9–172.4 to 142.5–144.1. Mostly-idle stage three is 178.9–184.5 minutes.

The revised active criteria are explicit: stage two 30–45 minutes, second property
90–125, stage three 135–240, first-manager saving gap at most 30 minutes and the
longest gap between improvements at most 38. The measured gaps are 24.8–26.8 and
34.2–36.2 minutes. These intentionally replace the former final-stage lower bound
in response to the request for less grind; no artificial waiting timer is added.
Alternative investment routes remain solvent and respect demand/stock/customer
limits. Current route measurements are in [ECONOMY](ECONOMY.md).

`balance_guidance_check.gd` covers revised price/reserve boundaries, unchanged
service deadlines, retained paid ownership after reload, all three final
renovation prices and each local gate. It verifies pure guidance reads, shared
chapter requirements and UI navigation without spending or simulating. An isolated
regression rerun passes after refining the opening button to reveal Serve rather
than suggest buying stock that is already available.

Four `guidance-*` economy previews at 960 × 540 and 1280 × 720 cover opening,
renovation progress, management saving and festival objectives. Existing art and
bottom service controls remain visible. Source docs and relative links are checked.
No human retention study, full-festival pacing simulation or Android device play
is claimed; those remain follow-up evidence rather than inferred from export success.

## Previous bartender-priority / renewal verification — 26 November 2026

`tools/test.sh` passes on Godot 4.7.2: regressions, 42 fresh campaigns and 60
paired celebration scenarios, with no changed pacing thresholds. Auto-serve
routes reach the second property in 142.3–149.8 minutes and stage three in
189.6–196.2 minutes. Baseline manual routes are unchanged.

New checks cover quiet queues waiting for staff without spending the owner timer,
overflow service on the same ten-second owner deadline, urgency versus staff
recovery, first staff priority, reload, absent/expired staff and no fake demand.
Renewal checks cover exact reserve boundaries, full floor rosters, retained
training, pure quotes and repeated clicks. UI checks expire Nida live, verify
insufficient cash disables renewal, then enable it after adding cash without
reopening the drawer and rehire successfully. The expanded UI checks were rerun
in isolated save/config directories after the full suite and passed.

Four economy previews show Nida's shortfall, funded renewal, renewed contract
and the owner relief status at 960 × 540; renewal also checked at 1280 × 720.
No production art changed. Local links and whitespace are checked before commit.
No Android device playtest or new human balance study has been performed.

## Previous ready-bartender / auto-serve verification — 25 November 2026

The full Godot 4.7.2 suite passes regressions, 42 fresh campaigns and 60 paired
party scenarios. Active baseline second-property times are 117.7–122.2 minutes;
stage three takes 166.9–172.4, inside the existing celebration-adjusted bounds.
Owner auto-serve routes now reach their second venue in 142.5–144.6 minutes with
the lower purchase price. Sustained bartender capacity remains 2.4/3/4 drinks
per minute, with immediate ready service replacing repeatedly cancelled warmup.

`tests/staff_ready_check.gd` and updated staff tests cover first readiness,
25/20/15-second recovery, training with an existing deadline, quiet queues,
stockouts, toggles/closure, shared orders, owner priority separation, actual staff
counters, pure HUD reads, fractional save/reload and v8 migration. UI tests check
the indicator's counter and Service navigation. Auto-serve settlement verifies
exactly ฿3,000 and the unchanged manual deadline. Startup/offline isolation remains.

Nine `staff-ready-*` economy previews were rendered at 960 × 540 and 1280 × 720.
Visual review covers the bottom-right counter, sale confirmation, countdown,
quiet/stockout/rota/expired states and the new price across those sizes. Serving
poses use existing production frames after actual staff sales. No art is replaced.

Docs/local links and `git diff --check` are checked before commit. Release CI
repeats tests and verifies signed exports. Android device play and Windows/macOS
execution remain unverified; a successful build is not a device playtest.

## Previous v1.0.17 day-seven / weekly celebration verification — 25 November 2026

Godot 4.7.2 `tools/test.sh` passed all regressions, 42 fresh campaigns and 60 paired celebration scenarios
(120 trading days). The paired prepared bar sold 54% more drinks and earned 59%
more contribution in aggregate, while basic service produced more queue losses.
Full active campaigns reach the second property in 119.0–125.2 minutes and stage
three in 170.0–176.3 minutes. The new event intentionally rewards the middle of
the campaign; the stage-three lower acceptance bound is now 165 minutes versus
the original approximate 180. Other early milestone and expansion bounds remain.
This explicit tuning change is not a waiting timer or a claim of proven retention.

`tests/celebration_check.gd` checks the day-five warning, noon start, midnight
continuity, 1am cutoff, pure countdown reads, real orders/budgets, music timing,
extra visit patience, bounded shared traffic, no duplicated host bonus across
properties, actual report accounting, repeat-safe reload/close, different weekly
stories, closed-host behaviour, reputation's role, offline exclusion, v7-to-v8
migration and rejection of incomplete reports. Startup tests now load a day-seven
save to verify that the menu cannot start its pending celebration or age staff.

Seven `party-*` economy previews cover the day-six banner, countdown, live room
and bunting, live details, trading report, closeout and the next week's story.
They are rendered at 960 × 540 and 1280 × 720. Visual review covers the affected
controls and scene states across both sizes; no production image asset changes.
The actual economy supplies customers and orders. Local links and whitespace
are checked before commit. Saves are isolated by `tools/test.sh` and preview tools.

Signed release CI repeats the suite, builds all four platforms, checks APK
identity/checksums and smoke-tests Linux. Android device play, Windows/macOS
execution and whether human players stay interested after day seven remain
unverified. Final source/release status is tracked in [the handover](MERGE_HANDOFF.md).

## Previous v1.0.16 affordable-staff and bulk-delivery verification — 25 November 2026

Godot 4.7.2 `tools/test.sh` passed all regressions and **42 fresh campaigns**: the existing 39 routes plus three
early-bartender routes that save for a contract before other equipment. Hiring
policies use the actual ฿1,200 bartender price. The earliest active stage-three
results move below three hours by less than a minute, so that lower-bound check
now allows 179 minutes; other baseline bounds remain unchanged. This is an
explicit consequence of the requested cheaper contracts, not a new waiting timer.
The new first-hire route reaches a bartender in 4.2–4.7 minutes across three
seeds, with no injected cash or offline earnings. Measured ranges are recorded in [ECONOMY.md](ECONOMY.md#balance-verification).

`tests/bulk_stock_check.gd` covers six-to-twelve supplier terms, exact cash/space
boundaries, automatic operating reserves, save/reload, fridge reputation only
from happy departures and its cap, specialist reassignment fees, offline delivery
size and repeat safety. A short offline claim protects its opening cash and can
buy less stock than one long claim; the comparison checks no extra value is
minted, rather than promising identical working capital across claim boundaries.
Staff checks retain expiry, rehire, training and independent 25/20/15-second clocks.

Eight `bulk-*` economy previews were rendered at 960 × 540 and 1280 × 720.
Visual review covered all eight states across those resolutions:
hiring, Nida’s Welcome explanation, fridge description, supplier terms, blocked
cash/space and successful delivery. The graphics refresh is unchanged. Godot
4.7.2 is the pinned engine; the wrapper isolates all test saves. Local Markdown
links and `git diff --check` are checked before commit.

Publication repeats the full suite and exports signed packages through the main
release workflow. Android device play and Windows/macOS execution remain
unverified; previews and successful exports do not substitute for device play.

## Previous v1.0.15 music/automation verification — 25 November 2026

Godot 4.7.2 `tools/test.sh` passed the shared-economy regressions and **39 fresh campaigns**:
15 baseline/no-Chat runs, 12 promoter/alternative runs and 12 music/automation/
supplier runs. Six active baseline runs retain all original milestone windows.
Feature routes pay their own prices and must remain solvent, complete stage three
within ten simulated hours, and respect real orders and bounded street traffic.
Auto-serve policies stop manual Serve clicks once it is purchased.

`tests/automation_check.gd` covers music timing/budgets, purchase prices,
auto/manual timer sharing, fractional deadlines and rapid toggles, no-order
stock safety, two-second pouring, supplier levels/reserves and FIFO paid costs,
manager income without fabricated sales, closure, healthy-service exclusion,
five-second sampling, facing, schema-seven migration and repeat/split offline
settlement. Existing startup/clock/contracts/commission/tutorial/art checks remain.

Focused economy previews cover music and reversed Nida, ready/refilling/maxed
auto-serve, supplier and manager tiers, an empty managed bar's net rate and
closure. Eight scenarios were rendered at 960 × 540 and 1280 × 720. Production
textures are unchanged; indicators and mirrored facing are engine presentation.
Local Markdown targets and `git diff --check` are verified before commit.

The signed main-branch release workflow repeats tests, exports Android/Linux/
Windows/macOS, verifies the APK signer and checksums, and smoke-tests Linux.
Android device play, Windows/macOS execution, Windows updater execution and
human balance/audio feedback remain unverified. A build is not a device playtest.
Higher manager/supplier tiers have model regression coverage, not a fully measured
post-stage-three campaign balance claim.

## Previous v1.0.14 verification — 25 November 2026

The frontage/stock/capacity implementation includes the earlier TV/patience fix
and v1.0.13 consolidation. The [handover](MERGE_HANDOFF.md) identifies scope;
older individual-feature records below are historical.

- Godot 4.7.2 `tools/test.sh` passes: gameplay, staff timing, startup isolation,
  migration through schema six, pool, clock/raids, guided/tutorial flows, art,
  input and Windows updater regressions.
- Twenty-seven fresh campaigns pass: nine baseline target runs, six no-chat
  comparisons and twelve feature/alternative runs. Original active windows apply
  to the six active baseline runs. Optional promoter investment has a documented
  payback delay, not a new mandatory gate. See [measured pacing](ECONOMY.md#balance-verification).
- `tests/promoter_check.gd` covers all stage-one furniture combinations at twelve
  places; pack cash/room boundaries and supplier reserve; dedicated roster slots;
  commission rounding across reloads/rota/expiry; premium/discount drinks and pool
  exclusion; seven-person saves and corrupt-field rejection; retained stage-gated
  dancer/promoter training; no-order/no-sale; offline repeat/split claims, pack
  ledger reconciliation, protected opening cash and consignment repayment.
- Production previews cover Nida before hire, working/off duty, forecast/card,
  training/expiry, empty compact layout and twelve customers, all nine venue
  stages and closure. Nineteen promoter captures were generated at both 960 × 540
  and 1280 × 720. Inspected all nine room stages, entrance placement, readable
  hire/training/expiry controls and twelve-person order markers. Existing
  production room/cast assets are preserved.
- Source/art manifests and local documentation links are checked with the final
  diff. CI repeats the suite before signed Android and desktop export, checksum
  verification, Linux smoke testing and release publication.

Remaining verification: Android device input/lifecycle and human balance/audio
feedback, Windows/macOS execution and Windows update/restart/rollback. Desktop
captures and successful exports do not substitute for those playtests.

### Earlier sports-screen and order-warning checks

The preceding source passed all fifteen baseline pacing campaigns and rendered
23 TV/patience scenarios at 960 × 540, plus urgent-order checks at 1280 × 720.
Wall placement was inspected across nine stages, alongside dark fitted screens
and purchase/urgent/Chat/served states. These fixes are included in this branch.

## Automated suite

Run from the repository root with Godot 4.7.2:

```sh
GODOT_BIN=godot tools/test.sh
git diff --check
```

The wrapper imports assets, runs `tests/check.gd`, then runs the fresh-campaign
balance simulations in `tests/economy_balance.gd`. It isolates both user data and
editor configuration. The save tests deliberately create, corrupt and remove
campaigns; use the wrapper rather than running them against your personal saves.

| Area | What the suite covers |
| --- | --- |
| Customer economy | Real orders, stockouts, service delays, full rooms and bounded shared traffic |
| Finance | Quiet-period payroll, closure/recovery, raid fine ledgers and local renovation gates |
| Staff | Exact 25/20/15-second service plus stage-two 12/10-second tiers, individual training, expiry/rehires, skipped/closed/offline time, migration, partial work and UI buttons |
| Waiting bell | Empty queues, immediate notification, ten-second repeat limit, empty/refilled queues and mute/inactive suppression |
| Clock and prep | Noon/midnight/1am/3am boundaries, nightly permissions, manager/manual cleaning, skipped work and closure precedence |
| Peak hours | Separate beer/Soi/gogo windows, midnight wrap, bounded shared demand, double dirt and legal-hours offline segments |
| Late raids | Per-venue heat counters, cooling, deterministic RNG, immediate saves, capped fines and next-noon recovery |
| Pool and promotions | One fee per game, free-game expiry, table identity, cooldowns, quote preservation and reload safety |
| Offline operation | Legal-window cursor, peak segmentation, demand/stock/cost limits, eight-hour cap, unchanged live state and repeat-safe claims |
| Active actions | Exact fractional refill boundaries, shared social cooldown, once-per-visit reassurance, upgrades/reserves, per-venue independence and UI state |
| Saves and guided shifts | Older-schema migration, backup recovery, shared timing and no click-through income |
| Startup menu | No simulation or writes before selection, disabled Resume without a valid save, backup recovery, cancellation, immediate new-game save and removal of erased progress from backups |
| Story and legacy modes | Incident responses, ongoing campaign, tutorial isolation and Godzilla outcomes |
| Presentation | Catalog resources/hashes, atlas frames/padding, host identity, property hit regions, scrolling, district paths and combat input |
| Pacing | Nine targets, six no-chat comparisons, twelve promoter/alternative runs, twelve automation runs; no injected money or offline income |

The six active-strategy runs must meet the configured milestone windows. The
three mostly-idle runs must complete without getting stuck. Six additional
manual-first/staff-first comparisons must finish without Chat. The mostly-idle and feature runs must stay solvent and complete within ten simulated hours.
All styles must obey actual order counts and bounded shared traffic. Thirty paired
promotion scenarios compare quiet and full-house free-pool contribution. These
are useful repeatable checks; they do not replace human balance testing.

## Visual review

Use a graphical display. Both runners isolate their saves:

```sh
tools/preview-art.sh /tmp/pattaya-art-review
PATTAYA_PREVIEW_FILTER='fight-*,drawer-*' tools/preview-art.sh /tmp/pattaya-focused-review
PATTAYA_PREVIEW_SCRIPT=tests/preview_economy.gd tools/preview-art.sh /tmp/pattaya-economy-review
PATTAYA_PREVIEW_RESOLUTION=1560x720 tools/preview-art.sh /tmp/pattaya-wide-review
```

Comma-separated filters apply to the general art runner. The economy runner
supports a single name pattern for its standard captures; its separate fight
captures are also produced. Runtime imagery is in `assets/art/`; provenance and
packing instructions are in [art/README.md](../art/README.md).

Review these behaviours, not just whether a PNG exists:

- Use `boot-*` to review first launch, a resumable campaign and the destructive
  New Game confirmation. Check legibility, focus, Cancel and touch target sizes.
- Clock, peak hours, 12:30am warning and raid notices remain legible; financial
  rates clearly use real minutes. Prep exposes cleaning, stock and optional skip.

- Use `empty-*`, `full-*` and `closed-*` general-preview filters for all three
  venue types, including the 34-customer unfurnished beer-bar maximum. Check character proportions,
  visible feet, counter/table occlusion and a clear outside lane.
- Use `passerby-*` to inspect six consecutive crossings and the empty gap.
  Appearances change between crossings, remain stable during each crossing, and
  face their travel direction without entering the bar.
- Use `fan-*` for owned/unowned pairs at all nine venue stages. The economy
  runner includes `fan-before-purchase` and `fan-after-purchase` using the actual
  upgrade action. Check room artwork and property thumbnails together.
- Use the economy runner with `PATTAYA_PREVIEW_FILTER='tv-*'` for a real screen
  purchase, all nine owned/unowned room pairs, and urgent/reassured/served order
  dots. Check the TV remains on the wall and the red marker clears after service.
  Regression checks cover saved ownership, property cache isolation, unchanged
  surrounding art, and patience/comfort/Chat/visit-time warning boundaries.

- Use the economy runner with `PATTAYA_PREVIEW_FILTER='staff-*'` for base,
  trained, expired and rehired cards. Check terms, individual training and rehire
  buttons; departed staff should disappear from the room. Listen to the bell in
  normal play and check mute; headless tests verify timing, not listening quality.
- Empty venues look empty, waiting-order markers match customers, and closed or
  off-duty staff do not appear to be working.
- Beer-bar pool states distinguish paid, free, idle and not-open facilities.
  A surviving game stays at its assigned table when another finishes.
- Mixed teams use the correct host identity; gogo bartenders remain bartenders,
  and scheduled dancers line up with the poles.
- Every venue stage and exterior is recognisable. Drawers, property selection,
  labels, touch targets and scrollable controls fit at ordinary and wide sizes.
- Fighters face the opponent, contact effects fit attacks, and corner KO/victory
  poses stay visible. Monster arrival, drinking, sleep and closure remain readable.
- Use `fight-crouch`, `fight-uppercut`, `fight-roundhouse`, `fight-elbow`, `fight-knee`
  and `fight-mobile-controls` to review contact effects and persistent controls.
- Tutorial and guided-shift screens display their correct model and controls.

## Build checks

See [DEVELOPMENT.md](../DEVELOPMENT.md) for templates, SDK/JDK paths and signing.
Local desktop exports can be built without enabling Android release signing:

```sh
env -u ANDROID_HOME -u JAVA_HOME tools/release.sh
```

That script writes ignored `dist/` packages and checksums, then runs the Linux
executable with isolated user data. An Android debug export can be checked with
`apksigner verify` using the installed Android SDK. Debug signing does not replace
production signing or confirm that a device can update an installed release.
Build commands do not publish a release.

## Verification record and remaining work

At completed-art integration (`1f97b70`, 25 November 2026):

| Check | Recorded result |
| --- | --- |
| Combined gameplay, art, input and pacing suite | Passed; all nine pacing runs completed |
| Runtime catalog | 61 textures; 20 atlases / 136 frames; no missing catalog assets |
| Graphical review | 51 general captures, 23 economy captures, plus wide pool and drawer views |
| Linux integrated export | Export and isolated headless startup passed |
| Android integrated debug APK | Export and signature verification passed |
| Android device playtest | Not performed |
| Windows/macOS integrated execution | Not performed |
| Human progression study across multiple sessions | Still needed; simulation targets are not human-play certification |

Before proposing a merge, run checks on the actual combined branch. Record the
commit, command, result and any unresolved issue. In particular, rerun the full
suite when merging model, save, UI or asset changes from another branch. For a
docs-only change, verify facts against code, local links and diff formatting;
there is no need to rerun the game solely for prose edits.

Before a release, play a fresh opening, resume an older save, test pause/resume,
check offline reporting, try touch/back controls and exercise platform-specific
features on the target OS. Keep release numbers, signing identity and changelog
in sync. Do not describe an exported package as a published or device-tested one.

## Consolidated branch verification

The follow-up merge with upstream `87a0107` was tested on
`codex/ready-for-main`. Both feature branches and upstream main passed their own
suites; the combined suite also passed, including new update-worker isolation
and header-layout checks. Linux, Windows and macOS packages exported successfully,
and the Linux startup smoke test passed. The exact inputs and maintainer notes
are recorded in [MERGE_HANDOFF.md](MERGE_HANDOFF.md). Windows update execution and
rollback still require Windows testing.

## Clock, prep and peak-hours verification — 25 November 2026

Working branch: `codex/game-clock`, based on `c056dfc`. These are source checks,
not a published release or a new target-device certification.

- `tools/test.sh`: passed, including the new clock/cleaning/raid/peak regressions,
  v1–v4 migration and backup checks, UI controls, thirty paired promotion scenarios
  and all nine fresh-campaign pacing runs with preparation counted.
- `git diff --check` and local Markdown link checks: passed.
- `tools/preview-art.sh`: full general runner completed (197 captures), followed
  by focused review of affected drawers, closures, guidance and tutorial screens.
- `PATTAYA_PREVIEW_SCRIPT=tests/preview_economy.gd tools/preview-art.sh`: completed;
  inspected clock, all three peak windows, prep, late trading, raid and noon states.
- Repeated the clock/peak captures with `PATTAYA_PREVIEW_RESOLUTION=1560x720` and
  inspected the wide layout. Existing production artwork is retained.

The active policy reaches pool in 15.8–17.6 real minutes, stage 2 in 39.1–43.5,
a second property in 129.4–142.9 and stage 3 in 217.1–236.0. The original target
windows remain unchanged. These simulations include normal 1am closing and prep;
late-trading risk is covered separately by deterministic gameplay tests.

Android touch/device play, Windows/macOS execution and a human multi-session
balance study remain unverified for this change. The initial feature verification
did not publish a release or create exports; integration is recorded below.

## Bar-scene perspective correction — 25 November 2026

The scene uses one depth-based scale for interior adults, counter occlusion for
bartenders, indoor customer/table positions, and overhead order markers. The
message strip no longer covers the floor. Production textures are unchanged.

Verified with Godot 4.7.2: `tools/test.sh` (including all nine pacing campaigns),
65 general captures, the complete economy preview, and six wider-window views.
The added scene checks cover real occupancy/orders, available staff, closure,
read-only rendering, floor bounds and surviving pool-table identity. Visual review
included all nine stages, empty/full rooms, inspection and other event treatments,
management drawers and pool states. Device playtesting remains outstanding.

## Clock and perspective integration — 25 November 2026

Combined clock/peak/prep feature commit `85777c1` with upstream main `ac8a4d6`
(bar-scene perspective commit `9d232ea`). Retained both documentation updates,
scene depth/scale changes and the clock's shared trading-availability checks.
New scene regressions cover scheduled closure, late opening and raid closure.

The combined `tools/test.sh` passed, including all nine pacing campaigns.
The complete economy preview and seven focused general previews were rendered;
opening, peak trade, prep and raid closure were inspected. Raid artwork uses the
new perspective scale and sits clear of the closure notice. Diff formatting and
local documentation links passed. This integration is merged to local `main`;
no push, release publication or export is part of this merge.

## Diverse male customer sprites — 25 November 2026

Branch `codex/diverse-male-customers`, based on `1273636`. Added eight adult male
appearances in a new atlas, mixed with the existing patrons. Saved customer IDs
select appearance and facing; queue position, budget and audience do not.

- `GODOT_BIN=/home/zak/.local/bin/godot-4.7.2 tools/test.sh`: passed, including
  atlas/hash checks, all eight variants being reachable, stable appearances after
  departures/reordering/JSON round-trip, read-only rendering and nine pacing runs.
- `tools/preview-art.sh` with `opening,customers-men-*,type-*,full-*,empty-*,closed-*`:
  22 captures. Inspected opening, the new cast in all venue types, full occupancy,
  empty rooms and closure visibility at 960 × 540.
- Economy preview runner with `*pool*`: four pool views plus its three standard
  fight captures. Inspected the paid-pool drawer and surviving second-table game.
- Wide preview at 1560 × 720 with `customers-men-*,full-2`: four captures;
  inspected the gogo cast and control layout.
- `tools/review_art.py`: inspected each new silhouette on light and dark
  backgrounds and the labelled [cast sheet](customer-cast.png).
- `git diff --check` and changed-document local links: passed.

No economy rules or save fields changed. This asset update has not been exported,
published or played on Android/Windows/macOS devices.

## Startup menu — 25 November 2026

Branch `codex/boot-menu`: launches now offer New Game and Resume. Existing
campaigns require confirmation before replacement, including removal of the old
backup. Menu time does not simulate the street or write campaign saves.

- Godot 4.7.2 `tools/test.sh`: passed, including all nine pacing runs, menu
  inactivity, resume/backup recovery, replacement, cancellation, pointer controls,
  tutorial isolation and deferred, repeat-safe offline credit.
- `tools/preview-art.sh`: inspected first-launch, Resume and confirmation screens
  at 960 × 540 and 1560 × 720, plus the fresh opening and economy Service drawer.
- `git diff --check`: passed. Existing artwork and unrelated working changes
  were preserved; save schema and economic balance are unchanged.

No exports or release publication. Android device and Windows/macOS playtesting
remain outstanding; the automated back-button check is not a device playtest.


## Supplied-reference customer — 25 November 2026

Added the curly-haired, bearded guest with black glasses and a white graphic
T-shirt as cell 8 of `patrons-men`. The existing customer catalog assigns him
through real customer IDs; this addition does not add save fields or economy rules.

- Godot 4.7.2 `tools/test.sh`: passed, including all nine male appearances,
  identity stability, atlas bounds/checksums and the current pacing suite.
- Nine focused general previews: the new guest, the complete male cast and full
  occupancy in each venue type. Inspected the guest in all three interiors at
  960 × 540 and alpha edges against light and dark backgrounds.
- Economy pool previews completed; existing order markers and table occlusion
  remain intact. See [the in-game guest](customer-beard-glasses.png).
- Updated the packing recipe, generation provenance and cast sheet. Existing
  uncommitted gameplay and boot-menu work was retained.

No exports, publication or target-device playtesting for this addition.


## Active service and customer chat — 25 November 2026

Branch `codex/active-service-cooldowns`, based on `1273636` with the existing
startup-menu and artwork working changes preserved. This is source verification,
not a published release or device certification.

- Godot 4.7.2 `tools/test.sh`: passed. Includes exact fractional cooldown boundaries,
  rapid/failed actions, live refill controls, chat targeting and shared recovery,
  all upgrade tiers/reserves, per-venue independence, guided choices, recovery,
  v1–v5 migration, fractional save round-trips, backups and unchanged offline rules.
- Nine target campaigns passed, plus six manual-first/staff-first comparisons
  without Chat. Active targets measured: first purchase 2.7–4.4 minutes, pool
  15.9–18.6, stage 2 38.7–41.9, second property 137.9–147.0, stage 3 221.8–236.9.
  Mostly-idle campaigns finished in 235.2–243.8 minutes. Both no-chat routes
  finished without manual upgrades being a mandatory gate.
- `tools/preview-art.sh`: 17 focused general captures and the full economy runner.
  Inspected ready/refilling buttons, urgent chat and its customer marker, purchase
  shortfalls/max levels, stockouts, closures, navigation and the practice tutorial.
- Repeated the action previews in a 1560 × 720 window (the aspect-preserving game
  content is 1280 × 720), checking the action bar and upgrade drawer.
- `git diff --check` and local documentation-link checks passed.

The first action-upgrade price was calibrated from ฿650 to ฿900 to preserve the
opening purchase window. Other economic prices, traffic and wages are unchanged;
manual-first tests defer deliveries/fridge until stage 2 and restock by hand.
These are deterministic strategy checks, not proof of every human play style.
Android device play, Windows/macOS execution and human balance testing remain
unverified. No exports, merge or publication were performed.

## Action readiness and event timers — 27 November 2026

Serve, Welcome and Chat share their bright mint clickable state. Existing
eligibility and cooldowns are retained, including Welcome/Chat's shared recovery.
Timed street events show remaining-time bars in their banner and Events details;
active promotions show a bar in Events. Active Rat Plague stays untimed.

- Godot 4.7.2 `tools/test.sh`: passed, including gameplay/UI/save regressions and
  the complete pacing, promotion, automation, celebration, club, profit-cycle
  and lease-route suites.
- `PATTAYA_PREVIEW_SCRIPT=tests/preview_economy.gd PATTAYA_PREVIEW_FILTER='timers-*' tools/preview-art.sh`:
  inspected ready, refilling, halfway, warning, active-event, promotion and
  untimed swarm states at 960 × 540 and the wider 1560 × 720 window. Additional
  Chat captures confirm its shared twenty-second refill with Welcome.
- `git diff --check` and changed-document local links passed.

No economy rules, assets or save fields changed. Android touch/device play and
Windows/macOS execution remain unverified. Source verification does not confirm
that release downloads have been published.


## Tour manager and guide training — 27 November 2026

`tests/tour_manager_check.gd` covers exact-price upgrades, strict >฿1,000 checks
before each guide, full/closed venues, two-hour boundaries including late
permission, guide/weather refusals, remembered routes, expiry, repeat-safe
payment, separate trained appeal, manual discounted fees, save round-trips,
malformed optional fields, old saves, tuning copies, live ticking, menu/offline
isolation and real UI purchase/toggle controls. The focused isolated runner
passed with zero failures. Full `tools/test.sh` also passed with zero failures
in a clean snapshot of tour commit `50d7a55`, including all gameplay, pacing and
balance suites. Snapshot gameplay/test sources were checked against that commit.
The shared checkout's separate incident-recovery work produced a 128-second
cadence against the 140-second floor; it is excluded from this tour commit.

`PATTAYA_PREVIEW_SCRIPT=tests/preview_economy.gd PATTAYA_PREVIEW_FILTER='tour-manager-*' tools/preview-art.sh`
produces unlock, level-two management, guide detail and fully trained states.
Reviewed these at 960 × 540 and a 1560 × 720 window (1280 × 720 game canvas).
The final compact explanation and prices also passed a fresh preview review.
Existing production art is retained. Device play, Windows/macOS execution and
release publication remain unverified for this change.

## Reopening after restored cash — 27 November 2026

Cash/owner shutdowns now show a main-screen Reopen bar button during legal
opening hours, with the exact next-charge shortfall if unaffordable. The room
label distinguishes an intentional/financial shutdown from a timed incident;
restored cash changes the status to the reopening instruction. Reopening still
requires an explicit tap and grants/spends nothing. `reopen_check.gd` covers the
reported 3pm/฿500 case, live cash refresh, read-only presentation and reopening
without cash or stock changes. The earlier sixty-second recovery work remains a
separate pending change.

The standalone reopening fix passes the complete pinned Godot `tools/test.sh`
suite, including all pacing and lease routes. Affordable and unaffordable
reopening screens were inspected at 960 × 540 and 1560 × 720. Device play remains
unverified. The working-tree sixty-second recovery change is excluded from this
verified commit and retains its separate pending cadence decision.

## Discoverable staff integration — 27 November 2026

`staff_talents_check.gd` exercises all eight real paid hiring outcomes, rarity
distribution across 1,000 contracts, independent saved recruitment RNG, failed
actions/read purity, unique identity validation, save/reload, renewal, training
and current-deadline retention. It checks real bartender and hosted sales,
first-drink dancer tips, eligibility, no offline tips, once-only jar settlement
and visible hire/rota/renewal controls. Existing base-service tests explicitly
use common workers where their assertions require ordinary timing or cast.

`preview_staff_talents.gd` uses isolated saves and actual paid hiring actions to
show current odds, all roles, personal stats, sales, rota, expired contracts,
closure and reload. The source atlas board remains in `preview_staff_pack.gd`.
Reviewed thirteen live states at 960 × 540 and 1280 × 720, plus the final
scrollable odds/help and personal-stat layout. All sixteen installed PNGs match
the source manifest hashes. Ryan's Python customer-art rebuild regression passes.
The local Linux/Windows/macOS exports and AppImage packaging passed, including
isolated Linux binary and AppImage startup checks. The final dancer stat label
also passed a fresh isolated gameplay/UI suite. The Regulars Club slow-service
comparison now uses the actual recruit's recovery bound; matched scenarios and
all fresh-campaign progression policies retain random hiring. A lucky Platinum
run can beat the ordinary cadence floor: a matched ordinary-crew control must
still pass 140–300 seconds, while the lucky run retains all expansion and maximum
saving-gap bounds. The test reports both results explicitly.
The save review also caught an existing Gabby bug: repeat-service bonuses could
exceed the old per-visit validation ceiling. Validation now allows her recorded
actual-sale bonuses alongside matched-drink tips. Fresh regression checks cover
both the larger unpaid jar and its paid receipt, without creating or repaying tips.
The complete pinned-Godot `tools/test.sh` passed with isolated saves and zero
failures: gameplay/UI, nine baseline campaigns and six no-chat comparisons,
twelve promoter campaigns, twenty-one automation campaigns, sixty celebration
pairs, eighty club scenarios, 120 profit-cycle scenarios plus nine random-hire
campaigns and one ordinary control, and nine lease routes. The legendary run's
median was 120 seconds versus 153 seconds for its ordinary control. All original
expansion and saving-gap bounds passed. `git diff --check` and changed local
Markdown links passed too.

Source includes Ryan's main through `484e7f6`, the title intro, current customer
animation continuity and these staff additions. The final local desktop packages
and Linux/AppImage smoke checks passed with verified SHA-256 checksums. Publishing
signed Android and desktop downloads is performed by the existing main-push
release workflow. Physical device play and Windows/macOS execution remain
unverified.

## Toybox combat impact — 27 November 2026

`fight_impact_check.gd` covers punches at CPU spacing in both directions,
one-hit recovery, slow frames crossing contact, impact-pause clock/motion,
uppercut launch/landing, sweep guard/damage, flying-kick input and airborne K.O.
scoring without duplicate rounds. Existing transformed-input checks now expect
Down + Kick to select the low kick; roundhouse remains Forward + Kick.

`tests/preview_fight_impact.gd` through `tools/preview-art.sh` renders controls,
contact, airborne reactions and landing for punches, low kicks, uppercuts,
flying kicks and roundhouses. Reviewed at 960×540 and 1280×720 using existing
production atlases. Android device play and human assessment of combat feel
remain unverified.

Verification: the full `tools/test.sh` suite passes for the combat patch applied
to main in an isolated source copy. The combined working checkout's separate
uncommitted recovery work produced one profit-cycle cadence failure (balanced
seed 291, 128-second median); those changes were preserved and excluded from
this combat commit. Documentation links and `git diff --check` pass.

## Opening week and contract exits

`tools/test.sh` includes `first_week_check.gd` in the normal model/UI regression
and runs `first_week_balance.gd` for 80 matched four-hour evenings over 20 seeds.
Checks cover refund rounding, repeat input, stale selection, busy workers, roster
index repair, preserved tips and training on reload/rediscovery, malformed
archives, Nida's separate slot and no AFK replacement hiring. Opening-night
checks cover timing, no free money, pure forecasts and persisted reports.
The existing full fresh-campaign pacing and profit-cycle suites still apply.

```sh
PATTAYA_PREVIEW_SCRIPT=tests/preview_economy.gd PATTAYA_PREVIEW_FILTER='first-week-*' tools/preview-art.sh /tmp/first-week-960
PATTAYA_PREVIEW_SCRIPT=tests/preview_economy.gd PATTAYA_PREVIEW_FILTER='first-week-*' PATTAYA_PREVIEW_RESOLUTION=1280x720 tools/preview-art.sh /tmp/first-week-1280
```

Inspect Team's random-hiring page, live contract refund, and Soundcheck banner
and event details. A build and these desktop captures are not an Android device
playtest. See [the measured comparison](design/FIRST_WEEK_AND_RECRUITMENT.md).

## Prestige seasons — 29 November 2026

`tools/test.sh` passed with zero Godot errors: incident/save/UI/gameplay checks
and all economy, promoter, automation, celebration, club, profit-cycle,
opening-week and lease pacing suites. Final theme-objective preview text was
also checked through the focused prestige model/UI suite after that full run.
The later main CI repeats all checks against the published commit.

`tests/prestige_check.gd` covers first-run invariants, festival/interactive/AFK
reset gates, pure quotes, failed archive and main-save writes, whole-roster and
all training retention, normal paid rehire, unique talents, stale confirmations,
contract exit/renewal, bounded perks, theme audience mixes, actual objective
accounting, repeated seasons, migration and malformed saves. UI checks exercise
preview → Review → Cancel/Confirm → career hire and a correctly bound perk.

An isolated copy of the uploaded day-13 campaign completed its festival via
normal AFK ticks and opened season two with two stars. All 52 roster entries and
paid training matched before/after, with valid archive, reload and paid rehire.
A matched ten-minute automated training comparison served 74 drinks with a
returning level-six bartender versus 28 untrained; full details and limitations
are in [the design](design/PRESTIGE_SEASONS.md#verification).

`tests/preview_prestige.gd`, run through `tools/preview-art.sh`, captured and
visually checked the preview, confirmation, returning roster, benefits and
starter/developed rooms for prestige levels 1/2/3/6. Both the normal 960×540
canvas and a short 844×390 requested window were exercised with aspect preservation.
Purchased fridge/fan/screen/pool variants and actual staff/customer positions
were inspected. All three new room assets have manifest dimensions and hashes.

A debug Android APK exported successfully and ran in an isolated Android 16/API36
emulator. Touch input opened Empire → Seasons, scrolled the reset preview,
confirmed the new season and rehired a trained bartender. Saved season=2,
stars=2, bench=51 and assigned=1 remained valid after backgrounding, force-stop,
relaunch, Resume and AFK catch-up. The independent archive retained all eight
old venues and all 52 old staff. No personal campaign or source attachment was
modified. The emulator logged no script/runtime errors; one cached-shader
recompile warning occurred at startup. Physical-device touch/performance and
full multi-season pacing remain unverified; exports alone are not device tests.

## Buffalo Derby

`tests/buffalo_check.gd` uses isolated saves. It exercises six-runner fields,
local ticket sharing, Win/Place/Show and combination returns, automatic stake
allocation, form simulation, real payouts and void refunds. It forces save
failures at both booking and settlement, compares a deterministic mid-race
reload, and checks that repeated settlement leaves the balance alone. The live
Events entry test checks the shared cash and verifies that the street pauses
under the track. Derby transactions stay outside the net trading sample.

The complete Godot 4.7.2 `tools/test.sh` suite passed, including all pacing runs.
The art preview captured 11 states each at 960×540 and 1280×720. Review covered
the arcade entry, lobby, ticket card, racing form, auto controls, live race,
pause, results, records and the shared cash history after payout. Linux,
Windows and macOS release exports succeeded, and the Android debug APK passed
signature verification. An isolated playthrough from the exported Linux pack
booked and completed a ticket through the normal Events entry. Windows, macOS and Android device play remain unverified.

## Betting and Toybox Muay Thai

`tests/toybox_wager_check.gd` opens both activities through Betting and checks the
Toybox stake before the countdown, the payout at the deciding round, the daily
limit after reload, forfeiture on early exit and the free spar. It also checks
shared-cash entries, the paused street clock and the soundtrack switch.

Run the isolated visual checks at 960 × 540 and 1280 × 720 with
`PATTAYA_PREVIEW_SCRIPT=tests/preview_fight_impact.gd tools/preview-art.sh`.
The runner checks that the ringside loop plays during the bout and that the
street soundtrack resumes on exit. `tests/preview_buffalo.gd` opens the Derby
from the same Betting tab.
