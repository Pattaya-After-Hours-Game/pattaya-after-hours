extends RefCounted

# Layout/presentation regressions, using a disposable campaign in tools/test.sh.
const Campaign = preload("res://scripts/campaign.gd")

func contrast(a: Color, b: Color) -> float:
	var x := a.srgb_to_linear().get_luminance()
	var y := b.srgb_to_linear().get_luminance()
	return (maxf(x,y)+.05)/(minf(x,y)+.05)

func inspect(test: SceneTree, app: Control, node: Node) -> void:
	for child in node.get_children():
		if child is Control and child.is_visible_in_tree():
			var rect: Rect2 = child.get_global_rect()
			var viewport: Rect2 = app.scroll.get_global_rect()
			test.check(rect.position.x>=viewport.position.x-1 and rect.end.x<=viewport.end.x+1,"Drawer content fits horizontally: "+str(child.get_path()))
			if child is Button:
				test.check(child.size.y+1>=child.get_minimum_size().y,"Wrapped menu text fits its button: "+child.text)
		inspect(test,app,child)

func settle(test: SceneTree, app: Control) -> void:
	await test.process_frame
	await test.process_frame
	inspect(test,app,app.column)

func run_ui(test: SceneTree) -> void:
	var app = load("res://main.tscn").instantiate()
	test.root.add_child(app)
	app.set_process(false)
	app.muted = true
	app.music.stop()
	app.model = Campaign.new(72)
	app.boot_menu = false
	app.offline_notice = 0
	app.show_tutorial_hint = false
	app.model.s.cash = 0
	var state := JSON.stringify(app.model.s)
	var rng: int = app.model.rng.state
	for tab in 5:
		app.change_tab(tab)
		await settle(test,app)
	for section in ["team","reports","finance","hours"]:
		app.open_service_section(section)
		await settle(test,app)
	app.open_team_page("hire")
	await settle(test,app)
	app.open_fridge()
	await settle(test,app)
	for control in app.column.find_children("*","Button",true,false):
		test.check(control.size.y>=44,"Fridge actions retain a readable touch target")
	app.open_upgrades()
	await settle(test,app)
	app.open_upgrades(true)
	await settle(test,app)
	app.close_drawer()
	var long_update := "Anong: "+"This is a longer street update. ".repeat(20)
	app.message = long_update
	app.render()
	await test.process_frame
	app.root_ui.get_node("ReadStreetUpdate").pressed.emit()
	await test.create_timer(.22).timeout
	test.check(is_instance_valid(app.service_help_panel),"Tap opens full street update")
	var text: Label = app.service_help_panel.get_node("HelpScroll").get_child(0)
	test.check(text.text==long_update,"Full update preserves every word in a scrollable reader")
	app.render(true)
	test.check(is_instance_valid(app.service_help_panel) and text.text==long_update,"Live HUD rebuild retains the full update reader")
	app.close_drawer_layer()
	test.check(not is_instance_valid(app.service_help_panel),"Back dismisses the update reader")
	test.check(JSON.stringify(app.model.s)==state and app.model.rng.state==rng,"UI audit navigation never changes campaign, accounting, deadlines or RNG")
	for amount in [0,9999,10000,999949,999999,12345678,999999999,2147483647]:
		var formatted: String = app.hud_cash(amount)
		var width: float = app.theme.default_font.get_string_size(formatted,HORIZONTAL_ALIGNMENT_LEFT,-1,16).x
		test.check(width<=73,"Compact money fits its header cell: "+formatted)
	var control: Button = app.button("Contrast",func() -> void: pass)
	for style in ["normal","hover","pressed","disabled"]:
		var key: String = {"normal":"font_color","hover":"font_hover_color","pressed":"font_pressed_color","disabled":"font_disabled_color"}[style]
		test.check(contrast(control.get_theme_color(key),control.get_theme_stylebox(style).bg_color)>=4.5,"Menu text remains readable in "+style)
	control.free()
	test.check(contrast(app.MUTED,app.DARK)>=4.5,"Secondary copy has sufficient contrast on opaque panels")
	app.close_drawer()
	await test.process_frame
	var rate: Label = app.root_ui.get_node("MoneyRate")
	test.check(rate.position.y>=0 and rate.position.y+rate.size.y<=46,"Money-per-second text stays inside the header")
	var afk: Button = app.root_ui.get_node("AfkToggle")
	var last_property: Button = app.root_ui.get_node("Property7")
	test.check(afk.visible and afk.position.y==last_property.position.y and afk.size.y==last_property.size.y and afk.position.x>=last_property.position.x+last_property.size.x,"AFK aligns with the lease row without overlapping a property")
	for entry in app.action_controls:
		var rect: Rect2 = entry[0].get_global_rect()
		test.check(rect.end.y<=530 and rect.size.y>=44,"Owner action fits above version/footer with a full touch target")
	app.model.s.phase = "godzilla"
	app.render()
	var property: Button = app.root_ui.get_node("Property0")
	var caption: Label = property.get_child(1)
	test.check(contrast(caption.get_theme_color("font_color"),property.get_theme_stylebox("disabled").bg_color)>=4.5,"Selected property label stays readable when an encounter disables navigation")
	app.queue_free()
	await test.process_frame
