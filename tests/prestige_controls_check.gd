extends RefCounted

const Campaign = preload("res://scripts/campaign.gd")
const Fixture = preload("res://tests/prestige_check.gd")
const C = preload("res://scripts/street_content.gd")

func pointer(tree: SceneTree, point: Vector2, pressed: bool) -> void:
	var event := InputEventMouseButton.new()
	event.position = point
	event.global_position = point
	event.button_index = MOUSE_BUTTON_LEFT
	event.pressed = pressed
	tree.root.push_input(event,true)

func show_action(tree: SceneTree, app: Control) -> void:
	await tree.process_frame
	await tree.process_frame
	app.scroll.ensure_control_visible(app.prestige_controls.action)
	await tree.process_frame
	await tree.process_frame

func run_ui(test: SceneTree) -> void:
	var app = load("res://main.tscn").instantiate()
	test.root.add_child(app)
	app.set_process(false)
	app.start_new_game()
	app.model = Fixture.new().prepared()
	# Six developed venues, two bare ones: no equipment completion requirement.
	app.model.s.street.bars[5].stage = 1
	app.model.s.street.bars[6].stage = 1
	app.model.street.announce(4) # Songkran, matching the reported warning.
	app.model.s.street.event.prepared = true
	app.model.s.street.event.remaining = 14
	app.show_tutorial_hint = false
	var before := JSON.stringify(app.model.s)
	var seed_before: int = app.model.rng.state
	app.open_prestige()
	app.update_prestige_controls()
	test.check(JSON.stringify(app.model.s)==before and app.model.rng.state==seed_before,"Prestige status reads preserve state and RNG")
	await show_action(test,app)
	var action: Button = app.prestige_controls.action
	var status: Label = app.prestige_controls.status
	test.check(action.disabled and status.text.contains("Songkran starts in 14s") and status.text.contains("after the event finishes"),"Prepared warnings name the event and distinguish the warning from the unlock")
	test.check(app.scroll.get_global_rect().encloses(status.get_global_rect()) and app.scroll.get_global_rect().encloses(action.get_global_rect()),"Prestige action and its reason are visible together after scrolling to Review")
	for i in 13: app._process(1.0)
	test.check(action.disabled and status.text.contains("starts in 1s"),"Warning countdown updates without rebuilding the prestige action")
	app._process(1.0)
	test.check(action.disabled and status.text.contains("active") and status.text.contains("90s"),"Warning expiry does not prematurely unlock prestige")
	for i in 89: app._process(1.0)
	test.check(action.disabled and status.text.contains("1s of trading"),"Active event remains a gate through its last second")
	app._process(1.0)
	test.check(app.prestige_controls.action==action and not action.disabled and status.text.contains("1 Legacy Star"),"Event completion automatically unlocks a one-star reset without replacing its control")
	await show_action(test,app)
	action.grab_focus()
	var scroll_before: int = app.scroll.scroll_vertical
	var point := action.get_global_rect().get_center()
	pointer(test,point,true)
	# Exercise the actual automatic HUD refresh path while the pointer is down.
	app.refresh_street = true
	app._process(1.0)
	await test.process_frame
	test.check(app.prestige_controls.action==action and action.has_focus() and app.scroll.scroll_vertical==scroll_before,"Automatic street refresh retains the pressed prestige button, focus and scroll")
	pointer(test,point,false)
	await test.process_frame
	test.check(app.prestige_confirm==1 and app.prestige_controls.action.text.begins_with("Archive street"),"A real mouse release across a live refresh opens confirmation")
	await show_action(test,app)
	var confirm: Button = app.prestige_controls.action
	point = confirm.get_global_rect().get_center()
	pointer(test,point,true)
	app.model.street.announce(3)
	app.refresh_street = true
	app._process(1.0)
	await test.process_frame
	pointer(test,point,false)
	test.check(confirm.disabled and app.model.s.career.season==1 and app.model.s.career.stars==0,"A new event disables final confirmation even during a pending click")
	before = JSON.stringify(app.model.s)
	app.confirm_new_season(1)
	test.check(JSON.stringify(app.model.s)==before,"Final confirmation revalidates the model when a stale callback bypasses disabled UI")
	app.review_new_season()
	test.check(app.prestige_confirm==-1,"Stale Review input cannot open confirmation during a new event")
	app.model.street.announce(C.RAT_PLAGUE)
	app.model.street.start_event()
	before = JSON.stringify(app.model.s)
	app.update_prestige_controls()
	test.check(app.prestige_controls.status.text.contains("rats left") and not app.prestige_controls.status.text.contains("0s") and JSON.stringify(app.model.s)==before,"An untimed rat event shows real remaining work without a fabricated countdown")
	app.model.s.street.event = {}
	app.model.s.street.festival = false
	app.update_prestige_controls()
	test.check(app.prestige_controls.action.disabled and app.prestige_controls.status.text.contains("Festival first"),"Festival eligibility still blocks an unfinished street")
	app.model.s.street.festival = true
	app.model.s.street.afk_catchup = {"seconds":10,"remaining":10,"cash":app.model.s.cash,"day":app.model.s.day}
	app.update_prestige_controls()
	test.check(app.prestige_controls.action.disabled and app.prestige_controls.status.text.contains("catching up"),"Catch-up remains a separate prestige blocker")
	app.model.s.street.afk_catchup = {}
	app.model.s.career.theme = "locals"
	app.open_prestige()
	app.model.s.career.stats.locals = 800
	app.model.s.career.stats.pool = 50
	app.update_prestige_controls()
	test.check(app.prestige_controls.reward.text.contains("2 Legacy Stars") and app.prestige_controls.objectives.text.contains("Objective complete"),"Live objective progress refreshes the reward without a panel rebuild")
	app.queue_free()
	await test.process_frame
