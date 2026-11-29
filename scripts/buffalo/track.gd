extends Control

const Model = preload("res://scripts/buffalo/race_model.gd")
const PLATE = preload("res://assets/art/buffalo-track.png")
const ATLAS = preload("res://assets/art/buffalo-runners.png")
const INK := Color("#1b111e")
const GOLD := Color("#ffd083")
const TINTS := [Color.WHITE, Color("#d0c3ff"), Color("#ffad71")]
const SILKS := ["ffbc9d", "ff80b2", "71f9d2", "ffdb70", "88bfff", "d7a9ff"]
const LANE_TOP := 120
const LANE_HEIGHT := 29
const GATE := 244
const FINISH := 869

var model: Model
var graphics := 0
var selected: Array = []
var splash_at := -10.0
var visual_time := 0.0
var moving := false
var shown := PackedFloat32Array()

func _ready() -> void:
	mouse_filter = Control.MOUSE_FILTER_IGNORE
	texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	clip_contents = true
	shown.resize(6)
	for i in model.field.size():
		shown[i] = float(model.field[i].position)

func update_track(delta: float) -> void:
	visual_time += delta
	for i in model.field.size():
		shown[i] = move_toward(shown[i], float(model.field[i].position), delta * 86.0)
	queue_redraw()

func draw_words(value: String, x: float, baseline: float, px: int, color: Color) -> void:
	draw_string(get_theme_default_font(), Vector2(x, baseline), value, HORIZONTAL_ALIGNMENT_LEFT, -1, px, color)

func _draw() -> void:
	draw_texture_rect(PLATE, Rect2(Vector2.ZERO, size), false, TINTS[graphics])
	if model.field.is_empty():
		return
	draw_rect(Rect2(0, LANE_TOP, size.x, 174), Color(0.10, 0.04, 0.09, 0.32))
	draw_rect(Rect2(0, LANE_TOP, 183, 174), Color(0.085, 0.046, 0.09, 0.92))
	for i in 7:
		var y := LANE_TOP + i * LANE_HEIGHT
		draw_line(Vector2(184, y), Vector2(size.x, y), Color(0.99, 0.79, 0.57, 0.46), 1)
	for i in 18:
		for j in 2:
			draw_rect(Rect2(FINISH + j * 6, LANE_TOP + i * 9.67, 6, 9.67), GOLD if (i + j) % 2 == 0 else INK)
	draw_words("GATE", 220, 113, 12, GOLD)
	draw_words("FINISH", 853, 113, 12, GOLD)
	draw_line(Vector2(GATE, LANE_TOP), Vector2(GATE, 294), GOLD.darkened(0.25), 1)
	for i in model.field.size():
		draw_runner(i)

func draw_runner(i: int) -> void:
	var runner: Dictionary = model.field[i]
	var color := Color(SILKS[i])
	var y := float(LANE_TOP + i * LANE_HEIGHT)
	var backed := i in selected
	if backed:
		draw_rect(Rect2(0, y + 1, 182, LANE_HEIGHT - 1), color.darkened(0.77))
	draw_rect(Rect2(8, y + 5, 20, 19), color)
	draw_words(str(i + 1), 14, y + 20, 13, INK)
	draw_words(runner.name, 35, y + 19, 12, Color.WHITE)
	var quote := "%d:1" % int(runner.odds)
	if model.phase != "BETTING":
		var rank: int = model.finish_order.find(i) + 1
		if rank > 0:
			quote = "#%d" % rank
		elif runner.fallen:
			quote = "DNF"
		elif model.phase == "RESULTS":
			quote = "–"
	draw_words(quote, 150, y + 19, 12, color)
	var running: bool = moving and not runner.fallen and not runner.finished
	var position: float = float(runner.position) if not moving or runner.fallen or runner.finished else shown[i]
	var x := lerpf(GATE + 2.0, FINISH + 5.0, clampf(position / Model.DISTANCE, 0.0, 1.0))
	var frame := 5 if runner.fallen else (1 + int(position / 8.0) % 4 if running and graphics != 2 else 0)
	var shadow := Color(0.12, 0.06, 0.10, 0.6)
	draw_rect(Rect2(x - 33, y + 24, 33, 3), shadow)
	var factor := 0.67
	var sprite := Rect2(x - 61 * factor, y + 26 - 60 * factor, 64 * factor, 64 * factor)
	var modulate_sprite := Color.WHITE.lerp(color, 0.23)
	if runner.fallen:
		modulate_sprite.a = 0.79
	draw_texture_rect_region(ATLAS, sprite, Rect2(frame * 64, 0, 64, 64), modulate_sprite)
	draw_circle(Vector2(x - 4, y + 24), 2, color)
	var age := visual_time - splash_at
	if i == model.sprinkler_target and age < 0.75:
		for drop in 10:
			var offset := Vector2.from_angle(TAU * drop / 10.0) * (6 + age * 42)
			draw_circle(Vector2(x - 16, y + 13) + offset, 2.2, Color(0.46, 0.97, 1.0, 1.0 - age / 0.75))
