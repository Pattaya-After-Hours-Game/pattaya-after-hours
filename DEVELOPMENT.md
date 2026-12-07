# Developer setup and handover

## Player profiles — 2 December 2026

`player_profile.gd` defines stable gender/look/tone IDs, the six three-shade skin
palettes and validation. Optional schema-17 `player` is exactly a dictionary of
`name`, `gender`, `skin_tone`, `look` strings. Names are trimmed, 1–24 Unicode
codepoints and exclude control/bidi-format characters. Missing profiles stay
missing; invalid present profiles use the normal invalid-save/backup path.
`Campaign.update_player` saves an independent candidate before changing the live
identity, leaving business state and RNG intact. Prestige copies this profile.

`character_editor.gd` receives a draft and emits changed/submitted/cancelled;
it never receives a campaign. Main pauses processing, save hooks and lifecycle
claims during creation/editing. Replacement confirmation follows submission and
returns to the draft on cancellation. New-game backup staging restores the old
backup if the primary rename fails. Confirm callbacks reject stale repeats.
Internal `start_new_game()` remains available to isolated fixtures; player-facing
New Game and restart paths go through the creator.

`player_art.gd` caches skin-mask palette variants for both UI and room sprites.
City draws the owner at the co-owner counter, reserving space before prestige
bartender stations. Disposable manual-action feedback never modifies the model.
Generated sources, packing and exact prompts are in [the art notes](art/README.md#player-character-art--2-december-2026).

## Prestige implementation — 29 November 2026

`prestige.gd` supplies pure career quotes, collection, objectives and bounded star
purchases. Event reasons include the current phase and timer (or remaining rats).
`main.update_prestige_controls` refreshes the adjacent status, reward and objectives
from read-only quotes. Automatic `render(..., live_refresh=true)` keeps the visible
Seasons drawer attached to the same parent while rebuilding the surrounding HUD;
removing or reparenting a pressed control would lose its mouse release. Explicit
navigation and modal transitions still use normal full renders.

`campaign.start_next_season(theme, expected_season)` archives the old
street, saves an independent candidate, then swaps the live model only on success.
The expected-season argument rejects stale confirmation callbacks. Optional
schema-17 career/roster/history fields validate without giving old saves rewards.
Returning hires bind stable career IDs, cost normal contracts and preserve paid
training; bench identities are excluded from new random discoveries.

`user://pre-prestige.json` is the dedicated previous-street recovery archive,
protected from debug exports. Normal autosaves do not overwrite it. Fixtures must
use the isolated test harness, never a personal campaign. See
[the design and schema](docs/design/PRESTIGE_SEASONS.md) and
[verification](docs/TESTING.md#prestige-seasons--29-november-2026).


## UI readability pass — 29 November 2026

`main.button_box` supplies consistent menu padding; fixed HUD controls retain
explicit rectangles through `at_button`. Flowing menu buttons grow to fit wrapped
prices and shortfalls. Management and staff panels are opaque so the artwork
and underlying HUD cannot reduce text contrast. Fridge cards use a product row
and separate action row. `hud_cash` abbreviates only the header; `cash` and all
model accounting remain exact. `show_update_detail` opens the full street message
in the existing scrollable help panel, without saving or advancing the model.

`tests/ui_layout_check.gd` covers drawer bounds, wrapped controls, contrast,
large money values, full-update navigation/persistence and read-only state/RNG.
`tests/preview_ui.gd` captures 53 states and writes `audit.json` with geometry
findings. Run it through `tools/preview-art.sh`; use
`PATTAYA_PREVIEW_RESOLUTION=844x390` for a short landscape phone window.
The 960×540 logical canvas keeps its aspect ratio. Physical-device touch and
safe-area behavior still require a device playtest.


The optional schema-17 customer `appearance` field accepts `charcoal`, `shotgun`
and the three IDs in `street_content.NAVY_GUESTS`. Only `economy.admit` assigns
identities to new visits, without extra RNG; absent fields keep legacy looks.
Active Navy-event visitor admissions use the sailor cast, while other new visits
retain the ID-24/12-mod-48 Charcoal/Shotgun rules. Saved appearances persist after
the event. Campaign validation explicitly whitelists these identities.
`city.scene_people` reads actual visit phase, saved Chat deadline and active pool
state for poses. Packing and provenance are in [the art guide](art/README.md);
`charcoal_guest_check.gd` and `navy_guests_check.gd` cover save preservation and
read-only presentation. Outdoor walkers remain ambient traffic, not admissions.

Shotgun's click bonus is model-owned in `economy.shotgun`, routed through
`street.action("shotgun", customer_id)`. City emits the click; main plays the
reaction and saves only after an eligible action. Optional schema-17
`street.shotgun_ready` and `customer.shotgun_patience` keep the shared fractional
30-second cooldown and current-visit bonus across reloads. Validation rejects
malformed fields; absent fields retain old visits without gifts. Status/UI reads
never activate the bonus. See `tests/shotgun_patience_check.gd`.

All existing customer identities now map to expanded sixteen-frame sheets via
`Art.customer_motion_id`. `city.update_customer_motion` owns only transient
visual positions/slots; `scene_people` remains a read of business state.
Arrival/pool walks do not hold up service or retain departed customers. Scene
hit testing uses the displayed atlas and frame. Source receipts, authored crop
cuts and deterministic packing are documented in [the art guide](art/README.md).
`customer_motion_check.gd` covers position continuity and presentation purity.

HUD rebuilds call `city.restore_animation` after binding the current street.
It carries transient routes, chairs, dwell, gait and visual clocks only within
the same campaign; changing campaigns discards them. Walking frames advance
with travelled distance adjusted for sprite scale, not wall-clock time.
`customer_motion_check.gd` exercises real navigation, Sound and Serve handlers
mid-walk. No new save fields are introduced.

`scripts/customer_routine.gd` owns visible counter/seat/mingle/watch destinations,
reserved physical chairs, bounded viewing places and floor-aisle routes. City
stores its disposable records; none are serialized. Real orders interrupt leisure,
paid service sends guests back to a seat, and active pool/host rounds retain
priority. Leisure phases advance only through the visible scene's delta. Model
admission, patience, drinking, pool fees, service clocks, budgets and RNG are
unchanged. `customer_routine_check.gd` checks those boundaries and state purity.
`tools/prepare_customer_seated.py` packs the new authored seated/watch poses.

`main.render` reparents the existing City into the rebuilt HUD. Serve, purchases
and navigation must preserve that node, its route cache and animation phase.
Only a campaign change resets the cache; seeding an existing venue never moves
its existing actors. Frame budgets cap visual catch-up after a stall, and gait
phase uses travelled distance. `customer_continuity_check.gd` exercises the real
Serve button and repeated redraws throughout a return journey.

Every customer now renders from an individual `customer-<id>.png` with named
poses in `assets/art/customer-characters.json`. Definitions and the new-person
example live in [art/characters](art/characters/README.md).
`tools/prepare_customers.py --character <id>` rebuilds just that person;
`--all` repacks a common pose extension. Approved source art remains independent.
Runtime JSON is included explicitly in all export presets. Catalog normalization
keeps frame indices integral after JSON parsing. `customer_catalog_check.gd` and
the isolated Python authoring test cover the contract.

For the premise and cast, see [story.md](story.md). For gameplay help, see the
[player guide](docs/PLAYER_GUIDE.md). [Testing and release checks](docs/TESTING.md)
records coverage and remaining platform verification.

Pattaya Kings is an offline Godot/GDScript game. The entry point is
`project.godot` → `main.tscn` → `scripts/main.gd`. There is no web server,
database, npm install, Python virtual environment, or .NET dependency.

## Requirements

| Work | Required tools |
| --- | --- |
| Edit, play, and test | **Godot 4.7.2 standard build**, Git; Bash for repository scripts |
| Linux installer | Linux x86-64, `curl`, `unzip`, `sha256sum`, `awk`; internet for downloads |
| Desktop exports | Matching **4.7.2.stable export templates**, `zip`, `unzip` |
| Linux AppImage packaging | Linux x86-64, `curl`, `sha256sum`; internet on first build for pinned AppImage tooling |
| Android debug export | Templates, JDK 17, Android SDK with platform-tools and compatible build-tools |
| Android release export | Android tooling plus the existing release signing key and credentials |
| Regenerate audio | Python 3 and FFmpeg; neither is needed to play or run tests |

The engine version is pinned in `.godot-version`. Use the standard build:
all game logic is GDScript. The project uses the GL Compatibility renderer,
a 960 × 540 logical canvas, and landscape mobile orientation.

## Fresh Linux x86-64 machine

Clone the repository, then run from its root:

```sh
git clone https://github.com/Pattaya-After-Hours-Game/pattaya-after-hours.git
cd pattaya-after-hours
tools/setup-linux.sh --templates
export PATH="$HOME/.local/bin:$PATH"
export GODOT_BIN="$HOME/.local/bin/godot-$(cat .godot-version)"
"$GODOT_BIN" --version
tools/test.sh
"$GODOT_BIN" --editor --path .
```

Press **F5** in Godot to play and **F8** to stop. The editor includes a
GDScript editor and debugger. To play directly, use `"$GODOT_BIN" --path .`.

`tools/setup-linux.sh` without `--templates` installs only the editor, which
is enough for coding and tests. Both modes verify downloads against the
committed SHA-256 manifest. Downloads are cached for reuse. Allow roughly
4 GB for downloaded archives, the editor, and extracted templates, plus
space for exported builds.

The installer uses these user-owned locations and needs no sudo:

- Editor: `~/.local/opt/godot/4.7.2/`
- Command: `~/.local/bin/godot-4.7.2`
- Convenience command: `~/.local/bin/godot`, created only if that path is unused
- Templates: `${XDG_DATA_HOME:-$HOME/.local/share}/godot/export_templates/4.7.2.stable/`
- Archives: `${XDG_CACHE_HOME:-$HOME/.cache}/pattaya-after-hours/setup/`

It does not edit shell startup files or install Android/Java tooling. If
`godot` resolves to another version, use `GODOT_BIN` explicitly as above.

On Windows, macOS, or Linux ARM, install the matching editor from the
[official 4.7.2 release](https://github.com/godotengine/godot-builds/releases/tag/4.7.2-stable),
import `project.godot`, and install matching templates through **Editor →
Manage Export Templates**. The shell scripts require a Bash environment;
the Linux installer itself only supports x86-64 Linux.

## Daily development and checks

```sh
tools/test.sh
git diff --check
git status --short
```

Set `GODOT_BIN` if the pinned editor is not the default `godot` command.
The test script imports assets, then runs `tests/check.gd`, nine target campaigns plus six no-chat comparisons in
`tests/economy_balance.gd`, and twelve feature/alternative campaigns in
`tests/promoter_balance.gd`, plus fifteen music/automation/supplier/early-hire campaigns in
`tests/automation_balance.gd` (42 total), then 60 paired ordinary/party scenarios
in `tests/celebration_balance.gd`. It uses temporary
data and configuration directories, preserving your campaign and editor
settings. Run this wrapper rather than running the test script directly:
the tests deliberately create, corrupt, and remove test saves.

Coverage includes all 51 incident cards and their responses, a campaign continuing beyond 365 days, weekly accounts, deterministic save/reload and backup recovery,
management tabs, district navigation, combat damage/guard behavior, tutorial
isolation, Godzilla success/failure, all street chapters, offline income caps,
legacy migration, host availability and announced events. These are headless checks; also play
the affected screens when changing visuals, controls, audio, or mobile layout.

## Code map and gameplay

`scripts/title_screen.gd` is a presentation-only opening diorama using the
existing Blue Hour plate and title-only Anong/Gabby illustrations. Main passes
formatted save information and connects action signals; the title control has no
campaign reference.
`main.title_clock` advances the 3.6-second skippable intro while the boot-menu
branch returns before simulation, offline claims and autosaves. HUD rebuilds
retain this clock so Sound and confirmation do not replay the intro.

| File | Responsibility |
| --- | --- |
| `scripts/main.gd` | Programmatically built management UI, tabs, tutorial, audio, minigame transitions, Godzilla timer |
| `scripts/status_badge.gd` | Reusable tab notification button: green counts, yellow warnings and red alerts, with shared sizing and interaction styles |
| `scripts/campaign.gd` | Campaign dictionary, actions, service simulation, accounting, endings, RNG, saves |
| `scripts/street.gd` | Shared clock/calendar, nightly hours, raids, properties, chapters and events |
| `scripts/economy.gd` | Trading availability, cleaning, customers, pool, promotions, ledgers and offline projections |
| `scripts/street_content.gd` | Venue stages/peaks, clock/raid tuning, chapter goals, event stories and host preferences |
| `scripts/content.gd` | Six staff profiles, events, tours, weather, 51 incident cards, 15 story beats |
| `scripts/city.gd` | Layered venue interiors, available workers, event treatments and Godzilla |
| `scripts/district.gd` | Walkable neighborhood and links back to management tabs |
| `scripts/street_view.gd` | Read-only shared street activity, clock lighting and pedestrian/vehicle animation |
| `scripts/windows_updates.gd` | Windows release checks, verified executable staging and update worker |
| `scripts/fight.gd` | Toybox Muay Thai, three opponents, AI, keyboard/touch controls and timed sprite states |
| `tests/check.gd` | Campaign and UI regression checks |
| `tools/audio.py` | Rebuilds the committed music and sound effects |

The default `plan` phase is the live customer economy, with two-real-minute
trading reports and a clock advancing one game minute per real second. Midnight,
not the report boundary, advances the calendar. `scripts/economy.gd` owns shared arrivals, occupancy, orders, pool games,
stock, timed payroll, promotions and forecasts. Manual clicks and bartenders can
only serve real orders. Hosts and dancers attract customers. The UI reports
actual net separately from forecast automatic income. See [the economy guide](docs/ECONOMY.md).

Guided shifts share the same customers, stock and ledger, with decisions at 0,
40 and 80 seconds. The tutorial runs the live economy in a separate model and
steps the clock at specific lessons. Older in-progress saves can still finish
their original incident-based shift. Godzilla is announced
through the street event system, including the repeatable festival.

Milestone chapters replace the day-based story schedule. The old story cards
remain readable for saved incidents. Debt no longer forces a game over; idle
trade can fund repayment in Empire. The campaign continues past day 365.

GDScript composes the generated texture catalog with live customers, pool timers,
role-aware staff animation and event effects.
Outdoor layers use `tools/prepare_street_art.py` for a scoped rebuild, also called
by the full art packer. It packs eight district plates, eight reusable clock-based
street underlays and the walking/scooter/car atlases. Existing room PNGs remain
unchanged; `Art.room_shell` caches an aperture-only alpha cutout over those layers.
Use `tests/preview_street_activity.gd` through `tools/preview-art.sh` to inspect
activity, daylight, all nine venue openings and animated traffic.
Keep mouse, keyboard, touch, scrolling, and Android back behavior in mind
when changing interface code.

## AFK live play and background catch-up

`scripts/street.gd` owns optional schema-17 `street.afk`, pure `afk_status`,
normal-action purchases in `afk_tick`, rat recovery and the assisted monster
outcome. `economy.advance_contracts` retains an optional boolean `renew_on` at
expiry so AFK rehire restores the rota. `campaign._read` validates both optional
fields; loading grants nothing. No save-version bump is needed for these
additive fields. `main.gd` presents the toggle, explanation and tutorial copy,
and suppresses notices without creating transactions. Startup/update workers
still return before all live work. `street.claim_offline` routes normal AFK plan
state through `advance(1)` rather than `economy.offline`. The two-hour AFK
window spans foreground inactivity and absence. `street.afk_until` saves its
wall-clock deadline; Resume starts a new window after catch-up. Old pending
claims preserve completed work and stop queuing time past the new cap.
`main` requests deferred work, handles
it in eight-millisecond frame budgets and saves every two seconds plus ordinary
checkpoints. Android pause suppresses foreground processing; duplicate resume
notifications cannot claim elapsed foreground time.

Optional schema-17 `street.afk_catchup` stores total/remaining seconds and starting
cash/day; `street.afk_report` records actual elapsed seconds, start/end day and
net balance change. Validation rejects malformed fields. A consumed second is
recorded before its tick can emit a checkpoint. Menu loading is read-only; Resume
or Android return starts work. Explicit minigames/decisions and practice exclude
AFK catch-up. AFK-off retains the existing bounded manager estimate.

`tests/afk_check.gd` covers incident fees, recovery, rat progress, Godzilla and
festival outcomes, all preparation gates, existing staff renewal, save validation,
menu pauses, read-only UI and popup suppression. Run it through `tools/test.sh`
so save fixtures remain isolated. AFK visual states are in the `afk-*` filter of
`tests/preview_economy.gd`.

## Tour manager and guide training

`campaign.gd` owns tour upgrade quotes, purchases, guide fees and automation;
`street.gd` emits `tour_manager_requested` only during live fixed ticks. Fresh,
loaded and tuning-copy campaigns connect the same handler. `economy.gd` applies
per-guide trained appeal and weighted referral attribution within bounded demand.
Optional schema-17 `street.tour_manager` (0–3), `tour_manager_on` (boolean),
`staff[].tour_training` (0–2) and `tour_route` (route index) validate on load.
Absence means no purchase, baseline guide skill and Market loop. The guide list
and detail controls use pure offers; no UI read books or spends. Regression
coverage is in `tests/tour_manager_check.gd`; previews use `tour-manager-*`.

## Saves and settings

Pattaya Kings pins the **pre-rebrand** desktop user directory explicitly:
`Godot/app_userdata/Pattaya After Hours` on Windows/macOS and
`godot/app_userdata/Pattaya After Hours` on Linux/BSD (the `linuxbsd` feature
override). Android keeps its original package ID and signing key. No files are
moved, copied, renamed or migrated by the title change. Campaign, backup,
pre-prestige archive and settings remain in place. `tools/test-branding.sh`
seeds a disposable old-name project and boots the current one against the same
isolated data root, checking progress, settings and read-only menu behavior.

The Windows updater and published download filenames intentionally retain
`PattayaAfterHours`; public application/launcher labels and release headings
use Pattaya Kings. The [website/browser port](docs/design/PATTAYA_KINGS_WEBSITE.md)
is implemented in `website/`; see its [build/deployment guide](website/README.md). `tools/prepare_brand.gd` packages the new logo and
icons without regenerating production rooms or characters.

The bottom-right version button exports formatted JSON from `main.debug_report()`.
The versioned report envelope contains build/engine/platform, UTC capture time,
UI context and the complete campaign dictionary. `campaign.rng` is refreshed
from the live generator on a deep copy, preserving 64-bit RNG state as a string.
This reads in-memory state (including the loaded campaign on the boot menu),
without checkpointing, migrating, forecasting or claiming offline time.
`debug_export.gd` captures that string once, pauses the scene tree and opens a
native Save dialog, with an in-engine filesystem picker fallback on desktop.
It writes only the chosen report and restores the prior pause state on success,
cancellation or failure. The filename includes the game day and UTC timestamp.
Android uses `DisplayServer.file_dialog_show` and passes its `content://` result
directly to `FileAccess`, without appending extensions to document IDs. This is
the pinned engine's [Storage Access Framework contract](https://raw.githubusercontent.com/godotengine/godot/4.7.2-stable/doc/classes/DisplayServer.xml).
No additional Android storage permission or plugin is needed. Picker-related
activity pause/resume notifications skip saves and offline claims in either
callback order. Campaign, backup and settings destinations are rejected.
Practice and tuning contexts are marked. No save-schema or economy changes.

On default Linux installations, campaign files live at:

```text
~/.local/share/godot/app_userdata/Pattaya After Hours/
    campaign.json
    campaign.backup
    settings.cfg
```

Godot's `user://` path varies by OS and `XDG_DATA_HOME`. Back up both campaign
files before experimenting with save changes. Writes use a temporary file,
preserve a backup, and store RNG state so decisions resume deterministically.
Staff records retain individual training, service progress and contract minutes.
Old staff inherit their venue training; their missing contract fields migrate to
a ten-day term before normal offline catch-up. Expiry keeps the record available
for manual rehire. Regenerate the original waiting bell with
`python3 tools/order-chime.py` (standard library only).
Story fights reload at the beginning of the bout. Optional Toybox wagers use
`toybox_wager_day` to keep the daily limit on reload. A saved debit buys one
live bout, which ends if the application closes.

Changes to the save flow must preserve the boot menu's read-only state: startup probes the save and
backup, but only Resume claims offline time and checkpoints it. New Game and
in-game restart write a fresh campaign immediately without retaining the old
campaign as a recovery backup. No simulation, autosave or application-resume
claim runs while the boot menu is open.

Schema 5 adds `tick_fraction`, per-venue action levels and refill durations, and
per-customer chat state. Action deadlines are fractional foreground seconds;
`_restore_numbers` preserves these explicit fields while restoring legacy integers.
`Street.advance(delta)` drives fixed one-second simulation steps from frame time.
Do not run both `advance` and `tick` for the same elapsed interval.

Changes to the save dictionary need compatibility handling; the current schema
version is 17. Promoter roster/commission fields and fractional offline accounting
are migrated without granting purchases. Keep whole-pack delivery and commission
settlement inside `economy.gd`; UI/animation code must not mint receipts.
Manager income is a separate model-owned receipt, not a drink. Stock lots retain
paid costs across supplier upgrades. The five-second net sampler runs only in
the shared foreground clock; UI reads its last sample without awarding anything. `Street.new(state)` migrates version-one/two
properties, stages, hires and finances. Older stage-2+ beer bars receive their
pool table; queues start empty. Existing version-three pool games gain stable
table IDs without changing fees or timers. Load validates
the street shape, v4 clock/prep fields, v5 action timers/levels and v6 promoter/
commission fields plus v7 automation, tier, inventory-cost and rate-sample fields
before accepting a save. Version-three
queues, stock, promotions, paid/free pool identity, money and owned progress are
preserved; migration starts at noon on the existing day with clean venues. New
saves retain nightly permissions, raid counters, cleaning progress, heat cooling
and the separate offline projection cursor. Raids request an immediate save
after the completed live tick. Offline credit is claimed in the UI
on choosing Resume or resuming an active application and saved immediately;
foreground saves move the timestamp watermark forward. Tutorials remain isolated.

## Browser builds

Run `tools/build-web.sh` with the pinned templates to create the portable site
and web ZIP. `website/` is excluded from native exports. Cloudflare packaging,
atomic deployment and rollback are documented in [website/README.md](website/README.md).
Browser saves use IndexedDB on the canonical HTTPS origin; they are separate
from native saves. `scripts/web_lifecycle.gd` owns visibility adaptation only,
and the existing street/campaign code still owns all catch-up and saving.

## Desktop builds

```sh
env -u ANDROID_HOME -u JAVA_HOME tools/release.sh
```

This exports Linux x86-64, Windows x86-64, and universal macOS archives plus
`PattayaAfterHours-linux-x86_64.AppImage` into ignored `dist/`, adds license
notices, produces `SHA256SUMS.txt`, and runs isolated headless startup checks
of both Linux formats. The main-branch release workflow publishes all packages;
the local script does not publish releases.

`tools/appimage.sh` packages an existing `dist/linux/PattayaAfterHours.x86_64`.
It verifies pinned appimagetool 1.9.1 and type-2 runtime 20251108 downloads before
use, caching them under `${XDG_CACHE_HOME:-$HOME/.cache}/pattaya-after-hours/appimage/`.
Both packaging and startup checks use extraction mode, so CI needs no FUSE.
The AppImage includes the production icon and license notices, forwards launch
arguments, and keeps Godot's normal save path. It requires the same host graphics
support as the Linux ZIP; Linux distribution compatibility still needs testing.
Windows is unsigned; macOS uses ad-hoc signing and is not notarized. Building
those archives on Linux does not replace testing them on their target OS.

## Android development and releases

Install JDK 17, for example [Eclipse Temurin](https://adoptium.net/temurin/releases/?version=17),
and the [Android SDK command-line tools](https://developer.android.com/studio#command-tools).
In Godot **Editor Settings → Export → Android**, configure:

- Java SDK Path: the JDK directory containing `bin/java` and `bin/keytool`.
- Android SDK Path: the SDK directory containing `platform-tools/adb`.

For this pinned engine, API 36 and build-tools 36.1.0 are the setup used on
this machine. With command-line tools installed, they can be installed using:

```sh
export JAVA_HOME="$HOME/.local/opt/java/temurin-17"  # Adjust for your JDK.
export ANDROID_HOME="$HOME/Android/Sdk"             # Adjust for your SDK.
export PATH="$JAVA_HOME/bin:$ANDROID_HOME/platform-tools:$PATH"
"$ANDROID_HOME/cmdline-tools/latest/bin/sdkmanager" \
  --sdk_root="$ANDROID_HOME" \
  "platform-tools" "platforms;android-36" "build-tools;36.1.0"
tools/prepare-android.sh
mkdir -p dist
godot-4.7.2 --headless --path . --export-debug Android dist/PattayaAfterHours-debug.apk
```

The Android preset uses Gradle to include the AFK notification receiver.
`tools/prepare-android.sh` installs the pinned Android source template into
ignored `android/` and injects the local notification bridge. Gradle uses its
bundled wrapper and the template’s native libraries. The release script runs
the preparation automatically. Android schedules the alert without a server;
notification permissions and battery settings control delivery.
Godot creates a local debug keystore. A debug APK cannot update an installed
release APK signed with a different key. Use a separate test device/profile
when preserving an existing installation's data matters.

For a release, obtain the existing signing key through the project's secure
handover channel. Set `ANDROID_HOME`, `JAVA_HOME`, and:

```text
GODOT_ANDROID_KEYSTORE_RELEASE_PATH
GODOT_ANDROID_KEYSTORE_RELEASE_USER
GODOT_ANDROID_KEYSTORE_RELEASE_PASSWORD
```

Then run `tools/release.sh`. Do not put credentials in commands committed to
Git. Retain the existing package ID and signing identity, and increase
Android `version/code` before publishing. The existing release script enables
Android when both SDK/JDK variables are set and requires release credentials;
use the desktop-only command above when those credentials are unavailable.

References: [Godot Android export guide](https://docs.godotengine.org/en/stable/tutorials/export/exporting_for_android.html)
and [4.7.2 Android exporter source](https://github.com/godotengine/godot/blob/4.7.2-stable/platform/android/export/export_plugin.cpp).
The pinned source is authoritative for version-specific SDK defaults.

## Automatic releases

Every push to `main` runs the campaign checks and exports the Windows, Linux,
macOS, signed Android and single-threaded Web builds. GitHub publishes a release after the files and
checksums are ready. The workflow run number sets the patch version and Android
version code without committing version changes. Retry a failed run from the
Actions tab to reuse its version.

The `game-release` GitHub environment is limited to `main`. Its
`ANDROID_KEYSTORE_BASE64` and `ANDROID_KEYSTORE_PASSWORD` secrets provide the
existing Android signing identity. The workflow checks the APK against the
published signing certificate before release. Manual exports still work as
shown above. Avoid hand-numbering public releases in parallel with the workflow.

## What to include in the repository

- `project.godot`, `main.tscn`, all `scripts/*.gd`, and their `.gd.uid` files.
- Original `assets/`, including the font, audio, icons, and `.import` sidecars.
  Godot generates the imported cache separately under `.godot/`.
- `tests/`, executable `tools/` scripts, `.godot-version`, the checksum
  manifest, and `.github/workflows/test.yml`.
- `export_presets.cfg` with portable options and no signing secrets.
- `README.md`, this guide, screenshots in `docs/`, and license notices for
  the game, Godot, and bundled font.
- Any new source assets, generation scripts, and licenses needed to reproduce
  a change. Document additional dependencies and the command used to verify it.

Keep `.godot/`, `dist/`, personal saves, editor settings, downloaded engines,
SDKs, JDKs, signing keys, passwords, and local environment files out of Git.
The current ignore rules exclude build caches, exports, and common keystore
extensions; add appropriate rules before introducing other local files.

When upgrading Godot, update `.godot-version`, `project.godot` feature version,
this guide/README, installer checksums, the CI version checksum, and any
version-specific settings filename in `tools/release.sh` together. Reinstall
matching templates and run tests plus exports before handing over.

## This machine

Prepared on **25 November 2026**, Ubuntu 26.04.1 x86-64:

- Original graphics workspace: `/home/zak/projects/pattaya-after-hours`.
- Consolidated gameplay/art/build checkout: `/home/zak/projects/pattaya-release-integration`.
  Check `git branch --show-current` before editing or building.
- Godot: `/home/zak/.local/bin/godot-4.7.2` (also available as `godot`).
- Matching templates installed in the standard user template directory.
- JDK 17: `/home/zak/.local/opt/java/temurin-17`.
- Java commands (`java`, `javac`, `keytool`, `jar`, `jarsigner`) linked in
  `/home/zak/.local/bin` for terminal use.
- Existing Android SDK: `/home/zak/Android/Sdk`; paths configured in Godot.
- Existing local editor shortcut (legacy label): **Pattaya After Hours — Godot Editor**.
  The packaged game's launcher is **Pattaya Kings**; this machine-specific editor
  shortcut is independent of the game's branding and save paths.
- No production Android signing key was installed as part of setup.

Verified during setup: the full automated suite passes; tests preserve the
real editor settings; the game starts with hardware OpenGL rendering; Linux,
Windows, and macOS release archives build and pass their checksum checks;
the exported Linux game passes its headless smoke test; and the Android
debug APK builds and passes `apksigner verify`. Windows/macOS execution and
Android device playtesting remain target-device checks.

Generated builds are available in local `dist/` and are intentionally not
tracked. The combined changes are committed on a development branch; setup/build commands
do not publish a release.

Open the application shortcut or run:

```sh
godot-4.7.2 --editor --path /home/zak/projects/pattaya-release-integration
```

## Artwork and visual checks

Final textures live in `assets/art/`; `scripts/art.gd` is the shared catalog.
Generation receipts, reference images and packing recipes live in `art/`, which
is excluded from imports and exports. See [art/README.md](art/README.md).

```sh
python3 tools/prepare_art.py
GODOT_BIN=godot tools/test.sh
tools/preview-art.sh /tmp/pattaya-art-preview
python3 tools/review_art.py /tmp/pattaya-art-review
```

The preview runner creates its own temporary save directory. It covers all nine
venue stages, eight properties, staff absence and closures, every event, drawers,
tutorial and managed shifts, district destinations and walking directions,
fighter states, and monster outcomes. Use `PATTAYA_PREVIEW_FILTER='fight-*'` (or comma-separated patterns) to
capture one group. Set `PATTAYA_PREVIEW_RESOLUTION=1560x720` to check a wider
landscape window. Run with a graphical display; the headless renderer cannot
capture production artwork. `tools/review_art.py` makes light/dark alpha-edge
sheets and atlas playback GIFs; in-engine captures remain authoritative.

The Linux export smoke test also uses isolated user data. Desktop exports and
an Android debug package are local verification artifacts, not publication.

The economy-specific preview runner is selected with
`PATTAYA_PREVIEW_SCRIPT=tests/preview_economy.gd tools/preview-art.sh /tmp/economy-review`.
It covers pool timers, promotions, recovery and the same real-customer UI. Both
preview runners use realistic role assignments and customer fixtures; they do
not substitute decorative crowds for actual occupancy.

## Calendar celebrations and save schema eight

Street owns celebration start/end, the two-day reminder and story rotation.
Economy applies the flagship's temporary demand/timing rules and records actual
transactions. The UI reads countdown/report state and City draws temporary
bunting over existing art. Keep menu/countdown reads pure and exclude calendar
bonuses from offline forecasts. Save schema 8 added the active/last ledger
and guest patience; v7 ownership and money remain intact. Use the `party-*`
economy preview group and celebration regressions when changing this flow.

## Staff readiness and save schema nine

Staff recovery is a saved `service_ready` deadline on the foreground action clock.
Economy settles one real order, then records that person's next deadline,
`last_served` and `drinks_served`. UI and City only read these fields. Keep staff
before owner auto-serve in the live tick, without changing manual action timers.
Schema 9 preserves fractional deadlines and converts old partial work once.
`tests/staff_ready_check.gd` covers ready service, toggle/reload protection, stock,
queue sharing, owner separation and migration. The `staff-ready-*` economy preview
group checks the top-right portrait roster, real serving poses and purchase price.
`main.gd::update_bartender_hud` only reads staff deadlines and availability; it
never serves or settles tips. Levels display training plus one. Full rosters
scroll after four visible rows, and the shared pending tip jar includes bonuses.

Owner relief dispatch belongs to `economy.gd::owner_relief_needed`, called after
staff service. UI status reads this predicate without settling sales. Renewal
quotes use `rehire_offer` for both validation and frontage UI; contract state is
part of `street_ui_state` so expiry does not depend on a changed history notice.
No save schema change is needed for these rules.

`street.gd::chapter_requirements` supplies chapter advancement and next-step
readiness. `next_goal` is read-only guidance; `main.gd::show_next_goal` navigates
and scrolls only. The balance runner records manager timing and gaps between
purchases that improve the business (excluding routine stock and renewals).
`tests/balance_guidance_check.gd` covers exact-price boundaries, saved ownership,
local milestones, guidance purity and UI navigation. No schema change is needed.

`street.gd::night_prep_tick` owns nightly clean-up and the delayed noon skip.
The street UI exposes cancellation and signals whether its control can be seen;
it never decrements a countdown itself. Schema 10 validates `street.night_prep`
and migrates older saves with no pending jump. `tests/night_prep_check.gd` covers
completion, cancellation, reload, offline exclusion, late venues and migration.

Schema 11 adds `street.tip_night` and venue tip counters/reports. `economy.gd`
earns tips only on a first served drink and settles them outside normal sales
ledgers; `street.gd` triggers counting at nightly closure or legal manual skip.
The shared recovery action accepts `emergency_stock` for an eligible open venue,
so UI does not perform an independent cash grant or discard existing orders.

## Standard drink price update

Venue base prices now use ฿80/100/120 and supplier units ฿38/38/36/34/32/30.
This requires no new save fields: schema 11 retains saved quotes and FIFO costs,
with validation extended to the new maximum stock cost. `LEGACY_STOCK_COST`
backfills pre-lot inventory/reports; `CONSIGNMENT_COST` stays ฿14 for live and
offline recovery. Do not use the ordinary purchase cost for old consignment.
`drink_prices_check.gd` verifies settlement across venue types and old-tab/lot
preservation; current pricing and balance evidence live in the economy/testing docs.

## Stage-two income and schema twelve

`scripts/street_content.gd` owns club tier prices, regular thresholds, invitation
shares, extra stay, music intervals and staff service intervals. `economy.gd`
owns read-only club offers/forecasts, purchases, visit entitlement and settlement.
`club_level` belongs to the venue; `customer.club` is fixed when admitted. Higher
club levels affect future arrivals only. No extra simulation runs in the UI.

Schema 12 retains those fields and validates the expanded music range. Versions
1–11 retain their investments, deadlines, quotes, budgets and stock costs, with
club level zero and no retroactive membership or cheaper-manager refund. Advanced
training uses the existing person record and saved service deadline. Music uses
the existing equipment level and leaves current repeat timers intact.

The normal isolated test wrapper includes `regulars_club_check.gd`, two new
fresh-campaign routes and `regulars_club_balance.gd`. Render `club-*` states with
the economy preview runner for the offers on the production artwork.

## Commission removal and shorter pool

Schema 12 stays compatible. On load, clear uncharged promoter carry and visit/
order flags; preserve all paid commission and historical ledger costs. Zero-rate
settlement also ignores commitments still present in a live dictionary. Forecasts,
offline estimates and hiring break-even calculations must not apply the former
10% deduction. `POOL_SECONDS` is 30 for new games and forecast throughput; never
replace a saved game's remaining time or fee on load.

## Named entertainer Daisy

`hire_daisy` uses the ordinary host hire and then assigns the appended
`StreetContent.DAISY_HOST` ID. Existing host IDs and Gabby's optional identity
stay unchanged. The action is restricted to Hostess bars and one roster place
across the street, including expired contracts. Daisy keeps the host role;
normal rota, training, booking, contract-ageing and renewal paths own her state.
`tests/daisy_check.gd` covers the model and visible hire/renewal controls.
Her art and dedicated economy previews use the shared catalog and city renderer.

## Named bartender Gabby

`hire_gabby` delegates to the existing bartender hire before attaching the
optional `identity: "gabby"` field. Old team records retain their existing art
and rules. Schema 12 validates the optional identity; no migration rewards or
new counters are needed. `staff_service` adds her bonus only after `serve`
succeeds, using the existing saved/settled `bonus_tips` jar. `gabby_check.gd`
covers purchase, service, reload, renewal and once-only settlement.

## Profit cycle and schema thirteen

`street_content.gd` defines `BEER_CAPS`, audience one-round chances and expanded
service/music intervals. The live model assigns a saved plan at admission,
transitions waiting → drinking → finished, and releases the seat after the final
drink plus any bounded pool obligation. Legacy visitors keep `visit_phase=legacy`
and their saved lifetime/quotes/timers. Completion is distinct from sales and
nightly first-drink tips. Existing reports gain zeroed timing/completion fields.

`business_summary()` and `visit_lines()` are pure reads. The UI displays actual
customer contribution separately from earned management bonuses; no accounting lives
in the HUD. Cyan glasses use actual drinking state. `base_traffic()` grows one
shared supply using the highest owned beer sign; forecasts substitute candidate
bars into that same competition. Offline forecasts use expected variable rounds
and visit duration; visitor totals remain labelled estimates.

`profit_cycle_check.gd` covers lifecycle, pool, stage gates, preserved deadlines,
new/legacy saves, pure reports and UI. `profit_cycle_balance.gd` adds matched
bottleneck scenarios and fresh click-heavy/balanced/mostly-idle investment routes.
No grants, forced waiting or changed baseline policy hide pacing misses. Use
`PATTAYA_PREVIEW_FILTER='cycle-*'` with the economy runner for locked tiers,
visit/profit views and the 32/34-person production-art capacity cases.
See [design](docs/design/PROFIT_CYCLE.md) and [verification](docs/TESTING.md).

## Venue lease quotes

`street.lease_quote(kind)` is the shared read-only source for Empire and purchase
settlement. Repeat counts exclude the slot-zero inherited beer bar; ordinary
owned venues count even if loaded from older saves. Type 1's display label is
Hostess bar without changing numeric save IDs or artwork. Prices/offers derive
from existing ownership/date fields, so this feature needs no schema bump.
`lease_check.gd` checks exact-price boundaries, exact settlement, repeats, live offer
expiry, save preservation, manager gates and the real UI. `lease_balance.gd`
compares fresh beer/hostess/gogo expansion routes with bounded street demand.
Economy previews use `lease-*` at ordinary and wide resolutions.

## Host booking controls and schema fourteen

`economy.gd::bar_fine_offer` is the pure shared gate for the HUD, Service and
`accept_bar_fine`. `return_hosts` clears only completed timed bookings;
`auto_bar_fines` invokes the same settlement on live ticks. `street.advance`
checks fractional returns as well as fixed economy ticks. `end_shift` preserves
new timed absences and the bed-race runner while finishing old untimed absences.

Content defines host appeal, fees, training costs and automation cost. Schema 14
validates saved host levels, deadlines, absence indices, automation flags and
booking reports, and preserves fractional `host_return` in number restoration.
JSON absence indices are normalized before matching against roster indices.
Older saves receive zero levels/ownership and retain legacy absence timing.

`tests/bar_fine_check.gd` covers pure offers, fees, demand/budgets, consent,
availability, thirty-second return/reload, stage/price gates, upgrades,
automation, expiry/rehire, offline exclusion, old-save migration, validation,
UI acceptance and compatibility with the bed-race runner. Use `barfine-*` with
the economy preview runner for the room card, Service and upgrade controls.

## Hosted rounds and schema fifteen

`economy.gd` owns `hosted_offer`, `invite_hosted`, `serve_hosted`, `hosted_tick`
and `auto_hosted`. Sponsored orders share pending/stock/service and owner-relief
checks. `street.advance` settles fractional hosting completions; only real service
settles receipts. `hosted_fields` supplies defaults; old guests get interest -1.
Schema 15 preserves `host_deadline`/`host_buzz_until` fractions and validates
unique active pairings and dedicated receipt counters.

Good Company and Service share model offers. City draws POUR/CHEERS from actual
activity and keeps the host on the floor. `hosted_drinks_check.gd` covers payment,
stock, matching, saved quotes, limits, cooldowns, timeouts, Buzz, automation,
offline exclusion, migration and visible controls. Preview with `hosted-*` in
the economy runner. Forecasts remain ordinary-trade estimates.

## Schema 17: shared account and named costs

`finance.gd` owns shared cash movements, bounded recent transaction history and
migration. Schema-16 bank + venue tills + reserve consolidate into `s.cash`;
pre-16 shared cash + reserve retain their total. Venue cash fields are removed.
No money or assets are granted. Schema validation accepts earlier saves and
validates current history, integer cash and bonus carry. Practice is isolated.

`economy.gd` keeps venue reporting while charging/crediting shared cash. Its
`operating_breakdown` explains the unchanged rate as rent, electricity and
on-duty wages; quotes require only the listed purchase price. `count_tips`
clears an earned venue jar once; `close_and_count` and normal nightly closure
share it. Paid tips remain outside trading samples and manager bonuses.

The Money HUD shows the shared balance and existing street-wide five-second
sample. Money & costs reads model history and named rates. Navigating never
moves money, settles tips or charges a bill. `street.fund_and_buy` retains its
internal callable name for existing callers but performs one direct purchase,
with no transfer. The quoted price guard prevents stale tier purchases.

Use `tests/finance_check.gd` through the isolated wrapper for conservation,
exact-price boundaries, tip recovery, named transactions and UI. The finance
preview group covers shared money, renovations, leases and an empty-fridge
recovery. See [finance rules](docs/design/FINANCE_AND_GROWTH.md).

## Staff discovery assets and saves

`tools/prepare_staff_pack.py` deterministically packs and installs the eight
new staff atlases/portraits; the general art builder calls it too. The profile
table is `StreetContent.STAFF_TALENTS`. Keep identities stable: schema 17 accepts
optional `street.hiring_seed`, named `person.identity`, `bar.talent_tips` and
`last_tips.talent`. Migration grants no discoveries or tips. Recruitment uses a
separate saved stream only after a paid valid hire. See
[staff talents](docs/design/STAFF_TALENTS.md) for economy and role rules.

## Toybox combat impact

`fight.gd` owns transient hit pauses, impulses, launch/landing recovery and move
selection. Down + Kick sweeps, airborne Kick throws a flying knee, and
Forward + Kick throws a roundhouse. Forward + Punch up close throws a standing
knee. The elbow is a separate close-range attack. Active-window overlap prevents
a slow frame skipping contact. Guarded hits deal reduced damage.
`fight_impact_check.gd` checks spacing, frame skips, launch recovery, guard,
flying-knee input and K.O. scoring.

## Opening-week events and contract exits

See [the feature plan](docs/design/FIRST_WEEK_AND_RECRUITMENT.md).
`OPENING_NIGHTS` is data in street content. The street owns event timing and
reports; economy forecasts remain read-only. `end_contract_offer` owns the live
quote and `end_contract` checks commitments, removes the person, repairs indices
and settles the refund. UI callbacks bind the person to reject stale selection.

Schema 17 adds optional `person.contract_paid`, `street.former_staff`, and
`bar.gabby_tip_ceiling`. The last is validation metadata for earned Gabby tips
after she leaves, never an earning source. Archived skills/counters are integers;
service deadlines retain fractions. Saves receive no free staff, tips or money.
Tests use `tests/recruit_fixture.gd` to select a deterministic random draw through
the real paid hiring action; production UI cannot directly hire named floor staff.


## Buffalo Derby

The race model, public odds, form and automatic strategies live in
[`scripts/buffalo`](scripts/buffalo). The model adapts the MIT-licensed local
Race the Nags Godot implementation. See the bundled
[Race the Nags notice](assets/Race-the-Nags-LICENSE.txt).

The optional schema-17 `buffalo_derby` field carries the current visit, two modes'
records and presentation choice. The session saves stakes and settlement through
the normal campaign checkpoint and cashbook. Money-changing saves roll back on
error, including the snapshot and cashbook. The race's independent RNG state
and fractional elapsed time survive reload. Model history generation uses a
third, isolated simulation. Use `PATTAYA_PREVIEW_SCRIPT=tests/preview_buffalo.gd
tools/preview-art.sh` for the full-screen UI and finance preview.
