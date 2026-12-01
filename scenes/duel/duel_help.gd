class_name DuelHelp
extends Node2D












var _game: = "yugi"
var _shown: = -1
var _counter: = 256
var _target: = {}
var _blend: = NativeBlend.new()


func setup(game: String) -> void :
	_game = game
	_shown = -1
	z_index = 60




func step(duel: Duel, hover: Dictionary, click: bool) -> void :
	_blend.tick()
	_counter += 4 if _counter < 256 else 0
	var wanted: = duel.help_index
	duel.help_index = -1
	if hover.is_empty():
		_shown = -1
		queue_redraw()
		return
	if _shown < 0:
		if wanted >= 0 and (wanted == 9 or int(hover["p"]) == 0) and click:
			_shown = wanted
			_target = hover.duplicate()
			_counter = 0
	elif not (wanted == _shown and int(hover["p"]) == int(_target["p"]) and int(hover["loc"]) == int(_target["loc"]) and int(hover["i"]) == int(_target["i"])):
		_shown = -1
	queue_redraw()



func show_between(fraction: float) -> void :
	_blend.fraction = fraction
	if _shown >= 0 and _counter < 20: queue_redraw()


func _draw() -> void :
	if _shown < 0:
		return
	var tex: = Assets.texture("%s/duel/help/help%02d_?.yga" % [_game, _shown + 1])
	if tex == null:
		return
	var w: = int(tex.get_width())
	var h: = int(tex.get_height())
	var pos: Vector2 = _target["pos"]
	var card_h: = 145 if int(_target["loc"]) == 11 else 72
	var card_top: = int(pos.y) - card_h / 2
	var cx: = mini(int(pos.x), 800 - w / 2)
	var scale: = 256
	if _counter < 16:
		scale = DuelVisualMath.cos_fx(_counter * 8 - 128) >> 8
	var shown_h: float = _blend.at([_shown, str(_target)], (h * scale) >> 8)
	var center_y: = maxi(card_top, h) - h / 2
	var top: = center_y - shown_h / 2

	draw_texture_rect(tex, Rect2(cx - w / 2, top, w, shown_h), false)
