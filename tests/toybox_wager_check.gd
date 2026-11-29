extends RefCounted

const Campaign = preload("res://scripts/campaign.gd")

func run(test: SceneTree) -> void:
	var app: Control = load("res://main.tscn").instantiate()
	test.root.add_child(app)
	app.set_process(false)
	app.model = Campaign.new(643)
	app.boot_menu = false
	app.muted = true
	var opening_cash: int = app.model.s.cash
	app.change_tab(1)
	test.check(app.root_ui.find_child("ToyboxStake25",true,false) == null and app.root_ui.find_child("BuffaloDerbyEntry",true,false) == null,"Events leaves both games in Betting")
	app.change_tab(5)
	var stake: Button = app.root_ui.find_child("ToyboxStake25",true,false)
	var derby: Button = app.root_ui.find_child("BuffaloDerbyEntry",true,false)
	test.check(is_instance_valid(stake) and is_instance_valid(derby) and app.model.s.cash == opening_cash,"Betting opens with both entries and creates no money movement")
	if not is_instance_valid(stake):
		app.queue_free()
		return
	stake.pressed.emit()
	var fight: Control = app.fight
	test.check(is_instance_valid(fight) and not app.root_ui.visible,"The wager starts a real bout from the Betting drawer")
	if not is_instance_valid(fight):
		app.queue_free()
		return
	fight.set_physics_process(false)
	test.check(app.model.s.cash == opening_cash-25 and app.model.s.street.cashbook[0].reason == "Muay Thai stake","The stake is paid once before the countdown")
	test.check(app.music.stream == app.RINGSIDE_MUSIC,"A bout selects the ringside recording even when muted")
	var prior: Dictionary = app.model.s.street.duplicate(true)
	app._process(30.0)
	test.check(app.model.s.street == prior,"Street trading and AFK pause while the bout is open")
	var reloaded := Campaign.new(643)
	test.check(reloaded.load_game() and reloaded.s.cash == opening_cash-25 and not reloaded.toybox_offer(25).is_empty(),"Reload retains the paid stake and the daily limit")
	reloaded.settle_toybox_wager(true)
	test.check(reloaded.s.cash == opening_cash-25,"A fresh load cannot replay an interrupted wager")
	fight.wins[0] = 1
	fight.countdown = 0
	fight.fighters[1].hp = 0
	fight._physics_process(.016)
	test.check(fight.result and app.model.s.cash == opening_cash+25 and app.model.s.street.cashbook[0].reason == "Muay Thai payout","The decisive round pays double the stake promptly")
	app.leave_fight(true)
	test.check(app.model.s.cash == opening_cash+25 and app.tab == 5 and app.music.stream == app.STREET_MUSIC,"Leaving keeps the payout, restores the street music and returns to Betting")
	test.check(not app.model.toybox_offer(25).is_empty(),"A settled wager still uses the day’s allowance")
	app.model.s.day += 1
	app.enter_fight(true,false,50)
	app.leave_fight(false)
	test.check(app.model.s.cash == opening_cash-25,"An early exit forfeits exactly the new stake")
	app.enter_fight(true)
	app.leave_fight(false)
	test.check(app.model.s.cash == opening_cash-25,"Free sparring does not move money")
	app.model.s.day += 1
	app.model.s.cash = 24
	test.check(not app.model.start_toybox_wager(25).is_empty() and app.model.s.cash == 24,"An unaffordable wager leaves shared funds alone")
	app.queue_free()
	await test.process_frame
