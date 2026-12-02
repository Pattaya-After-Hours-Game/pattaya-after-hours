extends RefCounted
## Both the editor and room use the same skin-only mask and cached textures.
const Profile = preload("res://scripts/player_profile.gd")
const Art = preload("res://scripts/art.gd")
const CELL = Vector2(160,192)
const POSES = ["idle", "serve", "welcome", "chat"]
static var variants: Dictionary = {}

static func texture(profile: Dictionary, portrait: bool = false) -> Texture2D:
	var id := ("portrait-" if portrait else "")+Profile.art_id(profile)
	var tone := maxi(0,Profile.TONES.find(profile.get("skin_tone","medium")))
	var key := "%s-%d" % [id,tone]
	if variants.has(key): return variants[key]
	var original := Art.texture(id)
	var mask := Art.texture(id+"-skin")
	if original==null or mask==null: return original
	var result := original.get_image().duplicate() as Image
	result.convert(Image.FORMAT_RGBA8)
	var skin := mask.get_image()
	for y in result.get_height():
		for x in result.get_width():
			var sample := skin.get_pixel(x,y)
			if sample.a<.5: continue
			var shade := clampi(roundi(sample.r*2.0),0,2)
			var color := Color(Profile.PALETTES[tone][shade])
			color.a = result.get_pixel(x,y).a
			result.set_pixel(x,y,color)
	variants[key] = ImageTexture.create_from_image(result)
	return variants[key]

static func frame(canvas: CanvasItem, profile: Dictionary, pose: String, foot: Vector2, scale_value: float = 1.0) -> void:
	var tex := texture(profile)
	if tex==null: return
	var index := maxi(0,POSES.find(pose))
	canvas.draw_texture_rect_region(tex,Rect2(foot-Vector2(80,188)*scale_value,CELL*scale_value),Rect2(Vector2(index*160,0),CELL))

static func portrait(profile: Dictionary) -> Texture2D:
	return texture(profile,true)
