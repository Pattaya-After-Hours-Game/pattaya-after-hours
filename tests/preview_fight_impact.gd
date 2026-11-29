extends SceneTree
const Fight = preload("res://scripts/fight.gd")
const Campaign = preload("res://scripts/campaign.gd")
var output := OS.get_environment("PATTAYA_PREVIEW_DIR")
var fight: Control

func _initialize() -> void:
	call_deferred("run")

func capture(name_text: String) -> void:
	if is_instance_valid(fight): fight.queue_redraw()
	await process_frame
	await process_frame
	await RenderingServer.frame_post_draw
	root.get_texture().get_image().save_png(output.path_join(name_text+".png"))

func prepare() -> void:
	fight.reset_round()
	fight.countdown = 0
	fight.ai_timer = 999
	fight.held.clear()
	fight.fighters[0].x = 128.0
	fight.fighters[1].x = 149.0

func run() -> void:
	DirAccess.make_dir_recursive_absolute(output)
	fight = Fight.new()
	root.add_child(fight)
	fight.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	fight.set_physics_process(false)
	for mobile in [false,true]:
		fight.mobile_controls = mobile
		prepare()
		await capture("controls-"+("mobile" if mobile else "desktop"))
	fight.mobile_controls = false
	for move in ["jab","lowkick","uppercut","flying_knee","roundhouse","elbow","knee"]:
		prepare()
		if move == "flying_knee":
			fight._jump(fight.fighters[0])
			fight._motion(fight.fighters[0],.10)
		fight._attack(fight.fighters[0],move)
		for i in 15:
			fight._physics_process(.016)
			if i in [5,10,14]: await capture(move+"-%02d" % i)
		for i in 15: fight._physics_process(.016)
		await capture(move+"-air")
		for i in 60: fight._physics_process(.016)
		await capture(move+"-landed")
	fight.queue_free()
	await process_frame
	var app: Control = load("res://main.tscn").instantiate()
	root.add_child(app)
	app.set_process(false)
	app.model = Campaign.new(643)
	app.boot_menu = false
	app.change_tab(5)
	await capture("betting-menu")
	var button: Button = app.root_ui.find_child("ToyboxStake25",true,false)
	button.pressed.emit()
	fight = app.fight
	fight.set_physics_process(false)
	await capture("wager-start")
	assert(app.music.playing and app.music.stream.loop and app.music.volume_db == -2.0, "The ringside track loops at the bout level")
	fight.countdown = 0
	fight.wins[0] = 1
	fight.fighters[1].hp = 0
	fight._physics_process(.016)
	fight._physics_process(1.7)
	await capture("wager-result")
	app.leave_fight(true)
	await capture("betting-settled")
	assert(app.music.playing and app.music.stream == app.STREET_MUSIC and app.music.volume_db == -17.0, "The street soundtrack returns at its regular level")
	app.music.stop()
	app.sfx.stop()
	await create_timer(.2).timeout
	print("Fight and Betting previews: ",output)
	app.queue_free()
	await process_frame
	quit()
