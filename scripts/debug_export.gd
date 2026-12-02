extends Node

signal finished(caption: String, detail: String)

var active := false
var prefer_native := true
var dialog: FileDialog
var payload := ""
var was_paused := false

func begin(report: String, filename: String) -> void:
	if active: return
	active = true
	payload = report
	was_paused = get_tree().paused
	get_tree().paused = true
	if OS.has_feature("web"):
		JavaScriptBridge.download_buffer((payload+"\n").to_utf8_buffer(),filename,"application/json")
		finish("Download started","Find the JSON report in your browser downloads and attach it to your bug report.")
		return
	var directory := OS.get_system_dir(OS.SYSTEM_DIR_DOWNLOADS)
	if prefer_native and DisplayServer.has_feature(DisplayServer.FEATURE_NATIVE_DIALOG_FILE):
		# Use the callback URI unchanged. FileDialog's extension handling can
		# append .json to an Android content:// document ID and invalidate it.
		var error := DisplayServer.file_dialog_show("Save debugging report",directory,filename,false,
			DisplayServer.FILE_DIALOG_MODE_SAVE_FILE,["*.json;Debug report;application/json"],native_selected)
		if error!=OK: finish("Save failed","Could not open the save picker: "+error_string(error)+". Tap the version to retry.")
		return
	dialog = FileDialog.new()
	dialog.process_mode = Node.PROCESS_MODE_ALWAYS
	dialog.title = "Save debugging report"
	dialog.access = FileDialog.ACCESS_FILESYSTEM
	dialog.file_mode = FileDialog.FILE_MODE_SAVE_FILE
	dialog.filters = PackedStringArray(["*.json;Debug report;application/json"])
	dialog.current_dir = directory
	dialog.current_file = filename
	dialog.file_selected.connect(save_report)
	dialog.canceled.connect(cancel)
	add_child(dialog)
	dialog.popup_centered_clamped(Vector2i(780,440),.9)

func native_selected(accepted: bool, paths: PackedStringArray, _filter: int) -> void:
	if not active: return
	if not accepted or paths.is_empty(): cancel()
	else: save_report(paths[0])

func save_report(path: String) -> void:
	if not active: return
	# Exporting a report must not overwrite the player's campaign or settings.
	for protected in ["user://campaign.json","user://campaign.backup","user://pre-prestige.json","user://settings.cfg"]:
		if ProjectSettings.globalize_path(path).simplify_path().to_lower()==ProjectSettings.globalize_path(protected).simplify_path().to_lower():
			finish("Save failed","Choose a report file outside the game's save files. Tap the version to retry.")
			return
	var file := FileAccess.open(path,FileAccess.WRITE)
	if file==null:
		finish("Save failed","Could not save the report: "+error_string(FileAccess.get_open_error())+". Tap the version to retry.")
		return
	file.store_string(payload+"\n")
	file.flush()
	var error := file.get_error()
	file.close()
	if error!=OK:
		finish("Save failed","Could not finish writing the report: "+error_string(error)+". Tap the version to retry.")
	else:
		finish("Report saved!","Attach the saved JSON file to your bug report.")

func cancel() -> void:
	if active: finish("Save cancelled","No report was saved. Tap the version to try again.")

func finish(caption: String, detail: String) -> void:
	active = false
	payload = ""
	if is_instance_valid(dialog):
		dialog.hide()
		dialog.queue_free()
		dialog = null
	get_tree().paused = was_paused
	finished.emit(caption,detail)

func _exit_tree() -> void:
	if active: get_tree().paused = was_paused
