extends SceneTree
## Deterministic sizing/packing only. Generated masters and prompts stay in art/brand.
const SOURCE = "res://art/brand/sources/"
const WEB = "res://art/brand/web/"
const INK = Color("#100f1c")
var failed := false

func fitted(source: Image, size: Vector2i, fraction: float = 1.0, background: Color = Color.TRANSPARENT) -> Image:
	var trimmed := source.get_region(source.get_used_rect())
	var scale_factor := minf(size.x*fraction/trimmed.get_width(),size.y*fraction/trimmed.get_height())
	trimmed.resize(maxi(1,roundi(trimmed.get_width()*scale_factor)),maxi(1,roundi(trimmed.get_height()*scale_factor)),Image.INTERPOLATE_LANCZOS)
	var result := Image.create(size.x,size.y,false,Image.FORMAT_RGBA8)
	result.fill(background)
	result.blend_rect(trimmed,Rect2i(Vector2i.ZERO,trimmed.get_size()),(size-trimmed.get_size())/2)
	return result

func save_image(image: Image, path: String) -> void:
	var error := image.save_png(path)
	if error != OK:
		push_error("Brand image write failed: %s (%d)" % [path,error])
		failed = true

func _initialize() -> void:
	var wordmark := Image.load_from_file(SOURCE+"wordmark.png")
	var monogram := Image.load_from_file(SOURCE+"monogram.png")
	var social := Image.load_from_file(SOURCE+"social.png")
	if wordmark == null or monogram == null or social == null:
		push_error("Missing generated brand masters")
		quit(1)
		return
	for source in [wordmark,monogram,social]: source.convert(Image.FORMAT_RGBA8)
	DirAccess.make_dir_recursive_absolute(WEB)
	save_image(fitted(wordmark,Vector2i(1200,448),.97),"res://assets/art/pattaya-kings-logo.png")
	save_image(fitted(monogram,Vector2i(192,192),.84,INK),"res://assets/art/icon.png")
	# The entire foreground stays inside Android's circular 66/108 safe zone.
	save_image(fitted(monogram,Vector2i(432,432),.48),"res://assets/art/adaptive-foreground.png")
	var background := Image.create(432,432,false,Image.FORMAT_RGBA8)
	background.fill(INK)
	save_image(background,"res://assets/art/adaptive-background.png")
	for edge in [32,48,180,192,512]:
		save_image(fitted(monogram,Vector2i(edge,edge),.84,INK),WEB+"icon-%d.png" % edge)
	save_image(fitted(wordmark,Vector2i(1200,448),.97),WEB+"pattaya-kings-logo.png")
	social.resize(1200,630,Image.INTERPOLATE_LANCZOS)
	save_image(social,WEB+"social-1200x630.png")
	var manifest: Dictionary = JSON.parse_string(FileAccess.get_file_as_string("res://assets/art/manifest.json"))
	for id in ["pattaya-kings-logo","icon","adaptive-foreground","adaptive-background"]:
		var path := "res://assets/art/%s.png" % id
		var image := Image.load_from_file(path)
		manifest[id] = {"file":path,"size":[image.get_width(),image.get_height()],"sha256":FileAccess.get_sha256(path)}
	# Match the existing manifest's field order and integer dimensions, preserving
	# all unrelated assets (including work from other chats).
	var ordered := {}
	var ids := manifest.keys()
	for id in ids:
		var item: Dictionary = manifest[id]
		ordered[id] = {"file":item.file,"size":[int(item.size[0]),int(item.size[1])],"sha256":item.sha256}
	var file := FileAccess.open("res://assets/art/manifest.json",FileAccess.WRITE)
	if file:
		file.store_string(JSON.stringify(ordered,"  ",false)+"\n")
		file.close()
	else: failed = true
	print("Packed Pattaya Kings title, app/adaptive icons and web artwork.")
	quit(1 if failed else 0)
