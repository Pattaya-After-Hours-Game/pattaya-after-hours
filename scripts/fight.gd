extends Control

const Art = preload("res://scripts/art.gd")

signal finished(won: bool)
signal decided(won: bool)
signal sound(kind: String)
const FLOOR = 126.0
const ATTACKS = {
	"jab": [0.085,0.10,0.17,36,8,6.0],
	"kick":[0.16,0.12,0.26,46,15,13.0],
	"uppercut":[0.16,0.10,0.32,34,18,10.0],
	"lowkick":[0.12,0.12,0.25,40,12,9.0],
	"flying_knee":[0.09,0.24,0.20,46,19,16.0],
	"roundhouse":[0.28,0.11,0.39,45,22,17.0],
	"knee":[0.18,0.10,0.34,25,20,11.0],
	"elbow":[0.20,0.10,0.42,24,24,14.0],
}
const CONTACT_POSES = {"jab":6,"kick":7,"uppercut":6,"roundhouse":7,"lowkick":7,"flying_knee":12,"knee":12,"elbow":8}
const RIVALS = [["JUNO",Color("#ab8bfa"),Color("#ef947b"),0.39],["VEGA",Color("#ff6a93"),Color("#c88570"),0.30],["ORCHID",Color("#ffc474"),Color("#cda086"),0.25]]
const BUTTONS = [["left","LEFT",22,"A / ←"],["right","RIGHT",98,"D / →"],
	["jump","JUMP",174,"W / ↑"],["guard","CROUCH",250,"S / ↓"],
	["jab","PUNCH",636,"J"],["kick","KICK",712,"K"],["elbow","ELBOW",788,"L"]]
const MOBILE_BUTTONS = [["jab","PUNCH",Rect2(732,450,68,64)],
	["kick","KICK",Rect2(807,408,68,64)],["elbow","ELBOW",Rect2(878,454,68,64)]]
const PAD_CELL = 60
const PAD = Rect2(24,346,PAD_CELL*3,PAD_CELL*3)
const PAD_BUTTONS = [[Vector2i.LEFT,"left","◀",""],[Vector2i.RIGHT,"right","▶",""],
	[Vector2i.UP,"jump","▲","JUMP"],[Vector2i.DOWN,"guard","▼","CROUCH"]]
const MOUSE_POINTER = -1
const NO_PAD_POINTER = -2
const KEYS = {KEY_A:"left", KEY_LEFT:"left", KEY_D:"right", KEY_RIGHT:"right", KEY_W:"jump", KEY_UP:"jump",
	KEY_S:"guard", KEY_DOWN:"guard", KEY_J:"jab", KEY_K:"kick", KEY_L:"elbow"}
var fighters: Array[Dictionary] = []
var wins := [0,0]
var round_number := 1
var rival_index := 0
var circuit := false
var time_left := 45.0
var countdown := 1.4
var next_round := 0.0
var ai_timer := 0.5
var ai_guard := 0.0
var elapsed := 0.0
var over := false
var result := false
var announced := ""
var held := {}
var touches := {}
var mobile_controls := OS.has_feature("mobile")
var pad_pointer := NO_PAD_POINTER
var pad_direction := Vector2i.ZERO
var sparks: Array[Dictionary] = []
var flash := 0.0
var hitstop := 0.0
var shake := 0.0
var impact_text := ""
var impact_time := 0.0
var buffered := {}
var wager_stake := 0
var wager_notice := ""
var wager_pending := false
var rng := RandomNumberGenerator.new()
var font = ThemeDB.fallback_font

func _ready() -> void:
	mouse_filter = Control.MOUSE_FILTER_STOP
	texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	rng.randomize()
	reset_round()

func reset_round() -> void:
	fighters = []
	for x in [88.0,232.0]:
		fighters.append({"x":x,"y":FLOOR,"vy":0.0,"vx":0.0,"down":0.0,"launched":false,"hp":100,"facing":1 if x < 100 else -1,
			"move":"","timer":0.0,"hit":false,"stun":0.0,"guard":false,"crouch":false,"motion":0})
	time_left = 45.0
	countdown = 1.4
	next_round = 0.0
	ai_timer = 0.42
	ai_guard = 0
	announced = ""
	buffered.clear()
	hitstop = 0.0
	shake = 0.0
	impact_time = 0.0
	sparks.clear()

func _notification(what: int) -> void:
	if what == NOTIFICATION_APPLICATION_FOCUS_OUT:
		held.clear()
		touches.clear()
		buffered.clear()
		pad_pointer = NO_PAD_POINTER
		pad_direction = Vector2i.ZERO

func _input(event: InputEvent) -> void:
	if event is InputEventKey and KEYS.has(event.physical_keycode):
		if event.echo: return
		get_viewport().set_input_as_handled()
		var key: String = KEYS[event.physical_keycode]
		if event.pressed:
			buffer(key)
			held[event.physical_keycode] = key
			if over and key == "jab": finished.emit(result)
		else:
			held.erase(event.physical_keycode)
	elif event is InputEventKey and event.pressed and event.keycode == KEY_ESCAPE:
		get_viewport().set_input_as_handled()
		finished.emit(result)
	elif event is InputEventScreenTouch:
		get_viewport().set_input_as_handled()
		if event.pressed and not event.canceled:
			activate(event.position,event.index)
		else:
			release_pointer(event.index)
	elif event is InputEventScreenDrag:
		drag_pointer(event.position,event.index)
		get_viewport().set_input_as_handled()
	elif event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.device != InputEvent.DEVICE_ID_EMULATION:
		get_viewport().set_input_as_handled()
		if event.pressed:
			activate(event.position,MOUSE_POINTER)
		else:
			release_pointer(MOUSE_POINTER)
	elif mobile_controls and event is InputEventMouseMotion and event.device != InputEvent.DEVICE_ID_EMULATION:
		drag_pointer(event.position,MOUSE_POINTER)

func activate(point: Vector2, index: int) -> void:
	point = to_canvas(point)
	if exit_rect().has_point(point):
		finished.emit(result)
	elif over:
		if Rect2(345,281,270,82).has_point(point): finished.emit(result)
	elif mobile_controls and PAD.has_point(point):
		if pad_pointer == NO_PAD_POINTER:
			pad_pointer = index
			update_pad(point)
	else:
		var action := _action_at_canvas(point)
		if not mobile_controls or not action.is_empty():
			touches[index] = action
			buffer(action)

func drag_pointer(point: Vector2, index: int) -> void:
	if index == pad_pointer:
		update_pad(to_canvas(point))
	elif touches.has(index):
		var action := action_at(point)
		if mobile_controls and action != touches[index]:
			buffer(action)
		touches[index] = action

func release_pointer(index: int) -> void:
	if pad_pointer == index:
		pad_pointer = NO_PAD_POINTER
		pad_direction = Vector2i.ZERO
	touches.erase(index)

func update_pad(point: Vector2) -> void:
	var direction := Vector2i.ZERO
	if PAD.has_point(point):
		direction = Vector2i((point-PAD.position)/PAD_CELL)-Vector2i.ONE
	if direction.y < 0 and pad_direction.y >= 0:
		buffer("jump")
	pad_direction = direction

func exit_rect() -> Rect2:
	return Rect2(864,84,72,44) if mobile_controls else Rect2(880,465,72,61)

func to_canvas(point: Vector2) -> Vector2:
	return (point-global_position)/(size/Vector2(960,540))

func action_at(point: Vector2) -> String:
	return _action_at_canvas(to_canvas(point))

func _action_at_canvas(point: Vector2) -> String:
	for item in MOBILE_BUTTONS if mobile_controls else BUTTONS:
		var rect: Rect2 = item[2] if mobile_controls else Rect2(item[2],464,68,60)
		if rect.has_point(point): return item[0]
	return ""

func buffer(key: String) -> void:
	if key in ["jab","kick","elbow","jump"]:
		buffered[key] = elapsed + 0.17

func pressed(key: String) -> bool:
	if float(buffered.get(key,-1.0)) >= elapsed or key in held.values() or key in touches.values():
		return true
	match key:
		"left": return pad_direction.x < 0
		"right": return pad_direction.x > 0
		"jump": return pad_direction.y < 0
		"guard": return pad_direction.y > 0
	return false

func _physics_process(delta: float) -> void:
	elapsed += delta
	flash = maxf(0,flash-delta)
	for i in range(sparks.size()-1,-1,-1):
		sparks[i].life -= delta
		sparks[i].p += sparks[i].v * delta
		if sparks[i].life <= 0: sparks.remove_at(i)
	shake = maxf(0,shake-delta*28)
	impact_time = maxf(0,impact_time-delta)
	queue_redraw()
	if hitstop > 0:
		hitstop = maxf(0,hitstop-delta)
		return
	if over: return
	if next_round > 0:
		for f in fighters: _motion(f,delta)
		next_round -= delta
		if next_round <= 0:
			if wins[0] >= 2 or wins[1] >= 2:
				if circuit and wins[0] >= 2 and rival_index < RIVALS.size() - 1:
					rival_index += 1
					wins = [0,0]
					round_number = 1
					reset_round()
				else:
					over = true
			else:
				round_number = wins[0]+wins[1]+1
				reset_round()
		return
	if countdown > 0:
		countdown -= delta
		return
	var me := fighters[0]
	var cpu := fighters[1]
	time_left = maxf(0,time_left-delta)
	var distance := absf(me.x - cpu.x)
	me.facing = 1 if me.x < cpu.x else -1
	cpu.facing = -me.facing
	me.crouch = pressed("guard") and me.y == FLOOR and me.vy == 0 and me.move.is_empty() and me.stun <= 0 and me.down <= 0
	me.guard = me.crouch
	var move := int(pressed("right")) - int(pressed("left"))
	_walk(me,move,delta)
	if pressed("jump"):
		_jump(me)
		buffered.erase("jump")
	for button in ["elbow","kick","jab"]:
		var action: String = button
		if me.crouch:
			if button == "kick": action = "lowkick"
			if button == "jab": action = "uppercut"
		elif button == "kick":
			if me.y < FLOOR or me.vy < 0: action = "flying_knee"
			elif move == me.facing: action = "roundhouse"
		elif button == "jab" and move == me.facing and distance < 25:
			action = "knee"
		if pressed(button) and _attack(me,action):
			buffered.erase(button)
			break
	ai_timer -= delta
	ai_guard -= delta
	cpu.crouch = ai_guard > 0 and cpu.y == FLOOR and cpu.move.is_empty() and cpu.stun <= 0 and cpu.down <= 0
	cpu.guard = cpu.crouch
	var ai_move := int(cpu.facing) if distance > 31 else -int(cpu.facing) if distance < 16 else 0
	_walk(cpu,ai_move,delta * (0.75 + rival_index * 0.11))
	if ai_timer <= 0:
		ai_timer = float(RIVALS[rival_index][3]) + rng.randf_range(0.07,0.35)
		var chance := rng.randf()
		if distance > 46 and chance < [0.10,0.60,0.27][rival_index]:
			_jump(cpu)
		elif distance < 44 and (chance < [0.32,0.13,0.21][rival_index] or (me.move in ["elbow","knee"] and chance < 0.55)):
			ai_guard = [0.54,0.29,0.38][rival_index]
		elif distance < 52:
			var likes_kicks: bool = chance > [0.71,0.49,0.24][rival_index]
			var attack := "kick" if distance > 24 or likes_kicks else "jab"
			if cpu.y < FLOOR:
				attack = "flying_knee"
			elif me.crouch and chance > 0.5:
				attack = "lowkick"
			elif me.y < FLOOR and distance < 27:
				attack = "uppercut"
			elif distance < 24 and chance > 0.57:
				attack = "elbow" if likes_kicks else "knee"
			elif distance >= 30 and chance > 0.86:
				attack = "roundhouse"
			_attack(cpu,attack)
	_resolve(me,cpu,delta)
	_resolve(cpu,me,delta)
	if absf(me.x-cpu.x) < 15 and absf(me.y-cpu.y) < 13:
		var middle: float = clampf((me.x+cpu.x)/2,23,297)
		me.x = middle - me.facing * 7.5
		cpu.x = middle - cpu.facing * 7.5
	if me.hp <= 0 or cpu.hp <= 0 or time_left <= 0:
		if me.hp == cpu.hp:
			announced = "DRAW"
		else:
			wins[0 if me.hp > cpu.hp else 1] += 1
			announced = "DECISION" if time_left <= 0 else "K.O."
		if wins[1] >= 2 or (wins[0] >= 2 and (not circuit or rival_index == RIVALS.size()-1)):
			result = wins[0] > wins[1]
			decided.emit(result)
		sound.emit("gong")
		next_round = 1.65

func _walk(f: Dictionary,dir: int,delta: float) -> void:
	f.motion = 0
	if f.stun > 0 or f.down > 0 or f.launched or not f.move.is_empty() or f.guard: return
	f.motion = dir
	if f.y < FLOOR: return
	f.x = clampf(f.x + dir*91*delta,12,308)

func _jump(f: Dictionary) -> void:
	if f.y == FLOOR and f.stun <= 0 and f.down <= 0 and f.move.is_empty() and not f.guard:
		f.vy = -165
		f.vx = f.motion * 95.0

func _attack(f: Dictionary,action: String) -> bool:
	if not ATTACKS.has(action) or f.stun > 0 or f.down > 0 or f.launched or not f.move.is_empty(): return false
	if f.guard and action not in ["uppercut","lowkick"]: return false
	if action == "flying_knee" and f.y == FLOOR and f.vy >= 0: return false
	if action in ["elbow","knee"] and (f.y < FLOOR or f.vy < 0): return false
	f.guard = false
	f.crouch = false
	f.move = action
	f.timer = 0.0
	f.hit = false
	if action == "flying_knee": f.vx = f.facing * 125.0
	return true

# Airborne motion continues through hit stun and the round's K.O. pause.
func _motion(f: Dictionary,delta: float) -> void:
	f.x = clampf(f.x + f.vx*delta,12,308)
	if f.vy != 0 or f.y < FLOOR:
		f.y = minf(FLOOR,f.y + f.vy*delta)
		f.vy += 445*delta
		if f.y == FLOOR and f.vy > 0:
			f.vy = 0.0
			if f.launched:
				f.launched = false
				f.down = 0.38
				shake = maxf(shake,3.0)
				if f.hp > 0: sound.emit("impact")
	else:
		f.vx = move_toward(f.vx,0,420*delta)
		f.down = maxf(0,f.down-delta)

func _resolve(f: Dictionary,other: Dictionary,delta: float) -> void:
	_motion(f,delta)
	f.stun = maxf(0,f.stun-delta)
	if f.move.is_empty(): return
	var timing: Array = ATTACKS[f.move]
	var previous: float = f.timer
	f.timer += delta
	# Sweep the active window, so a slow frame cannot skip a punch.
	if f.timer >= timing[0] and previous < timing[0]+timing[1] and not f.hit:
		var gap: float = (other.x-f.x)*f.facing
		var vertical: float = f.y-other.y
		var reaches: bool = gap >= -6 and gap < timing[3] and absf(vertical) < 25
		if f.move == "uppercut": reaches = gap >= -6 and gap < timing[3] and vertical > -13 and vertical < 43
		if f.move == "lowkick": reaches = gap >= -6 and gap < timing[3] and absf(vertical) < 12
		if f.move == "flying_knee": reaches = gap >= -6 and gap < timing[3] and vertical > -44 and vertical < 22
		if other.down > 0 or other.hp <= 0: reaches = false
		if f.move == "roundhouse" and other.crouch: reaches = false
		if reaches:
			f.hit = true
			var contact := Vector2(other.x,other.y-(9 if f.move == "lowkick" else 34))
			var blocked: bool = other.guard and other.facing == -f.facing
			var damage: int = maxi(1,int(timing[4] / 5.0)) if blocked else timing[4]
			other.hp = maxi(0, other.hp-damage)
			other.x = clampf(other.x + f.facing * timing[5] * (0.4 if blocked else 1.0),12,308)
			other.stun = 0.15 if blocked else (0.30 if f.move == "jab" else 0.40)
			other.vx = f.facing * (22.0 if blocked else 62.0)
			if not blocked:
				other.move = ""
				other.guard = false
				other.crouch = false
				if f.move == "uppercut":
					other.vy = -205.0
					other.vx = f.facing * 112.0
					other.y = minf(other.y,FLOOR-1)
					other.launched = true
					other.stun = 0.9
				elif f.move == "lowkick":
					other.down = 0.32
					other.stun = 0.42
			hitstop = 0.045 if blocked else (0.065 if f.move == "jab" else 0.095)
			shake = 2.0 if blocked else (4.0 if f.move == "jab" else 7.0)
			impact_text = "BLOCK" if blocked else {"jab":"JAB","kick":"BODY KICK","uppercut":"UPPERCUT","lowkick":"LOW KICK","flying_knee":"FLYING KNEE","roundhouse":"ROUNDHOUSE","knee":"KNEE","elbow":"ELBOW"}[f.move]
			impact_time = 0.55
			flash = 0.11
			sound.emit("block" if blocked else "impact")
			for i in 10:
				sparks.append({"p":contact,"v":Vector2(rng.randf_range(-77,77),rng.randf_range(-72,39)),"attack":f.move,
					"life":rng.randf_range(0.13,0.39),"color":Color("#75ffed") if blocked else Color("#ffcb79")})
	if f.timer >= timing[0]+timing[1]+timing[2]: f.move = ""

func frame_index(f: Dictionary) -> int:
	if f.launched: return 9
	if f.hp <= 0 or f.down > 0: return 10
	if over or next_round > 0:
		if f.hp > fighters[1 if f == fighters[0] else 0].hp: return 11
	if f.stun > 0: return 4 if f.guard else 9
	if not f.move.is_empty():
		var timing: Array = ATTACKS[f.move]
		if f.timer < timing[0]: return 5
		if f.timer < timing[0]+timing[1]: return CONTACT_POSES[f.move]
		return 5 if f.timer < timing[0]+timing[1]+timing[2]*.5 else 0
	if f.y < FLOOR: return 3
	if f.guard: return 4
	if f.motion: return 1+int(elapsed*8)%2
	return 0

func panel(rect: Rect2, fill: Color, border: Color = Color("#986748")) -> void:
	draw_rect(rect,fill)
	draw_rect(rect,border,false,1)

func label_at(x: float,y: float,value: String,px: int,tint: Color) -> void:
	draw_string(font,Vector2(x,y),value,HORIZONTAL_ALIGNMENT_LEFT,-1,px,tint)

func centered(x: float,y: float,value: String,px: int,tint: Color) -> void:
	var width := font.get_string_size(value,HORIZONTAL_ALIGNMENT_LEFT,-1,px).x
	label_at(x-width/2,y,value,px,tint)

func draw_mobile_controls(neon: Color, gold: Color) -> void:
	var hub := PAD.get_center()
	var fill := Color("#211b29")
	var edge := gold.darkened(.45)
	panel(Rect2(hub-Vector2.ONE*PAD_CELL/2,Vector2.ONE*PAD_CELL),fill,edge)
	draw_circle(hub,5,edge)
	for item in PAD_BUTTONS:
		var direction: Vector2i = item[0]
		var center := hub + Vector2(direction)*PAD_CELL
		var active := pressed(item[1])
		panel(Rect2(center-Vector2.ONE*PAD_CELL/2,Vector2.ONE*PAD_CELL),Color("#4d3941") if active else fill,neon if active else edge)
		centered(center.x,center.y+(0 if direction.y else 8),item[2],22,neon)
		if direction.y:
			centered(center.x,center.y+18,item[3],12,gold)
	for item in MOBILE_BUTTONS:
		var rect: Rect2 = item[2]
		var center := rect.get_center()
		var active := pressed(item[0])
		var tint := gold if item[0] == "elbow" else neon
		draw_circle(center,32,Color("#4d3941") if active else fill,true,-1,true)
		draw_circle(center,31,tint if active else edge,false,2,true)
		centered(center.x,center.y+5,item[1],15,tint)

func _draw() -> void:
	var canvas_scale := size/Vector2(960,540)
	draw_set_transform(Vector2.ZERO,0,canvas_scale)
	var neon := Color("#73f5dc")
	var gold := Color("#e8ba7b")
	var pink: Color = RIVALS[rival_index][1]
	Art.image(self,"toybox",Rect2(0,0,960,540))
	centered(452,129,"TOYBOX",30,Color("#ff80b2"))
	centered(452,149,"MUAY THAI",13,gold)
	# Spectators and foreground effects remain independently animated.
	for i in 6:
		Art.frame(self,"patrons",i%4,Vector2(140+i*134,375),.42,i%2==1,Vector2.ZERO,Color.WHITE,Vector2(1,1+.018*sin(elapsed*3+i)))
	draw_colored_polygon(PackedVector2Array([Vector2(58,370),Vector2(902,370),Vector2(960,443),Vector2(0,443)]),Color("#3a2a48"))
	draw_rect(Rect2(0,443,960,13),Color("#1b1424"))
	draw_line(Vector2(0,443),Vector2(960,443),gold.darkened(.36),2)
	for y in [310,331,351]:
		draw_line(Vector2(43,y+3),Vector2(917,y+3),Color("#221726"),5)
		draw_line(Vector2(43,y),Vector2(917,y),Color("#d189a8") if y == 331 else Color("#c9acc5"),3)
	panel(Rect2(36,299,12,99),Color("#a64c6d"),pink)
	panel(Rect2(912,299,12,99),Color("#3e9187"),neon)
	for i in fighters.size():
		var f: Dictionary = fighters[i]
		var pose := frame_index(f)
		var foot := Vector2(f.x*3,414+(f.y-FLOOR)*3)
		foot += Vector2(sin(elapsed*120)*shake,cos(elapsed*95)*shake*.4)
		# A fallen body stays visible inside the arena without moving simulation positions.
		if pose==10: foot.x = clampf(foot.x,160,800)
		draw_set_transform(Vector2(f.x*3,416)*canvas_scale,0,Vector2(1,.16)*canvas_scale)
		draw_circle(Vector2.ZERO,33,Color(0.05,.02,.07,.5))
		var id := "muay-chai" if i == 0 else "muay-"+str(RIVALS[rival_index][0]).to_lower()
		var breath := 1.0+.006*sin(elapsed*3+i) if pose in [0,4,11] else 1.0
		if f.crouch and pose == 4: breath *= .74
		var lean := 0.0
		if f.move == "uppercut" and pose == 6: lean = -.55*f.facing
		if f.move == "roundhouse" and pose == 7: lean = .18*f.facing
		if f.move == "flying_knee" and pose == 12: lean = .22*f.facing
		if f.move == "lowkick":
			breath *= .60
			lean = .30*f.facing
		if f.launched: lean = -f.facing * clampf(absf(f.vx)/130.0,.4,.95)
		draw_set_transform(foot*canvas_scale,lean,canvas_scale)
		Art.frame(self,id,pose,Vector2.ZERO,1.0,int(f.facing)<0,Vector2(304,256),Color.WHITE,Vector2(1,breath))
		draw_set_transform(Vector2.ZERO,0,canvas_scale)
		if f.move == "uppercut" and pose == 6:
			draw_arc(foot+Vector2(f.facing*40,-134),48,-1.45 if f.facing > 0 else 1.65,1.45 if f.facing > 0 else 4.60,14,Color(neon,.8),4,true)
		if f.move == "roundhouse" and pose == 7:
			var lead := foot+Vector2(f.facing*52,-86)
			draw_arc(lead,66,3.55 if f.facing > 0 else 4.1,5.32 if f.facing > 0 else 5.87,18,Color(gold,.82),4,true)
	for spark in sparks:
		var pos: Vector2 = Vector2(spark.p.x*3,414+(spark.p.y-FLOOR)*3)
		draw_line(pos,pos+spark.v.normalized()*9,spark.color,2)
	if impact_time > 0:
		centered(480,194,impact_text,26,gold)
	if flash>0: draw_rect(Rect2(0,68,960,388),Color(1,.6,.7,flash*.3))
	panel(Rect2(0,0,960,72),Color("#211b29"))
	Art.frame(self,"muay-portraits",0,Vector2(37,59),54.0/64.0,false,Vector2(64,64))
	Art.frame(self,"muay-portraits",rival_index+1,Vector2(923,59),54.0/64.0,false,Vector2(64,64))
	label_at(76,25,"CHAI  ·  %d" % wins[0],18,neon)
	label_at(575,25,"%d  ·  %s" % [wins[1],RIVALS[rival_index][0]],18,pink)
	centered(480,35,"%02d" % ceili(time_left),30,gold)
	centered(480,57,"ROUND %d" % round_number,12,gold)
	for i in fighters.size():
		var x := 76 if i==0 else 575
		panel(Rect2(x,34,310,16),Color("#4b3040"))
		var width: float = fighters[i].hp*3.08
		draw_rect(Rect2(x+1 if i==0 else x+309-width,35,width,14),neon if i==0 else pink)
	if mobile_controls:
		if not over:
			draw_mobile_controls(neon,gold)
			panel(Rect2(282,459,396,65),Color("#211b29"))
			centered(480,478,"↓ Punch: Uppercut · ↓ Kick: Low kick",13,neon)
			centered(480,499,"Jump + Kick: Flying knee · Forward + Kick: Roundhouse",12,neon)
			centered(480,518,"Forward + Punch up close: Knee",12,neon)
	else:
		panel(Rect2(0,456,960,84),Color("#211b29"))
		for item in BUTTONS:
			var rect := Rect2(item[2],464,68,60)
			panel(rect,Color("#4d3941") if pressed(item[0]) else Color("#30212c"),neon if pressed(item[0]) else gold.darkened(.45))
			centered(rect.get_center().x,487,item[1],13,gold if item[0]=="elbow" else neon)
			centered(rect.get_center().x,511,item[3],16,gold)
		centered(478,479,"↓ J: Uppercut · ↓ K: Low kick",15,neon)
		centered(478,501,"Jump + K: Flying knee · Forward + K: Roundhouse",13,neon)
		centered(478,523,"Forward + J up close: Knee",14,neon)
	var exit := exit_rect()
	panel(exit,Color("#392630"))
	if mobile_controls:
		centered(exit.get_center().x,exit.get_center().y+6,"EXIT",15,gold)
	else:
		centered(exit.get_center().x,487,"EXIT",13,neon)
		centered(exit.get_center().x,511,"Esc",16,gold)
	if wager_stake > 0 and not over:
		panel(Rect2(366,77,228,24),Color("#211b29"),gold.darkened(.5))
		centered(480,94,"Chai to win · ฿%d stake" % wager_stake,14,gold)
	if countdown>0:
		centered(480,270,"READY" if countdown>.4 else "FIGHT!",44,gold)
	elif next_round>0:
		centered(480,270,announced,44,gold)
	elif over:
		panel(Rect2(220,198,520,172),Color("#211b29"))
		centered(480,239,("TOYBOX CHAMPION" if circuit else "CHAI WINS") if result else "%s WINS" % RIVALS[rival_index][0],26,neon if result else pink)
		if not wager_notice.is_empty(): centered(480,267,wager_notice,15,gold)
		panel(Rect2(345,281,270,82),Color("#49303a"))
		centered(480,329,"RETRY PAYOUT" if wager_pending else "CONTINUE",22,gold)
