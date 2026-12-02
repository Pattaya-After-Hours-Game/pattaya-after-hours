extends RefCounted

const Campaign = preload("res://scripts/campaign.gd")
const C = preload("res://scripts/street_content.gd")

func prepared() -> RefCounted:
	var m = Campaign.new(72).tuning_copy()
	m.s.cash = 100000
	m.street.action("hire",0)
	m.street.action("restock")
	m.street.action("auto_serve")
	m.street.action("afk")
	m.street.selected().team[0].contract_left = 60
	m.s.day = 6
	m.s.street.minute = 1438
	m.s.street.offline_cursor = 1438
	m.s.street.tick_fraction = 0.25
	m.street.announce(C.RAT_PLAGUE)
	return m

func comparable(m: RefCounted) -> Dictionary:
	var state: Dictionary = m.s.duplicate(true)
	state.erase("log")
	state.erase("rng")
	for key in ["last_seen","history","afk_report","afk_catchup"]: state.street.erase(key)
	return state

func run(test: SceneTree) -> void:
	var now := int(Time.get_unix_time_from_system())+100
	var live = prepared()
	var away = live.tuning_copy()
	away.s.street.last_seen = now-2000
	var start_cash: int = away.s.cash
	for _second in 2000:
		live.street.advance(1)
		if not live.s.street.supplier_deal.is_empty(): live.s.street.supplier_deal.seen = true
	test.check(away.street.claim_offline(now)==0,"AFK catch-up never adds the separate offline estimate")
	test.check(comparable(live)==comparable(away) and live.rng.state==away.rng.state,"AFK absence matches 2000 foreground seconds: midnight, party, rats, tips, renewals, service, stock and ledgers")
	test.check(away.s.day>6 and away.street.selected().team[0].contract_left>0 and away.s.street.afk_report.net==away.s.cash-start_cash,"AFK report records actual day and cash changes after contract renewal")
	var before := JSON.stringify(away.s)
	away.street.claim_offline(now)
	away.street.claim_offline(now-10)
	test.check(JSON.stringify(away.s)==before,"Repeated or backwards-clock AFK claims cannot replay progress")
	# Interrupt a pending batch, serialize it, and finish only the saved remainder.
	away = prepared()
	away.s.street.last_seen = now-2000
	away.street.claim_offline(now,true)
	for _batch in 5: away.street.catchup_step(60)
	test.check(away.s.street.afk_catchup.remaining==1700 and away.save_game()==OK,"Partial AFK catch-up checkpoints its exact remaining seconds")
	var loaded = Campaign.new(1)
	test.check(loaded.load_game() and loaded.street.catching_up(),"Pending AFK catch-up survives a restart")
	loaded.street.claim_offline(now)
	test.check(comparable(live)==comparable(loaded),"Restarted catch-up matches uninterrupted trading without duplicate tips, renewal or event rewards")
	loaded.save_game()
	test.check(loaded.load_game() and not loaded.street.catching_up(),"Completed catch-up round-trips without pending work")
	before = JSON.stringify(loaded.s)
	loaded.street.claim_offline(now)
	test.check(JSON.stringify(loaded.s)==before,"A completed saved claim cannot run a second time")
	# Nightly checkpoint signals must save after the entire fixed step,
	# including fractional action time and hosted-round work.
	away = prepared()
	away.street.checkpoint_requested.connect(away.save_checkpoint)
	away.s.street.last_seen = now-2000
	away.street.claim_offline(now,true)
	for _batch in 5: away.street.catchup_step(60)
	test.check(loaded.load_game() and loaded.street.catching_up(),"Nightly cleanup saves a pending AFK checkpoint")
	loaded.street.claim_offline(now)
	test.check(comparable(live)==comparable(loaded),"Automatic mid-catch-up checkpoint resumes at a complete simulation step")
	# The cap includes any unfinished work, even if the phone suspends again.
	away = prepared()
	away.s.street.last_seen = now-100000
	away.street.claim_offline(now,true)
	test.check(away.s.street.afk_catchup.remaining==7200,"AFK absence is capped at exactly two real hours")
	away.street.catchup_step(60)
	away.street.claim_offline(now+100000,true)
	test.check(away.s.street.afk_catchup.remaining==7140 and away.s.street.last_seen==now+100000,"An interrupted capped catch-up cannot replay the capped-away tail")
	for _batch in 119: away.street.catchup_step(60)
	test.check(not away.street.catching_up() and away.s.street.elapsed==7200 and away.s.street.afk_report.seconds==7200,"Two-hour AFK catch-up completes through ordinary nightly skips and renewals")
	away = prepared()
	away.s.street.last_seen = now-300
	away.s.street.afk_until = now-240
	away.street.claim_offline(now)
	test.check(away.s.street.elapsed==60 and away.s.street.afk_report.seconds==60,"Time already spent AFK in the foreground counts toward the same deadline")
	away.street.claim_offline(now+7200)
	test.check(away.s.street.elapsed==60,"An expired window cannot advance any more trading or grant an estimate")
	# No automatic play in explicit decisions or practice.
	for phase in ["guided_choice","godzilla","fight"]:
		away = prepared()
		away.s.phase = phase
		away.s.street.last_seen = now-2000
		away.street.claim_offline(now)
		test.check(away.s.day==6 and away.s.street.elapsed==0 and not away.street.catching_up(),"AFK catch-up respects the explicit %s pause" % phase)
	away = prepared()
	away.s.street.last_seen = now-2000
	away.street.claim_offline(now,true,false)
	test.check(away.s.street.elapsed==0 and not away.street.catching_up(),"UI minigames can veto background AFK without advancing the live calendar")
	away = prepared()
	away.s.practice = true
	away.s.street.last_seen = now-2000
	away.street.claim_offline(now)
	test.check(away.s.street.elapsed==0 and not away.street.catching_up(),"Practice never runs AFK catch-up")
	# Optional fields validate strictly; older saves need no migration rewards.
	away = prepared()
	away.s.street.last_seen = now-100
	away.street.claim_offline(now,true)
	for invalid in [{"seconds":"oops","remaining":1,"cash":100,"day":6},{"seconds":100,"remaining":101,"cash":100,"day":6},{"seconds":100,"remaining":1.5,"cash":100,"day":6},{"seconds":28801,"remaining":1,"cash":100,"day":6}]:
		var state: Dictionary = away.s.duplicate(true)
		state.street.afk_catchup = invalid
		write_save(state)
		test.check(away._read(Campaign.SAVE)==null,"Malformed pending AFK time is rejected")
	var old: Dictionary = away.s.duplicate(true)
	old.street.afk_catchup = {"seconds":28800,"remaining":10,"cash":100,"day":6}
	write_save(old)
	test.check(loaded.load_game() and loaded.street.catching_up(),"Previously checkpointed eight-hour claims are still readable")
	loaded.street.claim_offline(now)
	test.check(loaded.s.street.elapsed==0 and loaded.s.street.afk_report.seconds==28790,"An old catch-up preserves completed work without accruing more past the new cap")
	old.street.erase("afk_catchup")
	write_save(old)
	test.check(loaded.load_game() and not loaded.street.catching_up() and loaded.s.cash==old.cash,"Old AFK saves load with no retroactive catch-up or money gift")
	old.street.afk_until = 123.5
	write_save(old)
	test.check(away._read(Campaign.SAVE)==null,"Malformed AFK deadlines are rejected")
	DirAccess.remove_absolute(Campaign.SAVE)
	DirAccess.remove_absolute(Campaign.BACKUP)

func write_save(state: Dictionary) -> void:
	var file := FileAccess.open(Campaign.SAVE,FileAccess.WRITE)
	file.store_string(JSON.stringify(state))
	file.close()

func run_ui(test: SceneTree) -> void:
	var app = load("res://main.tscn").instantiate()
	test.root.add_child(app)
	app.set_process(false)
	var notices := AfkNotices.new()
	app.android_afk = notices
	app.model = prepared()
	var now := int(Time.get_unix_time_from_system())
	app.model.s.street.last_seen = now-300
	app.model.save_game()
	# save_game stamps real time; emulate the old saved timestamp explicitly.
	app.model.s.street.last_seen = now-300
	write_save(app.model.s)
	app.resume_available = true
	var before := JSON.stringify(app.model.s)
	app._process(1)
	test.check(JSON.stringify(app.model.s)==before,"Menu does not begin AFK catch-up before Resume")
	app.resume_game()
	test.check(app.model.street.catching_up() and is_instance_valid(app.catchup_meter),"Resume displays a responsive AFK catch-up screen")
	app.export_debug_report()
	test.check(not app.debug_exporter.active,"Export picker cannot interrupt a changing catch-up snapshot")
	while app.model.street.catching_up(): app._process(0.016)
	test.check(app.model.s.day>6 and app.message.begins_with("AFK caught up"),"Resume finishes catch-up and displays the new day")
	app._notification(Node.NOTIFICATION_APPLICATION_PAUSED)
	test.check(notices.scheduled.size()==1 and notices.scheduled[0] in range(7198,7201),"Android suspension schedules the remainder of the live AFK window")
	before = JSON.stringify(app.model.s)
	app._process(10)
	test.check(JSON.stringify(app.model.s)==before,"Paused Android frames cannot trade and then also catch up the same time")
	app.model.s.street.last_seen -= 60
	var saved_before := FileAccess.get_file_as_string(Campaign.SAVE)
	app._notification(Node.NOTIFICATION_APPLICATION_PAUSED)
	test.check(app.model.s.street.last_seen<int(Time.get_unix_time_from_system()) and FileAccess.get_file_as_string(Campaign.SAVE)==saved_before,"Duplicate pause notifications cannot erase the unclaimed absence")
	app._notification(Node.NOTIFICATION_APPLICATION_RESUMED)
	test.check(app.model.street.catching_up() and notices.scheduled.is_empty(),"Android resume cancels the reminder and queues the time since suspension")
	app._process(0.016)
	app._notification(Node.NOTIFICATION_APPLICATION_PAUSED)
	var remaining: int = app.model.s.street.afk_catchup.get("remaining",0)
	app._notification(Node.NOTIFICATION_APPLICATION_RESUMED)
	if remaining>0: test.check(app.model.s.street.afk_catchup.remaining==remaining,"A second suspension retains remaining catch-up without resetting it")
	while app.model.street.catching_up(): app._process(0.016)
	before = JSON.stringify(app.model.s)
	app._notification(Node.NOTIFICATION_APPLICATION_RESUMED)
	test.check(JSON.stringify(app.model.s)==before,"Duplicate Android resume notification cannot claim foreground time")
	app.model.s.street.afk_until = now-1
	var elapsed: int = app.model.s.street.elapsed
	app._process(10)
	app._process(10)
	test.check(app.afk_paused and app.model.s.street.elapsed==elapsed and notices.scheduled==[0],"Foreground expiry freezes trading and sends one reminder")
	app.resume_afk()
	app._process(1)
	test.check(not app.afk_paused and app.model.s.street.elapsed==elapsed+1 and notices.scheduled.is_empty(),"Resume trading clears the notice and starts a fresh AFK window")
	app.queue_free()
	await test.process_frame

class AfkNotices:
	var scheduled: Array[int] = []
	func schedule(seconds: int) -> void: scheduled.append(seconds)
	func cancel() -> void: scheduled.clear()
	func request_permission() -> void: pass
