extends RefCounted
## Cosmetic identity only. Stable IDs are save data, never gameplay modifiers.
const GENDERS = ["male", "female"]
const LOOKS = ["casual", "tropical", "smart", "nightlife"]
const LOOK_NAMES = ["Casual", "Tropical", "Smart owner", "Nightlife"]
const TONES = ["light", "fair", "medium", "tan", "brown", "deep"]
const TONE_NAMES = ["Light", "Fair", "Medium", "Tan", "Brown", "Deep"]
const PALETTES = [
	["a56e60", "e6b4a0", "ffe1cc"],
	["94604d", "d99b78", "f5c5a0"],
	["804a35", "bc7d55", "e7ab7d"],
	["683c2b", "9f603e", "cb8a5c"],
	["4f3029", "7e4933", "ab7050"],
	["302126", "56352c", "82523c"],
]

static func draft() -> Dictionary:
	return {"name":"", "gender":"male", "skin_tone":"medium", "look":"casual"}

static func valid_name(value: Variant) -> bool:
	if not value is String or value != value.strip_edges() or value.length()<1 or value.length()>24: return false
	for i in value.length():
		var code: int = value.unicode_at(i)
		if code<32 or (code>=127 and code<=159) or code in [0x2028,0x2029,0x200b,0xfeff] or (code>=0x202a and code<=0x202e) or (code>=0x2066 and code<=0x2069): return false
	return true

static func valid(value: Variant) -> bool:
	if not value is Dictionary or value.size()!=4: return false
	return valid_name(value.get("name")) and value.get("gender") in GENDERS and value.get("skin_tone") in TONES and value.get("look") in LOOKS

static func normalized(value: Dictionary) -> Dictionary:
	var result := value.duplicate(true)
	if result.get("name") is String: result.name = result.name.strip_edges()
	return result

static func art_id(value: Dictionary) -> String:
	return "owner-%s-%s" % [value.get("gender","male"),value.get("look","casual")]
