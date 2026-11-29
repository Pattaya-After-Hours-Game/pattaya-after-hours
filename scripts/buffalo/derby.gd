extends Control
## Full-screen arcade UI. The session owns tickets, settlement and saving.

signal dismissed
const Session = preload("res://scripts/buffalo/session.gd")
const Model = preload("res://scripts/buffalo/race_model.gd")
const Track = preload("res://scripts/buffalo/track.gd")
const History = preload("res://scripts/buffalo/history_simulation.gd")
const GOLD := Color("#ffd083")
const PINK := Color("#ff80b2")
const TEAL := Color("#71f9d2")
const INK := Color("#1b111e")
const VOID := Color("#130e1a")
const BORDER := Color("#634552")
const WHITE := Color("#f6e4f3")
const MUTED := Color("#c8b2cc")

var host: Control
var session: Session
var race: Model
var stage: Control
var overlay: Control
var track: Track
var notice: Label
var race_time: Label
var water_button: Button
var primary: Button
var tender: Label
var hero: TextureRect
var stake_control: SpinBox
var ticket_total: Label
var quote_label: Label
var people_buttons: Array[Button] = []
var auto_launcher: Button
var draft_names: Array[LineEdit] = []
var selection := 0
var chosen_mode := Model.ORIGINAL
var in_visit := false
var paused := false
var settlement_pending := false
var auto_delay := 3.0
var sample_clock := 0.0
var history: History
var history_meter: Label
var history_phase := 0.0
var auto_strategy: OptionButton
var auto_kind: OptionButton
var auto_count: SpinBox
var auto_amount: SpinBox

func _ready() -> void:
	session = Session.new(host.model)
	race = session.race
	chosen_mode = race.mode
	show_lobby()

func panel(parent: Control, rect: Rect2, fill: Color = INK, border: Color = BORDER) -> Panel:
	return host.pane(parent, rect, fill, border)

func label(parent: Control, rect: Rect2, value: String, px: int = 15, tint: Color = WHITE) -> Label:
	var node: Label = host.abs_text(parent, rect, value, px, tint)
	node.clip_text = true
	node.text_overrun_behavior = TextServer.OVERRUN_TRIM_ELLIPSIS
	return node

func button(parent: Control, rect: Rect2, value: String, callback: Callable, accent := false) -> Button:
	return host.at_button(parent, rect, value, callback, accent)

func select_box(parent: Control, rect: Rect2, values: Array, index: int, callback: Callable = Callable()) -> OptionButton:
	var control := OptionButton.new()
	for value in values:
		control.add_item(str(value))
	control.clip_text = true
	control.fit_to_longest_item = false
	control.add_theme_font_size_override("font_size", 14)
	control.select(index)
	control.position = rect.position
	control.size = rect.size
	if callback.is_valid():
		control.item_selected.connect(callback)
	parent.add_child(control)
	return control

func number(parent: Control, rect: Rect2, value: int, minimum: int, maximum: int, prefix := "") -> SpinBox:
	var control := SpinBox.new()
	control.min_value = minimum
	control.max_value = maximum
	control.step = 1
	control.value = value
	control.prefix = prefix
	control.position = rect.position
	control.size = rect.size
	control.get_line_edit().virtual_keyboard_type = LineEdit.KEYBOARD_TYPE_NUMBER
	parent.add_child(control)
	return control

func money(amount: int) -> String:
	return host.cash(amount)

func rebuild() -> void:
	if is_instance_valid(stage):
		remove_child(stage)
		stage.queue_free()
	stage = panel(self, Rect2(0, 0, 960, 540), VOID, VOID)
	track = null
	hero = null
	water_button = null
	race_time = null
	primary = null
	label(stage, Rect2(20, 3, 300, 46), "Buffalo Derby", 30, GOLD)
	tender = label(stage, Rect2(290, 7, 248, 38), "SHARED CASH  " + money(session.bank()), 16, TEAL)
	button(stage, Rect2(548, 10, 78, 36), "Help", show_help)
	button(stage, Rect2(633, 10, 94, 36), "Records", show_records)
	var looks := select_box(stage, Rect2(734, 10, 94, 36), ["Neon", "Twilight", "Amber"], session.presentation, change_look)
	looks.tooltip_text = "Track presentation"
	button(stage, Rect2(835, 10, 109, 36), "Save & exit" if in_visit else "Back to bar", leave)
	notice = label(stage, Rect2(16, 509, 928, 28), session.message, 14, PINK)

func change_look(index: int) -> void:
	session.presentation = index
	if is_instance_valid(track):
		track.graphics = index
		track.queue_redraw()
	if is_instance_valid(hero): hero.modulate = Track.TINTS[index]

func show_lobby() -> void:
	in_visit = false
	paused = false
	rebuild()
	hero = TextureRect.new()
	hero.texture = Track.PLATE
	hero.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	hero.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_COVERED
	hero.position = Vector2(0, 54)
	hero.size = Vector2(960, 238)
	hero.modulate = Track.TINTS[session.presentation]
	hero.mouse_filter = Control.MOUSE_FILTER_IGNORE
	stage.add_child(hero)
	var portrait := TextureRect.new()
	var cell := AtlasTexture.new()
	cell.atlas = Track.ATLAS
	cell.region = Rect2(64, 0, 64, 64)
	portrait.texture = cell
	portrait.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	portrait.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	portrait.position = Vector2(641, 89)
	portrait.size = Vector2(178, 178)
	portrait.mouse_filter = Control.MOUSE_FILTER_IGNORE
	stage.add_child(portrait)
	panel(stage, Rect2(18, 84, 495, 173), Color("#1b111ee9"), GOLD)
	label(stage, Rect2(36, 95, 430, 28), "TOYBOX  /  TRACKSIDE", 14, TEAL)
	label(stage, Rect2(34, 126, 449, 61), "Under festival lights", 34, GOLD)
	label(stage, Rect2(36, 181, 437, 27), "Six buffaloes per race", 19)
	label(stage, Rect2(36, 214, 437, 25), "All stakes and returns go through the bar.", 15, MUTED)
	label(stage, Rect2(20, 300, 500, 29), "Ticket holders  ·  1–6 local players", 18, GOLD)
	draft_names.clear()
	for i in 6:
		var entry := LineEdit.new()
		entry.position = Vector2(20 + (i % 3) * 179, 334 + floori(i / 3.0) * 49)
		entry.size = Vector2(166, 42)
		entry.max_length = 18
		entry.placeholder_text = "Player %d" % (i + 1)
		if i < race.players.size(): entry.text = str(race.players[i].name)
		elif i == 0: entry.text = "Anong"
		stage.add_child(entry)
		draft_names.append(entry)
	var active := race.phase == "RACING"
	label(stage, Rect2(577, 300, 340, 29), "Race rules", 18, GOLD)
	var rules := select_box(stage, Rect2(577, 334, 176, 42), ["Classic", "Form"], 1 if chosen_mode == Model.FORM else 0, func(index: int):
		chosen_mode = Model.FORM if index == 1 else Model.ORIGINAL
		show_history_button())
	rules.tooltip_text = "Classic ends at the podium. Form adds racing traits, past results and combination bets."
	var new_button := button(stage, Rect2(767, 334, 173, 42), "Open race card", new_visit, not active)
	new_button.disabled = active
	var resume_button := button(stage, Rect2(577, 383, 176, 42), "Resume race" if active else "Continue visit", resume_visit, active)
	resume_button.disabled = race.field.is_empty()
	var form_button := button(stage, Rect2(767, 383, 173, 42), "Build recent form", show_history)
	form_button.name = "BuildRecentForm"
	show_history_button()
	label(stage, Rect2(20, 438, 910, 35), "Classic  ·  Win, Place, Show     /     Form  ·  Racing form, full finish order and combination tickets", 15, MUTED)
	label(stage, Rect2(20, 477, 910, 26), "Minimum ฿2 per ticket  ·  Maximum ฿1,000 per ticket", 14, GOLD)

func show_history_button() -> void:
	var control: Button = stage.get_node("BuildRecentForm")
	control.disabled = chosen_mode != Model.FORM or race.history_seeded
	control.text = "Form built" if race.history_seeded else "Build recent form"

func new_visit() -> void:
	if race.phase == "RACING": return
	var names: Array = []
	for item in draft_names:
		var clean := item.text.strip_edges()
		if not clean.is_empty() and not clean.to_upper() in names: names.append(clean.to_upper())
	race.new_game(names, -1, chosen_mode)
	resume_visit()
	save_visit()

func resume_visit() -> void:
	in_visit = true
	paused = false
	selection = 0
	resume_board()

func resume_board() -> void:
	rebuild()
	track = Track.new()
	track.position = Vector2(0, 54)
	track.size = Vector2(960, 298)
	track.model = race
	track.graphics = session.presentation
	track.moving = race.phase == "RACING" and not paused
	stage.add_child(track)
	for ticket in race.players:
		if int(ticket.stake) > 0:
			for pick in race.ticket_runners(ticket):
				if not int(pick) in track.selected: track.selected.append(int(pick))
	panel(stage, Rect2(0, 352, 960, 155))
	match race.phase:
		"BETTING": build_betting()
		"RACING": build_racing()
		"RESULTS": build_results()
	var lobby := button(stage, Rect2(823, 462, 121, 39), "Track lobby", return_lobby)
	lobby.disabled = settlement_pending
	if race.mode == Model.FORM:
		button(stage, Rect2(12, 68, 124, 35), "Racing form", show_form)

func build_betting() -> void:
	for i in race.field.size():
		var runner := button(stage, Rect2(0, 54 + Track.LANE_TOP + i * Track.LANE_HEIGHT, 183, Track.LANE_HEIGHT), "", select_lane.bind(i))
		runner.add_theme_stylebox_override("normal", StyleBoxEmpty.new())
		runner.add_theme_stylebox_override("hover", host.box(Color(1, 1, 1, 0.15), TEAL))
		runner.add_theme_stylebox_override("pressed", host.box(Color(1, 1, 1, 0.25), GOLD))
		runner.tooltip_text = "Back #%d %s at %d:1" % [i + 1, race.field[i].name, int(race.field[i].odds)]
	ticket_total = label(stage, Rect2(14, 355, 485, 24), "", 13, TEAL)
	people_buttons.clear()
	for i in race.players.size():
		var ticket_button := button(stage, Rect2(14 + (i % 3) * 157, 383 + floori(i / 3.0) * 44, 148, 39), "", select_player.bind(i), i == selection)
		people_buttons.append(ticket_button)
		ticket_button.text_overrun_behavior = TextServer.OVERRUN_TRIM_ELLIPSIS
	var ticket: Dictionary = race.players[selection]
	var kinds: Array = Model.BET_LABELS.slice(0, 7 if race.mode == Model.FORM else 3)
	select_box(stage, Rect2(491, 376, 149, 37), kinds, int(ticket.kind), select_kind)
	label(stage, Rect2(650, 353, 281, 22), "STAKE  ·  0 SITS OUT", 13, GOLD)
	stake_control = number(stage, Rect2(650, 376, 135, 37), int(ticket.stake), 0, Model.MAX_BET, "฿")
	stake_control.value_changed.connect(change_stake)
	var picked := race.ticket_runners(ticket)
	var picks := race.field.map(func(runner): return str(runner.name))
	for i in picked.size():
		select_box(stage, Rect2(491 + i * 152, 418, 145 if picked.size() > 1 else 294, 36), picks, picked[i], change_pick.bind(i))
	quote_label = label(stage, Rect2(14, 474, 450, 26), "", 14, GOLD)
	primary = button(stage, Rect2(491, 462, 176, 39), "", start_race, true)
	auto_launcher = button(stage, Rect2(676, 462, 138, 39), "Auto racing", show_auto)
	update_tickets()

func update_tickets() -> void:
	var total := race.total_stake()
	ticket_total.text = "%s  /  RACE %d   ·   TICKETS %s" % [race.mode_name().to_upper(), race.race_number, money(total)]
	for i in people_buttons.size():
		var holder: Dictionary = race.players[i]
		var stake := int(holder.stake)
		people_buttons[i].text = "%s  ·  %s" % [holder.name, money(stake) if stake > 0 else "Out"]
		people_buttons[i].tooltip_text = "%s  ·  Visit net %s" % [holder.name, signed_money(int(holder.net))]
	quote_label.text = quote(race.players[selection])
	primary.text = "Start · " + money(total)
	primary.disabled = total < Model.MIN_BET or total > session.bank()
	auto_launcher.disabled = session.bank() < Model.MIN_BET
	notice.text = session.message if not session.message.is_empty() else ("Shared cash is below ฿2." if session.bank() < Model.MIN_BET else ("Tickets exceed shared cash." if total > session.bank() else "Stakes are charged when the gates open."))

func select_player(index: int) -> void:
	selection = index
	resume_board()

func select_lane(index: int) -> void:
	change_pick(index, 0)

func select_kind(kind: int) -> void:
	var ticket: Dictionary = race.players[selection]
	var runners := [int(ticket.horse)]
	for i in Model.runner_count(kind) - 1:
		runners.append((int(ticket.horse) + i + 1) % race.field.size())
	race.set_bet(selection, int(ticket.horse), kind, int(ticket.stake), runners)
	resume_board()

func change_pick(index: int, slot: int) -> void:
	var ticket: Dictionary = race.players[selection]
	var runners := race.ticket_runners(ticket)
	var duplicate: int = runners.find(index)
	if duplicate >= 0:
		runners[duplicate] = runners[slot]
	runners[slot] = index
	race.set_bet(selection, int(runners[0]), int(ticket.kind), int(ticket.stake), runners)
	resume_board()

func change_stake(value: float) -> void:
	var ticket: Dictionary = race.players[selection]
	var stake := Model.MIN_BET if int(value) == 1 and int(ticket.stake) == 0 else (0 if int(value) == 1 else int(value))
	race.set_bet(selection, int(ticket.horse), int(ticket.kind), stake, race.ticket_runners(ticket))
	stake_control.set_value_no_signal(stake)
	track.selected.clear()
	for holder in race.players:
		if int(holder.stake) > 0:
			track.selected.append_array(race.ticket_runners(holder))
	track.queue_redraw()
	update_tickets()

func quote(ticket: Dictionary) -> String:
	var stake := int(ticket.stake)
	var odds := int(race.field[int(ticket.horse)].odds)
	var kind := int(ticket.kind)
	if stake == 0: return "This ticket holder is sitting out."
	if kind > 2: return "Potential return  " + money(race.exotic_quote(stake, kind, race.ticket_runners(ticket)))
	var lowest := Model.return_amount(stake, odds, kind, 1, 20 if kind == 1 else 10)
	var highest := Model.return_amount(stake, odds, kind, 1, 25 if kind == 1 else 15)
	return "Potential return  " + (money(lowest) if lowest == highest else "%s–%s" % [money(lowest), money(highest)])

func start_race() -> void:
	if session.start():
		paused = false
		host.tone("gong")
		resume_board()
	else:
		notice.text = session.message

func build_racing() -> void:
	label(stage, Rect2(18, 360, 500, 35), "RACE %d  ·  %s" % [race.race_number, "PAUSED" if paused else "THEY’RE OFF"], 21, GOLD)
	race_time = label(stage, Rect2(18, 403, 670, 31), "", 17, TEAL)
	label(stage, Rect2(18, 440, 455, 36), "Stakes booked  " + money(race.total_stake()), 16)
	primary = button(stage, Rect2(513, 462, 148, 39), "Resume" if paused else "Pause", toggle_pause, true)
	if race.auto_remaining > 0:
		button(stage, Rect2(670, 462, 144, 39), "Stop auto", cancel_auto)
	if race.sprinkler_available():
		water_button = button(stage, Rect2(888, 305, 52, 41), "▣", use_sprinkler)
		water_button.tooltip_text = "Bo’s trackside sprinkler"
		water_button.disabled = paused

func build_results() -> void:
	var heading := "RACE VOID  ·  STAKES REFUNDED" if race.void_race else "RACE %d  ·  OFFICIAL RESULT" % race.race_number
	if settlement_pending: heading = "RACE %d  ·  PAYOUT PENDING" % race.race_number
	label(stage, Rect2(16, 355, 590, 24), heading, 14, TEAL)
	for i in race.results.size():
		var result: Dictionary = race.results[i]
		var net := int(result.net)
		var result_rect := Rect2(14 + (i % 3) * 177, 383 + floori(i / 3.0) * 49, 169, 44)
		panel(stage, result_rect, Color("#2c1e2e"))
		label(stage, Rect2(result_rect.position + Vector2(7, 1), Vector2(155, 19)), str(result.name), 13)
		var caption := "%s   %s" % [money(int(result["return"])), signed_money(net)] if race.players[i].racing else "No ticket"
		label(stage, Rect2(result_rect.position + Vector2(7, 21), Vector2(155, 19)), caption, 14, TEAL if net > 0 else (PINK if net < 0 else MUTED)).tooltip_text = str(result.text)
	label(stage, Rect2(554, 382, 387, 29), "Returned  " + money(race.total_return()), 19, GOLD)
	label(stage, Rect2(554, 417, 387, 25), "Bank change  " + signed_money(race.total_return() - race.total_stake()), 15, WHITE)
	primary = button(stage, Rect2(554, 462, 139, 39), "Retry payout" if settlement_pending else "Next race", settle_result if settlement_pending else next_race, true)
	primary.disabled = not settlement_pending and session.bank() < Model.MIN_BET
	if session.bank() < Model.MIN_BET and not settlement_pending:
		button(stage, Rect2(701, 462, 113, 39), "Final scores", show_scoreboard)
	else:
		button(stage, Rect2(701, 462, 113, 39), "Stop auto" if race.auto_remaining > 0 else "Auto racing", cancel_auto if race.auto_remaining > 0 else show_auto).disabled = settlement_pending
	if settlement_pending: notice.text = session.message
	elif session.bank() < Model.MIN_BET: notice.text = "Visit over. Return to the bar and earn at least ฿2 to race again."
	elif race.auto_remaining > 0: notice.text = "Automatic racing · %d still booked" % race.auto_remaining

func show_scoreboard() -> void:
	var rows := modal("Visit scoreboard")
	line(rows, "Shared cash is below ฿2. Trade at the bar to race again.", MUTED)
	var participants := race.players.duplicate()
	participants.sort_custom(func(a, b): return int(a.net) > int(b.net))
	for ticket in participants:
		line(rows, "%s  ·  %s" % [ticket.name, signed_money(int(ticket.net))], TEAL)

func signed_money(amount: int) -> String:
	return ("+" if amount > 0 else "−" if amount < 0 else "") + money(absi(amount))

func _process(delta: float) -> void:
	if not in_visit or paused or is_instance_valid(overlay) or host.application_suspended:
		if is_instance_valid(history_meter) and history != null and not host.application_suspended: advance_history(delta)
		return
	match race.phase:
		"RACING":
			if race.advance(minf(delta, 0.15)):
				settle_result()
				return
			if is_instance_valid(track): track.update_track(delta)
			if is_instance_valid(race_time):
				race_time.text = "%.1fs   ·   %d across%s" % [race.elapsed, race.finish_order.size(), "   ·   Auto %d" % race.auto_remaining if race.auto_remaining > 0 else ""]
			sample_clock += delta
			if sample_clock >= 4.0:
				sample_clock = 0.0
				save_visit()
		"RESULTS":
			if not settlement_pending and race.auto_remaining > 0 and session.bank() >= Model.MIN_BET:
				auto_delay -= delta
				if auto_delay <= 0.0: next_race()

func settle_result() -> void:
	settlement_pending = not session.settle()
	auto_delay = 3.0
	if not settlement_pending: host.tone("gong")
	resume_board()

func next_race() -> void:
	if race.phase != "RESULTS" or settlement_pending or session.bank() < Model.MIN_BET: return
	race.next_race()
	if race.auto_remaining > 0:
		race.automatic_bets(session.bank())
		if not session.start(): race.auto_remaining = 0
	resume_board()

func toggle_pause() -> void:
	if race.phase != "RACING": return
	paused = not paused
	resume_board()
	if paused: save_visit()

func use_sprinkler() -> void:
	if paused or is_instance_valid(overlay): return
	var target := race.fire_sprinkler()
	if target < 0: return
	host.tone("click")
	if race.phase == "RESULTS":
		settle_result()
	else:
		save_visit()
		water_button.hide()
		track.splash_at = track.visual_time
		notice.text = "#%d %s pulled up after a splash." % [target + 1, race.field[target].name]

func save_visit() -> bool:
	if settlement_pending:
		settle_result()
		return not settlement_pending
	var saved := session.checkpoint()
	if is_instance_valid(notice) and not saved: notice.text = session.message
	return saved

func return_lobby() -> void:
	if settlement_pending: return
	race.auto_remaining = 0
	if save_visit(): show_lobby()

func leave() -> void:
	race.auto_remaining = 0
	if save_visit(): dismissed.emit()

func back() -> void:
	if is_instance_valid(overlay): close_modal()
	elif in_visit and race.phase == "RACING": toggle_pause()
	else: leave()

func modal(title: String) -> VBoxContainer:
	close_modal()
	overlay = panel(self, Rect2(0, 0, 960, 540), Color(0.04, 0.02, 0.07, 0.86), VOID)
	stage.process_mode = Node.PROCESS_MODE_DISABLED
	var page := panel(overlay, Rect2(100, 40, 760, 460), INK, GOLD)
	label(page, Rect2(20, 8, 613, 42), title, 25, GOLD)
	button(page, Rect2(646, 12, 96, 39), "Close", close_modal).grab_focus()
	var scroll := ScrollContainer.new()
	scroll.position = Vector2(20, 62)
	scroll.size = Vector2(720, 381)
	scroll.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	scroll.follow_focus = true
	page.add_child(scroll)
	var rows := VBoxContainer.new()
	rows.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	rows.add_theme_constant_override("separation", 10)
	scroll.add_child(rows)
	return rows

func close_modal() -> void:
	if is_instance_valid(overlay):
		remove_child(overlay)
		overlay.queue_free()
	overlay = null
	if is_instance_valid(stage): stage.process_mode = Node.PROCESS_MODE_INHERIT
	history = null
	history_meter = null

func line(rows: VBoxContainer, value: String, tint: Color = WHITE) -> Label:
	var row := Label.new()
	row.text = value
	row.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	row.add_theme_font_size_override("font_size", 16)
	row.add_theme_color_override("font_color", tint)
	rows.add_child(row)
	return row

func show_help() -> void:
	var rows := modal("How to race")
	line(rows, "Pick a buffalo, a ticket type and a stake. All tickets share the bar’s available cash. Stakes come out at the start and returns go into the same account. Enter 0 to sit out.")
	line(rows, "Win  ·  First place. Return = stake × quoted odds.\nPlace  ·  Top two. Return = stake plus 20–25% of stake × (odds − 1).\nShow  ·  Top three. Return = stake plus 10–15% of stake × (odds − 1).", TEAL)
	line(rows, "Form includes Quinella (first two, either order), Exacta (first two, ordered), Trifecta (first three, ordered) and Box Trifecta (first three, any order). Return = stake × the selected odds, divided by 2 for Quinella or 6 for Box Trifecta.")
	line(rows, "Returns round to the nearest baht. Four withdrawals void the race and refund all tickets. Classic stops at the podium. Form races until every remaining buffalo finishes.")
	line(rows, "Auto racing uses the strategy, stake and race count you select. A zero auto stake uses about 10% of each ticket holder’s share of the available cash, with a ฿2 minimum when affordable. Stop auto keeps any running ticket.")
	line(rows, "Space starts or advances a race. Esc pauses or closes a panel. F1 opens Help, F8 saves, F10 toggles Sound and Alt+Z opens Anong’s worksheet.", MUTED)

func show_form() -> void:
	var rows := modal("Racing form  /  Race %d" % race.race_number)
	line(rows, "Ratings are out of five. Recent finishes are newest first.", MUTED)
	for i in race.field.size():
		var form := race.racing_card(i)
		var record: Dictionary = race.stats.get(str(int(race.field[i].id)), {})
		line(rows, "#%d  %s  ·  %s\nSpeed %d / Stamina %d / Consistency %d  ·  %d starts / %d wins\n%s" % [i + 1, form.name, form.style, form.speed, form.stamina, form.consistency, int(record.get("runs", 0)), int(record.get("wins", 0)), form.recent], Color(Track.SILKS[i]))

func show_records() -> void:
	var mode := race.mode if in_visit else chosen_mode
	var rows := modal("Derby records  /  " + ("Form" if mode == Model.FORM else "Classic"))
	var books: Dictionary = race.persistent_data().records_by_mode[mode]
	line(rows, "%d official races  ·  %d buffaloes in the stable" % [int(books.total_races), race.stable.size()], TEAL)
	line(rows, "Hall of Fame  ·  best net visit by ticket holder", GOLD)
	var entries := session.scores.filter(func(score): return score.mode == mode)
	entries.sort_custom(func(a, b): return int(a.net) > int(b.net))
	if entries.is_empty(): line(rows, "No profitable visits recorded yet.", MUTED)
	for i in mini(entries.size(), 10):
		line(rows, "%d. %s  ·  %s" % [i + 1, entries[i].name, signed_money(int(entries[i].net))])
	line(rows, "Millionaires Club", GOLD)
	var millionaires := entries.filter(func(score): return int(score.net) >= 1_000_000)
	if millionaires.is_empty(): line(rows, "Earn ฿1,000,000 net in one visit to join.", MUTED)
	for score in millionaires: line(rows, "%s  ·  %s" % [score.name, signed_money(int(score.net))])
	line(rows, "Stable statistics  ·  starts / firsts / seconds / thirds", GOLD)
	var keys: Array = books.stats.keys()
	keys.sort_custom(func(a, b): return int(books.stats[a].wins) > int(books.stats[b].wins) if books.stats[a].wins != books.stats[b].wins else int(a) < int(b))
	for key in keys:
		var stats: Dictionary = books.stats[key]
		line(rows, "%s  ·  %d / %d / %d / %d" % [race.stable[int(key)], int(stats.runs), int(stats.wins), int(stats.places), int(stats.shows)])

func show_auto() -> void:
	if race.phase == "RACING" or settlement_pending or session.bank() < Model.MIN_BET: return
	var rows := modal("Automatic racing")
	line(rows, "Each race stakes bar cash for every affordable ticket. You can stop after the current race.", PINK)
	line(rows, "Ticket holders: %d  ·  Shared cash: %s" % [race.players.size(), money(session.bank())], TEAL)
	var controls := Control.new()
	controls.custom_minimum_size.y = 211
	rows.add_child(controls)
	var strategies: Array = Model.AUTO_STRATEGIES if race.mode == Model.FORM else [Model.AUTO_RANDOM, Model.AUTO_FAVOURITE]
	var labels := strategies.map(func(strategy): return Model.AUTO_LABELS[Model.AUTO_STRATEGIES.find(strategy)])
	var default_strategy := maxi(0, strategies.find(race.auto_strategy))
	label(controls, Rect2(0, 0, 324, 25), "RUNNER STRATEGY", 14, GOLD)
	auto_strategy = select_box(controls, Rect2(0, 30, 325, 39), labels, default_strategy, func(index: int):
		auto_strategy.tooltip_text = Model.AUTO_TOOLTIPS[Model.AUTO_STRATEGIES.find(strategies[index])])
	auto_strategy.tooltip_text = Model.AUTO_TOOLTIPS[Model.AUTO_STRATEGIES.find(strategies[default_strategy])]
	var kinds := ["Random Win / Place / Show"] + Model.BET_LABELS.slice(0, 7 if race.mode == Model.FORM else 3)
	label(controls, Rect2(351, 0, 345, 25), "TICKET TYPE", 14, GOLD)
	auto_kind = select_box(controls, Rect2(351, 30, 344, 39), kinds, int(race.auto_kind) + 1)
	label(controls, Rect2(0, 80, 325, 25), "RACES  ·  UP TO 999", 14, GOLD)
	auto_count = number(controls, Rect2(0, 110, 325, 39), 10, 1, 999)
	label(controls, Rect2(351, 80, 345, 25), "STAKE PER TICKET  ·  0 = 10%", 14, GOLD)
	auto_amount = number(controls, Rect2(351, 110, 344, 39), int(race.auto_stake), 0, Model.MAX_BET, "฿")
	button(controls, Rect2(0, 161, 325, 42), "Start automatic racing", func(): start_auto(strategies), true)

func start_auto(strategies: Array) -> void:
	race.auto_strategy = strategies[auto_strategy.selected]
	race.auto_kind = auto_kind.selected - 1
	race.auto_remaining = int(auto_count.value)
	race.auto_stake = 0 if auto_amount.value == 0 else maxi(Model.MIN_BET, int(auto_amount.value))
	close_modal()
	if race.phase == "RESULTS": next_race()
	else:
		race.automatic_bets(session.bank())
		start_race()
		if race.phase != "RACING": race.auto_remaining = 0

func cancel_auto() -> void:
	race.auto_remaining = 0
	save_visit()
	resume_board()

func show_history() -> void:
	if race.history_seeded: return
	var rows := modal("Build recent form")
	line(rows, "Simulate 160 practice races to give the stable a form history. No stakes, payouts or leaderboard entries.", MUTED)
	history_meter = line(rows, "", TEAL)
	var start: Button = host.button("Simulate practice races", func():
		if history == null: history = History.new(race.persistent_data()))
	rows.add_child(start)

func advance_history(delta: float) -> void:
	history_phase += delta
	if history_phase < 0.03: return
	history_phase = 0.0
	history.run_next()
	history_meter.text = "%d / %d practice races" % [history.completed, History.RACE_COUNT]
	if history.completed == History.RACE_COUNT:
		race.load_persistent(history.persistent_data())
		save_visit()
		close_modal()
		show_lobby()

func show_expense_sheet() -> void:
	var rows := modal("Anong’s expense worksheet")
	line(rows, "Lamp oil                 ฿32
Ice on delivery          ฿38
Replacement pen          ฿12
Trackside repairs       Pending", TEAL)
	line(rows, "Press Esc to return to the race.", MUTED)

func _unhandled_key_input(event: InputEvent) -> void:
	if not event is InputEventKey or not event.pressed or event.echo: return
	if event.alt_pressed and event.physical_keycode in [KEY_S, KEY_V, KEY_M, KEY_Z]:
		if event.physical_keycode == KEY_Z: show_expense_sheet()
		else: show_records()
		get_viewport().set_input_as_handled()
		return
	var handled := true
	match event.physical_keycode:
		KEY_ESCAPE: back()
		KEY_F1: show_help()
		KEY_F8:
			if save_visit(): notice.text = "Race saved."
		KEY_F10:
			host.set_sound(false)
			notice.text = "Sound muted" if host.muted else "Sound on"
		KEY_SPACE:
			if not is_instance_valid(overlay) and is_instance_valid(primary) and not primary.disabled:
				primary.pressed.emit()
			else: handled = false
		_: handled = false
	if handled: get_viewport().set_input_as_handled()
