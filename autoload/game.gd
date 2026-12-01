extends Node


const GAMES: = ["yugi", "kaiba", "joey"]

const TITLES: = {"yugi": "Yugi the Destiny", "kaiba": "Kaiba the Revenge", "joey": "Joey the Passion"}


class WindowShortcuts:
	extends Node
	var _windowed_mode: = Window.MODE_WINDOWED
	func _input(event: InputEvent) -> void :
		if not event is InputEventKey: return
		var key: int = event.keycode if event.keycode != 0 else event.physical_keycode
		if key != KEY_F11 and not (event.alt_pressed and key in [KEY_ENTER, KEY_KP_ENTER]): return

		get_tree().root.set_input_as_handled()
		if event.pressed and not event.echo:
			var window: = get_tree().root
			if window.mode in [Window.MODE_FULLSCREEN, Window.MODE_EXCLUSIVE_FULLSCREEN]:
				window.mode = _windowed_mode
			else:
				_windowed_mode = window.mode
				window.mode = Window.MODE_FULLSCREEN

var _window_shortcuts: = WindowShortcuts.new()
var _mobile_pointer: CanvasLayer

const DUEL_VIEWER_PATH: = "res://scenes/duel/replay_viewer.gd"

var current_game: = ""

var rival_deck: = ""

var duel_mode: = 0


var match_duel: = 1
var match_results: = [0, 0, 0]
var match_outcome: = 0
var _screen: Node
var _screen_host: Node
var _scene_wipe: Node
const SCENE_WIPE: = preload("res://core/scene_wipe.gd")


var native_tick: = 0
var _native_clock: = 0.0

var native_blend: = NativeBlend.new()



var _ticks: = 0
var _mouse_active_at: = 0
var _key_active_at: = 0



func _process(delta: float) -> void :
	_native_clock += NativeClock.ticks(delta)
	var steps: = int(_native_clock)
	_native_clock -= steps
	native_tick = (native_tick + steps) & 4294967295
	_ticks += steps
	for _i in steps: native_blend.tick()
	native_blend.fraction = _native_clock


func _input(event: InputEvent) -> void :
	if event is InputEventMouseMotion or event is InputEventMouseButton:
		_mouse_active_at = _ticks
	elif (event is InputEventKey or event is InputEventAction or event is InputEventJoypadButton)\
	and event.pressed:

		_key_active_at = _ticks




func keyboard_drives_pointer() -> bool:
	return _key_active_at >= _mouse_active_at


func reset_native_tick() -> void :
	native_tick = 0


func _ready() -> void :
	preload("res://modules/standalone/LocaleGuard.gd").apply_startup_locale(get_tree())
	if OS.has_feature("mobile") or Paths.cmdline_value("mobile-controls") == "true":
		_mobile_pointer = preload("res://core/mobile_pointer.gd").new()
		get_tree().root.add_child.call_deferred(_mobile_pointer)
	get_tree().root.add_child.call_deferred(_window_shortcuts)


	UiRandom.seed_shared(UiRandom.clock_seed())

	_add_key_action("pc_switch", KEY_TAB)
	_add_key_action("pc_side", KEY_S)
	_add_key_action("pc_filter", KEY_F)
	_add_key_action("pc_sort", KEY_O)
	_add_key_action("pc_window", KEY_W)


func _add_key_action(action: String, key: Key) -> void :
	if InputMap.has_action(action):
		return
	InputMap.add_action(action)
	var ev: = InputEventKey.new()
	ev.physical_keycode = key
	InputMap.action_add_event(action, ev)


func goto(screen: Node) -> void :
	SaveData.ensure_game(current_game)
	if is_instance_valid(_scene_wipe):
		_scene_wipe.finish()
		_scene_wipe = null
	var effect: = _scene_wipe_mode(_screen, screen)
	var old_frame: Texture2D

	var headless: = DisplayServer.get_name() == "headless"
	if not LauncherSettings.fast_play and current_game != "" and ( not headless or Debug.headless_wipe)\
	and is_instance_valid(_screen) and _screen.is_inside_tree()\
	and _screen.get_script().resource_path.get_file() not in ["launcher.gd", "launcher_android.gd", "content_setup.gd", "AutoPckBootstrapper.gd"]:


		var old_image: = Image.create(1, 1, false, Image.FORMAT_RGBA8) if headless\
		else _screen.get_viewport().get_texture().get_image()
		if old_image != null and not old_image.is_empty():
			old_frame = ImageTexture.create_from_image(old_image)
	if is_instance_valid(_screen_host):
		_screen_host.queue_free()
		_screen_host = null
	elif is_instance_valid(_screen):
		_screen.queue_free()
	_screen = screen
	get_tree().root.content_scale_aspect = LauncherSettings.gameplay_aspect()
	Engine.time_scale = LauncherSettings.simulation_speed if current_game != "" else 1.0
	if LauncherSettings.aspect == "overlay" and _is_duel_viewer(screen) and screen.game in ["yugi", "kaiba", "joey"]:
		_screen_host = load("res://scenes/duel/duel_margins.gd").new(screen)
		get_tree().root.add_child.call_deferred(_screen_host)
	else:
		get_tree().root.add_child.call_deferred(screen)
	if is_instance_valid(_mobile_pointer):
		_mobile_pointer.cancel()
		get_tree().root.move_child.call_deferred(_mobile_pointer, -1)
	get_tree().root.move_child.call_deferred(_window_shortcuts, -1)
	if old_frame != null:
		_start_scene_wipe.call_deferred(old_frame, screen, effect)



func _scene_wipe_mode(previous: Node, following: Node) -> int:
	if not is_instance_valid(previous): return 19
	var script: Script = previous.get_script()
	if script == null: return 19
	var source: = script.resource_path.get_file()
	var target: Script = following.get_script()
	var target_name: = target.resource_path.get_file() if target != null else ""
	if source in ["bust_up_scene.gd", "bust_up_rival.gd", "launcher.gd", "launcher_android.gd", "content_setup.gd"]:
		return 75
	if source in ["tutorial_menu.gd", "tutorial_menu_kaiba.gd"] and target_name == "title_screen.gd":
		return 75
	if source in ["normal_duel.gd", "joey_native_normal.gd", "replay_viewer.gd", "janken_scene.gd", "janken_kaiba.gd", "janken_joey.gd"]:
		return 42
	return 19



func _start_scene_wipe(old_frame: Texture2D, screen: Node, effect: = 19) -> void :
	if not is_instance_valid(screen) or screen != _screen or not screen.is_inside_tree():
		return
	var previous_mode: = screen.process_mode
	screen.process_mode = Node.PROCESS_MODE_DISABLED
	if screen.has_method("_process"):
		screen.call("_process", 1.0 / NativeClock.HZ)


	var wipe: = SCENE_WIPE.new(old_frame, old_frame, screen, previous_mode, effect)
	_scene_wipe = wipe
	screen.get_viewport().add_child(wipe)
	wipe.set_process(false)
	if DisplayServer.get_name() == "headless":


		wipe.set_process(true)
		return
	await RenderingServer.frame_post_draw
	if not is_instance_valid(wipe) or not is_instance_valid(screen) or screen != _screen:
		return
	wipe.hide()
	RenderingServer.force_draw(false)
	var image: = screen.get_viewport().get_texture().get_image()
	if image == null or image.is_empty():
		wipe.finish()
		return
	wipe.set_destination(ImageTexture.create_from_image(image))
	wipe.show()
	RenderingServer.force_draw(false)
	wipe.set_process(true)



func open_launcher() -> void :
	current_game = ""


	if Paths.android_platform():
		goto(load("res://scenes/launcher/launcher_android.gd").new() if Paths.has_data() else load("res://scenes/launcher/android_content_setup.gd").new())
	elif Paths.has_game("yugi") and Paths.has_game("kaiba") and Paths.has_game("joey"):
		goto(load("res://scenes/launcher/launcher.gd").new())
	else:
		goto(load("res://scenes/launcher/content_setup.gd").new())




func open_title(game: String, focus: = "", launcher_cover: CanvasLayer = null) -> void :
	if not Paths.has_game(game):
		open_launcher()
		return
	current_game = game
	goto(load("res://scenes/title/title_screen.gd").new(game, focus))
	if launcher_cover != null:

		await get_tree().process_frame
		if DisplayServer.get_name() != "headless": await RenderingServer.frame_post_draw
		launcher_cover.queue_free()




func open_ending(game: String, mode: = "credits") -> void :
	current_game = game
	var scene: Node2D = load("res://scenes/ending/ending_scene.gd").new(game, mode)
	scene.finished.connect(open_title.bind(game), CONNECT_ONE_SHOT)
	goto(scene)


func open_deck_editor(game: String) -> void :
	current_game = game
	goto(load("res://scenes/deck_editor/deck_editor.gd").new(game))



func open_duel_replay(game: String, what: String) -> void :
	current_game = game
	if game in ["yugi", "kaiba"] and what.begins_with("lesson:"):
		goto(load("res://scenes/duel/tutorial_lesson.gd").new(game, what))
	else:
		goto(load("res://scenes/duel/replay_viewer.gd").new(game, what))


func open_tutorial(game: String) -> void :
	current_game = game

	reset_native_tick()
	if game == "yugi":
		goto(load("res://scenes/duel/tutorial_menu.gd").new())
	elif game == "kaiba":
		goto(load("res://scenes/duel/tutorial_menu_kaiba.gd").new())
	else:
		open_duel_replay(game, "tutorial")





var joey_demo: = false
var joey_demo_deck: = ""


func open_joey_demo() -> void :
	duel_mode = 0
	joey_demo = true
	joey_demo_deck = choose_rival_deck("joey")
	rival_deck = choose_rival_deck("joey")

	open_normal_duel("joey", 1)


func open_normal_duel(game: String, start_options: = -1) -> void :
	current_game = game
	if game == "joey":
		goto(load("res://scenes/duel/joey_native_normal.gd").new(start_options))
	else:
		goto(load("res://scenes/duel/normal_duel.gd").new(game, start_options))







func start_normal_duel(game: String, mode: = 0) -> void :

	duel_mode = mode
	match_duel = 1
	match_results = [0, 0, 0]
	match_outcome = 0
	rival_deck = choose_rival_deck(game)
	current_game = game
	if LauncherSettings.fast_play:
		open_janken(game)
		return
	var script: GDScript = load("res://scenes/duel/bust_up_scene.gd") if game == "yugi" else load("res://scenes/duel/bust_up_rival.gd")
	var scene: Node2D = script.new(game)
	scene.finished.connect(open_janken.bind(game), CONNECT_ONE_SHOT)
	goto(scene)


func open_janken(game: String) -> void :
	current_game = game
	var script: GDScript = load({"yugi": "res://scenes/duel/janken_scene.gd", "kaiba": "res://scenes/duel/janken_kaiba.gd", "joey": "res://scenes/duel/janken_joey.gd"}[game])
	var scene: Node2D = script.new()

	scene.lan = duel_mode == 3 and Lan.active()
	scene.lost.connect( func() -> void : lan_lost(game), CONNECT_ONE_SHOT)
	scene.finished.connect( func(options: int) -> void : open_normal_duel(game, options), CONNECT_ONE_SHOT)
	goto(scene)



var lan_rival_deck: = {}
var lan_seed: = -1




func open_lan(game: String) -> void :
	current_game = game
	var scene: Node2D = load("res://scenes/lan/lan_connect.gd").new(game)
	scene.finished.connect( func(next: String) -> void :
		if next == "janken":
			match_duel = 1
			match_results = [0, 0, 0]
			match_outcome = 0
			open_janken(game)
		else:
			Lan.close()
			duel_mode = 0
			open_title(game, "lan"), CONNECT_ONE_SHOT)
	goto(scene)



func lan_lost(game: String) -> void :
	Lan.close()
	duel_mode = 0
	Audio.stop_music()
	open_title(game)




func record_duel_result(result: int) -> void :
	if duel_mode not in [0, 1, 3]:
		return
	match_results[match_duel - 1] = result
	if duel_mode != 1:
		match_outcome = result
		return
	var count: = [0, 0, 0, 0]
	for i in match_duel:
		count[match_results[i] & 3] += 1
	match count[1] - count[2]:
		0:
			if match_duel == 3: match_outcome = 3
		1:
			if match_duel == 3: match_outcome = 1
		2:
			match_outcome = 1
		-2:
			match_outcome = 2
		-1:
			if match_duel == 3: match_outcome = 2




func continue_match(game: String) -> void :
	current_game = game
	goto(load("res://scenes/deck_editor/deck_editor.gd").new(game, "swap"))




func after_swap(game: String) -> void :
	match_duel += 1
	open_janken(game)






func choose_rival_deck(game: String) -> String:
	var pool: = CardDB.obtainable_in(game)
	var owned: = 0
	for card in pool:
		owned += int(SaveData.card_count(int(card["internal_id"])) > 0)
	var pct: = owned * 100 / maxi(1, pool.size())
	var stats: Dictionary = SaveData.data.get("stats", {}).get(game, {})
	var last: = int(stats.get("streak_last", 0))
	var run: = int(stats.get("streak", 0))
	if game == "kaiba":
		return RivalDeckChoice.kaiba(pct, last, run, has_previous_cards(game), func(): return UiRandom.draw())
	if game == "joey":
		return RivalDeckChoice.joey(int(stats.get("level", 1)) & 255, joey_full_cards(), func(): return UiRandom.draw())
	var suffix: = ""
	var strong: = func() -> String: return "kk" if (UiRandom.draw() & 1) != 0 else "k"
	if pct < 45:
		if last == 2 and run >= 2 and (UiRandom.draw() & 1) == 0:
			suffix = "jj"
		if last == 1 and run > 2:
			var n: = 4 - int(run > 4)
			if UiRandom.draw_mod(n) == 0:
				suffix = "k"
	elif pct < 60:
		if last == 2 and run >= 2 and UiRandom.draw() % 3 == 0:
			suffix = "jj" if (UiRandom.draw() & 1) != 0 else "j"
		if last == 1 and run > 2:
			var n: = 3 - int(run > 4)
			if UiRandom.draw_mod(n) == 0:
				suffix = strong.call()
	elif pct < 90:
		if last == 2 and run >= 3 and UiRandom.draw() % 3 == 0:
			suffix = "j"
		if last == 1 and run > 1:
			var n: = 3 - int(run > 3)
			if UiRandom.draw_mod(n) == 0:
				suffix = strong.call()
	elif UiRandom.draw() % 3 == 0:
		suffix = strong.call()
	if suffix == "":
		suffix = ["01", "02", "03", "04"][UiRandom.draw() & 3]
	return "%s/file/cpu%s.json" % [game, suffix]




func has_previous_cards(game: String) -> bool:
	var pack: int = CardDB.PACK_BITS[game]
	var usable: int = 3 if game == "kaiba" else 7
	for card in CardDB.cards:
		if (int(card["pack"]) & usable) != 0 and (int(card["pack"]) & pack) == 0\
		and SaveData.card_count(int(card["internal_id"])) > 0:
			return true
	return false



func joey_full_cards() -> bool:
	return bool(SaveData.data.get("options", {}).get("joey", {}).get(
		"card_set_full", has_previous_cards("joey")))




func finish_normal_duel(game: String, winner: int) -> void :
	if duel_mode == 3:

		Lan.close()
	if winner == 0:
		Audio.stop_music()
		open_title(game, "duel")
		return
	if LauncherSettings.fast_play:
		open_title(game, "duel")
		return
	var script: GDScript = load("res://scenes/duel/bust_up_scene.gd") if game == "yugi" else load("res://scenes/duel/bust_up_rival.gd")
	var scene: Node2D = script.new(game, winner)
	scene.finished.connect(open_title.bind(game, "duel"), CONNECT_ONE_SHOT)
	goto(scene)


func open_card_list(game: String) -> void :
	current_game = game
	goto(load("res://scenes/card_list/card_list.gd").new(game))



func _is_duel_viewer(screen: Node) -> bool:
	var script: Script = screen.get_script()
	while script != null:
		if script.resource_path == DUEL_VIEWER_PATH:
			return true
		script = script.get_base_script()
	return false
