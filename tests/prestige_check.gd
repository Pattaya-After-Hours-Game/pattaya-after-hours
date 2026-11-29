extends RefCounted

const Campaign = preload("res://scripts/campaign.gd")
const P = Campaign.Prestige
const C = preload("res://scripts/street_content.gd")
const Art = preload("res://scripts/art.gd")

func prepared() -> RefCounted:
	var m = Campaign.new(72)
	m.s.cash = 8000000
	m.s.day = 24
	m.s.street.chapter = 5
	m.s.street.festival = true
	m.s.street.festivals = 1
	m.s.street.afk = true
	m.s.street.event = {}
	for i in 8:
		if i>0:
			var new_bar: Dictionary = m.street.make_bar(i%3,i)
			m.s.street.bars.append(new_bar)
			new_bar.merge(m.street.economy.new_fields())
			m.street.economy.ensure_stock_lots(new_bar)
		var b: Dictionary = m.s.street.bars[i]
		b.stage = 3
		m.street.economy.hire_staff(b,0,"gabby" if i==0 else "")
		b.team[0].training = 6
		b.team[0].drinks_served = 12+i
		b.team[0].service_ready = 500.75
		m.street.economy.hire_staff(b,3)
		b.team[1].audience_training = 2
		if b.type==1:
			m.street.economy.hire_staff(b,1,"host-goldie" if i==1 else "daisy" if i==4 else "")
			b.team[2].audience_training = 2
			b.team[2].host_training = 2
		if b.type==2:
			m.street.economy.hire_staff(b,2,"host-scarlet" if i==2 else "")
			b.team[2].audience_training = 2
	m.s.staff[1].tour_training = 2
	m.s.staff[1].tour_route = 3
	m.s.staff[1].skill = 8
	return m

func write_save(state: Dictionary) -> void:
	var file := FileAccess.open(Campaign.SAVE,FileAccess.WRITE)
	file.store_string(JSON.stringify(state))
	file.close()

func run(test: SceneTree) -> void:
	var m = Campaign.new(72)
	var before := JSON.stringify(m.s)
	test.check(m.s.cash==228 and m.street.selected().stock==12 and m.s.career==P.defaults(),"Prestige does not gift cash, training or stars to a fresh campaign")
	m.start_next_season("locals",1)
	test.check(JSON.stringify(m.s)==before,"Festival gate rejects an early season reset without mutation")
	m = prepared()
	before = JSON.stringify(m.s)
	var seed_before: int = m.rng.state
	var crew := P.gather(m.s)
	var offer := P.quote(m.s)
	P.challenge(m.s)
	P.perk_offer(m.s,"reach")
	test.check(JSON.stringify(m.s)==before and m.rng.state==seed_before and crew.roster.size()==21,"Season previews are read-only and preserve all floor and frontage staff")
	test.check(offer.enabled and offer.stars==2 and offer.cash==1500,"Festival plus eight fully developed venues earns two stars")
	for phase in ["fight","guided_choice","godzilla"]:
		m.s.phase = phase
		before = JSON.stringify(m.s)
		m.start_next_season("locals",1)
		test.check(JSON.stringify(m.s)==before,"An explicit interactive decision cannot be reset by prestige")
	m.s.phase = "plan"
	m.s.street.afk_catchup = {"seconds":10,"remaining":10,"cash":m.s.cash,"day":24}
	test.check(not P.quote(m.s).enabled,"Finish pending catch-up before changing seasons")
	m.s.street.afk_catchup = {}
	m.s.street.event = {"id":0}
	test.check(not P.quote(m.s).enabled,"Live events must finish before a season ends")
	m.s.street.event = {}
	var copy = m.tuning_copy()
	before = JSON.stringify(copy.s)
	copy.start_next_season("locals",1)
	test.check(JSON.stringify(copy.s)==before,"A tuning sandbox cannot overwrite the real campaign with prestige")
	# Archive failure leaves the old state and RNG untouched.
	DirAccess.make_dir_recursive_absolute(Campaign.PRESTIGE_BACKUP+".tmp")
	before = JSON.stringify(m.s)
	m.start_next_season("locals",1)
	test.check(JSON.stringify(m.s)==before and m.rng.state==seed_before,"Failed archive cannot reset the street or award stars")
	DirAccess.remove_absolute(Campaign.PRESTIGE_BACKUP+".tmp")
	# Main-save failure also leaves the live street untouched.
	DirAccess.make_dir_recursive_absolute(Campaign.SAVE+".tmp")
	m.start_next_season("locals",1)
	test.check(JSON.stringify(m.s)==before and m.rng.state==seed_before,"Failed replacement save cannot reset the live street or RNG")
	DirAccess.remove_absolute(Campaign.SAVE+".tmp")
	var result: String = m.start_next_season("locals",1)
	test.check(result.begins_with("Season 2 opened") and m.s.career.season==2 and m.s.career.stars==2,"Season and rewards commit together")
	test.check(m.s.day==1 and m.s.cash==1500 and m.s.street.bars.size()==1 and m.street.selected().stage==1 and m.street.selected().stock==12 and m.street.selected().team.is_empty(),"New season resets calendar, street, equipment and contracts with its disclosed opening fund")
	test.check(m.s.career.roster==crew.roster and m.s.career.next_id==crew.next_id and m.s.staff[1].tour_training==2 and m.s.staff[1].tour_route==3 and m.s.staff[1].skill==8,"Every paid personal training level survives; no staff are automatically hired")
	test.check(m.street.selected().prestige_level==1 and m.s.street.afk and not m.s.street.festival and m.s.career.stats==P.defaults().stats,"New flagship appearance, AFK preference and fresh objective state")
	var archived: Variant = m._read(Campaign.PRESTIGE_BACKUP)
	test.check(archived!=null and archived.street.bars.size()==8 and archived.cash>7000000 and archived.career.season==1,"Independent pre-prestige archive retains the complete old street")
	var loaded = Campaign.new(1)
	test.check(loaded.load_game() and loaded.s.career==m.s.career,"All roster identities, training, stars and history round-trip through validated saves")
	before = JSON.stringify(m.s)
	m.start_next_season("locals",1)
	m.start_next_season("locals",2)
	test.check(JSON.stringify(m.s)==before,"Double taps and reloaded old confirmations cannot replay season rewards")
	var b: Dictionary = m.street.selected()
	var eco = m.street.economy
	var gabby_id := int(m.s.career.roster[0].id)
	var hiring_seed: int = m.s.street.get("hiring_seed",0)
	before = JSON.stringify(m.s)
	eco.career_offer(b,gabby_id)
	eco.hiring_odds(0)
	test.check(JSON.stringify(m.s)==before and eco.talent_owned("gabby"),"Bench staff reserve unique identities; hiring quotes never roll")
	m.street.action("hire_career",gabby_id)
	test.check(m.s.cash==300 and b.team.size()==1 and b.team[0].training==6 and b.team[0].identity=="gabby" and b.team[0].career_sales==12 and eco.service_seconds(b.team[0])==6,"Returning Gabby costs a normal contract and keeps full endgame service training")
	test.check(m.s.street.get("hiring_seed",0)==hiring_seed and m.s.career.roster.size()==20,"Returning crew are deterministic, not a random draw")
	before = JSON.stringify(m.s)
	eco.hire_career(b,gabby_id)
	test.check(JSON.stringify(m.s)==before,"Repeated career hire cannot duplicate a person or spend twice")
	var specialist: Dictionary = m.s.career.roster.filter(func(p: Dictionary) -> bool: return p.identity=="host-goldie")[0]
	test.check(not eco.career_offer(b,int(specialist.id)).enabled,"Retained host training does not bypass venue-type gates")
	var balance: int = m.s.cash
	P.buy_perk(m.s,"cellar")
	P.buy_perk(m.s,"reach")
	test.check(m.s.career.stars==0 and eco.stock_capacity(b)==42 and is_equal_approx(eco.base_traffic(),8.3) and m.s.cash==balance and b.stock==12,"Legacy benefits spend earned stars; capacity and traffic create no free stock or cash")
	before = JSON.stringify(m.s)
	P.buy_perk(m.s,"reach")
	test.check(JSON.stringify(m.s)==before,"Insufficient stars cannot buy a perk")
	test.check(eco.audience_weights()==[60,25,15],"Local Legends changes the shared audience mix")
	# Personal service history and training survive dismissal, renewal and the next reset.
	b.team[0].drinks_served = 5
	eco.end_contract(b,0)
	test.check(m.s.career.roster.filter(func(p: Dictionary) -> bool: return p.id==gabby_id)[0].sales==17,"Returning crew retain cumulative real sales on contract exit")
	m.s.cash = 1200
	m.street.action("hire_career",gabby_id)
	b.team[0].contract_left = 0
	b.team[0].on = false
	m.s.cash = 1200
	m.street.action("rehire",0)
	test.check(b.team[0].training==6 and b.team[0].career_sales==17,"Ordinary contract renewal retains career training and history")
	m.s.career.stats.locals = 800
	m.s.career.stats.pool = 50
	m.s.street.festival = true
	test.check(P.reward(m.s)==2 and P.challenge(m.s).complete,"Completed season objective adds exactly one farewell star")
	m.start_next_season("tourists",2)
	test.check(m.s.career.season==3 and m.s.career.roster.size()==21 and m.s.career.stars==2 and m.s.career.earned==4 and m.s.career.history.size()==2,"Second prestige includes bench and employed staff once and keeps permanent perks")
	test.check(P.valid(m.s.career,m.s.street.bars) and m.street.economy.audience_weights()==[25,55,20],"Repeated season progression remains valid with a different theme")
	m.save_game()
	test.check(loaded.load_game() and loaded.s.career==m.s.career,"Second-season benefits and multi-season history reload exactly")
	for corruption in ["training","host","duplicate","stars","fraction","legacy"]:
		var state: Dictionary = m.s.duplicate(true)
		match corruption:
			"training": state.career.roster[0].training = 7
			"host": state.career.roster.filter(func(p: Dictionary) -> bool: return p.identity=="host-goldie")[0].host = 0
			"duplicate": state.career.roster.append(state.career.roster[0].duplicate(true))
			"stars": state.career.stars += 1
			"fraction": state.career.season = 1.5
			"legacy": state.street.bars[0].prestige_level = 99
		write_save(state)
		test.check(m._read(Campaign.SAVE)==null,"Malformed career %s is rejected" % corruption)
	# Older saves gain only empty career metadata, never assets or rewards.
	var old = Campaign.new(72)
	old.s.erase("career")
	write_save(old.s)
	test.check(loaded.load_game() and loaded.s.career==P.defaults() and loaded.s.cash==228 and loaded.street.selected().stock==12,"Pre-prestige saves migrate without economic rewards")
	for level in range(1,7):
		var tex := Art.venue(0,1,false,false,0,level)
		test.check(tex!=null and tex.get_size()==Vector2(960,540),"Every prestige room resolves to a complete gameplay background")
		var rich := Art.venue(0,3,true,true,4,level)
		test.check(rich.get_image().get_data()!=tex.get_image().get_data(),"Premium rooms still display purchased equipment only")
	for path in [Campaign.SAVE,Campaign.BACKUP,Campaign.PRESTIGE_BACKUP]: DirAccess.remove_absolute(path)
	check_objective_accounting(test)

func check_objective_accounting(test: SceneTree) -> void:
	var m = Campaign.new(72).tuning_copy()
	var b: Dictionary = m.street.selected()
	var eco = m.street.economy
	b.type = 2
	eco.serve(b,1)
	test.check(m.s.career.stats.gogo==1,"Season drink objectives count a real paid gogo sale")
	var guest: Dictionary = b.customers[0]
	guest.audience = 0
	guest.visit_complete = true
	guest.missed = false
	eco.depart(b,guest)
	test.check(m.s.career.stats.locals==1 and m.s.career.stats.tourists==0,"Happy local objective uses a completed actual visit")
	b.type = 0
	b.equipment.pool = 1
	for g in b.customers:
		g.pool = true
		g.played = false
		g.playing = false
		g.pool_wait = 0
	eco.pool_tick(b)
	eco.pool_tick(b)
	test.check(m.s.career.stats.pool==1 and b.games.size()==1,"A paid pool game counts once at its real start")
	m = preload("res://tests/bar_fine_check.gd").new().fixture(3)
	b = m.street.selected()
	eco = m.street.economy
	preload("res://tests/hosted_drinks_check.gd").new().guest(m)
	eco.invite_hosted(b,1)
	test.check(m.s.career.stats.hosted==0,"A hosted invitation is not a paid round")
	eco.serve_hosted(b)
	eco.serve_hosted(b)
	test.check(m.s.career.stats.hosted==1,"Paid hosted round counts once; bar fines and invitations add nothing")
	m = prepared()
	m.start_next_season("showtime",1)
	m.s.cash = 50000
	m.street.action("hire_career",1)
	m.street.action("restock")
	var live = m.tuning_copy()
	var away = m.tuning_copy()
	var now := int(Time.get_unix_time_from_system())+300
	for i in 300: live.street.advance(1)
	away.s.street.last_seen = now-300
	away.street.claim_offline(now)
	test.check(away.s.career==live.s.career and away.s.street.served==live.s.street.served and away.s.career.season==2,"AFK continues season objectives and training without auto-prestiging")
	for path in [Campaign.SAVE,Campaign.BACKUP,Campaign.PRESTIGE_BACKUP]: DirAccess.remove_absolute(path)

func find_button(node: Node, prefix: String) -> Button:
	if node is Button and node.text.begins_with(prefix): return node
	for child in node.get_children():
		var found := find_button(child,prefix)
		if found: return found
	return null

func run_ui(test: SceneTree) -> void:
	var app = load("res://main.tscn").instantiate()
	test.root.add_child(app)
	app.set_process(false)
	app.start_new_game()
	app.model = prepared()
	app.show_tutorial_hint = false
	var before := JSON.stringify(app.model.s)
	app.open_prestige()
	await test.process_frame
	test.check(JSON.stringify(app.model.s)==before,"Opening the prestige preview never advances, spends or resets")
	find_button(app.column,"Review & start").pressed.emit()
	await test.process_frame
	test.check(JSON.stringify(app.model.s)==before and find_button(app.column,"Archive street & start")!=null,"The first prestige tap only opens an explicit reset confirmation")
	find_button(app.column,"Keep this street").pressed.emit()
	test.check(app.model.s.career.season==1,"Cancelling prestige keeps the whole existing street")
	find_button(app.column,"Review & start").pressed.emit()
	find_button(app.column,"Archive street & start").pressed.emit()
	await test.process_frame
	test.check(app.model.s.career.season==2 and app.team_page=="career","Confirmed season starts in the returning-crew panel")
	var button := app.column.find_child("CareerHire_1",true,false) as Button
	test.check(button!=null and not button.disabled,"A saved crew identity has an actionable returning contract")
	if button: button.pressed.emit()
	await test.process_frame
	test.check(app.model.street.selected().team.size()==1 and app.model.street.selected().team[0].training==6,"Career UI hires the selected trained person")
	app.open_prestige()
	find_button(app.column,"Cellar planning").pressed.emit()
	test.check(app.model.s.career.perks.cellar==1 and app.model.s.career.perks.reach==0,"Each benefit button binds its own perk")
	app.queue_free()
	await test.process_frame
