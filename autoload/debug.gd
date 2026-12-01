extends Node








































const KEY_INTERVAL: = 12

var _keys: PackedStringArray = []
var _shot: = ""
var _shot_frame: = 60
var _frame: = 0


var _replay: Array = []
var _replay_at: = 0
var _replay_anchor: = -1
var _replay_down: Array = []




var _scene_ticks: Array = []
var _port_scene_frames: Array = []
var _last_screen: Node
var _seed_from_trace: = false


var _duel_seeds: Array[int] = []

var _shots: Array = []
var _shots_dir: = ""
var _shots_saved: = 0

var _values: FileAccess

var headless_wipe: = false
const VALUES_LIMIT: = 6000
const SHOT_WINDOW: = 2


func _ready() -> void :
	process_mode = Node.PROCESS_MODE_ALWAYS
	var keys: = Paths.cmdline_value("keys")
	if keys != "":
		_keys = keys.split(",")
	_shot = Paths.cmdline_value("shot")
	var frames: = Paths.cmdline_value("shot-frames")
	if frames != "":
		_shot_frame = frames.to_int()
	if _keys.size() > 0:
		_shot_frame += _keys.size() * KEY_INTERVAL
	var replay: = Paths.cmdline_value("ui-replay")
	if replay != "":
		_load_replay(replay, Paths.cmdline_value("ui-anchor").to_int() if Paths.cmdline_value("ui-anchor") != "" else 2)
		NativeClock.interpolate = false
	_shots_dir = Paths.cmdline_value("ui-shots")
	if _shots_dir != "" and not _shots.is_empty():
		DirAccess.make_dir_recursive_absolute(_shots_dir)
		RenderingServer.frame_post_draw.connect(_save_shot)
	var values_path: = Paths.cmdline_value("ui-values")
	if values_path != "" and not _replay.is_empty():
		_values = FileAccess.open(values_path, FileAccess.WRITE)
		headless_wipe = true
		Audio.log_played = true
	UiRandom.log_draws = OS.get_cmdline_user_args().has("--ui-rand-log")
	var ui_seed: = Paths.cmdline_value("ui-seed")
	if ui_seed != "":
		UiRandom.seed_shared(ui_seed.to_int())
		print("ui-seed: %d (--ui-seed)" % UiRandom.shared_seed)


func start_override() -> String:
	return Paths.cmdline_value("start")




func next_duel_seed() -> int:
	if _duel_seeds.is_empty():
		return -1
	var s: int = _duel_seeds.pop_front()
	print("duel-seed: %d (traza)" % s)
	return s


func _process(_delta: float) -> void :
	_frame += 1
	if not _replay.is_empty():
		_step_replay()
	var key_index: = _frame / KEY_INTERVAL - 2
	if _frame % KEY_INTERVAL == 0 and key_index >= 0 and key_index < _keys.size():
		var key: = _keys[key_index]
		if key.begins_with("wheel_"):
			_wheel(key == "wheel_up")
		elif key.begins_with("text@"):
			var focus: = get_viewport().gui_get_focus_owner()
			if focus is LineEdit:
				focus.text = key.get_slice("@", 1)
		elif key.begins_with("click@") or key.begins_with("rclick@"):
			var xy: = key.get_slice("@", 1).split(":")
			_click(Vector2(xy[0].to_float(), xy[1].to_float()), key.begins_with("r"))
		else:
			_press("ui_" + key)
	if _shot != "" and _frame == _shot_frame:
		var image: = get_viewport().get_texture().get_image()
		image.save_png(_shot)
		print("captura: ", _shot)
		Audio.stop_all()
		get_tree().quit.call_deferred()




func _save_shot() -> void :
	if _replay_anchor < 0:
		return
	for shot: Array in _shots:
		var at: = _port_frame_for(int(shot[0]), int(shot[1]))
		if at >= 0 and absi(_frame - at) <= SHOT_WINDOW:
			get_viewport().get_texture().get_image().save_png(_shots_dir.path_join("port%08d.png" % _frame))
			_shots_saved += 1
			return



func _click(pos: Vector2, right: bool) -> void :
	var motion: = InputEventMouseMotion.new()
	motion.position = pos
	get_viewport().push_input(motion, true)
	for pressed in [true, false]:
		var ev: = InputEventMouseButton.new()
		ev.button_index = MOUSE_BUTTON_RIGHT if right else MOUSE_BUTTON_LEFT
		ev.pressed = pressed
		ev.position = pos
		get_viewport().push_input(ev, true)



func _wheel(up: bool) -> void :
	var ev: = InputEventMouseButton.new()
	ev.button_index = MOUSE_BUTTON_WHEEL_UP if up else MOUSE_BUTTON_WHEEL_DOWN
	ev.pressed = true
	ev.position = Vector2(500, 300)
	get_viewport().push_input(ev, true)


func _press(action: String) -> void :
	for pressed in [true, false]:
		var ev: = InputEventAction.new()
		ev.action = action
		ev.pressed = pressed
		Input.parse_input_event(ev)





const VK_KEYS: = {8: KEY_BACKSPACE, 9: KEY_TAB, 13: KEY_ENTER, 16: KEY_SHIFT, 
	17: KEY_CTRL, 18: KEY_ALT, 27: KEY_ESCAPE, 32: KEY_SPACE, 33: KEY_PAGEUP, 
	34: KEY_PAGEDOWN, 35: KEY_END, 36: KEY_HOME, 37: KEY_LEFT, 38: KEY_UP, 
	39: KEY_RIGHT, 40: KEY_DOWN, 46: KEY_DELETE}


func _vk_key(vk: int) -> Key:
	if VK_KEYS.has(vk): return VK_KEYS[vk]
	if vk >= 48 and vk <= 57: return (KEY_0 + vk - 48) as Key
	if vk >= 65 and vk <= 90: return (KEY_A + vk - 65) as Key
	if vk >= 112 and vk <= 123: return (KEY_F1 + vk - 112) as Key
	return KEY_NONE


func _load_replay(path: String, anchor_scene: int) -> void :
	var f: = FileAccess.open(path, FileAccess.READ)
	if f == null:
		printerr("ui-replay: no se puede abrir ", path)
		return


	var anchor: = -1
	var events: Array = []
	var legacy: = false
	while not f.eof_reached():
		var line: = f.get_line()
		if line.contains("\"ui_seed\""):
			var s: Dictionary = JSON.parse_string(line)


			if not _seed_from_trace:
				UiRandom.seed_shared(int(s["seed"]))
				_seed_from_trace = true
				print("ui-seed: %d (traza)" % UiRandom.shared_seed)
			continue
		if line.contains("\"duel_start\""):
			var d: Dictionary = JSON.parse_string(line)
			if d.get("ev") == "duel_start" and d.has("seed"):
				_duel_seeds.append(int(d["seed"]))
			continue
		if line.contains("\"ui_shot\"") and anchor >= 0:
			var s: Dictionary = JSON.parse_string(line)
			_shots.append([int(s.get("tick", s.get("frame", 0))) - anchor, _scene_ticks.size()])
			continue
		if line == "" or not (line.contains("ui_frame") or line.contains("ui_scene")):
			continue
		var e: Dictionary = JSON.parse_string(line)
		var clock: = int(e.get("tick", e.get("frame", 0)))
		if e["ev"] == "ui_scene" and anchor < 0 and int(e["id"]) == anchor_scene:
			anchor = clock
		elif e["ev"] == "ui_scene" and anchor >= 0:
			_scene_ticks.append(clock - anchor)
		elif e["ev"] == "ui_frame" and anchor >= 0:
			var down: Array = []
			for k in e["down"]: down.append(int(k))



			events.append([clock - anchor, int(e["x"]), int(e["y"]), down, _scene_ticks.size()])
			legacy = legacy or not e.has("src")



	if legacy:
		for scene_tick in _scene_ticks:
			for i in range(1, events.size()):
				var e: Array = events[i]
				if int(e[0]) < int(scene_tick) or int(e[0]) > int(scene_tick) + 2:
					continue
				var before: Array = events[i - 1]
				var was_down: bool = 1 in before[3] or 2 in before[3]
				var is_up: bool = not (1 in e[3] or 2 in e[3])
				if int(before[0]) < int(scene_tick) and int(before[0]) >= int(scene_tick) - 3\
				and was_down and is_up:
					e[0] = maxi(int(before[0]), int(scene_tick) - 1)
					e[4] = before[4]
				break
	_replay = events
	print("ui-replay: %d cambios de entrada desde la escena %d" % [events.size(), anchor_scene])


func _step_replay() -> void :
	if _replay_anchor < 0:
		var screen: Node = Game._screen
		if screen == null or not screen.get_script().resource_path.ends_with("title_screen.gd"):
			return
		_replay_anchor = _frame
		_last_screen = screen
		print("ui-anchor: ", _frame)
	if Game._screen != _last_screen and Game._screen != null:
		_last_screen = Game._screen
		_port_scene_frames.append(_frame)
		print("ui-port-scene: %d %d %s" % [_port_scene_frames.size(), _frame, 
			_last_screen.get_script().resource_path.get_file()])
		_value("scene", _last_screen.get_script().resource_path.get_file())
	_step_values()
	while _replay_at < _replay.size():
		var at: = _port_frame_for(int(_replay[_replay_at][0]), int(_replay[_replay_at][4]))
		if at < 0 or _frame < at:
			break
		_apply_input(_replay[_replay_at])
		_replay_at += 1


func _value(key: String, value: String) -> void :
	if _values != null:
		_values.store_line(JSON.stringify({"frame": _frame - _replay_anchor, "key": key, "value": value}))




func _step_values() -> void :
	if _values == null: return
	for sound: String in Audio.played_log: _value("sound", sound)
	Audio.played_log.clear()
	var script: String = _last_screen.get_script().resource_path.get_file() if is_instance_valid(_last_screen) else ""
	var in_duel: = script in ["normal_duel.gd", "joey_native_normal.gd"]
	if not in_duel and _frame - _replay_anchor < VALUES_LIMIT: return
	_value("end", "duel" if in_duel else "limit")
	_values.close()
	_values = null
	Audio.stop_all()
	get_tree().quit(0 if in_duel else 3)




func _port_frame_for(t: int, n: int) -> int:
	if n == 0:
		return _replay_anchor + t
	if n > _port_scene_frames.size():
		return -1
	return int(_port_scene_frames[n - 1]) + t - int(_scene_ticks[n - 1])


const REPLAY_DEVICE: = 31



func replay_pointer_position(fallback: Vector2) -> Vector2:
	if _replay_at <= 0 or _replay.is_empty(): return fallback
	var entry: Array = _replay[_replay_at - 1]
	return Vector2(entry[1], entry[2])

func _apply_input(e: Array) -> void :
	var pos: = Vector2(e[1], e[2])


	if is_instance_valid(Game._screen_host) and Game._screen_host.has_method("duel_transform"):
		var container: Transform2D = Game._screen_host.duel_transform()
		pos = container * pos
	pos = get_viewport().get_final_transform() * pos
	var motion: = InputEventMouseMotion.new()
	motion.device = REPLAY_DEVICE
	motion.position = pos
	motion.global_position = pos
	Input.parse_input_event(motion)
	var down: Array = e[3]
	for vk in [1, 2]:
		if (vk in down) != (vk in _replay_down):
			var ev: = InputEventMouseButton.new()
			ev.device = REPLAY_DEVICE
			ev.button_index = MOUSE_BUTTON_LEFT if vk == 1 else MOUSE_BUTTON_RIGHT
			ev.pressed = vk in down
			ev.position = pos
			ev.global_position = pos
			Input.parse_input_event(ev)
	for vk in down + _replay_down:
		if vk in [1, 2, 4]: continue
		var now: bool = vk in down
		if now == (vk in _replay_down): continue
		var key: = _vk_key(vk)
		if key == KEY_NONE: continue
		var kev: = InputEventKey.new()

		kev.set_meta("debug_replay", true)
		kev.keycode = key
		kev.physical_keycode = key
		kev.pressed = now
		Input.parse_input_event(kev)

	Input.flush_buffered_events()
	_replay_down = down
