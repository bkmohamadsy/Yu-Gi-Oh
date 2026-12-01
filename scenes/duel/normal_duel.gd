extends "res://scenes/duel/replay_viewer.gd"



var _source: = ""
var _event_pos: = 0

var _ui_reported: = false

var _press_bits: = 0

var _dialog_box: Node2D = null

var _list_window: Node2D = null



const PHASE_NAMES: = ["dr", "st", "m1", "ba", "m2", "en"]
const PHASE_ORIGIN: = Vector2(207, 49)
const PHASE_STEP: = 82
const PHASE_CELL: = Vector2(40, 90)



var _ph_p: = 0
var _ph_phase: = -1
var _ph_fade: = 256
var _ph_intro: = 512
var _ph_clock: = 0.0
var _ph_blend: = NativeBlend.new()

var _engine_clock: = 0.0


var _start_banner_ack: = false
var _ph_drawn: = []
var _phase_layer: = Node2D.new()
var _phase_mask: Image



var _ph_pos: Array[PackedInt32Array] = []



var _start_options: = -1
var _replay_decks: Array[Dictionary] = []
var _replay_options: = 0
var _replay_seed: = 0

var _lan: = false

var _wait_label: DuelWaitLabel = null


func _init(game_id: String, start_options: = -1) -> void :
	super (game_id, "demo")
	_start_options = start_options


func _create_duel() -> Duel:
	return Duel.create(Paths.data_dir, game)


func _prepare_duel_decks(decks: Array[Dictionary]) -> Array[Dictionary]:
	return decks

func _ready() -> void :
	var dialogs: Variant = Assets.dialog_texts()
	_dialogs = dialogs if dialogs is Array else []
	var bg: = ColorRect.new()
	bg.color = Color(0.06, 0.07, 0.1)
	bg.size = Vector2(800, 600)

	bg.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(bg)
	_setup_detail()
	_setup_field()


	add_child(_phase_layer)
	add_child(_board)
	_setup_cursor()
	_info = _label(Vector2(238, 66), Vector2(552, 22), 12)
	_log = _label(Vector2(240, 280), Vector2(300, 60), 12)
	_log.clip_text = true


	_info.visible = false
	_log.visible = false
	_duel = _create_duel()
	if _duel == null:
		_log.text = "Faltan los datos del motor de duelo."
		_log.visible = true
		return

	var decks: Array[Dictionary] = []
	for name in ["starter_deck", "rival_deck"]:
		var original: Variant = Assets.read_json("%s/file/%s.json" % [game, name])
		if not original is Dictionary:
			push_error("Mazo original no encontrado: %s/file/%s.json" % [game, name])
			_log.text = "Falta el mazo original de " + game + "."
			_log.visible = true
			return
		decks.append({"main": PackedInt32Array(original.get("main", [])), "side": PackedInt32Array(original.get("side", [])), "fusion": PackedInt32Array(original.get("fusion", []))})

	var rival: Variant = Assets.read_json(Game.rival_deck) if Game.rival_deck != "" and Paths.cmdline_value("scenario") == "" else null
	if rival is Dictionary:
		decks[1] = {"main": PackedInt32Array(rival.get("main", [])), "side": PackedInt32Array(rival.get("side", [])), 
			"fusion": PackedInt32Array(rival.get("fusion", []))}
	var active: Dictionary = SaveData.data.get("decks", {}).get(game, {})
	if active.get("main", []).size() >= 40 and active.get("main", []).size() <= 80:
		decks[0] = {"main": PackedInt32Array(active.get("main", [])), "side": PackedInt32Array(active.get("side", [])), "fusion": PackedInt32Array(active.get("fusion", []))}
		_source = "Tu mazo activo · rival: " + (Game.rival_deck.get_file() if rival is Dictionary else "mazo original")
	else:
		_source = "Mazos originales (sin mazo activo válido)"
	decks = _prepare_duel_decks(decks)
	if decks.size() != 2:
		_log.text = "No se pudieron preparar los dos mazos del duelo."
		_log.visible = true
		set_process(false)
		return

	var scenario: DuelScenario = null
	var scenario_name: = Paths.cmdline_value("scenario")
	if scenario_name != "":
		scenario = DuelScenario.load_named(scenario_name)
		if scenario == null:
			printerr("Escenario no encontrado: ", scenario_name, " (disponibles: ", ", ".join(DuelScenario.list()), ")")
	var first: = 1 if _start_options < 0 else _start_options

	var rand_seed: = Debug.next_duel_seed()
	if rand_seed < 0:
		rand_seed = int(Time.get_unix_time_from_system()) & 2147483647
	if scenario != null:
		decks = scenario.build_decks(decks)
		first = scenario.first
		if scenario.seed >= 0:
			rand_seed = scenario.seed
		_source = "Escenario: " + scenario_name


	_lan = Game.duel_mode == 3 and Lan.active()
	if _lan:
		var remote: Dictionary = Game.lan_rival_deck
		decks[1] = {"main": PackedInt32Array(remote.get("main", [])), "side": PackedInt32Array(remote.get("side", [])), 
			"fusion": PackedInt32Array(remote.get("fusion", []))}
		rand_seed = Game.lan_seed
		_source = "Duelo LAN contra " + Lan.remote_name
		if scenario != null:
			printerr("Escenario ignorado en el duelo LAN")
			scenario = null
		_duel.start_network(decks, first, rand_seed, Lan)
		_wait_label = DuelWaitLabel.new()
		_wait_label.setup(game)
		add_child(_wait_label)
	else:
		_duel.start_normal(decks, first, rand_seed)
	_replay_decks = decks
	_replay_options = first
	_replay_seed = rand_seed
	if scenario != null:
		for warning in scenario.apply(_duel):
			printerr("Escenario: ", warning)
	_ph_p = _duel.options & 1
	if game in ["kaiba", "joey"]:
		for item in Assets.layout("%s/duel/phase/phase.txt" % game).items:
			_ph_pos.append(Layout.groups(item["value"]))

	var mask_tex: = Assets.texture("kaiba/duel/phase/ph_b_dr.png" if game == "kaiba" else "%s/duel/phase/pha_s_dr.png" % game)
	_phase_mask = mask_tex.get_image() if mask_tex != null else null
	_duel.input_right_held_query = func() -> bool: return PlatformInput.mouse_pressed(MOUSE_BUTTON_RIGHT)
	_setup_presentation(true)
	_help = DuelHelp.new()
	_help.setup(game)
	add_child(_help)
	Audio.play_music(preload("res://scenes/duel/duel_music.gd").path(game, Game.duel_mode, _shown_lp()))
	_redraw()

func _process(_delta: float) -> void :
	if _duel == null:
		return



	var mask_one_active: bool = _visual == null or not _visual._start_banner_shade
	if mask_one_active:
		_tick_card_stats(_delta)
	if _visual != null:
		_visual.pointer = _pointer_pos

		_visual.at_rest = _waiting_for_player() and _duel.dialog_open.is_empty()
	if mask_one_active:
		_ph_clock += NativeClock.ticks(_delta)
		while _ph_clock >= 1.0:
			_ph_clock -= 1.0
			_ph_blend.tick()
			_phase_panel_tick()
			if _duel.dialog_open.is_empty() and _duel.list_open.is_empty():
				_step_pointer()
		_ph_blend.fraction = _ph_clock
		_draw_phase_panel()


	_engine_clock = minf(_engine_clock + NativeClock.ticks(_delta), 4.0)
	var steps: = int(_engine_clock)
	_engine_clock -= steps
	if _help != null: _help.show_between(_engine_clock)
	var start_shade: bool = _visual != null and _visual._start_banner_shade
	var presenting: = _advance_visual(_delta)
	if game in ["yugi", "kaiba"] and start_shade and not _visual._start_banner_shade:
		_start_banner_ack = true
	if _wait_label != null:

		_wait_label.waiting = not presenting and _duel.net_waiting()
	if presenting:

		if steps > 0: _press_bits = 0
		return
	if _start_banner_ack:
		if steps > 0:
			_start_banner_ack = false
			_press_bits = 0
		return
	if _finished:

		if _lan and (_duel.m.u8(10564594) & 16) != 0 and _duel.winner() == 0:
			set_process(false)
			Game.lan_lost(game)
			return
		_start_result()
		return
	if steps == 0:
		return
	var before: = _duel.executed
	if not _duel.dialog_open.is_empty():
		_duel.set_frame_input(_press_bits, 0, _hover_input(), -1)
		_press_bits = 0


		if int(_duel.dialog_open.get("type", 0)) in [8, 9]:
			for _i in range(steps):
				_duel.frame()
			_collect_visual_events()
			_redraw()
		_show_dialog()
		return
	if not _duel.list_open.is_empty():
		_show_list()
		return
	var hover: = _hover_input()
	var phase_hover: = _phase_hover()
	for _i in range(steps):
		if not _duel.ui_pending.is_empty():

			if not _ui_reported:
				printerr("Peticion de interfaz sin ventana del original: ", _duel.ui_pending)
				_ui_reported = true
			break

		_duel.set_frame_input(_press_bits, 0, hover, phase_hover)
		var clicked: = (_press_bits & 512) != 0
		_press_bits = 0
		if not _duel.frame():
			_finished = true

		if _help != null:
			var help_hover: = {}
			if not hover.is_empty():
				help_hover = hover.duplicate()
				help_hover["pos"] = _help_pos(hover)
			_help.step(_duel, help_hover, clicked)
		_duel.set_frame_input(0, 0, hover, phase_hover)
		if _collect_visual_events(): break
		if not _duel.unported_calls.is_empty():
			printerr("Rutinas pendientes: ", _duel.unported_calls.keys().map( func(a): return "0x%06x" % a))
			_text = "Esta acción todavía no está disponible en esta versión. Puedes volver al título con Esc."
			_finished = true
			break
		if not _duel.dialog_open.is_empty():
			_show_dialog()
			break
		if not _duel.list_open.is_empty():
			_show_list()
			break
		if _duel.executed != before or _finished or _waiting_for_player():
			break
	_refresh_cursor(true)
	_collect_events()
	if _finished:
		if _duel.unported_calls.is_empty():
			_text = "Fin del duelo: " + ("ganaste" if _duel.winner() == 1 else "ganó la CPU" if _duel.winner() == 2 else "empate")
		_redraw()
		return
	if before != _duel.executed:
		_redraw()



func _step_pointer() -> void :
	var at: = PointerGlide.step(self, _pointer_pos)
	if at != _pointer_pos:
		_pointer_pos = at
		_hover_card = _hit_card(PointerGlide.hover(at))
		_refresh_cursor(true)

var _help: DuelHelp
var _result: DuelResult


func flush_pending_save() -> void :
	if is_instance_valid(_result) and _result.has_method("flush_pending_save"):
		_result.flush_pending_save()




func make_replay() -> Ydr:
	var r: = Ydr.new()
	r.version = 1
	r.deck_mark = int(Time.get_unix_time_from_system()) & 4294967295
	r.duel_version = _duel.native_version if game == "joey" else {"yugi": 100, "kaiba": 200}.get(game, 100)
	r.options = _replay_options
	r.seed = _replay_seed
	r.decks = _replay_decks.duplicate(true)
	r.commands = _duel.recorded.duplicate()
	return r



func _start_result() -> void :
	if _result != null or not _duel.unported_calls.is_empty() or _duel.winner() == 0:
		return
	var winner: = _duel.winner()

	Game.record_duel_result(winner)


	if winner == 1 or Game.duel_mode == 1:
		_visual.end_banner = ""
		_visual._render()
	_result = DuelResult.new()
	var surrendered: bool = _duel is JoeyPresentationAdapter and (_duel.engine.m.u16(JoeyMem.MODE) & 64) != 0
	_result.setup(game, winner, _duel.m.u32(10556596), surrendered)


	_result.finished.connect( func() -> void :
		if Game.duel_mode == 1 and Game.match_outcome == 0:
			Game.continue_match(game)
		else:
			Game.finish_normal_duel(game, Game.match_outcome if Game.duel_mode in [0, 1, 3] else winner))
	add_child(_result)



func _help_pos(h: Dictionary) -> Vector2:
	var p: int = h["p"]
	var loc: int = h["loc"]
	var i: int = h["i"]
	if loc == 11:
		var n: = _duel.m.u8(DuelMem.pl(p) + 2)
		return _hand_positions.get(p * 256 + i, DuelGeometry.hand(p, i, n))
	return DuelGeometry.location(p, loc, i)



func _waiting_for_player() -> bool:
	return (_duel.m.u16(10564594) & 1) == 0 and not _duel.is_running() and _duel.m.u16(DuelMem.QUEUE_COUNT) == 0 and _duel.m.u8(10576256) >= 2 and _duel.m.u8(10576256) < 8




func _hover_input() -> Dictionary:
	if _hover_card.is_empty():
		return {}
	var p: int = _hover_card["p"]
	var loc: int = _hover_card["loc"]
	var i: int = _hover_card["i"]
	var card: = 0
	if loc != 13:
		card = _duel.m.u16(_duel.f5419b0(p, loc, i)) & 4095
	return {"p": p, "loc": loc, "i": i, "card": card}







func _is_hand_scrub_locked() -> bool:
	if _hand_scrub_active:
		return true
	var game_node: = get_node_or_null("/root/Game")
	if game_node != null and is_instance_valid(game_node.get("_mobile_pointer")):
		if bool(game_node._mobile_pointer.get("_hand_scrub_active")):
			return true
	return false


func phase_button_at(point: Vector2) -> int:
	return _phase_hover_at(Vector2i(point.floor()), true)


func _phase_hover() -> int:
	if _is_hand_scrub_locked():
		return -1
	return _phase_hover_at(Vector2i(_pointer_pos.floor()), false)


func _phase_hover_at(pos: Vector2i, include_touch_padding: bool) -> int:
	if _phase_busy() or _phase_mask == null:
		return -1
	if game == "kaiba":
		var kh: = _phase_hover_kaiba(pos)
		if kh >= 0:
			return kh
		return _phase_touch_hitbox(pos) if (include_touch_padding or PlatformInput.mouse_pressed(MOUSE_BUTTON_LEFT) or (_press_bits & 512) != 0) else -1
	if game == "joey":
		if _ph_pos.size() < 6:
			return -1

		var x: = pos.x - _ph_pos[0][0]
		if x >= 0 and x < 29:
			for k in 6:
				var y: = pos.y - _ph_pos[k][1]
				if y >= 3 and y < 57: return k
		return _phase_touch_hitbox(pos) if (include_touch_padding or PlatformInput.mouse_pressed(MOUSE_BUTTON_LEFT) or (_press_bits & 512) != 0) else -1
	var x: = pos.x - int(PHASE_ORIGIN.x)
	if x >= 0 and x < int(PHASE_CELL.x):
		for k in 6:
			var y: = pos.y - int(PHASE_ORIGIN.y) - PHASE_STEP * k
			if y < int(PHASE_CELL.y) and y >= 0 and _phase_mask.get_pixel(x, y).a > 0.5:
				return k
	if include_touch_padding or PlatformInput.mouse_pressed(MOUSE_BUTTON_LEFT) or (_press_bits & 512) != 0:
		return _phase_touch_hitbox(pos)
	return -1




func _phase_touch_hitbox(pos: Vector2i) -> int:
	var p: = Vector2(pos)
	if p.x >= 262.0:
		return -1
	if game == "kaiba":
		if _ph_pos.size() < 6:
			return -1
		var cell_w: = _phase_mask.get_width() / 8.0
		var cell_h: = float(_phase_mask.get_height())
		var left: = float(_ph_pos[0][0]) - 16.0
		var right: = minf(float(_ph_pos[0][0]) + cell_w + 16.0, 261.0)
		if p.x < left or p.x > right:
			return -1
		for k: int in [3, 4, 5]:
			var top: = float(_ph_pos[k][1]) - 6.0
			var bot: = float(_ph_pos[k][1]) + cell_h + 6.0
			if k > 0:
				top = maxf(top, (float(_ph_pos[k - 1][1]) + cell_h + float(_ph_pos[k][1])) * 0.5)
			if k < 5:
				bot = minf(bot, (float(_ph_pos[k][1]) + cell_h + float(_ph_pos[k + 1][1])) * 0.5)
			if p.y >= top and p.y <= bot:
				return k
		return -1
	if game == "joey":
		if _ph_pos.size() < 6:
			return -1
		var left: = float(_ph_pos[0][0]) - 16.0
		var right: = minf(float(_ph_pos[0][0]) + 29.0 + 16.0, 261.0)
		if p.x < left or p.x > right:
			return -1
		for k: int in [3, 4, 5]:
			var top: = float(_ph_pos[k][1]) - 4.0
			var bot: = float(_ph_pos[k][1]) + 62.0
			if k > 0:
				top = maxf(top, (float(_ph_pos[k - 1][1]) + 57.0 + float(_ph_pos[k][1]) + 3.0) * 0.5)
			if k < 5:
				bot = minf(bot, (float(_ph_pos[k][1]) + 57.0 + float(_ph_pos[k + 1][1]) + 3.0) * 0.5)
			if p.y >= top and p.y <= bot:
				return k
		return -1

	var left: = PHASE_ORIGIN.x - 17.0
	var right: = minf(PHASE_ORIGIN.x + PHASE_CELL.x + 14.0, 261.0)
	if p.x < left or p.x > right:
		return -1
	for k: int in [3, 4, 5]:
		var center_y: float = PHASE_ORIGIN.y + PHASE_STEP * k + PHASE_CELL.y * 0.5
		var half_h: = PHASE_STEP * 0.5 - 1.0
		if p.y >= center_y - half_h and p.y <= center_y + half_h:
			return k
	return -1




func _phase_hover_kaiba(pos: Vector2i) -> int:
	if _ph_pos.size() < 6:
		return -1
	var cell_w: = _phase_mask.get_width() / 8
	var x: = pos.x - _ph_pos[0][0]
	if x < 0 or x >= cell_w:
		return -1
	for k in 6:
		var y: = pos.y - _ph_pos[k][1]
		if y >= 0 and y < _phase_mask.get_height() and _phase_mask.get_pixel(x, y).a > 0.5:
			return k
	return -1



func _phase_busy() -> bool:
	return _ph_intro < 512 or _ph_fade < 128




func _phase_panel_set(p: int, phase: int) -> void :
	if phase == -1:
		_ph_phase = -1
		_ph_p = p
		return
	if _ph_p != p:
		_ph_intro = 0
	_ph_p = p
	_ph_phase = phase
	_ph_fade = 0



func _phase_panel_tick() -> void :
	if _ph_intro < 512:
		_ph_intro += 8
	elif _ph_fade < 256:
		_ph_fade += 4 if _ph_phase == 3 and _ph_fade >= 64 and _ph_fade < 128 else 8
	elif game == "joey":
		_ph_fade += 8
		if _ph_fade > 1023: _ph_fade = 256


func _collect_visual_events() -> bool:
	for n in range(_visual_event_pos, _duel.events.size()):
		var e: Dictionary = _duel.events[n]
		if e.get("kind", "") == "phase":
			_phase_panel_set(int(e.get("p", 0)) & 1, int(e.get("phase", 0)))
	return super._collect_visual_events()




func _show_list() -> void :
	if _list_window != null and is_instance_valid(_list_window):
		return
	_list_window = preload("res://scenes/duel/duel_list_window.gd").new()
	_list_window.setup(self, _duel, game)
	add_child(_list_window)


func _cursor_action() -> int:
	if _duel == null or not _duel.dialog_open.is_empty() or not _duel.list_open.is_empty():
		return -1
	return _duel.cursor_action if _duel.cursor_action > 0 else -1


func _input(event: InputEvent) -> void :
	super._input(event)
	if event is InputEventMouseButton and event.pressed and _duel != null:
		if not _duel.dialog_open.is_empty() and int(_duel.dialog_open.get("type", 0)) not in [8, 9]:
			return
		if _is_hand_scrub_locked():
			return
		if event.button_index == MOUSE_BUTTON_LEFT:
			if phase_button_at(event.position) >= 0 and _hit_card(event.position).is_empty() and not _hover_card.is_empty():
				_hover_card.clear()
				_redraw()
			_press_bits |= 512
		elif event.button_index == MOUSE_BUTTON_RIGHT:
			_press_bits |= 256




func _show_dialog() -> void :
	if _dialog_box != null:
		return
	var window: Node2D = preload("res://scenes/duel/duel_dialog_window.gd").new()
	window.setup(self, _duel, game, _dialog_text(_duel.dialog_open))
	add_child(window)
	_dialog_box = window





func _dialog_text(d: Dictionary) -> String:
	return preload("res://scenes/duel/duel_dialog_text.gd").format(_dialogs, d, true)


func _answer_dialog(value: int) -> void :
	if _dialog_box != null:
		_dialog_box.begin_close()
		_duel.dialog_close(value)
	else:
		_duel.answer_dialog(value)
	_refresh_cursor(true)


func _dialog_gone(window: Node2D) -> void :
	if _dialog_box != window:
		return
	_dialog_box = null
	_duel.dialog_gone()
	_refresh_cursor(true)


func _collect_events() -> void :
	while _event_pos < _duel.events.size():
		var e: Dictionary = _duel.events[_event_pos]
		_event_pos += 1
		var data: Dictionary = e
		_detail_event(data)
		if data.get("kind", "") == "cursor" and _duel.ui_key_cursor:

			var at: = DuelGeometry.location(int(data["p"]) & 1, int(data["loc"]), int(data["i"]), _duel.m.u8(DuelMem.pl(int(data["p"]) & 1) + 2))
			if int(data["loc"]) == 11: at += DuelGeometry.hand_cursor_offset(int(data["p"]) & 1)
			PointerGlide.request(_pointer_pos, at, game)
			_hover_card = _hit_card(PointerGlide.hover(_pointer_pos))
			if not _hover_card.is_empty():
				_set_preview(_hover_card["id"] if _hover_card["known"] else -1)
		var message: int = int(data.get("message", data.get("msg", -1)))
		if message >= 0:
			var pages: = _dialog(message)
			if not pages.is_empty():
				_text = "\n".join(pages)

func _redraw() -> void :
	if _duel == null:
		return
	super._redraw()
	for p in 2:
		if _duel.m.u8(10557767 + p * DuelMem.PLAYER_SIZE) > 0:
			_register_card(DuelGeometry.DECK[p], CARD_SIZE, p, 13, 0, 0, false)
	_draw_phase_panel()
	var turn: = _duel.m.u16(10564594)
	var phase: = (turn >> 1) & 7
	_info.text = "Turno: %s · %s" % ["CPU" if turn & 1 else "tuyo", PHASES[phase] if phase < 6 else "-"]
	_refresh_cursor()





func _phase_glow() -> int:
	if _is_hand_scrub_locked():
		return -1
	if _duel == null or _finished or not _duel.dialog_open.is_empty() or not _hover_card.is_empty():
		return -1
	if (_duel.m.u16(10564594) & 1) != 0 or not _waiting_for_player() or (_visual != null and _visual.busy()):
		return -1
	if (_duel.m.u8(10564616) & 2) != 0:
		return -1
	var hover: = _phase_hover()
	if _ph_phase == 2 and hover == 3 and _duel.f571d30(0) != 0:
		return 3
	if _ph_phase == 3 and hover == 4:
		return 4
	if hover == 5:
		return 5
	return -1









func _draw_phase_panel() -> void :
	if game == "kaiba":
		_draw_phase_panel_kaiba()
		return
	var glow: = _phase_glow()
	var fade_alpha: float = _ph_blend.at(["fade", _ph_p, _ph_phase], (_ph_fade << 1) & 255) if _ph_fade < 128 else 0.0

	var pulse_alpha: float = 255.0
	if game == "joey" and _ph_fade >= 256 and _ph_fade < 768:
		pulse_alpha = _ph_blend.at(["pulse", _ph_p, _ph_phase], 127 + absi(DuelVisualMath.cos_fx((_ph_fade - 256) / 2) >> 9))
	var state: = [_ph_p, _ph_phase, _ph_fade if game == "joey" or _ph_fade < 128 else 128, _ph_intro, glow, fade_alpha, pulse_alpha]
	if state == _ph_drawn:
		return
	_ph_drawn = state
	for c in _phase_layer.get_children():
		c.free()
	var row: = 1 if _ph_p != 0 else 0
	for k in 6:
		var at: = Vector2(_ph_pos[k][0], _ph_pos[k][1]) if game == "joey" else PHASE_ORIGIN + Vector2(0, PHASE_STEP * k)
		var sheet: = "%s/duel/phase/pha_s_%s.png" % [game, PHASE_NAMES[k]]
		if _ph_intro < 512:
			var t: = _ph_intro - k * 24 - 64
			if t < 0:
				_phase_cell(sheet, at, Vector2(0, 1 - row), 1.0)
			else:
				var strip: = "%s/duel/phase/pha_%s_%s.png" % [game, "b" if _ph_p == 0 else "r", PHASE_NAMES[k]]
				_phase_cell(strip, at + Vector2(0, 3), Vector2(8 - (mini(t, 64) >> 3), 0), 1.0)
			continue
		if k == _ph_phase:
			if _ph_fade < 128:
				_phase_cell(sheet, at, Vector2(0, row), 1.0)
				_phase_cell(sheet, at, Vector2(1, row), fade_alpha / 255.0)
			elif game == "joey" and _ph_fade >= 256:
				_phase_cell(sheet, at, Vector2(0, row), 1.0)
				_phase_cell(sheet, at, Vector2(1, row), pulse_alpha / 255.0)
			else:
				_phase_cell(sheet, at, Vector2(1, row), 1.0)
			continue
		_phase_cell(sheet, at, Vector2(0, row), 1.0)
		if k == glow:
			_phase_cell(sheet, at, Vector2(0, row), 64.0 / 255.0, true)










func _draw_phase_panel_kaiba() -> void :
	if _ph_pos.size() < 12:
		return
	var tick: int = _visual.visual_tick if _visual != null else 0
	var glow: = _phase_glow()
	var state: = [_ph_p, _ph_phase, _ph_intro, glow, (tick >> 2) & 15 if _ph_intro >= 512 else 0]
	if state == _ph_drawn:
		return
	_ph_drawn = state
	for c in _phase_layer.get_children():
		c.free()
	for k in 6:
		if _ph_intro < 512:
			var t: = _ph_intro - k * 24 - 64
			var index: = k + 6 * (int(t < 128) ^ _ph_p)
			var at: = Vector2(_ph_pos[index][0], _ph_pos[index][1])
			if t > 0 and t < 256:
				var left: = ((128 - maxi(absi(t - 128), 64)) * 17) / 64
				_phase_strip(index, at, 0, left)
				var mask: = Assets.texture("kaiba/duel/phase/ph_mask.png")
				if mask != null:
					var s: = Sprite2D.new()
					s.texture = mask
					s.centered = false
					s.position = at - Vector2(0, 1)
					_phase_layer.add_child(s)
			else:
				_phase_strip(index, at, 0)
			continue
		var index: = k + 6 * _ph_p
		var cell: = 0
		if k == _ph_phase:
			var c: = (tick >> 2) & 15
			cell = c + 1 if c < 7 else 1
		elif k == glow:
			cell = 1
		_phase_strip(index, Vector2(_ph_pos[index][0], _ph_pos[index][1]), cell)



func _phase_strip(index: int, at: Vector2, cell: int, left: = 0) -> void :
	var tex: = Assets.texture("kaiba/duel/phase/ph_%s_%s.png" % ["b" if index < 6 else "r", PHASE_NAMES[index % 6]])
	if tex == null:
		return
	var w: = tex.get_width() / 8
	var s: = Sprite2D.new()
	s.texture = tex
	s.centered = false
	s.region_enabled = true
	s.region_rect = Rect2(cell * w + left, 0, w - left, tex.get_height())
	s.position = at
	_phase_layer.add_child(s)


func _phase_cell(path: String, at: Vector2, cell: Vector2, alpha: float, add: = false) -> void :
	var tex: = Assets.texture(path)
	if tex == null:
		return
	var s: = Sprite2D.new()
	s.texture = tex
	s.centered = false
	s.region_enabled = true
	var cell_size: = Vector2(40, 75) if game == "joey" else PHASE_CELL
	s.region_rect = Rect2(cell * cell_size, cell_size)
	s.position = at
	s.modulate.a = alpha
	if add:
		var mat: = CanvasItemMaterial.new()
		mat.blend_mode = CanvasItemMaterial.BLEND_MODE_ADD
		s.material = mat
	_phase_layer.add_child(s)


func _hides_rival_hand() -> bool:
	return true

func _unhandled_input(event: InputEvent) -> void :
	if event.is_action_pressed("ui_cancel") and _duel == null:
		Audio.stop_music()
		Game.open_title(game, "duel")
	elif event is InputEventKey and event.pressed and not event.echo and _duel != null:
		var bit: int = preload("res://core/duel_input.gd").bits(event, game)
		if bit != 0:
			_press_bits |= bit
			if bit & 268370160:
				_duel.ui_key_cursor = true
	elif event is InputEventMouseMotion and _duel != null:
		if not PointerGlide.drove(event.position):
			PointerGlide.cancel()
			_duel.ui_key_cursor = false
