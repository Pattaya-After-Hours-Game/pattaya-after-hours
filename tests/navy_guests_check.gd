extends RefCounted
const Campaign = preload("res://scripts/campaign.gd")
const Art = preload("res://scripts/art.gd")
const C = preload("res://scripts/street_content.gd")

func actor(app: Control, id: int) -> Dictionary:
	return app.city.scene_people(app.model.street.selected()).filter(func(p: Dictionary) -> bool: return p.get("customer_id",-1)==id)[0]

func run(test: SceneTree) -> void:
	for kind in 3:
		var m = Campaign.new(72)
		var control = Campaign.new(72)
		var bar: Dictionary = m.street.selected()
		var baseline: Dictionary = control.street.selected()
		for campaign in [m,control]:
			campaign.street.selected().type = kind
			campaign.street.selected().stage = 2
			campaign.s.street.next_customer = 40
			campaign.street.announce(1)
		var original: Array = bar.customers.duplicate(true)
		m.street.start_event()
		test.check(bar.customers==original,"Starting shore leave never reskins existing visitors or adds a decorative crowd")
		var seen := {}
		for i in 3:
			test.check(m.street.economy.admit(bar,false,false,1),"Navy visitors use normal venue admission")
			control.street.economy.admit(baseline,false,false,1)
			var visitor: Dictionary = bar.customers.back()
			seen[visitor.appearance] = true
			var economic := visitor.duplicate(true)
			economic.erase("appearance")
			test.check(economic==baseline.customers.back(),"Sailor art changes no order, quote, budget, round plan, patience or customer field")
			test.check(m.s.street.economy_seed==control.s.street.economy_seed and m.s.cash==control.s.cash and bar.stock==baseline.stock,"Sailor selection consumes no extra RNG, cash or stock")
			test.check(Art.customer_character_id(Art.customer_sprite(visitor.id,visitor.appearance))==visitor.appearance,"Each Navy identity resolves through the existing individual customer catalog")
		test.check(seen.size()==3,"All three sailor designs are reachable in every venue type")
		m.street.economy.serve(bar,20)
		control.street.economy.serve(baseline,20)
		test.check(bar.sold==baseline.sold and bar.stock==baseline.stock and m.s.cash==control.s.cash,"Real Navy drink service keeps ordinary paid-stock accounting and receipts")
		m.save_game()
		var loaded = Campaign.new(1)
		test.check(loaded.load_game() and loaded.street.selected().customers==bar.customers,"Active-event save/reload retains all sailor visits and paid drinking state")
		var retained := JSON.stringify(bar.customers)
		m.street.finish_event()
		test.check(JSON.stringify(bar.customers)==retained,"Event expiry lets existing sailors finish their paid visits without changing appearance")
		m.street.economy.admit(bar,false,false,1)
		test.check(not bar.customers.back().get("appearance","") in C.NAVY_GUESTS,"New visitors stop receiving sailor identities when the event ends")
		m.save_game()
		test.check(loaded.load_game() and loaded.street.selected().customers==bar.customers,"Sailors finishing after the event remain valid saved customers")
		# Invalid identities fail closed, even with a valid saved event.
		bar.customers.back().appearance = "usn-unknown"
		m.save_game()
		test.check(m._read(Campaign.SAVE)==null,"Unknown sailor identities are rejected")
	# Other audiences and warning/ordinary/other-event/practice arrivals keep their cast.
	for mode in ["ordinary","warning","other-event","local","nightlife","opening","practice"]:
		var m = Campaign.new(72)
		var b: Dictionary = m.street.selected()
		b.customers.clear()
		m.s.street.next_customer = 40
		if mode!="ordinary":
			m.street.announce(4 if mode=="other-event" else 1)
			if mode!="warning": m.street.start_event()
		if mode=="practice": m.s.practice = true
		m.street.economy.admit(b,false,mode=="opening",0 if mode=="local" else 2 if mode=="nightlife" else 1)
		test.check(b.customers.is_empty() or not b.customers[0].get("appearance","") in C.NAVY_GUESTS,"Navy art does not leak into "+mode+" arrivals")
	var m = Campaign.new(72)
	var b: Dictionary = m.street.selected()
	m.street.announce(1)
	m.street.start_event()
	while b.customers.size()<m.street.economy.seats(b): m.street.economy.admit(b,false,false,1)
	var seed_before: int = m.s.street.economy_seed
	var next_before: int = m.s.street.next_customer
	test.check(not m.street.economy.admit(b,false,false,1) and m.s.street.economy_seed==seed_before and m.s.street.next_customer==next_before,"Full rooms reject sailors before spending an ID or RNG draw")
	b.open = false
	test.check(not m.street.economy.admit(b,false,false,1),"Closed venues cannot admit sailors")
	# No new event guests during offline forecasts/claims, nor a saved-visit repaint.
	b.manager = true
	b.restock = true
	m.s.street.last_seen = 1000
	var guests := JSON.stringify(b.customers)
	m.street.claim_offline(1100)
	test.check(JSON.stringify(b.customers)==guests,"Offline claims cannot invent or repaint Navy visitors")
	for identity in C.NAVY_GUESTS:
		var spec: Dictionary = Art.customer_catalog()[identity]
		for state in ["idle","walk","walk_front","walk_back","drinking","chat","pool","seated_idle","seated_drinking","seated_chat","watch","beer_watch","beer_walk","beer_walk_front","beer_walk_back","beer_seated_idle","beer_seated_drinking","beer_chat","beer_seated_chat"]:
			test.check(spec.animations.has(state),"Sailor catalog includes "+state)
		for state in ["walk","walk_front","walk_back","beer_walk","beer_walk_front","beer_walk_back"]:
			test.check(spec.animations[state][0]!=spec.animations[state][1],"Navy walk cycles alternate their authored steps")
	await check_ui(test)
	for path in [Campaign.SAVE,Campaign.BACKUP]:
		if FileAccess.file_exists(path): DirAccess.remove_absolute(path)

func check_ui(test: SceneTree) -> void:
	var app = load("res://main.tscn").instantiate()
	test.root.add_child(app)
	app.start_new_game()
	app.set_process(false)
	app.muted = true
	app.music.stop()
	var b: Dictionary = app.model.street.selected()
	b.customers.clear()
	app.render()
	app.city.set_process(false)
	app.model.street.announce(1)
	app.model.street.start_event()
	app.model.s.street.next_customer = 40
	for i in 3: app.model.street.economy.admit(b,false,false,1)
	app.render()
	app.city.set_process(false)
	var guest: Dictionary = b.customers[0]
	var p := actor(app,guest.id)
	test.check(p.draw_who=="customer-"+guest.appearance and not p.visual_pose.begins_with("beer_"),"New sailor walks into the live scene empty-handed")
	app.model.street.economy.serve(b,3)
	app.render()
	app.city.set_process(false)
	p = actor(app,guest.id)
	test.check(guest.drinks==1 and p.visual_pose.begins_with("beer_"),"Only a real paid sale gives the sailor a beer-carrying pose")
	var before := JSON.stringify(app.model.s)
	for i in 100:
		app.city.clock += .05
		app.city.update_customer_motion(.05)
		app.city.scene_people(b)
		if i%20==0: app.render(true)
	test.check(JSON.stringify(app.model.s)==before,"Sailor animation and HUD refreshes never change simulation state")
	app.model.street.finish_event()
	app.render()
	test.check(actor(app,guest.id).draw_who=="customer-"+guest.appearance,"Event banner expiry keeps the same sailor sprite during the remaining visit")
	b.open = false
	app.render()
	test.check(app.city.scene_people(b).filter(func(person: Dictionary) -> bool: return person.customer).is_empty(),"Closed venue draws no Navy customers")
	app.queue_free()
	await test.process_frame
