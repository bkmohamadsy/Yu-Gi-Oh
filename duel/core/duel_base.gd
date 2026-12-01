class_name DuelBase
extends RefCounted






const GAME_NORMAL: = 0

const GAME_NETWORK: = 3
const GAME_REPLAY: = 4

const MODE_REPLAY: = 1
const MODE_NETWORK: = 3

var m: = DuelMem.new()
var rng: = MsvcRand.new()
var cards: CardTables

var game_mode: = GAME_NORMAL

var rules_game: = "yugi"

var native_version: = 100

var events: Array[Dictionary] = []

var recorded: Array[PackedInt32Array] = []

var _incoming: Array[PackedInt32Array] = []
var _incoming_pos: = 0

var mismatches: PackedStringArray = []

var executed: = 0

signal command_popping



var frame_stage: = 0





const AUTO_SCRIPT: = -2


var input_right_held_query: Callable

func input_right_held() -> bool:
	return bool(input_right_held_query.call()) if input_right_held_query.is_valid() else false


var auto_answer: = -1

var tutorial_interactive: = false
var tutorial_pick_mask: = 0
var _answer_visits: = {}



func scripted_answer() -> int:
	if auto_answer != AUTO_SCRIPT:
		return auto_answer
	var forward: Array[int] = []
	var backward: Array[int] = []
	var i: = _incoming_pos
	while i < _incoming.size() and (_incoming[i][0] & 4095) != 248:
		if (_incoming[i][0] & 4095) in [245, 251, 250, 249]:
			break
		i += 1
	while i < _incoming.size() and (_incoming[i][0] & 4095) == 248:
		var label: = _incoming[i][1]
		var label_at: = -1
		for j in _incoming.size():
			if _incoming[j][0] == 250 and _incoming[j][1] == label:
				label_at = j
				break
		(forward if label_at > i else backward).append(_incoming[i][2])
		i += 1
	var through: = 0
	while through in forward or through in backward:
		through += 1
	var options: Array[int] = []
	options.append_array(forward)
	options.append(through)
	options.append_array(backward)
	var visits: int = _answer_visits.get(_incoming_pos, 0)
	_answer_visits[_incoming_pos] = visits + 1
	return options[visits % options.size()]






var net: Object = null


var ui_pending: = {}
var _ui_answer: = -1




var ui_hover_card: = 0

var ui_hover_object: = false

var ui_phase_hover: = -1

var ui_mouse_click: = false

var ui_mouse_right: = false

var cursor_action: = 0


var dialog_open: = {}

var help_index: = -1
var _dialog_msg: = 0






var list_open: = {}


var ui_key_cursor: = false





var _dialog_subs: Array = []





func dialog_format(msg: int, subs: Array) -> void :
	call("f5417e0", msg)
	_dialog_subs = subs.duplicate(true)



func dialog_subs_for_scene() -> Array:
	var out: Array = []
	for s: Dictionary in _dialog_subs:
		if s.has("card"):
			out.append({"card": cards.id_of(int(s["card"]))})
		else:
			out.append(s.duplicate())
	return out





func set_frame_input(pressed: int, held: int, hover: Dictionary, phase_hover: int) -> void :
	m.set_u32(10556584, pressed)
	m.set_u16(10556580, held)
	ui_hover_object = not hover.is_empty()
	ui_hover_card = int(hover.get("card", 0))
	if ui_hover_object:
		m.set_u32(10576292, int(hover["p"]) & 1)
		m.set_u32(10576296, int(hover["loc"]) & 15)
		m.set_u32(10576300, int(hover["i"]) & 511)
	ui_phase_hover = phase_hover
	ui_mouse_click = (pressed & 512) != 0
	ui_mouse_right = (pressed & 256) != 0





func list_close(value: int) -> void :
	if list_open.is_empty() or list_open.get("closing", false):
		return
	list_open["closing"] = true
	call("f540d80", value)
	call("f540d80", 0)




func list_gone() -> void :
	list_open = {}



func answer_dialog(value: int) -> void :
	if dialog_open.is_empty():
		return
	dialog_open = {}
	call("f540d80", value)


func dialog_close(value: int) -> void :
	if dialog_open.is_empty() or dialog_open.get("closing", false):
		return
	dialog_open["closing"] = true
	call("f540d80", value)


func dialog_gone() -> void :
	dialog_open = {}



var unported_calls: = {}
var _original_arities: = {}


func _init(tables: CardTables) -> void :
	cards = tables




func cmd_op() -> int:
	return m.u16(DuelMem.CMD)


func cmd_player() -> int:
	return m.u16(DuelMem.CMD) >> 15


func cmd_a() -> int:
	return m.u16(DuelMem.CMD + 2)


func cmd_b() -> int:
	return m.u16(DuelMem.CMD + 4)


func cmd_c() -> int:
	return m.u16(DuelMem.CMD + 6)



func step() -> int:
	return m.u32(DuelMem.CMD_STATE) & 127



func next_step() -> void :
	var s: = m.u32(DuelMem.CMD_STATE)
	m.set_u32(DuelMem.CMD_STATE, s ^ (((s + 1) ^ s) & 127))


func set_step(value: int) -> void :
	var s: = m.u32(DuelMem.CMD_STATE)
	m.set_u32(DuelMem.CMD_STATE, (s & ~ 127) | (value & 127))



func finish() -> void :
	m.set_u32(DuelMem.CMD_STATE, m.u32(DuelMem.CMD_STATE) & 4026531839)


func is_running() -> bool:
	return (m.u32(DuelMem.CMD_STATE) & DuelMem.CMD_RUNNING) != 0



func duel_mode() -> int:
	return (m.u32(10556596) >> 12) & 3


func commands_from_outside() -> bool:
	var mode: = duel_mode()
	return mode == MODE_REPLAY or mode == MODE_NETWORK





func issue(op: int, a: int, b: int, c: int) -> void :
	if commands_from_outside():
		return
	match op & 4095:
		96:
			a = rng.rand()
			b = a >> 16
		100, 101, 102, 103, 104, 106, 107, 125, 126, 194, 203, 210, 211, 212, \
		215, 219, 220, 221, 222:
			a = (a & ~ 4095) | (cards.id_of(a & 4095) & 4095)
		113, 119, 166, 170:
			b = (b & ~ 4095) | (cards.id_of(b & 4095) & 4095)
	enqueue(op, a, b, c)
	recorded.append(PackedInt32Array([op & 65535, a & 65535, b & 65535, c & 65535]))



func enqueue(op: int, a: int, b: int, c: int) -> void :
	var n: = m.u16(DuelMem.QUEUE_COUNT)
	if n >= DuelMem.QUEUE_MAX:
		return
	var at: = DuelMem.QUEUE + n * 8
	m.set_u16(at, op)
	m.set_u16(at + 2, a)
	m.set_u16(at + 4, b)
	m.set_u16(at + 6, c)
	m.set_u16(DuelMem.QUEUE_COUNT, n + 1)




func fetch_incoming() -> void :
	if _incoming_pos >= _incoming.size():
		m.set_u8(10556597, m.u8(10556597) | 64)
		return
	var c: = _incoming[_incoming_pos]
	_incoming_pos += 1
	enqueue(c[0], c[1], c[2], c[3])


func incoming_left() -> int:
	return _incoming.size() - _incoming_pos




func exec_commands() -> bool:
	var phase: = m.u8(10564626)
	if phase == 0:
		var n: = m.u16(DuelMem.QUEUE_COUNT)
		if n == 0:
			return false
		command_popping.emit()
		m.copy(DuelMem.CMD, DuelMem.QUEUE, 8)
		n -= 1
		m.set_u16(DuelMem.QUEUE_COUNT, n)
		if n > 0:
			m.copy(DuelMem.QUEUE, DuelMem.QUEUE + 8, n * 8)
		m.set_u32(10574404, m.u32(10574404) | 16384)
		m.set_u32(DuelMem.CMD_STATE, m.u32(DuelMem.CMD_STATE) | DuelMem.CMD_RUNNING)

		m.set_u32(DuelMem.CMD_STATE, m.u32(DuelMem.CMD_STATE) & 4028612608)
		executed += 1
		phase = 1
		m.set_u8(10564626, phase)
	if phase == 1:
		dispatch()
		if is_running():
			return true
		phase = 2
		m.set_u8(10564626, phase)
	if phase != 2:
		return false
	if (m.u32(10574404) & 16384) != 0:
		m.set_u16(10574146, 0)
		m.set_u8(10564626, 0)
		if commands_from_outside() and not is_running():
			if m.u16(DuelMem.QUEUE_COUNT) != 0:
				return true
			fetch_incoming()
		if m.u16(DuelMem.QUEUE_COUNT) == 0:
			return false
	return true



func dispatch() -> void :
	finish()








func ui_request(kind: String, data: = {}) -> int:
	if _ui_answer != -1 and ui_pending.get("kind", "") == kind:
		var v: = _ui_answer
		_ui_answer = -1
		ui_pending = {}
		return v
	if ui_pending.is_empty():
		data["kind"] = kind
		ui_pending = data
		present("ui_request", data.duplicate())
	return -1


func ui_answer(value: int) -> void :
	_ui_answer = value




func _unported(addr: int) -> int:
	unported_calls[addr] = unported_calls.get(addr, 0) + 1
	finish()
	return 0





var invoke_log = null


func invoke_original(addr: int, arguments: Array = []) -> int:
	if invoke_log != null: invoke_log.append(addr)
	var name: = "f%06x" % (addr & 16777215)
	if _original_arities.is_empty():
		for method in get_method_list():
			var method_name: String = method["name"]
			if method_name.begins_with("f") and method_name.length() == 7:
				_original_arities[method_name] = method["args"].size()
	if not _original_arities.has(name):
		present("unported_function", {"address": addr, "reason": "sin declaracion"})
		return _unported(addr)
	var needed: int = _original_arities[name]
	if arguments.size() < needed:
		present("unported_function", {"address": addr, "reason": "faltan argumentos", "needed": needed, "provided": arguments.size()})
		return _unported(addr)
	return int(callv(name, arguments.slice(0, needed)))







var card_visual_query: = Callable()



var card_screen_position_query: = Callable()

func card_screen_position(p: int, loc: int, i: int) -> Vector2:
	if card_screen_position_query.is_valid(): return card_screen_position_query.call(p, loc, i)
	var count: = m.u8(DuelMem.pl(p & 1) + DuelMem.P_HAND_N)
	if loc == 11 and i >= count: return Vector2(525, 600 if p == 0 else 0)
	return DuelGeometry.location(p, loc, i, count)





var headless_detached: = {}

func visual_card_index(p: int, loc: int) -> int:
	if card_visual_query.is_valid():
		return int(card_visual_query.call(p, loc))
	if loc >= 0 and loc < 11:
		var index: = m.u16(DuelMem.zone(p, loc)) & 4095
		if index == 0: return int(headless_detached.get("%d:%d" % [p & 1, loc], -1))
		return index
	if loc == 14:
		var count: = m.u8(DuelMem.pl(p) + DuelMem.P_GRAVE_N)
		return m.u16(DuelMem.pl(p) + DuelMem.P_GRAVE + (count - 1) * 4) & 4095 if count > 0 else 0
	return -1




func anim_busy() -> bool:
	return false


func present(kind: String, data: = {}) -> void :
	if (kind.begins_with("zone_") or kind.begins_with("field_to")) and data.has("zone"):
		headless_detached.erase("%d:%d" % [int(data.get("p", 0)) & 1, int(data["zone"])])
	data["kind"] = kind
	data["cmd"] = executed
	events.append(data)




func expect_card(expected_id: int, entry: int, what: String) -> void :
	var got: = cards.id_of(entry & 4095)
	if got != (expected_id & 65535):
		mismatches.append("cmd %d op 0x%02x: %s es %d y el comando dice %d" % [
			executed, cmd_op() & 4095, what, got, expected_id])
