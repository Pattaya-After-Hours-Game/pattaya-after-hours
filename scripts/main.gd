extends Control

const PlayerProfile = preload("res://scripts/player_profile.gd")
const PlayerArt = preload("res://scripts/player_art.gd")
const CharacterEditor = preload("res://scripts/character_editor.gd")
const Campaign = preload("res://scripts/campaign.gd")
const Content = preload("res://scripts/content.gd")
const StreetContent = preload("res://scripts/street_content.gd")
const Local = preload("res://scripts/local_events.gd")
const BedRaceCourse = preload("res://scripts/bed_race_course.gd")
const City = preload("res://scripts/city.gd")
const TitleScreen = preload("res://scripts/title_screen.gd")
const DebugExport = preload("res://scripts/debug_export.gd")
const District = preload("res://scripts/district.gd")
const Art = preload("res://scripts/art.gd")
const BuffaloDerby = preload("res://scripts/buffalo/derby.gd")
const Fight = preload("res://scripts/fight.gd")
const STREET_MUSIC = preload("res://assets/after_hours.ogg")
const RINGSIDE_MUSIC = preload("res://assets/muay-thai-ringside.ogg")
const UpgradeIcons = preload("res://scripts/upgrade_icons.gd")
const StatusBadge = preload("res://scripts/status_badge.gd")
const WindowsUpdates = preload("res://scripts/windows_updates.gd")
const TEAL = Color("#71f9d2")
const PINK = Color("#ff80b2")
const GOLD = Color("#ffd083")
const WHITE = Color("#f7eff5")
const MUTED = Color("#c8bdd3")
const EDGE = Color("#655266")
const DARK = Color("#211b29")
const EFFECT_LABELS = {
	"cash":"Money","reserve":"Reserve","debt":"Debt","stock":"Stock","rep":"Reputation",
	"trust":"Neighborhood trust","partner":"Anong trust","safety":"Safety","heat":"Heat",
	"supplier":"Supplier reliability","regulars":"Regulars","morale":"Team morale",
	"fatigue":"Team fatigue","skill":"Team skill","condition":"Building condition",
	"license":"Permits","visa":"Visa","rival":"Rival pressure","rig":"Rig cooling",
	"mine":"Rig output factor","tour":"Tour adjustment","route":"Tour route level",
	"demand":"Demand this wave","capacity":"Capacity this wave",
}
const COMPACT_EFFECTS = {
	"trust":"neighbors","supplier":"supplier","morale":"morale","fatigue":"fatigue",
	"skill":"skill","condition":"condition","rival":"rivals","mine":"rig output",
	"tour":"tours","route":"tour route","demand":"demand","capacity":"capacity","partner":"Anong trust",
}
const EQUIPMENT_CAPTIONS = {
	"sign":"More walk-ins", "comfort":"More patient guests", "fridge":"+40 drinks of space",
	"pool":"฿50 per game", "screen":"Unlock Sports Night", "menu":"Unlock Mango cocktails",
	"music":"Repeat orders 10s sooner", "seating":"More seats",
}
const TAB_NAMES = ["Service","Events","Tours","Empire","Journal","Betting"]
const TAB_STEP = 55
const STAT_TIPS = {
	"MONEY":"One shared account for every venue. Tap for money in, money out and named running costs.",
	"STOCK":"Drinks in this venue's fridge. Each sale uses one. Tap to open the fridge.",
	"REPUTATION":"Happy customers build your reputation. It attracts visitors and unlocks new venue types.",
	"HEAT":"Trading after 1am raises Heat and increases the chance of a raid and fine. Closing on time lets it cool.",
	"TIME":"The day changes at midnight. Bars open at noon and normally close at 1am.",
}
const TUTORIAL_ACTIONS = ["stock","serve","welcome","chat","hire"]
const SHOT_GOAL = 10
const SHOT_INTERVAL = 0.60
const GODZILLA_SECONDS = 10.0

var model = Campaign.new()
var boot_menu := true
var title_clock := 0.0
var title_screen: Control
var resume_available := false
var new_game_confirmation := false
var character_mode := ""
var character_draft: Dictionary = {}
var character_editor: Control
var owner_pose := "idle"
var owner_pose_left := 0.0
var owner_pose_bar := -1
var campaign_before_tutorial: Campaign
var campaign_before_tuning: Campaign
var tuning_open := false
var tuning_speed := 1
var tutorial_step := 0
var stat_tip: Control
var stat_tip_key := ""
var show_tutorial_hint := false
var offline_notice := 0
var application_suspended := false
var afk_paused := false
var afk_blocked := false
var afk_return_capped := false
var android_afk := Engine.get_singleton("AfkNotice") if Engine.has_singleton("AfkNotice") else null
var catchup_label: Label
var catchup_meter: ProgressBar
var drawer_open := false
var service_section := ""
var service_help_panel: Panel
var rendered_help_view := []
var inline_help := {}
var expanded_help := []
var drawer_close_button: Button
var drawer: Control
var event_banner: Button
var event_badge: Button
var rat_instruction: Label
var news_issue := {}
var supplier_special_open := false
var seen_news := {}
var event_overlay: Control
var event_game := -1
const CART_CELL = 66
var cart_board := []
var cart_selected := 0
var cart_moves := 0
var cart_slide_offset := Vector2.ZERO
var cart_tiles: Array[Panel] = []
var cart_held := -1
var cart_pointer := -2
var cart_touch_start := Vector2.ZERO
var cart_tile_start := Vector2.ZERO
var cart_axis := Vector2.ZERO
var cart_limits := Vector2.ZERO
var cart_offset := 0.0
var race_left := 0.0
var race_finish_left := -1.0
var race_taps := 0
var race_meter: ProgressBar
var race_clock: Label
var race_course: Control
var scene_clock := 0.0
var duo_reaction := {}
var service_animation := 0.0
var tab := 0
var guide := -1
var team_page := ""
var career_page := 0
var career_role := 4
var prestige_open := false
var prestige_controls: Dictionary = {}
var prestige_confirm := -1
var prestige_theme := "locals"
var team_member := -1
var message := ""
var scroll: ScrollContainer
var column: VBoxContainer
var city: Control
var root_ui: Control
var fight: Control
var buffalo_derby: BuffaloDerby
var district: Control
var music: AudioStreamPlayer
var street_music_position := 0.0
var order_sound: AudioStreamPlayer
var order_alert = preload("res://scripts/order_alert.gd").new()
var sfx: AudioStreamPlayer
var sfx_streams := {}
var muted := false
var training := false
var visit_plans_open := false
var arcade_circuit := false

var live_labels: Array = []
var live_meters: Array = []
var reputation_label: Label
var reputation_float: Label
var reputation_campaign := 0
var displayed_reputation := 0
var action_controls: Array = []
var skip_to_open: Button
var bartender_controls: Array = []
var bar_fine_controls: Array = []
var lease_controls: Array = []
var upgrades_open := false
var fridge_open := false
var upgrades_ready_only := false
var upgrade_badge: Button
var upgrades_entry: Button
var upgrade_ready: Array[String] = []
var upgrade_quotes := {}
var stock_controls: Array = []
var live_seconds := 0.0
var save_seconds := 0.0
var refresh_street := false
var show_details := false
var confirmation := false
var godzilla_shots := 0
var godzilla_time := 0.0
var shot_delay := 0.0
var godzilla_meter: ProgressBar
var godzilla_meter_label: Label
var godzilla_clock: Label
var windows_updates: WindowsUpdates
var update_button: Button
var updater_worker := false
var debug_exporter: DebugExport
var debug_notice_timer: Timer
var debug_picker_resume := false

func _ready() -> void:
	texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	updater_worker = WindowsUpdates.is_worker()
	if updater_worker:
		set_process(false)
		WindowsUpdates.apply_update(get_tree())
		return
	if OS.has_feature("web"):
		add_child(preload("res://scripts/web_lifecycle.gd").new())
	if WindowsUpdates.supported():
		windows_updates = WindowsUpdates.new()
		add_child(windows_updates)
		windows_updates.update_available.connect(_update_available)
	var interface_font := FontVariation.new()
	interface_font.base_font = ThemeDB.fallback_font
	interface_font.fallbacks = [preload("res://assets/DejaVuSans.ttf")]
	theme = Theme.new()
	theme.default_font = interface_font
	# Opaque, readable tooltips and a visible touch/drag target for long menus.
	theme.set_stylebox("panel","TooltipPanel",button_box(DARK,GOLD))
	theme.set_color("font_color","TooltipLabel",WHITE)
	theme.set_font_size("font_size","TooltipLabel",14)
	theme.set_constant("line_spacing","Label",0)
	var track := box(Color("#17131e"),Color("#17131e"),0)
	track.content_margin_left = 7
	track.content_margin_right = 7
	theme.set_stylebox("scroll","VScrollBar",track)
	for state in ["grabber","grabber_highlight","grabber_pressed"]:
		theme.set_stylebox(state,"VScrollBar",box(Color("#a08ca7") if state=="grabber" else TEAL,Color.TRANSPARENT,0))
	$BuildVersion.text = str(ProjectSettings.get_setting("application/config/version"))
	for state in ["normal","hover","pressed","focus"]:
		$BuildVersion.add_theme_stylebox_override(state,StyleBoxEmpty.new())
	$BuildVersion.add_theme_color_override("font_hover_color",TEAL)
	$BuildVersion.pressed.connect(export_debug_report)
	$BuildVersion.set_process_input(false)
	debug_notice_timer = Timer.new()
	debug_notice_timer.one_shot = true
	debug_notice_timer.wait_time = 5.0
	debug_notice_timer.timeout.connect(func() -> void:
		$BuildVersion.text = str(ProjectSettings.get_setting("application/config/version"))
		$BuildVersion.tooltip_text = "Save debugging report (.json)")
	add_child(debug_notice_timer)
	debug_exporter = DebugExport.new()
	debug_exporter.process_mode = Node.PROCESS_MODE_ALWAYS
	debug_exporter.finished.connect(func(caption: String,detail: String) -> void:
		$BuildVersion.text = caption
		$BuildVersion.tooltip_text = detail
		debug_notice_timer.start())
	add_child(debug_exporter)
	resume_available = model.load_game()
	var config := ConfigFile.new()
	if config.load("user://settings.cfg") == OK: muted = config.get_value("audio","muted",false)
	music = AudioStreamPlayer.new()
	music.stream = STREET_MUSIC
	music.volume_db = -17
	add_child(music)
	music.finished.connect(music.play)
	sfx = AudioStreamPlayer.new()
	sfx.volume_db = -13
	add_child(sfx)
	order_sound = AudioStreamPlayer.new()
	order_sound.stream = preload("res://assets/order_waiting.wav")
	order_sound.volume_db = -9
	add_child(order_sound)
	for kind in ["click","impact","block","gong","shotgun"]:
		sfx_streams[kind] = load("res://assets/%s.wav" % kind)
	if not muted and DisplayServer.get_name() != "headless": music.play()
	render()
	if windows_updates != null:
		windows_updates.confirm_restart()
		if DisplayServer.get_name() != "headless": windows_updates.check()

func debug_report() -> String:
	# Copy live state, including RNG since the last save, without checkpointing,
	# advancing offline time, running forecasts or changing any model fields.
	var campaign: Dictionary = model.s.duplicate(true)
	campaign.rng = str(model.rng.state)
	return JSON.stringify({
		"report_format": 1,
		"game_version": str(ProjectSettings.get_setting("application/config/version")),
		"engine_version": Engine.get_version_info().string,
		"platform": OS.get_name(),
		"captured_at_utc": Time.get_datetime_string_from_system(true)+"Z",
		"context": {
			"boot_menu": boot_menu, "resume_available": resume_available,
			"practice": campaign_before_tutorial!=null or bool(model.s.get("practice",false)),
			"tuning": tuning_open, "tab": TAB_NAMES[tab],
			"service_section": service_section, "drawer_open": drawer_open,
			"upgrades_open": upgrades_open, "ready_only": upgrades_ready_only,
			"fridge_open": fridge_open, "team_page": team_page, "team_member": team_member,
			"district": is_instance_valid(district), "fight": is_instance_valid(fight),
			"event_game": event_game, "offline_notice": offline_notice,
		},
		"campaign": campaign,
	},"\t")

func export_debug_report() -> void:
	if not character_mode.is_empty(): return
	if debug_exporter.active or (not boot_menu and model.street.catching_up()): return
	debug_notice_timer.stop()
	var timestamp := Time.get_datetime_string_from_system(true).replace(":","-")
	debug_exporter.begin(debug_report(),"pattaya-debug-day-%d-%s.json" % [model.s.day,timestamp])

func render_boot_menu() -> void:
	title_screen = TitleScreen.new()
	title_screen.clock = title_clock
	title_screen.has_save = resume_available
	title_screen.confirming = new_game_confirmation
	title_screen.muted = muted
	title_screen.notice = message
	if resume_available:
		title_screen.campaign_summary = "Day %d · %s · %d venue%s" % [model.s.day,cash(model.street.finance.total()),model.s.street.bars.size(),"" if model.s.street.bars.size()==1 else "s"]
	if model.s.has("player") and resume_available:
		title_screen.campaign_summary = "%s · %s" % [model.s.player.name,title_screen.campaign_summary]
	title_screen.resume_requested.connect(resume_game)
	title_screen.new_game_requested.connect(request_new_game)
	title_screen.confirm_requested.connect(confirm_character_game)
	title_screen.cancel_requested.connect(cancel_new_game)
	title_screen.sound_requested.connect(set_sound)
	title_screen.skip_requested.connect(skip_title_intro)
	if windows_updates != null:
		title_screen.update_available = not windows_updates.tag.is_empty()
		title_screen.update_requested.connect(windows_updates.ask)
	root_ui.add_child(title_screen)
	update_button = title_screen.update_button

func skip_title_intro() -> void:
	if not boot_menu: return
	title_clock = maxf(title_clock,TitleScreen.INTRO_SECONDS)
	if is_instance_valid(title_screen): title_screen.update_time(title_clock)

func resume_game() -> void:
	if not boot_menu or not resume_available: return
	# Re-read on selection; time on the menu still counts as time away.
	if not model.load_game():
		resume_available = false
		message = "No readable save found. Start a new game."
		render()
		return
	boot_menu = false
	new_game_confirmation = false
	message = ""
	claim_away_time(int(Time.get_unix_time_from_system()))
	save_state()
	render()
	if android_afk != null and afk_available(): android_afk.request_permission()
	if model.s.phase == "fight": enter_fight(false)

func request_new_game() -> void:
	if not boot_menu: return
	character_mode = "new"
	character_draft = PlayerProfile.draft()
	new_game_confirmation = false
	message = ""
	render()

func can_edit_character() -> bool:
	return not boot_menu and model.s.phase=="plan" and not model.street.catching_up() and campaign_before_tutorial==null and campaign_before_tuning==null and not is_instance_valid(fight) and not is_instance_valid(district) and not is_instance_valid(buffalo_derby) and event_game<0 and news_issue.is_empty() and not supplier_special_open and offline_notice==0

func open_character() -> void:
	if not can_edit_character() or not character_mode.is_empty(): return
	character_mode = "edit"
	character_draft = model.s.get("player",PlayerProfile.draft()).duplicate(true)
	message = ""
	render()

func render_character() -> void:
	character_editor = CharacterEditor.new()
	character_editor.profile = character_draft.duplicate(true)
	character_editor.creating = character_mode=="new"
	character_editor.notice = message
	character_editor.changed.connect(func(value: Dictionary) -> void: character_draft = value)
	character_editor.submitted.connect(submit_character)
	character_editor.cancelled.connect(cancel_character)
	root_ui.add_child(character_editor)

func submit_character(profile: Dictionary) -> void:
	if character_mode.is_empty() or new_game_confirmation or not PlayerProfile.valid(profile): return
	character_draft = profile.duplicate(true)
	if character_mode=="new":
		if FileAccess.file_exists(Campaign.SAVE) or FileAccess.file_exists(Campaign.BACKUP):
			new_game_confirmation = true
			message = ""
			render()
		else: start_new_game()
	else:
		var error: int = model.update_player(character_draft)
		if error != OK:
			message = "Could not save your character (%d). Please try again." % error
			render()
			return
		cancel_character()

func confirm_character_game() -> void:
	if boot_menu and character_mode=="new" and new_game_confirmation: start_new_game()

func cancel_character() -> void:
	if new_game_confirmation:
		cancel_new_game()
		return
	character_mode = ""
	character_draft = {}
	message = ""
	render()

func cancel_new_game() -> void:
	new_game_confirmation = false
	message = ""
	render()

func start_new_game() -> void:
	if updater_worker or campaign_before_tutorial != null or campaign_before_tuning != null: return
	if character_mode=="new" and not PlayerProfile.valid(character_draft): return
	var fresh := Campaign.new()
	if character_mode=="new": fresh.s.player = character_draft.duplicate(true)
	var error := fresh.save_game(true)
	if error != OK:
		message = "Could not start a new game: save failed (%d)." % error
		render(true)
		return
	model = fresh
	if android_afk != null: android_afk.cancel()
	character_mode = ""
	character_draft = {}
	owner_pose_left = 0.0
	owner_pose_bar = -1
	boot_menu = false
	new_game_confirmation = false
	confirmation = false
	offline_notice = 0
	live_seconds = 0.0
	save_seconds = 0.0
	guide = -1
	tab = 0
	drawer_open = false
	show_tutorial_hint = true
	message = ""
	render()

func _update_available() -> void:
	if is_instance_valid(update_button): update_button.show()
	if model.s.phase == "plan" and campaign_before_tutorial == null and not is_instance_valid(district) and not is_instance_valid(fight) and not is_instance_valid(buffalo_derby):
		windows_updates.ask()

func box(fill: Color, border: Color, width: int = 1) -> StyleBoxFlat:
	var style := StyleBoxFlat.new()
	style.bg_color = fill
	style.border_color = border
	style.set_border_width_all(width)
	style.set_corner_radius_all(6)
	return style

func button_box(fill: Color, border: Color) -> StyleBoxFlat:
	var style := box(fill,border)
	style.content_margin_left = 12
	style.content_margin_right = 12
	style.content_margin_top = 7
	style.content_margin_bottom = 7
	return style

func pane(parent: Control, rect: Rect2, fill: Color, border: Color = EDGE) -> Panel:
	var panel := Panel.new()
	panel.position = rect.position
	panel.size = rect.size
	panel.add_theme_stylebox_override("panel",box(fill,border))
	parent.add_child(panel)
	return panel

func abs_text(parent: Control, rect: Rect2, value: String, px: int, tint: Color = WHITE) -> Label:
	var element := Label.new()
	element.position = rect.position
	element.size = rect.size
	element.mouse_filter = Control.MOUSE_FILTER_IGNORE
	element.text = value
	element.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	element.add_theme_color_override("font_color",tint)
	element.add_theme_font_size_override("font_size",px)
	parent.add_child(element)
	return element

func button(value: String, call: Callable, primary: bool = false) -> Button:
	var b := Button.new()
	b.text = value
	b.custom_minimum_size.y = 44
	b.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	b.add_theme_font_size_override("font_size",15)
	b.add_theme_color_override("font_color",Color("#111d22") if primary else WHITE)
	b.add_theme_color_override("font_hover_color",Color("#111d22") if primary else WHITE)
	b.add_theme_color_override("font_pressed_color",Color("#111d22") if primary else TEAL)
	b.add_theme_color_override("font_hover_pressed_color",Color("#111d22") if primary else TEAL)
	b.add_theme_color_override("font_focus_color",Color("#111d22") if primary else WHITE)
	b.add_theme_stylebox_override("normal",button_box(TEAL if primary else Color("#2e2028"),TEAL.darkened(.15) if primary else EDGE))
	b.add_theme_stylebox_override("hover",button_box(Color("#b2ffe8") if primary else Color("#49303a"),PINK))
	b.add_theme_stylebox_override("pressed",button_box(Color("#a0ead8") if primary else Color("#3f2954"),TEAL))
	b.add_theme_stylebox_override("disabled",button_box(DARK,EDGE.darkened(.35)))
	b.add_theme_color_override("font_disabled_color",MUTED)
	var focus := box(Color.TRANSPARENT,GOLD)
	focus.draw_center = false
	b.add_theme_stylebox_override("focus",focus)
	b.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
	b.mouse_filter = Control.MOUSE_FILTER_PASS
	b.pressed.connect(func():
		tone("click")
		call.call())
	return b

func at_button(parent: Control,rect: Rect2,value: String,call: Callable,primary: bool = false) -> Button:
	var b := button(value,call,primary)
	# Fixed HUD controls keep their exact hit rectangles; flowing menu rows
	# instead grow to fit wrapped names, prices and purchase shortfalls.
	b.custom_minimum_size = Vector2.ZERO
	for state in ["normal","hover","pressed","disabled"]:
		var frame := b.get_theme_stylebox(state).duplicate() as StyleBoxFlat
		frame.content_margin_left = 6
		frame.content_margin_right = 6
		frame.content_margin_top = 3
		frame.content_margin_bottom = 3
		b.add_theme_stylebox_override(state,frame)
	b.position = rect.position
	b.size = rect.size
	parent.add_child(b)
	return b

func tab_badge(index: int, kind: StatusBadge.Kind, action: Callable, count: int = 0) -> Button:
	var badge := StatusBadge.new(kind,count)
	badge.position = Vector2(54+index*TAB_STEP,474)
	badge.pressed.connect(func():
		tone("click")
		action.call())
	root_ui.add_child(badge)
	return badge

func tone(kind: String) -> void:
	if muted or DisplayServer.get_name() == "headless": return
	sfx.stream = sfx_streams[kind]
	sfx.play()

func set_sound(refresh: bool = true) -> void:
	muted = not muted
	if muted:
		music.stop()
		order_sound.stop()
		sfx.stop()
	elif DisplayServer.get_name() != "headless": music.play()
	var config := ConfigFile.new()
	config.set_value("audio","muted",muted)
	config.save("user://settings.cfg")
	if refresh: render(true)

func save_state() -> void:
	if is_instance_valid(debug_exporter) and debug_exporter.active: return
	if boot_menu or not character_mode.is_empty() or campaign_before_tutorial != null or campaign_before_tuning != null: return
	show_tutorial_hint = false
	var error: int = model.save_game()
	if error != OK: message = "Save failed (%d)." % error


func change_tab(index: int) -> void:
	prestige_open = false
	prestige_confirm = -1
	service_section = ""
	tuning_open = false
	upgrades_open = false
	fridge_open = false
	guide = -1
	confirmation = false
	tab = index
	drawer_open = true
	message = ""
	render()

func render(keep_scroll: bool = false, live_refresh: bool = false) -> void:
	var help_view := [model.get_instance_id(),boot_menu,model.s.phase,model.s.street.selected,
		drawer_open,tab,service_section,team_page,team_member,fridge_open,upgrades_open,upgrades_ready_only,guide]
	# Keep the Seasons subtree in the tree during automatic HUD refreshes. Even
	# reparenting a pressed button can cancel its release or steal keyboard focus.
	var preserve_prestige: bool = (live_refresh and prestige_open and drawer_open and tab==3
		and model.s.phase=="plan" and not boot_menu and not afk_paused and not model.street.catching_up()
		and rendered_help_view==help_view and is_instance_valid(drawer)
		and not prestige_controls.is_empty() and not is_instance_valid(service_help_panel))
	expanded_help.clear()
	if keep_scroll and rendered_help_view==help_view:
		for key in inline_help:
			if inline_help[key].visible: expanded_help.append(key)
	else:
		close_service_help()
		close_stat_tip()
	inline_help.clear()
	rendered_help_view = help_view
	if not preserve_prestige:
		drawer_close_button = null
		prestige_controls.clear()
	live_labels.clear()
	live_meters.clear()
	action_controls.clear()
	skip_to_open = null
	bartender_controls.clear()
	bar_fine_controls.clear()
	lease_controls.clear()
	upgrade_badge = null
	event_badge = null
	rat_instruction = null
	upgrades_entry = null
	upgrade_quotes.clear()
	stock_controls.clear()
	refresh_street = false
	var previous := scroll.scroll_vertical if keep_scroll and is_instance_valid(scroll) else 0
	if preserve_prestige:
		for child in root_ui.get_children():
			if child in [drawer,city,reputation_float,stat_tip]: continue
			root_ui.remove_child(child)
			child.queue_free()
	else:
		var previous_ui := root_ui
		root_ui = Control.new()
		root_ui.size = Vector2(960,540)
		add_child(root_ui)
		# The room's routes and animation clocks survive full UI rebuilds too.
		if is_instance_valid(city): city.reparent(root_ui)
		if is_instance_valid(previous_ui):
			if is_instance_valid(reputation_float): reputation_float.reparent(root_ui)
			remove_child(previous_ui)
			previous_ui.queue_free()
	# GUI hit testing follows sibling order, not the version's drawing z-index.
	move_child($BuildVersion,get_child_count()-1)
	$BuildVersion.set_process_input(false)
	if not character_mode.is_empty() and not new_game_confirmation:
		if is_instance_valid(city):
			city.hide()
			city.set_process(false)
		render_character()
		return
	if boot_menu:
		if is_instance_valid(city):
			city.hide()
			city.set_process(false)
		duo_reaction.clear()
		render_boot_menu()
		return
	if model.street.catching_up():
		if is_instance_valid(city):
			city.hide()
			city.set_process(false)
		if is_instance_valid(district): district.hide()
		pane(root_ui,Rect2(0,0,960,540),DARK)
		var panel := pane(root_ui,Rect2(130,150,700,230),Color("#302334"))
		abs_text(panel,Rect2(24,16,652,46),"Anong is catching up your street…",27,GOLD)
		abs_text(panel,Rect2(24,66,652,54),"Days, trading, staff renewals and incidents continue.\nUp to two hours away, using your existing automation.",17,WHITE)
		catchup_label = abs_text(panel,Rect2(24,122,652,42),"",20,TEAL)
		catchup_meter = ProgressBar.new()
		catchup_meter.position = Vector2(24,180)
		catchup_meter.size = Vector2(652,24)
		panel.add_child(catchup_meter)
		update_catchup_progress()
		return
	if afk_paused:
		if is_instance_valid(city):
			city.hide()
			city.set_process(false)
		if is_instance_valid(district): district.hide()
		pane(root_ui,Rect2(0,0,960,540),DARK)
		var panel := pane(root_ui,Rect2(130,150,700,230),Color("#302334"))
		abs_text(panel,Rect2(24,16,652,46),"AFK paused",27,GOLD)
		abs_text(panel,Rect2(24,66,652,60),"Two hours are up. Your street has stopped trading.\nResume to start a fresh AFK window.",17,WHITE)
		at_button(panel,Rect2(24,145,220,52),"Resume trading",resume_afk,true).grab_focus()
		return
	var practicing := campaign_before_tutorial != null
	var rats_active: bool = not practicing and not model.street.rat_targets().is_empty()
	pane(root_ui,Rect2(0,0,960,540),Color("#170f18"))
	if not is_instance_valid(city):
		city = City.new()
		city.clock = scene_clock
		root_ui.add_child(city)
	else:
		root_ui.move_child(city,root_ui.get_child_count()-1)
	city.show()
	city.set_process(not is_instance_valid(fight) and not is_instance_valid(district))
	city.position = Vector2(0,48)
	city.size = Vector2(960,540)
	city.clip_contents = true
	if not is_same(city.street_state,model.s.street) or city.selected_bar!=int(model.s.street.selected):
		city.fridge_install_flash = 0.0
	if not city.shotgun_clicked.is_connected(click_shotgun): city.shotgun_clicked.connect(click_shotgun)
	if not city.shotgun_shout.is_connected(tone): city.shotgun_shout.connect(tone)
	city.duo_reaction = duo_reaction
	city.service_flash = service_animation
	city.player = model.s.get("player",{})
	city.owner_pose = owner_pose if owner_pose_bar==int(model.s.street.selected) and owner_pose_left>0 else "idle"
	city.night = model.s.phase in ["incident","fight","report","godzilla"]
	var monster_state: String = model.s.night.get("godzilla","")
	if city.godzilla.is_empty() and not monster_state.is_empty(): city.arrival_time = 0.0
	city.godzilla = monster_state
	city.guests = model.s.night.get("guests",0)
	city.weather = int(model.s.weather)
	city.level = int(model.s.level)
	city.legacy_staff = model.s.staff
	city.bars = model.s.street.bars
	city.street_state = model.s.street
	city.selected_bar = int(model.s.street.selected)
	city.fridge_capacity = model.street.economy.stock_capacity(model.street.selected())
	city.street_event = model.s.street.event
	city.celebrating = model.street.economy.celebrating(model.street.selected())
	city.update_customer_motion(0)
	if rats_active:
		city.focus_mode = Control.FOCUS_ALL
		city.accessibility_name = "Catch rats"
		if not city.rat_caught.is_connected(catch_rat): city.rat_caught.connect(catch_rat)
	# Full-width scene, with all live text rendered at the UI resolution.
	pane(root_ui,Rect2(0,0,960,48),DARK)
	var venue_name := abs_text(root_ui,Rect2(14,4,154 if windows_updates != null else 216,24),model.street.selected().name,19,GOLD)
	venue_name.name = "VenueName"
	venue_name.text_overrun_behavior = TextServer.OVERRUN_TRIM_ELLIPSIS
	var subtitle: String = "PRACTICE SHIFT" if practicing else "Season %d · %s" % [model.s.career.season,model.weekday()] if model.s.career.season>1 else model.weekday()
	if campaign_before_tuning != null: subtitle = "PLAYTEST · %d×" % tuning_speed
	abs_text(root_ui,Rect2(14,27,170,16),subtitle,12,TEAL)
	if windows_updates != null:
		update_button = at_button(root_ui,Rect2(172,5,60,37),"Update",windows_updates.ask,true)
		update_button.add_theme_font_size_override("font_size",12)
		update_button.visible = not windows_updates.tag.is_empty()
		update_button.disabled = model.s.phase == "godzilla"
	metric(244,77,"MONEY",cash(model.s.cash),TEAL)
	metric(323,55,"STOCK",str(model.street.selected().stock),GOLD)
	metric(382,90,"REPUTATION",str(int(model.s.rep)),TEAL)
	metric(474,42,"HEAT",str(int(model.s.heat)),PINK)
	capacity_hud()
	metric(674,71,"TIME",model.street.clock_text(),WHITE)
	var tutorial_button := at_button(root_ui,Rect2(748,5,92,37),"Exit" if practicing else "Tutorial",finish_tutorial if practicing else start_tutorial)
	tutorial_button.disabled = model.s.phase == "godzilla" or campaign_before_tuning != null
	at_button(root_ui,Rect2(848,5,98,37),"Muted" if muted else "Sound",set_sound)
	event_banner = null
	var party: Dictionary = model.street.celebration_info()
	var show_party: bool = not practicing and (party.active or party.days_left<=1)
	var show_street_event: bool = not practicing and not model.s.street.event.is_empty()
	if show_street_event:
		event_banner = at_button(root_ui,Rect2(14,56,290 if show_party else 540,36),"",change_tab.bind(1))
		event_banner.add_theme_color_override("font_color",PINK)
		if show_party: event_banner.add_theme_font_size_override("font_size",13)
		var banner_text := func() -> String:
			var e: Dictionary = model.s.street.event
			if e.is_empty(): return ""
			if e.id==StreetContent.RAT_PLAGUE and e.phase=="active": return "LIVE · Rat Plague  ›"
			return "%s · %s · %ds  ›" % ["SOON" if e.phase == "warning" else "LIVE",StreetContent.EVENTS[int(e.id)][0],e.remaining]
		event_banner.text = banner_text.call()
		live_labels.append([event_banner,banner_text])
		if model.s.street.event.has("remaining"):
			var meter := time_meter(event_banner,event_time_fraction)
			meter.set_anchors_and_offsets_preset(Control.PRESET_BOTTOM_WIDE)
			meter.offset_left = 3
			meter.offset_right = -3
			meter.offset_top = -6
			meter.offset_bottom = -2
	if show_party:
		var party_banner := at_button(root_ui,Rect2(310,56,244,36) if show_street_event else Rect2(14,56,540,36),celebration_title(party)+"  ›",change_tab.bind(1))
		party_banner.name = "CelebrationBanner"
		party_banner.add_theme_color_override("font_color",PINK)
		if show_street_event: party_banner.add_theme_font_size_override("font_size",13)
	# Property cards remain selectable without opening management.
	if not practicing:
		for i in 8:
			var occupied: bool = i < model.s.street.bars.size()
			var card := at_button(root_ui,Rect2(14+i*67,421,62,55),"",select_bar.bind(i) if occupied else change_tab.bind(3),occupied and i == model.s.street.selected)
			card.name = "Property%d" % i
			card.clip_contents = true
			card.disabled = model.s.phase != "plan"
			card.tooltip_text = str(model.s.street.bars[i].name) if occupied else "Available lease · open Empire"
			if occupied:
				var b: Dictionary = model.s.street.bars[i]
				var thumb := TextureRect.new()
				thumb.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
				thumb.texture = Art.venue(int(b.type),int(b.stage),City.fan_owned(b),City.screen_owned(b),City.fridge_tier(b),int(b.get("prestige_level",0)))
				thumb.position = Vector2(3,3)
				thumb.size = Vector2(56,32)
				thumb.mouse_filter = Control.MOUSE_FILTER_IGNORE
				card.add_child(thumb)
				abs_text(card,Rect2(2,34,58,18),"%d · %s %d" % [i+1,["BEER","HOST","GOGO"][int(b.type)],b.stage],10,DARK if i == model.s.street.selected and not card.disabled else GOLD)
			else:
				card.text = "+\nLEASE"
				card.add_theme_font_size_override("font_size",11)
	var first_shift := show_tutorial_hint and not practicing
	var update_text := func() -> String:
		if int(model.s.street.elapsed)<model.street.tour_update_until: return model.street.tour_update
		if not message.is_empty(): return message
		return "Serve → upgrade → hire → grow" if first_shift else str(model.s.log.front())
	if not rats_active:
		var note_y := 96 if show_street_event or show_party else 56
		var notice := at_button(root_ui,Rect2(14,note_y,540,46),"",func() -> void:
			show_update_detail(update_text.call()))
		notice.name = "ReadStreetUpdate"
		notice.tooltip_text = "Read the full street update"
		notice.accessibility_name = "Read the full street update"
		notice.add_theme_stylebox_override("normal",box(DARK,EDGE))
		var note := abs_text(root_ui,Rect2(24,note_y+4,520,38),update_text.call(),13,WHITE)
		note.name = "StreetUpdate"
		note.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		note.max_lines_visible = 2
		note.text_overrun_behavior = TextServer.OVERRUN_TRIM_ELLIPSIS
		note.tooltip_text = update_text.call()
		live_labels.append([note,update_text])
	pane(root_ui,Rect2(0,478,960,62),DARK)
	for index in TAB_NAMES.size():
		var b := at_button(root_ui,Rect2(14+index*TAB_STEP,486,54,44),TAB_NAMES[index],toggle_drawer.bind(index),drawer_open and tab == index)
		b.add_theme_font_size_override("font_size",11)
		b.autowrap_mode = TextServer.AUTOWRAP_OFF
		b.disabled = model.s.phase != "plan" or practicing
	if not practicing and model.s.phase=="plan":
		event_badge = tab_badge(1,StatusBadge.Kind.WARNING,change_tab.bind(1))
		event_badge.name = "EventBadge"
		event_badge.tooltip_text = "Open Events · An event is ready"
		sync_event_badge()
		var tours: int = model.s.bookings.size()
		var tour_badge := tab_badge(2,StatusBadge.Kind.COUNT if tours>0 else StatusBadge.Kind.ALERT,toggle_drawer.bind(2),tours)
		tour_badge.name = "TourBadge"
		tour_badge.tooltip_text = "%d active tour agreements" % tours if tours>0 else "No active tour agreements"
		if tours==0:
			var refresh_tour_warning := func() -> String:
				var bar: Dictionary = model.street.selected()
				tour_badge.visible = bar.customers.size()<model.street.economy.seats(bar)
				return "!"
			tour_badge.text = refresh_tour_warning.call()
			live_labels.append([tour_badge,refresh_tour_warning])
		upgrade_badge = tab_badge(0,StatusBadge.Kind.COUNT,open_upgrades)
		upgrade_badge.name = "UpgradeBadge"
		sync_upgrade_badge()
	var walk := at_button(root_ui,Rect2(347,486,57,44),"Walk\ndistrict",walk_district)
	walk.add_theme_font_size_override("font_size",12)
	walk.disabled = practicing or model.s.phase != "plan"
	if not practicing:
		bartender_hud()
		owner_hud()
		bar_fine_hud()
		var afk := at_button(root_ui,Rect2(550,421,106,55),"AFK ON" if model.street.afk_enabled() else "AFK OFF",street_action.bind("afk"),model.street.afk_enabled())
		afk.name = "AfkToggle"
		afk.visible = not drawer_open and model.s.phase=="plan"
		afk.disabled = model.s.phase!="plan"
		afk.tooltip_text = "Automatically handle affordable incidents and staff renewals, for up to two hours without input. Details in Events."
	if not practicing and int(model.s.street.night_prep.remaining)>0:
		var stay := at_button(root_ui,Rect2(14,330,430,68),"",street_action.bind("stay"),true)
		stay.name = "NightPrepCancel"
		stay.add_theme_font_size_override("font_size",15)
		stay.text = model.street.night_prep_text()
		live_labels.append([stay,func() -> String: return model.street.night_prep_text()])
	var show_fridge: bool = fridge_open and not practicing and model.s.phase in ["plan","guided"]
	if not preserve_prestige:
		drawer = Control.new()
		drawer.position = Vector2(570,54)
		drawer.size = Vector2(380,422)
		drawer.clip_contents = true
		root_ui.add_child(drawer)
		pane(drawer,Rect2(0,0,380,422),DARK)
		pane(drawer,Rect2(14,42,352,1),EDGE,Color.TRANSPARENT)
		var drawer_title: String = TAB_NAMES[tab].to_upper()
		if tab==0 and not service_section.is_empty(): drawer_title = service_section.to_upper()
		if tab==0 and service_section=="team":
			drawer_title = {"hire":"HIRE FLOOR STAFF","hosts":"HOST SETTINGS"}.get(team_page,"TEAM")
		if tab==0 and upgrades_open: drawer_title = "UPGRADES"
		if practicing or model.s.phase not in ["plan","guided"]: drawer_title = "SHIFT DESK"
		if show_fridge: drawer_title = "FRIDGE"
		abs_text(drawer,Rect2(16,5,286,30),drawer_title,16,GOLD)
		if not practicing and model.s.phase in ["plan","guided"]:
			drawer_close_button = at_button(drawer,Rect2(313,0,59,44),"×",close_drawer_layer)
			update_drawer_navigation()
		scroll = ScrollContainer.new()
		scroll.position = Vector2(14,52)
		scroll.size = Vector2(352,358)
		scroll.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
		scroll.follow_focus = true
		scroll.scroll_deadzone = 8
		drawer.add_child(scroll)
		column = VBoxContainer.new()
		column.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		column.add_theme_constant_override("separation",9)
		scroll.add_child(column)
		drawer.visible = drawer_open or practicing or model.s.phase != "plan"
	var action_label := ""
	var action: Callable
	match "prestige_live" if preserve_prestige else "tutorial" if practicing else model.s.phase:
		"prestige_live":
			update_prestige_controls()
		"tutorial":
			tutorial_panel()
		"plan":
			match tab:
				0:
					if show_fridge: fridge_panel()
					elif upgrades_open: upgrades_panel()
					else: street_panel()
				1: events_panel()
				2: tours_panel()
				3: empire_panel()
				4:
					if tuning_open: tuning_panel()
					else: journal_panel()
				5: betting_panel()
			action_label = "Serve a drink"
			action = street_action.bind("serve")
		"guided":
			if show_fridge: fridge_panel()
			else:
				title("Guided shift · live service")
				live_body(func() -> String: return "Wave %d/3 · %ds into this shift" % [int(model.s.street.guided.wave)+1,model.s.street.seconds],GOLD)
				street_panel()
			action_label = "Serve a drink"
			action = street_action.bind("serve")
		"guided_choice":
			title(["Open the doors","The rush","Last call"][int(model.s.street.guided.wave)])
			body("Anong: Read the room. Customers and stock are real; choosing a response does not skip the clock.")
			for choice in 2:
				var state: Dictionary = model.street.economy.action_status(model.street.selected(),"serve" if choice==0 else "welcome")
				var control := row_button("Serve a waiting order" if choice==0 else "Welcome passersby",choose.bind(choice))
				control.disabled = not state.enabled
				if not state.enabled: body(state.reason,MUTED,12)
			action_label = "Continue normal service"
			action = choose.bind(2)
		"guided_report":
			title("Guided shift complete")
			shift_report(model.street.selected())
			body("The same live ledger has already recorded these results. Returning to the street adds no extra money or time.")
			action_label = "Back to the street"
			action = advance
		"incident":
			incident_panel()
			action_label = "Scale back service"
			action = func():
				model.fallback()
				commit()
		"report":
			report_panel()
			action_label = "Finish the story" if not model.s.end.is_empty() else "Next day"
			action = advance
		"end":
			ending_panel()
			action_label = "Start a new run" if not confirmation else "Confirm new run"
			action = restart
		"godzilla":
			godzilla_panel()
			action_label = "Serve a shot"
			action = serve_godzilla
		"fight":
			title("Toybox Muay Thai")
			body("Chai is ready to return to the ring. Mali is in his corner.")
			action_label = "Resume the fight"
			action = enter_fight.bind(false)
	var live_service: bool = not practicing and model.s.phase in ["plan","guided"]
	if not live_service and not practicing:
		at_button(root_ui,Rect2(594,486,352,44),action_label,action,true)
	if live_service:
		skip_to_open = at_button(root_ui,Rect2(504,486,352,44),"Skip to open",func() -> void: street_action("skip" if model.street.can_skip() else "open"),true)
		skip_to_open.tooltip_text = "Jump to the noon opening."
	if live_service or practicing:
		cooldown_button(Rect2(414,486,170,44),"Serve a drink","serve")
		cooldown_button(Rect2(594,486,172,44),"Welcome customers","welcome")
		cooldown_button(Rect2(776,486,170,44),"Have a chat","chat")
		update_action_controls()
	if live_service and rats_active:
		pane(root_ui,Rect2(14,100,540,40),DARK,GOLD)
		rat_instruction = abs_text(root_ui,Rect2(24,100,520,40),rat_instruction_text(),16,WHITE)
		live_labels.append([rat_instruction,rat_instruction_text])
		if not model.s.street.event.prepared:
			var patrol := at_button(root_ui,Rect2(14,146,228,40),"",street_action.bind("prepare"),true)
			watch_purchase(patrol,rat_patrol_caption(),model.street.preparation_offer)
		else:
			pane(root_ui,Rect2(14,146,228,40),DARK)
			var patrol_note := abs_text(root_ui,Rect2(24,146,208,40),rat_patrol_status(),14,GOLD)
			live_labels.append([patrol_note,rat_patrol_status])
		var leave := at_button(root_ui,Rect2(250,146,304,40),StreetContent.RAT_CLOSE,street_action.bind("close_for_rats"))
		leave.tooltip_text = "End trading across your venues and reopen at the next noon with the rats gone."
	elif live_service:
		var demand_y := 142 if show_street_event or show_party else 110
		pane(root_ui,Rect2(14,demand_y,540,38),DARK)
		var demand_note := abs_text(root_ui,Rect2(24,demand_y+3,520,32),"",14,GOLD)
		demand_note.name = "BusinessGuidance"
		demand_note.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		live_labels.append([demand_note,func() -> String:
			var bar: Dictionary = model.street.selected()
			var warning := ""
			if model.s.street.minute>=30 and model.s.street.minute<60: warning = "1am closing soon · "
			elif model.s.street.minute>=60 and model.s.street.minute<180 and model.street.economy.is_trading(bar): warning = "LATE TRADE · Heat %d · " % model.s.heat
			if model.street.economy.is_trading(bar) and bar.shift.lost_full>=3 and bar.customers.size()>=model.street.economy.seats(bar):
				return warning+"Anong: We’re turning people away. Try more seating."
			return warning+model.street.economy.forecast(bar).reason])
		demand_note.text = live_labels.back()[1].call()
	if offline_notice > 0 and not practicing and model.s.phase == "plan":
		var shade := ColorRect.new()
		shade.size = Vector2(960,540)
		shade.color = Color(0.04,0.02,0.05,.65)
		shade.mouse_filter = Control.MOUSE_FILTER_STOP
		root_ui.add_child(shade)
		var welcome := pane(root_ui,Rect2(200,155,560,200),Color("#241820"),GOLD)
		abs_text(welcome,Rect2(24,15,500,35),"WELCOME BACK",23,GOLD)
		abs_text(welcome,Rect2(24,59,500,30),"Estimated managed profit: "+cash(offline_notice)+" net.",21,TEAL)
		abs_text(welcome,Rect2(24,96,500,26),"Demand and costs included · estimates in Journal",14,MUTED)
		at_button(welcome,Rect2(24,142,512,40),"Back to the street",dismiss_offline,true)
	if preserve_prestige: root_ui.move_child(drawer,root_ui.get_child_count()-1)
	elif previous > 0: scroll.set_deferred("scroll_vertical",previous)
	if is_instance_valid(service_help_panel): service_help_panel.reparent(drawer,false)
	if is_instance_valid(stat_tip) and stat_tip.get_parent()!=root_ui: stat_tip.reparent(root_ui,false)
	draw_event_overlay()
	update_reputation_hud()

func toggle_drawer(index: int) -> void:
	if drawer_open and tab == index:
		close_drawer()
	else:
		change_tab(index)

func close_drawer() -> void:
	service_section = ""
	upgrades_open = false
	fridge_open = false
	drawer_open = false
	render()

func metric(x: int,width: int,name_text: String,value: String,tint: Color) -> void:
	var stock_shortcut: bool = name_text=="STOCK" and campaign_before_tutorial==null and model.s.phase in ["plan","guided"]
	var callback := open_service_section.bind("finance") if name_text=="MONEY" and campaign_before_tutorial==null else open_fridge if stock_shortcut else toggle_stat_tip.bind(name_text,x)
	var target := at_button(root_ui,Rect2(x-4,2,width,44),name_text,callback)
	target.tooltip_text = STAT_TIPS[name_text]
	var empty := StyleBoxEmpty.new()
	for state in ["normal","hover","pressed"]: target.add_theme_stylebox_override(state,empty)
	for state in ["font_color","font_hover_color","font_pressed_color","font_focus_color","font_hover_pressed_color"]:
		target.add_theme_color_override(state,Color.TRANSPARENT)
	var heading := abs_text(root_ui,Rect2(x,3,width,15),"DAY %d" % model.s.day if name_text=="TIME" else name_text,12 if name_text=="TIME" else 11,GOLD if name_text=="TIME" else MUTED)
	if name_text=="TIME":
		heading.clip_text = true
		live_labels.append([heading,func() -> String: return "DAY %d" % model.s.day])
	var label := abs_text(root_ui,Rect2(x,13 if name_text=="MONEY" and campaign_before_tutorial==null else 20,width-4,24),value,16 if name_text in ["MONEY","TIME"] else 18,tint)
	label.clip_text = true
	if name_text=="MONEY": label.text = hud_cash(model.s.cash)
	if name_text=="REPUTATION":
		reputation_label = label
		return
	if name_text=="MONEY" and campaign_before_tutorial==null:
		var rate := abs_text(root_ui,Rect2(x,31,width-4,14),"",10,TEAL)
		rate.name = "MoneyRate"
		live_labels.append([rate,func() -> String: return "%s฿%.2f/s" % ["+" if model.s.street.net_per_second>=0 else "−",absf(model.s.street.net_per_second)]])
		rate.text = live_labels.back()[1].call()
		# Resize after the smaller font is applied; the initial Label minimum is taller.
		rate.size.y = 14
	if campaign_before_tutorial == null:
		live_labels.append([label,func() -> String:
			match name_text:
				"MONEY": return hud_cash(model.s.cash)
				"STOCK": return str(model.street.selected().stock)
				"SHIFT": return "D%03d" % model.s.day
				"TIME": return model.street.clock_text()
			return str(model.s.heat)])

func update_reputation_hud() -> void:
	var reputation := int(model.s.rep)
	var change := reputation-displayed_reputation
	var campaign_id: int = model.get_instance_id()
	if campaign_id!=reputation_campaign or change!=0:
		if is_instance_valid(reputation_float): reputation_float.free()
		if campaign_id==reputation_campaign and root_ui.visible:
			var origin := reputation_label.position+Vector2(40,7)
			var caption := "+%d" % change if change>0 else "−%d" % -change
			var tint := TEAL if change>0 else Color("#ff686e")
			reputation_float = abs_text(root_ui,Rect2(origin,Vector2(42,18)),caption,15,tint)
			reputation_float.z_index = 1
			reputation_float.add_theme_color_override("font_outline_color",DARK)
			reputation_float.add_theme_constant_override("outline_size",4)
			var animation := reputation_float.create_tween().set_parallel()
			animation.tween_property(reputation_float,"position:y",origin.y-12.0,.85).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_OUT)
			animation.tween_property(reputation_float,"modulate:a",0.0,.55).set_delay(.3)
			animation.chain().tween_callback(reputation_float.queue_free)
		reputation_campaign = campaign_id
		displayed_reputation = reputation
		reputation_label.text = str(reputation)

func capacity_hud() -> void:
	var label := abs_text(root_ui,Rect2(519,3,154,17),"",12,Color.WHITE)
	label.name = "CustomerCapacity"
	var stools := Control.new()
	stools.position = Vector2(519,24)
	stools.mouse_filter = Control.MOUSE_FILTER_IGNORE
	root_ui.add_child(stools)
	var refresh := func() -> String:
		var bar: Dictionary = model.street.selected()
		var seats: int = model.street.economy.seats(bar)
		var occupied: int = bar.customers.size()
		var open_seats := seats-occupied
		label.modulate = PINK if open_seats<=0 else GOLD if open_seats==1 else TEAL
		stools.queue_redraw()
		var status := "FULL" if open_seats<=0 else "1 SEAT LEFT" if open_seats==1 else "CUSTOMERS"
		return "%s · %d/%d" % [status,occupied,seats]
	label.text = refresh.call()
	live_labels.append([label,refresh])
	stools.draw.connect(func() -> void:
		var bar: Dictionary = model.street.selected()
		var seats: int = model.street.economy.seats(bar)
		var occupied: int = bar.customers.size()
		var pitch := 9
		var per_row := 17
		for seat in seats:
			var origin := Vector2(seat%per_row*pitch,seat/per_row*11)
			var tint := Color("#695368")
			if seat<occupied: tint = PINK if occupied>=seats else TEAL
			elif seats-occupied==1: tint = GOLD
			stools.draw_rect(Rect2(origin,Vector2(7,2)),tint)
			stools.draw_rect(Rect2(origin+Vector2(1,2),Vector2(1,6)),tint)
			stools.draw_rect(Rect2(origin+Vector2(5,2),Vector2(1,6)),tint)
			stools.draw_rect(Rect2(origin+Vector2(2,5),Vector2(3,1)),tint))

func owner_hud() -> void:
	var profile: Dictionary = model.s.get("player",{})
	var card := at_button(root_ui,Rect2(550,56,124,67),"",open_character)
	card.name = "OwnerProfile"
	card.disabled = not can_edit_character()
	card.tooltip_text = "Your character · change your name and appearance"
	var icon := TextureRect.new()
	icon.position = Vector2(5,4)
	icon.size = Vector2(42,40)
	icon.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	icon.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	icon.mouse_filter = Control.MOUSE_FILTER_IGNORE
	if not profile.is_empty(): icon.texture = PlayerArt.portrait(profile)
	card.add_child(icon)
	abs_text(card,Rect2(50,11,70,24),"OWNER",11,GOLD)
	var label := abs_text(card,Rect2(7,44,110,20),profile.get("name","Your character"),12,WHITE)
	label.text_overrun_behavior = TextServer.OVERRUN_TRIM_ELLIPSIS

# Presentation only: deadlines, training and tips remain owned by the economy.
func bartender_hud() -> void:
	var bar: Dictionary = model.street.selected()
	var roster: Array[int] = []
	for i in bar.team.size():
		if bar.team[i].role==0: roster.append(i)
	var list_height := 40 if roster.is_empty() else mini(roster.size(),4)*62
	var panel := pane(root_ui,Rect2(682,56,264,32+list_height+42),DARK)
	panel.name = "StaffIndicator"
	var frame := box(DARK,EDGE)
	frame.set_corner_radius_all(8)
	panel.add_theme_stylebox_override("panel",frame)
	abs_text(panel,Rect2(12,5,178,22),"BARTENDERS",13,GOLD)
	var manage := at_button(panel,Rect2(210,2,44,28),"›",open_service_section.bind("team"))
	manage.custom_minimum_size = Vector2.ZERO
	manage.size = Vector2(44,28)
	manage.tooltip_text = "Manage this venue's team in Service"
	if roster.is_empty():
		abs_text(panel,Rect2(12,34,240,30),"Hire your first in Service  ›",13,MUTED)
	else:
		var list := ScrollContainer.new()
		list.name = "BartenderList"
		list.position = Vector2(8,32)
		list.size = Vector2(248,list_height)
		list.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
		list.follow_focus = true
		panel.add_child(list)
		var rows := VBoxContainer.new()
		rows.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		rows.add_theme_constant_override("separation",2)
		list.add_child(rows)
		for i in roster:
			var person: Dictionary = bar.team[i]
			var row := button("",open_team_page.bind("member",i))
			row.name = "Bartender%d" % i
			row.custom_minimum_size = Vector2(0,60)
			rows.add_child(row)
			var portrait := TextureRect.new()
			portrait.texture = Art.texture("portrait-"+Art.worker_id(bar,i))
			portrait.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
			portrait.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
			portrait.position = Vector2(5,6)
			portrait.size = Vector2(44,44)
			portrait.mouse_filter = Control.MOUSE_FILTER_IGNORE
			row.add_child(portrait)
			var name_label := abs_text(row,Rect2(56,3,174,21),"%s · Lv %d" % [model.street.economy.staff_name(person,i),int(person.get("training",0))+1],14,WHITE)
			name_label.text_overrun_behavior = TextServer.OVERRUN_TRIM_ELLIPSIS
			var status := abs_text(row,Rect2(56,24,174,19),"",12,MUTED)
			status.text_overrun_behavior = TextServer.OVERRUN_TRIM_ELLIPSIS
			var meter := ProgressBar.new()
			meter.name = "Cooldown"
			meter.position = Vector2(56,47)
			meter.size = Vector2(174,7)
			meter.max_value = 1.0
			meter.show_percentage = false
			meter.mouse_filter = Control.MOUSE_FILTER_IGNORE
			var background := box(Color("#170f18"),Color("#170f18"),0)
			background.set_corner_radius_all(3)
			var fill := box(Color("#dc5963"),Color("#dc5963"),0)
			fill.set_corner_radius_all(3)
			meter.add_theme_stylebox_override("background",background)
			meter.add_theme_stylebox_override("fill",fill)
			row.add_child(meter)
			bartender_controls.append({"person":person,"row":row,"status":status,"meter":meter,"portrait":portrait})
	var tips := abs_text(panel,Rect2(12,34+list_height,240,20),"",14,GOLD)
	tips.name = "BartenderTips"
	var tip_text := func() -> String: return "Tip jar · %s" % cash(model.street.economy.pending_tips(bar))
	tips.text = tip_text.call()
	live_labels.append([tips,tip_text])
	abs_text(panel,Rect2(12,54+list_height,240,16),"Shared venue tips · paid at closing",11,MUTED)
	update_bartender_hud()

func update_bartender_hud() -> void:
	var bar: Dictionary = model.street.selected()
	var eco = model.street.economy
	for entry in bartender_controls:
		var person: Dictionary = entry.person
		var state: Dictionary = eco.staff_status(bar,person)
		var available: bool = eco.contracted(person) and person.on and not bar.team.find(person) in bar.away and eco.is_trading(bar)
		var duration: float = eco.service_seconds(person)
		if float(person.get("last_served",-1))>=0:
			duration = maxf(1.0,float(person.get("service_ready",0))-float(person.last_served))
		entry.meter.value = clampf(1.0-float(state.remaining)/duration,0.0,1.0)
		entry.meter.modulate.a = 1.0 if available else 0.3
		entry.portrait.modulate = Color.WHITE if available else Color("#8b7c85")
		var text: String = state.text
		if available:
			if state.remaining>0: text = "Ready in %ds" % ceili(state.remaining)
			elif bar.stock==0: text = "Ready · no stock"
			elif eco.pending(bar)==0: text = "Ready · no orders"
			else: text = "Ready to serve"
		entry.status.text = text
		entry.row.tooltip_text = "%s · Training %d · %ds service\n%s · %d drinks served\nRed bar fills until ready. Tap for Service." % [eco.staff_name(person,bar.team.find(person)),int(person.get("training",0)),eco.service_seconds(person),state.text,state.served]

func bar_fine_hud() -> void:
	var bar: Dictionary = model.street.selected()
	if bar.type!=1: return
	var hosts: Array[int] = []
	for i in bar.team.size():
		if bar.team[i].role==1: hosts.append(i)
	if hosts.is_empty(): return
	var height := mini(hosts.size(),2)*84
	var panel := pane(root_ui,Rect2(14,182,356,height+62),DARK)
	panel.name = "BarFineHUD"
	abs_text(panel,Rect2(10,3,210,24),"GOOD COMPANY",14,GOLD)
	var buzz := ColorRect.new()
	buzz.position = Vector2(222,12)
	buzz.size = Vector2(72,8)
	buzz.color = EDGE.darkened(0.5)
	buzz.mouse_filter = Control.MOUSE_FILTER_IGNORE
	panel.add_child(buzz)
	var buzz_fill := ColorRect.new()
	buzz_fill.size = Vector2(0,8)
	buzz_fill.color = GOLD
	buzz_fill.mouse_filter = Control.MOUSE_FILTER_IGNORE
	buzz.add_child(buzz_fill)
	var manage := at_button(panel,Rect2(306,2,40,28),"›",open_service_section.bind("team"))
	manage.custom_minimum_size = Vector2.ZERO
	manage.size = Vector2(40,28)
	manage.name = "ManageHosts"
	manage.tooltip_text = "Host training and automation in Team"
	var list := ScrollContainer.new()
	list.name = "HostList"
	list.position = Vector2(8,30)
	list.size = Vector2(340,height)
	list.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	list.follow_focus = true
	panel.add_child(list)
	var rows := VBoxContainer.new()
	rows.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	rows.add_theme_constant_override("separation",2)
	list.add_child(rows)
	for i in hosts:
		var person: Dictionary = bar.team[i]
		var row := Control.new()
		row.custom_minimum_size = Vector2(0,82)
		rows.add_child(row)
		var portrait := TextureRect.new()
		portrait.texture = Art.texture("portrait-"+Art.worker_id(bar,i))
		portrait.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
		portrait.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
		portrait.position = Vector2(0,5)
		portrait.size = Vector2(40,42)
		portrait.mouse_filter = Control.MOUSE_FILTER_IGNORE
		row.add_child(portrait)
		abs_text(row,Rect2(45,0,130,22),"%s · Lv %d" % [StreetContent.HOSTS[int(person.host)][0],int(person.get("host_training",0))+1],14)
		var state := abs_text(row,Rect2(45,24,145,54),"",11,MUTED)
		state.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		var host_drink := at_button(row,Rect2(197,1,127,38),"",street_action.bind("host_drink",i),true)
		host_drink.name = "HostDrink%d" % i
		host_drink.add_theme_font_size_override("font_size",12)
		var accept := at_button(row,Rect2(197,42,127,38),"",street_action.bind("bar_fine",i),true)
		accept.name = "AcceptBarFine%d" % i
		accept.add_theme_font_size_override("font_size",13)
		bar_fine_controls.append({"button":accept,"status":state,"index":i,"compact":true,"host_button":host_drink})
	var auto := abs_text(panel,Rect2(10,32+height,336,24),"",12,TEAL)
	var summary := func() -> String:
		buzz_fill.size.x = 72 if float(bar.get("host_buzz_until",0))>model.street.economy.action_time() else 24*int(bar.get("host_cheers",0))
		return model.street.economy.hosted_buzz_text(bar)
	auto.text = summary.call()
	live_labels.append([auto,summary])
	update_bar_fine_controls()

func update_bar_fine_controls() -> void:
	var bar: Dictionary = model.street.selected()
	var eco = model.street.economy
	for entry in bar_fine_controls:
		var offer: Dictionary = eco.bar_fine_offer(bar,entry.index)
		var hosted: Dictionary = eco.hosted_offer(bar,entry.index)
		var willing: bool = StreetContent.HOSTS[int(bar.team[entry.index].host)][2]
		entry.button.disabled = not offer.enabled
		entry.button.text = ("Accept · %s" % cash(offer.fee) if entry.compact else "Accept bar fine · %s" % cash(offer.fee)) if willing else "Hosted drinks only"
		entry.button.tooltip_text = "%s received once; away for %ds; loses %.1f base appeal while away." % [cash(offer.fee),StreetContent.BAR_FINE_SECONDS,offer.appeal] if offer.enabled else offer.reason
		entry.host_button.disabled = not hosted.enabled
		entry.host_button.text = ("Match" if hosted.matched else "Host round")+" · "+cash(hosted.price)
		if hosted.busy: entry.host_button.text = ("Pour" if eco.hosted_round(bar,entry.index).state=="waiting" else "Cheers")+" · "+cash(hosted.price)
		entry.host_button.tooltip_text = "Guest %d buys a drink for the host. Serve one house lager; she keeps her appeal. %s" % [hosted.guest,"Matching topic adds ฿40 to the paid order." if hosted.matched else "A matching host earns ฿40 more."] if hosted.enabled else hosted.reason
		var topic: String = StreetContent.HOST_TOPIC_NAMES[int(StreetContent.HOST_TOPICS[int(bar.team[entry.index].host)])]
		var detail: String = "%s fan · guest %d" % [StreetContent.HOST_TOPIC_NAMES[int(hosted.topic)],hosted.guest] if hosted.enabled else hosted.reason
		if float(offer.remaining)>0: detail = offer.reason
		entry.status.text = topic+" specialist\n"+detail


func host_settings_panel(bar: Dictionary) -> void:
	var eco = model.street.economy
	live_body(func() -> String: return eco.hosted_buzz_text(bar),TEAL,13)
	var hosted := "Auto-host rounds · "+(("On" if bar.auto_host_drinks_on else "Off") if bar.auto_host_drinks else cash(StreetContent.AUTO_HOST_DRINK_COST))
	var rounds := service_option(hosted,street_action.bind("auto_host_drinks"),"auto",func() -> String:
		return "Matches guest topics automatically. A match adds ฿40. Hosted-drinks-only colleagues get first choice in a tie. Bartenders pour the house lager. Three completed rounds earn 30 seconds of Room Buzz (+2 appeal).")
	if not bar.auto_host_drinks: watch_purchase(rounds,hosted,eco.auto_hosted_offer.bind(bar))
	var fines := "Auto-accept bar fines · "+(("On" if bar.auto_bar_fine_on else "Off") if bar.auto_bar_fine else cash(StreetContent.AUTO_BAR_FINE_COST))
	var accept := service_option(fines,street_action.bind("auto_bar_fine"),"auto",func() -> String:
		return "Accepts eligible requests from paying guests when a willing host is available. She leaves for 30 seconds and her appeal returns when she does.")
	if not bar.auto_bar_fine: watch_purchase(accept,fines,eco.auto_bar_fine_offer.bind(bar))
	live_body(func() -> String: return "%d requests · %d accepted · %s this shift" % [bar.host_requests.size(),bar.shift.get("bar_fines",0),cash(bar.shift.get("bar_fine_income",0))],MUTED,12)
	live_body(func() -> String: return str(bar.get("host_last_line","")),MUTED,12)

func host_member_controls(bar: Dictionary, i: int) -> void:
	var eco = model.street.economy
	var person: Dictionary = bar.team[i]
	var state := body("",TEAL,13)
	var actions := row_pair("",street_action.bind("host_drink",i),"",street_action.bind("bar_fine",i))
	var host_drink := actions[0]
	var accept := actions[1]
	host_drink.name = "ServiceHostDrink%d" % i
	accept.name = "ServiceBarFine%d" % i
	bar_fine_controls.append({"button":accept,"status":state,"index":i,"compact":false,"host_button":host_drink})
	var training: Dictionary = eco.host_training_offer(bar,i)
	if not training.maxed:
		var level: int = training.level
		var caption := "Train host · %s" % cash(training.price)
		var upgrade := service_option(caption,street_action.bind("train_host",i),"training",func() -> String:
			return "Appeal +%.1f → +%.1f · Hosted drink %s → %s%s" % [eco.host_appeal(person),StreetContent.HOST_APPEAL[level+1]*float(eco.talent(person).get("appeal",1.0)),cash(StreetContent.HOST_DRINK_PRICES[level]),cash(StreetContent.HOST_DRINK_PRICES[level+1])," · Bar fine %s → %s" % [cash(StreetContent.BAR_FINE_FEES[level]),cash(StreetContent.BAR_FINE_FEES[level+1])] if StreetContent.HOSTS[int(person.host)][2] else ""])
		watch_purchase(upgrade,caption,eco.host_training_offer.bind(bar,i))
	update_bar_fine_controls()

func toggle_stat_tip(key: String,x: int) -> void:
	var was_open := stat_tip_key == key
	close_stat_tip()
	if was_open: return
	stat_tip_key = key
	stat_tip = pane(root_ui,Rect2(clampi(x-4,14,626),50,320,88),DARK,GOLD)
	stat_tip.z_index = 2
	stat_tip.mouse_filter = Control.MOUSE_FILTER_IGNORE
	abs_text(stat_tip,Rect2(12,5,296,19),"DAY & TIME" if key=="TIME" else key,12,GOLD)
	var text_label := abs_text(stat_tip,Rect2(12,25,296,56),STAT_TIPS[key],13)
	text_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART

func close_stat_tip() -> void:
	if is_instance_valid(stat_tip):
		stat_tip.hide()
		stat_tip.queue_free()
	stat_tip = null
	stat_tip_key = ""

func _input(event: InputEvent) -> void:
	if not afk_paused and not application_suspended and afk_available() and not model.street.catching_up():
		if (event is InputEventMouseButton or event is InputEventScreenTouch or event is InputEventJoypadButton or (event is InputEventKey and not event.echo)) and event.pressed:
			var now := int(Time.get_unix_time_from_system())
			if not afk_blocked and pause_expired_afk(now):
				get_viewport().set_input_as_handled()
				return
			reset_afk_window(now)
	if not character_mode.is_empty():
		if event.is_action_pressed("ui_cancel"):
			get_viewport().set_input_as_handled()
			cancel_character()
		return
	if is_instance_valid(buffalo_derby): return
	if not boot_menu and model.street.catching_up():
		get_viewport().set_input_as_handled()
		return
	if boot_menu and is_instance_valid(title_screen) and title_screen.is_intro():
		var skip: bool = (event is InputEventMouseButton and event.button_index==MOUSE_BUTTON_LEFT and event.pressed) or (event is InputEventScreenTouch and event.pressed) or (event is InputEventKey and event.pressed and not event.echo)
		if skip:
			skip_title_intro()
			get_viewport().set_input_as_handled()
		return
	if event_game==Local.CART and cart_pointer_input(event):
		get_viewport().set_input_as_handled()
		return
	if (event_game>=0 or not news_issue.is_empty() or supplier_special_open) and event is InputEventKey:
		var playing := event_game>=0
		if event.is_action_pressed("ui_cancel"):
			if event_game>=0: end_event_game(false)
			elif supplier_special_open: close_supplier_special()
			else: close_news(false)
		elif event is InputEventKey and event.pressed and not event.echo:
			if event_game==Local.BED and event.physical_keycode==KEY_SPACE: tap_race()
			elif event_game==Local.CART and cart_held<0:
				var horizontal: bool = cart_board[cart_selected][3]
				if (horizontal and event.physical_keycode==KEY_LEFT) or (not horizontal and event.physical_keycode==KEY_UP): slide_cart(-1)
				if (horizontal and event.physical_keycode==KEY_RIGHT) or (not horizontal and event.physical_keycode==KEY_DOWN): slide_cart(1)
		if playing or event.is_action_pressed("ui_cancel"):
			get_viewport().set_input_as_handled()
		return
	if not is_instance_valid(stat_tip): return
	if (event is InputEventMouseButton and event.button_index==MOUSE_BUTTON_LEFT or event is InputEventScreenTouch) and event.pressed:
		if not Rect2(264,0,479,48).has_point(event.position): close_stat_tip()

func hud_cash(amount: int) -> String:
	if absi(amount)>=999950000: return "฿%.1fb" % (amount/1000000000.0)
	if absi(amount)>=999950: return "฿%.1fm" % (amount/1000000.0)
	if absi(amount)>=10000: return "฿%.1fk" % (amount/1000.0)
	return cash(amount)

func cash(amount: Variant) -> String:
	return "%s฿%s" % ["−" if int(amount) < 0 else "",_group_digits(absi(int(amount)))]

func _group_digits(value: int) -> String:
	var digits := str(value)
	for i in range(digits.length()-3,0,-3):
		digits = digits.insert(i,",")
	return digits

func title(value: String, tint: Color = TEAL) -> void:
	body(value,tint,21)

func body(value: String,tint: Color = MUTED, px: int = 15) -> Label:
	var element := Label.new()
	element.text = value
	element.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	element.add_theme_color_override("font_color",tint)
	element.add_theme_font_size_override("font_size",maxi(13,px))
	column.add_child(element)
	return element

func character_card(id: String, heading: String, detail: String) -> void:
	var row := HBoxContainer.new()
	row.add_theme_constant_override("separation",10)
	column.add_child(row)
	var portrait := TextureRect.new()
	portrait.texture = Art.texture("portrait-"+id)
	portrait.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	portrait.custom_minimum_size = Vector2(56,56)
	portrait.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	row.add_child(portrait)
	var description := Label.new()
	description.text = heading+"\n"+detail
	description.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	description.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	description.add_theme_color_override("font_color",WHITE)
	description.add_theme_font_size_override("font_size",13)
	row.add_child(description)

func row_button(value: String, call: Callable, primary: bool = false) -> Button:
	var control := button(value,call,primary)
	column.add_child(control)
	return control

func purchase_text(control: Button, caption: String, quote: Dictionary, compact: bool = false) -> String:
	var missing := int(quote.required)-int(quote.get("available",model.s.cash))
	control.disabled = not quote.enabled or missing>0
	control.tooltip_text = str(quote.get("reason",""))
	if missing<=0: return caption
	var shortfall := "Need %s more" % cash(missing)
	var funding := "%s. %s cash required." % [shortfall,cash(quote.required)]
	control.tooltip_text = funding if control.tooltip_text.is_empty() else funding+" "+control.tooltip_text
	return caption+"\n"+("%s short" % cash(missing) if compact else shortfall)

func watch_purchase(control: Button, caption: String, quote: Callable, hint: String = "") -> void:
	var refresh := func() -> String:
		var label := purchase_text(control,caption,quote.call())
		if not hint.is_empty():
			if not control.tooltip_text.is_empty(): control.tooltip_text += "\n\n"
			control.tooltip_text += hint
		return label
	control.text = refresh.call()
	live_labels.append([control,refresh])

func venue_cash_offer(_bar: Dictionary, required: int, reason: String = "") -> Dictionary:
	return {"required":required,"available":int(model.s.cash),"enabled":reason.is_empty() and model.s.cash>=required,"reason":reason}

func cash_offer(required: int, reason: String = "") -> Dictionary:
	return {"required":required,"enabled":reason.is_empty() and model.s.cash>=required,"reason":reason}

func cash_button(caption: String, action: Callable, required: int) -> void:
	watch_purchase(row_button(caption,action),caption,cash_offer.bind(required))

func row_pair(first: String, left: Callable, second: String, right: Callable) -> Array[Button]:
	var row := HBoxContainer.new()
	row.add_theme_constant_override("separation",6)
	column.add_child(row)
	var pair: Array[Button] = [button(first,left),button(second,right)]
	for b in pair:
		b.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		row.add_child(b)
	return pair

func cycle(key: String, choices: Array) -> void:
	model.s[key] = (int(model.s[key]) + 1) % choices.size()
	if key == "pay" and model.s.pay == 0:
		for id in model.s.bookings.keys():
			if Content.ROUTES[int(model.s.bookings[id])][2] == 2:
				model.s.bookings.erase(id)
				message = "Long tours need standard pay."
	commit(true)

func do_action(id: String,index: int = 0) -> void:
	message = model.action(id,index)
	commit(true)

func commit(keep_scroll: bool = false) -> void:
	show_details = false
	save_state()
	render(keep_scroll)

func begin() -> void:
	confirmation = false
	message = model.start()
	if model.s.phase=="guided_choice":
		tab = 0
		service_section = ""
	commit()

func advance() -> void:
	model.next_day()
	tab = 0
	message = ""
	commit()

func start_tutorial() -> void:
	if campaign_before_tutorial != null or campaign_before_tuning != null: return
	campaign_before_tutorial = model
	tutorial_step = 0
	show_tutorial_hint = false
	confirmation = false
	message = ""
	model = Campaign.new(72)
	model.street.checkpoint_requested.disconnect(model.save_checkpoint)
	model.s.cash = 2000
	model.s.street.minute = StreetContent.DAY_MINUTES+StreetContent.CLOSE_MINUTE-75
	render()

func finish_tutorial() -> void:
	if campaign_before_tutorial == null: return
	model = campaign_before_tutorial
	campaign_before_tutorial = null
	message = ""
	render()

func tutorial_panel() -> void:
	var bar: Dictionary = model.street.selected()
	var headings := ["Stock the fridge","Serve an order","Welcome passersby","Help a waiting guest","Hire a bartender","Close at 1am","Check the books"]
	title("%d / %d  ·  %s" % [tutorial_step+1,headings.size(),headings[tutorial_step]])
	match tutorial_step:
		0:
			body("Buy a pack. In a live shift, tap Stock or Restock fridge to open this menu.")
			stock_controls.append(row_button("Buy drinks",street_action.bind("stock"),true))
		1:
			body("A gold dot marks an order. Tap Serve a drink to fill it and start the refill timer.")
		2:
			body("Serve is refilling. Try Welcome customers to draw more of the passing crowd while you wait.")
		3:
			body("A red dot means an order is about to be lost. Chat gives that guest 10 more seconds and shares Welcome’s timer.")
		4:
			body("Bartenders serve on their own when ready. Contracts last 10 game days, and training stays with the worker.")
			body("In the live game, AFK can renew existing contracts when affordable. It keeps each worker's duty setting.",MUTED,13)
			var hire := row_button("Hire bartender · "+cash(StreetContent.BARTENDER_CONTRACT_COST),street_action.bind("hire"),true)
			watch_purchase(hire,hire.text,model.street.economy.hire_offer.bind(model.street.selected(),0))
		5:
			body("Staff served %d drinks in practice. Close on time to let Heat cool. Staying open after 1am risks a raid and fine." % (int(model.s.street.served)-1))
			row_button("Advance to 1am",tutorial_close,true)
		6:
			body("%d drinks sold · %s in tips" % [bar.last_shift.get("sales",0),cash(bar.last_tips.get("amount",0))],TEAL,16)
			body("Serve the specialty drink a guest asks for on their first round for a chance at a ฿5 tip. Tips pay out at closing.")
			body("At closing, wait for noon or tap Stay here. Follow Anong’s next step in Service to grow the bar.",MUTED,13)
			body("Leaving the game running? AFK pays for incidents such as rats and Godzilla and skips popups. Buy service and delivery automation first. AFK buys no upgrades or venues; Events explains the costs.",MUTED,13)
			row_button("Finish tutorial",finish_tutorial,true)

func tutorial_close() -> void:
	model.street.tick(StreetContent.CLOSE_MINUTE-int(model.s.street.minute))
	tutorial_step += 1
	message = "Tips counted. Cleaning has started."
	render()

func open_team_page(page: String, member: int = -1) -> void:
	open_service_section("team",page,member)

func open_service_section(section: String, page: String = "", member: int = -1) -> void:
	team_page = page
	team_member = member
	tab = 0
	drawer_open = true
	service_section = section
	fridge_open = false
	upgrades_open = false
	message = ""
	render()

func promotion_available(bar: Dictionary) -> bool:
	for i in StreetContent.PROMOTIONS.size():
		if model.street.economy.promotion_offer(bar,i).enabled: return true
	return false

func sync_event_badge() -> void:
	if not is_instance_valid(event_badge): return
	var bar: Dictionary = model.street.selected()
	var room: bool = bar.customers.size()<model.street.economy.seats(bar)
	event_badge.visible = room and (model.street.available_event_game()>=0 or model.can_start_street_boss() or promotion_available(bar))

func event_detail(control: Control, heading: String, detail: Callable) -> void:
	var row := HBoxContainer.new()
	row.add_theme_constant_override("separation",6)
	column.add_child(row)
	control.reparent(row,false)
	control.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	inline_detail(row,heading,heading,detail,13)

func inline_detail(row: HBoxContainer, key: String, heading: String, detail: Callable, font_size: int, scroll_to_detail: bool = true) -> void:
	var copy := body("",MUTED,font_size)
	inline_help[key] = copy
	copy.visible = key in expanded_help
	var refresh := func() -> String: return detail.call() if copy.visible else ""
	copy.text = refresh.call()
	var info := button("?",func() -> void:
		copy.visible = not copy.visible
		copy.text = refresh.call()
		if not copy.visible or not scroll_to_detail: return
		await get_tree().process_frame
		var expanded: Label = inline_help.get(key)
		if is_instance_valid(expanded) and expanded.is_visible_in_tree():
			scroll.ensure_control_visible(expanded))
	info.custom_minimum_size.x = 44
	info.tooltip_text = "About "+heading
	row.add_child(info)
	live_labels.append([copy,refresh])

# Read existing model timers; drawing these meters never advances an event.
func event_time_fraction() -> float:
	var event: Dictionary = model.s.street.event
	if not event.has("remaining"): return 0.0
	var local: bool = int(event.id)>=StreetContent.Local.ENCORE
	var duration: float = 45 if local else 90
	if event.phase=="warning":
		duration = StreetContent.RAT_WARNING_SECONDS if event.id==StreetContent.RAT_PLAGUE else 30 if local else 60
	return clampf(float(event.remaining)/duration,0.0,1.0)

func time_meter(parent: Control, fraction: Callable) -> ProgressBar:
	var meter := ProgressBar.new()
	meter.name = "TimeRemaining"
	meter.custom_minimum_size.y = 4
	meter.show_percentage = false
	meter.max_value = 1.0
	meter.step = 0.0
	meter.mouse_filter = Control.MOUSE_FILTER_IGNORE
	meter.add_theme_stylebox_override("background",box(DARK,Color.TRANSPARENT,0))
	meter.add_theme_stylebox_override("fill",box(TEAL,Color.TRANSPARENT,0))
	parent.add_child(meter)
	meter.value = fraction.call()
	live_meters.append([meter,fraction])
	return meter

func update_time_meters() -> void:
	for entry in live_meters:
		if is_instance_valid(entry[0]): entry[0].value = entry[1].call()

func events_panel() -> void:
	row_button("Turn AFK off" if model.street.afk_enabled() else "Turn AFK on",street_action.bind("afk"),model.street.afk_enabled())
	live_body(model.street.afk_status,TEAL,13)
	event_detail(body("About AFK mode",GOLD,13),"AFK mode",func() -> String:
		return "While the live street runs, AFK pays the listed incident response and renews existing staff when affordable, retaining their rota and training. News and supplier specials do not interrupt.\n\nBo's ฿120 patrol also catches the last rats. If the patrol is unaffordable, AFK closes for the day and leaves the cleanup to Bo. Godzilla costs ฿450 (festival ฿1,200); paid preparation settles at the event's normal end without tapping prizes or repair closure. Unpaid Godzilla keeps its setback.\n\nYour purchased staff, service and deliveries still run the bar. AFK buys no upgrades, venues, promotions or supplier specials and does not play optional minigames. AFK pauses trading after two hours without input. Returning starts a fresh window after catch-up. On Android, allow notifications to get an alert when your street stops earning. This replaces the separate manager estimate and can spend your existing money. The startup menu waits for Resume; explicit minigames and decisions remain paused. Turn it off any time on the live street.")
	street_event_panel()
	celebration_panel(true)
	var bar: Dictionary = model.street.selected()
	var eco = model.street.economy
	event_detail(body("Venue promotions",TEAL,18),"venue promotions",func() -> String:
		var baseline: Dictionary = eco.forecast(bar)
		return "Promotions last two minutes with a two-minute cooldown. Repeating the same offer has less pull. Check your seats and service first.\n\nOperating costs: %s/real min · Break-even: %.1f drinks/real min." % [cash(baseline.costs),baseline.break_even])
	live_body(func() -> String:
		if not bar.promo.is_empty(): return "%s · %ds left · attraction ÷ %d" % [StreetContent.PROMOTIONS[int(bar.promo.kind)].name,bar.promo.remaining,bar.promo.repetition]
		if bar.promo_cooldown>0: return "Promotion cooldown · %ds" % bar.promo_cooldown
		return "%s · %s" % [bar.name,"Ready to promote" if promotion_available(bar) else "No promotion available"],GOLD,13)
	if not bar.promo.is_empty():
		time_meter(column,func() -> float: return float(bar.promo.get("remaining",0))/StreetContent.PROMOTION_SECONDS)
	for i in StreetContent.PROMOTIONS.size():
		var offer: Dictionary = StreetContent.PROMOTIONS[i]
		var caption := "%s · %s" % [offer.name,cash(offer.fee) if offer.fee>0 else "Free"]
		var control := row_button(caption,street_action.bind("promotion",i))
		control.alignment = HORIZONTAL_ALIGNMENT_LEFT
		watch_purchase(control,caption,eco.promotion_offer.bind(bar,i),offer.help)
		event_detail(control,offer.name,func() -> String:
			var estimate: Dictionary = eco.forecast(bar,false,i)
			var quote: Dictionary = eco.promotion_offer(bar,i)
			var reason := "" if quote.enabled else "\n\n"+str(quote.reason)
			return "%s\n\nWith promotion fee: break-even %.1f drinks/real min · estimated staff-only net %s/real min.%s" % [offer.help,estimate.break_even,cash(estimate.net),reason])
	promotion_report(bar)

func betting_panel() -> void:
	if campaign_before_tuning == null:
		var derby := row_button("Buffalo Derby",enter_buffalo_derby)
		derby.name = "BuffaloDerbyEntry"
	title("Toybox Muay Thai")
	var bout_day := int(model.s.day)
	var rival: String = Fight.RIVALS[(bout_day+int(model.s.wins))%Fight.RIVALS.size()][0]
	body("Fight as Chai against %s. Win two rounds to take the bout." % rival.capitalize())
	row_pair("Free spar",enter_fight.bind(true),"Free circuit",enter_fight.bind(true,true))
	if campaign_before_tuning == null:
		body("Bet & fight once per game day. A win returns twice the stake. A loss or early exit forfeits it.")
		var row := HBoxContainer.new()
		row.add_theme_constant_override("separation",6)
		column.add_child(row)
		for stake in Campaign.TOYBOX_STAKES:
			var caption := "Bet %s\nWin %s" % [cash(stake),cash(2*stake)]
			var offer := button(caption,enter_fight.bind(true,false,stake,bout_day))
			offer.name = "ToyboxStake%d" % stake
			offer.size_flags_horizontal = Control.SIZE_EXPAND_FILL
			row.add_child(offer)
			var refresh := func() -> String:
				var reason: String = model.toybox_offer(stake)
				offer.disabled = not reason.is_empty()
				offer.tooltip_text = reason
				return caption
			offer.text = refresh.call()
			live_labels.append([offer,refresh])
		live_body(func() -> String: return model.toybox_offer(Campaign.TOYBOX_STAKES[0]),GOLD,13)

func promotion_report(bar: Dictionary) -> void:
	if bar.promo_report.is_empty(): return
	var report: Dictionary = bar.promo_report
	var heading := "LAST PROMOTION · "+str(StreetContent.PROMOTIONS[int(report.kind)].name)
	event_detail(body(heading,GOLD,13),"the promotion report",func() -> String:
		return "Pool revenue %s · %d free games\nFees forgone %s\nAttributed customers %d · regulars %d · lost to queues %d\nAttributed drinks %s · stock %s · commission %s\nShift operating costs %s · promotion fee %s\nAttributed contribution after these costs %s\nBaseline visitors without promotion: %.1f (estimate)" % [cash(report.pool_revenue),report.free_games,cash(int(report.free_games)*50),report.customers,report.regulars,report.lost,cash(report.drink_revenue),cash(report.drink_cost),cash(report.get("commission",0)),cash(report.operating),cash(report.fee),cash(int(report.drink_revenue)+int(report.pool_revenue)-int(report.drink_cost)-int(report.operating)-int(report.fee)-int(report.get("commission",0))),float(report.baseline)])

func tours_panel() -> void:
	var crew: Array = model.s.staff
	if guide<0:
		title("Tour guides")
		var manager_level := int(model.s.street.tour_manager)
		live_body(func() -> String:
			return "Tour manager · level %d · %d%% fee saving" % [int(model.s.street.tour_manager),[0,0,10,25][int(model.s.street.tour_manager)]],GOLD,14)
		if manager_level<3:
			var buy := row_button(("Unlock tour manager" if manager_level==0 else "Tour manager level %d" % (manager_level+1))+" · "+cash(Campaign.TOUR_MANAGER_COSTS[manager_level]),func():
				message = model.upgrade_tours()
				commit(true))
			buy.name = "TourManagerUpgrade"
			watch_purchase(buy,buy.text,model.tour_upgrade_offer)
		if manager_level>0:
			var toggle := row_button("Tour manager ON" if model.s.street.tour_manager_on else "Tour manager OFF",func():
				message = model.toggle_tour_manager()
				commit(true))
			toggle.name = "TourManagerToggle"
		body("Auto-book last routes (Market loop initially) with >฿1,000, free seats at an open venue and >2 game hours to close. Levels 2/3 save 10%/25% on fees.",MUTED,12)
		body("Choose a guide for routes and training. Agreements last until the trading shift ends.")
		for i in crew.size():
			if int(crew[i].guide)<=0: continue
			var staff_id := int(crew[i].id)
			var caption := func() -> String: return "%s  ›\n%s" % [Content.STAFF[staff_id][0],tour_agreement_text(i)]
			var card := row_button(caption.call(),func():
				guide = i
				render())
			card.name = "TourGuide_%d" % i
			card.icon = Art.texture("portrait-"+Art.STAFF[staff_id])
			card.expand_icon = true
			card.add_theme_constant_override("icon_max_width",48)
			card.custom_minimum_size.y = 66
			card.alignment = HORIZONTAL_ALIGNMENT_LEFT
			live_labels.append([card,caption])
		return
	title("Assign a tour")
	var staff_id := int(crew[guide].id)
	character_card(Art.STAFF[staff_id],Content.STAFF[staff_id][0],Content.STAFF[staff_id][1])
	live_body(tour_agreement_text.bind(guide),GOLD,14)
	var training := int(crew[guide].get("tour_training",0))
	body("Tour guide level %d · +%d%% guide appeal" % [training+1,[0,10,25][training]],GOLD,14)
	if training<2:
		var train := row_button("Tour guide training · level %d (+%d%% appeal) · %s" % [training+2,[10,25][training],cash(Campaign.TOUR_TRAINING_COSTS[training])],func():
			message = model.upgrade_tours(guide)
			commit(true))
		train.name = "TourGuideTraining"
		watch_purchase(train,train.text,model.tour_upgrade_offer.bind(guide))
	row_button(
		["Base split","Standard split","Premium split"][int(model.s.pay)],cycle.bind("pay",[0,1,2]))
	for i in Content.ROUTES.size():
		var item: Array = Content.ROUTES[i]
		var booked: bool = model.s.bookings.get(str(guide),-1) == i
		var caption := "Cancel %s" % item[0] if booked else "Assign %s" % item[0]
		var route := row_button(caption,func():
			message = model.booking(guide,i)
			commit(true),booked)
		route.name = "TourRoute_%d" % i
		if not booked: watch_purchase(route,caption,model.booking_offer.bind(guide,i))
		live_body(func() -> String:
			var offer: Dictionary = model.booking_offer(guide,i)
			var reason: String = "" if booked else offer.reason
			return "%s route · Guide pay %s%s" % ["Short" if item[2]==1 else "Long",cash(model.guide_pay(i)),"\n"+reason if not reason.is_empty() else ""],MUTED,12)

func tour_agreement_text(index: int) -> String:
	var key := str(index)
	if model.s.bookings.has(key):
		var remaining: int = model.street.SHIFT_SECONDS-int(model.s.street.seconds)
		return "Active · %s · %ds left" % [Content.ROUTES[int(model.s.bookings[key])][0],remaining]
	if model.s.street.expired_tours.has(key):
		return "Expired · %s" % Content.ROUTES[int(model.s.street.expired_tours[key])][0]
	var reason: String = model.tour_offer(index,0)
	return "Available" if reason.is_empty() else reason

func update_lease_controls() -> void:
	for entry in lease_controls:
		var info: Dictionary = StreetContent.TYPES[entry.kind]
		var quote: Dictionary = model.street.lease_quote(entry.kind)
		entry.button.text = purchase_text(entry.button,"Lease %s · %s" % [info.name,cash(quote.price)],quote)
		entry.base.text = "Base %s + %s repeat premium (%d earlier purchases). Blue Hour excluded." % [cash(quote.base),cash(quote.surcharge),quote.repeats]
		entry.sale.visible = quote.discount>0
		entry.sale.text = "Retiring-owner offer · today only: %d%% off (save %s)" % [StreetContent.LEASE_SALE_PERCENT,cash(quote.discount)]
		entry.cash.text = "Lease price: %s\nPaid from your shared money. No opening reserve." % cash(quote.price)
		entry.running.text = "Bare premises %s/min · with one bartender %s/min\nEstimated break-even %.1f house drinks/min before pool or manager income. Running costs exclude stock; break-even includes it. Shared traffic does not guarantee buyers.\nNeeds chapter 2 · %d reputation" % [cash(quote.overhead),cash(quote.running),quote.break_even,info.rep]
		entry.reason.text = quote.reason
		entry.reason.visible = not quote.enabled

func open_prestige() -> void:
	change_tab(3)
	prestige_open = true
	prestige_confirm = -1
	render()

func choose_season_theme(key: String) -> void:
	prestige_theme = key
	prestige_confirm = -1
	render(true)

func confirm_new_season(expected: int) -> void:
	if campaign_before_tutorial!=null or campaign_before_tuning!=null or event_game>=0: return
	var old_season := int(model.s.career.season)
	message = model.start_next_season(prestige_theme,expected)
	prestige_confirm = -1
	if int(model.s.career.season)!=old_season:
		prestige_open = false
		service_section = "team"
		team_page = "career"
		career_page = 0
		career_role = 4
		tab = 0
		drawer_open = true
		news_issue = {}
		seen_news = {}
		supplier_special_open = false
		offline_notice = 0
		show_tutorial_hint = false
	render()

func review_new_season() -> void:
	# Review is a read, and stale input may arrive after a live event has begun.
	if not Campaign.Prestige.quote(model.s).enabled or campaign_before_tuning!=null:
		update_prestige_controls()
		return
	prestige_confirm = int(model.s.career.season)
	render(true)

func update_prestige_controls() -> void:
	if not prestige_open or not drawer_open or tab!=3 or prestige_controls.is_empty(): return
	if not is_instance_valid(prestige_controls.get("action")): return
	var offer: Dictionary = Campaign.Prestige.quote(model.s)
	var reason: String = offer.reason
	if campaign_before_tuning!=null: reason = "Return to your main campaign before starting a season."
	var enabled := reason.is_empty()
	var status: String = "Prestige available · %d Legacy %s\nAwarded when you start the next season." % [offer.stars,"Star" if offer.stars==1 else "Stars"] if enabled else reason
	if not enabled and model.s.street.event.has("remaining") and model.s.phase=="plan":
		status += "\nEvent timers advance while venues trade."
	prestige_controls.status.text = status
	prestige_controls.status.add_theme_color_override("font_color",TEAL if enabled else PINK)
	prestige_controls.action.disabled = not enabled
	prestige_controls.action.tooltip_text = status
	prestige_controls.reward.text = "FAREWELL REWARD · %d Legacy Stars" % offer.stars
	prestige_controls.crew.text = "KEEP · %d colleagues, discovered talents, all paid service / audience / host training, guide training, Legacy Stars and career records." % offer.staff
	var challenge: Dictionary = Campaign.Prestige.challenge(model.s)
	prestige_controls.objectives.text = "\n".join(challenge.lines)+("\nObjective complete · +1 star at prestige" if challenge.complete else "\nFinish both goals for +1 star at prestige.") if not challenge.lines.is_empty() else "Relaxed season · no objective bonus."

func prestige_panel() -> void:
	var P = Campaign.Prestige
	var career: Dictionary = model.s.career
	var offer: Dictionary = P.quote(model.s)
	title("Your next big opening",GOLD)
	body("Season %d · %d Legacy Stars\n%s" % [career.season,career.stars,P.room_name(int(career.season))],TEAL,17)
	var challenge: Dictionary = P.challenge(model.s)
	body(challenge.name,GOLD,15)
	prestige_controls.objectives = body("",TEAL,13)
	body("NEXT FLAGSHIP · "+str(offer.room),GOLD,16)
	var preview := TextureRect.new()
	preview.texture = Art.texture("prestige-%d" % P.room(int(offer.next)))
	preview.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	preview.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	preview.custom_minimum_size = Vector2(0,184)
	column.add_child(preview)
	body("New architecture and a different counter layout. Renovations still earn capacity and equipment. Later Grand Lotus collections add their own floor inlays and honours.",MUTED,13)
	prestige_controls.reward = body("",GOLD,15)
	body("Complete the festival to unlock prestige and earn 1 star. Stars arrive when you start the next season.",WHITE,13)
	body("BONUS STARS · Optional",GOLD,14)
	body("+1 for all eight venues at stage 3 · +1 for both season objectives. You do not need every equipment upgrade. Repeating a festival cannot pay twice.",WHITE,13)
	body("CHOOSE YOUR NEXT SEASON",GOLD,14)
	for key in P.THEMES:
		var theme: Dictionary = P.THEMES[key]
		row_button(theme.name,choose_season_theme.bind(key),prestige_theme==key)
		if prestige_theme==key:
			body(theme.story,TEAL,13)
			body("Audience: %d%% local · %d%% tourist · %d%% nightlife" % theme.mix,MUTED,12)
			var next_objective: Dictionary = P.challenge({"career":{"season":offer.next,"theme":key,"stats":P.defaults().stats}})
			body("Next season objective · +1 star\n"+"\n".join(next_objective.lines) if not next_objective.lines.is_empty() else "Relaxed season · no objective bonus.",TEAL,12)
	prestige_controls.crew = body("",WHITE,14)
	body("START FRESH · Day 1, one stage-1 flagship, %s and twelve drinks. Venues, equipment, old cash, unpaid tips, local reputation, visits and contracts reset. Returning crew need normal paid contracts and free positions." % cash(offer.cash),WHITE,14)
	body("Your old street is archived before the new season is saved. AFK never starts a season for you.",MUTED,13)
	if prestige_confirm==int(career.season):
		body("Ready to leave this street? This starts a new run.",PINK,16)
	prestige_controls.status = body("",TEAL,14)
	prestige_controls.status.name = "PrestigeStatus"
	# Stable height keeps the action under the pointer as the countdown changes.
	prestige_controls.status.custom_minimum_size.y = 100
	if prestige_confirm==int(career.season):
		prestige_controls.action = row_button("Archive street & start season %d" % offer.next,confirm_new_season.bind(prestige_confirm),true)
		row_button("Keep this street",func(): prestige_confirm = -1; render(true))
	else:
		prestige_controls.action = row_button("Review & start a new season",review_new_season,true)
	prestige_controls.action.name = "PrestigeAction"
	body("LEGACY BENEFITS · bounded permanent upgrades",GOLD,14)
	for key in P.PERKS:
		var perk: Dictionary = P.PERKS[key]
		var quote: Dictionary = P.perk_offer(model.s,key)
		var buy := row_button("%s · %d/3 · %d stars" % [perk.name,quote.level,quote.price],func():
			message = P.buy_perk(model.s,key)
			commit(true))
		buy.disabled = not quote.enabled or campaign_before_tuning!=null
		body(perk.detail,MUTED,13)
		if not quote.enabled: body(quote.reason,MUTED,12)
	update_prestige_controls()
	if not career.history.is_empty():
		body("YOUR PREVIOUS STREETS",GOLD,14)
		for previous in career.history:
			body("Season %d · %s\n%d venues · %d drinks · day %d · %s\n%d Legacy Stars earned" % [previous.season,P.THEMES[previous.theme].name,previous.venues,previous.served,previous.day,cash(previous.cash),previous.stars],WHITE,13)

func empire_panel() -> void:
	if prestige_open:
		prestige_panel()
		return
	title("One bar to the whole soi")
	row_button("SEASONS · Legacy & a new flagship",open_prestige,model.s.street.festival)
	body("Season %d · %s · %d Legacy Stars" % [model.s.career.season,Campaign.Prestige.room_name(model.s.career.season),model.s.career.stars],TEAL,13)
	row_button("Money & costs",open_service_section.bind("finance"))
	marketing_panel()
	chapter_panel()
	for i in model.s.street.bars.size():
		var bar: Dictionary = model.s.street.bars[i]
		property_card(bar,i)
	body("AVAILABLE LEASES",GOLD,12)
	for kind in StreetContent.TYPES.size():
		var buy := row_button("",street_action.bind("buy",kind))
		buy.name = "Lease_"+str(kind)
		lease_controls.append({"kind":kind,"button":buy,"base":body("",MUTED,12),"sale":body("",TEAL,12),"cash":body("",WHITE,13),"running":body("",MUTED,12),"reason":body("",PINK,12)})
	update_lease_controls()

	row_button("Host Pattaya Kings Street Festival",street_action.bind("festival"))
	body("Needs stage 3 in all three bar types. A warned district boss event completes the first story arc.")
	body("Anong · %d trust / Neighbours · %d trust\nSafety %d / Permits %d" % [model.s.partner,model.s.trust,model.s.safety,model.s.license],WHITE,14)
	var repairs := "Repairs · "+cash(Campaign.CASH_ACTION_COSTS.repair)
	var paperwork := "Paperwork · "+cash(Campaign.CASH_ACTION_COSTS.paper)
	var maintenance := row_pair(repairs,do_action.bind("repair"),paperwork,do_action.bind("paper"))
	watch_purchase(maintenance[0],repairs,cash_offer.bind(Campaign.CASH_ACTION_COSTS.repair))
	watch_purchase(maintenance[1],paperwork,cash_offer.bind(Campaign.CASH_ACTION_COSTS.paper))
	body("Shared money %s · Outstanding %s" % [cash(model.s.cash),cash(model.s.debt)],GOLD,13)
	var repay := "Repay debt · up to ฿500"
	watch_purchase(row_button(repay,repay_debt),repay,func() -> Dictionary:
		return cash_offer(0,"No outstanding debt.") if model.s.debt<=0 else cash_offer(1))
	cash_button("Share festival dates · "+cash(Campaign.CASH_ACTION_COSTS.rival),do_action.bind("rival"),Campaign.CASH_ACTION_COSTS.rival)
	# Existing mining investments remain accessible without gating the street.
	if model.s.rig > 0:
		body("LEGACY RIG · OPTIONAL",GOLD,12)
		row_button("Rig: "+["Offline","Independent","Lantern contract"][int(model.s.contract)],do_action.bind("mine_switch"))
		cash_button("Service cooling · "+cash(Campaign.CASH_ACTION_COSTS.cool),do_action.bind("cool"),Campaign.CASH_ACTION_COSTS.cool)

func repay_debt() -> void:
	var amount := mini(500,mini(int(model.s.cash),int(model.s.debt)))
	if model.spend(amount,"Debt repayment"): model.s.debt -= amount
	message = "Repaid " + cash(amount)
	commit(true)

func select_bar(index: int) -> void:
	if model.s.phase != "plan" or index < 0 or index >= model.s.street.bars.size(): return
	model.s.street.selected = index
	team_page = ""
	team_member = -1
	tab = 0
	commit()

func click_shotgun(customer_id: int) -> void:
	if boot_menu or campaign_before_tutorial!=null or is_instance_valid(fight) or is_instance_valid(district): return
	if not model.street.economy.shotgun_status(model.street.selected(),customer_id).enabled: return
	message = model.street.action("shotgun",customer_id)
	city.play_shotgun(customer_id)
	save_state()

func street_action(id: String,index: int = 0, funded: bool = false, expected_price: int = -1) -> void:
	if afk_paused or not character_mode.is_empty(): return
	if campaign_before_tutorial != null:
		if tutorial_step>=TUTORIAL_ACTIONS.size() or id!=TUTORIAL_ACTIONS[tutorial_step]: return
		var bar: Dictionary = model.street.selected()
		var before := [bar.stock,bar.team.size(),bar.welcome_ready,model.s.street.served]
		message = model.street.action(id,index)
		if before!=[bar.stock,bar.team.size(),bar.welcome_ready,model.s.street.served]:
			tutorial_step += 1
			if id=="welcome": model.street.tick(35) # Let the opening orders become urgent.
			if id=="hire": model.street.tick(StreetContent.STAFF_SERVICE_SECONDS[0])
		render()
		return
	if id=="serve" and model.street.economy.action_status(model.street.selected(),id).needs_stock:
		open_fridge()
		return
	var sold_before := int(model.s.street.served)
	var selected: Dictionary = model.street.selected()
	var welcome_before := float(selected.welcome_ready)
	var fridge_before := City.fridge_tier(selected)
	message = model.street.fund_and_buy(id,index,expected_price) if funded else model.street.action(id,index)
	if id=="afk":
		if model.street.afk_enabled():
			reset_afk_window(int(Time.get_unix_time_from_system()))
			if android_afk != null: android_afk.request_permission()
		elif android_afk != null: android_afk.cancel()
	if id=="serve" and model.s.street.served>sold_before: service_animation = 0.7
	if (id=="serve" and model.s.street.served>sold_before) or (id in ["welcome","chat"] and float(selected.welcome_ready)>welcome_before):
		owner_pose = id
		owner_pose_left = 1.2
		owner_pose_bar = int(model.s.street.selected)
	var fridge_after := City.fridge_tier(selected)
	if fridge_after>fridge_before:
		message = "%s fridge · Level %d installed · +40 drink slots" % [selected.name,fridge_after]
	commit(true)
	if fridge_after>fridge_before and fridge_after==4: city.fridge_install_flash = 1.0

func cooldown_button(rect: Rect2, label: String, id: String) -> void:
	var button := at_button(root_ui,rect,"",street_action.bind(id),true)
	button.add_theme_font_size_override("font_size",13)
	button.add_theme_stylebox_override("disabled",box(DARK,EDGE.darkened(.5)))
	var fill := ColorRect.new()
	fill.color = Color(0.44,0.98,0.82,0.24)
	fill.position = Vector2(2,2)
	fill.size = Vector2(rect.size.x-4,rect.size.y-4)
	fill.mouse_filter = Control.MOUSE_FILTER_IGNORE
	button.add_child(fill)
	var caption := Label.new()
	caption.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	caption.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	caption.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	caption.add_theme_font_size_override("font_size",13)
	caption.add_theme_constant_override("line_spacing",0)
	caption.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	caption.mouse_filter = Control.MOUSE_FILTER_IGNORE
	button.add_child(caption)
	action_controls.append([button,fill,caption,label,id])

func update_action_controls() -> void:
	var bar: Dictionary = model.street.selected()
	var eco = model.street.economy
	var trading: bool = eco.is_trading(bar)
	var skipping: bool = is_instance_valid(skip_to_open) and model.street.can_skip()
	var reopening: bool = is_instance_valid(skip_to_open) and not bar.open and not bar.raided and bar.closed==0 and eco.scheduled(bar,int(model.s.street.minute))
	if is_instance_valid(skip_to_open):
		skip_to_open.visible = skipping or reopening
		var shortfall := maxi(0,ceili(eco.operating_rate(bar)/60.0)-int(model.s.cash))
		skip_to_open.text = "Skip to open" if skipping or not reopening else "Reopen bar" if shortfall==0 else "Reopen · need ฿%d more" % shortfall
		skip_to_open.disabled = not skipping and shortfall>0
		skip_to_open.tooltip_text = "Jump to the noon opening." if skipping else "Resume trading with your existing stock and team." if shortfall==0 else "Need ฿%d for the next operating charge. Service → Hours offers an owner-run recovery shift." % shortfall
	for entry in action_controls:
		if not is_instance_valid(entry[0]): continue
		entry[0].visible = not (skipping or reopening)
		if skipping or reopening: continue
		var state: Dictionary = eco.action_status(bar,entry[4])
		var practice_action: bool = campaign_before_tutorial == null or (tutorial_step<TUTORIAL_ACTIONS.size() and entry[4]==TUTORIAL_ACTIONS[tutorial_step])
		var stock_shortcut: bool = state.needs_stock and campaign_before_tutorial==null
		var needed := "Need "+str(StreetContent.DRINKS[state.short_drink].name) if stock_shortcut else ""
		var caption: String = entry[3]
		var no_seats: bool = entry[4]=="welcome" and bar.customers.size()>=eco.seats(bar)
		var bar_full: bool = no_seats and trading and campaign_before_tutorial==null
		var promoter_welcoming: bool = entry[4]=="welcome" and trading and eco.promoter_bonus(bar)>0
		if bar_full: caption = "Bar full"
		elif stock_shortcut: caption = "Restock fridge" if bar.stock==0 else needed
		elif entry[4]=="serve" and eco.automatic_service(bar): caption = "Auto-serve"
		entry[0].disabled = bar_full or not (state.enabled or stock_shortcut) or not practice_action
		entry[0].tooltip_text = "All seats are taken." if bar_full else state.reason+" Open the stock menu." if stock_shortcut else "Follow the current lesson." if not practice_action else "Ready" if state.enabled else state.reason
		if trading and practice_action and state.no_chat_target:
			entry[0].tooltip_text = "Chat helps a guest with 10s or less left to wait, once per visit."
		# Keep native button text for keyboard/accessibility; a child draws the caption over the fill.
		entry[0].text = caption if bar_full or stock_shortcut else entry[3]
		for color_name in ["font_color","font_disabled_color","font_hover_color","font_pressed_color","font_focus_color","font_hover_pressed_color"]:
			entry[0].add_theme_color_override(color_name,Color.TRANSPARENT)
		entry[1].size.x = (entry[0].size.x-4)*state.fill
		var has_demand: bool = not (no_seats or state.no_orders or state.no_chat_target)
		entry[1].color = Color(0.30,0.95,0.58,0.36) if has_demand else Color(0.65,0.65,0.65,0.15)
		var refilling: bool = state.remaining>0.000001 and trading and practice_action and not (
			state.no_orders or state.no_chat_target or state.needs_stock or bar_full or promoter_welcoming)
		var detail := "Ready" if state.enabled else "Unavailable"
		if not trading: detail = "Venue closed"
		elif bar_full: detail = "All seats taken"
		elif state.no_orders: detail = "Waiting for orders"
		elif state.no_chat_target: detail = "No guest needs chat"
		elif promoter_welcoming: detail = "Nida is welcoming"
		elif stock_shortcut: detail = "%d waiting · Open fridge" % state.waiting
		elif entry[4]=="serve" and state.waiting>0:
			detail = "%d order%s waiting" % [state.waiting,"" if state.waiting==1 else "s"]
			if refilling: detail = "%d waiting · %ds" % [state.waiting,ceili(state.remaining)]
		elif refilling: detail = "Refilling · %ds" % ceili(state.remaining)
		elif not state.enabled and entry[4]=="serve": detail = "Restock fridge"
		elif not practice_action: detail = "Practice step"
		entry[2].text = caption+"\n"+detail
		entry[2].modulate = DARK if not entry[0].disabled else WHITE if refilling else MUTED
	for button in stock_controls:
		if not is_instance_valid(button): continue
		var offer: Dictionary = eco.stock_offer(bar)
		button.text = purchase_text(button,"Buy %d drinks · %s" % [offer.quantity,cash(offer.price)],offer)
		if offer.enabled: button.tooltip_text = "Cash after purchase "+cash(offer.remaining_cash)

func open_fridge() -> void:
	service_section = ""
	tab = 0
	drawer_open = true
	upgrades_open = false
	fridge_open = true
	message = ""
	render()

func fridge_panel() -> void:
	var bar: Dictionary = model.street.selected()
	var eco = model.street.economy
	var needs: Array[int] = eco.fridge_needs(bar)
	if not needs.is_empty():
		body("NEEDED NOW",GOLD,14)
		for drink in needs:
			fridge_drink(bar,drink,true)
		var space := body("",GOLD,12)
		var space_note := func() -> String:
			var quote: Dictionary = eco.stock_offer(bar,false,needs[0])
			var missing := int(quote.quantity)-int(quote.room)
			space.visible = missing>0
			return "Return spare stock to free %d slots." % missing
		space.text = space_note.call()
		live_labels.append([space,space_note])
		fridge_divider("OTHER DRINKS" if needs.size()<eco.drink_count(bar) else "")
	for drink in eco.drink_count(bar):
		if drink not in needs: fridge_drink(bar,drink,false)
	var deal: Dictionary = model.street.supplier_deal_offer()
	if not deal.is_empty():
		var special := row_button("Bo’s special · save "+cash(deal.normal-deal.price),open_supplier_special)
		special.icon = UpgradeIcons.get_icon("supplier")
	if bar.stock==0 and model.s.cash<eco.pack_price(bar):
		row_button("Close & count tips",street_action.bind("close_and_count"))
		live_body(func() -> String: return eco.tips_text(bar)+"\nClose to pause costs, count earned tips and buy stock when affordable.",MUTED,12)
	if eco.emergency_stock_available(bar):
		var recovery := service_option("Bo's recovery delivery · 6 drinks",street_action.bind("emergency_stock"),"supplier",func() -> String:
			return "No upfront cash. Pay ฿14 per drink when it sells. Staff go off duty and Anong covers two minutes of overhead. Waiting orders stay.")
		recovery.name = "EmergencyStock"
	if bar.restock:
		body("Auto-restock on",TEAL,12)
	elif model.s.phase=="plan":
		var supplier := row_button("View auto-restock upgrade  ›",open_upgrades.bind(false,"Upgrade_supplier"))
		supplier.icon = UpgradeIcons.get_icon("supplier")

func fridge_divider(caption: String) -> void:
	var divider := HSeparator.new()
	var line := StyleBoxLine.new()
	line.color = GOLD
	line.thickness = 2
	divider.add_theme_stylebox_override("separator",line)
	column.add_child(divider)
	if not caption.is_empty(): body(caption,MUTED,12)

func fridge_drink(bar: Dictionary, drink: int, needed: bool) -> void:
	var eco = model.street.economy
	var item: Dictionary = StreetContent.DRINKS[drink]
	var card := PanelContainer.new()
	card.name = "Drink_"+item.id
	var frame := box(Color("#382830") if needed else Color("#2d2029"),GOLD if needed else EDGE)
	frame.content_margin_left = 10
	frame.content_margin_right = 10
	frame.content_margin_top = 7
	frame.content_margin_bottom = 7
	card.add_theme_stylebox_override("panel",frame)
	column.add_child(card)
	var stack := VBoxContainer.new()
	stack.add_theme_constant_override("separation",8)
	card.add_child(stack)
	var row := HBoxContainer.new()
	row.add_theme_constant_override("separation",10)
	stack.add_child(row)
	var icon := TextureRect.new()
	icon.texture = UpgradeIcons.get_drink_icon(item.id)
	icon.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	icon.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	icon.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	icon.custom_minimum_size = Vector2(40,40)
	icon.mouse_filter = Control.MOUSE_FILTER_IGNORE
	row.add_child(icon)
	var labels := VBoxContainer.new()
	labels.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	labels.alignment = BoxContainer.ALIGNMENT_CENTER
	labels.add_theme_constant_override("separation",0)
	row.add_child(labels)
	var drink_name := Label.new()
	drink_name.text = item.name
	drink_name.add_theme_font_size_override("font_size",15)
	drink_name.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	labels.add_child(drink_name)
	var count := Label.new()
	count.add_theme_font_size_override("font_size",13)
	count.add_theme_color_override("font_color",GOLD if needed else MUTED)
	labels.add_child(count)
	var actions := HBoxContainer.new()
	actions.add_theme_constant_override("separation",6)
	stack.add_child(actions)
	var buy := button("",street_action.bind("buy_drink",drink),needed)
	buy.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	buy.add_theme_font_size_override("font_size",13)
	buy.add_theme_color_override("font_disabled_color",MUTED)
	buy.add_theme_stylebox_override("disabled",button_box(Color("#231c25"),EDGE))
	actions.add_child(buy)
	var give_back := button("Return",street_action.bind("return_drink",drink))
	give_back.custom_minimum_size.x = 72
	give_back.add_theme_font_size_override("font_size",13)
	give_back.tooltip_text = "Return up to 3 paid drinks for half their purchase cost"
	actions.add_child(give_back)
	var info := button("?",func() -> void: show_service_help(item.name,fridge_drink_details(bar,drink)))
	info.custom_minimum_size.x = 44
	info.tooltip_text = "Show price, demand and margin for "+item.name
	actions.add_child(info)
	var refresh := func() -> String:
		var quote: Dictionary = eco.stock_offer(bar,false,drink)
		var on_hand: int = eco.stock_of(bar,drink)
		buy.text = purchase_text(buy,"Buy %d · %s" % [quote.quantity,cash(quote.price)],quote,true)
		if quote.enabled: buy.tooltip_text = "Cash after purchase "+cash(quote.remaining_cash)
		give_back.disabled = on_hand<=(int(bar.consignment) if drink==0 else 0)
		if needed: return "%d orders · %d stocked" % [eco.drink_orders(bar,drink),on_hand]
		return "%d in stock" % on_hand
	count.text = refresh.call()
	live_labels.append([count,refresh])

func fridge_drink_details(bar: Dictionary, drink: int) -> String:
	var eco = model.street.economy
	var id: String = StreetContent.DRINKS[drink].id
	var cost: int = eco.drink_cost(bar,drink)
	var selling: int = eco.price(bar,drink)
	var share: float = eco.drink_popularity(bar)[drink]
	var recent := int(bar.shift.drink_requests.get(id,0))+int(bar.last_shift.get("drink_requests",{}).get(id,0))
	var missed := int(bar.shift.drink_misses.get(id,0))+int(bar.last_shift.get("drink_misses",{}).get(id,0))
	var detail := "%s to buy · %s to sell\n+%s margin per sale\n\n%d%% expected popularity\n%d requested · %d missed in the last two shifts" % [cash(cost),cash(selling),cash(selling-cost),roundi(100.0*share),recent,missed]
	var hint: String = eco.drink_demand_hint(bar,drink,share)
	if not hint.is_empty(): detail += "\n"+hint
	var offer: Dictionary = eco.stock_offer(bar,false,drink)
	if not offer.enabled: detail += "\n\n"+offer.reason
	return detail

func live_body(value: Callable,tint: Color = MUTED,px: int = 15) -> void:
	var label := body(value.call(),tint,px)
	live_labels.append([label,value])

func chapter_panel() -> void:
	var chapter := int(model.s.street.chapter)
	body("CHAPTER %d · %s" % [mini(5,chapter+1),StreetContent.CHAPTERS[chapter][0]],GOLD,14)
	body(StreetContent.CHAPTERS[chapter][1],MUTED,13)

func next_goal_panel() -> void:
	var bar: Dictionary = model.street.selected()
	var eco = model.street.economy
	var card := PanelContainer.new()
	var style := box(Color("#30212d"),Color("#624b55"))
	style.content_margin_left = 12
	style.content_margin_right = 12
	style.content_margin_top = 9
	style.content_margin_bottom = 9
	card.add_theme_stylebox_override("panel",style)
	column.add_child(card)
	var previous := column
	column = VBoxContainer.new()
	column.add_theme_constant_override("separation",5)
	card.add_child(column)
	var goal_head := HBoxContainer.new()
	column.add_child(goal_head)
	var goal_title := Label.new()
	goal_title.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	goal_title.text_overrun_behavior = TextServer.OVERRUN_TRIM_ELLIPSIS
	goal_title.add_theme_font_size_override("font_size",17)
	goal_head.add_child(goal_title)
	var title_text := func() -> String:
		if not eco.is_trading(bar): return "Get ready for noon" if model.street.can_skip() else "Venue closed"
		return str(model.street.next_goal().title)
	goal_title.text = title_text.call()
	live_labels.append([goal_title,title_text])
	var info := button("?",func() -> void:
		if not eco.is_trading(bar):
			show_service_help("Before opening","Check Hours to clean or enable opening. Use Fridge to stock up.")
		else:
			var goal: Dictionary = model.street.next_goal()
			show_service_help(goal.title,goal.detail))
	info.custom_minimum_size = Vector2(44,44)
	info.tooltip_text = "Explain this goal"
	goal_head.add_child(info)
	live_body(func() -> String:
		if not eco.is_trading(bar): return "%d drinks · %s" % [bar.stock,"Cleaning" if bar.clean_remaining>0 else "Clean" if bar.dirt==0 else "Needs cleaning"]
		return str(model.street.next_goal().summary),MUTED,13)
	var button := row_button("",show_next_goal,true)
	button.name = "NextGoalButton"
	var caption := func() -> String:
		if not eco.is_trading(bar): return "Open Hours  ›"
		var goal: Dictionary = model.street.next_goal()
		var venue: Dictionary = model.s.street.bars[int(goal.venue)]
		match str(goal.focus):
			"serve":
				if eco.action_status(venue,"serve").needs_stock: return "Open Fridge  ›"
				if eco.pending(venue)>0: return "Go to Serve  ›"
				return "Back to the bar  ›" if venue.customers.size()>=eco.seats(venue) else "Go to Welcome  ›"
			"TEAM & PAYROLL": return "Open Team  ›"
			"Upgrade ·": return "View renovation  ›"
			"SUPPLIER AGREEMENT": return "View supplier  ›"
			"MANAGEMENT": return "View manager  ›"
			"PRESTIGE": return "Preview next season  ›"
		if str(goal.focus).begins_with("Buy "): return "Open Fridge  ›"
		return "Open Events  ›" if goal.tab==1 else "Open Empire  ›" if goal.tab==3 else "Back to the bar  ›"
	button.text = caption.call()
	live_labels.append([button,caption])
	column = previous

func show_next_goal() -> void:
	if not model.street.economy.is_trading(model.street.selected()):
		open_service_section("hours")
		return
	var goal: Dictionary = model.street.next_goal()
	model.s.street.selected = goal.venue
	if goal.focus=="PRESTIGE":
		open_prestige()
		return
	var upgrade_target: String = {"Upgrade ·":"Upgrade_renovate","SUPPLIER AGREEMENT":"Upgrade_supplier","MANAGEMENT":"Upgrade_manager"}.get(goal.focus,"")
	if not upgrade_target.is_empty():
		open_upgrades(false,upgrade_target)
		return
	if goal.focus=="TEAM & PAYROLL":
		open_service_section("team")
		return
	if str(goal.focus).begins_with("Buy ") or (goal.focus=="serve" and model.street.economy.action_status(model.street.selected(),"serve").needs_stock):
		open_fridge()
		return
	change_tab(goal.tab)
	if goal.focus=="serve":
		var target := "welcome" if model.street.economy.pending(model.street.selected())==0 else "serve"
		close_drawer()
		for entry in action_controls:
			if entry[4]==target: entry[0].grab_focus()
		return
	if goal.tab==0: close_drawer()

func upgrade_offers() -> Array[Dictionary]:
	var bar: Dictionary = model.street.selected()
	var eco = model.street.economy
	var offers: Array[Dictionary] = []
	for i in StreetContent.ACTION_UPGRADES.size():
		var item: Dictionary = StreetContent.ACTION_UPGRADES[i]
		var status: Dictionary = eco.action_upgrade_status(bar,i)
		if status.maxed: continue
		status.reason = "Needs venue stage 2." if not status.stage_ok else "Need %s more." % cash(status.shortfall) if not status.enabled else ""
		var help := "Shortens your Serve refill." if i==0 else "Shortens Welcome. Chat still takes 20s. Nida uses her own timer."
		offers.append(upgrade_offer(item.id,item.name,"%ds → %ds" % [status.current,status.next],help,"action_upgrade",i,status))
	if not bar.auto_serve:
		offers.append(upgrade_offer("auto","Auto-serve","Owner helps automatically","Staff serve first. Auto-serve helps the rush or fills in when no bartender is on duty.","auto_serve",0,eco.auto_serve_offer(bar)))
	if bar.type==1:
		if not bar.get("auto_host_drinks",false):
			offers.append(upgrade_offer("auto","Auto-host rounds","Find guest topic matches","Hosts stay in the room; the shared service queue pours real stock for paying guests.","auto_host_drinks",0,eco.auto_hosted_offer(bar)))
		if not bar.get("auto_bar_fine",false):
			offers.append(upgrade_offer("auto","Auto-accept bar fines","Automatic eligible bookings","Willing hosts only; real requests, budgets and booking space still apply. Hosts return after 30 seconds.","auto_bar_fine",0,eco.auto_bar_fine_offer(bar)))
		for i in bar.team.size():
			if bar.team[i].role!=1: continue
			var status: Dictionary = eco.host_training_offer(bar,i)
			if status.maxed: continue
			var level: int = status.level
			var caption := "+%.1f → +%.1f appeal" % [eco.host_appeal(bar.team[i]),StreetContent.HOST_APPEAL[level+1]*float(eco.talent(bar.team[i]).get("appeal",1.0))]
			caption += " · hosted %s" % cash(StreetContent.HOST_DRINK_PRICES[level+1])
			if StreetContent.HOSTS[int(bar.team[i].host)][2]: caption += " · %s fee" % cash(StreetContent.BAR_FINE_FEES[level+1])
			offers.append(upgrade_offer("audience","Train "+str(StreetContent.HOSTS[int(bar.team[i].host)][0]),caption,"More appeal competes for shared street customers; no guaranteed arrivals. Training stays after rehire.","train_host",i,status))
	for i in StreetContent.EQUIPMENT.size():
		var item: Dictionary = StreetContent.EQUIPMENT[i]
		if item.id=="training" or (item.id=="pool" and bar.type!=0): continue
		var status: Dictionary = eco.equipment_offer(bar,i)
		if status.maxed: continue
		var caption: String = EQUIPMENT_CAPTIONS[item.id]
		var name_text: String = item.name
		if (bar.type==0 or item.id=="sign") and StreetContent.BEER_CAPS.has(item.id): name_text += " · Level %d" % (int(bar.equipment[item.id])+1)
		if item.id=="sign": caption = "+2 appeal"+(" · street draw uses the best sign" if bar.type==0 and bar.equipment.sign>=1 else "")
		if item.id=="fridge": caption = "+40 stock room · colder-beer reputation"
		if item.id=="music":
			caption = "%ds → %ds between rounds" % [StreetContent.MUSIC_INTERVALS[bar.equipment.music],StreetContent.MUSIC_INTERVALS[bar.equipment.music+1]]
			if bar.equipment.music==1: name_text = "Better sound system"
		if item.id=="seating":
			var proposed := bar.duplicate()
			proposed.equipment = bar.equipment.duplicate()
			proposed.equipment.seating += 1
			caption = "%d → %d seats" % [eco.seats(bar),eco.seats(proposed)]
			if bar.equipment.seating==2: name_text = "Compact layout"
		offers.append(upgrade_offer(item.id,name_text,caption,item.help,"equipment",i,status))
	var club: Dictionary = eco.club_offer(bar)
	if club.level<3:
		var estimate: Dictionary = eco.club_forecast(bar)
		var help := "Members plan and budget for one extra round, up to three. After the final drink they leave or finish pool. Birthday visits still cap at three. Needs stock, service and local regulars. Estimated automatic net change: %+.2f baht/s; actual takings vary." % estimate.delta
		offers.append(upgrade_offer("club","Regulars Club · Level %d" % (club.level+1),"%d%% of new visitors · extra round" % club.chance,help,"regulars_club",0,club))
	var supplier: Dictionary = eco.supplier_offer(bar)
	if supplier.level<StreetContent.SUPPLIER_PRICES.size():
		var caption := "Unlock auto-restock" if supplier.level==0 else "%d drinks / %s" % [supplier.quantity,cash(supplier.pack)]
		offers.append(upgrade_offer("supplier","Supplier · Level %d" % (supplier.level+1),caption,"Bo buys paid packs of drinks you carry when orders come in and supplies are low. You need fridge space and cash for the pack. Later tiers lower the price per drink.","restock",0,supplier))
	var manager: Dictionary = eco.manager_offer(bar)
	if manager.level<StreetContent.MANAGER_PRICES.size():
		offers.append(upgrade_offer("manager","Manager · Level %d" % (manager.level+1),"+%d%% earned drink/pool margin" % manager.rate,"Earns only with real drink or paid-pool sales. Includes offline management; empty venues earn no bonus.","manager",0,manager))
	if bar.stage<3:
		var reason: String = eco.upgrade_reason(bar)
		var status := {"price":model.street.upgrade_cost(bar),"required":eco.upgrade_required_cash(bar),"enabled":reason.is_empty(),"reason":reason}
		offers.append(upgrade_offer("renovate","Renovate to stage %d" % (bar.stage+1),"More room & new upgrades","Pay the listed renovation price. Local customer milestones earn loyalty instead of blocking construction.","upgrade",0,status))
	for i in bar.team.size():
		var person: Dictionary = bar.team[i]
		if not int(person.role) in [0,2,3]: continue
		var audience: bool = person.role!=0
		var status: Dictionary = eco.training_offer(bar,i,audience)
		if status.maxed: continue
		var caption := "Attract more guests" if audience else "%ds → %ds per drink" % [eco.service_seconds(person),eco.service_seconds(person,int(status.level)+1)]
		var name_text: String = eco.staff_name(person,i)
		offers.append(upgrade_offer("audience" if audience else "training","Train "+name_text,caption,"Training stays with this worker when their contract expires.","train_audience" if audience else "train_staff",i,status))
	return offers

func upgrade_offer(icon: String, name_text: String, caption: String, help: String, action_id: String, index: int, status: Dictionary) -> Dictionary:
	status.merge(model.street.funded_offer(action_id,index),true)
	status.affordable = status.available>=status.required
	return {"icon":icon,"name":name_text,"caption":caption,"help":help,"action":action_id,"index":index,"status":status}

func sync_upgrade_badge(rebuild: bool = false) -> void:
	if not is_instance_valid(upgrade_badge): return
	var offers := upgrade_offers()
	var ready: Array[String] = []
	var budget_changed := false
	for offer in offers:
		var key := "%s/%d" % [offer.action,offer.index]
		if offer.status.enabled: ready.append(key)
		if rebuild and upgrade_quotes.has(key):
			if upgrade_quotes[key].affordable!=offer.status.affordable: budget_changed = true
			upgrade_quotes[key].merge(offer.status,true)
	var changed := upgrade_ready != ready
	upgrade_ready = ready
	upgrade_badge.visible = not ready.is_empty()
	upgrade_badge.text = str(ready.size())
	upgrade_badge.tooltip_text = "%d upgrades ready at this venue" % ready.size()
	if is_instance_valid(upgrades_entry):
		upgrades_entry.text = "Upgrades" if ready.is_empty() else "Upgrades\n%d ready" % ready.size()
	if rebuild and drawer_open and upgrades_open and (changed or (budget_changed and not upgrades_ready_only)): render(true)

func open_upgrades(ready_only: bool = false, focus: String = "") -> void:
	service_section = ""
	fridge_open = false
	tab = 0
	drawer_open = true
	upgrades_open = true
	upgrades_ready_only = ready_only
	render()
	if focus.is_empty(): return
	await get_tree().process_frame
	if not upgrades_open: return
	if focus=="Upgrade_renovate":
		var section := column.find_child("RenovationSection",true,false) as Control
		if section: scroll.scroll_vertical = maxi(0,int(section.position.y)-8)
		return
	var card := column.find_child(focus,true,false) as Control
	if card != null:
		var reason := column.find_child(focus+"_reason",true,false) as Control
		scroll.ensure_control_visible(reason if reason!=null and reason.visible else card)

func upgrades_panel() -> void:
	var offers := upgrade_offers()
	var bar: Dictionary = model.street.selected()
	var stage := int(bar.stage)
	loyalty_panel()
	body("Venue stage %d of 3 · %s" % [stage,bar.name],GOLD,13)
	var renovation: Dictionary = {}
	var visible_offers: Array[Dictionary] = []
	for offer in offers:
		if offer.action=="upgrade": renovation = offer
		elif not upgrades_ready_only or offer.status.enabled: visible_offers.append(offer)
	if not renovation.is_empty():
		if upgrades_ready_only:
			renovation_progress_panel(renovation,renovation.status.enabled)
		else:
			var link := row_button("",open_upgrades.bind(false,"Upgrade_renovate"))
			var caption := func() -> String:
				var quote: Dictionary = model.street.funded_offer("upgrade")
				return "Renovate to stage %d · %s  ›" % [stage+1,"Ready to buy" if quote.enabled else "Save "+cash(maxi(0,int(quote.required)-int(quote.available)))+" more"]
			link.text = caption.call()
			live_labels.append([link,caption])
	if not upgrades_ready_only:
		var completed: Array[String] = []
		for i in StreetContent.EQUIPMENT.size():
			var item: Dictionary = StreetContent.EQUIPMENT[i]
			if item.id=="training" or (item.id=="pool" and bar.type!=0): continue
			if model.street.economy.equipment_offer(bar,i).maxed: completed.append(item.name)
		if bar.stage==3: completed.append("Renovation")
		if bar.manager_level==3: completed.append("Manager")
		if bar.supplier_level==5: completed.append("Supplier")
		if not completed.is_empty(): body("Complete · "+", ".join(completed),TEAL,12)
	row_button("Show all" if upgrades_ready_only else "Ready only",open_upgrades.bind(not upgrades_ready_only))
	if offers.is_empty():
		body("All upgrades installed",MUTED,13)
		return
	visible_offers.sort_custom(func(a: Dictionary,b: Dictionary) -> bool:
		if a.status.enabled!=b.status.enabled: return a.status.enabled
		if a.status.price==b.status.price: return String(a.name).naturalnocasecmp_to(b.name)<0
		return a.status.price<b.status.price)
	if upgrades_ready_only:
		if visible_offers.is_empty() and (renovation.is_empty() or not renovation.status.enabled):
			body("No upgrades ready",MUTED,13)
		for offer in visible_offers: upgrade_card(offer)
		return
	var current := visible_offers.filter(func(offer: Dictionary) -> bool: return int(offer.status.get("required_stage",1))<=stage)
	upgrade_budget_groups(current)
	if renovation.is_empty(): return
	column.add_child(HSeparator.new())
	renovation_progress_panel(renovation,true)
	for future_stage in range(stage+1,4):
		var future := visible_offers.filter(func(offer: Dictionary) -> bool: return offer.status.get("required_stage",1)==future_stage)
		if future.is_empty(): continue
		body("STAGE %d UPGRADES" % future_stage,GOLD,13)
		upgrade_budget_groups(future)

func upgrade_budget_groups(offers: Array[Dictionary]) -> void:
	for affordable in [true,false]:
		var group := offers.filter(func(offer: Dictionary) -> bool: return offer.status.affordable==affordable)
		if group.is_empty(): continue
		body("Within budget" if affordable else "Need more cash",MUTED,12)
		for offer in group: upgrade_card(offer)

func renovation_progress_panel(offer: Dictionary, show_card: bool) -> void:
	var bar: Dictionary = model.street.selected()
	var section := VBoxContainer.new()
	section.name = "RenovationSection"
	column.add_child(section)
	var previous := column
	column = section
	body("RENOVATE TO STAGE %d" % (bar.stage+1),GOLD,13)
	var progress := body("",WHITE,13)
	progress.name = "RenovationProgress"
	var summary := func() -> String:
		var quote: Dictionary = model.street.funded_offer("upgrade")
		return "Shared money %s\nRenovation %s\n%s" % [cash(model.s.cash),cash(quote.price),"Ready to buy" if quote.enabled else "Need %s more" % cash(maxi(0,int(quote.required)-int(quote.available)))]
	progress.text = summary.call()
	live_labels.append([progress,summary])
	if show_card: upgrade_card(offer)
	else: row_button("View renovation  ›",open_upgrades.bind(false,"Upgrade_renovate"))
	column = previous

func loyalty_panel() -> void:
	var bar: Dictionary = model.street.selected()
	live_body(func() -> String:
		var rank: int = model.street.economy.loyalty_rank(bar)
		var goal: Dictionary = StreetContent.STAGE_GOALS[mini(rank,1)]
		return "LOYALTY · %s (+%d%% appeal)\n%d/%d happy · %d/%d regulars · %d/%d healthy shifts\nLoyalty earns appeal. It never blocks renovation." % [["New arrival","Known locally","Neighbourhood favourite"][rank],rank*5,mini(bar.happy,goal.happy),goal.happy,mini(bar.regulars,goal.regulars),goal.regulars,mini(bar.healthy,goal.healthy),goal.healthy],MUTED,12)

func funded_purchase(id: String, index: int, expected_price: int) -> void:
	street_action(id,index,true,expected_price)

func finance_panel() -> void:
	title("Money & costs")
	live_body(func() -> String: return "Shared money: %s" % cash(model.s.cash),WHITE,19)
	body("Every venue uses this account. Purchases need only their listed price.",MUTED,13)
	body("RUNNING COSTS",GOLD,14)
	for venue in model.s.street.bars:
		live_body(func() -> String:
			var eco = model.street.economy
			var running: bool = eco.is_trading(venue)
			return "%s · %s\n%s" % [venue.name,"฿%d / real min" % eco.operating_rate(venue) if running else "Paused while closed",eco.operating_description(venue) if venue.recovery==0 else "Anong covers premises costs; staff off duty."],WHITE,13)
	body("Charged gradually while trading. Off-duty staff earn no wages. Stock, contracts, upgrades and event fees are separate purchases.",MUTED,12)
	row_button("Close & count tips",street_action.bind("close_and_count"))
	body("RECENT MONEY IN / OUT",GOLD,14)
	live_body(func() -> String:
		var lines: Array[String] = []
		for entry in model.s.street.cashbook.slice(0,12):
			lines.append("%s%s · %s\nDay %d · %s · %s" % ["+" if entry.amount>0 else "−",cash(absi(int(entry.amount))),entry.reason,entry.day,"%02d:%02d" % [int(entry.minute)/60,int(entry.minute)%60],entry.venue])
		return "No transactions yet." if lines.is_empty() else "\n\n".join(lines),MUTED,12)

func marketing_panel() -> void:
	body("STREET MARKETING",GOLD,14)
	live_body(func() -> String: return "Shared money %s · marketing %d/10\nPotential street traffic %.1f/min (estimate before admission). One shared audience." % [cash(model.s.cash),model.s.street.marketing_level,model.street.economy.traffic_rate()],WHITE,13)
	var quote: Dictionary = model.street.marketing_offer()
	if quote.level==10:
		body("Street marketing complete",TEAL,13)
		return
	var caption := "Marketing %d · +%d visitors/min · %s" % [quote.level+1,quote.traffic,cash(quote.price)]
	watch_purchase(row_button(caption,func() -> void:
		message = model.street.buy_marketing()
		commit(true)),caption,model.street.marketing_offer)
	live_body(func() -> String: return model.street.marketing_offer().reason,MUTED,12)
	body("Potential visitors, not guaranteed sales. Check seating, service and stock before advertising.",MUTED,12)
	for venue in model.s.street.bars:
		live_body(func() -> String:
			var before: Dictionary = model.street.economy.forecast(venue)
			var after: Dictionary = model.street.economy.forecast(venue,false,-1,-1,0,false,{},float(model.street.marketing_offer().traffic))
			return "%s · estimated demand %.1f → %.1f drinks/min\nAutomatic net %s → %s/min\n%s" % [venue.name,before.demand,after.demand,cash(before.net),cash(after.net),after.reason],MUTED,12)

func upgrade_card(offer: Dictionary) -> void:
	var status: Dictionary = offer.status
	var key := "%s/%d" % [offer.action,offer.index]
	upgrade_quotes[key] = status
	var row := HBoxContainer.new()
	row.add_theme_constant_override("separation",6)
	column.add_child(row)
	var caption := "%s · %s" % [offer.caption,cash(status.price)]
	var purchase := button("%s\n%s" % [offer.name,caption],funded_purchase.bind(offer.action,offer.index,int(status.price)))
	purchase.name = "Upgrade_"+offer.icon if not offer.action.begins_with("train_") else "Upgrade_%s_%d" % [offer.icon,offer.index]
	if offer.action in ["auto_bar_fine","auto_host_drinks"]: purchase.name = "Upgrade_"+offer.action
	purchase.icon = UpgradeIcons.get_icon(offer.icon)
	purchase.alignment = HORIZONTAL_ALIGNMENT_LEFT
	purchase.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	purchase.custom_minimum_size.y = 50
	purchase.add_theme_font_size_override("font_size",13)
	purchase.add_theme_constant_override("h_separation",10)
	purchase.add_theme_stylebox_override("normal",button_box(Color("#252b31"),TEAL.darkened(.45)))
	purchase.add_theme_stylebox_override("disabled",button_box(DARK,EDGE.darkened(.35)))
	purchase.add_theme_color_override("font_disabled_color",MUTED)
	row.add_child(purchase)
	watch_purchase(purchase,purchase.text,func() -> Dictionary: return status)
	if offer.action!="upgrade":
		var blocker := body("",GOLD,12)
		blocker.name = purchase.name+"_reason"
		var explain := func() -> String:
			blocker.visible = not status.enabled and not str(status.reason).is_empty()
			return status.reason
		blocker.text = explain.call()
		live_labels.append([blocker,explain])
	inline_detail(row,key,offer.name,func() -> String: return offer.help+"\n\n"+model.street.economy.upgrade_impact(model.street.selected(),offer.action,offer.index),12,false)

func street_panel() -> void:
	var bar: Dictionary = model.street.selected()
	var eco = model.street.economy
	if not service_section.is_empty():
		match service_section:
			"team": service_team(bar)
			"reports": service_reports(bar)
			"finance": finance_panel()
			"hours": service_hours(bar)
		return
	next_goal_panel()
	if not eco.is_trading(bar) and not model.street.can_skip() and not bar.open:
		var enable := row_button("Enable opening",street_action.bind("open"),true)
		watch_purchase(enable,"Enable opening",func() -> Dictionary: return venue_cash_offer(bar,ceili(eco.operating_rate(bar)/60.0)))
	service_tiles("Fridge","fridge",open_fridge,"Team","manager",open_service_section.bind("team"))
	if model.s.phase=="plan":
		var row := service_tiles("Upgrades","upgrades",open_upgrades,"Reports","menu",open_service_section.bind("reports"))
		upgrades_entry = row[0]
		upgrades_entry.name = "OpenUpgrades"
		sync_upgrade_badge()
		service_tiles("Hours","clock",open_service_section.bind("hours"),"Events","screen",change_tab.bind(1))
	else:
		service_tiles("Reports","menu",open_service_section.bind("reports"),"Hours","clock",open_service_section.bind("hours"))

func service_tiles(left: String, left_icon: String, left_action: Callable, right: String, right_icon: String, right_action: Callable) -> Array[Button]:
	var row := HBoxContainer.new()
	row.add_theme_constant_override("separation",8)
	column.add_child(row)
	var buttons: Array[Button] = []
	for item in [[left,left_icon,left_action],[right,right_icon,right_action]]:
		var tile := button(item[0],item[2])
		tile.icon = UpgradeIcons.get_icon(item[1])
		tile.custom_minimum_size.y = 54
		tile.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		row.add_child(tile)
		buttons.append(tile)
	return buttons

func show_service_help(heading: String, detail: String) -> void:
	close_service_help()
	service_help_panel = pane(drawer,Rect2(380,44,352,366),Color("#30212d"),GOLD)
	service_help_panel.z_index = 4
	var heading_label := abs_text(service_help_panel,Rect2(16,10,320,48),heading,17,GOLD)
	heading_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	update_drawer_navigation()
	var help_scroll := ScrollContainer.new()
	help_scroll.name = "HelpScroll"
	help_scroll.position = Vector2(16,72)
	help_scroll.size = Vector2(320,278)
	help_scroll.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	service_help_panel.add_child(help_scroll)
	var copy := Label.new()
	copy.text = detail
	copy.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	copy.add_theme_font_size_override("font_size",15)
	copy.add_theme_color_override("font_color",WHITE)
	help_scroll.add_child(copy)
	copy.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	copy.vertical_alignment = VERTICAL_ALIGNMENT_TOP
	service_help_panel.create_tween().tween_property(service_help_panel,"position:x",14.0,.18).set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_OUT)

func show_update_detail(detail: String) -> void:
	# Navigation only: opening a longer message never advances or saves the model.
	drawer_open = true
	tab = 0
	service_section = ""
	fridge_open = false
	upgrades_open = false
	render()
	show_service_help("Street update",detail)

func close_service_help() -> void:
	if is_instance_valid(service_help_panel):
		service_help_panel.hide()
		service_help_panel.queue_free()
	service_help_panel = null
	update_drawer_navigation()

func service_subview_open() -> bool:
	return tab==0 and (fridge_open or upgrades_open or not service_section.is_empty())

func update_drawer_navigation() -> void:
	if not is_instance_valid(drawer_close_button): return
	var help_open := is_instance_valid(service_help_panel)
	var subview := service_subview_open() or prestige_open
	var guide_detail := tab==2 and guide>=0
	var team_detail := tab==0 and service_section=="team" and not team_page.is_empty()
	drawer_close_button.text = "Back" if help_open or subview or guide_detail else "×"
	drawer_close_button.tooltip_text = "Back to the service view" if help_open else "Back to Team" if team_detail else "Back to Service" if subview else "Back to tour guides" if guide_detail else "Close drawer"
	drawer_close_button.visible = help_open or subview or model.s.phase=="plan"

func close_drawer_layer() -> void:
	if is_instance_valid(service_help_panel): close_service_help()
	elif prestige_open: change_tab(3)
	elif tab==0 and service_section=="team" and not team_page.is_empty(): open_service_section("team")
	elif service_subview_open(): change_tab(0)
	elif tab==2 and guide>=0: change_tab(2)
	else: close_drawer()

func service_option(label: String, action: Callable, icon: String, help: Callable) -> Button:
	var row := HBoxContainer.new()
	row.add_theme_constant_override("separation",6)
	column.add_child(row)
	var choice := button(label,action)
	choice.icon = UpgradeIcons.get_icon(icon)
	choice.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	row.add_child(choice)
	var info := button("?",func() -> void: show_service_help(label,help.call()))
	info.custom_minimum_size.x = 44
	info.tooltip_text = "Explain "+label
	row.add_child(info)
	return choice

func service_hours(bar: Dictionary) -> void:
	var eco = model.street.economy
	live_body(func() -> String: return eco.status(bar),TEAL,15)
	live_body(func() -> String: return eco.peak_status(bar),MUTED,12)
	if not eco.is_trading(bar):
		body("PREP FOR OPENING",GOLD,14)
		live_body(func() -> String: return "%d%% clean · %s" % [100-int(bar.dirt),"Cleaning: %ds" % bar.clean_remaining if bar.clean_remaining>0 else "Ready" if bar.dirt==0 else "Needs cleaning"],TEAL,13)
		if bar.dirt>0 and bar.clean_remaining==0: row_button("Clean venue · 15 seconds",street_action.bind("clean"))
		if model.street.can_skip():
			if int(model.s.street.night_prep.remaining)>0:
				live_body(func() -> String: return model.street.night_prep_text(),TEAL,13)
				row_button("Stay here · cancel jump",street_action.bind("stay"))
			elif model.s.street.night_prep.cancelled:
				body("Auto-open paused for tonight.",TEAL,13)
			for venue in model.s.street.bars:
				live_body(func() -> String: return "%s · %s · stock %d/%d" % [venue.name,"clean" if venue.dirt==0 else "needs cleaning",venue.stock,model.street.capacity(venue)],MUTED,12)
	if model.s.phase=="plan" and eco.is_trading(bar):
		row_button("Open managed shift",begin)
	if not bar.raided and (bar.late_open or model.s.street.minute>=StreetContent.OPEN_MINUTE or model.s.street.minute<StreetContent.CLOSE_MINUTE):
		live_body(func() -> String: return "Heat %d · Raid chance %.1f%% each 15 late minutes\nPossible fine %s · closed until noon if raided" % [model.s.heat,model.street.raid_chance(),cash(StreetContent.RAID_FINE_PER_STAGE*int(bar.stage))],PINK,12)
		row_button("Cancel late opening tonight" if bar.late_open else "Stay open until 3am tonight",street_action.bind("late"))
	if bar.open:
		row_button("Close & count tips",street_action.bind("close_and_count"))
	else:
		var enable := row_button("Enable opening",street_action.bind("open"))
		watch_purchase(enable,"Enable opening",func() -> Dictionary: return venue_cash_offer(bar,ceili(eco.operating_rate(bar)/60.0)))
	if not bar.open:
		if eco.pending_tips(bar)>0: row_button("Close & count tips",street_action.bind("close_and_count"))
		body(bar.close_reason,PINK,13)
		row_button("Owner-run recovery shift",street_action.bind("recovery"))

func service_reports(bar: Dictionary) -> void:
	var eco = model.street.economy
	row_button("Money & costs",open_service_section.bind("finance"))
	live_body(func() -> String:
		var view: Dictionary = eco.forecast(bar)
		return "Forecast/min · %.1f drinks wanted · %.1f auto-served\nCosts %s · Break-even %.1f drinks" % [view.demand,view.service,cash(view.costs),view.break_even],MUTED,13)
	if bar.club_level>0:
		live_body(func() -> String: return "Regulars Club %d/3 · %d%% of new guests plan an extra round (max 3)" % [bar.club_level,StreetContent.CLUB_CHANCE[bar.club_level]],TEAL,12)
	body("YOUR PROFIT CYCLE",TEAL,14)
	live_body(func() -> String:
		var view: Dictionary = eco.business_summary(bar)
		return "%s (%ds) · customer profit %s/min\nManager income %s/min (separate)\n%d arrivals · %d orders · %d sales · %d completed visits\nNow: %d waiting · %d drinking · %d finishing\n%s" % [view.sample,view.sample_seconds,cash(view.profit_per_minute),cash(view.manager_per_minute),view.arrivals,view.orders,view.sales,view.completed,view.waiting,view.drinking,view.finishing,view.reason],WHITE,13)
	row_button("Hide visit plans" if visit_plans_open else "Show visit plans",func() -> void:
		visit_plans_open = not visit_plans_open
		render(true))
	if visit_plans_open: live_body(func() -> String: return eco.visit_lines(bar),MUTED,12)
	live_body(func() -> String: return "Next business report in %ds of trading" % (model.street.SHIFT_SECONDS-int(model.s.street.seconds)),MUTED,12)
	if bar.equipment.pool>0:
		body("POOL · ฿50 PER GAME",GOLD,14)
		live_body(func() -> String:
			var timers := []
			for game in bar.games: timers.append("Table %d: %ds (%s)" % [int(game.get("table",0))+1,game.remaining,"free" if game.fee==0 else "paid"])
			return "%d/%d tables busy · %d waiting\n%s\n%d games · %s pool income · %d free games" % [bar.games.size(),bar.equipment.pool,eco.pool_queue(bar).size(),", ".join(timers),bar.pool_games,cash(bar.pool_income),bar.free_games],WHITE,13)
	if bar.type==2:
		live_body(func() -> String: return "Performance: %s · dancers attract; bartenders serve." % ("on stage" if int(model.s.street.seconds) in range(40,80) else "next set at 40s into each shift"),TEAL,13)
	body("NIGHTLY TIPS",GOLD,14)
	live_body(func() -> String: return eco.tips_text(bar),TEAL,13)
	shift_report(bar)

func service_team(bar: Dictionary) -> void:
	var eco = model.street.economy
	match team_page:
		"career":
			career_roster_panel(bar)
			return
		"hire":
			team_hiring(bar)
			return
		"hosts":
			if bar.type==1:
				host_settings_panel(bar)
				return
		"member":
			if team_member>=0 and team_member<bar.team.size():
				team_member_panel(bar,team_member)
				return
	column.add_theme_constant_override("separation",5)
	if not model.s.career.roster.is_empty():
		row_button("Career roster · %d returning crew  ›" % model.s.career.roster.size(),open_team_page.bind("career"),true)
	var floor_staff: int = eco.floor_staff(bar)
	var limit: int = model.street.staff_limit(bar)
	body("FLOOR STAFF · %d/%d" % [floor_staff,limit],GOLD,13)
	for i in bar.team.size():
		if bar.team[i].role!=3: team_roster_row(bar,i)
	if floor_staff<limit:
		row_button("Hire floor staff  ›",open_team_page.bind("hire"),floor_staff==0)
	body("FRONTAGE PROMOTER",GOLD,13)
	var nida_index: int = eco.promoter_index(bar)
	if nida_index<0:
		var nida := service_option("Hire Nida · ฿1,200",street_action.bind("hire",3),"audience",func() -> String:
			var forecast: Dictionary = eco.promoter_forecast(bar)
			var active: Dictionary = eco.promoter_forecast(bar,true)
			return "Nida welcomes guests. No hourly wage.\n\nEstimated arrivals: %.1f → %.1f/min\nUnattended net: %s → %s/min\nWith you serving: %s → %s/min" % [forecast.before.arrivals,forecast.after.arrivals,cash(forecast.before.net),cash(forecast.after.net),cash(active.before.net),cash(active.after.net)])
		nida.icon = Art.texture("portrait-nida")
		nida.add_theme_constant_override("icon_max_width",28)
		watch_purchase(nida,nida.text,eco.hire_offer.bind(bar,3))
	else:
		team_roster_row(bar,nida_index)
		if not eco.contracted(bar.team[nida_index]): team_rehire(bar,nida_index,"Nida")
	if bar.auto_serve:
		var auto_button := row_button("Auto-serve · "+("On" if bar.auto_serve_on else "Off"),street_action.bind("auto_serve"))
		auto_button.icon = UpgradeIcons.get_icon("auto")
		auto_button.tooltip_text = eco.auto_serve_status(bar)
	if bar.type==1:
		row_button("Host settings  ›",open_team_page.bind("hosts"))

func career_roster_panel(bar: Dictionary) -> void:
	var eco = model.street.economy
	title("Your returning crew",GOLD)
	body("Paid training stays with each person. Assign them here at the normal ten-day contract price; no random roll and no retraining bill.",WHITE,13)
	var roles := OptionButton.new()
	roles.name = "CareerRoleFilter"
	roles.custom_minimum_size = Vector2(0,44)
	roles.add_theme_font_size_override("font_size",15)
	for role in [4,0,1,2,3]: roles.add_item("All roles" if role==4 else str(StreetContent.ROLE_NAMES[role]),role)
	roles.select(0 if career_role==4 else career_role+1)
	roles.item_selected.connect(func(index: int): career_role = roles.get_item_id(index); career_page = 0; render())
	column.add_child(roles)
	var entries: Array = model.s.career.roster.filter(func(p: Dictionary) -> bool: return career_role==4 or p.role==career_role)
	career_page = clampi(career_page,0,maxi(0,(entries.size()-1)/8))
	body("%d colleagues · page %d/%d" % [entries.size(),career_page+1,maxi(1,ceili(entries.size()/8.0))],TEAL,13)
	for entry in entries.slice(career_page*8,career_page*8+8):
		var label := "%s · %s\nService %d · Audience %d · Hosting %d\nContract %s" % [entry.name,StreetContent.ROLE_NAMES[int(entry.role)],entry.training,entry.audience_training,entry.host_training,cash(eco.contract_cost(int(entry.role)))]
		var hire := row_button(label,street_action.bind("hire_career",int(entry.id)))
		hire.name = "CareerHire_%d" % entry.id
		watch_purchase(hire,label,eco.career_offer.bind(bar,int(entry.id)))
		if entry.role==0: body("Serves every %ds when on duty." % eco.service_seconds(entry),MUTED,12)
	if career_page>0: row_button("‹ Previous crew",func(): career_page -= 1; render())
	if (career_page+1)*8<entries.size(): row_button("More crew ›",func(): career_page += 1; render())
	if entries.is_empty(): body("No unassigned colleagues in this role. Your active team is in Team.",MUTED,14)

func team_hiring(bar: Dictionary) -> void:
	var eco = model.street.economy
	if eco.floor_staff(bar)>=model.street.staff_limit(bar):
		body("All floor positions filled.",GOLD,13)
		return
	for role in 3:
		if role>0 and role!=bar.type: continue
		var role_name: String = StreetContent.ROLE_NAMES[role].to_lower()
		var caption := "Hire %s · %s" % [role_name,cash(eco.contract_cost(role))]
		var hire := service_option(caption,street_action.bind("hire",role),"manager",func() -> String:
			var impact := "Regular crew serves every 25s. Discoveries can be faster or earn more tips." if role==0 else "Attracts visitors without serving drinks."
			return "%s\n\n10-day contract · ฿%d/min on duty. %s" % [eco.hiring_help(role),StreetContent.ROLE_WAGES[role],impact])
		watch_purchase(hire,caption,eco.hire_offer.bind(bar,role))

func team_roster_row(bar: Dictionary, i: int) -> void:
	var eco = model.street.economy
	var person: Dictionary = bar.team[i]
	var name_text: String = eco.staff_name(person,i)
	var caption := func() -> String:
		var duty := "On duty" if person.on else "Off duty"
		if i in bar.away and person.on: duty = "Away"
		if not eco.contracted(person): duty = "Expired"
		return "%s · %s  ›" % [name_text,duty]
	var card := row_button(caption.call(),open_team_page.bind("member",i))
	card.name = "TeamMember_%d" % i
	card.icon = Art.texture("portrait-"+Art.worker_id(bar,i))
	card.expand_icon = true
	card.add_theme_constant_override("icon_max_width",34)
	card.alignment = HORIZONTAL_ALIGNMENT_LEFT
	live_labels.append([card,caption])

func team_rehire(bar: Dictionary, i: int, name_text: String) -> void:
	var eco = model.street.economy
	var price: int = eco.contract_cost(int(bar.team[i].role))
	var caption := "Rehire %s · %s" % [name_text,cash(price)]
	var renew: Button
	if bar.team[i].role==3:
		renew = service_option(caption,street_action.bind("rehire",i),"audience",func() -> String:
			var offer: Dictionary = eco.rehire_offer(bar,i)
			return "Keep %s for payroll and one delivery. %s" % [cash(offer.reserve),offer.reason] if offer.reserve>0 else offer.reason)
	else:
		renew = row_button(caption,street_action.bind("rehire",i))
	watch_purchase(renew,caption,eco.rehire_offer.bind(bar,i))

func team_member_panel(bar: Dictionary, i: int) -> void:
	var eco = model.street.economy
	var person: Dictionary = bar.team[i]
	var name_text: String = eco.staff_name(person,i)
	var role: int = person.role
	var detail: String = StreetContent.ROLE_NAMES[role]
	if person.get("identity","")=="gabby":
		detail += " · +฿%d tip per drink served" % StreetContent.GABBY_TIP_PER_DRINK
	if role==1:
		detail += " · +%.1f appeal" % eco.host_appeal(person)
		detail += " · "+(cash(eco.host_fee(person))+" bar fine" if StreetContent.HOSTS[int(person.host)][2] else "Hosted drinks only")
	character_card(Art.worker_id(bar,i),name_text,detail)
	if not eco.talent(person).is_empty(): body(eco.talent_description(person),TEAL,12)
	var audience_level := int(person.get("audience_training",0))
	var level := int(person.get("host_training",0)) if role==1 else audience_level if role in [2,3] else int(person.get("training",0))
	var limit: int = eco.training_limit(bar) if role==0 else 2
	live_body(func() -> String:
		var remaining := int(person.get("contract_left",StreetContent.STAFF_CONTRACT_MINUTES))
		var term := "%dd %dh %dm left" % [remaining/1440,remaining%1440/60,remaining%60] if remaining>0 else "Contract expired"
		return "%s · Training %d/%d" % [term,level,limit],GOLD,13)
	if not eco.contracted(person):
		team_rehire(bar,i,name_text)
		team_exit_controls(bar,i)
		return
	match role:
		0:
			live_body(func() -> String: return "%s · %ds per order · %d served" % [eco.staff_status(bar,person).text,eco.service_seconds(person),int(person.get("drinks_served",0))],TEAL,13)
			if level<limit:
				var offer: Dictionary = eco.training_offer(bar,i,false)
				var caption := "Train · %s · %ds per order" % [cash(offer.price),eco.service_seconds(person,int(offer.level)+1)]
				var train := row_button(caption,street_action.bind("train_staff",i))
				train.icon = UpgradeIcons.get_icon("training")
				watch_purchase(train,caption,eco.training_offer.bind(bar,i,false))
		1:
			host_member_controls(bar,i)
		2,3:
			body("Attraction +%.1f · replaces Welcome" % StreetContent.PROMOTER_BONUS[audience_level] if role==3 else "Attraction ×%.2f" % (StreetContent.DANCER_TRAINING[audience_level]*float(eco.talent(person).get("appeal",1.0))),MUTED,13)
			if audience_level<limit:
				var caption := "Train · %s · Stage %d" % [cash(StreetContent.AUDIENCE_TRAINING_COST*(audience_level+1)),audience_level+2]
				var train := row_button(caption,street_action.bind("train_audience",i))
				train.icon = UpgradeIcons.get_icon("audience")
				watch_purchase(train,caption,eco.training_offer.bind(bar,i,true))
	row_button("Go off duty" if person.on else "Go on duty",street_action.bind("rota",i))
	if bar.type>0 and role!=3 and eco.talent(person).is_empty() and person.get("identity","")!="gabby" and not (role==1 and int(person.host)==StreetContent.DAISY_HOST):
		var next_role: String = StreetContent.ROLE_NAMES[int(bar.type) if role==0 else 0].to_lower()
		var caption := "Switch to %s · %s" % [next_role,cash(eco.role_change_fee(bar,i))]
		watch_purchase(row_button(caption,street_action.bind("role",i)),caption,func() -> Dictionary:
			var reason: String = "Wait until this team member returns or finishes hosting." if i in bar.away or not eco.hosted_round(bar,i).is_empty() else ""
			return cash_offer(eco.role_change_required_cash(bar,i),reason))

	team_exit_controls(bar,i)

func team_exit_controls(bar: Dictionary, i: int) -> void:
	var eco = model.street.economy
	var person: Dictionary = bar.team[i]
	var role: int = person.role
	if role!=3:
		var end := row_button("",func() -> void:
			message = eco.end_contract(bar,i,person)
			team_page = "roster"
			team_member = -1
			commit(true))
		end.name = "EndContract"
		var update_exit := func() -> String:
			var offer: Dictionary = eco.end_contract_offer(bar,i)
			end.disabled = not offer.enabled
			end.tooltip_text = offer.reason
			return "End contract · refund "+cash(offer.refund)
		end.text = update_exit.call()
		live_labels.append([end,update_exit])
		live_body(func() -> String:
			var offer: Dictionary = eco.end_contract_offer(bar,i)
			return "%.1f%% of the term remains. Refund = paid contract × unused term × 80%%, rounded down. Training is not refunded. Ending frees the slot; the next hire is random. Named staff keep their training if rediscovered." % (100.0*offer.remaining/StreetContent.STAFF_CONTRACT_MINUTES),MUTED,12)

func shift_report(bar: Dictionary) -> void:
	if bar.last_shift.is_empty(): return
	var report: Dictionary = bar.last_shift
	body("LAST SHIFT",GOLD,14)
	if int(report.get("hosted_drinks",0))>0: body("Hosted rounds: %d · %s · %d topic matches (included in sales/revenue)" % [report.hosted_drinks,cash(report.hosted_income),report.hosted_matches],TEAL,13)
	if int(report.get("bar_fines",0))>0: body("Bar fines: %d accepted · %s (included in revenue)" % [report.bar_fines,cash(report.bar_fine_income)],TEAL,13)
	body("%d arrivals · %d orders · %d drinks sold\nRevenue %s · inventory %s · operating %s · promotions %s · fines %s · commission %s\nManager income %s (included in revenue)\nNet %s\nLost: full %d · slow %d · out of stock %d\n%s" % [report.arrivals,report.orders,report.sales,cash(report.revenue),cash(report.stock_cost),cash(report.operating),cash(report.promo_cost),cash(report.get("fines",0)),cash(report.get("commission",0)),cash(report.get("manager_income",0)),cash(report.net),report.lost_full,report.lost_service,report.lost_stock,report.reason],WHITE,13)

func celebration_title(info: Dictionary) -> String:
	if info.active: return info.name
	return "%s: %s" % ["Tomorrow" if info.days_left==1 else "Today",info.name]

func celebration_details(info: Dictionary, compact: bool) -> void:
	var story_copy: String = model.street.Economy.celebration_story(int(info.day))
	var effects := "+40% shared street traffic and extra Blue Hour appeal. One extra planned round, up to 3 if budgets allow. Drinking takes 26/19/14/11/8s by music tier, including the final round. Visitors wait 10s longer for orders. Traffic boosts cap at 2.4× normal. Normal prices, pool fees and wages still apply."
	if StreetContent.OPENING_NIGHTS.has(int(info.day)):
		var opening: Dictionary = StreetContent.OPENING_NIGHTS[int(info.day)]
		effects = "+%d%% shared traffic, extra Blue Hour appeal and one extra planned round (maximum three). Drinks finish %d%% faster. Normal prices, wages and stock apply. Day seven remains the big party." % [roundi((opening.traffic-1.0)*100),roundi((1.0-opening.orders)*100)]
	var prep := "Prepare: clean the bar, fill the fridge, check staff contracts and leave room for deliveries. Serve the queue or use Chat before advertising harder. No entry fee or paid preparation; offline time cannot use up the party."
	if compact:
		var heading := body(celebration_title(info),PINK,18)
		event_detail(heading,info.name,func() -> String: return story_copy+"\n\n"+effects+"\n\n"+prep)
	else:
		title(celebration_title(info),PINK)
	var timing := ("Live until 10pm" if info.active else "6pm–10pm") if StreetContent.OPENING_NIGHTS.has(int(info.day)) else "Live until 1am" if info.active else "Opens at noon"
	body("Free · Blue Hour · "+timing,GOLD,13 if compact else 14)
	if not compact:
		body(story_copy,WHITE,14)
		body(effects,MUTED,13)
		body(prep,WHITE,13)

func celebration_panel(compact: bool = false) -> void:
	var info: Dictionary = model.street.celebration_info()
	if info.active or info.days_left<=1: celebration_details(info,compact)
	var report: Dictionary = model.s.street.celebration.report
	if report.is_empty(): report = model.s.street.celebration.last_report
	if not report.is_empty():
		var heading := body("PARTY TRADING · "+model.street.Economy.celebration_name(int(report.day)),GOLD,14)
		var report_copy := func() -> String:
			return "%d visitors · %d drinks · %d happy visits · %d new regulars\nDrinks %s · pool %s\nStock consumed %s · commission %s\nOperating %s · promotions %s · fines %s\nTrading contribution %s\nLost: full %d · slow %d · stock %d" % [report.arrivals,report.sales,report.happy,report.regulars,cash(report.drink_income),cash(report.pool_income),cash(report.drink_cost),cash(report.commission),cash(report.operating),cash(report.promo_cost),cash(report.fines),cash(model.street.Economy.celebration_contribution(report)),report.lost_full,report.lost_service,report.lost_stock]
		var scope := "Actual Blue Hour trading during the celebration, not estimated extra income. Contribution deducts consumed stock and venue trading costs; excludes managers, street-wide charges, investments and unused deliveries. No bonus is paid again when this report opens."
		if compact:
			event_detail(heading,"the party report",func() -> String: return str(report_copy.call())+"\n\n"+scope)
		else:
			live_body(report_copy,WHITE,13)
			body(scope,MUTED,12)

func rat_instruction_text() -> String:
	if model.street.afk_enabled(): return "AFK · Bo handles the cleanup  ·  %d left" % model.street.rat_targets().size()
	return "%s  ·  %d left" % [StreetContent.RAT_INSTRUCTION,model.street.rat_targets().size()]

func rat_patrol_caption() -> String:
	return "Call Bo's rat patrol · "+cash(StreetContent.EVENTS[StreetContent.RAT_PLAGUE][3])

func rat_patrol_status() -> String:
	if model.street.afk_enabled(): return "Bo is catching every rat…"
	return "Bo is sweeping the swarm…" if model.street.rat_targets().size()>StreetContent.RAT_STRAGGLERS else "Check shelves and furniture."

func catch_rat(index: int) -> void:
	if not model.street.catch_rat(index): return
	tone("click")
	if model.s.street.event.is_empty():
		message = "All rats caught. The coast is clear!"
		commit(true)
		return
	save_state()
	city.queue_redraw()
	rat_instruction.text = rat_instruction_text()

func street_event_panel() -> void:
	var event: Dictionary = model.s.street.event
	if event.is_empty(): return
	var info: Array = StreetContent.EVENTS[int(event.id)]
	var rules := [
		"Without a generator: a 20-second closure.",
		"More shore-leave customers; stock, seats and service still limit sales.",
		"Prepare or maintain permits (75) and safety (65). Gaps can mean a fine and 40-second closure.",
		"Pumps or neighbour trust (60) prevent a 40-second closure. Helping builds trust.",
		"Beer bars benefit most. Unprotected equipment closes for 20 seconds.",
		"Door cover brings a bigger bonus and better reviews.",
		"Beer bars retain regular trade; premium venues slow down. A locals' night builds regulars.",
		"Promote your lineup to capture overflow; otherwise expect quieter trade.",
		"Preparation adds four seconds to the challenge. A loss closes venues for 30 seconds.",
		"Double street traffic during the festival. Preparation adds four seconds against Godzilla.",
		"Guests flee when the restaurant's rats swarm. Bo's patrol sweeps up the bulk of them. Click or tap every rat that's left, or close all venues for the day and let Bo finish by the next noon."
	]
	var event_rules: String = Local.RULES[int(event.id)] if Local.RULES.has(int(event.id)) else rules[int(event.id)]
	var dispatch := row_button(str(info[0])+"  ›",func() -> void: show_news(street_issue()))
	dispatch.alignment = HORIZONTAL_ALIGNMENT_LEFT
	dispatch.tooltip_text = "Read the Dispatch · "+str(info[1])
	event_detail(dispatch,info[0],func() -> String: return str(info[1])+"\n\n"+event_rules)
	var venue_name := str(model.s.street.bars[int(event.venue)].name)+" · " if event.has("venue") else ""
	if event.id==StreetContent.RAT_PLAGUE and event.phase=="active":
		live_body(rat_instruction_text,GOLD,13)
		body("The swarm came from the restaurant down the street. Bo's patrol handles most of it.",WHITE,13)
		row_button(StreetContent.RAT_CLOSE,street_action.bind("close_for_rats"))
	else:
		time_meter(column,event_time_fraction)
		live_body(func() -> String: return "%s%s %ds · %s" % [venue_name,"Starts in" if event.phase == "warning" else "Time left",event.remaining,"Prepared" if event.prepared else "Unprepared"],GOLD,13)
	if (event.phase=="warning" or event.id==StreetContent.RAT_PLAGUE) and not event.prepared:
		if event.id==Local.ENCORE and not event.get("solo",false): row_button("Work the rush solo",street_action.bind("encore_solo"))
		var caption: String = "%s · %s" % [info[2],cash(info[3])] if info[3]>0 else info[2]
		watch_purchase(row_button(caption,street_action.bind("prepare")),caption,model.street.preparation_offer,event_rules)
	match model.street.available_event_game():
		Local.CART: row_button("Clear traffic · Play",start_event_game,true).tooltip_text = event_rules
		Local.BED: row_button("Race the bed · Play",start_event_game,true).tooltip_text = event_rules
	if model.can_start_street_boss():
		row_button("Face Godzilla",func():
			message = model.start_street_boss()
			commit(),true).tooltip_text = event_rules

func street_issue() -> Dictionary:
	var event: Dictionary = model.s.street.event
	var id := int(event.id)
	var info: Array = StreetContent.EVENTS[id]
	var lead: String = info[1]
	if id==StreetContent.RAT_PLAGUE:
		lead += " Call Bo for the swarm, then click or tap each rat you still see."
	return {"id":id,"headline":info[0],"lead":lead,"source":Local.SOURCES.get(id,[])}

func poll_news() -> void:
	if model.s.phase!="plan" or offline_notice>0 or is_instance_valid(district) or is_instance_valid(fight): return
	var prefix := "%d/" % model.get_instance_id()
	var event: Dictionary = model.s.street.event
	if not event.is_empty():
		var key := prefix+"event/%s/%s" % [event.id,event.get("serial",model.s.day)]
		if not seen_news.has(key):
			seen_news[key] = true
			show_news(street_issue())
			return
	var party: Dictionary = model.street.celebration_info()
	if party.active and not seen_news.has(prefix+"party/%d" % party.day):
		seen_news[prefix+"party/%d" % party.day] = true
		show_news({"headline":party.name,"lead":"The Blue Hour is hosting a neighbourhood celebration. Expect more traffic and more rounds.","source":[]})
		return
	for bar in model.s.street.bars:
		if not bar.raided: continue
		var key := prefix+"raid/%d/%s" % [model.s.day,bar.name]
		if seen_news.has(key): continue
		seen_news[key] = true
		show_news({"headline":"Late-night raid","lead":"%s was fined and closed until noon." % bar.name,"source":[]})
		return

func show_news(issue: Dictionary) -> void:
	if model.street.afk_enabled(): return
	news_issue = issue
	draw_event_overlay()

func close_news(details: bool) -> void:
	var id := int(news_issue.get("id",-1))
	news_issue = {}
	if details:
		if id>=Local.ENCORE and model.s.street.event.get("id",-1)==id:
			model.s.street.selected = int(model.s.street.event.venue)
		change_tab(1)
	else:
		draw_event_overlay()

func overlay_panel(rect: Rect2, fill: Color, border: Color) -> Panel:
	event_overlay = pane(root_ui,Rect2(0,0,960,540),Color(0.03,0.02,0.04,.68),Color.TRANSPARENT)
	event_overlay.mouse_filter = Control.MOUSE_FILTER_STOP
	event_overlay.z_index = 12
	return pane(event_overlay,rect,fill,border)

func draw_event_overlay() -> void:
	if is_instance_valid(event_overlay):
		event_overlay.hide()
		event_overlay.queue_free()
		event_overlay = null
	if event_game>=0:
		draw_event_game()
	elif not news_issue.is_empty():
		draw_newspaper()
	elif supplier_special_open:
		draw_supplier_special()
func open_supplier_special() -> void:
	if model.street.supplier_deal_offer().is_empty(): return
	model.s.street.supplier_deal.seen = true
	supplier_special_open = true
	save_state()
	draw_event_overlay()

func close_supplier_special() -> void:
	supplier_special_open = false
	draw_event_overlay()

func accept_supplier_special() -> void:
	message = model.street.action("supplier_deal")
	supplier_special_open = false
	commit(true)

func draw_supplier_special() -> void:
	var deal: Dictionary = model.street.supplier_deal_offer()
	if deal.is_empty():
		supplier_special_open = false
		return
	var panel := overlay_panel(Rect2(181,61,598,418),DARK,GOLD)
	var drink: Dictionary = StreetContent.DRINKS[deal.drink]
	abs_text(panel,Rect2(24,14,548,27),"BO’S SUPPLIER SPECIAL  ·  "+str(deal.bar.name),13,GOLD)
	abs_text(panel,Rect2(24,43,550,48),"%s · %d bottles" % [drink.name,deal.quantity],26,WHITE)
	var price_card := pane(panel,Rect2(24,102,550,64),Color("#32252f"),EDGE)
	abs_text(price_card,Rect2(14,10,326,43),"%s now  ·  Usually %s" % [cash(deal.price),cash(deal.normal)],19,WHITE)
	abs_text(price_card,Rect2(369,10,165,43),"Save "+cash(deal.normal-deal.price),23,TEAL)
	var eco = model.street.economy
	var share := roundi(100.0*eco.drink_popularity(deal.bar)[deal.drink])
	abs_text(panel,Rect2(24,173,550,34),"%d%% expected orders · %s gross per sale at the deal cost" % [share,cash(eco.price(deal.bar,deal.drink)-deal.unit)],14,TEAL)
	var leftover := int(deal.remaining_cash)
	var before := maxi(0,int(deal.target)-int(model.s.cash))
	var after := maxi(0,int(deal.target)-leftover)
	var till_line := "Money after buying: "+cash(leftover) if leftover>=0 else "You need "+cash(-leftover)+" more to buy this pack."
	var trade_off := "Still enough for %s." % deal.goal_name
	if after>0:
		trade_off = "%s short of %s after buying." % [cash(after),deal.goal_name] if before==0 else "%s → %s short of %s." % [cash(before),cash(after),deal.goal_name]
	var balance := pane(panel,Rect2(24,216,550,82),Color("#272332"),EDGE)
	abs_text(balance,Rect2(14,8,522,29),till_line,16,WHITE)
	var opportunity := abs_text(balance,Rect2(14,35,522,40),trade_off,15,GOLD if after>0 else TEAL)
	opportunity.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	var note: String = deal.reason if not deal.enabled else "Offer ends at 3:15pm. Sales depend on demand."
	abs_text(panel,Rect2(24,302,550,37),note,13,MUTED)
	at_button(panel,Rect2(24,350,238,46),"Not now",close_supplier_special).grab_focus()
	var buy := at_button(panel,Rect2(274,350,300,46),"Buy pack · "+cash(deal.price),accept_supplier_special,true)
	buy.text = purchase_text(buy,buy.text,deal)

func draw_newspaper() -> void:
	var ink := Color("#392526")
	var paper := overlay_panel(Rect2(171,65,618,414),Color("#f4e2be"),Color("#aa7053"))
	var masthead := abs_text(paper,Rect2(25,15,455,44),"The Soi Dispatch",30,ink)
	var serif := SystemFont.new()
	serif.font_names = PackedStringArray(["Georgia","Noto Serif","DejaVu Serif"])
	masthead.add_theme_font_override("font",serif)
	abs_text(paper,Rect2(498,20,95,30),"DAY %03d" % model.s.day,15,ink)
	pane(paper,Rect2(25,63,568,2),ink,ink)
	var headline := abs_text(paper,Rect2(25,79,568,68),news_issue.headline,29,ink)
	headline.add_theme_font_override("font",serif)
	headline.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	var photo := TextureRect.new()
	photo.position = Vector2(25,147)
	photo.size = Vector2(136,69)
	photo.texture = Art.texture("beer-1")
	photo.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	photo.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_COVERED
	photo.modulate = Color("#b9a490")
	photo.mouse_filter = Control.MOUSE_FILTER_IGNORE
	paper.add_child(photo)
	var lead := abs_text(paper,Rect2(177,146,416,70),news_issue.lead,17,ink)
	lead.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	var source: Array = news_issue.source
	if not source.is_empty():
		pane(paper,Rect2(25,226,568,1),ink,ink)
		abs_text(paper,Rect2(25,235,568,22),"IN THE REAL PATTAYA",13,ink)
		var context := abs_text(paper,Rect2(25,260,568,49),source[0],15,ink)
		context.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		at_button(paper,Rect2(25,314,568,38),"Read the original · "+str(source[1]),func() -> void: OS.shell_open(source[2]))
	var dismiss := at_button(paper,Rect2(25,364,270,38),"Back to the bar",close_news.bind(false))
	at_button(paper,Rect2(305,364,288,38),"Open Events",close_news.bind(true),true)
	dismiss.grab_focus()

func start_event_game() -> void:
	event_game = model.street.begin_event_game()
	if event_game<0: return
	if is_instance_valid(event_badge): event_badge.hide()
	save_state()
	cart_board = Local.BOARD.duplicate(true)
	cart_selected = 0
	cart_moves = 0
	cart_held = -1
	race_left = Local.BED_SECONDS
	race_finish_left = -1.0
	race_taps = 0
	draw_event_overlay()

func end_event_game(won: bool) -> void:
	if event_game!=Local.BED or race_finish_left<0:
		message = model.street.settle_event_game(event_game,won)
	event_game = -1
	cart_held = -1
	commit(true)

func slide_cart(direction: int) -> void:
	if event_game!=Local.CART: return
	var horizontal: bool = cart_board[cart_selected][3]
	if Local.slide(cart_board,cart_selected,direction):
		cart_moves += 1
		cart_slide_offset = Vector2(-direction*CART_CELL,0) if horizontal else Vector2(0,-direction*CART_CELL)
	if Local.delivery_free(cart_board): end_event_game(true)
	else: draw_event_overlay()

func cart_pointer_input(event: InputEvent) -> bool:
	if event is InputEventScreenTouch:
		var point: Vector2 = event_overlay.get_global_transform_with_canvas().affine_inverse()*event.position
		return begin_cart_drag(point,event.index) if event.pressed else finish_cart_drag(point,event.index,event.canceled)
	if event is InputEventScreenDrag:
		return move_cart_drag(event_overlay.get_global_transform_with_canvas().affine_inverse()*event.position,event.index)
	if event is InputEventMouseButton and event.button_index==MOUSE_BUTTON_LEFT:
		if event.device==InputEvent.DEVICE_ID_EMULATION: return cart_held>=0
		var point: Vector2 = event_overlay.get_global_transform_with_canvas().affine_inverse()*event.position
		return begin_cart_drag(point,-1) if event.pressed else finish_cart_drag(point,-1,false)
	if event is InputEventMouseMotion:
		return move_cart_drag(event_overlay.get_global_transform_with_canvas().affine_inverse()*event.position,-1)
	return false

func begin_cart_drag(point: Vector2, pointer: int) -> bool:
	if cart_held>=0: return true
	for i in cart_tiles.size():
		var tile := cart_tiles[i]
		if not Rect2(tile.position,tile.size).has_point(point): continue
		cart_selected = i
		cart_held = i
		cart_pointer = pointer
		cart_touch_start = point
		cart_tile_start = tile.position
		cart_axis = Vector2.RIGHT if cart_board[i][3] else Vector2.DOWN
		cart_offset = 0.0
		cart_limits = Vector2.ZERO
		for direction in [-1,1]:
			var board := cart_board.duplicate(true)
			var steps := 0
			while Local.slide(board,i,direction): steps += 1
			if direction<0: cart_limits.x = -steps*CART_CELL
			else: cart_limits.y = steps*CART_CELL
		for j in cart_tiles.size(): style_cart_tile(cart_tiles[j],j==i)
		tile.z_index = 1
		return true
	return false

func move_cart_drag(point: Vector2, pointer: int) -> bool:
	if cart_held<0 or pointer!=cart_pointer: return false
	cart_offset = clampf((point-cart_touch_start).dot(cart_axis),cart_limits.x,cart_limits.y)
	cart_tiles[cart_held].position = cart_tile_start+cart_axis*cart_offset
	return true

func finish_cart_drag(point: Vector2, pointer: int, cancelled: bool) -> bool:
	if not move_cart_drag(point,pointer): return false
	var steps := 0 if cancelled else roundi(cart_offset/CART_CELL)
	cart_held = -1
	if steps!=0:
		for i in absi(steps): Local.slide(cart_board,cart_selected,signi(steps))
		cart_moves += 1
		tone("click")
	cart_slide_offset = cart_axis*(cart_offset-float(steps*CART_CELL))
	if Local.delivery_free(cart_board): end_event_game(true)
	else: draw_event_overlay()
	return true

func tap_race() -> void:
	if event_game!=Local.BED or race_left<=0 or race_finish_left>=0: return
	race_taps += 1
	if race_taps==Local.BED_TAPS:
		race_finish_left = .65
		message = model.street.settle_event_game(event_game,true)
		save_state()
	update_race()

func update_race() -> void:
	race_meter.value = race_taps
	race_clock.text = "FIRST ACROSS!" if race_finish_left>=0 else "%.1fs left · %d / %d pushes" % [race_left,race_taps,Local.BED_TAPS]
	race_course.victory = race_finish_left>=0
	race_course.target = float(race_taps)/Local.BED_TAPS
	race_course.rival = 1.0-race_left/Local.BED_SECONDS

func cart_art(vehicle: Panel, index: int, horizontal: bool, slide: Vector2) -> void:
	var tile := 0 if index==0 else 1+(index-1)%3
	var atlas := AtlasTexture.new()
	atlas.atlas = Art.texture("cart-jam-overhead")
	atlas.region = Rect2((tile%2)*144,(tile/2)*72,144,72)
	var sprite := TextureRect.new()
	sprite.texture = atlas
	sprite.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	sprite.mouse_filter = Control.MOUSE_FILTER_IGNORE
	sprite.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	sprite.size = vehicle.size-Vector2(8,8) if horizontal else Vector2(vehicle.size.y-8,vehicle.size.x-8)
	var resting := (vehicle.size-sprite.size)*.5
	sprite.position = resting+slide
	sprite.pivot_offset = sprite.size*.5
	sprite.rotation = 0.0 if horizontal else PI/2
	vehicle.add_child(sprite)
	if slide!=Vector2.ZERO:
		sprite.create_tween().tween_property(sprite,"position",resting,.14).set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_OUT)

func draw_event_game() -> void:
	var stage := overlay_panel(Rect2(0,0,960,540),Color("#1d1526"),Color("#1d1526"))
	if event_game==Local.CART:
		draw_cart_game(stage)
	else:
		draw_bed_game(stage)

func draw_cart_game(stage: Panel) -> void:
	abs_text(stage,Rect2(50,13,480,47),"Cart Jam",33,GOLD)
	abs_text(stage,Rect2(50,64,815,30),"Drag the food carts along their lanes. Get Bo’s mint van to the exit.",16)
	var cell := CART_CELL
	cart_tiles.clear()
	var origin := Vector2(54,111)
	pane(stage,Rect2(origin-Vector2(8,8),Vector2(412,412)),Color("#58414c"),Color("#9f735d"))
	for y in 6:
		for x in 6:
			var tile := origin+Vector2(x,y)*cell
			pane(stage,Rect2(tile,Vector2(cell,cell)),Color("#332b3e") if (x+y)%2==0 else Color("#393144"),Color("#55475a"))
			pane(stage,Rect2(tile+Vector2(29,31),Vector2(9,3)),Color("#705966"),Color("#705966"))
	pane(stage,Rect2(450,245,75,62),Color("#24565b"),Color("#71f9d2"))
	abs_text(stage,Rect2(462,255,62,43),"EXIT →",15,TEAL)
	for i in cart_board.size():
		var car: Array = cart_board[i]
		var top_left := origin+Vector2(car[0],car[1])*cell+Vector2(2,2)
		var span := Vector2(car[2],1) if car[3] else Vector2(1,car[2])
		var vehicle := pane(stage,Rect2(top_left,span*cell-Vector2(4,4)),DARK)
		vehicle.mouse_default_cursor_shape = Control.CURSOR_DRAG
		vehicle.tooltip_text = "Bo’s delivery van" if i==0 else ["Noodle cart","Skewer cart","Fruit cart"][(i-1)%3]
		style_cart_tile(vehicle,i==cart_selected)
		cart_tiles.append(vehicle)
		cart_art(vehicle,i,car[3],cart_slide_offset if i==cart_selected else Vector2.ZERO)
	cart_slide_offset = Vector2.ZERO
	abs_text(stage,Rect2(569,117,310,28),"SOI 6 · DELIVERY ROUTE",14,GOLD)
	abs_text(stage,Rect2(569,151,310,46),"%d moves" % cart_moves,25,TEAL)
	var legend := pane(stage,Rect2(569,218,148,68),Color("#253b42"),TEAL)
	cart_art(legend,0,true,Vector2.ZERO)
	abs_text(stage,Rect2(730,220,155,62),"BO’S VAN  →",18,TEAL)
	abs_text(stage,Rect2(569,298,316,32),"Desktop: select a cart and use arrows.",13,MUTED)
	at_button(stage,Rect2(569,350,316,49),"Reset board",func() -> void:
		cart_board = Local.BOARD.duplicate(true)
		cart_selected = 0
		cart_moves = 0
		draw_event_overlay()).focus_mode = Control.FOCUS_NONE
	at_button(stage,Rect2(569,428,316,49),"Wait out the jam",end_event_game.bind(false)).focus_mode = Control.FOCUS_NONE

func style_cart_tile(tile: Panel, selected: bool) -> void:
	tile.add_theme_stylebox_override("panel",box(Color("#253b42") if selected else Color("#322738"),TEAL if selected else Color("#5a4349"),2))

func draw_bed_game(stage: Panel) -> void:
	abs_text(stage,Rect2(26,9,650,42),"Bo’s Bed Race",32,GOLD)
	abs_text(stage,Rect2(28,52,660,24),"BEACH ROAD · PATTAYA",13,TEAL)
	race_clock = abs_text(stage,Rect2(675,29,265,37),"",18,WHITE)
	race_course = BedRaceCourse.new()
	race_course.position = Vector2(0,80)
	race_course.size = Vector2(960,320)
	stage.add_child(race_course)
	race_meter = ProgressBar.new()
	race_meter.position = Vector2(26,418)
	race_meter.size = Vector2(909,10)
	race_meter.max_value = Local.BED_TAPS
	race_meter.show_percentage = false
	race_meter.add_theme_stylebox_override("fill",box(TEAL,TEAL,0))
	race_meter.add_theme_stylebox_override("background",box(Color("#493a50"),Color("#493a50"),0))
	stage.add_child(race_meter)
	at_button(stage,Rect2(26,447,711,67),"PUSH!   ·   Tap or press Space",tap_race,true).focus_mode = Control.FOCUS_NONE
	at_button(stage,Rect2(754,447,181,67),"Drop out",end_event_game.bind(false)).focus_mode = Control.FOCUS_NONE
	update_race()

func start_tuning() -> void:
	if campaign_before_tuning != null or campaign_before_tutorial != null or model.s.phase!="plan": return
	save_state()
	campaign_before_tuning = model
	model = model.tuning_copy()
	tuning_speed = 2
	open_tuning()

func open_tuning() -> void:
	tuning_open = true
	message = ""
	render()

func stop_tuning() -> void:
	model = campaign_before_tuning
	campaign_before_tuning = null
	tuning_speed = 1
	change_tab(4)

func tuning_panel() -> void:
	title("Tuning playtest")
	body("Test copy · Your main campaign is paused.",GOLD,13)
	row_button("Street speed · %d×" % tuning_speed,func() -> void:
		tuning_speed = 1 if tuning_speed==2 else 2
		render(true))
	var eco = model.street.economy
	row_button("Passing crowds · %d%%" % roundi(eco.walk_in_scale*100),func() -> void:
		var rates := [1.0,1.25,1.5,.75]
		eco.walk_in_scale = rates[(rates.find(eco.walk_in_scale)+1)%rates.size()]
		render(true))
	row_button("Owner cooldowns · %d%%" % roundi(eco.owner_recharge_scale*100),func() -> void:
		var rates := [1.0,.75,.5,1.25]
		eco.owner_recharge_scale = rates[(rates.find(eco.owner_recharge_scale)+1)%rates.size()]
		render(true))
	var rats := row_button("Trigger Rat Plague",func() -> void:
		model.street.announce(StreetContent.RAT_PLAGUE)
		model.street.start_event()
		tab = 0
		close_drawer())
	rats.disabled = not model.s.street.event.is_empty() or not model.street.any_trading()
	rats.tooltip_text = "Available during trading when the street has no active event." if rats.disabled else "Start the full swarm now."
	row_pair("‹  Journal",change_tab.bind(4),"End playtest",stop_tuning)

func journal_panel() -> void:
	if campaign_before_tuning == null:
		row_button("Start tuning playtest · 2×",start_tuning)
	else:
		row_pair("Tuning settings",open_tuning,"End playtest",stop_tuning)
	character_card("anong","Anong","The street, the stories, and the books.")
	chapter_panel()
	body("NIGHTLY TIP JARS",GOLD,14)
	for venue in model.s.street.bars:
		body(venue.name,GOLD,13)
		live_body(func() -> String: return model.street.economy.tips_text(venue),TEAL,13)
	celebration_panel()
	body("STREET STORIES",GOLD,12)
	for line in model.s.street.history: body(str(line),WHITE,13)
	if not model.s.street.offline_report.is_empty():
		var report: Dictionary = model.s.street.offline_report
		body("LAST OFFLINE ESTIMATE",GOLD,14)
		body("%d real minutes away · %.1f eligible trading minutes\n%d estimated customers · income %s · costs %s · net %s" % [int(report.seconds)/60,float(report.get("legal_seconds",report.seconds))/60.0,report.customers,cash(report.get("income",report.net)),cash(report.get("costs",0)),cash(report.net)],WHITE,13)
		for note in report.notes: body(str(note),MUTED,12)
	title("Anong's books")
	body("Week %d · Shared money %s\nRent, electricity and on-duty wages are listed in Money & costs." % [model.week(),cash(model.s.cash)])
	week_lines(model.s.weekly)
	if not model.s.last_week.is_empty(): week_lines(model.s.last_week)
	body("RECENT SHIFTS",GOLD,12)
	for line in model.s.log: body(str(line),WHITE,14)
	if campaign_before_tuning == null:
		row_button("Restart campaign" if not confirmation else "Erase this run and restart",restart)

func week_lines(entry: Dictionary) -> void:
	body("WEEK %d    %d shifts / %d guests / %d tour tickets" % [entry.weeks,entry.nights,entry.guests,entry.tours],GOLD,12)
	body("Intake %s   ·   Costs %s\nNet %s" % [cash(entry.revenue),cash(entry.costs),cash(entry.revenue-entry.costs)],WHITE,15)

func toggle_details() -> void:
	show_details = not show_details
	render()

func incident_panel() -> void:
	var card: Array = model.current_card()
	title(card[0],PINK)
	row_button("Hide" if show_details else "Story",toggle_details)
	if show_details: body(card[1],WHITE)
	for i in range(2,card.size(),2):
		var effects: Dictionary = card[i+1]
		var option := button(card[i],choose.bind((i-2)/2))
		option.text = purchase_text(option,option.text,cash_offer(maxi(0,-int(effects.get("cash",0)))))
		column.add_child(option)
		if effects.has("fight"):
			body("Win · ฿240 repairs · Reputation up · Rivals back off",TEAL,12)
			body("Lose · ฿740 repairs · Reputation down · Mali off",PINK,12)
		else:
			response_odds(effects)
	if show_details:
		body("SCALE BACK SERVICE",GOLD,12)
		response_odds(Campaign.SCALE_BACK)

func response_odds(effects: Dictionary) -> void:
	var risk: Dictionary = model.response_risk(effects)
	body("%d%% works · %s" % [risk.chance,effect_text(risk.plan_changes,not show_details)],TEAL,13)
	body("%d%% setback · %s" % [100-int(risk.chance),effect_text(risk.setback_changes,not show_details)],PINK,13)

func effect_text(changes: Dictionary, compact: bool = false) -> String:
	var details := PackedStringArray()
	for key in changes:
		var delta: Variant = changes[key]
		match key:
			"security":
				details.append("Protection deal ends")
			"exit":
				details.append("Explore selling the bar")
			"food":
				details.append("Add food service")
			_:
				var value := ""
				if delta is Array:
					var low: int = delta.min()
					var high: int = delta.max()
					value = signed_delta(low) if low == high else "%s to %s" % [signed_delta(low),signed_delta(high)]
				elif key in ["cash","reserve","debt","tour"]:
					value = ("+" if int(delta) > 0 else "") + cash(delta)
				else:
					value = signed_delta(int(delta))
				if compact:
					var label: String = COMPACT_EFFECTS.get(key,str(EFFECT_LABELS[key]).to_lower())
					details.append(value if key == "cash" else "%s %s" % [value,label])
				else:
					details.append("%s %s" % [EFFECT_LABELS[key],value])
	return " · ".join(details) if not details.is_empty() else "No direct changes"

func signed_delta(value: int) -> String:
	return "%+d" % value if value != 0 else "0"

func result_heading(result: Dictionary) -> String:
	var odds := " (%d%%)" % int(result.chance) if result.chance > 0 else ""
	return result.outcome + odds + " · " + result.label

func choose(index: int) -> void:
	message = model.pick(index)
	commit()
	if model.s.phase == "fight": enter_fight(false)

func godzilla_panel() -> void:
	title("Godzilla attacks!",PINK)
	body("Godzilla wants a cold one. Fill the giant glasses before time runs out. A loss closes street venues for 30 seconds; your business survives.",WHITE)
	godzilla_meter_label = body("",GOLD,14)
	godzilla_meter = ProgressBar.new()
	godzilla_meter.custom_minimum_size.y = 22
	godzilla_meter.max_value = SHOT_GOAL
	godzilla_meter.show_percentage = false
	godzilla_meter.add_theme_stylebox_override("background",box(Color("#241638"),EDGE))
	godzilla_meter.add_theme_stylebox_override("fill",box(PINK,PINK))
	column.add_child(godzilla_meter)
	godzilla_clock = body("",TEAL,19)
	body("Tap Serve a shot or press Space. Give the glass a moment to refill between shots.",MUTED,14)
	update_godzilla_panel()

func update_godzilla_panel() -> void:
	godzilla_meter.value = godzilla_shots
	city.shot_flash = shot_delay / SHOT_INTERVAL
	godzilla_meter_label.text = "INTOXICATION  ·  %d%%" % (godzilla_shots * 100 / SHOT_GOAL)
	if godzilla_shots == 0:
		godzilla_clock.text = "%d seconds from the first shot" % (int(GODZILLA_SECONDS) + (4 if model.s.street.event.get("prepared",false) else 0))
	else:
		godzilla_clock.text = "%.1fs   ·   %s" % [godzilla_time,"READY" if shot_delay <= 0 else "REFILLING"]

func serve_godzilla() -> void:
	if model.s.phase != "godzilla" or shot_delay > 0: return
	if godzilla_shots == 0: godzilla_time = GODZILLA_SECONDS + (4.0 if model.s.street.event.get("prepared",false) else 0.0)
	godzilla_shots += 1
	shot_delay = SHOT_INTERVAL
	if godzilla_shots >= SHOT_GOAL:
		resolve_godzilla(true)
	else:
		update_godzilla_panel()

func street_ui_state() -> Array:
	var bar: Dictionary = model.street.selected()
	var state := [model.s.street.chapter,model.s.street.event.get("id",-1),model.s.street.event.get("phase",""),model.s.day,model.s.phase,bar.open,bar.promo.is_empty(),model.street.economy.is_trading(bar),bar.late_open,bar.raided,bar.clean_remaining>0,bar.dirt==0,model.street.can_skip(),int(model.s.street.minute)/30,"" if model.s.street.history.is_empty() else model.s.street.history.front()]
	if fridge_open:
		state.append([model.street.economy.fridge_needs(bar),model.street.economy.emergency_stock_available(bar),not model.street.supplier_deal_offer().is_empty()])
	state.append([int(model.s.street.night_prep.remaining)>0,model.s.street.night_prep.cancelled])
	state.append(model.s.bookings.size())
	for venue in model.s.street.bars:
		state.append([venue.raided,venue.clean_remaining>0,venue.dirt==0])
		for person in venue.team: state.append([model.street.economy.contracted(person),person.on,person.role])
	return state

func afk_available() -> bool:
	return not boot_menu and model.s.phase=="plan" and model.street.afk_enabled() \
		and character_mode.is_empty() and event_game<0 and campaign_before_tutorial==null \
		and campaign_before_tuning==null and not is_instance_valid(fight) and not is_instance_valid(buffalo_derby) \
		and not (is_instance_valid(debug_exporter) and debug_exporter.active)

func reset_afk_window(now: int) -> void:
	afk_blocked = false
	model.s.street.afk_until = now+Campaign.Street.AFK_CAP

func pause_expired_afk(now: int) -> bool:
	if now<int(model.s.street.get("afk_until",now+1)): return false
	afk_paused = true
	save_state()
	if android_afk != null: android_afk.schedule(0)
	render()
	return true

func resume_afk() -> void:
	if not afk_paused: return
	afk_paused = false
	if android_afk != null: android_afk.cancel()
	reset_afk_window(int(Time.get_unix_time_from_system()))
	commit()
	if is_instance_valid(district):
		root_ui.hide()
		district.show()

func claim_away_time(now: int) -> void:
	if is_instance_valid(fight) or not character_mode.is_empty(): return
	if android_afk != null: android_afk.cancel()
	var allow_afk := afk_available()
	var was_afk_paused := afk_paused
	if allow_afk:
		afk_return_capped = afk_return_capped or now>=model.street.afk_expiry()
	offline_notice = model.street.claim_offline(now,true,allow_afk)
	if model.street.catching_up():
		news_issue = {}
		supplier_special_open = false
		offline_notice = 0
		render()
	elif allow_afk:
		afk_paused = false
		reset_afk_window(now)
		if afk_return_capped: message = "AFK reached its two-hour limit. Trading has resumed."
		afk_return_capped = false
		if was_afk_paused:
			render()
			if is_instance_valid(district):
				root_ui.hide()
				district.show()

func update_catchup_progress() -> void:
	var pending: Dictionary = model.s.street.afk_catchup
	if pending.is_empty(): return
	if is_instance_valid(catchup_label):
		catchup_label.text = "Day %d · %s · %s" % [model.s.day,model.street.clock_text(),cash(model.s.cash)]
	if is_instance_valid(catchup_meter):
		catchup_meter.value = 100.0*(int(pending.seconds)-int(pending.remaining))/maxi(1,int(pending.seconds))

func process_catchup(delta: float) -> void:
	# Keep Android responsive while processing a fully built street.
	var deadline := Time.get_ticks_usec()+8000
	while model.street.catching_up() and Time.get_ticks_usec()<deadline:
		model.street.catchup_step(1)
	update_catchup_progress()
	save_seconds += delta
	if not model.street.catching_up():
		message = "AFK caught up · day %d → %d · money change %s" % [model.s.street.afk_report.start_day,model.s.day,cash(model.s.street.afk_report.net)]
		if afk_return_capped: message = "AFK reached its two-hour limit. " + message
		afk_return_capped = false
		if afk_available(): reset_afk_window(int(Time.get_unix_time_from_system()))
		save_state()
		save_seconds = 0.0
		render()
		if is_instance_valid(district):
			root_ui.hide()
			district.show()
	elif save_seconds>=2.0:
		save_state()
		save_seconds = 0.0

func _process(delta: float) -> void:
	var afk_live := afk_available()
	if not afk_live and not application_suspended: afk_blocked = true
	if updater_worker or is_instance_valid(buffalo_derby) or is_instance_valid(fight): return
	if application_suspended or not character_mode.is_empty(): return
	if is_instance_valid(debug_exporter) and debug_exporter.active: return
	if boot_menu:
		title_clock += maxf(0,delta)
		if is_instance_valid(title_screen): title_screen.update_time(title_clock)
		return
	if model.street.catching_up():
		process_catchup(delta)
		return
	if afk_paused: return
	if afk_live:
		var now := int(Time.get_unix_time_from_system())
		if afk_blocked or not model.s.street.has("afk_until"): reset_afk_window(now)
		if pause_expired_afk(now): return
	owner_pose_left = maxf(0.0,owner_pose_left-delta)
	if is_instance_valid(city): city.owner_pose = owner_pose if owner_pose_left>0 and owner_pose_bar==int(model.s.street.selected) else "idle"
	scene_clock += delta
	service_animation = maxf(0,service_animation-delta)
	if model.street.afk_enabled() and campaign_before_tutorial==null:
		if not news_issue.is_empty() or supplier_special_open or offline_notice>0:
			news_issue = {}
			supplier_special_open = false
			offline_notice = 0
			render(true)
		if not model.s.street.supplier_deal.is_empty(): model.s.street.supplier_deal.seen = true
	if event_game>=0:
		if event_game==Local.BED:
			if race_finish_left>=0:
				race_finish_left = maxf(0,race_finish_left-delta)
				if race_finish_left==0: end_event_game(true)
			else:
				race_left = maxf(0,race_left-delta)
				if race_left<=0: end_event_game(false)
				else: update_race()
		return
	if not news_issue.is_empty() or supplier_special_open: return
	if campaign_before_tutorial == null:
		poll_news()
		if not news_issue.is_empty(): return
		if model.s.phase=="plan" and offline_notice==0 and not is_instance_valid(fight) and not is_instance_valid(district) and not is_instance_valid(service_help_panel):
			var deal: Dictionary = model.s.street.supplier_deal
			if not model.street.afk_enabled() and not deal.get("seen",true) and not model.street.supplier_deal_offer().is_empty():
				open_supplier_special()
				return
		var before := street_ui_state()
		model.street.night_prep_visible = not is_instance_valid(fight) and not is_instance_valid(district)
		model.street.advance(minf(delta,1.0)*tuning_speed)
		update_reputation_hud()
		refresh_street = refresh_street or before != street_ui_state()
		update_action_controls()
		update_time_meters()
		update_bartender_hud()
		update_bar_fine_controls()
		update_prestige_controls()
		live_seconds += minf(delta,1.0)
		save_seconds += minf(delta,1.0)
		if live_seconds >= 1.0:
			live_seconds -= 1.0
			update_lease_controls()
			sync_event_badge()
			if not is_instance_valid(fight) and not is_instance_valid(district): sync_upgrade_badge(true)
			if refresh_street and model.s.phase in ["plan","guided","guided_choice","guided_report"] and not is_instance_valid(fight) and not is_instance_valid(district): render(true,true)
			for entry in live_labels:
				if is_instance_valid(entry[0]): entry[0].text = entry[1].call()
		if save_seconds >= 15.0:
			save_seconds = 0.0
			save_state()
	var alert_enabled: bool = campaign_before_tutorial==null and model.s.phase in ["plan","guided"] and not is_instance_valid(fight) and not is_instance_valid(district) and not muted
	var waiting := false
	var selected_bar: Dictionary = model.street.selected()
	if alert_enabled and model.street.economy.is_trading(selected_bar): waiting = model.street.economy.pending(selected_bar)>0
	if order_alert.tick(waiting,delta,alert_enabled) and DisplayServer.get_name()!="headless": order_sound.play()
	if model.s.phase != "godzilla" or godzilla_shots == 0: return
	godzilla_time = maxf(0.0,godzilla_time - delta)
	shot_delay = maxf(0.0,shot_delay - delta)
	if godzilla_time <= 0:
		resolve_godzilla(false)
	else:
		update_godzilla_panel()

func resolve_godzilla(won: bool) -> void:
	model.finish_godzilla(won)
	godzilla_shots = 0
	godzilla_time = 0.0
	shot_delay = 0.0
	message = "Godzilla passed out. Open for service." if won else ""
	tone("gong")
	commit()

func report_panel() -> void:
	var n: Dictionary = model.s.night
	title("Closeout  /  Day %d" % model.s.day)
	body("%s net    ·    %d served    ·    %d missed" % [cash(n.cash),n.guests,n.turned],TEAL,17)
	if n.get("godzilla","") == "scared":
		body("The crowd fled. No bar sales tonight.",PINK)
	body("Bar %s · Payroll %s · Fees %s\nStock used %d · Tour tickets %d" % [
		cash(n.gross),cash(n.wages),cash(n.fees),n.sold,n.tours],WHITE,14)
	if int(model.s.day)%7 == 0: week_lines(model.s.last_week)
	row_button("Hide" if show_details else "Shift log",toggle_details)
	if not show_details: return
	var results: Array = n.get("results",[])
	if not results.is_empty():
		body("DECISIONS THIS SHIFT",GOLD,12)
		for result in results:
			body(result_heading(result),TEAL if result.worked else PINK,13)
			body(effect_text(result.changes),WHITE,12)
	for line in model.s.report: body(str(line),MUTED,13)

func ending_panel() -> void:
	title(model.s.end,GOLD)
	var description: String = {
		"The Final Notice":"The landlord changes the lock. Dao has already organized a fair handover for the team.",
		"A Different Shore":"Anong and the owner make room for a life beyond the receipts and last calls.",
		"The Empty Office":"The lights are still on. Anong leaves a short note and the keys, and makes a plan of her own.",
		"The Neon Empire":"Across the bay, two neon signs are visible from the harbor. The next power bill is already in the inbox.",
		"The Neighborhood Institution":"The owner never got the empire. The team got a reliable rota, and the regulars saved them a table.",
	}.get(model.s.end,"The Blue Hour closes its books.")
	body(description,WHITE)
	body("%d days · %d guests · %d arcade wins" % [model.s.day,model.s.total_guests,model.s.wins],TEAL)
	body("Till %s · Reserve %s · Due %s" % [cash(model.s.cash),cash(model.s.reserve),cash(model.s.debt)],WHITE)

func restart() -> void:
	if campaign_before_tutorial!=null or campaign_before_tuning!=null: return
	boot_menu = true
	resume_available = FileAccess.file_exists(Campaign.SAVE) or FileAccess.file_exists(Campaign.BACKUP)
	request_new_game()

func enter_buffalo_derby() -> void:
	if boot_menu or model.s.phase != "plan" or campaign_before_tutorial != null or campaign_before_tuning != null:
		return
	if is_instance_valid(buffalo_derby) or is_instance_valid(fight) or is_instance_valid(district) or model.street.catching_up():
		return
	if event_game >= 0 or not news_issue.is_empty() or supplier_special_open or offline_notice > 0:
		return
	buffalo_derby = BuffaloDerby.new()
	buffalo_derby.size = Vector2(960,540)
	buffalo_derby.host = self
	buffalo_derby.dismissed.connect(leave_buffalo_derby)
	root_ui.hide()
	$BuildVersion.hide()
	city.set_process(false)
	order_sound.stop()
	add_child(buffalo_derby)

func leave_buffalo_derby() -> void:
	remove_child(buffalo_derby)
	buffalo_derby.queue_free()
	buffalo_derby = null
	$BuildVersion.show()
	render(true)

func enter_fight(practice: bool, circuit: bool = false, stake: int = 0, bout_day: int = 0) -> void:
	if is_instance_valid(fight) or is_instance_valid(buffalo_derby) or is_instance_valid(district): return
	if stake > 0:
		if not practice or circuit or boot_menu or campaign_before_tutorial != null or campaign_before_tuning != null: return
		if event_game >= 0 or not news_issue.is_empty() or supplier_special_open or offline_notice > 0: return
		message = "The matchup changed. Choose a wager for the new bout." if bout_day > 0 and bout_day != int(model.s.day) else model.start_toybox_wager(stake)
		if not message.is_empty():
			render(true)
			return
	training = practice
	arcade_circuit = circuit
	fight = Fight.new()
	fight.size = Vector2(960,540)
	fight.rival_index = 0 if circuit else (int(model.s.day)+int(model.s.wins))%Fight.RIVALS.size()
	fight.circuit = circuit
	fight.wager_stake = stake
	fight.decided.connect(settle_fight_wager)
	fight.finished.connect(leave_fight)
	fight.sound.connect(tone)
	root_ui.hide()
	city.set_process(false)
	order_sound.stop()
	add_child(fight)
	street_music_position = music.get_playback_position()
	music.stream = RINGSIDE_MUSIC
	music.volume_db = -2
	if not muted and DisplayServer.get_name() != "headless": music.play()
	move_child($BuildVersion,get_child_count()-1)
	$BuildVersion.set_process_input(true)

func settle_fight_wager(won: bool) -> void:
	if fight.wager_stake == 0: return
	var error: String = model.settle_toybox_wager(won)
	fight.wager_notice = error if not error.is_empty() else (
		"Wager paid · %s returned" % cash(2*fight.wager_stake) if won else "Wager lost · %s" % cash(fight.wager_stake))
	fight.wager_pending = not error.is_empty()

func leave_fight(won: bool) -> void:
	if not is_instance_valid(fight): return
	if fight.wager_stake > 0:
		settle_fight_wager(won)
		if fight.wager_pending: return
		message = fight.wager_notice
	remove_child(fight)
	fight.queue_free()
	fight = null
	music.stream = STREET_MUSIC
	music.volume_db = -17
	if not muted and DisplayServer.get_name() != "headless": music.play(street_music_position)
	if not training:
		model.finish_fight(won)
		commit()
	else:
		if arcade_circuit:
			message = "Toybox champion." if won else "Circuit ended. Try again from Betting."
		render(true)


func walk_district() -> void:
	district = District.new()
	district.size = Vector2(960,540)
	district.weather = int(model.s.weather)
	district.street_state = model.s.street
	district.destination.connect(func(index: int):
		close_district()
		change_tab(index))
	district.dismissed.connect(close_district)
	root_ui.hide()
	city.set_process(false)
	add_child(district)
	move_child($BuildVersion,get_child_count()-1)
	$BuildVersion.set_process_input(true)

func close_district() -> void:
	remove_child(district)
	district.queue_free()
	district = null
	$BuildVersion.set_process_input(false)
	city.set_process(true)
	root_ui.show()


func _notification(what: int) -> void:
	if updater_worker: return
	# Android's system picker can pause/resume the activity. That round trip
	# must not save the campaign or claim offline earnings, in either callback order.
	if what==NOTIFICATION_APPLICATION_PAUSED:
		debug_picker_resume = is_instance_valid(debug_exporter) and debug_exporter.active
		if debug_picker_resume: return
	if what==NOTIFICATION_APPLICATION_RESUMED and (debug_picker_resume or (is_instance_valid(debug_exporter) and debug_exporter.active)):
		debug_picker_resume = false
		return
	var was_suspended := application_suspended
	if what==NOTIFICATION_APPLICATION_PAUSED: application_suspended = true
	if what==NOTIFICATION_APPLICATION_RESUMED: application_suspended = false
	if not character_mode.is_empty():
		if what==NOTIFICATION_WM_GO_BACK_REQUEST: cancel_character()
		return
	if what==NOTIFICATION_WM_GO_BACK_REQUEST and is_instance_valid(debug_exporter) and debug_exporter.active: return
	if boot_menu:
		if what == NOTIFICATION_WM_GO_BACK_REQUEST:
			if is_instance_valid(title_screen) and title_screen.is_intro(): skip_title_intro()
			elif new_game_confirmation: cancel_new_game()
		return
	if is_instance_valid(buffalo_derby):
		if what == NOTIFICATION_WM_GO_BACK_REQUEST:
			buffalo_derby.back()
		elif what == NOTIFICATION_APPLICATION_PAUSED or what == NOTIFICATION_WM_CLOSE_REQUEST:
			buffalo_derby.save_visit()
		return
	if (what == NOTIFICATION_APPLICATION_PAUSED and not was_suspended) or (what == NOTIFICATION_WM_CLOSE_REQUEST and not application_suspended):
		if campaign_before_tutorial == null:
			var now := int(Time.get_unix_time_from_system())
			if afk_available() and not afk_paused:
				if not model.s.street.has("afk_until"): reset_afk_window(now)
				var left := clampi(int(model.s.street.afk_until)-now,0,Campaign.Street.AFK_CAP)
				if android_afk != null and (left>0 or not model.street.catching_up()): android_afk.schedule(left)
			elif model.street.afk_enabled() and not afk_paused and not model.street.catching_up():
				model.s.street.afk_until = now
			save_state()
	if what == NOTIFICATION_APPLICATION_RESUMED and was_suspended and campaign_before_tutorial == null and campaign_before_tuning == null:
		claim_away_time(int(Time.get_unix_time_from_system()))
		save_state()
		refresh_street = true
	if what == NOTIFICATION_WM_GO_BACK_REQUEST:
		if afk_paused or model.street.catching_up(): return
		if event_game>=0: end_event_game(false)
		elif not news_issue.is_empty(): close_news(false)
		elif supplier_special_open: close_supplier_special()
		elif is_instance_valid(district): close_district()
		elif is_instance_valid(fight): leave_fight(fight.result)
		elif campaign_before_tutorial != null: finish_tutorial()
		elif offline_notice > 0 and model.s.phase == "plan": dismiss_offline()
		elif (drawer_open or model.s.phase=="guided") and model.s.phase in ["plan","guided"] and is_instance_valid(drawer_close_button) and drawer_close_button.visible:
			close_drawer_layer()

func _unhandled_key_input(event: InputEvent) -> void:
	if not character_mode.is_empty():
		if event.is_action_pressed("ui_cancel"):
			get_viewport().set_input_as_handled()
			cancel_character()
		return
	if is_instance_valid(buffalo_derby): return
	if afk_paused or (not boot_menu and model.street.catching_up()): return
	if boot_menu:
		if event.is_action_pressed("ui_cancel") and new_game_confirmation:
			get_viewport().set_input_as_handled()
			cancel_new_game()
		return
	if model.s.phase == "godzilla" and event is InputEventKey and event.physical_keycode == KEY_SPACE and event.pressed and not event.echo:
		get_viewport().set_input_as_handled()
		serve_godzilla()
	elif campaign_before_tutorial != null and event.is_action_pressed("ui_cancel"):
		get_viewport().set_input_as_handled()
		finish_tutorial()

	elif event.is_action_pressed("ui_cancel") and offline_notice > 0 and model.s.phase == "plan":
		get_viewport().set_input_as_handled()
		dismiss_offline()
	elif event.is_action_pressed("ui_cancel") and (drawer_open or model.s.phase=="guided") and model.s.phase in ["plan","guided"] and is_instance_valid(drawer_close_button) and drawer_close_button.visible:
		get_viewport().set_input_as_handled()
		close_drawer_layer()

func _exit_tree() -> void:
	# Release active playback before the audio server shuts down.
	for player in [music, sfx, order_sound]:
		if is_instance_valid(player):
			player.stop()
			player.stream = null

func dismiss_offline() -> void:
	offline_notice = 0
	render()

func property_card(bar: Dictionary, index: int) -> void:
	var row := HBoxContainer.new()
	row.add_theme_constant_override("separation",8)
	column.add_child(row)
	var exterior := TextureRect.new()
	exterior.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	exterior.texture = Art.frontage(int(bar.type),int(bar.stage))
	exterior.custom_minimum_size = Vector2(100,80)
	exterior.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	row.add_child(exterior)
	var select := button("%s\n%s · %d/3" % [bar.name,StreetContent.TYPES[int(bar.type)].name,bar.stage],select_bar.bind(index),index == model.s.street.selected)
	select.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	row.add_child(select)
