class_name Duel
extends DuelCmds







const IMAGE_FILE: = "common/duel/yugi_image.bin"


var options: = 0
var seed: = 0



static func create(data_dir: String, game_id: String = "yugi") -> Duel:
	if game_id not in ["yugi", "kaiba", "joey"]:
		push_error("Version de duelo desconocida: " + game_id)
		return null
	if game_id == "joey":
		return load("res://scenes/duel/joey_presentation_adapter.gd").create_native(data_dir)
	var tables: = CardTables.new()
	if not tables.load_from(data_dir):
		return null
	var image_path: = data_dir.path_join("common/duel/kaiba_image.bin") if game_id == "kaiba" else data_dir.path_join(IMAGE_FILE)
	if not FileAccess.file_exists(image_path):
		image_path = data_dir.path_join(IMAGE_FILE)
		if not FileAccess.file_exists(image_path):
			image_path = data_dir.path_join("common/duel/kaiba_image.bin")
	var image: = FileAccess.get_file_as_bytes(image_path)
	if image.is_empty():
		return null
	var duel: = Duel.new(tables)
	duel.rules_game = game_id
	duel.native_version = 100
	if not duel.m.load_image(image):
		return null
	return duel




func start_replay(replay: Ydr) -> void :
	game_mode = GAME_REPLAY
	native_version = replay.duel_version
	options = replay.options
	seed = replay.seed
	for p in 2:
		_load_deck(p, replay.decks[p])
	_incoming = replay.commands.duplicate()
	_incoming_pos = 0
	f5418a0(options, seed)







func start_network(decks: Array[Dictionary], opts: int, rand_seed: int, transport: Object) -> void :
	net = transport
	start_normal(decks, opts, rand_seed, GAME_NETWORK)


func start_normal(decks: Array[Dictionary], opts: int, rand_seed: int, mode: = GAME_NORMAL) -> void :
	assert (decks.size() == 2, "La partida necesita dos mazos")
	game_mode = mode
	native_version = 100
	options = opts
	seed = rand_seed
	_incoming.clear()
	_incoming_pos = 0
	recorded.clear()
	events.clear()
	headless_detached.clear()
	mismatches.clear()
	unported_calls.clear()
	ui_pending.clear()
	_ui_answer = -1
	dialog_open = {}
	list_open = {}
	executed = 0
	for p in 2:
		_load_deck(p, decks[p])
	f5418a0(options, seed)










func apply_scenario(scenario: Dictionary) -> PackedStringArray:
	var warnings: PackedStringArray = []
	var hands: Array = scenario.get("hands", [])
	for p in mini(hands.size(), 2):
		var deck: = DuelMem.pl(p) + DuelMem.P_DECK
		var count: = m.u8(DuelMem.pl(p) + DuelMem.P_DECK_N)
		var top: = 0
		for wanted in hands[p]:
			var found: = -1
			for k in range(top, count):
				if cards.id_of(m.u16(deck + k * 4) & 4095) == int(wanted):
					found = k
					break
			if found < 0:
				warnings.append("jugador %d: la carta 0x%x no esta en el mazo" % [p, int(wanted)])
				continue
			var a: = m.u32(deck + top * 4)
			m.set_u32(deck + top * 4, m.u32(deck + found * 4))
			m.set_u32(deck + found * 4, a)
			top += 1


		var grave: Array = scenario.get("grave", [])
		var reserved: = 0
		if p < grave.size():
			for wanted in grave[p]:
				for k in range(top, count - reserved):
					if cards.id_of(m.u16(deck + k * 4) & 4095) != int(wanted): continue
					var end: = count - 1 - reserved
					var value: = m.u32(deck + end * 4)
					m.set_u32(deck + end * 4, m.u32(deck + k * 4))
					m.set_u32(deck + k * 4, value)
					reserved += 1
					break


	_scenario_field.clear()


	_scenario_grave.clear()
	var graves: Array = scenario.get("grave", [])
	for p in mini(graves.size(), 2):
		for wanted in graves[p]:
			_scenario_grave.append(PackedInt32Array([p, int(wanted)]))
	_scenario_lp = scenario.get("lp", []).duplicate()
	var field: Array = scenario.get("field", [])
	for p in mini(field.size(), 2):
		for entry: Dictionary in field[p]:
			_scenario_field.append(PackedInt32Array([(p << 15) | 244, int(entry.get("zone", 0)), int(entry["card"]), int(entry.get("c", 0))]))
	return warnings



var _scenario_field: Array[PackedInt32Array] = []

var _scenario_lp: Array = []

var _scenario_grave: Array[PackedInt32Array] = []




func _place_scenario_field() -> void :
	if (_scenario_field.is_empty() and _scenario_grave.is_empty() and _scenario_lp.is_empty()) or m.u8(10576256) < 2 or is_running() or m.u16(DuelMem.QUEUE_COUNT) != 0:
		return
	for p in mini(_scenario_lp.size(), 2):
		m.set_u16(DuelMem.pl(p), clampi(int(_scenario_lp[p]), 1, 65535))
	_scenario_lp.clear()
	var used: = {}
	for g in _scenario_grave:
		var p: = g[0]
		var deck: = DuelMem.pl(p) + DuelMem.P_DECK
		var found: = -1
		for k in m.u8(DuelMem.pl(p) + DuelMem.P_DECK_N):
			if not used.has(p * 256 + k) and cards.id_of(m.u16(deck + k * 4) & 4095) == g[1]:
				found = k
				break
		if found < 0:
			push_warning("Escenario: jugador %d: la carta 0x%x no esta en el mazo" % [p, g[1]])
			continue
		used[p * 256 + found] = true
		var entry: = m.u32(deck + found * 4)

		enqueue((p << 15) | 103, (entry & 61440) | (f401a70(entry & 4095) & 4095), (entry >> 16) & 65535, 0)
	_scenario_grave.clear()
	for c in _scenario_field:
		enqueue(c[0], c[1], c[2], c[3])
	_scenario_field.clear()



func _load_deck(p: int, deck: Dictionary) -> void :
	var at: = DuelMem.DECKS + p * DuelMem.DECK_SIZE
	m.clear(at, DuelMem.DECK_SIZE)
	var main: PackedInt32Array = deck["main"]
	var fusion: PackedInt32Array = deck["fusion"]
	var side: PackedInt32Array = deck["side"]
	m.set_u16(at + 220, main.size())
	for i in mini(main.size(), 80):
		m.set_u16(at + i * 2, cards.index_of(main[i]))
	m.set_u16(at + 224, fusion.size())
	for i in mini(fusion.size(), 15):
		m.set_u16(at + 190 + i * 2, cards.index_of(fusion[i]))
	m.set_u16(at + 222, side.size())
	for i in mini(side.size(), 15):
		m.set_u16(at + 160 + i * 2, cards.index_of(side[i]))



func f5418a0(opts: int, rand_seed: int) -> int:
	m.clear(10556576, 24)
	rng.srand(rand_seed)
	f541850(opts)
	match game_mode:
		0, 1, 3:
			m.set_u32(10556596, m.u32(10556596) & 4294955007)
		4:
			m.set_u32(10556596, (m.u32(10556596) & 4294959103) | 4096)
		5, 6:
			m.set_u32(10556596, m.u32(10556596) | 12288)
	f539a60()
	return 0



func f541850(opts: int) -> int:
	m.clear(10556576, 24)
	f53b6f0()
	m.set_u32(10556592, m.u32(10556592) ^ ((m.u32(10556592) ^ opts) & 1))
	f53db10(0)
	return 0



func f53b6f0() -> int:
	m.clear(10576256, 8)
	m.clear(10557760, 6904)
	m.clear(10576288, 52)
	m.clear(10556960, 776)
	m.clear(10576248, 6)
	m.clear(10571552, 2068)
	m.clear(10574816, 20)
	m.clear(10574848, 1396)
	m.clear(10573632, 1168)
	m.clear(10556608, 336)
	return 0



func f53db10(kind: int) -> int:
	if kind != 1:
		m.set_u32(10550008, 5940996)
		m.set_u32(10556596, (m.u32(10556596) & 4294963711) | ((kind & 3) << 10))
		return 0
	m.set_u32(10556596, m.u32(10556596) | 512)
	m.set_u32(10550008, 5941040)
	return 0



func f539a60() -> int:
	var network: = 1 if game_mode == GAME_NETWORK else 0
	m.set_u16(10576256, m.u16(10576256) ^ (((network << 8) ^ m.u16(10576256)) & 256))
	var first: = m.u32(10556592) & 1
	f542b50(first)
	f5426d0(first, 8)
	f542b50(1 - first)
	f5426d0(1 - first, 8)
	return 0




func begin_replay_flow() -> void :
	if f53d970() == 0:
		return
	m.set_u8(10576256, 1)


	if f53b790() != 0:
		m.set_u8(10576256, 2)




func run_until_idle(max_frames: = 1000000) -> bool:
	for i in max_frames:
		if not frame():
			return unported_calls.is_empty()
	return false




func frame() -> bool:
	if game_mode == GAME_NORMAL or game_mode == GAME_NETWORK:

		if not unported_calls.is_empty():
			return false
		_place_scenario_field()
		return f53dbf0() == 0
	var busy: = exec_commands()
	f53d730(0)
	return busy





func winner() -> int:
	f53d730(1)
	return (m.u16(10564594) & 96) >> 5
