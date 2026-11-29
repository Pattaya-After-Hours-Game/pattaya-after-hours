extends RefCounted

const Campaign = preload("res://scripts/campaign.gd")

func run(test: SceneTree) -> void:
	var app = load("res://main.tscn").instantiate()
	test.root.add_child(app)
	app.set_process(false)
	app.skip_title_intro()
	app.debug_exporter.prefer_native = false
	app.model = Campaign.new(72)
	app.model.s.cash = 12345
	app.model.s.day = 27
	app.model.street.selected().equipment.music = 2
	var second: Dictionary = app.model.street.make_bar(1,1)
	second.merge(app.model.street.economy.new_fields(),true)
	app.model.street.economy.ensure_stock_lots(second)
	app.model.s.street.bars.append(second)
	app.model.s.street.selected = 1
	app.model.s.street.tick_fraction = .375
	app.model.rng.randi() # Export current RNG, not the stale save field.
	var before := JSON.stringify(app.model.s)
	var rng: int = app.model.rng.state
	var files := {}
	for path in [Campaign.SAVE,Campaign.BACKUP,"user://settings.cfg"]:
		files[path] = FileAccess.get_file_as_string(path) if FileAccess.file_exists(path) else null
	for menu in [true,false]:
		app.boot_menu = menu
		app.render()
		var report: Variant = JSON.parse_string(app.debug_report())
		test.check(report is Dictionary and report.report_format==1 and report.game_version==ProjectSettings.get_setting("application/config/version"),"Debug JSON identifies its format and game build")
		test.check(report.context.boot_menu==menu and report.campaign.street.selected==1 and report.campaign.day==27 and report.campaign.cash==12345,"Debug JSON captures menu context, selected venue, day and shared money")
		test.check(report.campaign.street.bars.size()==2 and report.campaign.street.bars[0].equipment.music==2 and report.campaign.street.tick_fraction==.375,"Debug JSON includes all venues, upgrades and fractional timers")
		var expected: Dictionary = app.model.s.duplicate(true)
		expected.rng = str(rng)
		test.check(JSON.stringify(report.campaign)==JSON.stringify(JSON.parse_string(JSON.stringify(expected))),"Debug JSON preserves complete campaign details and exact live RNG as a string")
		var button: Button = app.get_node("BuildVersion")
		test.check(button.pressed.is_connected(app.export_debug_report) and button.get_index()==app.get_child_count()-1,"Version remains clickable above rebuilt menus")
		button.pressed.emit()
		var exporter = app.debug_exporter
		var captured: String = exporter.payload
		var picker: FileDialog = exporter.dialog
		button.pressed.emit()
		test.check(exporter.active and test.paused and exporter.dialog==picker and exporter.payload==captured,"Export opens one save picker with a fixed snapshot and pauses gameplay")
		test.check(picker.current_file.begins_with("pattaya-debug-day-27-") and picker.current_file.ends_with(".json") and picker.access==FileDialog.ACCESS_FILESYSTEM,"Report gets a dated JSON filename in an accessible save picker")
		app._process(20.0)
		app.save_state()
		app._notification(MainLoop.NOTIFICATION_APPLICATION_PAUSED)
		var destination := "user://debug-report-%s.json" % str(menu)
		exporter.native_selected(true,PackedStringArray([destination]),0)
		app._notification(MainLoop.NOTIFICATION_APPLICATION_RESUMED)
		var written := FileAccess.get_file_as_string(destination)
		test.check(written==captured+"\n" and JSON.parse_string(written) is Dictionary,"Saved report is complete, readable JSON matching the captured snapshot")
		test.check(not exporter.active and not test.paused and button.text=="Report saved!","Saving confirms success and restores gameplay")
		exporter.native_selected(true,PackedStringArray(["user://stale-report.json"]),0)
		test.check(not FileAccess.file_exists("user://stale-report.json"),"Repeated picker callbacks cannot write another report")
		button.pressed.emit()
		app._notification(MainLoop.NOTIFICATION_APPLICATION_PAUSED)
		app._notification(MainLoop.NOTIFICATION_APPLICATION_RESUMED)
		exporter.cancel()
		test.check(not test.paused and button.text=="Save cancelled" and exporter.payload.is_empty(),"Cancel discards the pending report and restores gameplay")
		button.pressed.emit()
		exporter.save_report("user://missing-report-folder/report.json")
		test.check(button.text=="Save failed" and not test.paused,"Write failure is visible and cannot leave gameplay paused")
		for protected in [Campaign.SAVE,Campaign.BACKUP,"user://settings.cfg"]:
			button.pressed.emit()
			exporter.save_report(ProjectSettings.globalize_path(protected))
			test.check(button.text=="Save failed","Export refuses to overwrite campaign or settings files")
		app.debug_notice_timer.timeout.emit()
		test.check(button.text==str(ProjectSettings.get_setting("application/config/version")),"Version returns after export feedback")
		test.check(JSON.stringify(app.model.s)==before and app.model.rng.state==rng,"Export, cancellation, lifecycle notifications and failure never change progress, paid inventory, ledgers or RNG")
	app.model.s.practice = true
	test.check(JSON.parse_string(app.debug_report()).context.practice,"Practice snapshots identify their isolated context")
	for path in files:
		var after: Variant = FileAccess.get_file_as_string(path) if FileAccess.file_exists(path) else null
		test.check(after==files[path],"Debug export never creates or rewrites campaign, backup or settings files")
	app.queue_free()
	await test.process_frame
