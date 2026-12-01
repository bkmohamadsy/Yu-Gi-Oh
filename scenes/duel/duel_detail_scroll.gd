extends Node2D

var _texture: Texture2D
var _scroll: ScrollContainer
func setup(game: String, scroll: ScrollContainer) -> void :
	_texture = Engine.get_main_loop().root.get_node("Assets").texture("%s/duel/detail/scroll_bar.png" % game)
	_scroll = scroll

	position = Vector2(186, 364) if game == "joey" else Vector2(189, 365)
func _process(_delta: float) -> void : queue_redraw()
static func plan(active: bool, value: int, maximum: int, state: int = 0) -> Array:
	if not active: return [{"x": 186, "y": 364, "rect": [0, 0, 16, 162]}]
	var offset: = (maximum / 2 + 112 * value) / maximum
	return [{"x": 186, "y": 364, "rect": [32 if state == -1 else 16, 0, 48 if state == -1 else 32, 16]}, 
		{"x": 186, "y": 508, "rect": [32 if state == 1 else 16, 144, 48 if state == 1 else 32, 160]}, 
		{"x": 186, "y": 380 + offset, "rect": [16, 16, 32, 32]}]
func _draw() -> void :
	if _texture == null or not is_instance_valid(_scroll): return
	var bar: = _scroll.get_v_scroll_bar()
	for row in plan(bar.max_value > bar.page, int(bar.value), maxi(1, int(bar.max_value - bar.page))):
		var r: Array = row.rect
		var rect: = Rect2(r[0], r[1], r[2] - r[0], r[3] - r[1])
		draw_texture_rect_region(_texture, Rect2(Vector2(row.x, row.y) - Vector2(186, 364), rect.size), rect)


const LIGHT_PANEL_COLORS: = {
	"name": "#101010", 
	"type": "#2B1200", 
	"body": "#1E140A", 
	"stats": "#101010", 
	"outline": false, 
}
const DARK_PANEL_COLORS: = {
	"name": "#FFE169", 
	"type": "#7CFF8A", 
	"body": "#FFFFFF", 
	"stats": "#FFE169", 
	"outline": true, 
}


static func is_light_panel(bg_tex: Texture2D, sample_rect: Rect2 = Rect2(12, 370, 160, 140), fallback_light: bool = false) -> bool:
	if bg_tex == null:
		return fallback_light
	var img: = bg_tex.get_image()
	if img == null or img.is_empty():
		return fallback_light
	var x0: = clampi(int(sample_rect.position.x), 0, maxi(0, img.get_width() - 1))
	var y0: = clampi(int(sample_rect.position.y), 0, maxi(0, img.get_height() - 1))
	var x1: = clampi(int(sample_rect.end.x), x0 + 1, img.get_width())
	var y1: = clampi(int(sample_rect.end.y), y0 + 1, img.get_height())
	var sum: = 0.0
	var count: = 0
	var step_x: = maxi(1, (x1 - x0) / 8)
	var step_y: = maxi(1, (y1 - y0) / 8)
	var y: = y0
	while y < y1:
		var x: = x0
		while x < x1:
			var c: = img.get_pixel(x, y)
			sum += 0.299 * c.r + 0.587 * c.g + 0.114 * c.b
			count += 1
			x += step_x
		y += step_y
	if count == 0:
		return fallback_light
	return (sum / float(count)) >= 0.52


static func detail_palette(game: String, bg_tex: Texture2D = null, sample_rect: Rect2 = Rect2(12, 370, 160, 140), fallback_light: bool = false) -> Dictionary:
	if bg_tex != null:
		return LIGHT_PANEL_COLORS if is_light_panel(bg_tex, sample_rect, fallback_light) else DARK_PANEL_COLORS
	if game == "yugi":
		return LIGHT_PANEL_COLORS if fallback_light else DARK_PANEL_COLORS
	if game == "joey":
		return LIGHT_PANEL_COLORS if fallback_light else DARK_PANEL_COLORS
	return DARK_PANEL_COLORS


static func apply_detail_rtl(rich: RichTextLabel, stats: Label = null, dark_outline: bool = false) -> void :
	var loop: = Engine.get_main_loop() as SceneTree
	var bridge: = loop.root.get_node_or_null("LocalizationBridge") if loop != null and loop.root != null else null
	var is_ar: bool = bridge != null and bridge.is_arabic()
	if rich != null:
		if is_ar:
			bridge.apply_rtl_control(rich, true)
			rich.add_theme_font_override("normal_font", bridge.get_arabic_font(false))
			rich.add_theme_font_override("bold_font", bridge.get_arabic_font(true))
			rich.add_theme_font_size_override("normal_font_size", 12)
			rich.add_theme_font_size_override("bold_font_size", 12)
			rich.add_theme_constant_override("line_separation", 2)
		else:
			rich.layout_direction = Control.LAYOUT_DIRECTION_LTR
			rich.text_direction = Control.TEXT_DIRECTION_LTR
		if dark_outline:
			rich.add_theme_color_override("font_outline_color", Color(0.02, 0.05, 0.12, 0.9))
			rich.add_theme_constant_override("outline_size", 2)
		else:
			rich.add_theme_constant_override("outline_size", 0)
	if stats != null:
		stats.text_direction = Control.TEXT_DIRECTION_LTR
		stats.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
		if is_ar:
			stats.add_theme_font_override("font", bridge.get_arabic_font(true))
			stats.add_theme_font_size_override("font_size", 11)
		if dark_outline:
			stats.add_theme_color_override("font_outline_color", Color(0.02, 0.05, 0.12, 0.9))
			stats.add_theme_constant_override("outline_size", 2)
		else:
			stats.add_theme_constant_override("outline_size", 0)
