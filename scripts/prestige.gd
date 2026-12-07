extends RefCounted
## Career data and pure prestige quotes. Campaign owns the atomic season change.
const C = preload("res://scripts/street_content.gd")
const THEMES = {
	"classic":{"name":"The Next Big Thing","mix":[40,35,25],"story":"Anong: Same cold beer. A considerably better ceiling."},
	"locals":{"name":"Local Legends","mix":[60,25,15],"story":"Bo: The neighbours want their own corner. And a proper pool league."},
	"tourists":{"name":"Postcard Nights","mix":[25,55,20],"story":"Mali: Everybody wants a night worth telling someone about. Keep the queue moving."},
	"showtime":{"name":"Velvet Headliners","mix":[20,30,50],"story":"Pim: The room looks expensive. Let's give it a show worth staying for."}
}
const PERKS = {
	"capital":{"name":"Opening fund","detail":"+฿750 starting cash per rank, from your next season."},
	"cellar":{"name":"Cellar planning","detail":"+12 stock spaces per venue per rank. Stock still costs money."},
	"reach":{"name":"Word of mouth","detail":"+1 potential visitor/minute per rank, shared by the street."}
}
const ROOM_NAMES = ["Blue Hour","Jade Lounge","Skyline Terrace","Grand Lotus"]
const TRAINING = ["training","audience_training","host_training"]
const MAX_ROSTER = 4096

static func defaults() -> Dictionary:
	return {"season":1,"stars":0,"earned":0,"next_id":1,"roster":[],"history":[],"theme":"classic",
		"perks":{"capital":0,"cellar":0,"reach":0},"stats":{"locals":0,"tourists":0,"pool":0,"hosted":0,"gogo":0}}

static func ensure(s: Dictionary) -> void:
	if not s.has("career"): s.career = defaults()

static func rank(s: Dictionary, key: String) -> int:
	return int(s.get("career",{}).get("perks",{}).get(key,0))

static func room(season: int) -> int:
	return clampi(season-1,0,3)

static func room_name(season: int) -> String:
	return ROOM_NAMES[room(season)]+(" · Collection %d" % (season-3) if season>4 else "")

static func starting_cash(career: Dictionary) -> int:
	return 1500+750*int(career.perks.capital)

static func challenge(s: Dictionary) -> Dictionary:
	var career: Dictionary = s.get("career",defaults())
	var extra := mini(20,maxi(0,int(career.season)-2))
	var goals := []
	match str(career.theme):
		"locals": goals = [["locals",800+extra*100,"happy local visits"],["pool",50+extra*10,"paid pool games"]]
		"tourists": goals = [["tourists",700+extra*100,"happy tourist visits"],["gogo",600+extra*100,"gogo drinks served"]]
		"showtime": goals = [["hosted",100+extra*20,"paid hosted rounds"],["gogo",1200+extra*100,"gogo drinks served"]]
	var complete := not goals.is_empty()
	var lines: Array[String] = []
	for goal in goals:
		var progress := int(career.stats[goal[0]])
		complete = complete and progress>=int(goal[1])
		lines.append("%d / %d %s" % [progress,goal[1],goal[2]])
	return {"complete":complete,"lines":lines,"name":THEMES[str(career.theme)].name}

static func reward(s: Dictionary) -> int:
	if not s.street.festival: return 0
	var all_built: bool = s.street.bars.size()==C.NAMES.size() and s.street.bars.all(func(b: Dictionary) -> bool: return int(b.stage)==3)
	return 1+int(all_built)+int(challenge(s).complete)

static func event_reason(event: Dictionary) -> String:
	var name_text: String = C.EVENTS[int(event.id)][0]
	if event.get("phase","")=="warning":
		return "%s starts in %ds. Prestige unlocks after the event finishes." % [name_text,maxi(0,ceili(float(event.get("remaining",0))))]
	if event.has("remaining"):
		return "%s active · %ds of trading left. Finish the event to prestige." % [name_text,maxi(0,ceili(float(event.remaining)))]
	if event.has("rats"):
		return "%s · %d rats left. Clear them or use Events to close for the day." % [name_text,event.rats.size()]
	return "Finish %s before starting a new season." % name_text

static func quote(s: Dictionary) -> Dictionary:
	var crew := gather(s)
	var reason := ""
	if s.get("practice",false) or s.phase!="plan": reason = "Return to the live street first."
	elif not s.street.get("afk_catchup",{}).is_empty(): reason = "Finish catching up first."
	elif not s.street.festival: reason = "Complete the Pattaya Kings Street Festival first."
	elif not s.street.event.is_empty(): reason = event_reason(s.street.event)
	elif s.get("buffalo_derby",{}).get("visit",{}).get("phase")=="RACING": reason = "Finish the paid Buffalo Derby race first."
	elif crew.roster.size()>MAX_ROSTER: reason = "The career roster is full."
	var next := int(s.career.season)+1
	return {"enabled":reason.is_empty(),"reason":reason,"season":int(s.career.season),"next":next,"stars":reward(s),"cash":starting_cash(s.career),"room":room_name(next),"staff":crew.roster.size()}

static func owns(s: Dictionary, identity: String) -> bool:
	return s.get("career",{}).get("roster",[]).any(func(p: Dictionary) -> bool: return p.identity==identity)

static func remember(career: Dictionary, person: Dictionary, name_text: String) -> void:
	var id := int(person.get("legacy_id",0))
	if id==0:
		id = int(career.next_id)
		career.next_id += 1
	var entry := {"id":id,"name":name_text,"role":int(person.role),"host":int(person.get("host",-1)),"identity":str(person.get("identity","")),"sales":int(person.get("career_sales",0))+int(person.get("drinks_served",0))}
	if entry.identity.is_empty() and entry.role==1 and entry.host==C.DAISY_HOST: entry.identity = "daisy"
	for key in TRAINING: entry[key] = int(person.get(key,0))
	for i in career.roster.size():
		if career.roster[i].id==id:
			career.roster[i] = entry
			return
	career.roster.append(entry)

static func gather(s: Dictionary) -> Dictionary:
	var career: Dictionary = s.career.duplicate(true)
	for bar in s.street.bars:
		for i in bar.team.size():
			var p: Dictionary = bar.team[i]
			var name_text := str(p.get("legacy_name",""))
			if name_text.is_empty():
				var identity := str(p.get("identity",""))
				name_text = str(C.STAFF_TALENTS[identity].name) if C.STAFF_TALENTS.has(identity) else "Gabby" if identity=="gabby" else str(C.HOSTS[int(p.host)][0]) if p.role==1 else "Nida" if p.role==3 else "%s %d · %s" % [C.ROLE_NAMES[int(p.role)],i+1,bar.name]
			remember(career,p,name_text)
	for identity in s.street.get("former_staff",{}):
		if career.roster.any(func(p: Dictionary) -> bool: return p.identity==identity): continue
		var profile: Dictionary = C.STAFF_TALENTS.get(identity,{})
		var p: Dictionary = s.street.former_staff[identity].duplicate(true)
		p.role = 0 if identity=="gabby" else 1 if identity=="daisy" else int(profile.roles[0])
		p.identity = identity
		p.host = C.DAISY_HOST if identity=="daisy" else int(profile.get("host",-1)) if p.role==1 else -1
		remember(career,p,str(profile.get("name","Gabby" if identity=="gabby" else "Daisy")))
	return career

static func perk_offer(s: Dictionary, key: String) -> Dictionary:
	var level := rank(s,key)
	var reason := ""
	if not PERKS.has(key): reason = "Unknown legacy benefit."
	elif s.get("practice",false) or s.phase!="plan" or not s.street.get("afk_catchup",{}).is_empty(): reason = "Return to the live street first."
	elif level>=3: reason = "Fully developed."
	elif s.career.stars<level+1: reason = "Need %d more Legacy Stars." % (level+1-int(s.career.stars))
	return {"enabled":reason.is_empty(),"reason":reason,"level":level,"price":level+1}

static func buy_perk(s: Dictionary, key: String) -> String:
	var offer := perk_offer(s,key)
	if not offer.enabled: return offer.reason
	s.career.stars -= offer.price
	s.career.perks[key] += 1
	return "%s · rank %d. %s" % [PERKS[key].name,offer.level+1,PERKS[key].detail]

static func count(s: Dictionary, key: String, amount: int = 1) -> void:
	if s.get("practice",false) or not s.has("career"): return
	s.career.stats[key] += amount

static func integer(value: Variant, low: int = 0, high: int = 1000000000000000) -> bool:
	return (value is int or value is float) and is_finite(float(value)) and float(value)>=low and float(value)<=high and float(value)==floorf(float(value))

static func valid(career: Variant, bars: Array) -> bool:
	if not career is Dictionary: return false
	for key in ["season","stars","earned","next_id"]:
		if not integer(career.get(key),1 if key in ["season","next_id"] else 0): return false
	if career.stars>career.earned or career.earned>3*(career.season-1) or not career.get("theme") in THEMES: return false
	if not career.get("perks") is Dictionary or not career.get("stats") is Dictionary: return false
	var spent := 0
	for key in PERKS:
		if not integer(career.perks.get(key),0,3): return false
		spent += int(career.perks[key])*(int(career.perks[key])+1)/2
	if int(career.stars)+spent!=int(career.earned): return false
	for key in defaults().stats:
		if not integer(career.stats.get(key)): return false
	if not career.get("roster") is Array or career.roster.size()>MAX_ROSTER: return false
	var ids := {}
	var identities := {}
	for bar in bars:
		if not bar is Dictionary or not bar.get("team",[]) is Array: return false
		for p in bar.get("team",[]):
			if not p is Dictionary: return false
			if p.has("legacy_id"):
				if not integer(p.legacy_id,1,int(career.next_id)-1) or ids.has(int(p.legacy_id)): return false
				if not p.get("legacy_name") is String or p.legacy_name.length()>100 or not integer(p.get("career_sales",0)): return false
				ids[int(p.legacy_id)] = true
			var identity := str(p.get("identity",""))
			if identity.is_empty() and p.get("role",-1)==1 and p.get("host",-1)==C.DAISY_HOST: identity = "daisy"
			if not identity.is_empty():
				if identities.has(identity): return false
				identities[identity] = true
	for p in career.roster:
		if not p is Dictionary: return false
		if not integer(p.get("id"),1,int(career.next_id)-1) or ids.has(int(p.id)): return false
		ids[int(p.id)] = true
		if not p.get("name") is String or p.name.is_empty() or p.name.length()>100: return false
		if not integer(p.get("role"),0,3) or not integer(p.get("host"),-1,C.HOSTS.size()-1): return false
		if not p.get("identity") is String: return false
		if p.role==1 and p.host<0: return false
		if not p.identity.is_empty():
			if identities.has(p.identity): return false
			identities[p.identity] = true
			if p.identity in ["gabby","daisy"]:
				if int(p.role)!=(0 if p.identity=="gabby" else 1): return false
				if p.identity=="daisy" and int(p.host)!=C.DAISY_HOST: return false
			elif not C.STAFF_TALENTS.has(p.identity) or not int(p.role) in C.STAFF_TALENTS[p.identity].roles: return false
			elif int(p.role)==1 and int(p.host)!=int(C.STAFF_TALENTS[p.identity].host): return false
		elif p.role==1 and p.host>=C.DAISY_HOST: return false
		for key in TRAINING:
			if not integer(p.get(key),0,6 if key=="training" else 2): return false
		if not integer(p.get("sales")): return false
	if not career.get("history") is Array or career.history.size()>20: return false
	var previous_season := int(career.season)
	var recent_stars := 0
	for entry in career.history:
		if not entry is Dictionary or not entry.get("theme") in THEMES: return false
		for key in ["season","day","cash","stars","venues","served"]:
			if not integer(entry.get(key),0): return false
		if entry.season<1 or entry.season>=previous_season or entry.day<1 or entry.stars<1 or entry.stars>3 or entry.venues<1 or entry.venues>C.NAMES.size(): return false
		previous_season = int(entry.season)
		recent_stars += int(entry.stars)
	if recent_stars>int(career.earned): return false
	return true
