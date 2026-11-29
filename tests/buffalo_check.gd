extends SceneTree

const Campaign = preload("res://scripts/campaign.gd")
const Session = preload("res://scripts/buffalo/session.gd")
const Model = preload("res://scripts/buffalo/race_model.gd")
const History = preload("res://scripts/buffalo/history_simulation.gd")

var failures := 0

func _initialize() -> void:
	call_deferred("run")

func check(passed: bool, caption: String) -> void:
	if passed: return
	failures += 1
	push_error(caption)

func run() -> void:
	check_model()
	await check_ui()
	print("BUFFALO DERBY · %d failures" % failures)
	quit(1 if failures else 0)

func check_model() -> void:
	var campaign := Campaign.new(452)
	var session := Session.new(campaign)
	var race := session.race
	var cash := int(campaign.s.cash)
	var sample: Array = [campaign.s.street.earnings_net, campaign.s.street.net_per_second]
	var street_rng := campaign.rng.state
	check(not campaign.s.has("buffalo_derby"), "Old and fresh campaigns have no racing balance or gifts")
	race.new_game(["Anong", "Bo", "Mali", "Nida", "Gabby", "Daisy"], 291, Model.FORM)
	check(race.field.size() == 6 and race.players.size() == 6, "Six separate buffaloes and named local ticket holders")
	check(not race.ticket_runners(race.players[0]).is_empty() and race.players[1].stake == 0, "Extra ticket holders begin sitting out")
	check(not race.set_bet(0, 0, Model.EXACTA, 100, [0, 0]), "Exotics reject duplicate picks")
	check(race.set_bet(0, 0, 0, cash) and race.set_bet(1, 1, 2, 2), "Accept ticket drafts within individual limits")
	check(not session.start() and campaign.s.cash == cash and race.phase == "BETTING", "Combined stake must fit shared bank")
	race.set_bet(1, 1, 2, 0)
	var path := Campaign.SAVE + ".tmp"
	DirAccess.remove_absolute(path)
	DirAccess.make_dir_absolute(path)
	check(not session.start() and campaign.s.cash == cash and race.phase == "BETTING" and not campaign.s.has("buffalo_derby"), "A failed stake save rolls back cash, ledger and running ticket")
	DirAccess.remove_absolute(path)
	check(session.start() and campaign.s.cash == 0, "A ticket can spend the entire shared bank")
	check(campaign.s.street.cashbook[0].reason == "Buffalo stakes" and campaign.s.street.cashbook[0].amount == -cash, "Stakes appear in shared finance history")
	race.advance(2.371)
	check(session.checkpoint(), "Save in progress")
	var restored := Campaign.new(82)
	check(restored.load_game(), "Campaign and paid tickets reload together")
	var continuation := Session.new(restored)
	check(continuation.race.rng.state == race.rng.state and is_equal_approx(continuation.race.elapsed, race.elapsed), "Race position and PRNG survive save/resume")
	while race.phase == "RACING":
		race.advance(0.125)
		continuation.race.advance(0.125)
	check(continuation.race.finish_order == race.finish_order and continuation.race.results == race.results, "Reloaded race produces identical result")
	var paid := continuation.race.total_return()
	DirAccess.make_dir_absolute(path)
	check(not continuation.settle() and restored.s.cash == 0 and restored.s.buffalo_derby.visit.phase == "RACING", "A failed payout remains pending")
	DirAccess.remove_absolute(path)
	check(continuation.settle() and continuation.settle() and restored.s.cash == paid, "Settlement retry and repeat pay only once")
	check([restored.s.street.earnings_net, restored.s.street.net_per_second] == sample and restored.rng.state == street_rng, "Racing avoids trade sample and campaign RNG")
	var settled := Campaign.new(27)
	check(settled.load_game() and Session.new(settled).settle() and settled.s.cash == paid, "Reloading results cannot pay again")
	var broken: Dictionary = settled.s.buffalo_derby.duplicate(true)
	broken.visit.sprinkler_target = 6
	check(not Session.valid(broken), "Invalid saved runner reference is rejected")

	var void_session := Session.new(Campaign.new(450))
	var void_race := void_session.race
	void_race.new_game(["Mali"], 717, Model.ORIGINAL)
	void_race.played_races = 3
	var starting_money := void_session.bank()
	check(void_session.start(), "Book a Classic race")
	for i in 3: void_race.field[i].fallen = true
	check(void_race.fire_sprinkler() >= 3 and void_race.fire_sprinkler() < 0 and void_race.void_race, "One trackside sprinkler shot and fourth withdrawal void the race")
	check(void_session.settle() and void_session.bank() == starting_money and void_session.campaign.s.street.cashbook[0].reason == "Buffalo refunds", "Voided ticket returns the exact paid stake")

	var winning := Session.new(Campaign.new(12))
	var winning_race := winning.race
	winning_race.new_game(["Bo"], 551, Model.ORIGINAL)
	winning_race.set_bet(0, 0, 0, 40)
	var expected := 40 * int(winning_race.field[0].odds)
	var balance := winning.bank()
	check(winning.start(), "Book a Classic win ticket")
	for i in 3:
		winning_race.field[i].finished = true
		winning_race.finish_order.append(i)
	winning_race.settle_race()
	check(winning.settle() and winning.bank() == balance - 40 + expected and winning.campaign.s.street.cashbook[0].reason == "Buffalo payouts", "A winning ticket increases shared cash by the quoted return")
	check(not winning.scores.is_empty() and winning.scores[0].net == expected - 40, "Hall of Fame records actual ticket profit")

	var model := Model.new()
	model.new_game(["A", "B", "C", "D", "E", "F"], 27, Model.FORM)
	model.auto_stake = 0
	model.auto_kind = Model.BOX_TRIFECTA
	model.auto_strategy = Model.AUTO_STAMINA
	model.automatic_bets(11)
	check(model.total_stake() <= 11 and model.total_stake() >= 2 and model.start_race(11), "Auto stakes share the bank and choose valid combinations")
	var podium := model.field.map(func(runner): return int(runner.odds))
	model.finish_order = [0, 1, 2]
	for kind in [Model.QUINELLA, Model.EXACTA, Model.TRIFECTA, Model.BOX_TRIFECTA]:
		var picks := [0, 1] if Model.runner_count(kind) == 2 else [0, 1, 2]
		var product := 60
		for i in picks: product *= int(podium[i])
		var divisor := 2 if kind == Model.QUINELLA else (6 if kind == Model.BOX_TRIFECTA else 1)
		check(model.exotic_wins(kind, picks) and model.exotic_quote(60, kind, picks) == int(product / float(divisor)), "Correct Form quote and settlement for " + Model.BET_LABELS[kind])
	check(Model.return_amount(100, 5, 0, 1) == 500 and Model.return_amount(100, 5, 1, 2, 22) == 188 and Model.return_amount(100, 5, 2, 3, 12) == 148 and Model.return_amount(100, 5, 0, 2) == 0, "Win, Place and Show use their respective finish thresholds and returns")
	var history := History.new(model.persistent_data(), 42)
	var untouched := model.rng.state
	for i in 3: history.run_next()
	check(history.completed == 3 and history.model.played_races == model.played_races and history.model.players.is_empty() and model.rng.state == untouched, "Background form generation is isolated from tickets and live race RNG")

func check_ui() -> void:
	var app: Control = load("res://main.tscn").instantiate()
	root.add_child(app)
	app.set_process(false)
	app.model = Campaign.new(291)
	app.boot_menu = false
	app.muted = true
	app.music.stop()
	var arcade_tab: int = app.TAB_NAMES.find("Betting")
	app.change_tab(arcade_tab if arcade_tab >= 0 else 1)
	await process_frame
	var entry: Button = app.root_ui.find_child("BuffaloDerbyEntry", true, false)
	check(is_instance_valid(entry), "Buffalo Derby is available alongside the Toybox fights")
	if not is_instance_valid(entry):
		app.queue_free()
		return
	entry.pressed.emit()
	var derby: Control = app.buffalo_derby
	check(is_instance_valid(derby) and not app.root_ui.visible, "Real Betting entry opens the racing screen")
	if not is_instance_valid(derby):
		app.queue_free()
		return
	derby.set_process(false)
	var prior: Dictionary = app.model.s.street.duplicate(true)
	app._process(30.0)
	check(app.model.s.street == prior, "Street time and AFK pause under the track")
	derby.new_visit()
	var rng_value: int = derby.race.rng.state
	derby.change_look(2)
	check(derby.race.rng.state == rng_value and derby.track.graphics == 2, "Presentation changes leave the quoted race alone")
	derby.stake_control.value = 12
	check(derby.race.total_stake() == 12 and not derby.primary.disabled, "The live stake control updates the ticket and start quote")
	derby.stake_control.value = 2
	derby.start_race()
	check(derby.race.phase == "RACING" and app.model.s.cash == 226, "The normal UI charges the shared bank")
	derby.leave()
	check(not is_instance_valid(app.buffalo_derby) and app.root_ui.visible, "Save & exit returns to the street while preserving the running race")
	app.enter_buffalo_derby()
	check(app.buffalo_derby.race.phase == "RACING" and app.model.s.cash == 226, "Re-entering the track preserves the paid ticket")
	app.queue_free()
	await process_frame
