extends RefCounted
const Campaign = preload("res://scripts/campaign.gd")
const Profile = preload("res://scripts/player_profile.gd")
const PlayerArt = preload("res://scripts/player_art.gd")
const Art = preload("res://scripts/art.gd")
const Boot = preload("res://tests/boot_menu_check.gd")

func profile() -> Dictionary:
	return {"name":"ณิชา O’Neil", "gender":"female", "skin_tone":"deep", "look":"smart"}

func write_save(value: Dictionary) -> void:
	var file := FileAccess.open(Campaign.SAVE,FileAccess.WRITE)
	file.store_string(JSON.stringify(value))
	file.close()

func run(test: SceneTree) -> void:
	var valid := profile()
	test.check(Profile.valid(valid) and Profile.valid_name("A".repeat(24)),"Unicode names and the 24-character boundary are supported")
	for value in ["", "   ", " leading", "trailing ", "x".repeat(25), "a\nb", "a\tb", "a"+String.chr(0x202e)+"b", 12, null]:
		var bad := valid.duplicate(true)
		bad.name = value
		test.check(not Profile.valid(bad),"Reject invalid name: "+str(value))
	for field in ["gender","skin_tone","look"]:
		for value in [null, 0, true, [], {}, "unknown"]:
			var bad := valid.duplicate(true)
			bad[field] = value
			test.check(not Profile.valid(bad),"Reject malformed profile field "+field)
	var model = Campaign.new(711)
	test.check(not model.s.has("player"),"Old and noninteractive fresh models have no invented identity")
	var before: Dictionary = model.s.duplicate(true)
	var rng_before: int = model.rng.state
	test.check(model.update_player(valid)==OK,"Cosmetic profile commits through the save transaction")
	var after: Dictionary = model.s.duplicate(true)
	after.erase("player")
	after.street.last_seen = before.street.last_seen
	after.rng = before.rng
	test.check(after==before and model.rng.state==rng_before,"Profile changes preserve all business state and RNG")
	var restored = Campaign.new(712)
	test.check(restored.load_game() and restored.s.player==valid,"Profile survives save/load")
	test.check(model.tuning_copy().s.player==valid,"Campaign copies retain player identity")
	before = model.s.duplicate(true)
	var saved := FileAccess.get_file_as_string(Campaign.SAVE)
	var backup := FileAccess.get_file_as_string(Campaign.BACKUP)
	DirAccess.make_dir_recursive_absolute(Campaign.SAVE+".tmp")
	var changed := valid.duplicate(true)
	changed.name = "Changed"
	test.check(model.update_player(changed)!=OK and model.s==before and model.rng.state==rng_before,"Failed profile save leaves the old live identity and RNG intact")
	test.check(FileAccess.get_file_as_string(Campaign.SAVE)==saved and FileAccess.get_file_as_string(Campaign.BACKUP)==backup,"Failed profile save preserves both campaign files")
	DirAccess.remove_absolute(Campaign.SAVE+".tmp")
	# Even a final rename failure must restore the existing replacement backup.
	DirAccess.rename_absolute(Campaign.SAVE,Campaign.SAVE+".held")
	DirAccess.make_dir_recursive_absolute(Campaign.SAVE)
	var replacement = Campaign.new(123)
	test.check(replacement.save_game(true)!=OK and FileAccess.get_file_as_string(Campaign.BACKUP)==backup,"Failed new-game primary commit restores the old backup")
	DirAccess.remove_absolute(Campaign.SAVE)
	DirAccess.rename_absolute(Campaign.SAVE+".held",Campaign.SAVE)
	DirAccess.remove_absolute(Campaign.SAVE+".tmp")
	for bad in [null, {}, {"name":"Alex"}, {"name":"Alex","gender":"female","look":"smart","skin_tone":"invalid"}]:
		var malformed := before.duplicate(true)
		malformed.player = bad
		write_save(malformed)
		test.check(model._read(Campaign.SAVE)==null,"Malformed optional profiles are rejected by the campaign reader")
	before.erase("player")
	write_save(before)
	test.check(restored.load_game() and not restored.s.has("player"),"Schema-17 saves without identity stay unchanged")
	model = load("res://tests/prestige_check.gd").new().prepared()
	model.s.player = valid.duplicate(true)
	test.check(model.start_next_season("locals",1).begins_with("Season 2") and model.s.player==valid,"Prestige preserves owner name and all appearance choices")
	# All variants render through the production skin masks; clothes cannot change.
	for gender in Profile.GENDERS:
		for look in Profile.LOOKS:
			var choice := valid.duplicate(true)
			choice.gender = gender
			choice.look = look
			var id := Profile.art_id(choice)
			var original := Art.texture(id).get_image()
			var mask := Art.texture(id+"-skin").get_image()
			for tone in Profile.TONES:
				choice.skin_tone = tone
				test.check(Profile.valid(choice) and PlayerArt.texture(choice)!=null and PlayerArt.portrait(choice)!=null,"Complete character variant: "+id+" "+tone)
			var result := PlayerArt.texture(choice).get_image()
			var untouched := true
			var recoloured := 0
			for y in original.get_height():
				for x in original.get_width():
					if mask.get_pixel(x,y).a<.5:
						untouched = untouched and original.get_pixel(x,y)==result.get_pixel(x,y)
					elif original.get_pixel(x,y)!=result.get_pixel(x,y): recoloured += 1
			test.check(untouched and recoloured>100,"Only authored skin pixels change: "+id)
	for path in [Campaign.SAVE,Campaign.BACKUP]:
		if FileAccess.file_exists(path): DirAccess.remove_absolute(path)
	var app := Boot.new().launch(test)
	app.skip_title_intro()
	before = app.model.s.duplicate(true)
	rng_before = app.model.rng.state
	app.request_new_game()
	test.check(app.character_editor.primary.disabled,"Empty name cannot start a campaign")
	app.character_editor.name_input.text = "  ณิชา O’Neil  "
	app.character_editor.name_input.text_changed.emit("  ณิชา O’Neil  ")
	app.character_editor.choose("gender","female")
	app.character_editor.choose("skin_tone","deep")
	app.character_editor.choose("look","smart")
	app._process(60.0)
	app.save_state()
	app._notification(MainLoop.NOTIFICATION_APPLICATION_PAUSED)
	app._notification(MainLoop.NOTIFICATION_APPLICATION_RESUMED)
	test.check(app.model.s==before and app.model.rng.state==rng_before and not FileAccess.file_exists(Campaign.SAVE),"Creation, preview and mobile lifecycle are paused and unsaved")
	DirAccess.make_dir_recursive_absolute(Campaign.SAVE+".tmp")
	app.character_editor.primary.pressed.emit()
	test.check(app.boot_menu and app.character_mode=="new" and app.character_draft.name==valid.name and app.model.s==before,"Failed first save retains the named draft and old model")
	DirAccess.remove_absolute(Campaign.SAVE+".tmp")
	app.character_editor.primary.pressed.emit()
	test.check(not app.boot_menu and app.model.s.player==valid and app.model.s.cash==228 and app.model.street.selected().stock==12,"Creator starts a personalised campaign with normal opening resources")
	app.show_tutorial_hint = false
	app.render()
	saved = FileAccess.get_file_as_string(Campaign.SAVE)
	before = app.model.s.duplicate(true)
	rng_before = app.model.rng.state
	app.open_character()
	app.character_editor.choose("look","nightlife")
	app._process(60)
	app.save_state()
	app.claim_away_time(int(Time.get_unix_time_from_system())+300)
	app._notification(MainLoop.NOTIFICATION_APPLICATION_PAUSED)
	app._notification(MainLoop.NOTIFICATION_APPLICATION_RESUMED)
	test.check(app.model.s==before and app.model.rng.state==rng_before and FileAccess.get_file_as_string(Campaign.SAVE)==saved,"Editing cannot trade, autosave, claim away time or change live identity")
	app.cancel_character()
	test.check(app.model.s==before and app.character_mode.is_empty(),"Cancel discards appearance changes")
	app.open_character()
	app.character_editor.choose("look","nightlife")
	app.character_editor.primary.pressed.emit()
	test.check(app.character_mode.is_empty() and app.model.s.player.look=="nightlife" and app.model.s.cash==228,"Free profile edits persist and return to the bar")
	var committed := JSON.stringify(app.model.s)
	app.confirm_character_game()
	test.check(JSON.stringify(app.model.s)==committed,"Stale replacement confirmation cannot restart an active campaign")
	app.owner_pose_left = 0
	app.street_action("serve")
	test.check(app.owner_pose=="serve" and app.owner_pose_left>0,"A real manually served drink triggers the owner's pouring pose")
	app.owner_pose_left = 0
	app.street_action("serve")
	test.check(app.owner_pose_left==0,"Cooldown failure cannot trigger a pouring pose")
	app.street_action("welcome")
	test.check(app.owner_pose=="welcome" and app.owner_pose_left>0,"A successful Welcome triggers the greeting pose")
	app.model.street.tick(35)
	app.street_action("chat")
	test.check(app.owner_pose=="chat" and app.owner_pose_left>0,"A successful Chat triggers the chatting pose")
	app.model.s.street.bars.append(app.model.street.make_bar(0,1))
	app.model.s.street.bars[1].merge(app.model.street.economy.new_fields())
	app.select_bar(1)
	test.check(app.city.owner_pose=="idle","Changing venues never replays an owner's action in another bar")
	# Use real opening orders rather than relying on random arrivals at a new lease.
	app.model = Campaign.new(72)
	app.model.s.player = valid.duplicate(true)
	app.model.s.cash = 10000
	app.model.street.economy.hire_staff(app.model.street.selected(),0)
	app.owner_pose_left = 0
	app.model.street.tick(1)
	app.render()
	test.check(app.model.street.selected().team[0].drinks_served>0 and app.city.owner_pose=="idle","Actual bartender sales do not animate the owner")
	app.model.street.selected().open = false
	app.city.owner_pose = "serve"
	test.check(app.city.owner_state(app.model.street.selected())=="idle","Closed venues suppress action poses")
	app.model.s.street.afk_catchup = {"seconds":10,"remaining":10,"cash":228,"day":1}
	app.open_character()
	test.check(app.character_mode.is_empty(),"Pending catch-up blocks profile editing")
	app.model.s.street.afk_catchup = {}
	app.model.s.phase = "guided_choice"
	app.open_character()
	test.check(app.character_mode.is_empty(),"Interactive decisions cannot open the editor")
	app.model.s.phase = "plan"
	app.start_tutorial()
	app.open_character()
	test.check(app.character_mode.is_empty(),"Practice cannot edit the saved owner")
	app.finish_tutorial()
	Boot.new().close(app)
	await test.process_frame
