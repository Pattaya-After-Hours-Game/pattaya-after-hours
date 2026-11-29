extends SceneTree

const Campaign = preload("res://scripts/campaign.gd")
var app: Control
var captured := 0
var output := OS.get_environment("PATTAYA_PREVIEW_DIR")

func _initialize() -> void:
	call_deferred("run")

func capture(file: String) -> void:
	await process_frame
	await process_frame
	await RenderingServer.frame_post_draw
	root.get_texture().get_image().save_png(output.path_join(file + ".png"))
	captured += 1

func run() -> void:
	DirAccess.make_dir_recursive_absolute(output)
	app = load("res://main.tscn").instantiate()
	root.add_child(app)
	app.set_process(false)
	app.model = Campaign.new(291)
	app.boot_menu = false
	app.muted = true
	app.music.stop()
	var arcade_tab: int = app.TAB_NAMES.find("Betting")
	app.change_tab(arcade_tab if arcade_tab >= 0 else 1)
	await process_frame
	app.scroll.scroll_vertical = 10000
	await capture("01-events")
	app.enter_buffalo_derby()
	var derby: Control = app.buffalo_derby
	derby.set_process(false)
	await capture("02-lobby")
	derby.change_look(2)
	await capture("02b-amber")
	derby.change_look(0)
	derby.race.new_game(["Anong", "Bo", "Mali", "Nida", "Gabby", "Daisy"], 291, derby.Model.FORM)
	derby.resume_visit()
	derby.select_kind(5)
	derby.race.set_bet(1, 5, 0, 25)
	derby.update_tickets()
	await capture("03-betting")
	derby.show_form()
	await capture("04-form")
	derby.close_modal()
	derby.show_auto()
	await capture("05-auto")
	derby.close_modal()
	derby.start_race()
	derby._process(0.125)
	for i in 31: derby._process(0.125)
	await capture("06-racing")
	derby.toggle_pause()
	await capture("07-paused")
	derby.toggle_pause()
	while derby.race.phase == "RACING": derby._process(0.125)
	await capture("08-results")
	derby.show_records()
	await capture("09-records")
	derby.close_modal()
	derby.leave()
	app.open_service_section("finance")
	await capture("10-shared-finance")
	app.queue_free()
	await process_frame
	print("Captured %d Buffalo Derby states in %s" % [captured, output])
	quit()
