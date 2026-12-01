class_name DuelLifePoints
extends Node2D





























const CRYSTAL: = Vector2(28, 0)
const CRYSTAL_Y: = [549, 13]
const DIGITS_RIGHT: = 222
const DIGITS_Y: = [563, 26]

var _game: = "yugi"
var _crystal: Texture2D
var _water: Array[Texture2D] = []
var _digits: Texture2D

var _res: Array[Texture2D] = []
var _pos: Array[PackedInt32Array] = []

var _wave: = [0, 0]
var _shake: = [0, 0]
var _shown: = [-1, -1]
var _lp: = [8000, 8000]
var _match_res: Array[Texture2D] = []
var _match_xy: = PackedInt32Array([99, 14, 551])
var _match_steps: = PackedInt32Array([0, 12, 24, 38])
var _frame: = 0
var _blend: = NativeBlend.new()


func setup(game: String) -> void :
	_game = game
	_shown = [-1, -1]
	_res.clear()
	_pos.clear()
	if game in ["kaiba", "joey"]:
		for item in Assets.layout("%s/duel/life/lifepoint.txt" % game).items:
			_res.append(Assets.texture("%s/duel/life/%s.png" % [game, String(item["resource"]).get_basename().to_lower()]))
			_pos.append(Layout.groups(item["value"]))
		_digits = _res[0]
	else:
		_crystal = _tex(game, "lp_crystal")
		_water = [_tex(game, "lp_water"), _tex(game, "lp_water2")]
		_digits = _tex(game, "lp_123")
	_match_res.clear()
	var match_layout = Assets.layout("%s/duel/life/match.txt" % game)
	for item in match_layout.items:
		_match_res.append(Assets.texture("%s/duel/life/%s" % [game, item["resource"]]))
	if match_layout.items.size() >= 2:
		_match_xy = Layout.groups(match_layout.items[0]["value"])
		var bands: = int(match_layout.items[1]["value"])
		_match_steps = PackedInt32Array([0, bands / 10000, (bands / 100) % 100, bands % 100])
	queue_redraw()


func _tex(game: String, name: String) -> Texture2D:
	var path: = "%s/duel/life/%s.png" % [game, name]
	return Assets.texture(path if Assets.exists(path) else "yugi/duel/life/%s.png" % name)



func step(lp: Array) -> void :
	_frame += 1
	_blend.tick()
	for p in 2:
		var value: = maxi(int(lp[p]), 0)
		if _shown[p] >= 0 and value != _shown[p]:

			_shake[p] = 31
		_shown[p] = value
		var speed: = 1 if _game == "kaiba" else 1 + int(_shake[p] != 0)
		_wave[p] = (_wave[p] + speed) & 127
		_shake[p] -= int(_shake[p] > 0)
		_lp[p] = value
	queue_redraw()



func show_between(fraction: float) -> void :
	_blend.fraction = fraction
	if _game == "kaiba": queue_redraw()


func _draw() -> void :
	if _game == "kaiba":
		_draw_kaiba()
		return
	if _game == "joey":
		_draw_joey()
		return
	if _crystal == null:
		return
	for p in 2:
		var lp: int = _lp[p]
		var top: int = CRYSTAL_Y[p]
		var water: Texture2D = _water[1 if lp < 2501 else 0]
		var level: = mini(lp / 200, 40) - 23
		var x0: int = _wave[p] / 2
		var y0: int = (_shake[p] / 8) * 64
		if water != null:
			if level < 0:
				var h: = 43 + level
				if h > 0:
					draw_texture_rect_region(water, Rect2(CRYSTAL.x, top - level, 48, h), Rect2(x0, y0, 48, h))
			else:
				draw_texture_rect_region(water, Rect2(CRYSTAL.x, top, 48, 43), Rect2(x0, y0 + level, 48, 43))
		draw_texture(_crystal, Vector2(CRYSTAL.x, top))
		_draw_digits(lp, DIGITS_RIGHT, DIGITS_Y[p])
		if Game.duel_mode == 1:
			_draw_match_marks(p)


func _draw_match_marks(p: int) -> void :
	if _match_res.size() < 9:
		return
	var y: int = _match_xy[2] if p == 0 else _match_xy[1]
	for i in 3:
		var r: int = Game.match_results[i]
		var index: = 0
		if i < Game.match_duel:
			index = ((_frame >> 4) & 1) + 1 if i == Game.match_duel - 1 and r == 0 else p + 1 + 2 * r
		var tex: = _match_res[index]
		if tex == null:
			continue
		var band: = Rect2(0, _match_steps[i], tex.get_width(), _match_steps[i + 1] - _match_steps[i])
		draw_texture_rect_region(tex, Rect2(Vector2(_match_xy[0], y + _match_steps[i]), band.size), band)




func _draw_kaiba() -> void :
	if _res.size() < 14:
		return
	var digits: PackedInt32Array = _pos[0]
	for p in 2:
		var lp: int = _lp[p]
		var dy: int = digits[2] - digits[1] if p == 0 else 0
		var segments: = (lp + 249) / 250
		if segments > 0:
			var bar: = 1 + int(lp > 2500)
			var left: = (12 - segments) * 10 if segments < 12 else 0
			_blit(bar, left, dy, left, -1)
		segments -= 12
		if segments > 0:
			_blit(3 + mini(segments, 8), 0, dy)
		segments -= 8
		if segments > 0:
			_blit(3, 0, dy, 0, segments * 10 if segments < 12 else -1)
		var c: int = _wave[p]
		var alpha: float = _blend.at([p, c < 64], mini(DuelVisualMath.cos_fx((c & 63) * 4 - 128) >> 8, 255))
		_blit(12 + int(c < 64), 0, dy, 0, -1, alpha)
		_draw_digits(lp, digits[0], digits[2] if p == 0 else digits[1])
		if Game.duel_mode == 1: _draw_match_marks(p)




func _draw_joey() -> void :
	if _res.size() < 7: return
	var digits: = _pos[0]
	for p in 2:
		var side: = 1 if p == 1 else 0
		_blit(3 + side, 0, 0)
		var fill: = _res[5 + side]
		if fill != null:
			var width: = mini(_lp[p], 8000) * fill.get_width() / 8000
			_blit(5 + side, 0, 0, 0, width)
		_draw_digits(_lp[p], digits[0], digits[2] if p == 0 else digits[1])
		if Game.duel_mode == 1: _draw_match_marks(p)
		_blit(1 + side, 0, 0)




func _blit(index: int, dx: int, dy: int, left: = 0, right: = -1, alpha: = 255.0) -> void :
	var tex: = _res[index]
	if tex == null:
		return
	var xy: PackedInt32Array = _pos[index]
	var w: = tex.get_width() if right < 0 else right
	if w <= left:
		return
	var h: = tex.get_height()
	draw_texture_rect_region(tex, Rect2(xy[0] + dx, xy[1] + dy, w - left, h), Rect2(left, 0, w - left, h), Color(1, 1, 1, alpha / 255.0))




func _draw_digits(value: int, right: int, top: int) -> void :
	if _digits == null:
		return
	var glyph: = _digits.get_width() / 10
	var h: = _digits.get_height()
	var x: = right
	while true:
		x -= glyph
		draw_texture_rect_region(_digits, Rect2(x, top, glyph, h), Rect2((value % 10) * glyph, 0, glyph, h))
		value /= 10
		if value == 0:
			break
