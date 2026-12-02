extends Control
## Receives a draft only; never holds or writes a campaign.
const Profile = preload("res://scripts/player_profile.gd")
const PlayerArt = preload("res://scripts/player_art.gd")
const Title = preload("res://scripts/title_screen.gd")
signal changed(profile: Dictionary)
signal submitted(profile: Dictionary)
signal cancelled
var profile := Profile.draft()
var creating := true
var notice := ""
var name_input: LineEdit
var primary: Button
var validation: Label
var preview: Control
var portrait: TextureRect
var choices: Array = []
var look_previews: Array = []

func _ready() -> void:
	size = Vector2(960,540)
	texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	mouse_filter = Control.MOUSE_FILTER_STOP
	var background := ColorRect.new()
	background.color = Color("#100f1c")
	background.size = size
	background.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(background)
	label(Rect2(32,20,880,40),"Create your character" if creating else "Your character",28,Title.CREAM)
	label(Rect2(32,65,880,25),"Your name. Your style. Your little corner of the street.",15,Title.MUTED)
	var plate := Panel.new()
	plate.position = Vector2(32,105)
	plate.size = Vector2(292,341)
	plate.add_theme_stylebox_override("panel",style(Color("#242033"),Color("#514257")))
	add_child(plate)
	preview = Control.new()
	preview.position = Vector2(32,105)
	preview.size = Vector2(292,341)
	preview.mouse_filter = Control.MOUSE_FILTER_IGNORE
	preview.draw.connect(func() -> void: PlayerArt.frame(preview,profile,"idle",Vector2(146,320),1.55))
	add_child(preview)
	portrait = TextureRect.new()
	portrait.position = Vector2(44,117)
	portrait.size = Vector2(64,64)
	portrait.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	portrait.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	portrait.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(portrait)
	label(Rect2(354,100,565,23),"NAME",13,Title.GOLD)
	name_input = LineEdit.new()
	name_input.name = "PlayerName"
	name_input.position = Vector2(354,126)
	name_input.size = Vector2(574,42)
	name_input.max_length = 24
	name_input.placeholder_text = "What should we call you?"
	name_input.text = profile.name
	name_input.accessibility_name = "Your name, 1 to 24 characters"
	name_input.add_theme_font_size_override("font_size",21)
	name_input.add_theme_color_override("font_color",Title.CREAM)
	name_input.add_theme_stylebox_override("normal",style(Color("#292333"),Color("#796477")))
	name_input.text_changed.connect(func(value: String) -> void:
		profile.name = value
		refresh()
		changed.emit(profile.duplicate(true)))
	add_child(name_input)
	label(Rect2(354,180,100,22),"GENDER",13,Title.GOLD)
	for i in 2:
		choice(Rect2(464+i*156,177,146,38),Profile.GENDERS[i].capitalize(),"gender",Profile.GENDERS[i])
	label(Rect2(354,229,565,22),"SKIN TONE",13,Title.GOLD)
	for i in 6:
		var b := choice(Rect2(354+i*97,257,89,43),Profile.TONE_NAMES[i],"skin_tone",Profile.TONES[i])
		var swatch := ColorRect.new()
		swatch.position = Vector2(6,9)
		swatch.size = Vector2(15,25)
		swatch.color = Color(Profile.PALETTES[i][1])
		swatch.mouse_filter = Control.MOUSE_FILTER_IGNORE
		b.add_child(swatch)
		b.add_theme_font_size_override("font_size",13)
		b.text = "    "+Profile.TONE_NAMES[i]
	label(Rect2(354,313,565,22),"LOOK",13,Title.GOLD)
	for i in 4:
		var b := choice(Rect2(354+i*145,339,139,107),"", "look",Profile.LOOKS[i])
		b.tooltip_text = Profile.LOOK_NAMES[i]
		var thumb := TextureRect.new()
		thumb.position = Vector2(39,5)
		thumb.size = Vector2(62,66)
		thumb.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
		thumb.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
		thumb.mouse_filter = Control.MOUSE_FILTER_IGNORE
		b.add_child(thumb)
		look_previews.append(thumb)
		var caption := Label.new()
		caption.position = Vector2(4,76)
		caption.size = Vector2(131,23)
		caption.text = Profile.LOOK_NAMES[i]
		caption.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		caption.add_theme_font_size_override("font_size",14)
		caption.mouse_filter = Control.MOUSE_FILTER_IGNORE
		b.add_child(caption)
	validation = label(Rect2(354,450,574,26),"",13,Title.GOLD)
	var back := action(Rect2(32,481,170,43),"Back" if creating else "Cancel",func() -> void: cancelled.emit())
	back.name = "CharacterBack"
	label(Rect2(218,481,370,42),"Appearance only · free to change later\nGameplay is paused",13,Title.MUTED)
	primary = action(Rect2(680,481,248,43),"Start game" if creating else "Save changes",func() -> void:
		var value := Profile.normalized(profile)
		if Profile.valid(value): submitted.emit(value))
	primary.name = "CharacterSubmit"
	primary.add_theme_stylebox_override("normal",style(Title.MINT,Title.MINT))
	primary.add_theme_stylebox_override("hover",style(Color("#c4ffe9"),Title.CREAM))
	primary.add_theme_stylebox_override("pressed",style(Color("#73d7b9"),Title.GOLD))
	for state in ["font_color","font_hover_color","font_pressed_color","font_focus_color"]: primary.add_theme_color_override(state,Title.INK)
	refresh()
	# Avoid opening the phone keyboard until the name field is tapped.
	back.grab_focus()

func label(rect: Rect2, text: String, font_size: int, color: Color) -> Label:
	var result := Label.new()
	result.position = rect.position
	result.size = rect.size
	result.text = text
	result.add_theme_font_size_override("font_size",font_size)
	result.add_theme_color_override("font_color",color)
	result.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(result)
	return result

func style(fill: Color, edge: Color, width: int = 1) -> StyleBoxFlat:
	var result := StyleBoxFlat.new()
	result.bg_color = fill
	result.border_color = edge
	result.set_border_width_all(width)
	result.set_corner_radius_all(7)
	result.content_margin_left = 8
	result.content_margin_right = 8
	return result

func action(rect: Rect2, text: String, callback: Callable) -> Button:
	var b := Button.new()
	b.position = rect.position
	b.size = rect.size
	b.text = text
	b.add_theme_font_size_override("font_size",17)
	b.add_theme_color_override("font_color",Title.CREAM)
	b.add_theme_stylebox_override("normal",style(Color("#292333"),Color("#796477")))
	b.add_theme_stylebox_override("hover",style(Color("#393347"),Title.MINT))
	b.add_theme_stylebox_override("pressed",style(Color("#374c48"),Title.MINT,2))
	b.add_theme_stylebox_override("focus",style(Color.TRANSPARENT,Title.GOLD,2))
	b.pressed.connect(callback)
	add_child(b)
	return b

func choice(rect: Rect2, text: String, field: String, value: String) -> Button:
	var b := action(rect,text,func() -> void: choose(field,value))
	b.name = "Choice_%s_%s" % [field,value]
	b.accessibility_name = "%s: %s" % [field.replace("_"," "),value]
	b.toggle_mode = true
	choices.append([b,field,value])
	return b

func choose(field: String, value: String) -> void:
	profile[field] = value
	refresh()
	changed.emit(profile.duplicate(true))

func refresh() -> void:
	for entry in choices: entry[0].set_pressed_no_signal(profile[entry[1]]==entry[2])
	portrait.texture = PlayerArt.portrait(profile)
	for i in look_previews.size():
		var look := profile.duplicate(true)
		look.look = Profile.LOOKS[i]
		look_previews[i].texture = PlayerArt.portrait(look)
	preview.queue_redraw()
	primary.disabled = not Profile.valid(Profile.normalized(profile))
	validation.text = notice if not notice.is_empty() else ("Enter a name (1–24 characters)." if primary.disabled else "Ready for your first shift." if creating else "No charge. Your progress stays with you.")
