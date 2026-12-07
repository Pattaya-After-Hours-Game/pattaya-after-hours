# Pattaya Kings

[Play in your browser](https://pattayakings.com/play/) · [Website and downloads](https://pattayakings.com/)

The full browser game saves locally on this browser and device. Clearing site
data can remove progress; native downloads keep their own local saves.

## Make the owner yours

**New Game** now opens a paused character creator: enter a name, choose Male or
Female, pick one of six skin tones and select Casual, Tropical, Smart owner or
Nightlife. Each gender has four original hairstyle/outfit presets. Your owner
appears beside Anong and reacts to successful manual Serve, Welcome and Chat.
Tap the owner portrait beside Bartenders to change your profile for free.
Existing campaigns can customise there without restarting; prestige keeps the
same identity. These choices never change business stats.
See [character creation](docs/PLAYER_GUIDE.md#your-character).

![Character creator](docs/character-creator.png)

The game has a new neon crown logo and public name. Existing saves, settings,
Android installs and Windows update downloads retain their original identities;
some technical filenames still say `PattayaAfterHours` for compatibility.
Blue Hour remains your first bar. See the [brand artwork](art/brand/README.md)
and [website build/deployment notes](website/README.md). The portable Web export
ships alongside native release downloads; Cloudflare publication is an explicit
deployment step.

## Prestige: your next big opening

After the street festival, **Empire → Seasons** offers an optional fresh start.
Keep your trained staff in a career roster, earn Legacy Stars and choose a new
audience theme. Rehire colleagues at normal contract prices, with all their paid
training intact. The flagship moves through Jade Lounge, Skyline Terrace and
Grand Lotus, with later numbered luxury collections. The existing street can
keep trading for as long as you like; AFK never resets it. Event restrictions
remain visible beside the reset button, with the event name and live countdown.
The festival unlocks prestige; full equipment upgrades are not required.
See [season rules and rewards](docs/design/PRESTIGE_SEASONS.md) and the
[player guide](docs/PLAYER_GUIDE.md#starting-another-season).


## Updated staff sprites

Anong, Gabby, Dao, Mali, Fern, Nok, Jin, Pim, Copper, Platinum, Ruby and Rose
have refreshed gameplay outfits, including Anong’s directional walking poses.
Existing animation slots, staff identities and saved progress stay the same.
See [the art notes](art/README.md).

## Clearer menus on desktop and phones

The interface now uses opaque plum panels, brighter secondary text, consistent
button padding and clearer scrollbars. The fridge separates drink details from
large Buy / Return / help controls. Street updates wrap to two lines; tap one
to read the complete message. Large HUD balances use k/m/b abbreviations; Money &
costs still shows the exact balance. The existing landscape layout and neon art
remain. [Before and after](docs/ui-polish.png).


## Opening-week momentum and recruitment

Day three brings **Pim’s Soundcheck** and day five **The Locals’ Warm-Up**,
6–10pm at the Blue Hour. These free evenings bring more potential visitors and
quicker rounds before day seven’s full birthday party. Real customers, stock,
service and expenses still determine the profit. Upgrade help now compares
estimated income with owner service and with automation, exposing the next bottleneck.

Gabby and Daisy join the random hiring pools; Nida keeps her separate frontage
hire. Team → select a worker shows **End contract** and the live refund:
**paid contract × remaining fraction × 80%, rounded down**. A ฿1,200 contract
with eight days left returns ฿768. Ending frees the slot; another hire costs the
full price and rolls again. Named staff retain training if rediscovered.
See [the plan and rules](docs/design/FIRST_WEEK_AND_RECRUITMENT.md).


Start with six stools and a warm fridge. Build the Blue Hour into a thriving beer bar, then own a mixed street of hostess bars and gogos. Anong wants a business that lasts. Anton wants a bigger LED screen. Godzilla wants a cold one.

**[Get it on Obtainium](https://apps.obtainium.imranr.dev/redirect?r=obtainium%3A%2F%2Fapp%2F%257B%2522id%2522%253A%2522io.github.rknell.pattayaafterhours%2522%252C%2522url%2522%253A%2522https%253A%252F%252Fgithub.com%252FPattaya-After-Hours-Game%252Fpattaya-after-hours%2522%252C%2522author%2522%253A%2522Pattaya-After-Hours-Game%2522%252C%2522name%2522%253A%2522Pattaya%2520Kings%2522%257D)** · **[Android APK](https://github.com/Pattaya-After-Hours-Game/pattaya-after-hours/releases/latest/download/PattayaAfterHours.apk)** · **[Desktop downloads](https://github.com/Pattaya-After-Hours-Game/pattaya-after-hours/releases/latest)**

![The Blue Hour and its neighborhood at dusk](docs/blue-hour.png)

The current source integrates Gabby and the expanded customer profit cycle, with
existing saves preserved. It includes the full customer cast, New Game / Resume, the day/night
clock, owner cooldowns/Chat and retained staff training. Day seven now brings a
free Anong’s Birthday celebration, followed by weekly neighbourhood parties. Recent updates add music, auto-serve, two-second pouring, supplier discounts,
manager income and a five-second ฿/s display, alongside
a twelve-person compact beer-bar layout, whole-pack deliveries and Nida, an adult
promoter who works outside the entrance. Purchased TVs appear on the wall and
waiting-order dots turn red as patience runs out. Source and release downloads
are tracked separately; the download links above select the latest published build.
See [the current handover](docs/MERGE_HANDOFF.md) for chat and branch status.

## Discover your next star

Hiring can reveal eight new staff members with their own sprites and talents.
Rose pours more slowly but earns bigger tips; Platinum pours in 13 seconds and
adds ฿15 per drink. Entertainers range from Violet's crowd appeal to legendary
Onyx's 3× appeal and ฿30 bonus. New pools start at 70% common, 24% uncommon,
5% rare and 1% legendary. Tap **?** in **Hire floor staff** for current odds.
Select a worker in Team to see their stats. Renewals keep the person you discovered.
See [staff talents](docs/design/STAFF_TALENTS.md) for all eight and tip rules.

## One balance for the whole street

All money goes into and out of one shared account. Tap **MONEY** for
**Money & costs**: see rent, electricity, on-duty wages and recent transactions.
Purchases require only the listed price; there are no transfers or cash reserves.

If you cannot afford stock, **Close & count tips** pauses that venue's running
costs and counts its earned jar immediately. Buy a full pack while closed, then
enable opening. Repeated closing and reload never pay the same tips twice.
A venue closed by its owner or a cash shortage shows **Reopen bar** on the main
screen during trading hours. Restored money enables it; reopening spends nothing.

Bo's consignment recovery remains available if the jar is too small.

Renovations use cash; happy visits, regulars and healthy shifts earn loyalty
appeal. Street marketing attracts one bounded audience shared by all venues.
Managers cost **฿2,000 / ฿6,000 / ฿18,000** and earn **25% / 50% / 75%** of real
drink and paid-pool gross margin. Empty rooms earn no bonus.

Schema 17 combines saved tills, bank and reserve without losing or adding money.
See [finance and growth](docs/design/FINANCE_AND_GROWTH.md) for the current rules.

## Start playing

For bug reports, click or tap the version number at the bottom right, choose where
to save the dated **.json** report, then attach that file alongside a description
of the problem. It includes current progress, upgrades, staff, stock and timers,
plus the build/platform and current screen. The game pauses while choosing a
location; exporting does not change progress or overwrite campaign saves.

The opening pairs illustrated Anong and Gabby with a little neon welcome, then
settles into the Blue Hour title menu in 3.6 seconds. Click, tap or press a key to
skip. **Resume** is highlighted when you have a saved street; otherwise **New Game**
leads. The menu shows your
saved day, shared money and venue count. Time and offline earnings wait until
you choose to play. [See the opening animation](docs/title-intro.gif).

Open `project.godot` in **Godot 4.7.2** and press **F5**, or run from the checkout:

```sh
godot --path .
```

**Attract customers → give them a reason to stay → fulfil orders → earn a profit
→ reinvest.** You start with ฿228, twelve drinks and three opening customers.
Tap **Serve a drink** for a waiting order; use **Welcome customers** when quiet.
Both actions refill over ten seconds. In **Service**, buy **Faster pouring** and
**Better welcoming** to reduce each venue’s cooldowns to eight, six, then four
seconds. Pouring has an additional **two-second tier for ฿5,600**, available from
stage 2. **Have a chat** buys an urgent waiting guest ten more seconds; it shares
Welcome’s timer and takes twenty seconds to recover. Refill bars are green
when there’s room to welcome, a guest needs Chat, or an order needs serving.
All three buttons turn bright mint when clickable. Street-event banners and
Events details show a draining time bar; active promotions also show one beside
their remaining seconds. No order means no sale. Open **Service** to see demand,
service speed, occupancy, stock, payroll and recent actual profit. Waiting-order bells respect Sound / Muted.

Inside the scene, customers stand on the public side of the bar, bartenders
work behind the counters, and yellow/gold dots above customers mark waiting orders.
Dots turn red with ten seconds or less before patience or visit time runs out;
comfortable seating and a successful chat extend that time.
The smaller passerby in the left street opening is background traffic, not an
extra customer. Messages sit above the room so the floor remains visible.
The customer cast includes older regulars and Indian, Korean, Black and Thai
visitors, with outfits ranging from scruffy holiday wear to tailored clubwear.
Looks stay consistent during each visit and do not determine spending behaviour.
Every customer identity has side/front/rear walking, seated and bar poses,
including both companion groups. Guests approach the counter for real orders,
return to a reserved seat after service, mingle with available visitors and watch
a purchased sports screen. Real pool players walk to their assigned table.
HUD redraws preserve their positions and routes; served guests walk back with
their beer before sitting. Seating leaves clear space for bodies and companions.
Their orders remain available during walking. The same cast also appears in
ambient street traffic. [See the continuous return walk](docs/customer-return.webm) or
[the bar routine](docs/customer-routines.gif) or
[the walking cast](docs/customer-walks.gif).
The capybara blinks and settles onto its haunches before standing again.
Double-click the rainbow duo or tap them on a touchscreen to see them kiss.
Wall fans appear only after buying **Fans & comfortable seats**, including in
the property thumbnail; renovation alone does not install them.
Buying **Sports screen** installs a visible wall TV, also shown in the thumbnail.
Beer-bar stages 2 and 3 have fitted screens that stay dark until purchased.

House beers cost **฿80 at beer bars, ฿100 at hostess bars and ฿120 at gogos**.
Renovation does not raise these prices. House lager stock starts at ฿38 per drink, leaving
฿42/62/82 before wages and overhead. Happy Hour takes 20% off new
orders; the purchased premium menu unlocks mango cocktails at ฿30 above house lager.

Stock starts in **six-drink packs for ฿228**. Supplier level 2 switches both manual
and automatic deliveries to **twelve drinks for ฿432** (฿36 each). Levels 3–5
keep twelve-drink deliveries and lower the bill to ฿408/384/360. Every purchase
needs room and cash for the whole delivery; the button explains any shortfall.
Every venue starts with a cabinet that shows how full its fridge is. Fridge
upgrades change the cabinet in the room and add +1 reputation per ten satisfied
visits per tier, on top of the base +1.
Stage-1 beer bars can buy a third seating level, **Compact layout
for ฿1,200**, reaching twelve customers even with pool and fans installed.

Save for signage, seating and a pool table, then invest in staff contracts. Pool is available at
beer-bar stage 1: **฿50 per table per 30-second game**, charged once. Free Pool
Night attracts visitors but gives up pool fees; Happy Hour, Pool Tournament and
Sports Night have their own costs and trade-offs. Promotions last two minutes,
then have a two-minute cooldown.

Bartenders serve orders; hosts and dancers attract visitors. Bartender hiring or rehiring
costs **฿1,200 for ten game days**, matching Nida’s upfront price; hosts and dancers
remain ฿4,500. Floor staff retain on-duty wages, and bartenders have no drink commission. A base bartender serves
one drink every **25 seconds**; individual training improves this to 20 and then
15 seconds, with training priced at ฿400 then ฿800. Stage two adds 12-second
and 10-second training for ฿1,200 and ฿1,600 per bartender. Help serve during a rush. Contracts expire, but each person's training
stays with them when rehired. Service shows the remaining term and rehire controls.
Closed hours and skipped nights during play count toward contracts. With AFK off, time away
pauses contracts for all staff, including Nida. AFK catch-up ages and renews them as in live play.

Under **Service → Team → Frontage promoter**, hire **Nida for ฿1,200 per ten game days, with no commission**. She replaces Welcome taps, uses a separate roster slot
and never serves drinks. Her preview shows estimated demand and net
profit with and without owner service. Bringing more customers to an already
slow bar can lose money. Old unpaid commission commitments are cancelled; historical payments remain recorded. Promoters and dancers unlock separate audience training at stages
2 and 3 for ฿800 and ฿1,600; their skills survive rehire.

A two-note bell alerts you to waiting orders at the selected venue, repeating at
most once every ten seconds. **Sound / Muted** controls it along with game audio.
Staff cost money while on duty, even when the bar is quiet. Use the rota or temporarily close if
costs outrun sales. An owner-run recovery shift offers a way back from an empty
till. Renovations need their listed purchase price. Local satisfied
customers, regulars and healthy shifts earn loyalty appeal instead of blocking construction. **Upgrades** lists current-stage purchases by budget,
then shows the next renovation and the upgrades it opens. The **Renovate to stage**
shortcut jumps to the renovation’s live requirements and purchase. **Ready only**
filters the list.

Tap **Stock** or **Restock fridge** to buy packs of individual drinks. Tap **?**
to compare demand and margin. The Supplier upgrade unlocks automatic restocking,
and the premium menu unlocks Mango cocktails.

## Good company earns its keep

Hostess-bar guests can buy a host a drink after their first round. The **Good
Company** card shows their interest: **chat, music or pool**. Match it to a host's
speciality for **฿40 more**. Hosted drinks start at **฿180**, rising to ฿220/260
with host training. The normal **Serve** button or a bartender must pour one
real house lager before money changes hands.

Hosts keep their appeal during twenty seconds of company. Three finished rounds
fill **Room Buzz**, adding +2 appeal for thirty seconds. **Auto-host rounds** costs
฿1,500; it finds matches while the same bartenders still handle service. May and
Fah now earn directly through hosted drinks while keeping their booking preferences.

Each guest can sponsor only one round, using the same finite entertainment budget
as barfines. More company earns drink margins and keeps the room lively; accepting
a barfine pays more immediately and takes the host away. Busy service can miss
both opportunities. Neither hosted rounds nor Buzz produce offline payouts.

## Host bookings without the hunt through menus

Hostess bars show a **BAR FINES** card in the room. Accept a real customer's
request for **฿500**: the willing host leaves for **30 seconds**, losing her
appeal until she returns. A countdown shows when she is back. Service offers
**Auto-accept for ฿3,000**, with an on/off toggle and the same availability,
consent, customer-budget and booking-space limits.

Personal host training costs **฿1,500 at venue stage 2**, then **฿3,000 at stage 3**.
Base appeal rises **0.6 → 1.2 → 1.8**, competing for more shared street customers;
fees rise **฿500 → ฿750 → ฿1,000**. Training survives rehire. Hosts who decline
bookings keep that preference. Nothing pays automatically offline.

## Chase the next bottleneck

New customers plan one or two rounds; club members and birthday guests can plan
one extra, capped at three. They finish drinking the last round before leaving,
or finish their pool game. Music speeds drinking and turnover; it does not invent
buyers. A satisfied one-drink visit can earn a regular.

Beer bars now have several investments per stage: seating caps **3/5/7**, frontage
**1/3/5**, fridges **2/3/4**, music **1/2/4**, and bartender training **2/4/6**.
The next tier shows its stage requirement. Higher frontage grows one shared street
visitor pool. Hostess and gogo frontage shares the five-tier ladder; their other
purchase limits remain unchanged.

**Service → Your profit cycle** separates actual customer profit from manager
income and explains the last shift's bottleneck. **Show visit plans** reveals
who is waiting, drinking or finishing pool. A cyan glass means drinking; the
existing yellow/red dot means a waiting order. See the
[profit-cycle design](docs/design/PROFIT_CYCLE.md) for tiers, prices and rules.

## Choose your next business

**Beer Bar → Hostess Bar → Gogo Bar** describes three different businesses.
First purchased leases cost **฿12,000 / ฿24,000 / ฿60,000**. The inherited Blue
Hour is excluded from the repeat premium. Each earlier purchase of the same type
adds **25% of that type's base price**, without compounding: beer bars cost
฿12,000, ฿15,000, ฿18,000, then ฿21,000. Renovation prices stay unchanged.

Empire shows the lease price, running costs and estimated house-drink break-even.
The lease price is the entire purchase requirement.
Shared street traffic and chapter/reputation lease requirements still apply.

Retiring-owner offers are explicit: every fourteenth game day, one venue type
gets 10% off leases for that day, rotating Hostess → Beer → Gogo. Empire shows
the saving. Existing buildings, cash and stock receive no refunds or revaluation.

## Music, automation and management income

| Purchase | Price and effect |
| --- | --- |
| Music system / better sound | ฿1,200 for 35→25-second repeats; stage two adds ฿2,400 for 18 seconds; beer-bar stage three adds ฿3,600/4,800 for 14/11 seconds. Budgets, visit limits, stock and service still apply. |
| Regulars Club | Stage two: ฿600 / ฿1,200 / ฿2,400; 35% / 65% / 100% of new visitors plan and budget for an extra round, capped at three. Requires 10 / 20 / 35 local regulars. |
| Auto-serve | ฿3,000 per venue; uses the existing Serve timer as rush backup for bartenders, or covers the bar without them. Manual taps share it. |
| Two-second pouring | ฿5,600 after the existing pouring tiers, from venue stage 2. Welcome still stops at four seconds. |
| Manager levels 1 / 2 / 3 | ฿2,000 / ฿6,000 / ฿18,000 incremental purchases; 25% / 50% / 75% bonus on actual drink and paid-pool gross margin. Level 1 needs stage 2; later levels need stage 3. |
| Supplier levels 1–5 | ฿900 / ฿1,200 / ฿2,400 / ฿4,800 / ฿9,600; delivery prices ฿228 for 6, then ฿432 / ฿408 / ฿384 / ฿360 for 12. |

Manager income is separate from drink/pool receipts, uses no stock and pays no
drink commission. It stops on closure and does not grant satisfied customers.
Operating costs still apply. Managed offline estimates include it during legal
opening windows. Existing appointments are retained as level 1.

The **฿/s beneath MONEY** refreshes every five foreground seconds and shows
net street trading: receipts minus stock purchases, operating costs, commission
and fines. It excludes equipment/contract purchases, nightly tip counts and offline lump sums.
Nida now faces toward the street; a purchased music system has a playing/off
indicator. Sound/Muted remains independent of the business upgrade.

In **Tours**, a separate **Tour manager** costs ฿2,000/4,000/8,000. It automates
eligible guide agreements when shared money is above ฿1,000, an open venue has
space and more than two game hours remain before closing. Levels 2/3 save
10%/25% on tour fees. Individual **Tour guide training** costs ฿800/1,600 for
+10%/+25% guide appeal; training and manager ownership are independent.

## Leave the street running with AFK

Tap **AFK OFF** beside the property cards to enable it; **AFK ON** switches it
back off. AFK pays affordable street-incident responses (including rats and
Godzilla), renews existing staff at their normal contract prices, and keeps news
and supplier-offer popups from pausing play. Training and duty settings stay.

Bo's ฿120 patrol finishes every rat. If unaffordable, AFK uses the existing
close-for-day cleanup. Prepared Godzilla visits settle without tapping at the
normal event end: ฿450, or ฿1,200 for the festival, with no minigame prize.
Unpaid Godzilla keeps its normal repair closure. AFK does not buy upgrades,
leases, promotions or supplier specials. Your purchased service and delivery
automation must still run a viable bar. **Events → About AFK mode** explains it.
AFK pauses after two real hours without input, including time with the game
minimised or closed. Android can notify you when the street stops earning if you
allow notifications. Returning to play starts a fresh two-hour window. Catch-up
simulates the time before the cutoff through the same live rules: days advance, customers trade, tips settle, staff
contracts age and renew, and incidents resolve. The progress screen checkpoints
unfinished work. This replaces the separate manager estimate; ordinary costs
and renewals can spend existing cash. The setting defaults off, and the startup
menu waits for Resume. Explicit decisions and minigames remain paused.

## Opening time, prep and late nights

The clock runs at **one game minute per real second**. Venues open at **12pm**
and normally close at **1am**: thirteen real minutes of trading. The date changes
at midnight; the **DAY** counter above the clock tracks your campaign from
**Day 1** onward and is kept in your save. Business reports still cover two real
minutes of trading.

Each venue has its own peak: **beer bars 5–9pm**, **Hostess bars 7–11pm**, and
**gogos 10pm–2am**. Peak trade adds 50% attraction and doubles dirt per drink sold;
venues still compete for the same bounded street traffic. A gogo needs late
permission to serve the part of its peak after 1am.

In **Service**, choose **Stay open until 3am tonight** separately for each venue
before 1am. Late trading adds heat and risks a raid, a fine of **฿300 per venue
stage** (up to the cash available), and closure until noon. All venues shut by
3am; late permission resets each day. The screen shows current raid odds.

Use closed hours to clean, restock and adjust staffing. Cleaning takes fifteen
real seconds; nightly street clean-up now starts it automatically for everyone. Dirt from drink sales reduces
attraction by up to 25%. Once every venue stops trading after 1am, **Skip to
12pm** is available even with unfinished prep. Skipping cancels incomplete
cleaning and buys no stock. Noon never reverses your own closure or a shutdown
from insufficient cash.

## Build the street

| Venue | Identity | Three stages |
| --- | --- | --- |
| Beer bar | Affordable drinks, pool and regulars | Plastic Chairs & Big Dreams → The Local Favourite → Soi Institution |
| Hostess bar | Hosted nightlife and repeat visitors | Something Upstairs → The Busy Staircase → Soi Royalty |
| Gogo | Performances, tourist demand and premium orders | First Spotlight → Neon Showroom → Walking Street Headliner |

Own up to eight properties. Beer bars remain useful after new types unlock;
venues compete for shared street traffic. The five-chapter story takes you from
the Blue Hour reopening to the **Pattaya Kings Street Festival**, with Anong, Dao,
Pim, Mali, Bo and rival owner Anton. The street continues after the festival;
there is no forced one-year ending. All staff are adults, private activity stays
off-screen, and hosts retain control over bar-fine participation.

**Walk district** now has eight matching street graphics, from Quiet to Packed.
Neon, window light, reflections and ambient pedestrians follow the live guest
count across open venues. The map keeps the same destinations and paths.

From inside any bar, a reusable street underlay follows the game clock from
daylight to neon nights. Animated shadowy walkers, scooters and cars show how
busy the street is. The existing room artwork and final beer-bar terrace stay intact.
Bar traffic uses front/rear views as it approaches or heads away; the district
retains side-facing walkers and vehicles.

During an active US Navy Carrier Visit, new visitor customers arrive as three
distinct sailors, with walking, drinking, chatting and pool animations. They use
normal orders and stock, and finish their visits when shore leave ends.

Street events include Navy visits, inspections, floods, Songkran, viral crowds,
low season, rival promotions, Rat Plague and Godzilla. When rats pour in from
the restaurant down the street, call Bo to clear most of the swarm, then click or
tap the stragglers. You can also close for the day and leave it to Bo. Walk the
district or visit **Betting** for Toybox Muay Thai and the Buffalo Derby. Tours and legacy
mining investments are not progression gates.

![Chai and his opponent in the Toybox Muay Thai ring](docs/toybox.png)

**Buffalo Derby** and **Toybox Muay Thai** share the Betting tab. At Toybox,
play as Chai in a free spar or circuit, or back him before a bout with ฿25, ฿50
or ฿100 of in-game money. A win returns twice the stake. In the derby, back one
of six water buffaloes
with shared bar cash. Classic offers Win, Place and Show, while Form adds racing
ratings, recent results and combination bets. Play alone or with up to six local
ticket holders, or run a series automatically. [See the racing rules and controls](docs/PLAYER_GUIDE.md#buffalo-derby).

## Controls and saving

| Where | Controls |
| --- | --- |
| Street | **Serve a drink**, **Welcome customers**, **Have a chat**, property cards and the scrollable management tabs |
| Events | Open **Events** or the pink warning banner. A yellow **!** flags a ready promotion or challenge when the selected bar has room. Select **?** for details. |
| District | WASD/arrows to walk, E to enter, Esc to return; touch a destination on mobile |
| Toybox Muay Thai | A/D or Left/Right to move, W/Up to jump, S/Down to guard. J punches, K kicks and L throws a close-range elbow. Forward + J up close throws a knee, Jump + K throws a flying knee, and Forward + K throws a roundhouse. Crouch + J/K throws an uppercut or low kick. Touch uses the displayed D-pad and attack buttons. |
| Godzilla | **Serve a shot** or Space; ten shots before the timer ends |

Each launch opens a **New Game / Resume** menu. **Resume** continues your saved
campaign and is disabled when no readable save or backup exists. **New Game**
starts over; if a save exists, confirm to permanently replace its progress and
remove its backup. There is one campaign slot per device. The street stays
paused on the menu, and offline estimates are claimed only when you resume.

The game autosaves after decisions and every fifteen seconds, and on normal
close or application pause. New games are saved immediately. Older campaigns
retain money, staff, venues and owned stages when migrated to save schema 17.
Schema 15 retains sponsored orders, paid rounds and Room Buzz. Old visitors keep
their budgets and plans and receive no new hosted-drink invitation.
Schema 14 saves host training, auto-accept and thirty-second booking deadlines.
Existing paid bookings retain their old shift return without another fee.
Schema 13 retains individual visit plans and expanded beer-bar tiers. Existing
visitors finish under their saved legacy stay, quotes and timers. Older
saves get no free purchases, extra rounds for existing guests or manager refunds.
Pre-clock saves start at noon on the existing day, with initially clean venues.
Schema 9 preserves staff cooldown deadlines and actual service counters. Older
partial work is converted once; existing purchases get no refund. Schema 8 retains celebration dates, active/last reports and visitor patience,
without retroactive party payouts. Schema 7 added purchased automation, music, supplier/manager levels, inventory
purchase costs and the five-second earnings sample. Existing supplier/manager
appointments become level 1; new upgrades must be bought. Schema 6 added
promoter contracts, audience training, commission commitments and
fractional offline accounting; schema 5 introduced action timers and Chat.
Existing venues receive no free compact layout, promoter or training. A fresh campaign is
needed to experience the revised progression from the beginning.

Business reports use two real minutes of trading. Viable managed venues receive
an estimate for up to eight real hours away, counting only projected noon–1am
windows and limited by demand, stock, service, cleanliness, venue peak hours and costs. Offline time
does not advance the live clock, cleaning, heat, raids or disasters. See **Journal**
for the estimate. Optional **Open managed shift** guidance uses the same live
customers and clock. **Tutorial** lets you practise stock deliveries, serving,
welcoming, Chat, hiring and closing in a separate practice shift. Tap or hover
over a top-bar stat for a quick explanation.

## Documentation

| Read this | For |
| --- | --- |
| [Agent guide](AGENTS.md) | Project goal, design commitments and instructions for future coding agents |
| [Story reference](story.md) | Premise, cast, chapters, venue identities, events and future story hooks |
| [Player guide](docs/PLAYER_GUIDE.md) | First shift, pool, promotions, expansion and recovery |
| [Economy specification](docs/ECONOMY.md) | Model rules, costs, local milestones, offline projection and measured pacing |
| [Developer setup](DEVELOPMENT.md) | Engine installation, code map, saves and platform builds |
| [Testing and release checks](docs/TESTING.md) | Automated coverage, visual checks and remaining device verification |
| [Art pipeline](art/README.md) | Asset provenance, packing, animation catalog and visual review |
| [Merge handover](docs/MERGE_HANDOFF.md) | Current chat audit, included branches and build handoff |
| [Research roadmap](docs/INCREMENTAL_GAME_ROADMAP.md) | Design research, future proposals and one-feature-at-a-time coordination |
| [Seating, six-packs and promoter plan](docs/design/PROMOTER_CAPACITY_PLAN.md) | Implemented design, trade-offs and original analytical estimates |
| [Changelog](CHANGELOG.md) | Progression, economy, graphics and documentation changes |

## Project status

The current source includes 76 runtime textures, twenty-five sprite atlases with
155 frames, nine interiors and nine matching exterior illustrations. Gameplay,
save migration, boot-menu isolation, action/staff timing and art/input regressions
are checked together with 48 fresh-campaign simulations, 60 paired celebration scenarios and 80 stage-two
income scenarios. The stage-two income pass adds smaller investments between
renovations and lowers the first manager price; measured timings are recorded
in [Testing](docs/TESTING.md). Optional promoter-first investment takes longer to repay;
service-first and manual routes remain viable. Mostly-idle play takes longer.
Device playtesting is still separate from tests and exports. See the
[verification record](docs/TESTING.md).

## Install

- **Android.** Use the Obtainium button, or add `https://github.com/Pattaya-After-Hours-Game/pattaya-after-hours` as the source in Obtainium. The signed APK supports Android 7.0 and later on ARM64 and x86-64. Package ID is `io.github.rknell.pattayaafterhours`.
- **Linux x86-64.** Download `PattayaAfterHours-linux-x86_64.AppImage` from the [latest release](https://github.com/Pattaya-After-Hours-Game/pattaya-after-hours/releases/latest), mark it executable (`chmod +x PattayaAfterHours-linux-x86_64.AppImage`), then double-click it or run `./PattayaAfterHours-linux-x86_64.AppImage`. If FUSE is unavailable, run `APPIMAGE_EXTRACT_AND_RUN=1 ./PattayaAfterHours-linux-x86_64.AppImage`. The ZIP remains available: extract it and run `PattayaAfterHours.x86_64`. Both formats use the same save location; replace the AppImage to update.
- **Windows x86-64.** Right-click the ZIP, choose **Extract All**, then open `PattayaAfterHours.exe` in the new folder. Starting with v1.0.7, the game checks for updates when it opens. Choose **Update & restart** to install a new release. The executable is unsigned.
- **macOS Intel and Apple Silicon.** Extract the ZIP and open the app. The build is ad-hoc signed and has no Apple notarization.

APK signing certificate SHA-256

`4a72524dbe76197f4c5122f0f99c6967f7c969ac978fcae37d48dbd6432827c0`

## Development commands

Install matching export templates for release builds. See [developer setup](DEVELOPMENT.md) for installation and Android tooling.

```sh
GODOT_BIN=/path/to/godot tools/test.sh
GODOT_BIN=/path/to/godot tools/release.sh
```

For a signed Android export, set `ANDROID_HOME`, `JAVA_HOME`, `GODOT_ANDROID_KEYSTORE_RELEASE_PATH`, `GODOT_ANDROID_KEYSTORE_RELEASE_USER`, and `GODOT_ANDROID_KEYSTORE_RELEASE_PASSWORD`. Keep the same signing key and increase Android's `version/code` for each published update. Keep the version in `project.godot` and the export presets in sync with the release tag. Windows updates use the published ZIP and `SHA256SUMS.txt`. The script writes packages and checksums to `dist/`.

The streets, businesses, characters, artwork, and arcade moves are original fictional content. The game and original assets are [MIT licensed](LICENSE). Godot and the bundled [DejaVu font](assets/DejaVu-LICENSE.txt) have their own notices.

Gabby can appear from **Service → Team → Hire floor staff → Hire bartender**. Her ฿1,200
ten-day bartender contract uses a normal team slot. Each drink she actually
serves adds ฿5 to the nightly tip jar, alongside existing visit and drink bonuses.

Daisy is a separate fictional adult entertainer in a red bikini, available at
Hostess bars through a random **Hire adult host · ฿4,500** contract.
Her ten-day contract uses a normal host slot, wages, training and availability.
She attracts visitors; bartenders serve their orders.

## Staff contracts and waiting-order alerts

This update adds ten-day staff contracts, individual training that survives
rehiring, measured 25/20/15-second service, and a waiting-order bell. Hiring and
rehiring now cost ฿1,200 for bartenders (hosts/dancers remain ฿4,500); leases follow the Beer/Hostess/Gogo ladder documented above. All purchases
require only their advertised price. Existing hires and training migrate,
and offline projections use the saved roster without ageing or renewing contracts. See the
[player guide](docs/PLAYER_GUIDE.md) and [economy rules](docs/ECONOMY.md).

## More room and a face out front

The compact layout, whole-pack stocking and Nida's contract now use the shared
economy, including guided shifts, save migration and managed estimates. Her four
production poses and portrait join the existing art; compact benches visibly mark
the third seating purchase. This update also brings the earlier TV installation
and urgent-order marker fixes into the same release branch.

## Easier first hire, colder beer and bulk buying

Bartender contracts now match Nida’s ฿1,200 upfront price, including renewals.
Saving for the bartender first reaches the hire in 4.2–4.7 minutes in three fresh
campaign tests. Existing training and contract time are preserved. Fridges earn extra reputation
through satisfied visits. Supplier level 2 buys twelve drinks at a cheaper unit
price, requiring all twelve spaces and the full ฿432 bill. Higher levels retain
the twelve-unit minimum. Saved inventory keeps its original paid cost.

Once Nida is on duty, faster Welcome offers no extra attraction. Those upgrades
only help when she is off duty or out of contract; Chat still recovers in twenty
seconds. Service now explains this beside the upgrade.

## A reason to reach day seven

**Anong's Birthday** is free and runs from noon on day seven until 1am. Events
and the street banner announce it on day six as **Tomorrow: Anong's Birthday**
and show the live event when it opens. The Blue Hour
gets extra appeal, +40% shared street traffic, quicker repeat orders and up to
three drinks per visitor if their budget permits. New party visitors stay and
wait a little longer. Fill the fridge and prepare your service; normal prices,
costs and capacity still apply.

Regulars' reunions, Pim's mixtape parties and Bo's thank-you nights follow every
seven game days. Events and Journal show actual party trading and new regulars;
there is no payout button. Offline time cannot spend the event or replay its bonus.
[Design and balance](docs/design/WEEKLY_CELEBRATIONS.md) explain the trade-offs.

**Does reputation help?** Yes: it improves your share of visiting customers,
which can create more total orders. It does not increase each customer's budget
or order frequency. Music and celebrations affect repeat-order timing.

## See your bartender working

The top-right **BARTENDERS** list shows the selected venue's portraits, levels
and red bars filling toward each person's next serve. Level 1 is untrained;
each purchased training tier adds a level. Ready, stock, rota, contract and
closure labels reflect the live model. Larger teams scroll within the compact list.
Tap a worker to open their details or use the arrow for the Team roster.
Actual staff sales appear in the row tooltip and worker details. Serving poses
follow actual sales.
The shared venue **Tip jar** shows unpaid first-visit and drink bonuses, including
Gabby's tips, and resets when paid at closing.

A bartender starts ready. If an order and stock are available, she serves on the
next simulation tick, then recovers for 25 seconds (20/15 with basic training, 12/10 with stage-two training). Empty
queues and owner clicks do not restart her cooldown. Quiet time readies one
serve, never a burst of banked sales. Staff get first chance at an order when
purchased owner auto-serve is also ready; owner manual taps retain their own timer.
Auto-serve now costs **฿3,000**. Previously owned automation stays owned.

## Bartenders lead; the owner covers the rush

With auto-serve on, staff serve first. Quiet orders wait for the bartender;
owner automation helps when the queue exceeds the number of on-duty bartenders,
or a guest has ten seconds or less left and staff cannot recover in time.
Without an available contracted bartender it covers normal service. Manual taps
remain available and share the owner's unchanged cooldown. The price stays
฿3,000 while this division of work is evaluated.

Nida's **Rehire** button now sits directly under **Frontage promoter**, with the
full cash requirement and exact shortfall. Her renewal requires exactly ฿1,200
from shared money, without an extra stock or payroll reserve.
Active contracts cannot be renewed early; use her rota if she is off duty.
Expiry refreshes the controls, and rehiring retains her training and roster slot.

## A clearer path, less saving between milestones

**Anong's Next Step**, near the top of Service, follows the real campaign: the
first rounds, a returning customer, renovation, the reopening, Dao's appointment,
expansion and the festival. **Show next step** opens the relevant tab or purchase
section without spending anything. Progress is read from the existing save;
there is no checklist payout or extra compulsory purchase.

Bartender training costs **฿400 / ฿800**, then **฿1,200 / ฿1,600** from stage two. The first manager costs **฿2,000** and earns a bonus from actual customer margins. Stage-three renovations cost **฿40,000 / ฿65,000 / ฿120,000** for
beer / hostess / gogo venues, with no additional cash reserve. The old customer
thresholds now earn loyalty ranks (+5% / +10% appeal); they do not block renovation. Existing upgrades stay owned, with no retroactive refunds.

Regulars Club starts at **฿600** from stage two, giving regular visitors a reason
to stay for another paid round while you save for management. See the
[stage-two income design](docs/design/STAGE_TWO_INCOME.md) for the costs, limits
and measured trade-offs. Human feedback is still needed on the revised pacing.

## Closing clean-up and tomorrow's opening

After the last venue closes for the night, a free **15-second clean-up** starts
for all dirty venues, including those without a manager. A visible street button
counts down to noon. **Stay here** cancels the automatic jump for that night;
cleaning continues, and **Skip to open** stays on the bottom bar until noon.
Even an already-clean street gives you the full fifteen-second choice.

The countdown waits for late-trading venues to finish. Daytime closure and a
temporary event closure cannot end an otherwise scheduled late night. It advances
only during foreground street play, never on the start menu or through offline
estimates; its countdown pauses while the street is hidden by district/arcade
views. Normal clock rules still apply. Schema 10 preserves the remaining time
and cancellation across reloads; older saves start with no pending countdown.

At zero, completed cleaning is retained and the existing skip moves the clock
to noon. Stock is not bought, no income is awarded, and contracts age through the
skipped hours as before. Owner-closed or cash-shortage-closed venues stay closed.
The date already advanced at midnight, so the jump does not add another day.

## Anong counts the tip jar

Each customer visit earns **฿10 on its first successfully served drink**. Extra
rounds do not tip again. Serving a guest’s requested specialty drink on their first round can add a **฿5 bonus**.
Anong counts the jars at nightly closure before the fifteen-second clean-up.
The fridge, Service and Journal show the pending amount and payout history. Cancelling the jump, reloading
or reopening the report cannot pay twice. Offline estimates earn no tips.

For **zero stock and too little cash for a pack**, Service now shows **Bo's
recovery delivery · 6 drinks** beside the stock control. It costs nothing upfront:
฿14 is repaid on each sale, staff go off duty and Anong covers two minutes of
overhead. Existing orders remain. That gets a ฿39 till trading again immediately;
nightly tips help fund the next opening. Normal deliveries still require the full
pack price and room. See the [tip/recovery design](docs/design/NIGHTLY_TIPS.md).

## Contract-only promotion and quicker pool

Nida now keeps only her ฿1,200 ten-day contract fee: no drink commission and no
hourly wage. Existing waiting orders and offline sales are also commission-free;
previously paid commission stays in historical reports without a refund.
New pool games take **30 seconds**, still **฿50 per table once at the start**.
Free Pool remains free. Games already underway retain their saved remaining time.
