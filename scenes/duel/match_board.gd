extends Node2D










var game: = "yugi"
var active: = true
var results: = [0, 0, 0]
var duels: = 1
var outcome: = 0
var _layout: Layout
var _tex: Array[Texture2D] = []
var _state: = 0
var _c: = 0
var _clicked: = false
var _shake: = Vector2.ZERO

var _blend: = NativeBlend.new()


func setup(game_id: String, match_results: Array, duel_count: int, match_outcome: int) -> void :
	game = game_id
	results = match_results.duplicate()
	duels = duel_count
	outcome = match_outcome
	z_index = 75


func _ready() -> void :
	_layout = Assets.layout("%s/duel/match/match.txt" % game)
	for i in _layout.items.size():
		_tex.append(Assets.texture("%s/duel/match/%s" % [game, _layout.resource(i)]))


func click() -> void :
	_clicked = true


func _v(i: int) -> int:
	return str(_layout.value(i)).to_int() if _layout.value(i) != null else 0



func step() -> void :
	if not active:
		return
	_blend.tick()
	_c += 1
	match _state:
		0:
			if _c == 32:
				_next(1)
		1:
			if _c >= 32:
				if outcome != 0:
					_next(2)
				elif _clicked:
					active = false
		2:
			if _c == 32:
				_next(3)
		3:
			if _clicked:
				if outcome == 1:
					_next(4)
				else:
					active = false
		4:
			if _c == 32:
				active = false
	_clicked = false
	var p: = _progress()

	if p >= 64 and p <= 128:
		var x: = 392 + UiRandom.draw() % 17
		_shake = Vector2(x, 292 + UiRandom.draw() % 17)
	else:
		_shake = Vector2(400, 300)
	queue_redraw()



func show_between(fraction: float) -> void :
	_blend.fraction = fraction
	queue_redraw()


func _next(state: int) -> void :
	_state = state
	_c = 0


func _progress() -> int:
	match _state:
		2: return _c * 8
		3, 4: return 256
	return 0


func _scale() -> int:
	match _state:
		0: return DuelVisualMath.cos_fx((4 * _c - 128) & 511) >> 8
		4: return DuelVisualMath.cos_fx((_c & 127) * 4) >> 8
	return 256


func _draw() -> void :
	if not active or _tex.is_empty():
		return
	var board: = _tex[0]
	var p: = _progress()
	var center: = _shake
	var d: = 0.0
	if p > 128:
		d = _blend.at("drop", p - 128)
		center = Vector2(400, 300 + floorf(d / 2))
	var k: float = _blend.at("scale", _scale() / 256.0)
	var size: = board.get_size() * k
	var top_left: = center - size / 2
	draw_texture_rect(board, Rect2(top_left, size), false)

	for i in duels:
		_marks(top_left, k, i, 1.0)
	if _state == 1 and _c < 32 and (_c & 4) == 0:
		_marks(top_left, k, duels - 1, 64 / 256.0)
	if p != 0 and outcome >= 1 and outcome <= 3:
		var label: = _tex[outcome + 4 + _extra()]
		var text_scale: = 256
		if p < 64:
			text_scale = 384 - (DuelVisualMath.cos_fx((2 * p - 128) & 511) >> 9)
		var ls: Vector2 = label.get_size() * _blend.at("label", text_scale) / 256.0
		draw_texture_rect(label, Rect2(Vector2(400 - ls.x / 2, 300 - ls.y / 2 - d), ls), false)


func _marks(top_left: Vector2, k: float, i: int, alpha: float) -> void :
	if i < 0 or i >= 3:
		return
	var x: = _v(1) + (_v(3) % 1000) * i
	var y: = _v(2)
	var row: = _v(4) % 1000


	var extra: = _extra()
	match int(results[i]):
		1:
			_mark(3 + extra, top_left, Vector2(x, y), k, alpha)
			_mark(1, top_left, Vector2(x, y + row), k, alpha)
		2:
			_mark(2, top_left, Vector2(x, y), k, alpha)
			_mark(3, top_left, Vector2(x, y + row), k, alpha)
		3:
			_mark(4 + extra, top_left, Vector2(x, y + row / 2), k, alpha)



func _extra() -> int:
	return 1 if _layout != null and _layout.index_of("close_m_?.bmp") >= 0 else 0


func _mark(index: int, top_left: Vector2, center: Vector2, k: float, alpha: float) -> void :
	var tex: = _tex[index]
	var size: = tex.get_size() * k
	draw_texture_rect(tex, Rect2(top_left + center * k - size / 2, size), false, Color(1, 1, 1, alpha))
