extends SceneTree
const Profile = preload("res://scripts/player_profile.gd")
const PlayerArt = preload("res://scripts/player_art.gd")
const Campaign = preload("res://scripts/campaign.gd")
var output := OS.get_environment("PATTAYA_PREVIEW_DIR")
var app: Control
var failures := 0

func _initialize() -> void:
	call_deferred("run")

func capture(label: String) -> void:
	await process_frame
	await process_frame
	await RenderingServer.frame_post_draw
	root.get_texture().get_image().save_png(output.path_join(label+".png"))

func click(control: Control, touch: bool = false) -> void:
	var point := control.get_global_rect().get_center()
	for down in [true,false]:
		var event: InputEvent
		if touch:
			var tap := InputEventScreenTouch.new()
			tap.position = point
			tap.pressed = down
			event = tap
		else:
			var mouse := InputEventMouseButton.new()
			mouse.button_index = MOUSE_BUTTON_LEFT
			mouse.position = point
			mouse.pressed = down
			event = mouse
		root.push_input(event,true)
		await process_frame

func check(condition: bool, message: String) -> void:
	if not condition:
		failures += 1
		push_error(message)

func find_button(node: Node, text: String) -> Button:
	if node is Button and node.text==text: return node
	for child in node.get_children():
		var found := find_button(child,text)
		if found: return found
	return null

func run() -> void:
	DirAccess.make_dir_recursive_absolute(output)
	app = load("res://main.tscn").instantiate()
	root.add_child(app)
	app.set_process(false)
	app.music.stop()
	app.skip_title_intro()
	await click(find_button(app,"New Game"))
	check(app.character_mode=="new","Pointer opens creator")
	await capture("creator-empty")
	await click(app.character_editor.name_input,true)
	app.character_editor.name_input.text = "Alexandra สุขใจ"
	app.character_editor.name_input.text_changed.emit("Alexandra สุขใจ")
	await click(app.character_editor.get_node("Choice_gender_female"),true)
	await click(app.character_editor.get_node("Choice_skin_tone_deep"),true)
	await click(app.character_editor.get_node("Choice_look_nightlife"),true)
	check(app.character_draft.gender=="female" and app.character_draft.skin_tone=="deep" and app.character_draft.look=="nightlife","Touch selects gender, skin and look")
	await capture("creator-selected")
	var snapshot := JSON.stringify(app.model.s)
	for gender in Profile.GENDERS:
		for look in Profile.LOOKS:
			for tone in Profile.TONES:
				app.character_editor.choose("gender",gender)
				app.character_editor.choose("look",look)
				app.character_editor.choose("skin_tone",tone)
				await capture("creator-%s-%s-%s" % [gender,look,tone])
	check(JSON.stringify(app.model.s)==snapshot,"All previews are read-only")
	await click(app.character_editor.primary)
	check(not app.boot_menu,"Start game creates and opens the campaign")
	app.show_tutorial_hint = false
	app.render()
	await capture("owner-opening")
	await click(app.root_ui.get_node("OwnerProfile"),true)
	check(app.character_mode=="edit","Touch portrait opens profile editor")
	await capture("owner-edit")
	app._notification(Node.NOTIFICATION_WM_GO_BACK_REQUEST)
	check(app.character_mode.is_empty(),"Android Back discards the edit")
	app.open_character()
	var escape := InputEventKey.new()
	escape.keycode = KEY_ESCAPE
	escape.pressed = true
	root.push_input(escape,true)
	check(app.character_mode.is_empty(),"Keyboard Escape closes editor")
	app.boot_menu = true
	app.resume_available = true
	app.render()
	app.request_new_game()
	app.submit_character({"name":"Replacement","gender":"male","skin_tone":"fair","look":"smart"})
	await capture("creator-confirm")
	await click(find_button(app,"Cancel"))
	check(app.character_draft.name=="Replacement" and app.character_mode=="new","Confirmation cancellation retains the draft")
	app.cancel_character()
	app.resume_game()
	app.offline_notice = 0
	app.show_tutorial_hint = false
	for kind in 3:
		for stage in [1,2,3]:
			app.model = Campaign.new(72)
			app.model.s.player = {"name":"Alex","gender":"male" if kind==0 else "female","skin_tone":"medium","look":Profile.LOOKS[stage]}
			var b: Dictionary = app.model.street.selected()
			b.type = kind
			b.stage = stage
			b.equipment.fridge = 4 if stage==3 else 0
			app.render()
			await capture("room-%d-%d" % [kind,stage])
	app.model.s.cash = 100000
	app.model.street.selected().type = 0
	for i in 6: app.model.street.economy.hire_staff(app.model.street.selected(),0)
	check(app.model.street.selected().team.size()==6,"Prestige preview contains six actual hired bartenders")
	for level in [1,2,3,6]:
		app.model.street.selected().prestige_level = level
		app.model.street.selected().type = 0
		app.model.street.selected().stage = 3
		app.render()
		await capture("prestige-%d" % level)
	app.model = Campaign.new(72)
	app.model.s.player = {"name":"Alex","gender":"female","skin_tone":"medium","look":"nightlife"}
	for pose in PlayerArt.POSES:
		app.owner_pose = pose
		app.owner_pose_left = 2.0
		app.owner_pose_bar = 0
		app.render()
		await capture("owner-pose-"+pose)
	app.model.street.selected().open = false
	app.render()
	await capture("owner-closed")
	app.queue_free()
	await process_frame
	print("Player preview failures: ",failures)
	quit(1 if failures else 0)
