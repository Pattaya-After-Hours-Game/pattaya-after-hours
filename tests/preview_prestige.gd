extends SceneTree

const Campaign = preload("res://scripts/campaign.gd")
const Fixture = preload("res://tests/prestige_check.gd")
var output := OS.get_environment("PATTAYA_PREVIEW_DIR")

func _initialize() -> void:
	call_deferred("run")

func capture(app: Control, label: String, target: String = "") -> void:
	app.render()
	for i in 200: app.city.update_customer_motion(.05)
	await process_frame
	await process_frame
	if not target.is_empty():
		var control := Fixture.new().find_button(app.column,target)
		if control: app.scroll.ensure_control_visible(control)
		await process_frame
	await RenderingServer.frame_post_draw
	root.get_texture().get_image().save_png(output.path_join(label+".png"))

func run() -> void:
	if output.is_empty() or DisplayServer.get_name()=="headless":
		quit(1)
		return
	DirAccess.make_dir_recursive_absolute(output)
	var app = load("res://main.tscn").instantiate()
	root.add_child(app)
	await process_frame
	app.set_process(false)
	app.muted = true
	app.music.stop()
	app.start_new_game()
	app.model = Fixture.new().prepared()
	app.show_tutorial_hint = false
	app.open_prestige()
	await capture(app,"prestige-preview")
	app.model.s.street.bars[5].stage = 1
	app.model.s.street.bars[6].stage = 1
	app.model.street.announce(4)
	app.model.s.street.event.prepared = true
	app.model.s.street.event.remaining = 14
	await capture(app,"prestige-warning","Review & start")
	app.model.street.start_event()
	await capture(app,"prestige-active","Review & start")
	app.model.street.finish_event()
	await capture(app,"prestige-ready","Review & start")
	app.prestige_confirm = 1
	app.model.street.announce(4)
	await capture(app,"prestige-confirm-blocked","Archive street")
	app.model.s.street.event = {}
	app.model.s.street.bars[5].stage = 3
	app.model.s.street.bars[6].stage = 3
	app.prestige_confirm = 1
	await capture(app,"prestige-confirm","Archive street")
	app.confirm_new_season(1)
	await capture(app,"prestige-roster")
	app.model.street.action("hire_career",1)
	app.model.s.cash = 100000
	app.open_prestige()
	await capture(app,"prestige-benefits","Cellar planning")
	app.change_tab(0)
	app.drawer_open = false
	for level in [1,2,3,6]:
		app.model.s.career.season = level+1
		var b: Dictionary = app.model.street.selected()
		b.prestige_level = level
		b.stage = 1
		for key in b.equipment: b.equipment[key] = 0
		await capture(app,"prestige-room-%d-starter" % level)
		b.stage = 3
		b.equipment.pool = 1
		b.equipment.fridge = 4
		b.equipment.comfort = 1
		b.equipment.screen = 1
		b.equipment.seating = 7
		b.equipment.music = 4
		for i in 4: app.model.street.economy.hire_staff(b,0)
		for i in 12: app.model.street.economy.admit(b,false,false)
		await capture(app,"prestige-room-%d-developed" % level)
		b.customers.clear()
		b.team.resize(1)
		b.crew = 1
	app.queue_free()
	await process_frame
	quit()
