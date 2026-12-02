extends Node

# Browser events are edge-triggered; pagehide and visibilitychange can both fire.
# Keep this node alive while the rest of the tree (including minigames) is paused.
var suspended := false
var resume_pending := false
var requested_hidden := false
var prior_pause := false
var claim_on_return := false
var callback: JavaScriptObject
var bridge: JavaScriptObject

func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	if OS.has_feature("web"):
		callback = JavaScriptBridge.create_callback(browser_changed)
		bridge = JavaScriptBridge.get_interface("PattayaBrowser")
		if bridge != null:
			bridge.listen(callback)
			if not OS.is_userfs_persistent(): bridge.storage_unavailable()

func browser_changed(args: Array) -> void:
	if not args.is_empty(): set_hidden(bool(args[0]))

func set_hidden(hidden: bool) -> void:
	if hidden == requested_hidden: return
	requested_hidden = hidden
	if hidden and suspended:
		resume_pending = false
		return
	var app = get_parent()
	if hidden:
		suspended = true
		resume_pending = false
		prior_pause = get_tree().paused
		claim_on_return = not prior_pause and not app.boot_menu and app.character_mode.is_empty() \
			and app.campaign_before_tutorial == null and app.campaign_before_tuning == null \
			and not is_instance_valid(app.fight) and not is_instance_valid(app.buffalo_derby) \
			and app.event_game < 0 and app.news_issue.is_empty() and not app.supplier_special_open \
			and app.offline_notice == 0 and app.model.s.phase == "plan"
		app._notification(NOTIFICATION_APPLICATION_PAUSED)
		get_tree().paused = true
	else:
		# Discard the first frame's potentially stale delta before waking the game.
		resume_pending = true

func _process(_delta: float) -> void:
	if not resume_pending: return
	resume_pending = false
	call_deferred("finish_resume")

func finish_resume() -> void:
	if not suspended or requested_hidden: return
	# A second hide event before this deferred call cancels the resume.
	if OS.has_feature("web") and bridge != null and bridge.hidden(): return
	var app = get_parent()
	suspended = false
	get_tree().paused = prior_pause
	if claim_on_return:
		app._notification(NOTIFICATION_APPLICATION_RESUMED)
	else:
		app.application_suspended = false
		# Explicit decisions stay frozen. Do not bank their absence for later.
		if not app.boot_menu and app.character_mode.is_empty() and app.campaign_before_tutorial == null and app.campaign_before_tuning == null:
			app.save_state()

func _exit_tree() -> void:
	if OS.has_feature("web") and bridge != null: bridge.unlisten()
	if suspended: get_tree().paused = prior_pause
