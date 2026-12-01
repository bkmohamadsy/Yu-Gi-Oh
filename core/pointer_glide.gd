class_name PointerGlide















static var active: = false
static var _from: = Vector2.ZERO
static var _delta: = Vector2.ZERO
static var _k: = 0
static var _at: = Vector2.ZERO
static var _noted: = Vector2.INF
static var _game_id: = ""



static func request(from: Vector2, target: Vector2, game_id: = "") -> void :
	var game: = (Engine.get_main_loop() as SceneTree).root.get_node("Game")
	if game.keyboard_drives_pointer():
		start(from, target, game_id)



static func start(from: Vector2, target: Vector2, game_id: = "") -> void :
	if not preload("res://core/duel_input.gd").pointer_motion(game_id):
		cancel()
		return
	active = true
	_game_id = game_id

	_from = from.round()
	_delta = target.round() - _from
	_k = 0
	_at = from


static func cancel() -> void :
	active = false




static func drove(pos: Vector2) -> bool:
	return (_k > 0 and pos.distance_to(_at) <= 1.0) or pos.distance_to(_noted) <= 1.0




static func note(at: Vector2) -> void :
	_noted = at




static func step(node: CanvasItem, mouse: Vector2) -> Vector2:
	if active and not preload("res://core/duel_input.gd").pointer_motion(_game_id): cancel()
	if not active:
		return mouse
	if mouse.distance_to(_at) > 1.0:
		active = false
		return mouse
	_k += 1
	var f: = DuelVisualMath.cos_fx(128 * _k / 6 - 128)
	_at = _from + Vector2((int(_delta.x) * f) >> 16, (int(_delta.y) * f) >> 16)
	if node.is_inside_tree() and may_warp():
		node.get_viewport().warp_mouse(node.get_global_transform_with_canvas() * _at)
	if _k >= 6:
		active = false
	return _at



static func hover(mouse: Vector2) -> Vector2:
	if active and mouse.distance_to(_at) <= 1.0:
		return _from + _delta
	return mouse




static func may_warp() -> bool:
	if DisplayServer.get_name() == "headless": return false
	for arg in OS.get_cmdline_user_args():
		if arg.begins_with("--ui-replay=") or arg.begins_with("--capture-dir="): return false
	return true
