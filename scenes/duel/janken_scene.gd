extends Node2D















signal finished(options: int)

signal lost


var lan: = false
var _lan_closed: = false

const DIR: = "yugi/janken/"
var game: = "yugi"
var _dir: = DIR

const X0: = 0
const X1: = 200
const X2: = 600
const Y0: = 50
const Y1: = 250
const Y2: = 350
const Y3: = 550
var W: = 200
var H: = 200

var _layout: Layout
var _tex: Array[Texture2D] = []
var _state: = 0
var _t: = 0
var _ready_flag: = 0
var _scroll_me: = 0
var _target_me: = 0
var _scroll_cpu: = 0
var _target_cpu: = 0
var _speed: = 0
var _ease: = 0
var _pick_me: = -1
var _pick_cpu: = -1
var _cpu_hand: = -1
var _result: = 0
var _rounds: = 0
var _button: = -1
var _dim_pending: = -1
var _cmds: Array = []
var _prev_cmds: Array = []
var _cmd_pairs: = {}
var _clock: = 0.0
var _clicked: = false
var _keys: = {}
var _done: = false
var _mouse: = Vector2(-1, -1)
var _cursor = preload("res://scenes/duel/duel_cursor_visual.gd").new()

func _init(game_id: = "yugi") -> void :
	game = game_id
	_dir = game + "/janken/"


func _ready() -> void :
	_layout = Assets.layout(_dir + "janken.txt")
	for i in _layout.items.size():
		_tex.append(Assets.texture(_dir + _layout.resource(i)))

	W = _tex[25].get_width()
	H = _tex[25].get_height()
	_mouse = get_local_mouse_position()
	add_child(_cursor)
	_cursor.update(_mouse, false)
	_scroll_me = _initial_scroll()
	_scroll_cpu = W * 1280
	Audio.play_music("%s/voice/stream/%s.wav" % [game, "install" if game == "yugi" else "m_jyank"])


	var previous: int = Game.match_results[Game.match_duel - 2] if Game.duel_mode == 1 and Game.match_duel > 1 else 0
	if previous == 1 or previous == 2:
		_result = int(previous == 1) + 1
		var tiles: = (W * 7 - (800 - W) / 2) * 256
		_scroll_cpu = tiles
		_scroll_me = tiles
		_pick_cpu = 7
		_pick_me = 7
		_t = 0
		_button = UiRandom.draw() & 1
		_state = 6


func _unhandled_input(event: InputEvent) -> void :
	if event is InputEventMouse:
		_mouse = get_global_transform_with_canvas().affine_inverse() * event.position
		_cursor.update(_mouse, false, -1, PlatformInput.mouse_pressed(MOUSE_BUTTON_LEFT))
		if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
			_cursor.update(_mouse, false, -1, event.pressed)
			if event.pressed:
				_cursor.click(_mouse, true)
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		_clicked = true
	elif event is InputEventKey and event.pressed and not event.echo:

		var code: int = {KEY_UP: 1, KEY_DOWN: 2, KEY_LEFT: 3, KEY_RIGHT: 4, KEY_ENTER: 6, 
			KEY_KP_ENTER: 6, KEY_SPACE: 6}.get((event as InputEventKey).keycode, 0)
		if code != 0:
			_keys[code] = true
	get_viewport().set_input_as_handled()


func _process(delta: float) -> void :
	_cursor.advance(delta)
	_clock = minf(_clock + NativeClock.ticks(delta), 4.0)
	var stepped: = false
	while _clock >= 1.0 and not _done:
		_clock -= 1.0
		_step()
		_clicked = false
		_keys.clear()
		_net_receive()
		stepped = true
	if stepped: _pair_commands()
	queue_redraw()


func _key(code: int) -> bool:
	return _keys.has(code)




func _warp(pos: Vector2) -> void :
	PointerGlide.request(_mouse, pos)




func _glide_step() -> void :
	var at: = PointerGlide.step(self, _mouse)
	if at != _mouse:
		_mouse = at
		_cursor.update(at, false)




func _step() -> void :
	if _dim_pending >= 0:
		_tex[_dim_pending] = _dimmed(_tex[_dim_pending])
		_dim_pending = -1
	_glide_step()
	_prev_cmds = _cmds
	_cmds = []
	var mx: = int(_mouse.x)
	var my: = int(_mouse.y)
	var over_me: = mx >= 0 and mx < 800 and my >= Y2 and my < Y3
	match _state:
		0:
			_frame_draw()
			_speed += 16 if _speed < 512 else 0
			_scroll_cpu += _speed
			_scroll_me += _speed
			_t += 1
			if _t == 1:
				_net(64612)
			if _t >= 32 and _ready_flag >= 1:
				_warp(Vector2(400, H / 2 + Y2))
				_pick_cpu = -1
				_next()
		1:
			if _t == 0:
				_target_me = 0
			_t += 1 if _t < 8 else 0
			if _target_me == 0:
				_pick_me = ((_scroll_me >> 8) + mx) / W if over_me else -1
			_frame_draw()
			if _target_me == 0:
				if over_me:
					_speed -= 16 if _speed > 0 else 0
				else:
					_speed += 16 if _speed < 512 else 0
				_scroll_me = posmod(_speed + _scroll_me, W * 768) + W * 768
				if _key(4) or _key(3):
					if _pick_me == -1:
						_warp(Vector2(400, H / 2 + Y2))
					else:
						var x: = W * (int(_key(4)) - int(_key(3)) + _pick_me) + W / 2 - (_scroll_me >> 8)
						if x >= 0 and x <= 799:
							_warp(Vector2(x, H / 2 + Y2))
				if over_me and (_clicked or _key(6)):
					_ease = 0
					_target_me = (_pick_me * W - 400 + W / 2) * 256
					_net(64613)
					Audio.play_sfx("%s/voice/internal/cursor.wav" % game)
			else:
				_ease += 1 if _ease < 16 else 0
				_scroll_me = (_scroll_me - _target_me) * (16 - _ease) / (17 - _ease) + _target_me
				if _cpu_hand >= 0:

					_pick_cpu = (_scroll_cpu >> 8) / W
					while posmod(_pick_cpu, 3) != _cpu_hand % 3:
						_pick_cpu += 1
					_target_cpu = (_pick_cpu * W - 400 + W / 2) * 256
					_cpu_hand = -1
					_state += 1
					_t = 0
			_scroll_cpu = posmod(_scroll_cpu + 512, W * 768) + W * 768
		2:
			_ease += 1 if _ease < 16 else 0
			_scroll_me = (_scroll_me - _target_me) * (16 - _ease) / (17 - _ease) + _target_me
			_t += 1 if _t < 16 else 0
			_scroll_cpu = (_scroll_cpu - _target_cpu) * (16 - _t) / (17 - _t) + _target_cpu
			_frame_draw()
			if _t == 16:
				_ready_flag = 3
				_next()
		3:
			_t += 16
			_hands_draw(Rect2i(X1, Y0, X2 - X1, Y3 - Y0))
			_frame_draw()
			if _t == 0:
				_pick_cpu = -1
				_speed = 0
				_state = 1
				_t = 0
			if _t == 256:
				var a: = _pick_cpu
				var b: = _pick_me
				if a <= b:
					b = (b - a) % 3
					a = 3
				_result = (a - b) % 3
				_next()
		4:
			_hands_draw(Rect2i(X1, Y0, X2 - X1, Y3 - Y0))
			_frame_draw()
			_t += 1
			if _result == 0:
				if _t == 8:
					_state -= 1
					_t = -256
			else:
				if _t == 32:
					_next()
				if _t == 8:

					_dim_pending = posmod(_pick_cpu if _result == 1 else _pick_me, 3) * 5 + 13
		5:
			_enter_buttons()
		6:
			if _result != 2:
				_button = -1
				if mx >= X1 and mx < X2:
					if my >= Y0 and my < Y1: _button = 0
					if my >= Y2 and my < Y3: _button = 1
			_buttons_draw()
			_frame_draw()
			if _result == 2:
				if _button >= 0:
					_next()
					Audio.play_sfx("%s/voice/internal/decide.wav" % game)
			else:
				if _key(1):
					_warp(Vector2(400, H / 2 + Y0))
				elif _key(2):
					_warp(Vector2(400, H / 2 + Y2))
				if _button >= 0 and (_clicked or _key(6)):
					_net(64614)
					_next()
					Audio.play_sfx("%s/voice/internal/decide.wav" % game)
		7:
			_t += 8
			_buttons_draw()
			_frame_draw()
			if _t == 384:
				_net(64615)
			elif _t > 384 and _ready_flag > 6:
				_done = true
				if UiRandom.log_draws:
					print("janken: opciones %d tras %d rondas, MT %d" % [_button, _rounds, UiRandom.shared_draws])
				finished.emit(_button)





func _net(kind: int) -> void :
	if not lan:
		match kind:
			64612: _ready_flag = 1
			64613: _cpu_choose()
			64615: _ready_flag = 7
		return
	var value: = 0
	match kind:
		64613:
			_rounds += 1
			value = posmod(_pick_me, 3)
		64614:

			value = _button ^ _lan_index()
	var payload: = PackedByteArray()
	if kind in [64613, 64614]:
		payload.resize(2)
		payload.encode_u16(0, value)
	Lan.send_message(kind, payload)


func _lan_index() -> int:
	return 1 if Lan.is_host else 0




func _net_receive() -> void :
	if not lan or _lan_closed:
		return
	if not Lan.active():
		Lan.close()
		_done = true
		lost.emit()
		return
	var packet: = Lan.receive()
	if packet.size() < 2:
		return
	var value: = packet.decode_u16(2) if packet.size() >= 4 else 0
	match packet.decode_u16(0):
		64612:
			_ready_flag = 1
		64613:
			_cpu_hand = value % 3
		64614:
			_button = (value ^ _lan_index()) & 1
		64615:
			_ready_flag = 7
			_lan_closed = true


func _next() -> void :
	_state += 1
	_t = 0







func _dimmed(tex: Texture2D) -> Texture2D:
	if tex == null:
		return null
	var image: = tex.get_image()
	image.convert(Image.FORMAT_RGBA8)
	var data: = image.get_data()
	for i in range(0, data.size(), 4):
		if data[i + 3] == 0:
			continue
		data[i] = data[i] * 160 / 255
		data[i + 1] = data[i + 1] * 160 / 255
		data[i + 2] = data[i + 2] * 160 / 255
		if data[i] == 0 and data[i + 1] == 0 and data[i + 2] == 0:
			data[i + 3] = 0
	return ImageTexture.create_from_image(Image.create_from_data(image.get_width(), 
		image.get_height(), false, Image.FORMAT_RGBA8, data))


func _initial_scroll() -> int:
	return W * 1280


func _enter_buttons() -> void :
	_t += 32
	var close: = DuelVisualMath.cos_fx((_t / 2 - 128) & 511) * H >> 16
	_hands_draw(Rect2i(X1, Y0 + close, X2 - X1, Y3 - Y0 - 2 * close))
	_buttons_draw()
	_frame_draw()
	if _t >= 256:
		if _result != 2:
			_warp(Vector2(400, H / 2 + Y0))
		_next()




func _cpu_choose() -> void :
	_cpu_hand = UiRandom.draw() % 3
	var diff: = _cpu_hand - _pick_me if _pick_me < _cpu_hand else 3 - (_pick_me - _cpu_hand) % 3
	if _rounds != 0 and diff % 3 == 0:
		_cpu_hand = UiRandom.draw() % 3
	_rounds += 1
	_button = UiRandom.draw() & 1




func _blit(index: int, pos: Vector2, alpha: = 1.0) -> void :
	_cmds.append(["tex", index, pos, alpha])



func _frame_draw() -> void :
	var slide: = 0
	if _state == 7:
		slide = (_tex[1].get_height() - Y0) * clampi(_t - 128, 0, 128) >> 7
	_blit(0, Vector2(X0, Y0 - _tex[0].get_height()))
	_blit(1, Vector2(X1, slide - _tex[1].get_height() + Y0))
	_blit(2, Vector2(X2, Y0 - _tex[2].get_height()))
	_blit(6, Vector2(X0, Y1))
	_blit(9, Vector2(X2, Y1))
	_blit(3, Vector2(X0, Y3))
	_blit(4, Vector2(X1, Y3 - slide))
	_blit(5, Vector2(X2, Y3))
	var v: = 256
	if _state == 1:
		v = maxi(256, _t * 256 / 8 + 256)
	if _state == 2:
		v = maxi(256, 512 - _t * 256 / 8)
	if _state == 3:
		v = (128 - mini(absi(_t), 128)) * 2
	_middle_draw(v)
	_strips_draw()


func _middle_draw(v: int) -> void :
	if _state <= 3:


		if v == 512:
			_blit(8, Vector2(X1, Y1))
		elif v == 256:
			_blit(7, Vector2(X1, Y1))
		elif v > 256:
			_blit(7, Vector2(X1, Y1))
			_blit(8, Vector2(X1, Y1), (v - 256) / 256.0)
		elif v > 0:
			_blit(7, Vector2(X1, Y1), v / 256.0)



func _strips_draw() -> void :
	var spread: = 0
	var alpha: = 256
	if _state == 3:
		var a: = mini(absi(_t), 128)
		spread = ((400 - W) / 2) * a * 2 >> 8
		alpha = (128 - a) * 2
	if _state > 3:
		spread = (400 - W) / 2
		alpha = 0

	var k: = int((_scroll_cpu >> 8) / W)
	var x: = - posmod(_scroll_cpu >> 8, W)
	while x < 800:
		var off: = spread if k < _pick_cpu else ( - spread if k > _pick_cpu else 0)
		var index: = 25 + int(k == _pick_cpu)
		var pos: = Vector2(off - W - x + 800, Y0)
		if k == _pick_cpu and alpha < 256:
			if alpha != 0: _blit(index, pos, alpha / 256.0)
		else:
			_blit(index, pos)
		k += 1
		x += W

	k = (_scroll_me >> 8) / W
	x = - posmod(_scroll_me >> 8, W)
	while x <= 799:
		var off: = - spread if k < _pick_me else (spread if k > _pick_me else 0)
		var index: = (posmod(k, 3) + 2) * 5
		if k == _pick_me:
			index += 1 + int(_state == 2 or (_state == 1 and _target_me != 0))
			if alpha < 256:
				if alpha != 0: _blit(index, Vector2(off + x, Y2), alpha / 256.0)
				k += 1
				x += W
				continue
		_blit(index, Vector2(off + x, Y2))
		k += 1
		x += W





func _hands_draw(fill: Rect2i) -> void :
	_cmds.append(["fill", fill])
	var v: = 256 if _state != 3 else absi(_t)
	var shown: = _state > 4 or (_state == 4 and _t > 8)
	var me: = posmod(_pick_me, 3) * 5 + 13
	var cpu: = posmod(_pick_cpu, 3) * 5 + 13
	var clip: = Rect2i(X1, Y0, X2 - X1, Y3 - Y0)
	if v == 256:
		var win_y: = 0
		var mine: = _tex[me + int(shown and _result == 1)]
		_blit(me + int(shown and _result == 1), Vector2(400 - mine.get_width() / 2, Y3 - mine.get_height() + 32))
		if _result == 1:
			win_y = Y3 - mine.get_height() / 2 + 32
		var yugi: = _tex[cpu + int(shown and _result == 2)]
		_cmds.append(["rot", cpu + int(shown and _result == 2), Vector2(400, yugi.get_height() / 2 + Y0 - 32), 256, Rect2i()])
		if _result == 2:
			win_y = yugi.get_height() / 2 + Y0 - 32
		if shown and win_y != 0:
			var label: = _tex[28]
			_blit(28, Vector2(400 - label.get_width() / 2, win_y - label.get_height() / 2))
	elif v > 128:
		var t: = v - 128
		var mh: = _tex[me].get_height()
		var mine_angle: = 128 - v / 2
		_cmds.append(["rot", me, Vector2(400, Y3 - (t * mh >> 7) + mh / 2 + 32), mine_angle, clip])
		var ch: = _tex[cpu].get_height()
		var cpu_angle: = 384 - v / 2
		_cmds.append(["rot", cpu, Vector2(400, Y0 + (t * ch >> 7) + ch / 2 - ch - 32), cpu_angle, clip])



func _buttons_draw() -> void :
	match _state:
		5:
			var c: = DuelVisualMath.cos_fx((_t / 2 - 128) & 511) * H >> 16
			_button_blit(0, Vector2(X1, Y0 - H + c), 256)
			_blit(7, Vector2(X1, Y1), mini(_t, 255) / 256.0)
			_button_blit(1, Vector2(X1, Y3 - c), 256)
		6:
			_button_blit(0, Vector2(X1, Y0), 256)
			_blit(7, Vector2(X1, Y1))
			_button_blit(1, Vector2(X1, Y2), 256)
		7:
			var move: = clampi(_t - 128, 0, 128)
			if _t < 256:
				_cmds.append(["fill", Rect2i(X1, Y0, X2 - X1, Y3 - Y0)])
			if _t < 128:
				_blit(7, Vector2(X1, Y1), (128 - _t) * 2 / 256.0)
			var other: = int(_button == 0)
			_button_blit(other, Vector2(X1, Y2 if _button == 0 else Y0), (128 - _t) * 2)
			var base: = Y0 if _button == 0 else Y2

			_button_blit(_button, Vector2(X1, ((300 - H / 2 - base) * move / 128) + base), 256)


func _button_blit(which: int, pos: Vector2, alpha: int) -> void :
	var index: = 29 + int(_button == which) + 2 * int(which != 0)
	if alpha > 255:
		_blit(index, pos)
	elif alpha >= 0:
		_blit(index, pos, alpha / 256.0)




func _command_piece(cmd: Array) -> Array:
	return [cmd[0], cmd[1]]


func _pair_commands() -> void :
	_cmd_pairs.clear()
	if not NativeClock.interpolate:
		return
	var items: = []
	for cmds: Array in [_prev_cmds, _cmds]:
		var list: = []
		for j in cmds.size():
			var cmd: Array = cmds[j]
			match cmd[0]:
				"fill": list.append([j, ["fill"], Vector2(Rect2(cmd[1]).position)])
				"tex", "rot": list.append([j, _command_piece(cmd), Vector2(cmd[2])])
				"scaled": list.append([j, _command_piece(cmd), Vector2(Rect2(cmd[2]).position)])
		items.append(list)
	for pair in NativeBlend.pairs(items[0], items[1]):
		_cmd_pairs[items[1][pair[1]][0]] = items[0][pair[0]][0]


func _draw() -> void :
	NativeJankenRaster.begin(self)
	draw_rect(Rect2(0, 0, 800, 600), Color.BLACK)
	var t: = clampf(_clock, 0.0, 1.0) if NativeClock.interpolate else 1.0
	for j in _cmds.size():
		var cmd: Array = _cmds[j]
		var before: Array = _prev_cmds[_cmd_pairs[j]] if _cmd_pairs.has(j) else cmd
		match cmd[0]:
			"fill":
				draw_rect(NativeBlend.mix(before[1], cmd[1], t), Color.BLACK)
			"tex":
				var tex: = _tex[cmd[1]]
				if tex != null:
					draw_texture(tex, Vector2(before[2]).lerp(cmd[2], t), Color(1, 1, 1, lerpf(before[3], cmd[3], t)))
			"rot":
				var turn: = wrapf(float(cmd[3]) - float(before[3]), -256.0, 256.0)
				_draw_rotated(_tex[cmd[1]], Vector2(before[2]).lerp(cmd[2], t), float(cmd[3]) - turn * (1.0 - t), cmd[4])
			"region":
				var source: Rect2 = cmd[3]
				draw_texture_rect_region(_tex[cmd[1]], Rect2(cmd[2], source.size), source)
			"scaled":
				NativeJankenRaster.draw_scaled(self, _tex[cmd[1]], NativeBlend.mix(Rect2(before[2]), Rect2(cmd[2]), t))


	NativeJankenRaster.finish(self)




func _draw_rotated(tex: Texture2D, center: Vector2, angle: float, clip: Rect2i) -> void :
	NativeJankenRaster.draw(self, tex, center, angle, clip)
