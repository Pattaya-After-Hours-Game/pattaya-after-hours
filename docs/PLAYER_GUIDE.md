# Running your first bar

## Your character

![Character creator](character-creator.png)

New Game opens **Create your character** before anything is saved or starts
trading. Enter a name (1–24 characters; surrounding spaces are trimmed), choose
Male or Female, select one of six skin tones, then choose Casual, Tropical,
Smart owner or Nightlife. Each preset includes a hairstyle and outfit. The large
preview, portrait and look cards update immediately; appearance has no bonuses.

**Start game** saves your new owner and opens the Blue Hour. If a campaign already
exists, a separate warning asks before replacing it. Cancel returns to your
populated draft; Back leaves the existing campaign intact. A save error keeps
your draft available to retry.

During normal play, tap your portrait/name beside **Bartenders** to open
**Your character**. Existing players see this entry even without a profile.
Edits are free: Save changes applies them, Cancel/Back/Escape discards them.
The street pauses while the editor is open. Catch-up, practice and interactive
minigames must finish before editing. Your identity carries into new prestige
seasons, and your name appears in the saved-game summary.

The owner stands alongside Anong in the selected venue. Successful manual
Serve, Welcome and Chat briefly change their pose. Staff sales, failed actions
and closed venues do not trigger those poses. Appearance does not add staff,
customers, wages, service capacity or income.

## Reading the menus

To help debug a problem, tap the version number at the bottom right. Choose a
location such as **Downloads**, then save the suggested **pattaya-debug-…json**
file. **Report saved!** confirms it is ready to attach here or to a bug report.
It includes your current progress, all venues and upgrades, staff, customers,
stock and timers. The game pauses while the save picker is open; cancelling
resumes it without exporting. This also works on the startup menu, district and
Toybox, leaving your progress and campaign saves untouched.

Tap the two-line street update above the room to read its complete message.
Use **Back** to close the explanation. The fridge puts each drink's stock count
above its **Buy**, **Return** and **?** controls. Swipe or scroll long menus;
Back stays pinned at the top. HUD money uses **k / m / b** for large balances;
tap **MONEY** for the exact amount. These presentation changes do not alter
prices, purchases or saved progress.


Start the game from the repository with `godot --path .`, or run a packaged
build. On the startup menu, choose **New Game** to open your first bar or
**Resume** to continue your saved campaign. Starting another new game asks you
to confirm erasing the previous campaign, including its backup; **Cancel** keeps
it. Resume is disabled when no readable save is available.

The short animated welcome ends automatically after 3.6 seconds. Click, tap or
press any key to skip it; that first input only skips, so it cannot start a game
underneath. Resume leads when a save exists, with its day, money and venue count.
Keyboard focus starts on the main action and on Cancel in the reset confirmation.
Sound/Muted works from the title screen. The campaign stays paused until New Game
or Resume; watching the animation never spends money or advances contracts.

A venue closed by its owner or a cash shortage shows **Reopen bar** on the main
screen during trading hours. Restored money enables it; reopening spends nothing.

The selected bar’s name appears at the top left. Open **Tutorial** for a short practice shift.
Buy a pack, serve an order, help an impatient guest, hire a bartender and close
for the night. Practice uses its own till and does not change your save.
Tap a top-bar stat on mobile or hover over it on desktop for a quick explanation.
Tapped stat tips and open **?** explanations stay visible during live trading
updates. Close the explanation or leave its view when you’re done.
Tab badges use green numbers for ready upgrades or active tours, a yellow **!**
for available events, and a red **!** for no active tour agreements when seats are free.
Double-click the rainbow duo in the bar, or tap them on a touchscreen, to see
them kiss with a floating heart.


## Leaving the game running

Use **AFK OFF / AFK ON** beside the property cards, or the AFK control at the top
of **Events**. When on, affordable incident responses and expired existing
staff contracts are purchased from shared money. Renewals retain training,
service deadlines and the last duty setting, including an off-duty Nida.
An unaffordable renewal waits and retries when its full price is available.
The Events readout shows the shortfall.

AFK handles street incidents, not optional venue promotions:

- **Rat Plague:** pays Bo ฿120 and lets him catch the last six rats after the
  normal sweep. If the patrol cannot be afforded, AFK closes for the day using
  the existing cleanup and next-noon reopening, including normal tip settlement
  and contract ageing.
- **Godzilla / festival:** pays ฿450 / ฿1,200 for preparation and lets the event
  finish normally without the tapping game, prize cash or victory reputation.
  Paid visits avoid the repair closure. An unpaid visit keeps the normal setback.
- Other incidents use their existing preparation prices, eligibility and timers.
  Optional arcade, traffic and race games are not played or awarded wins.

News, celebration, raid, welcome-back and supplier-offer popups will not block
the live street. Supplier specials are skipped, not purchased. Ordinary purchased
supplier deliveries still work. AFK adds no free serving, welcoming, stock or
money; it buys no upgrades, venues or promotions and does not reopen a venue
that you closed or that ran out of cash. Set up sustainable staff and delivery
automation before leaving it running.

Turn AFK off any time during normal street play. The setting is saved, defaults
off for new campaigns. AFK pauses after two real hours without input. When you
return from a minimised or closed game, catch-up simulates only the time before
that cutoff, including days, trading, tips, cleanup, contracts and incidents.
Returning to play starts a fresh two-hour window. If you left the game on
screen, use **Resume trading**. On Android, allow notifications to get an alert
when the street stops earning. The device may deliver the alert after the cutoff.
It uses your existing automation and can spend your shared balance on normal
costs and renewals. You receive no additional manager estimate for that time.
Progress saves along the way and resumes after an interruption. The startup
menu waits for Resume; practice, guided decisions and minigames still require
your input.

## Money & costs

**MONEY** is the shared balance for your whole street. Every sale, bill and
purchase uses it. Tap it to see named rent, electricity and wages for each venue,
plus recent money in and out. A purchase requires only its listed price.
There are no transfers, per-bar balances or protected reserves.

If cash and stock run out, use **Close & count tips** in Hours, Money & costs or
beside the empty fridge. Closing pauses that venue's costs and counts its earned
jar once. Buy a full pack while closed, then enable opening. If the tips are not
enough, Bo's existing consignment recovery is still available. Other venues keep
trading; their running costs also use the shared balance.

**Empire → Street marketing** unlocks after your first stage-two venue and has
ten permanent tiers. It attracts one shared audience; more traffic still needs
seats, service and stock. Leases require only their displayed price.
Old tills, bank and reserve combine without losing money or granting a refund.
See the [finance rules](design/FINANCE_AND_GROWTH.md).

## See the street get busy

Choose **Walk district** to see eight street moods: Quiet, Sleepy, Warming up,
Steady, Lively, Busy, Buzzing and Packed. Lighting and reflections become more
vivid as the total guests in your open venues grows. The header shows that live
count. Street walkers illustrate activity; entering the map does not admit
extra customers. All six destinations and walking controls stay available.

Inside the bar, look through the left opening: the street background follows
time of day, while animated walkers, scooters and cars reflect current activity.
They stay outside, behind the existing doorway and furnishings. They are ambient
traffic, separate from the actual guests and orders inside your venue.
Walkers and vehicles face toward you when approaching and show their backs when
heading away. The district keeps its side-facing traffic. All fifteen customer
looks can appear in the street. Inside, guests approach the counter for real
orders and return to reserved seats after service. Between rounds they can stand
up to mingle with another available guest or watch your purchased sports screen.
Pool players walk to their real table and keep their place during the game.
A served guest carries the beer back and sits only after reaching the chair.
Seated guests lower the glass between sips; neighbours keep clear body space.
You can still serve a waiting order while its customer is walking. Their normal
budgets, patience and drinking times keep running.

## Drink prices and restocking money

House beers are ฿80 in beer bars, ฿100 in hostess bars and ฿120 in gogos.
Service shows the current standard quote and the cost of your next delivery.
Happy Hour discounts new orders by 20%; already-waiting orders keep their quote.
The premium-menu upgrade unlocks mango cocktails at ฿30 above house lager; renovation alone adds none.

House lager stock begins at ฿38 each: ฿228 for six. Supplier upgrades switch to
12 for ฿432, then ฿408/384/360. Set aside the whole delivery bill before spending
on improvements. A new game starts with twelve drinks and ฿228; updating an
existing campaign does not change its cash, stock, waiting tabs or paid stock costs.

## Discover Gabby

In **Service → Team → Hire floor staff**, choose **Hire bartender · ฿1,200** when a floor
position is free. Gabby has an initial 10% discovery chance; she cannot be selected directly. She has the standard ten-day bartender contract, wages and
25-second service, improved through normal training. Each real drink she serves
earns an extra ฿5 in the nightly tip jar. Owner service and offline estimates
do not earn her bonus. Existing matched-drink bonuses still apply. Gabby keeps
her identity and training through expiry and renewal; renew her at her assigned
venue. There is one Gabby across the street, and she works as a bartender.

## Discover Daisy

At a **Hostess bar**, choose **Service → Team → Hire floor staff → Hire adult host · ฿4,500**.
Daisy has an initial 10% discovery chance in that pool.
Daisy is a separate adult entertainer with a ten-day host contract, normal host
wages and one floor position. Budget for payroll after hiring.
She attracts visitors and uses the existing host training and booking controls;
she does not pour drinks or earn Gabby's service bonus. Her rota, expiry and
bookings control whether she appears in the room. Only one Daisy can be hired
across the street. Renew her existing slot with **Rehire Daisy · ฿4,500**;
her training and any pending return time remain intact.

## Find the next useful step

**Service** opens on a short overview with one goal and its progress. Use
**Fridge** for drinks, **Team** for staff, **Upgrades** for equipment and
automation, **Reports** for finances and tips, and **Hours** for cleaning,
closing and guided shifts. Tap **?** beside a goal or hiring choice for a
slide-out explanation. **Back** stays in the title bar as you scroll. The highlighted goal button takes you to the
matching control or tab. It does not buy anything. Early steps cover real drink
sales and regulars; later ones explain renovation, reopening preparations,
deliveries and the first manager. The guide follows the Blue Hour and then the
street-wide story even when you have another property selected.

Final renovations now cost ฿40,000 for a beer bar, ฿65,000 for a Hostess bar and
฿120,000 for a gogo, plus operating cash. The old customer thresholds earn
loyalty appeal instead of blocking renovations. Pay for a new bar from shared money
while it builds its own following. The first renovation and ordinary drink prices are unchanged.

## Try a faster shift

In **Journal**, choose **Start tuning playtest · 2×**. The street runs at double
speed in a disposable copy of your campaign. Toggle back to 1×, adjust passing
crowds or owner cooldowns, or trigger Rat Plague during quiet trading. Return to
**Journal → End playtest** to pick up your original campaign where you left it.

## Read The Soi Dispatch

During an active **US Navy Carrier Visit**, new visitor customers wear white
sailor uniforms. They order, drink, chat and play pool through the normal rules.
The warning does not add sailors; guests already inside finish their visits
after the event ends, including across save/reload.

New street events, celebrations and late-night raids open a short newspaper
notice. Open **Events** from the paper to act, or **Back to the bar** to dismiss
it. When a story draws on real reporting, the paper includes a short note and
a button that opens the original article in your browser. Cart Jam and Bo’s
Bed Race take over the game screen until you finish or leave.

- **Encore Rush** offers a solo rush or paid relief during the warning.
- **Cart Jam** stops deliveries at the affected bar. Book a hand delivery in
  advance, wait for the jam to end, or play the puzzle. Drag vehicles along
  their lanes to free Bo’s van at the right-hand exit. On desktop, arrow keys
  also move the selected vehicle.
- **Last Call of the Dead** offers a costume contest that fills seats with
  guests who can order up to three rounds.
- **Bo’s Bed Race** takes one bartender off the floor. Tap **Push** or press
  Space to reach the finish line before time runs out and earn a trophy.
- **Lucky Lizard** lets you clear a path for rescuers and can bring in locals
  for a lucky round afterward.
- **Definitely Not Godzilla** offers a photo stop for the robot dinosaur with
  a short slowdown while you set up, followed by a visitor rush.

## See when tours bring in customers

Open **Tours**, choose a guide, then assign a route. The guide recommends your
street for the current trading shift. Use **Back** to return to the guide list.
Tap **Assign** to pay the guide from the shared account and start the tour
in one action. The route shows any cash shortfall. You can plan ahead for
stock and running costs. Cancelling an agreement does not refund guide pay.
When a referral gets a seat, the top-left update names the guide and venue.
The badge above **Tours** counts active agreements. A red **!** appears when
there are no active tours and the selected venue has a free seat. The guide list
shows each agreement's remaining trading time or its **Expired** status.

In the guide list, unlock **Tour manager** for **฿2,000**, then switch automation
on or off. It books eligible guides on their last route (Market loop initially)
when shared money is **above ฿1,000** and an open venue has a free seat with
**more than two game hours before closing**. It renews agreements after expiry.
Turn it off before cancelling a tour if you do not want it booked again.
Manager levels 2/3 cost **฿4,000/8,000** and save **10%/25%** on future tour fees,
including manual assignments. Fees round up to whole baht.

Each guide's detail screen has separate **Tour guide training**: **฿800** for
level 2 (+10% guide appeal), then **฿1,600** for level 3 (+25% total). Training
works without a manager. Tours still compete for the same street visitors.
These upgrades do not run tours offline or during guided shifts.

## When the rats come out

Rats pour in from the restaurant down the street, and seated guests bolt.
**Call Bo’s rat patrol** for ฿120 to sweep up most of the swarm. **Click or tap
each remaining rat** to catch it. The counter shows how many are left, and
normal foot traffic returns after the last catch.

If you’d rather skip the hunt, choose **Close for the day and leave it to Bo**.
All venues end trading for the day, and the game jumps to the next noon with
the rats gone.

## Look ahead to day seven

On day six, **Tomorrow: Anong's Birthday** appears in **Events** and on the
street banner. The free party starts at noon on day seven and ends at the
normal 1am close the following calendar day. You can join with your existing
setup.

Clean the Blue Hour, fill its fridge, check contracts and prepare to serve. The
party adds 40% shared street traffic and more appeal for the host bar. Visitors
can request up to three drinks if affordable, with repeat timing of 26 seconds
or 19 with music (14/11/8 with later sound tiers). They plan one extra round,
capped at three, and wait ten seconds longer.
Full venues still turn people away, and slow or empty bars still lose orders.
Drinks and pool retain their prices; free-pool promotions remain separate.

The actual party report in Events and Journal shows receipts, consumed-stock
costs, wages/overhead, commission, contribution and new regulars. It excludes
manager income and unused stock purchases and does not pay another bonus.
Next come the Regulars' Reunion, Pim's Mixtape Party and Bo's Thank-You Night,
on days fourteen, twenty-one and twenty-eight, then rotating weekly.

Offline time does not advance the live date, consume the party or earn its
bonus. Later saves get the next scheduled event rather than retroactive cash.

**Reputation attracts visitors; it does not speed their drinking.** More visitors
can mean more total orders, but stock, seats and service still limit sales. Music
and parties shorten repeat timing. Fridges earn reputation through happy visits.
A signed number floats beside **Reputation** whenever it changes. Gains appear
in teal and losses appear in red.

## Is my bartender working?

Look at **BARTENDERS** in the top right. Each row shows a portrait, level and
red cooldown bar that fills until ready. Level 1 means no training; each training
purchase adds one level. The label explains no orders, no stock, off duty,
finished contracts or venue closure. Scroll for larger teams. Tap a worker
for their actual sale count and controls, or use the arrow for the Team roster.

The **Tip jar** beneath the list is this venue's shared unpaid total, including
first-visit tips, matched-drink bonuses and Gabby's bonus. It pays at closing;
it is not an individual bartender's lifetime earnings.

She starts ready and automatically serves a waiting customer on the next live
tick if stock is available. Then she recovers for 25 seconds, improving to 20/15
with basic training, then 12/10 at stage two for ฿1,200/1,600. Your clicks and a temporarily empty queue cannot restart her wait.
An empty bar can leave her ready, but it never banks multiple drinks. Her serving
pose now follows an actual sale. Ready staff get the first order before owner
auto-serve; both still respect the same real stock and customers.

**Owner auto-serve now costs ฿3,000.** It automates your Serve button at its current
speed as relief: staff lead quiet service; it helps when orders outnumber on-duty
bartenders or a guest would leave before staff recover (ten seconds or less left).
With no available bartender it covers all orders. Manual taps still work normally.
Existing purchases remain owned; there
is no refund or new purchase required.

## Empty fridge and not enough cash?

Look directly below **Buy drinks** for **Bo's recovery delivery · 6 drinks**.
It appears when you have no stock and cannot afford your current pack. You can
use it while open: waiting orders stay, staff go off duty, and you take over
serving. Anong covers overhead for two minutes. Bo takes ฿14 per consignment
drink when sold. Repeated clicks cannot add more stock or restart that cover.

At ฿39, three ordinary ฿80 beers leave ฿237 after repaying Bo: enough for a normal
฿228 six-pack. Nida no longer charges commission on these or other drinks. Budget room and cash for the whole pack as usual. Closed venues also
retain Owner-run recovery; raids/closed hours must finish before reopening.

**Nightly tips:** one served visit adds ฿10 pending, regardless of how many rounds
that guest buys. Unpaid jars are counted after the last nightly closure,
before clean-up. Service and Journal show the amounts. No customer served means
no tip. Pool and manager income do not tip; offline estimates never add tips.
The pending jar is not spendable until counted. **Close & count tips** counts the
selected venue early, so earned tips can fund stock without waiting for night.

## Your first shift

1. Serve the three opening customers. A yellow/gold dot marks an order; red means
   ten seconds or less before the guest loses patience or their visit ends. Each successful
   click sells one drink and consumes one unit of stock, then refills for ten seconds.
   No order or unavailable stock means no spent cooldown.
2. When no orders are waiting, welcome passersby. Welcoming has a cooldown and a
   capped effect; it cannot create an unlimited crowd.
3. Open **Service**. Read demand, staff service, occupied seats and stock together.
   Manual serving helps when staff are absent or cannot keep up. “Forecast automatic net” is
   not a prediction that you will earn nothing while actively serving.
4. Restock before the fridge empties. **Buy 6 drinks** starts at ฿228 and requires room for all
   six and the full price. Supplier level 2 changes this to **Buy 12 drinks for ฿432**:
   cheaper per drink, but you need twelve free spaces and the entire bill. Failed purchases change nothing. Stock costs money when delivered, while
   wages and overhead accrue during open trading.
5. Buy the improvement that addresses your current limit. Keep money for the
   next shift rather than spending the till down to zero.

Wall fans appear after buying **Fans & comfortable seats**. They remain installed
when the venue closes, but stop spinning. Renovating does not buy this equipment.
Buying **Sports screen** puts a TV on the wall and unlocks Sports Night. The room
and property thumbnail reflect the purchase immediately, including on saved games.
Fitted screens in beer-bar stages 2 and 3 stay dark until you buy the upgrade.

The first useful purchase depends on the bar: frontage helps quiet trade,
seating helps a full room, and a bartender helps unattended orders. More service
capacity cannot sell drinks to customers who are not there.

## Pick what to stock

A dimmed purchase shows how much more shared money you need, such as **฿178 short**.
That figure is the gap between shared money and the listed price.

Tap **Stock** to open the drink list. If a stocked fridge can’t fill any
waiting orders, Serve names the missing drink, for example **Need Rum & cola**.
The gold **Needed now** section groups drinks whose orders exceed available stock.
Each drink has its own icon and the Buy button shows the full pack price.
When space runs out, tap **Return** on spare drinks to send back up to three. Tap
a drink’s **?** for expected popularity, margin, recent orders and crowd trends.

Locals lean toward house lager and budget lime soda. Visitors order more Rum &
cola. Big spenders are likelier to order Mango cocktails once you unlock the
stage-2 premium menu. Happy Hour can put pricier drinks within a guest’s budget.
Serve a guest’s requested specialty drink on their first round for a chance at a **฿5 tip**.

Buy the **Supplier** upgrade to unlock **Auto-restock**. Bo buys packs of the
drinks you already carry when orders come in and stock runs low. Returned stock
pays back half its purchase cost.

Bo occasionally offers **12 discounted specialty drinks** in the afternoon.
The popup shows your wholesale saving, shared money after buying, and how far that
would leave you from your current cash goal. Tap **Not now** to pass. You can
reopen the deal from **Fridge** until 3:15pm.

## Give yourself a faster shift

Open **Service → Upgrades** or tap the number badge on Service. Current-stage
upgrades within budget come first, followed by those that need more cash.
Below the divider, the renovation shows what the next stage requires.
Its upgrades are previewed in the same budget order, greyed out until
the venue reaches that stage and meets each purchase’s other requirements.
Choose **Ready only** to filter purchases, or **Show all** to restore the list.

Tap **Renovate to stage** near the top to jump to that venue’s renovation.
Pay the listed price from shared money. Local loyalty is separate: **70 happy visits,
10 regulars and 8 healthy shifts** earns +5% appeal; **450 / 70 / 40** earns
+10% total. It does not block construction.

The loyalty panel shows local progress. A healthy report needs at least four
sales, 80% of orders fulfilled and positive customer profit after consumed stock
and operating costs. Reports settle every two minutes of street trading and at
closing. Manager income, nightly tips and another bar’s customers cannot qualify
this venue. Use **Reports** to find a supply, service or demand problem; quiet
venues can put surplus staff off duty.

The action buttons fill back up as foreground time passes. Welcome is green
when there’s a free seat, Chat is green when a guest needs reassurance, and
Serve is green when an order is waiting. Each refill greys out when its
condition ends. The labels show readiness or what’s blocking the action.
Bartenders keep serving while your own Serve button refills.

Near the top of **Service**, **Faster pouring** and **Better welcoming** each have
three purchases: **10 → 8 → 6 → 4 seconds**, costing **฿900 / ฿1,400 / ฿2,800**.
The menu shows cash still needed, with no additional reserve requirement.
Buying a level changes the next use; it does not clear an active refill. Individual
staff training improves bartenders separately and survives rehiring.

**Have a chat** helps the eligible guest nearest walking out, when they have ten
seconds or less left to wait. It adds ten seconds of patience and visit time,
once per visit. You still need to fulfil their orders to earn satisfaction.
The order dot returns to yellow if the chat gives them more than ten seconds left.
Chat and Welcome share a timer: welcoming uses its current cooldown; chatting
locks both for twenty seconds, even with upgraded welcoming. Serve stays separate.
This creates a choice between attracting newcomers and looking after a queue.

An active opening can buy pouring speed, frontage, seating and pool before hiring,
while restocking by hand. Delaying automatic deliveries and a larger fridge until
stage 2 leaves money for the renovation. A signage-and-staff opening also works;
neither manual upgrades nor Chat is required to finish. Avoid buying every speed
level when stock, seats or customers are your actual limit.

Closing a venue does not reset timers. Normal prep time refills them; skipping to
noon, paused decisions, startup menus and offline time do not. Reloading preserves
the remaining refill and which visitors have already had a chat.

A short two-note bell means the selected venue has an order waiting. It repeats
at most every ten seconds while orders remain; quickly emptying and refilling the
queue cannot spam it. It is silent in practice, fights and street exploration,
and follows **Sound / Muted**. A falling order count can mean a served drink or
an impatient customer leaving; use drink sales and the shift's lost-service or
lost-stock counts to distinguish them.

## The clock and tomorrow's opening

The clock advances one game minute per real second. **DAY** above it shows your
current in-game campaign day, starting at **Day 1** and continuing across saves.
Offline estimates and skipping from closing to noon do not add extra days.
Every venue type opens at
12pm and normally shuts at 1am. Dates change at midnight; two-minute business
reports and the 30-second pool timer still use real seconds. Financial rates
are shown per real minute.

Check the peak indicator in Service when planning staffing and stock:

| Venue | Peak hours |
| --- | --- |
| Beer bar | 5–9pm |
| Hostess bar | 7–11pm |
| Gogo | 10pm–2am |

Peaks add 50% attraction, increasing your share of the existing street traffic.
They do not guarantee sales or extra service capacity. Each drink sold during a
peak adds two dirt points instead of one, so a busy night needs more cleanup.
Gogos still need permission to operate during their peak hour after 1am.

Before 1am, use **Stay open until 3am tonight** in Service for any venue you want
to keep trading. A warning appears at 12:30am. You can cancel the extension or
close early. No venue trades after 3am, and the choice resets at noon.

Each late venue adds one heat point per ten minutes of actual late operation.
Every fifteen late minutes it risks a raid: 2% plus 0.2 percentage points per
heat point, up to 22%. The fine is ฿300 per venue stage, capped at the cash you
have, and that venue shuts until noon. Fines appear in its report and the weekly
books. Heat cools by one point per two safe real minutes; skipping does not cool
it. Reopening buttons cannot override a raid.

When closed, Service shows **Prep for opening**. Start a fifteen-second clean,
buy stock, and check the rota. Nightly clean-up now starts automatically for everyone. Each drink
sold adds dirt; a completely dirty bar loses 25% of its attraction. Cleaning
costs no cash. Normal stock follows the current supplier pack price and fridge capacity.

After 1am, when all venues have stopped trading, tap **Skip to open** on the bottom bar to jump to noon.
The list shows unfinished prep across the street. You can skip anyway: incomplete
cleaning is cancelled, dirt stays, and no stock is purchased. Waiting naturally
until noon also cancels incomplete cleaning. Skipping does not run events,
complete jobs, award sales or grant healthy-shift progress.

Scheduled closure pauses sales and operating costs. Noon makes venues available
again, but preserves owner closures and cash-shortage shutdowns. Use **Enable
opening** when ready, or the existing owner-run recovery option after a raid
has ended. Street-event countdowns pause while all venues are shut; temporary
closure and cleaning timers still run during foreground prep time.

Customers appear inside the doorway, in front of the furniture and service
counters; bartenders work behind the counters. Smaller passersby stay in the
street opening and do not count toward occupancy. Pool players stay beside
their assigned table, with its paid/free timer on the table front.

## Read the bottleneck

The top bar shows occupied and empty seats. One seat left turns amber. At
capacity it reads **Full**, and **Welcome customers** switches to **Bar full**.
The **Serve** button shows how many orders are waiting.

| What you see | What to try |
| --- | --- |
| Few visitors and staff waiting | Welcome, improve frontage or try an appropriate promotion |
| Orders waiting with stock available | Serve manually, add a bartender or train existing bartenders |
| Full venue and rejected arrivals | Add seating, renovate when eligible, or stop advertising harder |
| Empty stock and lost orders | Buy stock; consider a bigger fridge and automatic deliveries |
| Sales but negative recent net | Check inventory purchases, wages and promotion costs in the shift report |
| Dancers but no automatic sales | Hire or reassign a bartender; dancers attract customers, not serve drinks |
| Plenty of money but a locked upgrade | Check physical stage, staff or local-regular requirements; all venues share your money |

Recent net records actual cash movements. A large stock delivery can make the
current report look worse even though some inventory will sell next shift.
Forecasts are estimates of automatic operation, not money already in the till.

## Pool and promotions

The first beer-bar pool table costs ฿2,000. Two customers pay **฿50 total** when a
30-second game starts. You do not click the table to collect another fee. Pool
players remain customers and can order drinks. A table uses space that could
otherwise seat visitors, and players stay longer.

Open **Events** for venue promotions. A yellow **!** appears above the tab when
the selected venue has room and a promotion or street challenge is ready to
start. Use **?** to expand rules, forecasts or reports. Hover over a promotion
for its effect and any reason it is locked.

| Promotion | What changes |
| --- | --- |
| Free Pool Night | New games are free; drinks keep ordinary prices; attracts pool visitors |
| Happy Hour | Newly placed drink orders are discounted by 20%; existing quotes are unchanged |
| Pool Tournament | Pool stays paid; the promotion includes a prize-budget cost |
| Sports Night | Requires a screen and attracts visitors for the fixture |

Only one promotion can run at a venue at once. It lasts two real minutes, followed by
a two-minute cooldown. Repeating the same offer immediately after cooldown has
less pull; vary it or allow another ordinary shift. Paid games stay paid, and
free games stay free even when a promotion ends mid-game.

Free pool works best when you have spare room and can sell the visitors drinks.
It can underperform in a packed bar. Check actual receipts, foregone fees,
attributed drinks and costs in the promotion report. Its baseline visitor figure
is an estimate, not extra customers or income credited to you.

## Staff, management and growth

Bartender contracts cost **฿1,200 for ten game days**, the same upfront as Nida.
Hosts and dancers remain ฿4,500. All floor staff retain wages while on duty;
bartenders do not take Nida’s drink commission.
A base bartender serves one real drink order every **25 seconds** (2.4/min), so
keep serving alongside them during rushes. **Train** on their individual card
costs ฿400 for level 1 (20 seconds) and ฿800 for level 2 (15 seconds). Training
does not create customers and is retained across contracts and role changes.

**Service → Team** shows the roster and each person’s duty status. Select a
worker for their contract, training and rota. Tapping a bartender’s portrait in
the **Bartenders** indicator opens their details directly. Use **Back** to
return to the roster and **Hire floor staff** to see available contracts.
When a contract expires, the person stops working and stops drawing wages.
Their roster entry stays available.
**Rehire** costs ฿1,200 for bartenders (฿4,500 for hosts/dancers) for another ten days and keeps their training. Rehiring is
manual unless you enable AFK mode, which pays affordable renewals during live play and background catch-up. Existing saves retain their hires and apply
previous venue-wide training to those people; new hires start untrained.

One game day is 24 real minutes before skips. Closed hours, off-duty time and
skipped nights during play still use the contract. With AFK off, time away pauses every staff
contract, including Nida’s, along with the live calendar. AFK catch-up ages and
renews them as in live play. At
normal hours with overnight skips, ten trading days are about 130 real minutes.
The manager appointment and supplier agreement remain permanent purchases.

Adult hosts and dancers attract their audience and use the same contracts; they
do not serve drinks. Use each person's rota to pause wages, not their contract.
At Hostess bars and gogos, role reassignment changes service and payroll. Switching
a bartender to a host/dancer charges the contract-price difference for the
remaining term, keeping training and charging only the prorated fee. Switching
back does not refund it.
The **Good Company** card lets hosts earn from guests who want conversation,
music or pool. An interested guest who has bought a first drink can sponsor one
hosted round per visit. **Match** means she shares the guest's favourite topic,
adding **฿40** to the quoted price. Base prices are **฿180/220/260** at host levels
1/2/3, so May and Fah benefit from training without changing their preferences.

Choose **Host round / Match**, then use the normal **Serve** button or let a
bartender pour one stocked house lager. No service means no sale. The order waits
at most thirty seconds; once served, the host spends twenty seconds with the
guest while keeping her appeal. **POUR** and **CHEERS** markers show the activity.
Host and guest cannot take a barfine booking during that round.

Three finished rounds fill the **Room Buzz** meter for thirty seconds of **+2
appeal**. It attracts a larger share of existing street traffic, not guaranteed
new customers. There is no extra cash reward. Interrupted company and unserved
orders do not fill the meter. The guest's personal drink plan is unchanged.

**Auto-host rounds · ฿1,500** finds matches automatically. It gives hosted-drinks-only
colleagues first choice in a tie, and has an on/off toggle in Service. If automatic
barfines are also on, eligible bookings run first. Someone must still serve every
drink. Hosted drinks spend the same finite entertainment budget as barfines;
a smaller round can leave a guest unable to afford a booking. Ordinary-trade
forecasts exclude these additional live rounds and temporary Buzz.

At a Hostess bar, the **Good Company** card in the room shows each host's availability.
Tap **Accept · ฿500** for an affordable request from a real customer. The fee goes
to the till once; the host leaves for **30 foreground seconds**, and her appeal
is removed until she returns. The card shows the countdown. Up to one/two/three
hosts can be away at once at venue stages one/two/three. Scroll for larger teams.
May and Fah prefer hosted drinks and never accept bookings.

Select a host in **Service → Team** for the same booking controls and training.
Open **Host settings** from the roster to buy **Auto-accept** for **฿3,000**
or toggle it after purchase. It accepts eligible requests on live
ticks using the same consent, contract, rota, customer-budget and capacity rules.
It earns nothing on the startup menu or in offline estimates.

| Host level | Base appeal while present | Bar-fine fee | Training purchase |
| --- | ---: | ---: | --- |
| 1 | +0.6 | ฿500 | Starting level |
| 2 | +1.2 | ฿750 | ฿1,500; venue stage 2 |
| 3 | +1.8 | ฿1,000 | ฿3,000; venue stage 3 |

More appeal improves the venue's share of finite street customers, rather than
guaranteeing arrivals. Training stays with the person after expiry or rehire;
it does not change a fee already paid or shorten an active booking. Colleagues
who decline bookings can train their appeal without changing that preference.
Private activity stays off-screen.

New bookings retain their exact return time across reports and reloads. Older
saved bookings retain their original end-of-shift return, with no extra payment.

Automatic deliveries are a paid supplier agreement. They buy one complete delivery at your supplier price
when stock is below the delivery quantity and orders are waiting. They cannot buy a partial pack or fill an idle bar speculatively. A manager needs stage 2, an on-duty bartender and deliveries, plus the manager purchase price. Managers enable the offline
estimate. Check the current prices and requirements in **Service**.

Renovations need their listed price. Local customer milestones earn loyalty appeal;
shared money can pay for the building but cannot buy those loyalty ranks. **Empire** shows
leases and their running costs. Finish the Blue Hour opening chapter before
buying a second venue. Hostess bars require 20 reputation; gogos require 45.

Fresh campaign pacing is checked with real purchases and closing-tip recovery.
See [verification](TESTING.md) for measured results; targets are not wait timers.
First purchased leases are ฿12,000/24,000/60,000 for beer/hostess/gogo. Each earlier same-type purchase adds 25% of base; the
inherited Blue Hour does not count. Empire displays purchase prices and
ongoing costs separately. Every fourteenth day has a visible 10% retiring-owner
offer, rotating hostess/beer/gogo. These are
simulation results for a particular investment strategy, not timers or promises
for every play style. [Economy details](ECONOMY.md) include the full measurements.

## If money runs out

Use **Close & count tips** to pause rent, electricity and payroll and collect the
earned jar. Buy stock while closed when the money covers a full pack. Off-duty staff do not
charge wages. If an operating charge becomes unaffordable, the venue closes
before adding new idle debt, while keeping its staff records and upgrades. Contracts still count down.

At an empty shared balance, a closed venue can take an **Owner-run recovery shift**. Anong
covers two minutes of overhead and the team is scheduled off. If the fridge is
empty, Bo provides six recovery drinks whose stock cost is taken only when a
customer buys one. Welcome and serve manually, then reopen with a sustainable
rota. Event closures must finish before recovery can begin.

## Away from the street

With **AFK on**, returning catches up the full street as described above, including
the calendar and automatic incidents. **AFK off** retains the following estimate.

Enabled, viable managed venues can earn an estimated net amount for up to eight
real hours away. Only projected noon–1am windows count, at the game's clock
speed; late permissions do not extend offline hours. The calculation includes
limited demand, stock, saved dirt, each venue's peak windows and costs. An unviable projection pauses instead
of consuming your starting cash. It does not advance the visible clock, cleaning,
heat, raids, promotions, disasters or local milestones. **Journal** distinguishes
time away from eligible trading time and reports the estimate and limiting factors.
Owned stock is consumed; further whole deliveries must be funded by earnings from that
claim, never your opening cash. Manager income can fund that next pack;
leaving stock in the fridge lets drink service begin sooner.
Nida earns no commission. Short claims retain fractional sales and costs, although
restarting a claim can reduce available pack working capital.

**Open managed shift** offers decisions across the same live two-minute shift.
The decision screens pause the model; continuing does not skip the clock or
create another stream of money. Exploring the district and free Toybox sparring are
optional. The street continues after the festival.

## Toybox Muay Thai

Open **Betting** from the street or visit Toybox in the district. Play as Chai
with Mali in his corner. **Free spar** plays one bout. **Free circuit** runs
through Juno, Vega and Orchid. The first to win two rounds takes each bout.
Tied rounds are replayed.

To wager, tap a **Bet** button before the bout. Stake ฿25, ฿50
or ฿100 of shared money once per game day. A win pays back twice the stake,
including your original stake. A loss or quitting before a result forfeits it.
An interrupted bout ends when you close the game, and its stake stays spent.
Street trading pauses while you are in the ring.

- **A/D** or **Left/Right** moves. **W/Up** jumps. **S/Down** crouches and guards.
- **J** punches, **K** kicks, and **L** throws a close-range elbow.
- **Forward + J** at close range throws a knee. **Jump + K** throws a flying
  knee. **Forward + K** throws a roundhouse.
- **Crouch + J** throws an uppercut and **Crouch + K** throws a low kick.
- On touchscreens, use the D-pad and the **Punch**, **Kick** and **Elbow**
  buttons. Hold the direction with one thumb and tap the attack with the other.

During the fight, the bar soundtrack gives way to traditional ringside music.
The game’s mute setting applies to both tracks.
[Field recording](https://freesound.org/people/nonzeroenfilade/sounds/172102/).

## Buffalo Derby

Open **Betting → Buffalo Derby**. Name one to six local ticket
holders, pick **Classic** or **Form**, and open the race card. Every race has
six buffaloes and fixed quotes from 2:1 to 20:1.

Choose a buffalo, the kind of ticket and a stake from ฿2 to ฿1,000. Set a stake
to 0 to sit out. All tickets draw from the bar's shared cash when the gates open,
so the combined stake must fit the available balance. The return includes your
stake on a winning ticket and goes straight into shared cash.

| Ticket | Required finish | Total return |
| --- | --- | --- |
| Win | First | Stake × odds |
| Place | First or second | Stake plus 20–25% of stake × (odds − 1) |
| Show | First, second or third | Stake plus 10–15% of stake × (odds − 1) |

Form adds ratings, recent finishes, Quinella, Exacta, Trifecta and Box Trifecta.
Quinella picks the first two in either order and pays the product of their odds
times the stake, divided by two. Exacta and Trifecta require the top two or
three in exact order and pay the full product times the stake. Box Trifecta
takes the top three in any order and divides that return by six. Returns round
to the nearest baht. Four withdrawals void a race and refund the paid stakes.

**Auto racing** lets you set a strategy, ticket type, race count and stake. A
zero auto stake uses about 10% of each ticket holder's share of the available
cash, subject to the usual ticket limits. **Stop auto** finishes the booked
race and stops future stakes. The street pauses while the track is open. **Save
& exit** stops auto racing and saves any paid ticket in place. Reopen the Derby
and choose **Resume race** to watch it finish. AFK and offline play place no bets.

Space starts or advances a race, Esc pauses or closes a panel, F1 opens Help,
F8 saves and F10 toggles Sound. On touch, use the on-screen controls. **Records**
has stable totals and separate Classic and Form scoreboards. **Build recent
form** runs practice races without spending bar cash. See **Money & costs** for
actual stakes, payouts and refunds. Finish an open paid race before starting a
new prestige season.

## Twelve places and Nida outside

Stage-one beer bars offer three seating purchases: ฿400, ฿800 and **Compact layout · ฿1,200**.
At stage one, the last purchase holds **twelve customers with pool and fans**.
The wall benches show the new arrangement. It increases room, not demand or speed.

Find **Frontage promoter** in Service. **Nida** costs ฿1,200 for ten days with no drink commission. She welcomes automatically and
has no hourly wage, but she never pours drinks. Her slot does not consume a
bartender position. Compare the hire preview's unattended net with its estimate
when you serve whenever ready. If service is already limiting sales, improve it
before paying to attract a longer queue.

Welcome reads **Nida is welcoming** while she works; you can still Serve and Chat.
Faster Welcome does nothing extra during her shift. Buy it only if you want faster
manual welcoming while she is off duty or out of contract. It does not improve
her attraction or shorten Chat’s twenty-second recovery.
Her rota stops new attraction. She takes no commission, including on old waiting
orders or offline sales. Previously paid commission remains historical; unpaid
commitments and fractional carry are cancelled without a cash refund. At expiry,
rehire the same person for ฿1,200. Find **Rehire Nida** directly under Frontage
promoter. The control shows exactly how much of her contract fee is missing. If her contract is active but
she is off duty, use her rota instead. Closed/skipped play and AFK catch-up count toward her term; AFK-off absence pauses it.

At venue stage two, train Nida or a dancer for ฿800; stage three unlocks a second
฿1,600 tier. These improve audience appeal, never bartender speed. Skills stay
with the person after rehiring. Attraction still competes for shared street
visitors; it does not guarantee a sale.

## Follow the profit cycle

A visitor normally plans one or two rounds. The optional **Show visit plans**
control in Service tells you their actual plan and whether they are waiting,
drinking or finishing pool. A cyan glass is a drinking guest; yellow/red dots
still indicate waiting orders. They finish the final drink before freeing a seat.
Happy one-drink visitors can become regulars too.

**Your profit cycle** shows the last completed shift's actual customer profit,
manager income separately, its sample duration, and distinct arrival/order/sale/
completed-visit counts. Before the first report it uses the current shift.
This uses the cost of stock sold; the street's five-second cashflow also counts
whole stock deliveries, so the two figures can differ. Neither is a reward button.

- Turned-away guests: add seats or improve drinking turnover with music.
- Waiting orders lost: help serve or train a bartender.
- Empty room with spare service: improve frontage or invite customers.
- Stockouts: stock and deliveries come before advertising harder.

Each beer-bar stage unlocks more purchases: seating caps 3/5/7, frontage 1/3/5,
fridges 2/3/4, music 1/2/4 and personal bartender training 2/4/6. Stage-three
training adds 8-second service for ฿2,000 and 6-second service for ฿2,400.
The next locked upgrade shows its required stage. All still cost money; raising
a stage does not buy them for you. Check the
[price table](design/PROFIT_CYCLE.md#beer-bar-investment-tracks).

## Getting past the stage-two saving gap

Open **Service → Upgrades** for the **Regulars Club**. It costs ฿600, then
฿1,200 and ฿2,400, requiring 10/20/35 regulars at that venue. At each tier, 35/65/100%
of new arrivals join: they plan and budget for an extra round, capped at three. Visitors already in the bar are unchanged. Birthday and club still cap
at three drinks. The offer's estimated net change is not a guaranteed payout.

For an upgraded bar with no waiting orders, try the club and better music before
hiring more servers. If orders queue, stage-two bartender training adds
**15→12 seconds for ฿1,200**, then **12→10 for ฿1,600** per person. Training
survives rehire; current recovery finishes normally. Use the staff indicator and
shift report to see whether these purchases actually sell more drinks.

## Music and automation purchases

Buy **Music system · ฿1,200** in Service equipment. Customers ask for their next
round after 25 seconds rather than 35; they still need money and service. The
Music indicator shows playing while open and off while closed. At stage two,
**Better sound system · ฿2,400** reduces future repeats to 18 seconds. Existing
repeat timers finish normally. Beer-bar stage three adds ฿3,600 and ฿4,800 tiers
for 14 and 11 seconds. Drinking the final round uses the same timer before the
guest leaves (or finishes pool). Party timing is 26/19/14/11/8 seconds. Muting the game
does not remove the upgrade's effect.

**Buy auto-serve · ฿3,000** replaces repeated Serve taps. It uses the same timer,
stock and real orders, with an on/off toggle. It does not make that timer faster.
At stage two, the final **Faster pouring · ฿5,600** purchase reduces future refills
from four seconds to two. Current refills finish normally. Welcome still caps
at four seconds and Chat still takes twenty.

Supplier upgrades cost ฿900/1,200/2,400/4,800/9,600 for levels 1–5. Packs then
cost ฿228 for six, then ฿432/408/384/360 for twelve. Levels three/four need venue stage two; level five needs
stage three. Discounts affect new stock, including manual purchases. Previously
bought drinks keep their paid cost in profit reports.

Managers cost ฿2,000, then ฿6,000 and ฿18,000. They add a separate bonus of
25% / 50% / 75% of actual drink and paid-pool gross margin. Empty rooms earn
no bonus. Level one needs stage two, a bartender and deliveries; later levels
need stage three. Managers keep their cleaning
and offline duties and cost ฿12/minute overhead.

The **฿/s under MONEY** refreshes every five foreground seconds. It covers net
trading across all venues, including stock purchases, wages, commission and
fines. It excludes tips, one-off investments and offline payouts. Buying a pack can
make one sample negative; look at several samples and the full shift report.

## Saves and versions

There is one local campaign slot. New Game saves immediately; later saves happen
after decisions, every fifteen seconds, and on normal close or application pause,
with a backup retained. Waiting on the startup menu does not run the business,
write saves or claim offline estimates. Resume claims eligible time away once.
Current schema 17 combines tills, bank and reserve into one exact balance,
adds recent money movements and retains sponsored orders, paid rounds, guest interests and Buzz.
Schema 14 also retains host training, auto-accept and fractional booking
return deadlines. Schema 13 visit plans/phases, beer-bar tiers and personal
training are preserved. Existing visitors finish their old saved visit rules; new arrivals use
the new plans. Older campaigns receive no free upgrades or refunds; existing
guests keep their budgets and visit limits. Save schema 9 retains staff cooldowns and actual service counters; older partial
work keeps its remaining wait. Schema 8 also retains celebration dates, reports and visitor patience.
The schema-7 fields preserve music, auto-serve, supplier/manager tiers, stock purchase
costs and the five-second net sample alongside existing timers and commission.
Existing manager/supplier appointments become level one without another fee. Migration does not
grant a promoter, compact layout or audience training for free. Migration from
pre-clock saves introduces noon on the campaign’s existing day,
with initially clean venues. Old campaigns preserve owned progress when migrated, so an existing stage-3 bar
will not revert to stage 1 for the new balance. Use a fresh campaign if you want
to play the revised opening. **New Game** and **Restart campaign** replace that
run and remove its old backup after confirmation; back up saves
first if you want to keep it. [Developer setup](../DEVELOPMENT.md) lists save paths.

The source branch and a published release may be different builds. Use the
checkout containing the changes you want to play, and avoid running two versions
against the same campaign at once.

The build version is in the lower-right corner. Include that corner when sharing
a screenshot for a bug report.

## Cold beer and bulk terms

Each better fridge tier adds forty stock spaces and one extra reputation point
per ten satisfied visits at that bar. With no upgrade that milestone earns +1;
with fridge levels one/two it earns +2/+3, up to 100 reputation. Buying the fridge
alone grants no reputation. Existing fridges benefit from future happy visits.

Every venue starts with a cabinet whose bottles show roughly how full it is.
Buying a fridge upgrade reveals the new cabinet in the room. Beer bars can add
a shelf, a side compartment, twin doors and a cold drawer. Hostess bars and
gogos have the first two upgrades.
Upgrades stays open after buying a fridge, keeping your filter and scroll position.

Supplier levels 0/1 buy six drinks for ฿228. Levels 2/3/4/5 buy twelve for
฿432/408/384/360. The button shows the current quantity and total bill. Eleven empty
spaces or ฿431 cannot buy a level-two delivery. Auto-stock also keeps cash for
the next operating charge; managed offline deliveries use their own earned funds.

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

## Action readiness and event time

Serve, Welcome and Chat use the same bright mint button when clickable. Their
refill bars show cooldown recovery; a dim button explains missing orders, urgent
guests, seats or other requirements. Welcome and Chat still share a timer.

Street-event banners and their Events details have a draining bar for time until
an announced event starts or an active event ends. Active venue promotions show
the same indicator in Events. The seconds readout remains visible. Rat Plague
has no duration bar once active: catch the remaining rats or leave it to Bo.

## Finding talented staff

**Team → Hire floor staff** can discover Copper, Rose, Ruby or Platinum as a bartender,
or Violet, Goldie, Scarlet or Onyx as a host/dancer. The card shows rarity and
talents. Platinum is exceptionally fast; Rose trades speed for larger tips.
Entertainers improve appeal and tips from actual drinks, without serving orders.
Tap the hiring **?** for current odds. Contracts and wages cost the normal amount;
renewal retains your discovery. Tips pay when you close and count the jar.
See [all eight profiles](design/STAFF_TALENTS.md).


## A livelier first week and changing your team

Check Events on days two and four for tomorrow’s gathering: **Pim’s Soundcheck
on day three**, then **The Locals’ Warm-Up on day five**. Both run 6–10pm at the
Blue Hour, with free entry, extra traffic and faster drinking. Fill the fridge
and prepare service; the full birthday remains on day seven. Events records
actual sales and costs. These evenings happen once, never offline.

In Upgrades, open the question-mark help for estimated before/after baht per
second, both with you serving and with automatic service. These are forecasts,
not guaranteed income; stock interruptions and the purchase price are excluded.

In Team, select a floor worker to see **End contract** and the refund. Eight
days left on a ten-day ฿1,200 contract returns ฿768: unused value ฿960 minus
20%. Training costs are not refundable. Busy hosts and absent workers must
finish their commitments first. The next hire is random and costs the full
contract price. Named workers keep training if rediscovered; renewing an expired
worker still keeps that person without a roll. Nida uses her existing off-duty
and renewal controls. AFK never replaces staff whose contracts you ended.

## Starting another season

Complete the Pattaya Kings Street Festival, then open **Empire → Seasons**. You can
keep playing your existing street indefinitely. A new season requires Review and
a second **Archive street & start season** confirmation; AFK never presses it.

You do not need every upgrade to prestige. Festival completion earns one star;
all eight venues at stage three add a bonus star. Equipment completion is not
required. The live status immediately above Review and final confirmation names
anything temporarily blocking the reset. A warning countdown means the event
is about to start; prestige stays locked until that event finishes, even if you
paid for preparation. Event timers advance while venues trade. The button
unlocks automatically when the blocker clears; Seasons keeps normal street time.

You keep every colleague's paid service, audience and hosting training, named
talents, guide training, Legacy Stars and career records. Old cash, unpaid tips,
venues, equipment, local reputation, visits and contracts reset. The preview
shows the exact new fund: ฿1,500 plus previously purchased Opening fund ranks,
one stage-one flagship and twelve drinks on day one. Your previous street is
archived before the new season is saved.

In **Team → Career roster**, choose a role and rehire your trained colleagues.
Bartenders/promoters cost ฿1,200, hosts/dancers ฿4,500 for ten days. Usual position
and venue-type requirements apply. Their training works immediately; it does not
need purchasing again. Unassigned staff have no wages or ticking contracts.
Ending a floor contract in a later season puts that person back in this roster.

Earn one Legacy Star for the festival, one extra for eight stage-three venues,
and one extra for completing both of your theme's optional goals. Stars arrive
only when you start the next season. Spend them in Seasons on Opening fund,
Cellar planning or Word of mouth. Each has three ranks, costing 1/2/3 stars.
Storage buys no stock; additional traffic still needs seats and service.

Choose Local Legends for regulars and paid pool, Postcard Nights for tourists and
gogo trade, or Velvet Headliners for hosted rounds and shows. The Next Big Thing
keeps the usual audience without an objective bonus. Goals count real completed
visits and sales, including full AFK catch-up, and have no daily deadline.

Your flagship opens as **Jade Lounge**, then **Skyline Terrace**, then **Grand
Lotus**. Each has different architecture and counter positions. Later Grand
Lotus collections add decorative finishes and numbered honours. You still buy
and renovate the business inside the room. See [full season rules](design/PRESTIGE_SEASONS.md).


## Playing in a browser

Open [PattayaKings.com/play/](https://pattayakings.com/play/), then choose Start
game. First load downloads approximately 70 MB. Use mouse or touch controls;
landscape works best on phones. Fullscreen and the game's Sound/Muted controls
are optional. The startup menu waits for New Game or Resume.

Saves stay in this browser on this device. There is no cloud sync or automatic
transfer to the native downloads. Clearing site data/private browsing can lose
progress, and storage notices explain when persistence is unavailable or not
protected from browser cleanup. If the device cannot run the browser version,
use a native download from the website.

Hidden tabs stop live processing. Returning uses the existing AFK/offline rules
once; menus and explicit decisions stay paused. The version button downloads a
JSON report through the browser. Review it before attaching it to a GitHub issue.
