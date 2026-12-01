extends Node2D





const DESIGN: = Vector2(800, 600)
const SLOT: = Vector2(225, 150)
const SLOT_GAP: = 25.0
const LOGO_Y: = 365.0
const TITLE_Y: = 185.0
const TITLE_SIZE: = 52
const SELECTED_SCALE: = 1.15
const IDLE_SCALE: = 0.9
const DIM: = Color(0.4, 0.4, 0.45)
const GOLD: = Color(1.0, 0.82, 0.3)
const GOLD_LIGHT: = Color(1.0, 0.95, 0.7)
const OUTLINE: = Color(0.35, 0.08, 0.02)
const BG_TOP: = Color(0.03, 0.03, 0.08)
const BG_BOTTOM: = Color(0.12, 0.05, 0.16)



const MUSIC: = preload("res://assets/music/launcher_theme.mp3")
const MUSIC_DB: = 0.0
const SILENT_DB: = -60.0
const LOOP_FADE: = 2.5
const EXIT_FADE: = 0.4

var _selected: = 0
var _music: = AudioStreamPlayer.new()
var _controls: Node2D = preload("res://scenes/launcher/launcher_controls.gd").new()
var _leaving: = false
var _started: = false
var _looped: = false
var _logos: Array[Sprite2D] = []
var _fit: Array[float] = []
var _emphasis: Array[float] = []
var _halo: Sprite2D
var _time: = 0.0
var _font: = ThemeDB.fallback_font
var _screen: = DESIGN
var _language: = OptionButton.new()
var _release_footer: = preload("res://scenes/launcher/release_footer.gd").new()
const DialogTheme = preload("res://scenes/launcher/dialog_theme.gd")
var _origin: = Vector2.ZERO


func _enter_tree() -> void :
	get_tree().root.content_scale_aspect = Window.CONTENT_SCALE_ASPECT_EXPAND


func _exit_tree() -> void :
	_music.stop()
	_music.stream = null


func _ready() -> void :
	_halo = Sprite2D.new()
	_halo.texture = _halo_texture()
	add_child(_halo)
	for game in Game.GAMES:
		var logo: = Sprite2D.new()
		if _available(_logos.size()):
			logo.texture = TitleArt.logo_texture(game)
		var size: = logo.texture.get_size() if logo.texture != null else SLOT
		_fit.append(minf(SLOT.x / size.x, SLOT.y / size.y))
		_emphasis.append(0.0)
		add_child(logo)
		_logos.append(logo)
		logo.visible = _available(_logos.size() - 1)
	for i in Game.GAMES.size():
		if _available(i):
			_selected = i
			break
	_emphasis[_selected] = 1.0
	_layout()
	get_viewport().size_changed.connect(_layout)
	_halo.position = _logos[_selected].position
	_apply()
	add_child(_controls)
	_controls.exit_requested.connect( func() -> void :
		SaveData.flush_all_pending("launcher_exit")
		get_tree().quit())
	_controls.update_requested.connect( func() -> void : _release_footer.open_update())
	add_child(_release_footer)
	Updates.changed.connect( func() -> void : _controls.update_available = Updates.state == "available")
	_controls.update_available = Updates.state == "available"
	for code: String in Assets.LANGUAGES:
		_language.add_item(Assets.LANGUAGES[code])
	_language.item_selected.connect( func(index: int) -> void :
		Assets.remember_language(Assets.LANGUAGES.keys()[index])
		var bridge: = _bridge()
		if bridge != null:
			bridge.reload_localization()
		_refresh_language_ui()
		_release_footer.refresh()
		_layout())
	DialogTheme.style_option_button(_language)
	add_child(_language)
	_controls.changed.connect( func() -> void :
		_refresh_language_ui()
		_layout())
	_refresh_language_ui()
	_layout()

	Audio.stop_music()
	_music.stream = MUSIC
	_music.finished.connect(_start_music)
	add_child(_music)
	_start_music()


func flush_pending_save() -> void :
	if is_instance_valid(_controls) and _controls.has_method("flush_pending_save"):
		_controls.flush_pending_save()


func _bridge() -> Node:
	return get_node_or_null("/root/LocalizationBridge")


func _is_arabic() -> bool:
	var bridge: = _bridge()
	return bridge != null and bridge.is_arabic()


func _tr_ui(key: String, ar_default: String, fallback: String) -> String:
	var bridge: = _bridge()
	if bridge == null:
		return fallback
	return bridge.tr_ui(key, ar_default if bridge.is_arabic() else fallback)


func _active_font(bold: bool = false) -> Font:
	var bridge: = _bridge()
	if bridge != null and bridge.is_arabic():
		return bridge.get_arabic_font(bold)
	return _font


func _refresh_language_ui() -> void :
	_language.select(maxi(0, Assets.LANGUAGES.keys().find(Assets.lang)))
	_language.tooltip_text = _tr_ui("language", "اللغة", Assets.port_label(4))
	var bridge: = _bridge()
	if bridge != null:
		bridge.apply_rtl_control(_language, _is_arabic())
	DialogTheme.style_option_button(_language)



func _layout() -> void :
	_screen = get_viewport_rect().size
	_origin = ((_screen - DESIGN) / 2.0).floor()
	var x: = _screen.x / 2.0 - (SLOT.x + SLOT_GAP)
	for logo in _logos:
		logo.position = Vector2(x, _origin.y + LOGO_Y)
		x += SLOT.x + SLOT_GAP
	if not _logos.is_empty() and _halo != null:
		_halo.position = _logos[_selected].position
	var insets: Dictionary = preload("res://modules/standalone/SafeAreaDisplay.gd").refresh_and_emit(get_viewport(), get_tree())
	if _is_arabic():
		_language.position = Vector2(24.0 + float(insets["left"]), 22.0 + float(insets["top"]))
	else:
		_language.position = Vector2(_screen.x - 188.0 - float(insets["right"]), 22.0 + float(insets["top"]))
	_language.size = Vector2(164, 44)
	queue_redraw()


func _start_music() -> void :
	if _leaving:
		return
	_looped = _started
	_started = true
	_music.volume_db = SILENT_DB if _looped else _volume_db(1.0)
	_music.play()



func _volume_db(fade: float) -> float:
	var linear: float = fade * _controls.level()
	return maxf(linear_to_db(maxf(linear, 1e-05)), SILENT_DB) + MUSIC_DB




func _update_music() -> void :
	if _leaving or not _music.playing:
		return
	var pos: = _music.get_playback_position()
	var length: = MUSIC.get_length()

	var fade_in: = LOOP_FADE if _looped else 0.0
	var level: = clampf((length - pos) / LOOP_FADE, 0.0, 1.0)
	if fade_in > 0.0:
		level = minf(level, pos / fade_in)
	_music.volume_db = _volume_db(level)


func _available(index: int) -> bool:
	var inventory: Variant = JSON.parse_string(FileAccess.get_file_as_string(Paths.data_dir.path_join("inventory.json")))
	return inventory is Dictionary and inventory.get("games", {}).has(Game.GAMES[index])


func _choose(index: int) -> void :
	if _leaving or not _available(index):
		return
	_leaving = true
	var cover: = CanvasLayer.new()
	cover.layer = 100
	var black: = ColorRect.new()
	black.color = Color.BLACK
	black.modulate.a = 0.0
	black.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	cover.add_child(black)

	get_tree().root.add_child(cover)
	var tween: = create_tween()
	tween.set_parallel(true)
	tween.tween_property(_music, "volume_db", SILENT_DB, EXIT_FADE)
	tween.tween_property(black, "modulate:a", 1.0, EXIT_FADE)
	tween.chain().tween_callback(Game.open_title.bind(Game.GAMES[index], "", cover))


func _process(delta: float) -> void :
	_time += delta
	_update_music()
	var k: = 1.0 - exp( - delta * 12.0)
	for i in _logos.size():
		_emphasis[i] = lerpf(_emphasis[i], 1.0 if i == _selected else 0.0, k)
	_halo.position = _halo.position.lerp(_logos[_selected].position, k)
	_apply()
	queue_redraw()


func _apply() -> void :
	var pulse: = 1.0 + 0.03 * sin(_time * 3.0)
	for i in _logos.size():
		var e: = _emphasis[i]
		var s: = lerpf(IDLE_SCALE, SELECTED_SCALE * pulse, e)
		_logos[i].scale = Vector2.ONE * _fit[i] * s
		_logos[i].modulate = DIM.lerp(Color.WHITE, e)
	_halo.modulate.a = 0.75 + 0.25 * sin(_time * 3.0)


func _draw() -> void :
	draw_polygon(PackedVector2Array([Vector2.ZERO, Vector2(_screen.x, 0), _screen, Vector2(0, _screen.y)]), 
		PackedColorArray([BG_TOP, BG_TOP, BG_BOTTOM, BG_BOTTOM]))
	_draw_title()



func _draw_title() -> void :
	var title: = _tr_ui("choose_game", "اختر اللعبة", Assets.port_label(0))
	var ar: = _is_arabic()
	var t_font: = _active_font(true)
	var text_dir: = TextServer.DIRECTION_RTL if ar else TextServer.DIRECTION_LTR
	var natural_width: = t_font.get_string_size(title, HORIZONTAL_ALIGNMENT_LEFT, -1, TITLE_SIZE, TextServer.JUSTIFICATION_NONE, text_dir).x
	var title_size: = mini(TITLE_SIZE, int(700.0 * TITLE_SIZE / maxf(natural_width, 1.0)))
	var width: = t_font.get_string_size(title, HORIZONTAL_ALIGNMENT_LEFT, -1, title_size, TextServer.JUSTIFICATION_NONE, text_dir).x
	var x: = (_screen.x - width) / 2.0
	var title_y: = _origin.y + TITLE_Y
	var base: = Vector2(x, title_y)
	draw_string_outline(t_font, base + Vector2(4, 5), title, HORIZONTAL_ALIGNMENT_LEFT, -1, title_size, 
		10, Color(0, 0, 0, 0.6), TextServer.JUSTIFICATION_NONE, text_dir)
	draw_string_outline(t_font, base, title, HORIZONTAL_ALIGNMENT_LEFT, -1, title_size, 10, OUTLINE, TextServer.JUSTIFICATION_NONE, text_dir)
	draw_string_outline(t_font, base, title, HORIZONTAL_ALIGNMENT_LEFT, -1, title_size, 4, GOLD.darkened(0.3), TextServer.JUSTIFICATION_NONE, text_dir)
	if ar:
		var pulse_glow: = 0.5 + 0.5 * sin(_time * 2.5)
		draw_string(t_font, base, title, HORIZONTAL_ALIGNMENT_LEFT, -1, title_size, 
			GOLD.lerp(GOLD_LIGHT, pulse_glow * 0.65), TextServer.JUSTIFICATION_NONE, TextServer.DIRECTION_RTL)
	else:

		var shine: = fmod(_time * 0.6, 1.6) - 0.3
		var cx: = x
		for ch in title:
			var w: = t_font.get_string_size(ch, HORIZONTAL_ALIGNMENT_LEFT, -1, title_size).x
			var t: = (cx + w / 2.0 - x) / maxf(width, 1.0)
			var glow: = clampf(1.0 - absf(t - shine) * 5.0, 0.0, 1.0)
			draw_string(t_font, Vector2(cx, title_y), ch, HORIZONTAL_ALIGNMENT_LEFT, -1, title_size, 
				GOLD.lerp(GOLD_LIGHT, glow))
			cx += w

	var y: = title_y + 24.0
	var half: = width / 2.0 + 60.0
	var mid: = _screen.x / 2.0
	for dir in [-1.0, 1.0]:
		var pts: = PackedVector2Array([Vector2(mid + dir * 12.0, y), Vector2(mid + dir * half, y)])
		draw_polyline_colors(pts, PackedColorArray([GOLD, Color(GOLD, 0.0)]), 2.0, true)
	var d: = 6.0
	draw_colored_polygon(PackedVector2Array([Vector2(mid, y - d), Vector2(mid + d, y), 
		Vector2(mid, y + d), Vector2(mid - d, y)]), GOLD_LIGHT)


func _unhandled_input(event: InputEvent) -> void :
	if event.is_action_pressed("ui_left"):
		_move(-1)
	elif event.is_action_pressed("ui_right"):
		_move(1)
	elif event.is_action_pressed("ui_accept"):
		_choose(_selected)
	elif event is InputEventMouseMotion:
		var hit: = _hit(event.position)
		if hit != -1:
			_selected = hit
	elif event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		var hit: = _hit(event.position)
		if hit != -1:
			_selected = hit
			_choose(hit)


func _move(step: int) -> void :
	for unused in _logos.size():
		_selected = wrapi(_selected + step, 0, _logos.size())
		if _available(_selected):
			break



func _hit(screen_pos: Vector2) -> int:
	var local: = get_global_transform_with_canvas().affine_inverse() * screen_pos
	for i in _logos.size():
		if _available(i) and Rect2(_logos[i].position - SLOT / 2.0, SLOT).has_point(local):
			return i
	return -1


func _halo_texture() -> Texture2D:
	var gradient: = Gradient.new()
	gradient.set_color(0, Color(1.0, 0.85, 0.45, 0.45))
	gradient.set_color(1, Color(1.0, 0.6, 0.2, 0.0))
	var tex: = GradientTexture2D.new()
	tex.gradient = gradient
	tex.fill = GradientTexture2D.FILL_RADIAL
	tex.fill_from = Vector2(0.5, 0.5)
	tex.fill_to = Vector2(1.0, 0.5)
	tex.width = 360
	tex.height = 240
	return tex
