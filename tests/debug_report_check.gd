extends RefCounted

const Campaign = preload("res://scripts/campaign.gd")

func run(test: SceneTree) -> void:
	var app = load("res://main.tscn").instantiate()
	test.root.add_child(app)
	app.set_process(false)
	app.skip_title_intro()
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
	for path in [Campaign.SAVE,Campaign.BACKUP]:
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
		test.check(button.pressed.is_connected(app.copy_debug_report) and button.get_index()==app.get_child_count()-1,"Version remains clickable above rebuilt menus")
		button.pressed.emit()
		button.pressed.emit()
		test.check(button.text==("Copied debug JSON!" if DisplayServer.has_feature(DisplayServer.FEATURE_CLIPBOARD) else "Clipboard unavailable"),"Copy gives honest clipboard feedback")
		app.debug_copy_timer.timeout.emit()
		test.check(button.text==str(ProjectSettings.get_setting("application/config/version")),"Version returns after copy feedback")
		test.check(JSON.stringify(app.model.s)==before and app.model.rng.state==rng,"Repeated debug copies never change progress, clocks, paid inventory, ledgers or RNG")
	app.model.s.practice = true
	test.check(JSON.parse_string(app.debug_report()).context.practice,"Practice snapshots identify their isolated context")
	for path in files:
		var after: Variant = FileAccess.get_file_as_string(path) if FileAccess.file_exists(path) else null
		test.check(after==files[path],"Debug copy never creates or rewrites campaign or backup files")
	app.queue_free()
	await test.process_frame
