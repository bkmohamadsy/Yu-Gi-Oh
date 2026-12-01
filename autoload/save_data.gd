extends Node




const FILE_NAME: = "system.json"
const VERSION: = 2
const GAMES: = ["yugi", "kaiba", "joey"]
const Store = preload("res://core/save_store.gd")


signal saved

var data: = {}
var persistence_error: = ""
var _startup_checked: Dictionary = {}
var _dirty_in_memory: = false


func _notification(what: int) -> void :
	if what in [NOTIFICATION_APPLICATION_PAUSED, NOTIFICATION_APPLICATION_FOCUS_OUT, NOTIFICATION_WM_CLOSE_REQUEST, NOTIFICATION_WM_GO_BACK_REQUEST]:
		flush_all_pending("notification_%d" % what)


func flush_all_pending(_reason: String = "") -> void :
	if not Paths.has_data() or Paths.storage_error or persistence_error != "" or data.is_empty():
		return
	var tree: = get_tree()
	if tree != null and tree.root != null:
		var game_node: = tree.root.get_node_or_null("Game")
		if game_node != null:
			var screen: Variant = game_node.get("_screen")
			if is_instance_valid(screen) and screen.has_method("flush_pending_save"):
				screen.call("flush_pending_save")
	if _dirty_in_memory:
		save()


static func _normalize_deck_dict(deck_dict: Dictionary) -> Dictionary:
	var normalized: = {"main": [], "side": [], "fusion": []}
	for zone: String in ["main", "side", "fusion"]:
		var out: Array = []
		var raw: Variant = deck_dict.get(zone, [])
		if raw is Array:
			for item: Variant in raw:
				out.append(int(item))
		normalized[zone] = out
	return normalized


static func _decks_equal(a: Dictionary, b: Dictionary) -> bool:
	for zone: String in ["main", "side", "fusion"]:
		var list_a: Variant = a.get(zone, [])
		var list_b: Variant = b.get(zone, [])
		if not (list_a is Array) or not (list_b is Array):
			return false
		var arr_a: Array = list_a
		var arr_b: Array = list_b
		if arr_a.size() != arr_b.size():
			return false
		for i: int in arr_a.size():
			if int(arr_a[i]) != int(arr_b[i]):
				return false
	return true


static func _int_dict_equal(a: Dictionary, b: Dictionary) -> bool:
	if a.size() != b.size():
		return false
	for key: Variant in a:
		if not b.has(key):
			return false
		if int(a[key]) != int(b[key]):
			return false
	return true


static func _normalize_save(target: Dictionary) -> void :
	if target.has("version"):
		target["version"] = int(target["version"])
	var col: Variant = target.get("collection")
	if col is Dictionary:
		var col_dict: Dictionary = col
		for key: Variant in col_dict.keys():
			col_dict[key] = int(col_dict[key])
	var decks: Variant = target.get("decks")
	if decks is Dictionary:
		var decks_dict: Dictionary = decks
		for game_key: Variant in decks_dict.keys():
			var d: Variant = decks_dict[game_key]
			if d is Dictionary:
				decks_dict[game_key] = _normalize_deck_dict(d)
	var stats: Variant = target.get("stats")
	if stats is Dictionary:
		var stats_dict: Dictionary = stats
		for game_key: Variant in stats_dict.keys():
			var row: Variant = stats_dict[game_key]
			if row is Dictionary:
				var row_dict: Dictionary = row
				for int_key: String in ["wins", "losses", "draws", "level", "shown_level", "streak", "streak_last"]:
					if row_dict.has(int_key):
						row_dict[int_key] = int(row_dict[int_key])
	var opts: Variant = target.get("options")
	if opts is Dictionary:
		var opts_dict: Dictionary = opts
		for game_key: Variant in opts_dict.keys():
			var opt_row: Variant = opts_dict[game_key]
			if opt_row is Dictionary:
				var opt_dict: Dictionary = opt_row
				for int_key: String in ["volume", "display"]:
					if opt_dict.has(int_key):
						opt_dict[int_key] = int(opt_dict[int_key])
	var native: Variant = target.get("native_system")
	if native is Dictionary:
		var native_dict: Dictionary = native
		for int_key: String in ["limit_flags", "total_cards"]:
			if native_dict.has(int_key):
				native_dict[int_key] = int(native_dict[int_key])


func _ready() -> void :
	if not Paths.has_data() or Paths.storage_error:
		return
	load_or_create()
	var imported: = Paths.cmdline_value("import-system-dat")
	if imported != "":
		if import_system_dat(imported):
			_undo_last_duel()
		else:
			push_error("No se pudo importar %s" % imported)
	
		unlock_all()
	var exported: = Paths.cmdline_value("export-system-dat")
	if exported != "":
		var key: = Paths.cmdline_value("system-dat-key")
		var header_key: = -1 if key == "" else (key.hex_to_int() if key.begins_with("0x") else key.to_int())
		if not export_system_dat(exported, Paths.cmdline_value("start"), header_key):
			push_error("No se pudo exportar %s (cabecera importada o --system-dat-key requerida)" % exported)


func path() -> String:
	return Paths.save_dir.path_join(FILE_NAME)


func load_or_create() -> void :
	_startup_checked.clear()
	var loaded: = Store.load_save(path())
	persistence_error = loaded["error"]
	if persistence_error != "":
		push_error(persistence_error)
		data = _new_game()
		return
	var parsed: Variant = loaded["data"]
	if parsed is Dictionary:
		data = parsed
		_normalize_save(data)
		data.get_or_add("seen", {})
		_dirty_in_memory = false
		var migrated: = int(data.get("version", 0)) == 1
		if migrated:
			_migrate_shared_stats()
			data["version"] = VERSION
		if loaded["recovered"]:
			push_warning("Partida recuperada desde %s.bak; archivos danados conservados como .damaged" % path())
		if migrated or loaded["recovered"]:
			save()
		return
	if FileAccess.file_exists(path()) or FileAccess.file_exists(path() + ".bak"):
		push_warning("Sin partida valida; se crea una nueva tras conservar los archivos danados como .damaged: %s" % path())
	data = _new_game()
	save()


func save() -> bool:
	if persistence_error != "" or data.is_empty() or not Store.valid(data):
		return false
	var err: = Store.write_save(path(), data)
	if err != OK:
		push_error("No se pudo guardar %s: %s" % [path(), error_string(err)])
		return false
	_dirty_in_memory = false
	saved.emit()
	return true



func card_count(internal_id: int) -> int:
	return int(data["collection"].get(str(internal_id), 0))


func add_card(internal_id: int, copies: = 1) -> void :
	data.erase("starter_pending")
	var key: = str(internal_id)
	data["collection"][key] = maxi(0, card_count(internal_id) + copies)
	_dirty_in_memory = true



func is_seen(internal_id: int) -> bool:
	return data["seen"].has(str(internal_id))



func deck_file_header() -> PackedByteArray:
	var imported: = Marshalls.base64_to_raw(str(data.get("native_system", {}).get("header", "")))
	if imported.size() == 8: return imported
	var head: = Marshalls.base64_to_raw(str(data.get("deck_header", "")))
	if head.size() != 8:
		head.resize(8)
		head.encode_u32(0, 1)
		head.encode_u32(4, int(Time.get_unix_time_from_system()) & 4294967295)
		data["deck_header"] = Marshalls.raw_to_base64(head)
		save()
	return head


func mark_seen(internal_id: int) -> void :
	var key: = str(internal_id)
	if not data["seen"].has(key):
		data["seen"][key] = true
		_dirty_in_memory = true



func unlock_all() -> void :
	data.erase("starter_pending")
	for card in CardDB.cards:
		if card["image"] != null and int(card["pack"]) != 0:
			var key: = str(int(card["internal_id"]))
			data["collection"][key] = maxi(3, card_count(int(card["internal_id"])))
	save()







func import_system_dat(system_dat: String) -> bool:
	var raw: = FileAccess.get_file_as_bytes(system_dat)
	var block: = SystemDat.decode(raw)
	if block.is_empty():
		return false
	var by_index: = {}
	for card in CardDB.cards:
		by_index[int(card["index"])] = int(card["internal_id"])
	var head: = SystemDat.header(raw)
	var startup: = _startup_decks(block, head, SystemDat.find_decks(system_dat))
	block = startup["block"]
	var fresh: = _new_game()
	fresh.merge(SystemDat.to_save(block, by_index), true)
	fresh.erase("starter_pending")
	fresh["native_system"]["header"] = Marshalls.raw_to_base64(head)
	for game in startup["decks"]:
		fresh["decks"][game] = startup["decks"][game]
	for key in ["launcher", "settings"]:
		if data.has(key):
			fresh[key] = data[key]
	data = fresh
	_startup_checked.clear()
	return save()

















static func _duel_script() -> Script:
	return load("res://duel/core/duel.gd")


func _startup_decks(block: PackedByteArray, head: PackedByteArray, paths: Dictionary) -> Dictionary:
	var decks: = {}
	var duel: Object = null
	if paths.has("yugi") or paths.has("kaiba"):
		duel = _duel_script().create(Paths.data_dir)
		if duel == null:
			push_warning("Sin imagen del motor de duelo: Deck.ydc se importa sin validar")
		else:
			for i in block.size():
				duel.m.set_u8(10551584 + i, block[i])
	for game in GAMES:
		if not paths.has(game):
			continue
		var loaded: = Ydc.load(paths[game])
		if game == "joey" or duel == null:
			if not loaded.is_empty():
				decks[game] = loaded
			continue
		var deck_head: = Ydc.header(paths[game])
		var header_matches: = deck_head.size() == 8 and head.size() == 8\
		and deck_head[0] == head[0] and deck_head.decode_u32(4) == head.decode_u32(4)
		decks[game] = _resolve_startup_deck(duel, game, loaded, header_matches)
	if duel != null:
		var updated: = block.duplicate()
		for index in range(1, SystemDat.CARD_SLOTS):
			var at: = 12 + index * 2

			updated.encode_u16(at, (duel.m.u16(10551584 + at) & 49407) | (block.decode_u16(at) & 16128))
		updated.encode_u16(10, duel.m.u16(10551594))
		if updated != block:
			SystemDat.seal(updated)
			block = updated
	return {"block": block, "decks": decks}



func _resolve_startup_deck(duel: Object, game: String, loaded: Dictionary, header_matches: = true) -> Dictionary:
	var game_index: = GAMES.find(game)
	var ok: bool = header_matches and not loaded.is_empty() and loaded.get("main", []).size() >= 40\
	and loaded.get("main", []).size() <= 80 and loaded.get("fusion", []).size() <= 15\
	and loaded.get("side", []).size() <= 15
	if ok:
		_write_startup_deck(duel, loaded)
		ok = duel.f540450(game_index) == 0
	if ok:
		return loaded
	if game == "yugi":
		duel.f53f8b0()
	else:
		_kaiba_starter(duel, Assets.read_json("kaiba/file/starter_deck.json"))
	duel.f540450(game_index)
	return _read_startup_deck(duel)



func _preserve_startup_deck(game: String, deck_data: Dictionary, reason: = "native_startup_fallback") -> bool:
	var payload: = JSON.stringify({"game": game, "reason": reason, "deck": deck_data}, "\t")
	var directory: = Paths.save_dir.path_join("recovered-decks")
	var destination: = directory.path_join("%s-%s.json" % [game, payload.sha256_text()])
	if FileAccess.file_exists(destination):
		return FileAccess.get_file_as_string(destination) == payload
	if DirAccess.make_dir_recursive_absolute(directory) != OK:
		return false
	var file: = FileAccess.open(destination + ".tmp", FileAccess.WRITE)
	if file == null:
		return false
	file.store_string(payload)
	var result: = file.get_error()
	file.close()
	if result != OK or FileAccess.get_file_as_string(destination + ".tmp") != payload:
		return false
	return DirAccess.rename_absolute(destination + ".tmp", destination) == OK




func apply_deck_prune(game: String, pruned: Dictionary) -> bool:
	var previous: Dictionary = deck(game)
	var normalized_pruned: = _normalize_deck_dict(pruned)
	if _decks_equal(normalized_pruned, previous):
		data["decks"][game] = normalized_pruned
		return true
	if not _preserve_startup_deck(game, previous, "native_startup_prune"):
		push_error("No se pudo preservar el mazo anterior de " + game)
		return false
	data["decks"][game] = normalized_pruned
	_dirty_in_memory = true
	save()
	return true



func _ensure_startup_deck(game: String) -> bool:
	if _startup_checked.has(game) or game not in GAMES or persistence_error != "":
		return false
	var by_index: = {}
	for card: Dictionary in CardDB.cards:
		by_index[int(card["index"])] = int(card["internal_id"])

	var source: = data.duplicate()
	source["decks"] = {}
	var block: = SystemDat.from_save(source, by_index, game)
	if block.is_empty():
		push_warning("No se pudo proyectar la coleccion para validar el mazo de " + game)
		return false
	if game == "joey":

		var native: Dictionary = data.get("native_system", {}).duplicate()
		native["block"] = Marshalls.raw_to_base64(block)
		var previous: Dictionary = data.decks[game]
		var result: Dictionary = preload("res://core/native_deck_startup.gd").resolve_joey(previous, data.collection, native)
		var resolved_joey: = _normalize_deck_dict(result.deck)
		if result.removed.is_empty() and _decks_equal(resolved_joey, previous):
			data["decks"][game] = resolved_joey
			_startup_checked[game] = true
			return false
		if not _preserve_startup_deck(game, previous, "native_startup_prune"):
			persistence_error = "No se pudo preservar el mazo anterior de " + game
			push_error(persistence_error)
			return false
		data["decks"][game] = resolved_joey
		_dirty_in_memory = true
		_startup_checked[game] = true
		return true
	var duel: Object = _duel_script().create(Paths.data_dir)
	if duel == null:
		push_warning("Sin imagen nativa para validar el mazo de " + game)
		return false
	for i in block.size():
		duel.m.set_u8(10551584 + i, block[i])
	var previous: Dictionary = data.decks[game]
	var resolved: = _normalize_deck_dict(_resolve_startup_deck(duel, game, previous))
	for i in block.size():
		block[i] = duel.m.u8(10551584 + i)
	SystemDat.seal(block)
	var projected: = SystemDat.to_save(block, by_index)
	var same_deck: = _decks_equal(resolved, previous)
	if same_deck and _int_dict_equal(projected.collection, data.collection) and projected.seen == data.get("seen", {}):
		data["decks"][game] = resolved
		_startup_checked[game] = true
		return false
	if not same_deck and not _preserve_startup_deck(game, previous):
		persistence_error = "No se pudo preservar el mazo anterior de " + game
		push_error(persistence_error)
		return false
	data["collection"] = projected.collection
	data["seen"] = projected.seen
	data["decks"][game] = resolved
	var native: Dictionary = data.get_or_add("native_system", {})
	native.merge(projected.native_system, true)
	_dirty_in_memory = true
	_startup_checked[game] = true
	return true




func _write_startup_deck(duel: Object, deck_data: Dictionary) -> void :
	for zone in [["main", 0, 220, 80], ["side", 160, 222, 15], ["fusion", 190, 224, 15]]:
		var ids: Array = deck_data[zone[0]]
		duel.m.set_u16(10556096 + int(zone[2]), ids.size())
		for i in int(zone[3]):
			duel.m.set_u16(10556096 + int(zone[1]) + i * 2, duel.f401ad0(int(ids[i])) if i < ids.size() else 0)


func _read_startup_deck(duel: Object) -> Dictionary:
	var result: = {}
	for zone in [["main", 0, 220], ["side", 160, 222], ["fusion", 190, 224]]:
		var ids: Array = []
		for i in duel.m.u16(10556096 + int(zone[2])):
			ids.append(duel.f401a70(duel.m.u16(10556096 + int(zone[1]) + i * 2)))
		result[zone[0]] = ids
	return result




func _kaiba_starter(duel: Object, starter: Dictionary) -> void :
	for count_addr in [10556318, 10556320, 10556316]:
		duel.m.set_u16(count_addr, 0)
	for zone in [["main", 10556096, 10556316], ["fusion", 10556286, 10556320]]:
		for id in starter.get(zone[0], []):
			var index: int = duel.f401ad0(int(id))
			var count: int = duel.m.u16(int(zone[2]))
			duel.m.set_u16(int(zone[1]) + count * 2, index)
			duel.m.set_u16(int(zone[2]), count + 1)
			duel.f540270(index, duel.f53f860(index))
			var at: = 10551596 + index * 2
			duel.m.set_u16(at, duel.m.u16(at) | 16384)





func _undo_last_duel() -> void :
	var ids: Array[int] = []
	for part in Paths.cmdline_value("import-minus-card").split(",", false):
		ids.append(part.to_int())
	var wins: = int("--import-minus-win" in OS.get_cmdline_user_args())
	if ids.is_empty() and wins == 0:
		return
	for warning in SystemDat.undo_duel(data, ids, wins):
		push_warning(warning)
	save()


func deck(game: String) -> Dictionary:
	ensure_game(game)
	return data["decks"][game]


func set_deck(game: String, deck_data: Dictionary) -> void :
	data["decks"][game] = _normalize_deck_dict(deck_data)
	_dirty_in_memory = true


func _new_game(initial_game: = "") -> Dictionary:
	var fresh: = {"version": VERSION, "collection": {}, "decks": {}, "stats": {}, "seen": {}}
	for game in GAMES:
		fresh["stats"][game] = {"wins": 0, "losses": 0, "draws": 0}



	for game in GAMES:
		if game != initial_game:
			continue
		var starter: Variant = Assets.read_json("%s/file/starter_deck.json" % game)
		if starter == null:
			continue
		fresh["decks"][game] = starter
		for part in ["main", "fusion", "side"]:
			for id in starter[part]:
				var key: = str(int(id))
				fresh["collection"][key] = maxi(int(fresh["collection"].get(key, 0)), 
					_copies_in(starter, int(id)))

	for key in fresh["collection"]:
		fresh["seen"][key] = true
	return fresh



func reset_game() -> Dictionary:
	if Paths.storage_error or not Paths.has_data():
		return {"error": "No hay recursos o almacenamiento disponible.", "backup": ""}
	var result: = preload("res://core/game_reset.gd").reset(Paths.save_dir, Paths.settings_path(), _new_game())
	if result.error == "":
		data = result.data
		persistence_error = ""
		_startup_checked.clear()
	return result


func ensure_game(game: String, validate_startup: = true) -> void :
	if game not in GAMES or not Paths.has_game(game):
		return
	var changed: = false
	var decks: Dictionary = data.get_or_add("decks", {})
	var stats: Dictionary = data.get_or_add("stats", {})
	if not decks.has(game):
		var starter: Variant = Assets.read_json("%s/file/starter_deck.json" % game)
		if starter == null:
			return
		decks[game] = starter
		changed = true



		var initial: = _new_game(game)
		for key: String in initial.collection:
			data.collection[key] = maxi(int(data.collection.get(key, 0)), int(initial.collection[key]))
			data.get_or_add("seen", {})[key] = true
	for key in GAMES:
		stats.get_or_add(key, {"wins": 0, "losses": 0, "draws": 0})
	if data.get("starter_pending", false):
		var fresh: = _new_game(game)
		data["collection"] = fresh["collection"]
		data["seen"] = fresh["seen"]
		data.erase("starter_pending")
		changed = true
	var joey: Dictionary = stats.get_or_add("joey", {})
	if game == "joey" and not joey.get("started", joey.has("level")):
		var previous: = false
		for key in data["collection"]:
			var card: = CardDB.by_id(int(key))
			if int(data["collection"][key]) > 0 and (int(card.get("pack", 0)) & 3) != 0\
			and (int(card.get("pack", 0)) & 4) == 0:
				previous = true
				break
		var options: Dictionary = data.get_or_add("options", {})
		var own: Dictionary = options.get_or_add("joey", {})



		joey["level"] = (1 - 2 * int(bool(own.get("card_set_full", false)))) & 255
		joey["shown_level"] = joey["level"]
		joey["started"] = true
		own["card_set_full"] = previous
		own["limited"] = false
		changed = true
	if game == "joey" and int(joey.get("level", 1)) == 255 and not joey.get("level_start_checked", false):



		joey["level"] = 1
		joey["shown_level"] = 1
		joey["level_start_checked"] = true
		changed = true
	if validate_startup:
		changed = _ensure_startup_deck(game) or changed
	if changed:
		save()




func _migrate_shared_stats() -> void :
	var stats: Dictionary = data.get_or_add("stats", {})
	var native: Dictionary = data.get("native_system", {})
	var block: = Marshalls.base64_to_raw(str(native.get("block", "")))
	var imported: = block.decode_u32(4344) if block.size() == SystemDat.BLOCK_SIZE else 0
	for pair in [["wins", 2047, imported & 2047], ["losses", 2047, (imported >> 11) & 2047], ["draws", 1023, imported >> 22]]:
		var total: = int(pair[2])
		for game in GAMES:
			var row: Dictionary = stats.get_or_add(game, {})
			total += maxi(0, int(row.get(pair[0], 0)) - int(pair[2]))
		for game in GAMES:
			stats[game][pair[0]] = mini(int(pair[1]), total)



func record_result(game: String, result: int) -> Dictionary:
	ensure_game(game)
	var stats: Dictionary = data["stats"][game]
	var key: = {1: "wins", 2: "losses", 3: "draws"}.get(result, "") as String
	if key != "":
		var count: = mini(1023 if result == 3 else 2047, int(stats.get(key, 0)) + 1)
		for id in GAMES:
			data["stats"][id][key] = count
		_dirty_in_memory = true
	return stats


func native_option_byte(offset: int) -> int:
	var block: = Marshalls.base64_to_raw(str(data.get("native_system", {}).get("block", "")))
	return block[offset] if offset >= 0 and offset < block.size() else 0

func set_native_option_byte(offset: int, value: int) -> void :
	if offset < 0 or offset >= SystemDat.BLOCK_SIZE:
		return
	var native: Dictionary = data.get_or_add("native_system", {})
	var block: = Marshalls.base64_to_raw(str(native.get("block", "")))
	if block.size() != SystemDat.BLOCK_SIZE:
		block.resize(SystemDat.BLOCK_SIZE)
		for i in 8:
			block[4474 + i] = "YUGIOH01".unicode_at(i)
	block[offset] = value & 255
	SystemDat.seal(block)
	native["block"] = Marshalls.raw_to_base64(block)
	_dirty_in_memory = true




func export_system_dat(destination: String, game: = "", header_key: = -1) -> bool:
	if game not in GAMES:
		game = "yugi"

	ensure_game(game, false)
	var head: = Marshalls.base64_to_raw(str(data.get("native_system", {}).get("header", "")))
	if header_key >= 0:
		head.resize(8)
		head[0] = 1
		head.encode_u32(4, header_key & 4294967295)
	if head.size() != 8:
		return false
	var by_index: = {}
	for card in CardDB.cards:
		by_index[int(card["index"])] = int(card["internal_id"])
	var block: = SystemDat.from_save(data, by_index, game)
	var raw: = SystemDat.encode(block, head)
	if raw.is_empty():
		return false
	DirAccess.make_dir_recursive_absolute(destination.get_base_dir())
	var file: = FileAccess.open(destination + ".tmp", FileAccess.WRITE)
	if file == null:
		return false
	file.store_buffer(raw)
	file.close()
	return DirAccess.rename_absolute(destination + ".tmp", destination) == OK


static func _copies_in(deck_data: Dictionary, id: int) -> int:
	var n: = 0
	for part in ["main", "fusion", "side"]:
		for x in deck_data[part]:
			if int(x) == id:
				n += 1
	return n
