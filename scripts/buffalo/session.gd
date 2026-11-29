extends RefCounted
## Couples the deterministic race model to the campaign's single cash account.
const Model = preload("res://scripts/buffalo/race_model.gd")
const Finance = preload("res://scripts/finance.gd")

var campaign: RefCounted
var race := Model.new()
var scores: Array = []
var presentation := 0
var message := ""

func _init(owner: RefCounted) -> void:
	campaign = owner
	var saved: Dictionary = owner.s.get("buffalo_derby", {})
	if not saved.is_empty():
		race.load_persistent(saved.records)
		if not saved.visit.is_empty():
			race.restore(saved.visit)
		scores = saved.scores.duplicate(true)
		presentation = int(saved.presentation)

static func valid(data: Variant) -> bool:
	if not data is Dictionary or not data.get("records") is Dictionary or not data.get("visit") is Dictionary:
		return false
	if not Model.saved_integer(data.get("presentation"), 0, 2) or not data.get("scores") is Array or data.scores.size() > 60:
		return false
	for score in data.scores:
		if not score is Dictionary or not score.get("name") is String or str(score.name).length() > 18 or not Model.saved_integer(score.get("net"), 1, 1e12) or not score.get("mode") in [Model.ORIGINAL, Model.FORM]:
			return false
	return data.visit.is_empty() or Model.new().restore(data.visit)

func snapshot() -> Dictionary:
	var visit := {} if race.field.is_empty() else race.snapshot()
	return {"records": race.persistent_data(), "visit": visit, "scores": scores.duplicate(true), "presentation": presentation}

func bank() -> int:
	return int(campaign.s.cash)

func checkpoint(delta: int = 0, reason: String = "") -> bool:
	if campaign.is_sandbox or campaign.s.get("practice", false) or campaign.s.phase != "plan" or (delta < 0 and -delta > bank()):
		message = "This race needs the live campaign and enough shared money."
		return false
	var state: Dictionary = campaign.s
	if reason.is_empty() and race.phase == "RESULTS" and state.get("buffalo_derby", {}).get("visit", {}).get("phase") == "RACING":
		message = "Settle the race before saving its results."
		return false
	var previous: Variant = state.get("buffalo_derby")
	var previous_cash := bank()
	var book: Array = state.street.cashbook.duplicate(true) if delta != 0 else []
	var last_seen: int = state.street.last_seen
	var saved_rng: Variant = state.rng
	state.buffalo_derby = snapshot()
	Finance.change(state, delta, reason, "Buffalo Derby")
	var error: int = campaign.save_game()
	if error == OK:
		message = ""
		return true
	state.cash = previous_cash
	if delta != 0:
		state.street.cashbook = book
	if previous == null:
		state.erase("buffalo_derby")
	else:
		state.buffalo_derby = previous
	state.street.last_seen = last_seen
	state.rng = saved_rng
	message = "Could not save the race (%s). Try again." % error_string(error)
	return false

func start() -> bool:
	if campaign.s.get("buffalo_derby", {}).get("visit", {}).get("phase") == "RACING":
		message = "Finish the paid race before booking another."
		return false
	var before := race.snapshot()
	if not race.start_race(bank()):
		message = "Enter at least one ticket and keep the total within shared cash."
		return false
	if checkpoint(-race.total_stake(), "Buffalo stakes"):
		return true
	race.restore(before)
	return false

func settle() -> bool:
	if race.phase != "RESULTS":
		return false
	var prior: Dictionary = campaign.s.get("buffalo_derby", {}).get("visit", {})
	if prior.get("phase") != "RACING" or int(prior.get("race_number", -1)) != race.race_number or prior.get("mode") != race.mode:
		# A second call for the same committed result is a harmless read.
		return prior.get("phase") == "RESULTS" and int(prior.get("race_number", -1)) == race.race_number and prior.get("mode") == race.mode
	var previous_scores := scores.duplicate(true)
	var remaining := race.auto_remaining
	race.auto_remaining = maxi(0, remaining - 1) if bank() + race.total_return() >= Model.MIN_BET else 0
	for ticket in race.players:
		update_score(ticket)
	if checkpoint(race.total_return(), "Buffalo refunds" if race.void_race else "Buffalo payouts"):
		return true
	scores = previous_scores
	race.auto_remaining = remaining
	return false

func update_score(ticket: Dictionary) -> void:
	if int(ticket.net) <= 0:
		return
	for score in scores:
		if score.mode == race.mode and score.name == ticket.name:
			score.net = maxi(int(score.net), int(ticket.net))
			return
	scores.append({"name": ticket.name, "net": int(ticket.net), "mode": race.mode})
	scores.sort_custom(func(a, b): return int(a.net) > int(b.net))
	var count := 0
	for i in scores.size():
		if scores[i].mode == race.mode:
			count += 1
			if count == 31:
				scores.remove_at(i)
				break
