extends Node2D


















const GLOW_FPS: = 15.0
const SPLASH_SECONDS: = 1.5
const SPLASH_FADE: = 0.5
const EFFECT_FPS: = 10.0

const VARIANT_GLOW: = {
	"kaiba": [5, 5, 5, 5, 5, 4, 3, 2, 1, 0, 1, 2, 3, 4], 
	"joey": [3, 3, 3, 3, 3, 2, 1, 0, 1, 2], 
}
const GLOW_TABLE: = [0, 0, 0, 0, 0, 1, 2, 3, 4, 5, 4, 3, 2, 1]


const MAIN_ITEMS: = ["duel", "deck", "list", "options", "exit"]
const DUEL_ITEMS: = {
	"yugi": ["single", "tournament", "replay", "tutorial"], 
	"kaiba": ["single", "tournament", "replay", "tutorial"], 
	"joey": ["single", "tournament", "level", "replay", "lan"], 
}
const MUSIC: = {
	"yugi": "yugi/voice/stream/menu.wav", 
	"kaiba": "kaiba/voice/stream/m_title.wav", 
	"joey": "joey/voice/stream/m_menu.wav", 
}





const IDLE_FRAMES: = 451
const MENU_DEMO_FRAMES: = 1800 / 4

var game: String
var _layout: Layout
var _splash: Sprite2D
var _menu_root: = Node2D.new()
var _panel: = Sprite2D.new()
var _panel_other: = Sprite2D.new()
var _glow: = Sprite2D.new()
var _menus: = {}
var _menu: = ""
var _selected: = 0
var _glow_time: = 0.0
var _kaiba_background: Node2D
var _joey_background: Node2D
var _effects: Array[Dictionary] = []
var _effect_time: = 0.0
var _idle: = 0
var _state_frames: = 0
var _tick_clock: = 0.0
var _blend: = NativeBlend.new()
var _modal: Node = null
var _focus: = ""

var _retail: = false
var _phase: = ""
var _c: = 0
var _glow_counter: = 0
var _puzzle_counter: = 0
var _switch_to: = ""
var _intro_node: Node2D
var _half_alpha: = [0, 0]
var _intro_from: Texture2D
var _intro_to: Texture2D
var _puzzle: Sprite2D
var _mouse: = Vector2(-1, -1)



var _cursor = preload("res://scenes/duel/duel_cursor_visual.gd").new()
var _options: Node2D = null
var _options_to: = ""
var _pending_action: = ""


func _init(game_id: String, focus: = "") -> void :
	game = game_id
	_focus = focus
	_retail = game_id == "yugi"


func _ready() -> void :
	_layout = Assets.layout(TitleArt.SCRIPT % game)
	add_child(_cursor)
	_mouse = get_local_mouse_position()
	_cursor.update(_mouse, false)
	if game == "kaiba":
		_kaiba_background = preload("res://scenes/title/kaiba_title_background.gd").new()
		_kaiba_background.setup(_layout)
		add_child(_kaiba_background)
	elif game == "joey":
		_joey_background = preload("res://scenes/title/joey_title_background.gd").new()
		_joey_background.setup(_layout)
		add_child(_joey_background)
	else:
		add_child(TitleArt.build_background(game))
		_build_effects()
	add_child(_menu_root)
	for s in [_panel_other, _panel, _glow]:
		s.centered = false
	_glow.region_enabled = true
	_menu_root.add_child(_panel_other)
	_menu_root.add_child(_panel)
	_menu_root.add_child(_glow)
	_panel_other.visible = false
	_menus["main"] = _read_menu("menu_?_ani0.bmp", "menu_?_ani%d.bmp", MAIN_ITEMS)
	var duel_base: = "menu_?_d_ani0.bmp" if game == "joey" else "menu_?_duel.bmp"
	_menus["duel"] = _read_menu(duel_base, "menu_?_d_ani%d.bmp", DUEL_ITEMS[game])
	if game == "joey":
		var level_display: = preload("res://scenes/title/joey_level_display.gd").new()
		level_display.setup(self, _layout)
		_menu_root.add_child(level_display)
	if _retail:
		var puz: = _layout.index_of("title_puz_?.bmp")
		_puzzle = Sprite2D.new()
		_intro_node = Node2D.new()
		_puzzle.centered = false
		_puzzle.texture = Assets.texture("yugi/title/" + _layout.resource(puz))
		_puzzle.position = Vector2(_layout.position(puz))
		var puzzle_material: = ShaderMaterial.new()
		puzzle_material.shader = preload("res://scenes/title/yugi_title_puzzle.gdshader")
		puzzle_material.set_shader_parameter("background_image", Assets.texture("yugi/title/title2g.bmp"))
		puzzle_material.set_shader_parameter("origin", Vector2i(_puzzle.position))
		_puzzle.material = puzzle_material
		_puzzle.visible = false
		add_child(_puzzle)


		move_child(_puzzle, _menu_root.get_index())
		_intro_node.draw.connect(_draw_intro)
		add_child(_intro_node)
		_build_options()
		_phase = "intro"
		_c = -4
		_menu_root.visible = false
		return
	_build_options()
	Game.reset_native_tick()
	if game in ["kaiba", "joey"] and _focus == "":
		_phase = game + "_intro"
		_c = -4
		_menu_root.visible = false
		return
	Audio.play_music(MUSIC[game])
	if _kaiba_background != null: _kaiba_background.advance(320, Game.native_tick)
	if _joey_background != null: _joey_background.advance(320, Game.native_tick)
	var splash_tex: Texture2D = null if _focus != "" else TitleArt.splash_texture(game)
	if splash_tex != null:
		_splash = Sprite2D.new()
		_splash.texture = splash_tex
		_splash.centered = false
		add_child(_splash)
		_menu_root.visible = false
		get_tree().create_timer(SPLASH_SECONDS).timeout.connect(_dismiss_splash)
	else:
		_phase = "menu"
		_open_menu("main")
		_selected = maxi(0, MAIN_ITEMS.find(_focus))


func _build_options() -> void :
	_options = preload("res://scenes/title/title_options.gd").new(game)
	_options.visible = false
	_options.exit_requested.connect( func() -> void :
		_options.save()
		_phase = "options_fade"
		_options_to = "main"
		_c = 0)
	add_child(_options)
	Audio.set_option_volume(_options.volume)


func _dismiss_splash() -> void :
	if _splash == null:
		return
	var splash: = _splash
	_splash = null
	Game.reset_native_tick()
	_open_menu("main")
	var tween: = create_tween()
	tween.tween_property(splash, "modulate:a", 0.0, SPLASH_FADE)
	tween.tween_callback(splash.queue_free)


func _read_menu(base_name: String, glow_pattern: String, items: Array) -> Dictionary:
	var base_index: = _layout.index_of(base_name)
	var frames: Array[Texture2D] = []
	var glow_pos: = Vector2.ZERO
	for n in range(1, 7):
		var i: = _layout.index_of(glow_pattern % n)
		if i == -1:
			continue
		if frames.is_empty():
			glow_pos = Vector2(_layout.position(i))
		frames.append(Assets.texture("%s/title/%s" % [game, _layout.resource(i)]))
	return {
		"base": Assets.texture("%s/title/%s" % [game, _layout.resource(base_index)]), 
		"base_pos": Vector2(_layout.position(base_index)), 
		"frames": frames, 
		"glow_pos": glow_pos, 
		"items": items, 
	}


func _open_menu(menu: String) -> void :
	_menu = menu
	_state_frames = 0
	_selected = _hit(PointerGlide.hover(_mouse))
	_glow_counter = 0
	var m: Dictionary = _menus[menu]
	_panel.texture = m["base"]
	_panel.position = m["base_pos"]
	_panel.modulate.a = 1.0
	_menu_root.visible = true
	_update_glow()


func _row_height(m: Dictionary) -> float:
	return m["frames"][0].get_height() / float(m["items"].size())


func _row_rect(index: int) -> Rect2:
	var m: Dictionary = _menus[_menu]
	var w: float = m["frames"][0].get_width()
	var h: = _row_height(m)
	return Rect2(m["glow_pos"] + Vector2(0, h * index), Vector2(w, h))


func _update_glow() -> void :
	var m: Dictionary = _menus[_menu]
	var frames: Array = m["frames"]
	if frames.is_empty() or _selected < 0:
		_glow.visible = false
		return
	var frame: = 0
	if _retail:

		frame = 0 if _phase == "choose" else GLOW_TABLE[(_glow_counter / 3) % 14]
	else:
		var table: Array = VARIANT_GLOW[game]
		frame = table[0] if _phase == "choose" else table[(_glow_counter / 3) % table.size()]
		if game == "joey" and _phase == "choose": frame = (( ~ _c >> 4) & 1) + 4

	var rows: int = m["items"].size()
	var top: int = frames[frame].get_height() * _selected / rows
	var height: int = frames[frame].get_height() / rows
	var row: = Rect2(m["glow_pos"] + Vector2(0, top), Vector2(frames[frame].get_width(), height))
	_glow.visible = true
	_glow.texture = frames[frame]
	_glow.position = row.position
	_glow.region_rect = Rect2(Vector2(0, row.position.y - m["glow_pos"].y), row.size)


func _process(delta: float) -> void :
	_blend.restore()
	_tick_clock = minf(_tick_clock + NativeClock.ticks(delta), 4.0)
	while _tick_clock >= 1.0:
		_tick_clock -= 1.0
		_idle += 1
		_state_frames += 1
		_blend.tick()
		var background_tick: = maxi(0, Game.native_tick - int(_tick_clock))
		var kaiba_entering: = _phase in ["kaiba_intro", "joey_intro"]
		if kaiba_entering:
			_c += 4
			if _c == 8: Audio.play_music(MUSIC[game])
			var render_counter: = _c
			var background: Node2D = _kaiba_background if game == "kaiba" else _joey_background





			background.advance(_c, maxi(0, background_tick - 1) if game == "kaiba" else background_tick)
			if _c == 192: _c = 252 if game == "kaiba" else 256
			if render_counter >= 256:
				_open_menu("main")
				_panel.modulate.a = minf(1.0, (_c - 256) * 4 / 256.0)
				_glow.visible = false
			if _c == 316:
				_phase = "menu"
				_c = 0
				Game.reset_native_tick()
				_warp_to(0)
		elif _retail:
			_retail_tick()
		elif _options != null and _phase in ["menu", "switch", "choose", "options_fade", "options"]:
			_retail_tick()
		if _kaiba_background != null and not kaiba_entering:
			_kaiba_background.advance(320, background_tick)
			if _phase == "menu": _panel.modulate.a = 1.0
		if _joey_background != null and not kaiba_entering:
			_joey_background.advance(320, background_tick)
			if _phase == "menu": _panel.modulate.a = 1.0
		if _pending_action != "":
			var action: = _pending_action
			_pending_action = ""
			if action == "choose": _retail_choose()
			elif action == "main":
				Audio.play_sfx("%s/voice/internal/return.wav" % game)
				_retail_switch("main")
			elif action == "back": _back()
	_blend.fraction = _tick_clock

	for background: Node2D in [_kaiba_background, _joey_background]:
		if background != null:
			background.blend.fraction = _tick_clock
			background.queue_redraw()
	if _phase in ["kaiba_intro", "joey_intro"]:
		_blend.nodes([_panel])
	if _retail:

		_blend.nodes([_panel, _panel_other])
		_options.draw_alpha = _blend.at("options", _options.alpha)
		if _options.visible: _options.queue_redraw()
		if _intro_node.visible: _intro_node.queue_redraw()
	if not _retail and _options != null and _phase in ["options_fade", "options"]:
		_blend.nodes([_panel])
		_options.draw_alpha = _blend.at("options", _options.alpha)
		_options.queue_redraw()

	if (_retail or game == "kaiba") and _phase == "menu" and _menu == "main" and _modal == null\
	and _idle >= IDLE_FRAMES and _state_frames >= MENU_DEMO_FRAMES:
		_idle = 0
		Audio.stop_music()
		Game.open_duel_replay(game, "demo")
		return

	if game == "joey" and _phase == "menu" and _menu == "main" and _modal == null and _idle >= IDLE_FRAMES and _state_frames >= MENU_DEMO_FRAMES:
		_idle = 0
		Audio.stop_music()
		Game.open_joey_demo()
		return
	_cursor.advance(delta)
	_glow_time += delta
	_effect_time += delta
	for fx in _effects:
		var frames: Array = fx["frames"]
		fx["sprite"].texture = frames[int(_effect_time * EFFECT_FPS) % frames.size()]




func _retail_tick() -> void :
	var puzzle_phase: = _phase
	var glided: = PointerGlide.step(self, _mouse)
	if glided != _mouse:
		_mouse = glided
		_cursor.update(_mouse, false, -1, PlatformInput.mouse_pressed(MOUSE_BUTTON_LEFT))
	_c += 4
	_puzzle_counter += 1
	match _phase:
		"intro":
			if _c == 8:
				Audio.play_music(MUSIC[game])

			var t: = _c if _c < 128 else _c - 128
			var alpha: = ((t / 4) >> 1) << 4
			var bottom: = ((t / 4) & 1) != 0
			_half_alpha[1 if bottom else 0] = alpha
			if _c == 128:
				_half_alpha = [0, 0]
			if _c < 128:


				_intro_from = null
				_intro_to = Assets.texture("yugi/title/title1.bmp")
			else:
				_intro_from = Assets.texture("yugi/title/title1.bmp")
				_intro_to = Assets.texture("yugi/title/title2g.bmp")
			if _c >= 256:
				_intro_node.visible = false
				var m: Dictionary = _menus["main"]
				_panel.texture = m["base"]
				_panel.position = m["base_pos"]
				_panel.modulate.a = clampi(_c * 4 - 1024, 0, 256) / 256.0
				_menu_root.visible = true
				_glow.visible = false
			if _c == 316:
				_phase = "menu"
				Game.reset_native_tick()
				_puzzle_counter = 0
				_c = 0
				_open_menu("main")
				_panel.modulate.a = 240.0 / 256.0
				_glow.visible = false
				_warp_to(0)
			_intro_node.queue_redraw()
		"menu":

			if _modal == null:
				_set_selected(_hit(PointerGlide.hover(_mouse)))
			_update_glow()
			_glow_counter += 1
		"switch":

			var t: = (_c if _switch_to == "duel" else 32 - _c) * 8
			_panel_other.visible = true
			_panel_other.texture = _menus["main"]["base"]
			_panel_other.position = _menus["main"]["base_pos"]
			_panel_other.modulate.a = (256 - t) / 256.0
			_panel.texture = _menus["duel"]["base"]
			_panel.position = _menus["duel"]["base_pos"]
			_panel.modulate.a = t / 256.0
			_glow.visible = false
			if _c == 32:
				_panel_other.visible = false
				_phase = "menu"
				_c = 0
				_open_menu(_switch_to)
				_glow.visible = false
				_warp_to(0)
		"options_fade":



			var t: = (_c if _options_to == "options" else 32 - _c) * 8
			_menu_root.visible = true
			_panel.texture = _menus["main"]["base"]
			_panel.position = _menus["main"]["base_pos"]
			_panel.modulate.a = (256 - t) / 256.0
			_glow.visible = false
			_options.visible = true
			_options.alpha = t / 256.0
			_options.queue_redraw()
			if _c == 32:
				_c = 0
				if _options_to == "options":
					_phase = "options"
					_menu_root.visible = false
					_options.alpha = 1.0
					_options._mouse = _mouse
					_options._warp(_options.last_index())
				else:
					_phase = "menu"
					_options.visible = false
					_open_menu("main")
					_warp_to(3)
		"options":
			_options._mouse = _mouse
			_options.tick()
		"choose":

			_menu_root.visible = true
			_panel.modulate.a = (256.0 if (_c & 8) == 0 else 255.0) / 256.0
			_update_glow()
			if (_c & 8) != 0 and game != "joey": _glow.visible = false
			if _c >= 64:
				_menu_root.visible = true
				_panel.modulate.a = 1.0
				_phase = "menu"
				_c = 0
				_run_selected()
	if _retail:

		var a: int = preload("res://scenes/title/yugi_title_puzzle.gd").alpha(_puzzle_counter)
		_puzzle.visible = puzzle_phase in ["menu", "switch", "choose"] and a > 0
		_puzzle.material.set_shader_parameter("alpha8", a)


func _draw_intro() -> void :
	if _phase != "intro" or _c >= 256:
		return
	for half in 2:
		var rect: = Rect2(0, 300 * half, 800, 300)
		if _intro_from != null:
			_intro_node.draw_texture_rect_region(_intro_from, rect, rect)
		else:
			_intro_node.draw_rect(rect, Color.BLACK)
		var alpha: float = _blend.at([half, _intro_to], _half_alpha[half]) if _intro_to != null else 0.0
		if alpha > 0:
			_intro_node.draw_texture_rect_region(_intro_to, rect, rect, Color(1, 1, 1, alpha / 256.0))


func _retail_switch(menu: String) -> void :
	_phase = "switch"
	_switch_to = menu
	_c = 0


func _retail_choose() -> void :
	Audio.play_sfx("%s/voice/internal/decide.wav" % game)
	_phase = "choose"
	_c = 0




func _warp_to(index: int) -> void :
	var m: Dictionary = _menus[_menu]
	var height: int = m["frames"][0].get_height() / m["items"].size()
	PointerGlide.request(_mouse, Vector2(400, m["glow_pos"].y + (index + 1) * height - 1))


func _set_selected(index: int) -> void :
	if index != _selected:
		_selected = index
		_glow_counter = 0
	_update_glow()




func _input(event: InputEvent) -> void :
	if event is InputEventKey or event is InputEventMouseButton or event is InputEventMouseMotion:
		_idle = 0
	if event is InputEventMouse:
		_mouse = get_global_transform_with_canvas().affine_inverse() * event.position
		var left: = PlatformInput.mouse_pressed(MOUSE_BUTTON_LEFT)
		if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
			left = event.pressed
			if event.pressed: _cursor.click(_mouse, true)
		_cursor.update(_mouse, false, -1, left)


func _unhandled_input(event: InputEvent) -> void :
	if _phase in ["kaiba_intro", "joey_intro"]: return
	if _retail or (_options != null and _phase in ["menu", "switch", "choose", "options_fade", "options"]):
		_retail_input(event)
		return
	if _splash != null:
		if event.is_action_pressed("ui_accept") or event.is_action_pressed("ui_cancel")\
		or (event is InputEventMouseButton and event.pressed):
			_dismiss_splash()
		return
	if _menu == "" or _modal != null:
		return
	if event is InputEventMouseButton:
		var over_panel: = Rect2(_panel.position, _panel.texture.get_size()).has_point(event.position)
		if preload("res://core/touch_input.gd").outside(event, over_panel):
			_back()
			return
	if event.is_action_pressed("ui_up"):
		_move(-1)
	elif event.is_action_pressed("ui_down"):
		_move(1)
	elif event.is_action_pressed("ui_accept"):
		_activate()
	elif event.is_action_pressed("ui_cancel"):
		_back()
	elif event is InputEventMouseMotion:
		var hit: = _hit(event.position)
		if hit != -1 and hit != _selected:
			_set_selected(hit)
			Audio.play_sfx("%s/voice/internal/cursor.wav" % game)
	elif event is InputEventMouseButton and event.pressed:
		if event.button_index == MOUSE_BUTTON_LEFT and _hit(event.position) != -1:
			_set_selected(_hit(event.position))
			_activate()
		elif event.button_index == MOUSE_BUTTON_RIGHT:
			_back()



func _retail_input(event: InputEvent) -> void :
	if _phase == "options":
		_options.handle_input(event)
		return
	if _phase != "menu" or _modal != null:
		return
	if preload("res://core/touch_input.gd").outside(event, Rect2(_panel.position, _panel.texture.get_size()).has_point(_mouse)):
		_pending_action = "main" if _menu == "duel" else "back"
		return
	var rows: int = _menus[_menu]["items"].size()
	if event is InputEventMouseMotion:
		_set_selected(_hit(PointerGlide.hover(_mouse)))
	elif event.is_action_pressed("ui_up"):
		_warp_to(maxi(0, _selected - 1))
	elif event.is_action_pressed("ui_down"):
		_warp_to(mini(rows - 1, _selected + 1) if _selected >= 0 else 0)
	elif event.is_action_pressed("ui_accept"):
		if _selected < 0:
			_warp_to(0)
		else:
			_pending_action = "choose"
	elif event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		_set_selected(_hit(_mouse))
		if _selected >= 0:
			_pending_action = "choose"
	elif event.is_action_pressed("ui_cancel") or (event is InputEventMouseButton and event.pressed
			and event.button_index == MOUSE_BUTTON_RIGHT):
		if _menu == "duel":
			_pending_action = "main"
		else:
			_pending_action = "back"


func _hit(pos: Vector2) -> int:
	if _menu == "":
		return -1
	var items: Array = _menus[_menu]["items"]
	for i in items.size():
		if _row_rect(i).has_point(pos):
			return i
	return -1


func _move(step: int) -> void :
	_set_selected(clampi(_selected + step, 0, _menus[_menu]["items"].size() - 1))
	Audio.play_sfx("%s/voice/internal/cursor.wav" % game)


func _activate() -> void :
	match _menus[_menu]["items"][_selected]:
		"duel", "list", "deck", "replay", "tutorial", "single", "exit", "options":
			Audio.play_sfx("%s/voice/internal/%s.wav" % [game, "return" if _menus[_menu]["items"][_selected] == "exit" else "decide"])
	_run_selected()



func _run_selected() -> void :
	var item: String = _menus[_menu]["items"][_selected]
	match item:
		"duel":
			_retail_switch("duel")
		"list":
			Game.open_card_list(game)
		"deck":
			Game.open_deck_editor(game)
		"replay":
			_open_replay_list()
		"tutorial":
			Audio.stop_music()
			Game.open_tutorial(game)
		"single":
			if not _duel_deck_ready(): return
			_acknowledge_joey_level()

			Game.start_normal_duel(game)
		"tournament":
			if not _duel_deck_ready(): return
			_acknowledge_joey_level()

			Game.start_normal_duel(game, 1)
		"level" when game == "joey":
			pass
		"lan" when game == "joey":

			Audio.play_sfx("%s/voice/internal/decide.wav" % game)
			Game.open_lan(game)
		"exit":
			Audio.stop_music()
			Game.open_launcher()
		"options" when _options != null:
			_phase = "options_fade"
			_options_to = "options"
			_c = 0
		_:

			Audio.play_sfx("%s/voice/internal/unable.wav" % game)



func _duel_deck_ready() -> bool:
	if game != "joey":
		return true


	var deck: Dictionary = SaveData.deck(game)
	var resolved: = preload("res://core/native_deck_startup.gd").resolve_joey(
		deck, SaveData.data.get("collection", {}), SaveData.data.get("native_system", {}))
	if resolved.removed.is_empty() and deck.main.size() >= 40 and deck.main.size() <= 80\
	and deck.side.size() <= 15 and deck.fusion.size() <= 15:
		return true
	if not resolved.removed.is_empty():

		SaveData.apply_deck_prune(game, resolved.deck)
	if _modal != null:
		return false
	_phase = "menu"
	_c = 0
	_pending_action = ""
	Audio.play_sfx("joey/voice/internal/unable.wav")
	var dir: = "joey/deck_c/"
	var background: = Assets.layout(dir + "deckerror.txt")
	var ok: = Assets.layout(dir + "dlg_ok_ok_derr.txt")
	var dialog: = PocDialog.new(Assets.texture(dir + background.resource(0)))
	dialog.add_button("ok", Vector2(ok.position(0)), Assets.texture(dir + ok.resource(0)), Assets.texture(dir + ok.resource(1)))
	_modal = dialog
	dialog.closed.connect( func(_answer: String) -> void : _modal = null)
	add_child(dialog)
	return false



func _acknowledge_joey_level() -> void :
	if game != "joey": return
	var stats: Dictionary = SaveData.data.get("stats", {}).get("joey", {})
	if int(stats.get("shown_level", stats.get("level", 1))) != int(stats.get("level", 1)):
		stats["shown_level"] = int(stats.get("level", 1)) & 255
		SaveData.save()



func _open_replay_list() -> void :
	var d: PocDialog = load("res://scenes/deck_editor/deck_file_dialog.gd").for_replay(
		game, 3, DuelResult.replay_files(game))
	_modal = d
	d.closed.connect( func(id: String) -> void :
		_modal = null
		if id == "ok":
			Audio.play_sfx("%s/voice/internal/decide.wav" % game)
			Audio.stop_music()
			Game.open_duel_replay(game, "file:" + DuelResult.replays_dir(game).path_join(d.chosen_name + ".ydr"))
		else:
			Audio.play_sfx("%s/voice/internal/return.wav" % game))
	add_child(d)


func flush_pending_save() -> void :
	if _options != null and _phase in ["options", "options_fade"]:
		_options.save()


func _back() -> void :
	if _phase == "options" and _options != null:
		Audio.play_sfx("%s/voice/internal/return.wav" % game)
		_options.exit_requested.emit()
		return
	if _phase == "options_fade":
		return
	Audio.play_sfx("%s/voice/internal/return.wav" % game)
	if _menu == "duel":
		_open_menu("main")
	else:
		Audio.stop_music()
		Game.open_launcher()



func _build_effects() -> void :
	var groups: = {}
	for i in _layout.items.size():
		var res: = _layout.resource(i).to_lower()
		if not res.begins_with("ti_ef_"):
			continue
		var key: = res.get_slice("_", 2).get_basename()
		if not groups.has(key):
			groups[key] = {"pos": Vector2(_layout.position(i)), "frames": []}
		groups[key]["frames"].append(Assets.texture("%s/title/%s" % [game, _layout.resource(i)]))
	for key in groups:
		var s: = Sprite2D.new()
		s.centered = false
		s.position = groups[key]["pos"]
		s.texture = groups[key]["frames"][0]
		add_child(s)
		_effects.append({"sprite": s, "frames": groups[key]["frames"]})
