# Prestige seasons — 29 November 2026

User-authorised production feature, IF-08. A completed street can continue
indefinitely, or the player can deliberately begin another season with a more
upmarket flagship and their trained colleagues available to return.

## The reset

Empire → Seasons previews the next room, reward, audience, retained crew and
exact opening money. Review opens a second explicit confirmation. The festival
must be complete, normal plan play active, and any event or AFK catch-up finished.
Practice and tuning copies cannot reset a real campaign. AFK never prestiges.

The status beside Review and confirmation names the current blocker. Event warnings
show time until the event starts, active timed events show remaining trading
seconds, and Rat Plague shows rats left. Paying for preparation does not bypass
the restriction. The panel runs normal live time and updates eligibility without
replacing the pressed button during routine HUD refreshes. Final confirmation
revalidates the model. Festival eligibility and optional bonus stars are separate;
buying all equipment is never a reset requirement.

A new season starts on day one, with one stage-one flagship, twelve drinks and
฿1,500 plus any previously purchased Opening fund ranks. Initial campaigns still
start with ฿228. Old cash, tips, property, equipment, contracts, local reputation,
customers and chapter/event progress reset; no sale or refund of old assets is
implied. The AFK preference carries over. Tour agreements and the tour manager
reset, but personal guide skill/training and preferred routes remain.

All current floor and frontage workers, including expired contracts, enter the
career roster with their service, audience and host training intact. Named
former workers in the existing training archive also join it. Already unassigned
career staff carry forward once. Service deadlines belong to the old time line;
a new paid contract starts ready, with no old orders or sales replayed.

Team → Career roster filters by role and pages eight people at a time. Rehiring
costs the usual ฿1,200 bartender/promoter or ฿4,500 host/dancer ten-day contract,
requires cash and a free compatible position, and never rolls recruitment RNG.
Retained training works immediately even in a stage-one room; gates still apply
to purchasing further training. Named identities on the bench remain unavailable
to random hiring. Deliberately ending a floor contract in later seasons returns
the person to the bench, retaining training and cumulative served-drink history.
AFK renews assigned expired contracts only; it never hires from the bench.

## Rewards and lasting benefits

Stars are awarded atomically with the new season, never by repeatedly opening
menus or hosting another festival within the same season:

- 1 for completing the festival.
- +1 for all eight owned venues reaching stage three.
- +1 for completing the selected season's two optional objectives.

Each benefit has three ranks, priced at 1, 2 and 3 Legacy Stars respectively.
Stars are not money and cannot buy ordinary supplies or contracts.

| Benefit | Per rank | Timing |
| --- | --- | --- |
| Opening fund | +฿750 new-season starting money | The next reset after purchase |
| Cellar planning | +12 stock spaces at every venue | Immediate; buys no stock |
| Word of mouth | +1 potential visitor per minute, one shared street pool | Immediate; service, capacity, budget and stock still limit sales |

Maximum permanent effects are ฿3,750 opening money, +36 storage per venue and
+3 shared potential visitors/minute. No infinite multiplier changes first-run
pacing or manufacturing of orders. Stars can remain unspent after all perks cap.
The last twenty season summaries retain theme, day, cash, venues, real drinks and
stars. Total earned stars and the career roster persist beyond that history window.

## Different seasons

Choose a theme before resetting. Event-specific audience mixes still override
the ordinary theme during their actual live events. AFK catch-up advances real
objectives; AFK-off estimated earnings do not.

| Theme | Local / tourist / nightlife | Optional objective, season 2 |
| --- | --- | --- |
| The Next Big Thing | 40 / 35 / 25% | Relaxed run, no objective star |
| Local Legends | 60 / 25 / 15% | 800 happy local visits and 50 paid pool games |
| Postcard Nights | 25 / 55 / 20% | 700 happy tourist visits and 600 gogo drinks |
| Velvet Headliners | 20 / 30 / 50% | 100 paid hosted rounds and 1,200 gogo drinks |

Each additional season adds 100 to visitor/gogo goals, 10 to pool goals and
20 to hosted-round goals, up to twenty increases. Count paid pool games at start,
completed happy visits at departure, and hosted/gogo orders only on actual sale.
Free games, invitations, bar fines, forecasts, offline estimates and migration
produce no objective progress. These are optional play goals, not daily deadlines.

## Increasingly upmarket rooms

Season two opens the emerald-and-brass **Jade Lounge**, season three the sapphire
rooftop **Skyline Terrace**, and season four the ivory-and-gold **Grand Lotus**.
Each has a new authored room and counter geometry. Later Grand Lotus collections
add numbered honours and changing floor inlays; seasons continue without an end.
Only the flagship receives the prestige room. Other leases retain their three
original venue types and three renovation stages.

Architecture is cosmetic. Stage and purchased equipment still determine capacity,
service and appeal. Fridges, fans, screens and pool tables are shown from ownership;
no customers or staff are baked into these backgrounds. Actual customers and
bartenders use matching counter positions. Renovations retain their ordinary costs.
Exact built-in ImageGen prompts: [room recipes](../../art/recipes/prestige-rooms.json).

## Saves and implementation

Optional schema-17 `career` stores season, unspent/earned stars, perks, theme,
objective counters, next person ID, bench and history. Roster entries retain
ID/name/identity/role/host, three training tracks and cumulative real sales.
Assigned returning staff carry `legacy_id`, `legacy_name` and `career_sales`.
The flagship saves `prestige_level`. Strict validation rejects duplicate IDs or
named identities, inconsistent star accounting, bad roles/hosts, fractional
training and malformed histories. Old campaigns get empty career metadata only.
The roster supports 4,096 people; the preview blocks a reset exceeding that limit.

`prestige.gd` owns pure quotes, career collection, objectives and star purchases.
`campaign.start_next_season` assembles an independent candidate, writes the full
old campaign to `user://pre-prestige.json` through a temporary file, then saves
new progress through the normal atomic save path. Only a successful save swaps
the live model and RNG. Failed writes leave the current run untouched. The archive
is protected from the debug exporter and is replaced at the next successful
archive step; normal save/backup recovery remains available.

The archive is a manual recovery aid, not an automatic rollback or second income
source. To restore it, close the game and copy it over campaign.json after backing
up the current file. Restoring discards later progress, including later stars.
Never restore it over a personal save during automated verification.

## Verification

`tests/prestige_check.gd` covers complete roster retention, repeat-safe rewards,
archive and replacement-save failures, migrations, malformed careers, paid rehire,
benefits, real objective accounting, AFK continuation, UI confirmation/cancellation
and authored room/equipment variants. `tests/preview_prestige.gd` captures preview,
confirmation, roster, benefits and starter/developed rooms through preview-art.sh.

An isolated copy of the supplied day-13 endgame report completed its festival
through live AFK ticks, then opened Jade Lounge with two stars. All 52 workers
and their training matched the pre-reset roster exactly, including named talents;
the new save and a paid trained rehire passed normal validation/reload. The source
attachment and personal campaign were not changed.

In a matched ten-minute automated opening with the same seed, funding, one
bartender and paid supplier deliveries, retaining training level six served 74
drinks, earned 39 happy visits and ended at ฿2,964. The untrained control served
28, earned 12 happy visits and ended at ฿1,108. This measures an early returning-
crew advantage, not a full-season completion-time guarantee. First-run pacing
remains governed by the existing full acceptance suite.
