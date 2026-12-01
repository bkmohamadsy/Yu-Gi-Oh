class_name DuelWaitLabel
extends Node2D







var waiting: = false
var _tex: Texture2D
var _counter: = 0
var _clock: = 0.0
var _blend: = NativeBlend.new()


func setup(game: String) -> void :
	_tex = Assets.texture("%s/duel/effect/wait_?.bmp" % game)
	z_index = 85


func _process(delta: float) -> void :
	_clock += NativeClock.ticks(delta)
	while _clock >= 1.0:
		_clock -= 1.0
		if waiting:
			if _counter <= 255: _counter += 4
		elif _counter >= 1:
			_counter -= 4
		_blend.tick()
	_blend.fraction = _clock
	queue_redraw()


func _draw() -> void :
	if _tex == null or _counter <= 224:
		return
	var w: = _tex.get_width()
	var h: = _tex.get_height()
	var t: = DuelVisualMath.cos_fx((((_counter * 8 - 1792) / 2) - 128) & 511)
	var y: = ((h + 16) * t >> 16) - h
	draw_texture(_tex, Vector2(525 - w / 2, _blend.at("y", y)))
