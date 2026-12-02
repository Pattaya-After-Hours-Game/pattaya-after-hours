extends SceneTree

# Deterministic UI audit; tools/preview-art.sh isolates all saves and settings.
const Campaign = preload("res://scripts/campaign.gd")
var output := OS.get_environment("PATTAYA_PREVIEW_DIR")
var app: Control
var captures: Array[String] = []
var issues: Array[String] = []

func _initialize() -> void:
	call_deferred("run")

func capture(id: String, bottom: bool = false) -> void:
	await process_frame
	await process_frame
	if is_instance_valid(app.scroll) and app.drawer.visible:
		app.scroll.scroll_vertical = 100000 if bottom else 0
	await process_frame
	await RenderingServer.frame_post_draw
	if is_instance_valid(app.column) and app.drawer.visible:
		inspect_column(app.column,id)
	root.get_texture().get_image().save_png(output.path_join(id+".png"))
	captures.append(id)

func inspect_column(node: Node, id: String) -> void:
	for child in node.get_children():
		if child is Control and child.is_visible_in_tree():
			var rect: Rect2 = child.get_global_rect()
			var viewport: Rect2 = app.scroll.get_global_rect()
			if rect.size.x>0 and (rect.position.x<viewport.position.x-1 or rect.end.x>viewport.end.x+1):
				issues.append("%s: %s overflows drawer horizontally (%s)" % [id,child.get_path(),rect])
			if child is Button and child.size.y+1<child.get_minimum_size().y:
				issues.append("%s: button is shorter than its text: %s" % [id,child.text])
		inspect_column(child,id)

func fresh() -> void:
	app.character_mode = ""
	app.new_game_confirmation = false
	app.model = Campaign.new(72)
	app.boot_menu = false
	app.drawer_open = false
	app.fridge_open = false
	app.upgrades_open = false
	app.service_section = ""
	app.team_page = ""
	app.guide = -1
	app.tab = 0
	app.message = ""
	app.show_tutorial_hint = false
	app.offline_notice = 0
	app.news_issue.clear()
	app.supplier_special_open = false
	app.event_game = -1
	app.render()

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
	if OS.get_environment("PATTAYA_PREVIEW_FILTER")=="newspaper-*":
		fresh()
		for id in app.StreetContent.EVENTS.size():
			app.model.street.announce(id)
			app.show_news(app.street_issue())
			await capture("newspaper-%02d" % id)
			app.close_news(false)
		app.queue_free()
		await process_frame
		print("Newspaper audit: %d screenshots" % captures.size())
		quit()
		return
	await capture("01-title")
	app.resume_available = true
	app.model.s.day = 1234
	app.model.s.cash = 12345678
	app.render()
	await capture("02-title-resume")
	app.request_new_game()
	app.submit_character({"name":"Alex","gender":"male","skin_tone":"medium","look":"casual"})
	await capture("03-title-reset")
	fresh()
	await capture("04-opening")
	app.show_update_detail("Anong: The last owner said this place practically runs itself. He's at the airport. You're on ice duty.\n\nA long street update stays readable here while the street keeps trading.")
	await create_timer(.22).timeout
	await capture("05-street-update")
	fresh()
	for tab in 5:
		app.change_tab(tab)
		await capture("10-tab-%d" % tab)
		await capture("10-tab-%d-bottom" % tab,true)
	for section in ["team","reports","finance","hours"]:
		app.open_service_section(section)
		await capture("20-"+section)
		await capture("20-"+section+"-bottom",true)
	app.open_team_page("hire")
	await capture("21-hiring")
	app.show_service_help("Hiring & discoveries",app.model.street.economy.hiring_help(0))
	await create_timer(.22).timeout
	await capture("22-hiring-help")
	app.open_fridge()
	await capture("23-fridge")
	await capture("23-fridge-bottom",true)
	app.show_service_help("House lager",app.fridge_drink_details(app.model.street.selected(),0))
	await create_timer(.22).timeout
	await capture("24-drink-help")
	app.open_upgrades()
	await capture("25-upgrades")
	await capture("25-upgrades-bottom",true)
	app.open_upgrades(true)
	await capture("26-ready-only")
	app.change_tab(2)
	app.guide = 1
	app.render()
	await capture("27-tour-detail")
	await capture("27-tour-detail-bottom",true)
	fresh()
	app.model.s.cash = 12345678
	app.model.s.day = 1234
	var bar: Dictionary = app.model.street.selected()
	bar.stage = 3
	for i in 6: app.model.street.action("hire",0)
	app.model.street.action("hire",3)
	bar.team[0].training = 6
	bar.team[1].on = false
	bar.team[2].contract_left = 0
	app.render()
	await capture("30-rich-full-roster")
	app.open_service_section("team")
	await capture("31-team-full")
	await capture("31-team-full-bottom",true)
	app.open_team_page("member",0)
	await capture("32-team-member")
	await capture("32-team-member-bottom",true)
	app.open_team_page("member",2)
	await capture("33-expired-contract")
	app.open_upgrades()
	await capture("34-rich-upgrades")
	await capture("34-rich-upgrades-bottom",true)
	fresh()
	app.model.s.cash = 0
	app.model.street.selected().stock = 0
	app.open_fridge()
	await capture("40-empty-fridge")
	await capture("40-empty-fridge-bottom",true)
	app.open_service_section("hours")
	await capture("41-recovery-hours")
	fresh()
	app.model.s.cash = 100000
	app.model.street.selected().type = 1
	app.model.street.selected().stage = 3
	app.model.street.action("hire",1)
	app.model.street.action("hire",1)
	app.model.s.day = 7
	app.model.street.celebration_tick()
	app.model.street.announce(1)
	app.render()
	await capture("42-hosts-party-event")
	app.open_team_page("hosts")
	await capture("43-host-settings")
	await capture("43-host-settings-bottom",true)
	app.change_tab(1)
	await capture("44-events-party")
	await capture("44-events-party-bottom",true)
	app.model.street.selected().type = 2
	app.open_team_page("hire")
	await capture("45-gogo-hiring")
	fresh()
	app.model.s.street.minute = 59
	app.model.street.tick(1)
	app.render()
	await capture("46-night-countdown")
	app.open_service_section("hours")
	await capture("47-night-hours")
	fresh()
	app.toggle_stat_tip("REPUTATION",382)
	await capture("48-stat-tip")
	var manifest := FileAccess.open(output.path_join("audit.json"),FileAccess.WRITE)
	manifest.store_string(JSON.stringify({"resolution":root.size,"screens":captures,"issues":issues},"\t"))
	print("UI audit: %d screenshots; %d layout issues. %s" % [captures.size(),issues.size(),output])
	app.queue_free()
	await process_frame
	quit(0 if issues.is_empty() else 1)
