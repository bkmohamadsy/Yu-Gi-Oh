class_name JoeyCustomCards
extends RefCounted

const SCRIPTS := {
	1115: preload("res://assets/custom_cards/slifer.gd"),
	1116: preload("res://assets/custom_cards/obelisk.gd"),
	1117: preload("res://assets/custom_cards/ra.gd"),
	1118: preload("res://assets/custom_cards/orichalcos.gd"),
	1119: preload("res://assets/custom_cards/timaeus.gd"),
	1120: preload("res://assets/custom_cards/critias.gd"),
	1121: preload("res://assets/custom_cards/hermos.gd"),
	1122: preload("res://assets/custom_cards/legend_of_heart.gd"),
}

const INTERNAL_TO_INDEX := {
	1924: 1115,
	1925: 1116,
	1926: 1117,
	1927: 1118,
	1928: 1119,
	1929: 1120,
	1930: 1121,
	1931: 1122,
}

static var _turn_track := {"owner": -1, "turn": 0}
static var _remote_state := {}
static var _active_eng: Object = null

static func get_real_turn(eng: Object) -> int:
	var owner_now: int = eng.m.u8(JoeyMem.TURN) & 1
	if int(_turn_track["turn"]) == 0:
		_turn_track["owner"] = owner_now
		_turn_track["turn"] = 1
		return 1
	if owner_now != int(_turn_track["owner"]):
		_turn_track["owner"] = owner_now
		_turn_track["turn"] = int(_turn_track["turn"]) + 1
	return int(_turn_track["turn"])

static func get_handler(index: int):
	var idx: int = index & 0xfff
	if SCRIPTS.has(idx):
		return SCRIPTS[idx]
	if INTERNAL_TO_INDEX.has(idx):
		return SCRIPTS.get(INTERNAL_TO_INDEX[idx], null)
	return null

static func has_card(index: int) -> bool:
	var idx: int = index & 0xfff
	return SCRIPTS.has(idx) or INTERNAL_TO_INDEX.has(idx)

static func internal_to_index(card_id: int) -> int:
	return int(INTERNAL_TO_INDEX.get(card_id & 0xfff, 0))

static func get_tributes(index: int) -> int:
	var h = get_handler(index)
	return int(h.get("TRIBUTES")) if (h != null and h.get("TRIBUTES") != null) else -1

static func get_level(index: int) -> int:
	var h = get_handler(index)
	return int(h.get("LEVEL")) if (h != null and h.get("LEVEL") != null) else -1

static func get_base_atk(index: int) -> int:
	var h = get_handler(index)
	return int(h.get("BASE_ATK")) if (h != null and h.get("BASE_ATK") != null) else -1

static func get_base_def(index: int) -> int:
	var h = get_handler(index)
	return int(h.get("BASE_DEF")) if (h != null and h.get("BASE_DEF") != null) else -1

static func can_activate(eng: Object, p: int, z: int, cid: int, is_hand: bool) -> bool:
	var h = get_handler(cid)
	return bool(h.can_activate(eng, p, z, is_hand)) if (h != null and h.has_method("can_activate")) else false

static func on_activate(eng: Object, p: int, z: int, cid: int, is_hand: bool) -> bool:
	_active_eng = eng
	var h = get_handler(cid)
	if h == null:
		return false
	var ok := false
	if h.has_method("on_activate"):
		ok = bool(h.on_activate(eng, p, z, is_hand))
	else:
		if not can_activate(eng, p, z, cid, is_hand):
			return false
		var ctx := {"p": p, "z": z, "is_hand": is_hand}
		if h.has_method("pay_cost") and not bool(h.pay_cost(eng, ctx)):
			return false
		if h.has_method("select_targets") and not bool(h.select_targets(eng, ctx)):
			return false
		if h.has_method("activate") and not bool(h.activate(eng, ctx)):
			return false
		if h.has_method("resolve") and not bool(h.resolve(eng, ctx)):
			return false
		if h.has_method("apply_changes"):
			h.apply_changes(eng, ctx)
		if h.has_method("finish_activation"):
			h.finish_activation(eng, ctx)
		ok = true
	if ok:
		broadcast_field_state(eng)
	return ok

static func send_zone_to_grave(eng: Object, p: int, z: int) -> bool:
	var zo: int = JoeyMem.zone(p, z)
	var ent: int = eng.m.u32(zo)
	var cid: int = ent & 0xfff
	if cid == 0:
		return false
	var owner: int = (ent >> 12) & 1
	if eng.has_method("f577b30"):
		eng.f577b30(p, z)
	else:
		var g_n: int = eng.m.u8(JoeyMem.pl(owner) + JoeyMem.P_GRAVE_N)
		eng.m.set_u32(JoeyMem.pl(owner) + JoeyMem.P_GRAVE + g_n * 4, ent)
		eng.m.set_u8(JoeyMem.pl(owner) + JoeyMem.P_GRAVE_N, g_n + 1)
		eng.m.set_u32(zo, 0)
		eng.m.set_u16(zo + 6, 0)
		if eng.has_method("f5b9170"):
			eng.f5b9170((p << 15) | 0x7c, z, 0, 0)
	return true

static func apply_all_field_stats(eng: Object, q: int, z: int, cid: int, out: int) -> void:
	_active_eng = eng
	var idx: int = cid & 0xfff
	var h = get_handler(idx)
	if h != null and h.has_method("calc_stats"):
		h.calc_stats(eng, q, z, out)
	var orichalcos = SCRIPTS.get(1118)
	if orichalcos != null and orichalcos.has_method("apply_field_bonus"):
		orichalcos.apply_field_bonus(eng, q, z, out)
	var slifer = SCRIPTS.get(1115)
	if slifer != null and slifer.has_method("apply_enemy_penalty"):
		slifer.apply_enemy_penalty(eng, q, z, out)

static func broadcast_field_state(eng: Object) -> void:
	var tree := Engine.get_main_loop() as SceneTree
	if tree == null or tree.root == null:
		return
	var lan := tree.root.get_node_or_null("Lan")
	if lan == null or not lan.has_method("send_custom_sync") or not lan.active():
		return
	var my_native: int = int(lan.is_host)
	var parts: Array[String] = []
	for z in range(11):
		var zo: int = JoeyMem.zone(my_native, z)
		var cid: int = eng.m.u32(zo) & 0xfff
		if has_card(cid):
			var flags: int = eng.m.u16(zo + 6)
			parts.append("%d,%d,%d" % [z, cid, flags])
	lan.send_custom_sync(";".join(parts))

static func on_lan_sync_received(msg: String) -> void:
	var tree := Engine.get_main_loop() as SceneTree
	if tree == null or tree.root == null:
		return
	var lan := tree.root.get_node_or_null("Lan")
	if lan == null:
		return
	var opp_native: int = 1 - int(lan.is_host)
	_remote_state.clear()
	if msg != "":
		for item in msg.split(";"):
			var p: PackedStringArray = item.split(",")
			if p.size() >= 3:
				var z: int = int(p.get(0))
				var cid: int = int(p.get(1))
				var flags: int = int(p.get(2))
				_remote_state["%d_%d" % [opp_native, z]] = {"cid": cid, "flags": flags}
				if _active_eng != null and is_instance_valid(_active_eng) and ("m" in _active_eng):
					var zo: int = JoeyMem.zone(opp_native, z)
					var ent: int = cid | ((opp_native & 1) << 12) | 0x2000
					_active_eng.m.set_u32(zo, ent)
					_active_eng.m.set_u16(zo + 6, flags)
					if cid == 1118 and z == 10:
						_active_eng.m.set_u16(0xa133ec, 15)
					if _active_eng.has_method("f5b9170"):
						_active_eng.f5b9170((opp_native << 15) | 0x7c, z, 0, 0)
