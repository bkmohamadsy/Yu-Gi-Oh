class_name DuelDemoLabel
extends Node2D






var _tex: Texture2D
var _counter: = 0
var _clock: = 0.0
var _blend: = NativeBlend.new()


func setup(game: String) -> void :
	var path: = "%s/duel/effect/demo_font_s.png" % game
	_tex = Assets.texture(path if Assets.exists(path) else "yugi/duel/effect/demo_font_s.png")
	z_index = 90


func _process(delta: float) -> void :
	_clock += NativeClock.ticks(delta)
	while _clock >= 1.0:
		_clock -= 1.0
		_counter = (_counter + 4) & 255
		_blend.tick()
	_blend.fraction = _clock
	queue_redraw()


func _draw() -> void :
	if _tex == null:
		return
	var alpha: = 255
	if _counter < 64:
		alpha = mini(DuelVisualMath.cos_fx(_counter * 2 - 128) >> 8, 255)
	elif _counter >= 193:
		alpha = mini(DuelVisualMath.cos_fx(_counter * 2 + 128) >> 8, 255)
	var top_left: = Vector2(788, 588) - _tex.get_size()
	draw_texture(_tex, top_left, Color(1, 1, 1, maxf(_blend.at("alpha", alpha), 0) / 255.0))
