extends SceneTree
## Invoked by tools/test-branding.sh with a disposable pre-rebrand project and data root.
const Campaign = preload("res://scripts/campaign.gd")
const Updates = preload("res://scripts/windows_updates.gd")
const FILES = ["campaign.json","campaign.backup","pre-prestige.json","settings.cfg"]
var failures := 0

func check(condition: bool, message: String) -> void:
	if not condition:
		failures += 1
		push_error(message)

func _initialize() -> void:
	call_deferred("run")

func run() -> void:
	var fixture := OS.get_environment("PATTAYA_BRAND_FIXTURE")
	if fixture.is_empty() or not OS.get_user_data_dir().begins_with(fixture+"/"):
		push_error("Branding fixtures require tools/test-branding.sh isolation")
		quit(1)
		return
	var path_record := fixture.path_join("legacy-path.txt")
	if "--seed" in OS.get_cmdline_user_args():
		check(ProjectSettings.get_setting("application/config/name")=="Pattaya After Hours","Fixture uses old application name")
		var model := Campaign.new(712)
		model.s.cash = 12345
		model.s.day = 42
		check(model.save_game()==OK and model.save_game()==OK,"Seed legacy campaign and backup")
		check(DirAccess.copy_absolute(Campaign.SAVE,Campaign.PRESTIGE_BACKUP)==OK,"Seed career archive")
		var settings := ConfigFile.new()
		settings.set_value("audio","muted",true)
		check(settings.save("user://settings.cfg")==OK,"Seed legacy settings")
		var file := FileAccess.open(path_record,FileAccess.WRITE)
		file.store_string(OS.get_user_data_dir())
		file.close()
	else:
		check(ProjectSettings.get_setting("application/config/name")=="Pattaya Kings","Public application title")
		check(OS.get_user_data_dir()==FileAccess.get_file_as_string(path_record),"Rename retains the exact pre-rebrand user directory")
		var hashes := {}
		for filename in FILES:
			check(FileAccess.file_exists("user://"+filename),"Existing file discoverable: "+filename)
			hashes[filename] = FileAccess.get_sha256("user://"+filename)
		var app = load("res://main.tscn").instantiate()
		root.add_child(app)
		app.set_process(false)
		app.music.stop()
		check(app.boot_menu and app.resume_available and app.muted,"Old save enables Resume and retains mute")
		check(app.model.s.cash==12345 and app.model.s.day==42,"Old campaign progress loaded without reset")
		check(app.title_screen.logo.accessibility_name=="Pattaya Kings","Wordmark has an accessible title")
		var state := JSON.stringify(app.model.s)
		var rng_state: int = app.model.rng.state
		app._process(30.0)
		app.skip_title_intro()
		check(JSON.stringify(app.model.s)==state and app.model.rng.state==rng_state,"Title and elapsed menu time remain read-only")
		for filename in FILES:
			check(FileAccess.get_sha256("user://"+filename)==hashes[filename],"Menu preserves existing bytes: "+filename)
		check(Updates.EXECUTABLE=="PattayaAfterHours.exe" and Updates.ARCHIVE=="PattayaAfterHours-windows-x86_64.zip","Existing Windows update filenames remain compatible")
		var exports := ConfigFile.new()
		check(exports.load("res://export_presets.cfg")==OK,"Read export identities")
		check(exports.get_value("preset.3.options","package/unique_name")=="io.github.rknell.pattayaafterhours","Android update identity retained")
		check(exports.get_value("preset.2.options","application/bundle_identifier")=="io.github.rknell.pattayaafterhours","macOS bundle identity retained")
		app.queue_free()
		await process_frame
	print("Brand upgrade checks: %d failures" % failures)
	quit(1 if failures else 0)
