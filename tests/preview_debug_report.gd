extends SceneTree

var output := OS.get_environment("PATTAYA_PREVIEW_DIR")
var app: Control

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
	app = load("res://main.tscn").instantiate()
	root.add_child(app)
	app.set_process(false)
	app.muted = true
	app.music.stop()
	app.skip_title_intro()
	app.debug_exporter.prefer_native = false # Deterministic in-engine picker previews.
	for mode in ["menu","game","upgrades","district","fight"]:
		app.boot_menu = mode=="menu"
		app.show_tutorial_hint = false
		if mode=="upgrades": app.open_upgrades()
		else: app.render()
		if mode=="district": app.walk_district()
		if mode=="fight":
			app.enter_fight(true)
			app.fight.set_process(false)
		app.debug_notice_timer.timeout.emit()
		await capture(mode)
		var state := JSON.stringify(app.model.s)
		# Exercise viewport hit testing, not just the signal connection.
		for pressed in [true,false]:
			var event := InputEventMouseButton.new()
			event.position = app.get_node("BuildVersion").get_global_rect().get_center()
			event.button_index = MOUSE_BUTTON_LEFT
			event.pressed = pressed
			root.push_input(event,true)
		await process_frame
		if not app.debug_exporter.active or not paused:
			push_error("Version click did not open a paused export in "+mode)
			quit(1)
			return
		var path := output.path_join(mode+"-report.json")
		app.debug_exporter.dialog.current_path = path
		await capture(mode+"-picker")
		# Use the actual Save button and FileDialog's path handling.
		app.debug_exporter.dialog.get_ok_button().pressed.emit()
		await process_frame
		var report: Variant = JSON.parse_string(FileAccess.get_file_as_string(path))
		if not report is Dictionary or report.get("context",{}).get("boot_menu")!=app.boot_menu or app.get_node("BuildVersion").text!="Report saved!" or JSON.stringify(app.model.s)!=state or paused:
			push_error("File export failed or mutated campaign in "+mode)
			quit(1)
			return
		await capture(mode+"-saved")
		if mode in ["district","fight"]:
			for pressed in [true,false]:
				var touch := InputEventScreenTouch.new()
				touch.position = app.get_node("BuildVersion").get_global_rect().get_center()
				touch.pressed = pressed
				root.push_input(touch,true)
			if not app.debug_exporter.active or JSON.stringify(app.model.s)!=state:
				push_error("Overlay touch failed or mutated campaign in "+mode)
				quit(1)
				return
			app.debug_exporter.dialog.get_cancel_button().pressed.emit()
		if mode=="district": app.close_district()
		if mode=="fight": app.leave_fight(false)
	app.queue_free()
	await process_frame
	print("PASS · version hit testing, saved JSON and read-only menu/game/upgrades/district/fight")
	quit()
