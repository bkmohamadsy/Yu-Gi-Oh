extends Node2D














signal finished

const MOUTH: = [0, 5, 6, 5]
const END_MOUTH: = [0, 6, 7, 6]

var game: = "yugi"
var _dir: = "yugi/bust_up/"
var ending: = false
var winner: = 0
var _layout: Layout
var _counter: = 0
var _random: = 0
var _voice: = ""
var _voice_start: = -1
var _frame: = 0
var _clock: = 0.0
var _done: = false

var _blend: = NativeBlend.new()
var _cursor = preload("res://scenes/duel/duel_cursor_visual.gd").new()

var _screen2: = ""
var _back_has_yugi: = false
var _fill: Variant = null



func _init(game_id: String, end_winner: = 0) -> void :
	game = game_id
	_dir = game + "/bust_up/"
	ending = end_winner != 0
	winner = end_winner


func _ready() -> void :
	add_child(_cursor)
	_cursor.update(get_local_mouse_position(), false)
	if ending:

		var script: String = {2: "lose", 3: "draw"}.get(winner, "win")
		_layout = Assets.layout(_dir + script + ".txt")
		var base: int = {2: 268435538, 3: 268435541}.get(winner, 268435542)
		var count: = _raw(0) % 1000
		_random = UiRandom.draw_mod(count)
		_voice = _end_voice_path(base)
	else:
		_layout = Assets.layout(_dir + "start.txt")
		_random = UiRandom.draw() % 3
		_voice = _start_voice_path()
	if _layout == null or _layout.items.is_empty():
		_done = true



static func _voice_path(id: int) -> String:
	return "yugi/voice/internal/yugi_%02d.wav" % (id - 268435486 + 1)


func _start_voice_path() -> String:
	return _voice_path(268435486 + _random)


func _end_voice_path(base: int) -> String:
	return _voice_path(base + _random)


func _raw(i: int) -> int:
	var v: Variant = _layout.value(i) if i < _layout.items.size() else null
	return 0 if v == null else str(v).to_int()


func _pos(i: int) -> Vector2:
	var v: = _raw(i)
	return Vector2(v / 1000, v % 1000)


func _tex(i: int) -> Texture2D:
	return Assets.texture(_dir + _layout.resource(i))


func _process(delta: float) -> void :
	_cursor.advance(delta)

	_clock = minf(_clock + NativeClock.ticks(delta), 4.0)
	while _clock >= 1.0 and not _done:
		_clock -= 1.0
		if ending:
			_update_end()
		else:
			_update_start()
		_frame += 1
		_blend.tick()

		_done = _counter > (65663 if ending else 65791)
	_blend.fraction = _clock
	queue_redraw()
	if _done:
		set_process(false)
		finished.emit()


func _unhandled_input(event: InputEvent) -> void :
	if event is InputEventMouse:
		var pos: Vector2 = get_global_transform_with_canvas().affine_inverse() * event.position
		_cursor.update(pos, false, -1, PlatformInput.mouse_pressed(MOUSE_BUTTON_LEFT))
		if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
			_cursor.update(pos, false, -1, event.pressed)
			if event.pressed:
				_cursor.click(pos, true)
	get_viewport().set_input_as_handled()


func _voice_over() -> bool:

	return _voice_start >= 0 and Audio.sfx_finished(_voice)


func _play_voice() -> void :
	_voice_start = _frame
	Audio.play_sfx(_voice)




func _update_start() -> void :
	var c: = _counter
	if c == 0:
		_screen2 = "bg"
	if c == 128:

		_back_has_yugi = true
		_screen2 = "back"
		_play_voice()
	if c < 65536:
		if c > 384 and _voice_over():
			_counter = 65536
			return
	elif (c & 15) == 0:

		_screen2 = "back" if (c & 16) != 0 else "flash"
	_counter += 4


func _draw_start() -> void :
	var c: = _counter
	var yugi: = _pos(2)
	var speech: = 7 + _random
	_draw_tex(_tex(0), Vector2.ZERO)
	if _screen2 == "flash":
		_draw_tex(_tex(1), Vector2.ZERO)
	if _screen2 in ["back", "flash"]:
		_draw_tex(_tex(2), yugi)
		_draw_tex(_tex(speech), Vector2.ZERO)
	var x: float = _blend.at("yugi", yugi.x + maxi(0, (96 - c) * 16))
	var origin: = Vector2(x, yugi.y)
	if c <= 128:
		_draw_tex(_tex(2), origin)
	if c >= 128:
		var eyes: = 3 if c == 128 else 4
		_draw_tex(_tex(eyes), origin + _pos(eyes))
	var mouth: int = MOUTH[(c >> 3) & 3]
	if mouth != 0 and c < 65536:
		_draw_tex(_tex(mouth), origin + _pos(mouth))




func _update_end() -> void :
	var c: = _counter
	if c == 4:
		_screen2 = "back"
	if c == 64:
		_back_has_yugi = true
		_screen2 = "back"
	if c == 96:
		_screen2 = "all"
		_play_voice()
	if c > 480 and c < 65536 and _voice_over():
		_counter = 65536
	_counter += 4


func _draw_end() -> void :
	var c: = _counter
	var back: = _tex(0)
	if c == 4:

		draw_rect(Rect2(0, 0, 800, 600), _corner_color(back))
		return
	_draw_surface2()
	var mask: = _tex(1)
	var mask_pos: = _pos(1)
	var h: = mask.get_height() if mask != null else 0
	var shift: = (c - 4) * 16
	if c <= 32:

		var x: float = _blend.at("curtain", int(mask_pos.x) - 2 * shift)
		if x + 1 > 0:
			draw_rect(Rect2(0, mask_pos.y, x + 1, h), _corner_color(back))
		_draw_tex(mask, Vector2(x, mask_pos.y))
	if c <= 64:
		var off: float = _blend.at("off", mini(0, shift - 800))
		var top: = Rect2(0, 0, 800, mask_pos.y)
		var mid: = Rect2(0, mask_pos.y, 800, h)
		var bottom: = Rect2(0, mask_pos.y + h, 800, 600 - mask_pos.y - h)
		_draw_back_part(top, off)
		_draw_part(_tex(2), mid, off)
		_draw_back_part(bottom, off)
	var yugi: = Vector2.ZERO
	if c >= 64:
		yugi = _blend.at("yugi_end", _pos(3) + Vector2(mini(0, (c - 64) * 16 - 500), 0))
		if c <= 96:
			_draw_tex(_tex(3), yugi)
	if c >= 96:
		var eyes: = 4 + int(c != 96)
		_draw_tex(_tex(eyes), yugi + _pos(eyes))
		var mouth: int = END_MOUTH[(c >> 3) & 3]
		if mouth != 0 and c < 65536:
			_draw_tex(_tex(mouth), yugi + _pos(mouth))


func _draw_surface2() -> void :
	match _screen2:
		"back":
			_draw_tex(_tex(0), Vector2.ZERO)
			if _back_has_yugi:
				_draw_tex(_tex(2), Vector2.ZERO)
		"all":
			_draw_tex(_tex(8), Vector2.ZERO)
			_draw_tex(_tex(9 + _random), _pos(9 + _random))



func _draw_back_part(rect: Rect2, off: float) -> void :
	_draw_part(_tex(0), rect, off)
	if _back_has_yugi or _counter > 4:
		_draw_part(_tex(2), rect, off)


func _draw_part(tex: Texture2D, rect: Rect2, off: float) -> void :
	if tex == null or rect.size.x <= 0 or rect.size.y <= 0:
		return
	draw_texture_rect_region(tex, Rect2(rect.position + Vector2(off, 0), rect.size), rect)


func _corner_color(tex: Texture2D) -> Color:
	if _fill == null:
		_fill = tex.get_image().get_pixel(0, 0) if tex != null else Color.BLACK
	return _fill


func _draw_tex(tex: Texture2D, pos: Vector2) -> void :
	if tex != null:
		draw_texture(tex, pos)


func _draw() -> void :
	if _layout == null or _layout.items.is_empty():
		return
	if ending:
		_draw_end()
	else:
		_draw_start()
