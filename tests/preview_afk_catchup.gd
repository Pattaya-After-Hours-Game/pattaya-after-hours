extends SceneTree

var output := OS.get_environment("PATTAYA_PREVIEW_DIR")

func _initialize() -> void:
	call_deferred("run")

func capture(id: String) -> void:
	await process_frame
	await RenderingServer.frame_post_draw
	root.get_texture().get_image().save_png(output.path_join(id+".png"))

func run() -> void:
	if output.is_empty() or DisplayServer.get_name()=="headless":
		push_error("Use tools/preview-art.sh with a graphical display.")
		quit(1)
		return
	DirAccess.make_dir_recursive_absolute(output)
	var app = load("res://main.tscn").instantiate()
	root.add_child(app)
	app.set_process(false)
	app.muted = true
	app.music.stop()
	app.model = load("res://tests/afk_offline_check.gd").new().prepared()
	app.boot_menu = false
	var now := int(Time.get_unix_time_from_system())
	app.model.s.street.last_seen = now-3600
	app.claim_away_time(now)
	await capture("catchup-start")
	for _batch in 30: app.model.street.catchup_step(60)
	app.update_catchup_progress()
	await capture("catchup-halfway")
	while app.model.street.catching_up(): app._process(0.016)
	await capture("catchup-finished")
	if app.model.s.day<=6 or not app.message.begins_with("AFK caught up"):
		push_error("AFK preview did not finish with calendar progress")
		quit(1)
		return
	app.model.s.street.afk_until = now-1
	app._process(0.016)
	await capture("afk-paused")
	app.resume_afk()
	await capture("afk-resumed")
	print("PASS · AFK catch-up, timeout overlay and resumed street, day ",app.model.s.day)
	app.queue_free()
	await process_frame
	quit()
