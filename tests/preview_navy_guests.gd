extends "res://tests/preview_economy.gd"

func move_people(app: Control, seconds: float) -> void:
	for i in int(seconds/.05):
		app.city.clock += .05
		app.city.update_customer_motion(.05)
	app.city.queue_redraw()

func run() -> void:
	if output.is_empty() or DisplayServer.get_name()=="headless":
		push_error("Use tools/preview-art.sh with a graphical display")
		quit(1)
		return
	DirAccess.make_dir_recursive_absolute(output)
	var app = load("res://main.tscn").instantiate()
	root.add_child(app)
	await process_frame
	app.start_new_game()
	app.set_process(false)
	app.muted = true
	app.music.stop()
	app.model = Campaign.new(72)
	app.model.s.cash = 50000
	app.model.s.street.minute = 1140
	app.show_tutorial_hint = false
	var b: Dictionary = app.model.street.selected()
	var e = app.model.street.economy
	b.stage = 2
	b.equipment.seating = 3
	b.equipment.pool = 1
	app.model.street.announce(1)
	app.message = "US Navy Carrier Visit · arriving soon"
	await capture(app,"navy-01-warning")
	app.city.set_process(false)
	app.model.street.start_event()
	app.message = "US Navy Carrier Visit · shore leave is on"
	app.model.s.street.next_customer = 40
	for i in 6: assert(e.admit(b,false,false,1))
	app.render()
	app.city.set_process(false)
	move_people(app,1.2)
	await capture(app,"navy-02-arriving","",false)
	move_people(app,7)
	await capture(app,"navy-03-ordering","",false)
	e.serve(b,20)
	app.render()
	app.city.set_process(false)
	move_people(app,1)
	await capture(app,"navy-04-beer-walk","",false)
	move_people(app,12)
	await capture(app,"navy-05-seated","",false)
	# Use the actual pool start/payment routine with two interested sailors.
	for guest in b.customers: guest.pool = guest.get("appearance","") in ["usn-avery","usn-brooks"]
	e.pool_tick(b)
	app.render()
	app.city.set_process(false)
	move_people(app,12)
	await capture(app,"navy-06-pool","",false)
	app.model.save_game()
	app.model = Campaign.new(1)
	assert(app.model.load_game())
	b = app.model.street.selected()
	await capture(app,"navy-07-reloaded")
	app.city.set_process(false)
	for kind in [1,2]:
		b.type = kind
		b.equipment.pool = 0
		b.games.clear()
		for guest in b.customers: guest.playing = false
		app.render()
		app.city.set_process(false)
		move_people(app,12)
		await capture(app,"navy-08-venue-%d" % kind,"",false)
	app.model.street.finish_event()
	app.message = "Shore leave ends · current guests finish their visits"
	await capture(app,"navy-09-event-ended")
	app.model.street.action("close_and_count")
	await capture(app,"navy-10-closed")
	app.queue_free()
	await process_frame
	quit()
