extends Node2D
signal background_shade_changed(alpha: float, band_progress: float)
const FieldEffects = preload("res://scenes/duel/duel_field_visual.gd")
const BasicEffects = preload("res://scenes/duel/duel_basic_effects.gd")
const SpecialEffects = preload("res://scenes/duel/duel_special_effects.gd")
const PortraitEffects = preload("res://scenes/duel/duel_portrait_effects.gd")
const StartShade = preload("res://scenes/duel/duel_start_shade.gd")


const SIZE: = DuelGeometry.FIELD_SIZE

const PORTRAIT_Z: = 110
var game: String
var hidden_hand: bool
var pending: Array[Dictionary] = []
var overlays: Array[Dictionary] = []
var active: Dictionary = {}
var frame: = 0
var _clock: = 0.0
var displayed_lp: = [-1, -1]
var played: Dictionary = {}
var _chain: Dictionary = {}
var _phase_player: = -1
var hand_positions: Dictionary = {}
var visual_tick: = 0

var native_field_tick: = Callable()
var _visual_clock: = 0.0




var _snap_prev: Array = []
var _snap_cur: Array = []
var _snap_tick: = -1
var _restore_music: = ""
var _attack_player: = -1


var _sacrifice: = {}

var _duel_ref: Duel



var table: = DuelCardTable.new()

var _field_detached: Dictionary = {}


var at_rest: = false
var _phase_rest: = false

var _field_value: = -1



var _battle: = {"state": 0, "counter": 0, "p": 0, "zone": -1}

var pointer: = Vector2.ZERO

func _init(game_id: String, conceal_hand: bool = false) -> void :
	game = game_id
	hidden_hand = conceal_hand
	z_index = 50

func reset(duel: Duel) -> void :
	if _duel_ref != null and _duel_ref != duel and _duel_ref.card_visual_query == Callable(self, "card_object_index"):
		_duel_ref.card_visual_query = Callable()
	_duel_ref = duel
	duel.card_visual_query = Callable(self, "card_object_index")
	table.sync(duel)
	_field_detached.clear()
	_field_value = -1
	_battle = {"state": 0, "counter": 0, "p": 0, "zone": -1}
	_phase_was_battle = false
	_lp_number = {}
	_shade_on = false
	_shade_c = 0
	_start_banner_shade = false
	_shade_draw_c = 0
	_shade_shown = [0, 0]
	_shade_shown_tick = -1
	_start_banner_last_draw = false
	end_banner = ""
	_finish_music()
	pending.clear()
	overlays.clear()
	active.clear()
	_chain.clear()
	_sacrifice.clear()
	_phase_player = -1
	_attack_player = -1
	frame = 0
	_clock = 0
	visual_tick = 0
	_visual_clock = 0
	PortraitEffects.reset_duel_state(duel)
	for p in 2:


		var core_lp: = duel.m.u16(DuelMem.pl(p))
		displayed_lp[p] = 8000 if game == "kaiba" and duel.executed == 0 and core_lp == 0 else core_lp
	_clear()



func card_object_index(p: int, loc: int) -> int:
	if _duel_ref == null: return -1
	return table.object_index(_duel_ref, p, loc)

func joey_objects_busy() -> bool:
	if busy(): return true



	for overlay in overlays:
		if overlay["event"].get("mode", "") != "phase_native": return true
	return false


func joey_card_object_exists(p: int, loc: int, i: int) -> bool:
	if _duel_ref == null: return false
	if loc == 11:
		return i >= 0 and i < table.hand[p].size()
	if loc < 11:

		if loc + i > 10 and i > 15: return _field_detached.has("%d:%d" % [p, loc])
		return card_object_index(p, loc + i if loc + i < 11 else loc) >= 0
	return false





func _joey_counted(effect: Dictionary) -> bool:
	if effect.is_empty() or effect.get("wait_voice", false) or effect.has("native_turn"):
		return false
	return String(effect.get("mode", "")) == "summon"


func busy() -> bool:


	if game in ["yugi", "kaiba"] and _duel_ref != null and (_duel_ref.cmd_op() & 4095) == 122 and _duel_ref.step() == 5:
		for overlay in overlays:
			if overlay["event"].get("kind", "") == "cmd7a" and int(overlay["frame"]) < int(overlay["event"]["native_lifetime"]) - 1: return true


	if game == "yugi" and active.get("kind", "") == "special_summon" and _duel_ref != null and _duel_ref.step() in [2, 3]:
		return false
	if game == "yugi" and active.get("kind", "") == "destroy_effect" and _duel_ref != null and _duel_ref.step() in [2, 3]:
		return false



	if game in ["yugi", "kaiba"] and active.get("kind", "") in ["special_summon", "destroy_effect"] and _duel_ref != null and _duel_ref.step() == 4 and frame >= int(active.get("frames", 0)) - 1:
		return false
	if game in ["yugi", "kaiba"] and active.get("mode", "") == "lp_total" and _duel_ref != null and (_duel_ref.cmd_op() & 4095) in [66, 67] and _duel_ref.step() == 4 and frame >= int(active.get("frames", 0)) - 1:
		return false




	if game == "joey" and pending.is_empty() and not _start_banner_shade and _joey_counted(active) and frame >= int(active.get("frames", 0)) - 1:
		return false
	if game == "yugi" and active.get("mode", "") == "sacrifice_release" and _duel_ref != null and _duel_ref.step() == 2:
		var mark: Dictionary = _sacrifice.get(active["key"], {})
		if not mark.is_empty() and int(mark["counter"]) >= 240: return false
	return not active.is_empty() or not pending.is_empty() or (_start_banner_shade and _shade_moving())

func zone(p: int, z: int) -> Vector2:
	return DuelGeometry.zone(p, z, game)

func hand(p: int, i: int, count: int) -> Vector2:
	return hand_positions.get(p * 256 + i, DuelGeometry.hand(p, i, count))

func packed_position(value: int, duel: Duel) -> Vector2:
	if ((value >> 1) & 15) == 11: return hand(value & 1, (value >> 5) & 511, duel.m.u8(DuelMem.pl(value & 1) + 2))
	var loc: = (value >> 1) & 15
	if loc in [12, 13, 14]:
		return pile_object_position(value & 1, loc, (value >> 5) & 511)
	return DuelGeometry.packed(value, duel)

func pile_object_position(p: int, loc: int, index: int) -> Vector2:
	var count: = int(table.piles[p][loc]["count"])
	if game == "joey": return preload("res://scenes/duel/joey_pile.gd").object_position(p, loc, index, count)
	return preload("res://scenes/duel/classic_pile.gd").object_position(p, loc, index, count)

func enqueue(e: Dictionary, duel: Duel) -> void :
	var kind: String = e.get("kind", "")
	var p: int = int(e.get("p", 0)) & 1
	if kind == "lp_popup":
		if not _lp_number.has(p):
			_lp_number[p] = {"zone": -1, "amount": int(e.amount), "start": visual_tick}
		return
	if kind == "lp_popup_clear":
		_lp_number.erase(p)
		return
	if kind == "pile_top":
		var loc: = int(e["loc"])
		if table.piles[p].has(loc):
			var center: = pile_object_position(p, loc, 1)
			pending.append({"kind": kind, "mode": kind, "p": p, "loc": loc, "card": int(e.card), 
				"before": int(table.piles[p][loc].top), "center": center, "hide": [center], "frames": 8})
			if active.is_empty(): _begin()
		return

	if kind == "lp_set":
		displayed_lp[p] = int(e["value"])
		return
	if kind in ["joey_field_shuffle", "joey_hand_shuffle"]:
		var effect: = e.duplicate(true)
		effect["centers"] = {}
		for i in e["objects"]:
			effect["centers"][i] = hand(p, i, duel.m.u8(DuelMem.pl(p) + DuelMem.P_HAND_N)) if kind == "joey_hand_shuffle" else zone(p, i)
		effect["mode"] = kind
		effect["native_lifetime"] = 32
		effect = BasicEffects.normalize(effect, duel)
		overlays.append({"event": effect, "frame": 0})
		played[kind] = played.get(kind, 0) + 1
		if kind == "joey_field_shuffle":

			for z in e["objects"]:
				if int(z) < 11 and not table.field[p][int(z)].is_empty():
					table.field[p][int(z)]["card"] = duel.f401a70(duel.m.u32(DuelMem.zone(p, int(z))) & 4095)
		else:


			for i in e["objects"]:
				if int(i) < table.hand[p].size():
					table.hand[p][int(i)]["card"] = duel.f401a70(duel.m.u32(duel.f5419b0(p, 11, int(i))) & 4095)
			table.revision += 1
		_render_frame()
		return
	if kind == "card_replace":
		var loc: int = e["loc"]
		var i: int = e["i"]
		if loc < 11:

			var z: = loc + i if loc + i < 11 else loc
			if not table.field[p][z].is_empty(): table.field[p][z]["card"] = e["card"]
		_render_frame()
		return
	if kind == "joey_relocate_appear":
		var effect: = e.duplicate(true)
		effect["mode"] = "special"
		effect["native_lifetime"] = 41
		effect = BasicEffects.normalize(effect, duel)
		overlays.append({"event": effect, "frame": 0})
		played["special"] = played.get("special", 0) + 1
		Audio.play_sfx("%s/voice/internal/reborn.wav" % game)
		_render_frame()
		return
	if kind == "grave_top":


		var pile: Dictionary = table.piles[p][DuelMem.LOC_GRAVE]
		if int(pile["count"]) > 0:
			pile["top"] = int(e.get("card", pile["top"]))
			table.revision += 1
		return
	if kind == "joey_object_place":

		var z: = int(e["zone"])
		var obj: = DuelCardTable.memory_zone(duel, p, z)
		if obj.is_empty():
			obj = {"card": int(e["card"]), "face": bool(e["face"]), "defense": z < 5 and bool(e["defense"]), "owner": p}
		table.place(p, z, 0, obj)
		return
	if kind == "special_summon_place":
		_place_special(e)
		if active.get("kind", "") == "special_summon": active["object_placed"] = true
		return
	if kind == "field_detach":


		_field_detached["%d:%d" % [p, e["zone"]]] = int(e.get("card", -1))
		return
	var d: Dictionary = e.duplicate(true)
	d["mode"] = kind
	d["frames"] = 8
	d["center"] = zone(p, clampi(int(e.get("zone", 0)), 0, 10))
	if kind == "cmd32":
		_attack_player = p
		return
	if kind == "phase" and int(e.get("phase", -1)) == 3: _attack_player = p
	if kind == "phase": _phase_rest = true


	if kind == "phase": _battle_event(kind, e, p)


	if kind == "cmd" and e.get("op", 0) == 233:
		var reaction: = PortraitEffects.normalize(d.merged({"game": game}), duel)
		if not reaction.is_empty():
			pending.append(reaction)
			if active.is_empty(): _begin()
		return
	if kind in ["reaction_destroy", "reaction_flip", "reaction_lp", "reaction_card", "reaction_activation", "phase"] or (kind == "cmd" and e.get("op", 0) in [7, 173, 230]):
		d["game"] = game
		if kind == "phase":

			if _phase_player == p and int(e.get("phase", -1)) == 3:
				d["sound_file"] = "battle_turn"
			if _phase_player >= 0 and _phase_player != p:
				pending.append(PortraitEffects.normalize({"kind": "next_turn", "p": _phase_player, "game": game}, duel))
				if game in ["yugi", "kaiba"]:


					pending.append({"mode": "wait", "frames": 16, "center": Vector2(525, 300)})
			_phase_player = p
		d = PortraitEffects.normalize(d, duel)
		if d.is_empty(): return


		if ((game == "yugi" and d.get("cmd_c5", false)) or (game == "kaiba" and d.get("cmd_72", false))) and d.get("mode", "") == "portrait_native":



			d["native_lifetime"] = 30
			d["frames"] = 1
			d["wait_voice"] = false
		if d.get("mode", "") == "phase_native" and game in ["yugi", "kaiba", "joey"]:





			d["native_lifetime"] = d["frames"]
			d["frames"] = 24 if int(d.get("phase", 0)) == 3 else 16




			if game in ["joey", "kaiba"]: d["frames"] = int(d["frames"]) - 1
		pending.append(d)
		if active.is_empty(): _begin()
		return
	_battle_event(kind, e, p)
	match kind:
		"fusion":
			d["frames"] = SpecialEffects.timings("fusion", d)


			if game == "kaiba" and int(d.get("card", 0)) == 379:
				d["music_once"] = "kaiba/voice/stream/m_ulti.wav"
			if game == "yugi":



				var voices: Array = [[32, "yugi_50"]] if p == 0 else [[16, "yugi_12"], [96, "yugi_13"]]
				d["sounds"] = [[96, "yugi/voice/internal/fusion2.wav"]]
				for v: Array in voices:
					d["sounds"].append([v[0], "yugi/voice/internal/%s.wav" % v[1]])
		"zone_marker":



			if int(e.get("type", 0)) == 2:


				var fkey: = "f:%d:%d:%d" % [p, int(e.get("zone", 0)), int(e.get("value", 0))]
				if not _sacrifice.has(fkey):
					_sacrifice[fkey] = {"kind": "fusion", "counter": 0, "rot": 0, "release": false, 
						"p": p, "loc": int(e.get("zone", 0)), "index": int(e.get("value", 0)), 
						"card": duel.m.u16(duel.f5419b0(p, int(e.get("zone", 0)), int(e.get("value", 0)))) & 4095}
				return
			var key: = "%d:%d" % [p, int(e.get("zone", 0))]
			if not _sacrifice.has(key):
				_sacrifice[key] = _new_sacrifice(p, int(e.get("zone", 0)), duel)
			if int(e.get("type", 0)) == 1:
				pending.append({"mode": "sacrifice_release", "key": key, "frames": 1 << 20, "p": p})
				if active.is_empty(): _begin()
			return
		"zone_marker_clear":

			for key in _sacrifice.keys():
				if not _sacrifice[key]["release"]: _sacrifice.erase(key)
			return
		"draw":
			d["mode"] = "move"
			d["from_pos"] = DuelGeometry.DECK[p]
			d["to_pos"] = hand(p, maxi(0, duel.m.u8(DuelMem.pl(p) + 2) - 1), duel.m.u8(DuelMem.pl(p) + 2))
			d["hidden"] = hidden_hand and p == 1

			d["src"] = [p, DuelMem.LOC_DECK, 0]
			d["dst"] = [p, DuelMem.LOC_HAND, -1]
		"move":
			d["from_pos"] = packed_position(e["from"], duel)
			d["to_pos"] = packed_position(e["to"], duel)
			var src_p: int = e["from"] & 1
			d["p"] = src_p
			d["from_angle"] = (PI if src_p == 1 else 0) + (PI / 2 if (e["from"] & 16384) else 0)
			d["to_angle"] = (PI if (e["to"] & 1) else 0) + (PI / 2 if (e["to"] & 16384) else 0)
			var src_loc: int = (e["from"] >> 1) & 15
			d["hidden"] = hidden_hand and src_p == 1 and src_loc not in [14, 15]
			if src_loc < 11:
				var src_z: int = src_loc + ((e["from"] >> 5) & 511) if src_loc in [0, 5] else src_loc
				if src_z < 11 and (duel.m.u8(DuelMem.zone(src_p, src_z) + 6) & 2): d["hidden"] = false
			if e.has("source_flags"): d["hidden"] = (int(e["source_flags"]) & 2) == 0
			d["src"] = _word_loc(int(e["from"]))
			d["dst"] = _word_loc(int(e["to"]))
			d["dst_face"] = (int(e["to"]) & 32768) != 0
			d["dst_defense"] = int(d["dst"][1]) < 5 and (int(e["to"]) & 16384) != 0
		"hand_to_monster", "hand_to_spell":
			d["mode"] = "move"
			var count: = duel.m.u8(DuelMem.pl(p) + 2)
			var i: int = (e["b"] & 255) >> 4
			d["from_pos"] = hand(p, i, count)
			d["to_pos"] = d["center"]
			d["hidden"] = true
			d["from_size"] = DuelGeometry.HAND_SIZE
			d["to_size"] = SIZE


			d["from_angle"] = PI if p == 1 else 0.0
			d["to_angle"] = (PI if p == 1 else 0.0) + (PI / 2 if kind == "hand_to_monster" and (e["b"] & 512) else 0.0)


			d["src"] = [p, DuelMem.LOC_HAND, i]
			d["dst"] = [p, int(e.get("zone", 0)), 0]
			d["dst_face"] = (e["b"] & 256) != 0
			d["dst_defense"] = kind == "hand_to_monster" and (e["b"] & 512) != 0
			if (e["b"] & 256) == 0:
				pending.append(d.duplicate(true))
				d["mode"] = "set"
				d["frames"] = 22


				var defense: = 1 if kind == "hand_to_monster" and (e["b"] & 512) else 0
				d["flags"] = defense | (((e["b"] >> 8) & 1) << 1)
				d["monster"] = kind == "hand_to_monster"
				d.erase("hide")
		"zone_to_grave", "field_to_hand", "field_to_deck", "field_to_banish", "card_to_banish", "zone_to", "zone_lift":
			d["mode"] = "move"
			d["from_pos"] = d["center"]
			var owner: = (duel.m.u16(DuelMem.MOVING_CARD) >> 12) & 1
			d["to_pos"] = DuelGeometry.GRAVE[owner]
			if kind == "field_to_hand": d["to_pos"] = hand(owner, duel.m.u8(DuelMem.pl(owner) + 2), duel.m.u8(DuelMem.pl(owner) + 2) + 1)
			if kind == "field_to_deck": d["to_pos"] = DuelGeometry.DECK[owner]
			if kind.contains("banish"): d["to_pos"] = DuelGeometry.location(p, 15)
			if kind == "zone_to" and e.get("b", 0) != 0: d["to_pos"] = DuelGeometry.location(p, 15)
			if kind == "zone_lift":
				var target_p: int = e["b"] & 1
				var target_z: int = e["b"] >> 8
				if target_z < 11: d["to_pos"] = zone(target_p, target_z)
				elif target_z == 13: d["to_pos"] = DuelGeometry.DECK[target_p]
				elif target_z == 14: d["to_pos"] = DuelGeometry.GRAVE[target_p]
				else: d["to_pos"] = DuelGeometry.location(target_p, target_z)
			d["hidden"] = hidden_hand and p == 1 and (duel.m.u8(DuelMem.MOVING_CARD + 6) & 2) == 0
			d["src"] = [p, int(e.get("zone", 0)), 0]
			var dst_p: = owner
			var dst_loc: = DuelMem.LOC_GRAVE
			if kind == "field_to_hand":
				dst_p = owner
				dst_loc = DuelMem.LOC_HAND
			elif kind == "field_to_deck":
				dst_p = owner
				dst_loc = DuelMem.LOC_DECK
			elif kind.contains("banish") or (kind == "zone_to" and e.get("b", 0) != 0):
				dst_p = p
				dst_loc = DuelMem.LOC_BANISH
			elif kind == "zone_lift":
				dst_p = e["b"] & 1
				dst_loc = (e["b"] >> 8) & 255
			d["dst"] = [dst_p, dst_loc, -1 if dst_loc == DuelMem.LOC_HAND else 0]
			if kind == "card_to_banish":
				d["from_pos"] = DuelGeometry.location(p, 0, int(e.get("c", 0)))
				d["src"] = [p, 0, int(e.get("c", 0))]
			if game in ["kaiba", "joey"] and (kind.contains("banish") or (kind == "zone_to" and e.get("b", 0) != 0)):
				d["mode"] = "exclusion"
				d["center"] = d["from_pos"]
				d["sound_file"] = "ignore"
				if kind == "field_to_banish": d["hidden"] = (int(e.get("flags", 0)) & 2) == 0
		"zone_swap":
			d["from_pos"] = zone(e["a"] & 1, e["a"] >> 8)
			d["to_pos"] = zone(e["b"] & 1, e["b"] >> 8)
			d["cards"] = []
			for packed in [e["a"], e["b"]]:
				var at: = DuelMem.zone(packed & 1, packed >> 8)
				d["cards"].append({"id": duel.cards.id_of(duel.m.u16(at) & 4095), "flags": duel.m.u8(at + 6), "p": packed & 1})
			d["hide"] = [d["from_pos"], d["to_pos"]]
		"cmd84":
			d["mode"] = "move"



			d["from_pos"] = packed_position(((e["a"] >> 8) & 15) * 2 | (e["a"] & 1), duel)
			d["to_pos"] = packed_position(((e["b"] >> 8) & 15) * 2 | (e["b"] & 1), duel)
			d["hide"] = []
			d["frames"] = 24
		"zone_counter":
			var flags: = duel.m.u16(DuelMem.zone(p, e["zone"]) + 6)
			d["value"] = (flags >> 2) & 15 if e.get("counter_type", 3) == 3 else (flags >> 6) & 7


			d["frames"] = 32
		"flip", "change_position":
			var at: = DuelMem.zone(p, e["zone"])
			d["card"] = duel.cards.id_of(duel.m.u16(at) & 4095)
			d["flags"] = duel.m.u8(at + 6)
			d["hide"] = [d["center"]]
			d["frames"] = 8
			if game == "yugi":
				var requested: int = int(e.get("flags", d["flags"])) & 3
				d["native_target_flags"] = (requested ^ 2) if kind == "flip" else ((requested ^ 1) | (2 if int(e.get("b", 0)) != 0 else 0))
		"shuffle":

			d["frames"] = 41
			d["center"] = Vector2(525, 300)
		"hand_shuffle":
			d["frames"] = 33
			d["center"] = hand(p, 0, 1)
		"set", "summon", "special":

			if e.get("native_object_pending", false): table.awaiting[p][int(e.get("zone", 0))] = int(e.get("card", 0))
		"monster_appear", "special_summon", "token":
			d["mode"] = "summon" if kind != "special_summon" else "special"
			d["frames"] = 33
		"destroy_effect":
			if e.get("native_pile_destroy", false):
				d["center"] = packed_position((int(e.loc) << 1) | (int(e.slot) << 5) | p, duel)
				if int(e.loc) == 11: d["hand_slot"] = int(e.slot)
			d["frames"] = 26
		"card_effect":
			d["frames"] = 33
			var index: = duel.cards.index_of(e["card"])
			d["monster"] = duel.cards.type_of(index) < 21
			d["center"] = Vector2(525, 300)
		"zone_move":
			d["mode"] = "move"
			var a: int = e.get("from", (int(e.get("zone", 0)) << 8) | p)
			var owner: = (duel.m.u16(DuelMem.MOVING_CARD) >> 12) & 1
			var b: int = e.get("to", (14 << 8) | owner)
			d["from_pos"] = zone(a & 1, (a >> 8) & 255)
			d["to_pos"] = DuelGeometry.location(b & 1, (b >> 8) & 255)
			d["hidden"] = (int(e.get("source_flags", duel.m.u8(DuelMem.zone(a & 1, (a >> 8) & 255) + 6))) & 2) == 0
			d["src"] = [a & 1, (a >> 8) & 255, 0]
			d["dst"] = [b & 1, (b >> 8) & 255, -1 if ((b >> 8) & 255) == DuelMem.LOC_HAND else 0]
		"lp_total":
			d["frames"] = int(e.get("count_delay", 32)) + lp_ticks(absi(e["to"] - e["from"]))
			d["center"] = Vector2(110, 36 if p == 1 else 540)
		"cmd7a":
			d["mode"] = "explosion"
		"cmd34":
			d["p"] = _attack_player if _attack_player >= 0 else p
			d["mode"] = "attack"
			d["args"] = [e["a"], 5, 2 - p]
		"cmd11":
			d["mode"] = "field_change"
			d["game"] = game

			if int(e.get("a", -1)) != _field_value:
				d["sound_file"] = "scene_change"
			_field_value = int(e.get("a", -1))
		"highlight_card":

			var index: = duel.cards.index_of(int(e.get("card", 0)))
			var subs: Array = []
			for q in 2:
				if not e.get("both", 0) and q != p: continue
				for z in 11:
					var at: = DuelMem.zone(q, z)
					if (duel.m.u16(at) & 4095) != index or (duel.m.u8(at + 6) & 2) == 0 or (duel.m.u8(at + 144) & 1) != 0:
						continue
					var loc: = 0 if z < 5 else (5 if z < 10 else 10)
					subs.append(BasicEffects.normalize({"kind": "card_effect", "mode": "card_effect", "p": q, "card": int(e.get("card", 0)), "loc": loc, "c": z - loc if loc < 10 else 0, "center": zone(q, z)}, duel))
			if subs.is_empty(): return
			d["mode"] = "multi"
			d["events"] = subs
			d["frames"] = 0
			for sub: Dictionary in subs:
				d["frames"] = maxi(d["frames"], int(sub.get("frames", 17)))
		"voice", "sound":





			var file: = str(e.get("native_sound_file", voice_file(int(e.get("id", 0)))))
			if Audio.voice_disabled("%s/voice/internal/%s.wav" % [game, file]): return
			if kind == "sound" and e.has("native_sound_file"):
				if file != "": Audio.play_sfx("%s/voice/internal/%s.wav" % [game, file])
				return
			if file == "": return
			d["mode"] = "voice"
			d["sound_file"] = file
			d["wait_voice"] = kind == "voice"



			d["frames"] = PortraitEffects.voice_frames(game, file) if kind == "voice" else 1
		"bgm", "music_by_lp":

			var mode: = Game.duel_mode if duel.game_mode == 0 else duel.game_mode
			if e.has("native_music_mode"): mode = int(e["native_music_mode"])
			if duel.tutorial_interactive: mode = 6
			d["mode"] = "music"
			d["music"] = preload("res://scenes/duel/duel_music.gd").path(game, mode, [duel.m.u16(DuelMem.pl(0)), duel.m.u16(DuelMem.pl(1))])



			var once_waiting: bool = active.get("music_once", "") != "" or pending.any( func(x): return x.get("music_once", "") != "")
			if kind == "music_by_lp" and (game == "yugi" or e.has("native_music_mode")) and not once_waiting:

				if _restore_music == "": Audio.play_music(d["music"])
				played["music"] = played.get("music", 0) + 1
				return
			d["frames"] = 1
		"chain_disable":


			d["frames"] = 24
		"destiny_board":
			d["center"] = Vector2(400, 300)
			if game == "kaiba":


				d["sounds"] = []
				for card in e.get("cards", []):
					d["sounds"].append([0, "kaiba/voice/internal/uija_all.wav"])
		"cmd":
			var args: Array = e["args"]
			match e["op"]:
				8:
					if game in ["yugi", "kaiba"]:



						var bp: int = int(args[0]) & 1
						var bloc: int = int(args[1]) & 255
						var bz: int = bloc + (int(args[1]) >> 8) if bloc in [0, 5] else bloc
						if bz > 10 or table.field[bp][bz].is_empty(): return
						d["mode"] = "card_blink"
						d["p"] = bp
						d["zone"] = bz
						d["frames"] = 16
						d["center"] = zone(bp, bz)
					else:

						if (int(args[2]) & 1) == 0: return
						var slot: = (int(args[1]) & 255) + (int(args[1]) >> 8)
						if slot >= 10: return
						d["mode"] = "zone_marker_joey"
						d["center"] = zone(int(args[0]) & 1, slot)
						d["frames"] = 15
				229:
					if game != "kaiba": return

					d["mode"] = "destiny_letter"
					d["letter"] = int(args[0]) % 5
					d["source_pos"] = zone(p, 5 + int(args[1]) % 5)
					d["sound_file"] = "uija"
					d["frames"] = 98
				51:


					if e.get("native_battle", false) or game in ["yugi", "kaiba"]:
						d["native_attack_counter"] = clampi(int(_battle["counter"]), 0, 128)
					d["p"] = _attack_player if _attack_player >= 0 else p
					d["mode"] = "attack"
					d["from_pos"] = zone(p, args[0])
					var target_player: = int(args[2]) - 1 if args[2] > 0 else 1 - p
					d["to_pos"] = zone(target_player & 1, args[1]) if args[1] < 5 else Vector2(525, 90 if p == 0 else 510)
					d["frames"] = 32
				49:
					d["mode"] = "battle_result"
				20:
					d["mode"] = "banner"
					d["asset"] = "duel_start_?"
					d["frames"] = 64
				4:
					d["mode"] = "banner"
					d["asset"] = ["duel_win_?", "duel_lose_?", "duel_draw_?"][clampi(args[0], 0, 2)]
					d["frames"] = 64
				10:


					if _chain.has(args[1]): return
					d["mode"] = "chain"
					d["number"] = args[1]
					d["location"] = int(args[0]) & 15
					d["counter"] = 0
					d["released"] = false
					_chain[args[1]] = d
					Audio.play_sfx("%s/voice/internal/chain.wav" % game)
					_render_frame()
					return
				90:



					for key in _sacrifice:
						var m: Dictionary = _sacrifice[key]
						var here: bool = int(m["loc"]) + int(m["index"]) == int(args[0]) + int(args[1])
						if m.get("kind", "") == "fusion" and int(m["p"]) == p and here:
							m["release"] = true
					d = {"mode": "marker_wait", "kind": "cmd", "p": p, "frames": 2147483647}
				11:
					var number: int = args[1]

					if number == 0:
						for n in _chain:
							if _chain[n]["p"] == p and _chain[n]["location"] == args[0]:
								number = n
								break
					if not _chain.has(number): return


					_chain[number]["released"] = true
					d = {"mode": "chain_wait", "kind": "cmd", "p": p, "frames": 2147483647}
				224, 225, 226, 227, 228:
					d["mode"] = "coin" if e["op"] < 226 else "dice"
					d["result"] = args[0]
					d["frames"] = 90
				232:
					return
				111:
					d["mode"] = "summon"
					d["card"] = args[0]
					d["center"] = packed_position((int(args[1]) << 1) | p, duel)
					d["frames"] = 33
				115:
					d["mode"] = "card_effect"
					d["card"] = args[0]
					d["monster"] = duel.cards.type_of(duel.cards.index_of(args[0])) < 21
					d["frames"] = 33
				5:
					d["mode"] = "exodia"
					d["frames"] = 180
					if game in ["yugi", "kaiba", "joey"]:



						d["sounds"] = [[79, "%s/voice/internal/exodia_b.wav" % game], [127, "%s/voice/internal/exodia_c.wav" % game], 
							[143, "%s/voice/internal/exodia_d.wav" % game], [209, "%s/voice/internal/exodia_e.wav" % game]]

						if game == "joey":
							for piece in 5: d["sounds"].append([piece * 16, "joey/voice/internal/exodia_a%d.wav" % (piece + 1)])
						if game == "yugi": pending.append(_exodia_hand(p, duel))
				_:
					return
			if d["mode"] not in ["summon", "special", "chain", "zone_marker_joey"]: d["center"] = Vector2(525, 300)
		_:
			return
	if d["mode"] == "move":


		if int(d.get("card", 0)) == 65535 and not d.has("src"): return
		var source: Vector2 = d["from_pos"]
		var target: Vector2 = d["to_pos"]
		for owner in 2:
			if target == DuelGeometry.GRAVE[owner]: d["to_angle"] = PI if owner == 1 else 0.0
		d["from_size"] = DuelGeometry.HAND_SIZE if source.y > 525 or source.y < 75 else SIZE
		d["to_size"] = DuelGeometry.HAND_SIZE if target.y > 525 or target.y < 75 else SIZE
		if d.get("instant", false):


			d["from_pos"] = target
			d["from_size"] = d["to_size"]
			if d.has("to_angle"): d["from_angle"] = d["to_angle"]
			d["frames"] = 1
	if d["mode"] == "field_change": d = FieldEffects.normalize(d, duel)
	d["game"] = game
	d = BasicEffects.normalize(d, duel)

	if d.get("native_base_visible", false): d["hide"] = []
	if d["mode"] == "card_effect" and int(d.get("loc", -1)) < 11:
		var loc: int = d.get("loc", 0)
		var z: int = loc + int(d.get("c", 0)) if loc in [0, 5] else loc


		var obj: Dictionary = table.field[p][mini(z, 10)]
		if _field_detached.has("%d:%d" % [p, z]) and not obj.is_empty() and int(obj["card"]) == int(d["card"]):
			var flags: = int(obj["defense"]) | (int(obj["face"]) << 1)
			d["flags"] = flags
			d["center"] = zone(p, z)
			d["large_activation"] = false
			d["card_size"] = SIZE
			d["effect_size"] = Vector2(SIZE.y, SIZE.x) if flags & 1 else SIZE
			d["hide"] = [d["center"]]
			d["frames"] = 17
	if d["mode"] == "card_effect" and int(d.get("loc", -1)) == 11 and not d.get("large_activation", true):
		var count: = duel.m.u8(DuelMem.pl(p) + 2)
		d["center"] = hand(p, int(d["hand_slot"]), count)
		d["hide"] = [d["center"]]
	if int(d.get("frames", 0)) <= 0: return
	d["game"] = game
	d = SpecialEffects.normalize(d, duel)
	if d["mode"] == "destroy_effect":
		d["native_lifetime"] = 16
		d["frames"] = 4
	elif d["mode"] == "explosion" and d.get("kind", "") == "cmd7a":



		d["native_lifetime"] = d["frames"]
		d["frames"] = 1
	if game in ["yugi", "kaiba"] and kind == "draw":


		pending.append({"mode": "wait", "frames": 1, "center": Vector2.ZERO})
	pending.append(d)
	if active.is_empty(): _begin()







func _exodia_hand(p: int, duel: Duel) -> Dictionary:
	const PIECES: = [20, 18, 16, 17, 19]
	var q: = DuelMem.pl(p) - DuelMem.pl(0)
	var count: = duel.m.u8(DuelMem.pl(p) + 2)
	var ghosts: Array = []
	for k in PIECES.size():
		var wanted: = duel.cards.index_of(PIECES[k])
		for i in count:
			if (duel.m.u16(10559416 + q + i * 4) & 4095) == wanted:
				ghosts.append({"start": 16 * k, "slot": i, "card": PIECES[k]})
				break
	var frames: = 64 + 33
	var d: = {"kind": "cmd", "mode": "exodia_hand", "p": p, "ghosts": ghosts, "count": count, 
		"center": Vector2(525, 300)}
	if p == 1:
		d["sound_file"] = "yugi_65"
		frames = maxi(frames, PortraitEffects.voice_frames(game, "yugi_65"))
	d["frames"] = frames
	return d


func _render_exodia_hand(frame: int) -> void :
	var p: int = active["p"]
	for g: Dictionary in active["ghosts"]:
		var t: = frame - int(g["start"])
		if t < 0 or t >= 31:
			continue
		var c: = (t + 1) * 8
		var pos: = hand(p, int(g["slot"]), int(active["count"])) + Vector2(0, c / 4 if p == 1 else - c / 4)
		var sprite: = _card(int(g["card"]), pos, p == 0, DuelGeometry.HAND_SIZE)
		if sprite != null:
			sprite.modulate.a = (255 - c) / 255.0


static func lp_ticks(amount: int) -> int:
	return amount / 100 + (amount % 100) / 10 + amount % 10



func hides(pos: Vector2) -> bool:
	for overlay: Dictionary in overlays:
		if _event_hides(overlay["event"], pos): return true
	if active.get("mode", "") == "battle_result":
		var shake_frame: = frame - (32 if active.get("reflection", false) else 0)
		if shake_frame >= 0 and shake_frame < 16:
			for card in active.get("shake_cards", []):
				if pos.distance_to(card["pos"]) < 1: return true
	if active.get("mode", "") == "hand_shuffle" and pos.x >= 230:
		if (active.get("p", 0) == 0 and pos.y >= 527) or (active.get("p", 0) == 1 and pos.y <= 73): return true
	return _event_hides(active, pos)

func _event_hides(event: Dictionary, pos: Vector2) -> bool:
	if event.has("hand_slot"):
		var p: int = event.get("p", 0)
		if pos.distance_to(hand(p, int(event["hand_slot"]), table.hand[p].size())) < 1: return true
	if event.get("mode", "") == "multi":
		for sub: Dictionary in event.get("events", []):
			if _event_hides(sub, pos): return true
	for at in event.get("hide", []):
		if pos.distance_to(at) < 1: return true
	return false


func _battle_event(kind: String, e: Dictionary, p: int) -> void :
	match kind:
		"battle_stop":
			_battle["state"] = 0
			_battle["zone"] = -1
		"phase":
			if int(e.get("phase", -1)) == 3:
				_battle = {"state": 1, "counter": 0, "p": p, "zone": -1}
			elif _battle["state"] != 0 and _phase_was_battle:
				_battle["state"] = 0
			_phase_was_battle = int(e.get("phase", -1)) == 3
		"battle_cursor":
			if int(_battle["zone"]) < 0:
				_battle["counter"] = 0
			_battle["state"] = 2
			_battle["zone"] = int(e.get("zone", 0))
		"battle_aim":
			_battle["state"] = 3
		"cmd34":

			_battle["state"] = 4
			_battle["zone"] = int(e.get("a", 0))
		"cmd":
			match int(e.get("op", 0)):
				51, 52:
					_battle["state"] = 4
					_battle["zone"] = int(e["args"][0])
				86:
					_battle["state"] = 1
					_battle["counter"] = 0
					_battle["zone"] = -1
				49:
					_battle["state"] = 6


var _phase_was_battle: = false

var _lp_number: = {}






var _shade_on: = false

var end_banner: = ""
var _shade_c: = 0

var _shade_draw_c: = 0
var _start_banner_last_draw: = false

var _start_banner_shade: = false
var _start_shade_material: = ShaderMaterial.new()

var _shade_shown: = [0, 0]
var _shade_shown_tick: = -1


func _tick_shade() -> void :
	_shade_draw_c = _shade_c
	if _shade_on:
		if _shade_c < 256: _shade_c = mini(256, _shade_c + (16 if _shade_c == 0 else 32))
	elif _shade_c > 0:
		_shade_c = maxi(0, _shade_c - (16 if _shade_c == 256 else 32))


func _shade_moving() -> bool:
	return _shade_c != (256 if _shade_on else 0)



func _tick_battle() -> void :
	if _battle["state"] == 3 and _battle["counter"] < 128:
		_battle["counter"] += 16





func _render_battle() -> void :
	var st: int = _battle["state"]
	if st == 0 or _duel_ref == null:
		return
	var p: int = _battle["p"]
	for i in 5:
		if (_duel_ref.m.u16(DuelMem.zone(p, i)) & 4095) == 0:
			continue
		if st >= 3 and st <= 5 and i == int(_battle["zone"]):
			continue
		if hides(zone(p, i)):
			continue
		if _duel_ref.f571810(p, i, 1) != 0:
			BasicEffects._asset(self, "atk_icon", zone(p, i), 65536, 160, p << 8)
	if st == 3 and int(_battle["zone"]) >= 0:
		var at: = zone(p, int(_battle["zone"]))
		var dir: = pointer - at
		var angle: = int(atan2(dir.x, - dir.y) * 256.0 / PI)
		BasicEffects._asset(self, "atk_icon", at, 65536, 256, (angle * mini(int(_battle["counter"]), 128)) / 128)



func _new_sacrifice(p: int, z: int, duel: Duel) -> Dictionary:
	var center: = zone(p, z)
	var points: Array[Vector2] = []
	for index in 8:
		var radius: int = (PortraitEffects.visual_rand(duel) & 31) + 16
		points.append(center + Vector2((DuelVisualMath.cos_fx(index * 64) * radius) >> 16, 
			(DuelVisualMath.cos_fx(index * 64 - 128) * radius) >> 16))
	var defense: = z < 5 and (duel.m.u8(DuelMem.zone(p, z) + 6) & 1) != 0
	return {"counter": 0, "rot": 0, "release": false, "center": center, "defense": defense, "points": points}




func _tick_sacrifice() -> void :
	for key in _sacrifice.keys():
		var s: Dictionary = _sacrifice[key]
		if s["release"] or s["counter"] <= 127:
			s["counter"] += 8
		if s["counter"] == 136 and s.get("kind", "") != "fusion":
			Audio.play_sfx("%s/voice/internal/ikenie.wav" % game)

		if s["counter"] >= (384 if s.get("kind", "") == "fusion" else 385):
			_sacrifice.erase(key)




func _render_fusion_mark(s: Dictionary, duel: Duel) -> void :
	var p: int = s["p"]
	var loc: int = s["loc"]
	var index: int = s["index"]
	if (duel.m.u16(duel.f5419b0(p, loc, index)) & 4095) != s["card"]:
		return
	var pos: Vector2
	if loc == 11:
		var count: = duel.m.u8(DuelMem.pl(p) + 2)
		pos = hand_positions.get(p * 256 + index, DuelGeometry.hand(p, index, count))
	elif loc == 0 or loc == 5:
		pos = zone(p, loc + index)
	else:
		pos = DuelGeometry.location(p, loc, index)
	var c: int = s["counter"]
	var after: = c - 128
	var scale: = 65536
	var alpha: = 160
	if after < 0:
		var wave: = DuelVisualMath.cos_fx(after)
		s["rot"] += (wave << 2) >> 16
		scale = c << 9
		alpha = (wave * 160) >> 16
	elif after == 0:
		s["rot"] += 4
	else:
		s["rot"] += ((DuelVisualMath.cos_fx(DuelVisualMath.trunc_div(after, 2) - 128) << 2) >> 16) + 4
		scale = 65536 if after < 128 else after * 512
		alpha = (DuelVisualMath.cos_fx(DuelVisualMath.trunc_div(after, 2)) * 176) >> 16
	BasicEffects._asset(self, "fusion_mark", pos, scale, alpha, - int(s["rot"]))



func _render_sacrifice(s: Dictionary) -> void :
	var c: int = s["counter"]
	var center: Vector2 = s["center"]
	var def_bit: = 1 if s["defense"] else 0
	var after: = c - 128
	if after > 0:
		var alpha: = mini(DuelVisualMath.cos_fx(c - 256) >> 8, 255)
		var angle: = def_bit << 7
		var scale: = 65536
		if after >= 128:
			scale = (384 - after) * 256
			angle = (def_bit - 3) * 128 + after * 3
			BasicEffects._asset(self, "card_pika_h", center, scale, alpha / 2, angle - DuelVisualMath.trunc_div(c - 256, 2))
		BasicEffects._asset(self, "card_pika_h", center, scale, alpha, angle)
	var set_scale: = 65536
	var set_alpha: = 128
	if after < 0:
		var wave: = DuelVisualMath.cos_fx(after)
		s["rot"] += (wave << 2) >> 16
		set_scale = c << 9
		set_alpha = (wave << 7) >> 16
	elif after == 0:
		s["rot"] += 4
	else:
		s["rot"] += ((DuelVisualMath.cos_fx(DuelVisualMath.trunc_div(after, 2) - 128) << 2) >> 16) + 4
		set_scale = 65536 if after < 128 else after * 512
		set_alpha = (DuelVisualMath.cos_fx(DuelVisualMath.trunc_div(after, 2)) * 176) >> 16
	BasicEffects._asset(self, "eff_set_y", center, set_scale, set_alpha, - int(s["rot"]))
	if after > 0:
		var star_alpha: = mini(DuelVisualMath.cos_fx(c - 256) >> 8, 255)
		var e: = after
		for point: Vector2 in s["points"]:
			if e >= 0:
				var t: = DuelVisualMath.trunc_div(e, 8)
				BasicEffects._asset(self, "eff_star%d_y" % (t & 1), point - Vector2(0, DuelVisualMath.trunc_div(t * t, 16)), 65536, star_alpha)
			e -= 16


func advance(delta: float) -> void :
	_visual_clock += NativeClock.ticks(maxf(delta, 0))
	var elapsed: = int(_visual_clock)
	if elapsed > 0: _start_banner_last_draw = false
	_visual_clock -= elapsed
	visual_tick += elapsed
	var field_tick: = visual_tick - elapsed
	_clock += NativeClock.ticks(maxf(delta, 0))
	while _clock >= 1 and ( not active.is_empty() or not pending.is_empty() or not overlays.is_empty() or not _sacrifice.is_empty() or _battle["state"] != 0 or _shade_moving() or _chains_busy()):
		_clock -= 1
		if field_tick < visual_tick:
			field_tick += 1
			if native_field_tick.is_valid(): native_field_tick.call(field_tick)
		_tick_sacrifice()
		_tick_battle()
		var start_shade_moving: = _start_banner_shade and _shade_moving()


		var shade_after_object: = _start_banner_shade and not start_shade_moving
		if not shade_after_object: _tick_shade()
		if _start_banner_shade and not _shade_on and _shade_c == 0:
			_start_banner_shade = false
			_start_banner_last_draw = true
		if active.get("mode", "") == "sacrifice_release":

			var mark: Dictionary = _sacrifice.get(active["key"], {})
			if mark.is_empty() or (game in ["yugi", "kaiba"] and int(mark["counter"]) >= 248):
				active["frames"] = frame
		_tick_chains()
		if active.get("mode", "") == "chain_wait" and not _chains_busy():
			active["frames"] = frame
		if active.get("mode", "") == "marker_wait" and not _markers_busy():
			active["frames"] = frame
		for i in range(overlays.size() - 1, -1, -1):
			overlays[i]["frame"] += 1
			if overlays[i]["frame"] >= overlays[i]["event"]["native_lifetime"]: overlays.remove_at(i)
		if active.is_empty(): continue
		if start_shade_moving: continue
		frame += 1

		if active.get("mode", "") == "exodia": SpecialEffects.exodia_particles(active, frame)
		if active.get("mode", "") == "joey_summon": PortraitEffects.tick_joey_summon(active)

		if active.get("mode", "") == "banner" and int(active.get("op", 0)) == 20 and frame * 8 > 319:
			_shade_on = false
		if shade_after_object: _tick_shade()
		if active.get("mode", "") == "lp_total" and frame > int(active.get("count_delay", 32)):
			var p: int = active["p"]
			var left: = int(active["remaining_amount"])
			var step: = 100 if absi(left) >= 100 else 10 if absi(left) >= 10 else 1
			var change: = mini(step, absi(left)) * signi(left)
			active["remaining_amount"] = left - change
			displayed_lp[p] = maxi(0, int(displayed_lp[p]) + change)
		if _active_finished():
			_finish_objects()

			if active.get("kind", "") == "cmd84":
				Audio.play_sfx("%s/voice/internal/equip.wav" % game)
			if active.has("native_lifetime"):
				overlays.append({"event": active.duplicate(true), "frame": frame})
			_finish_music()
			if active.get("mode", "") == "joey_summon":
				var exit: = active.duplicate()
				exit["mode"] = "joey_summon_exit"
				exit["frames"] = 9
				for key in ["sound", "music_once"]: exit.erase(key)
				pending.push_front(exit)

			if active.get("mode", "") == "banner" and int(active.get("op", 0)) == 4:
				end_banner = String(active.get("asset", ""))
			active.clear()
			_clear()
			_begin()
	if active.is_empty() and pending.is_empty() and overlays.is_empty() and _sacrifice.is_empty() and _battle["state"] == 0 and not _shade_moving(): _clock = 0

	while field_tick < visual_tick:
		field_tick += 1
		if native_field_tick.is_valid(): native_field_tick.call(field_tick)
	follow_memory()
	_render_frame()




func follow_memory() -> void :
	if _duel_ref == null or not active.is_empty() or not pending.is_empty(): return
	var rest: = at_rest or _phase_rest

	for key in _field_detached.keys():
		var parts: PackedStringArray = String(key).split(":")
		var index: = _duel_ref.m.u16(DuelMem.zone(int(parts[0]), mini(int(parts[1]), 10))) & 4095


		if index != 0 and _duel_ref.cards.id_of(index) != int(_field_detached[key]): _field_detached.erase(key)
	table.follow_memory(_duel_ref, rest, _field_detached)
	if rest: _phase_rest = false



func _active_finished() -> bool:

	if game in ["yugi", "kaiba", "joey"] and active.get("mode", "") == "banner" and int(active.get("op", 0)) == 20: return frame >= 40
	if active.get("mode", "") == "joey_summon": return int(active["counter"]) > 65631
	if active.has("native_turn"):
		DuelCardTable.field_turn_at(active.native_turn, frame)
		return not DuelCardTable.field_turn_busy(active.native_turn)
	if active.get("wait_voice", false):
		var path: String = active.get("sound", "%s/voice/internal/%s.wav" % [game, active.get("sound_file", "")])
		if active.get("mode", "") == "portrait_native":
			if frame < 33: return false
			if active.has("sound_after"):
				if not active.get("sound_after_played", false): return false
				path = active["sound_after"]
		return Audio.sfx_finished(path)
	return frame >= active.get("frames", 0)






func _shown_face(p: int, loc: int, obj: Dictionary) -> bool:
	if loc == DuelMem.LOC_HAND: return not (hidden_hand and p == 1)
	if loc in [DuelMem.LOC_DECK, DuelMem.LOC_FUSION]: return false
	if loc in [DuelMem.LOC_GRAVE, DuelMem.LOC_BANISH]: return true
	return bool(obj.get("face", true))


static func _word_loc(word: int) -> Array:
	return [word & 1, (word >> 1) & 15, (word >> 5) & 511]




func _begin_objects() -> void :
	if _duel_ref == null: return
	var mode: String = active.get("mode", "")
	if mode in ["move", "exclusion"] and active.has("src"):
		var src: Array = active["src"]
		var dst: Array = active["dst"]


		if src[1] in [12, 13, 14]: active["from_pos"] = pile_object_position(src[0], src[1], src[2])
		if dst[1] in [12, 13, 14]: active["to_pos"] = pile_object_position(dst[0], dst[1], dst[2])
		if active.get("instant", false): active["from_pos"] = active["to_pos"]
		_field_detached.erase("%d:%d" % [src[0], src[1] + (src[2] if src[1] in [0, 5] else 0)])
		var obj: = table.take(_duel_ref, src[0], src[1], src[2])
		if obj.is_empty() or int(obj.get("card", -1)) < 0:
			if int(active.get("card", -1)) in [-1, 65535]:

				active["frames"] = 0
				return
			obj = {"card": int(active["card"]), "face": not active.get("hidden", false), "defense": false, "owner": src[0]}

		if src[1] in [DuelMem.LOC_DECK, DuelMem.LOC_FUSION] and not int(active.get("card", -1)) in [-1, 65535]:
			obj["card"] = int(active["card"])
		active["card"] = int(obj["card"])
		var dst_loc: int = dst[1]
		if dst_loc in DuelCardTable.PILES and int(obj["card"]) >= 1920 and int(obj["card"]) < 2000:

			active["frames"] = 0
			return
		var face_to: bool


		if active.has("dst_face") and dst[1] < 11: face_to = active["dst_face"]
		elif dst_loc in [DuelMem.LOC_GRAVE, DuelMem.LOC_BANISH, DuelMem.LOC_HAND]: face_to = true
		elif dst_loc in [DuelMem.LOC_DECK, DuelMem.LOC_FUSION]: face_to = false
		else: face_to = bool(obj.get("face", true))
		var defense: bool = active.get("dst_defense", dst_loc < 5 and bool(obj.get("defense", false)))
		var placed: = {"card": int(obj["card"]), "face": face_to, "defense": defense, "owner": obj.get("owner", src[0]), "moving": true}
		active["face_from"] = _shown_face(src[0], src[1], obj)
		active["face_to"] = _shown_face(dst[0], dst_loc, placed)
		if active.get("instant", false): active["face_from"] = active["face_to"]
		active["placed"] = placed
		table.place(dst[0], dst_loc, dst[2], placed)
	elif mode in ["flip", "change_position"]:
		var obj: Dictionary = table.field[active["p"]][clampi(int(active.get("zone", 0)), 0, 10)]
		if not obj.is_empty():
			active["card"] = int(obj["card"])
			active["flags"] = int(obj["defense"]) | (int(obj["face"]) << 1)
			if active.has("native_target_flags"):
				var turn: = DuelCardTable.field_turn(int(active.flags), int(active.native_target_flags), int(active.p))
				active["native_turn"] = turn
				obj["native_turn"] = turn
				var estimate: Dictionary = turn.duplicate()
				while DuelCardTable.field_turn_busy(estimate): DuelCardTable.field_turn_tick(estimate)
				active["frames"] = int(estimate.tick)
			obj["moving"] = true
			active["placed"] = obj



func _finish_objects() -> void :
	if _duel_ref == null: return
	var mode: String = active.get("mode", "")
	var placed: Dictionary = active.get("placed", {})
	placed.erase("moving")
	if mode == "pile_top":
		table.piles[active.p][active.loc]["top"] = int(active.card)
		table.revision += 1
	elif mode in ["move", "exclusion"] and active.has("dst"):
		var dst: Array = active["dst"]
		if dst[1] in DuelCardTable.PILES:
			table.land(dst[0], dst[1], dst[1] != DuelMem.LOC_DECK or int(dst[2]) == 0)
	elif active.has("native_turn") and not placed.is_empty():
		var flags: int = int(active.native_turn.target)
		placed["face"] = (flags & 2) != 0
		placed["defense"] = (flags & 1) != 0
		placed.erase("native_turn")
	elif mode == "flip" and not placed.is_empty():
		placed["face"] = not bool(placed["face"])
	elif mode == "change_position" and not placed.is_empty():
		placed["defense"] = not bool(placed["defense"])
		if active.get("b", 0) != 0: placed["face"] = true
	elif mode == "zone_swap":
		var a: int = active["a"]
		var b: int = active["b"]
		var za: = mini((a >> 8) & 255, 10)
		var zb: = mini((b >> 8) & 255, 10)
		var tmp: Dictionary = table.field[a & 1][za]
		table.field[a & 1][za] = table.field[b & 1][zb]
		table.field[b & 1][zb] = tmp
	elif mode == "special" and active.get("kind", "") == "special_summon" and not active.get("object_placed", false):
		_place_special(active)

	elif mode == "summon" and active.get("kind", "") in ["token", "monster_appear"]:

		var z: = clampi(int(active.get("zone", 0)), 0, 10)
		var face: = true
		var defense: = false
		if active.get("kind", "") == "token":
			face = int(active.get("face", 1)) != 0
			defense = int(active.get("pos", 0)) != 0
		else:
			face = (int(active.get("a", 0)) & 256) != 0
			defense = (int(active.get("a", 0)) & 512) != 0
		table.field[active["p"]][z] = {"card": int(active.get("card", 0)), "face": face, "defense": defense, "owner": active["p"]}


func _place_special(event: Dictionary) -> void :

	var a: int = event.get("a", 0)
	var obj: = table.take(_duel_ref, event["p"], a & 15, (a & 255) >> 4)

	obj = {"card": int(event.get("card", obj.get("card", 0))), "face": (a & 256) != 0, 
		"defense": (a & 512) != 0, "owner": int(obj.get("owner", event["p"]))}
	table.place(event["p"], (a >> 12) & 15, 0, obj)


func _begin() -> void :
	if pending.is_empty(): return
	active = pending.pop_front()
	frame = 0
	_begin_objects()
	if active["mode"] == "sacrifice_release":
		if _sacrifice.has(active["key"]): _sacrifice[active["key"]]["release"] = true
	var mode: String = active["mode"]



	if game == "joey" and mode == "move" and active.get("native_silent", false) and not active.get("instant", false):
		frame = 1
	if mode == "joey_summon" and DisplayServer.get_name() != "headless":
		var snapshot: Texture2D = preload("res://core/native_snapshot.gd").capture(get_viewport())
		if snapshot != null: active["snapshot"] = snapshot
	played[mode] = played.get(mode, 0) + 1
	if mode == "lp_total": displayed_lp[active["p"]] = active["from"]



	if mode == "battle_result" and active.has("damage"):
		active["draw_damage"] = false
		for side in 2:
			if int(active["damage"][side]) == 0: continue
			var z: int = active["source_zone"] if side == active["p"] else active["target_zone"]
			if active.get("native_impact", false) and (int(active["result_flags"][side]) & 24) != 0: z = -1
			_lp_number[side] = {"zone": -1 if int(active["target_zone"]) == -1 else z, 
				"amount": - int(active["damage"][side]), "start": visual_tick + (32 if active.get("reflection", false) else 0)}
	var settled: = false
	if mode == "lp_total":
		active["number_zone"] = _lp_number.get(active["p"], {}).get("zone", -1)
		settled = _lp_number.has(active["p"])
		active["settled"] = settled


		active["remaining_amount"] = int(_lp_number[active["p"]]["amount"]) if settled else int(active.get("amount", int(active["to"]) - int(active["from"])))


		var delay: = int(active.get("count_delay", 32))
		if settled and not active.has("count_delay"): delay = clampi(32 - (visual_tick - int(_lp_number[active["p"]].get("start", visual_tick))), 0, 32)
		active["count_delay"] = delay
		active["frames"] = delay + lp_ticks(absi(int(active["remaining_amount"])))
		_lp_number.erase(active["p"])
	var sound: String = {"move": "card_move", "flip": "card_open", "change_position": "card_move", "shuffle": "card_move", "summon": "card_open", "set": "card_move", "special": "reborn", "destroy_effect": "card_normal_brake", "explosion": "card_attacked_brake", "card_effect": "magic_active", "attack": "attack", "chain": "chain", "coin": "coin", "dice": "dice", "next_turn": "turn_change", "banner": "start", "exodia": "exodia_a", "fusion": "fusion1"}.get(mode, "")
	if mode == "fusion" and game == "kaiba": sound = ""
	if mode == "set": sound = ""



	if mode == "summon": sound = ""

	if mode == "change_position" and game in ["yugi", "kaiba"]: sound = "card_open"

	if mode == "move" and active.get("kind", "") == "cmd84" and game in ["yugi", "kaiba"]: sound = ""
	if mode == "attack" and game == "yugi" and active.get("kind", "") == "cmd34":
		sound = ""
		active["sounds"] = [[12, "yugi/voice/internal/attack.wav"]]
	if mode == "move" and int(active.get("frames", 0)) == 0: sound = ""
	if mode == "move" and active.get("instant", false): sound = ""
	if mode == "exodia" and game == "joey": sound = ""
	if mode == "lp_total": sound = "" if settled else "life_up" if active["to"] > active["from"] else "damage"
	if mode == "battle_result" and active.has("damage"):


		var hit: bool = not active.get("shake_cards", []).is_empty()
		var damage: = int(active["damage"][0]) != 0 or int(active["damage"][1]) != 0
		if hit or damage:
			active["sounds"] = [[32 if active.get("reflection", false) else 0, "%s/voice/internal/damage.wav" % game]]
	if mode == "banner":
		_shade_on = true




		if (game in ["yugi", "kaiba", "joey"] and int(active.get("op", 0)) == 20) or (game == "joey" and int(active.get("op", 0)) == 4):
			_start_banner_shade = true

			_tick_shade()
		if int(active.get("op", 0)) == 4:

			sound = ""

			var win: = int(active.get("args", [0])[0]) == 0
			var track: = ("j_win" if win else "j_lose") if game == "yugi" else ("m_win" if win else "m_lose")
			Audio.play_music("%s/voice/stream/%s.wav" % [game, track], false)
	if active.get("native_silent", false): sound = ""
	if sound != "": Audio.play_sfx("%s/voice/internal/%s.wav" % [game, sound])
	if active.get("sound_file", "") != "": Audio.play_sfx("%s/voice/internal/%s.wav" % [game, active["sound_file"]])
	if mode == "music" and _restore_music == "":
		Audio.play_music(active["music"])
	if active.get("music_once", "") != "": Audio.play_music(active["music_once"], false)
	if mode in ["summon_portrait", "blueeyes_portrait", "gofu_portrait"]:
		_restore_music = Audio.music_path()
		Audio.play_music(active["sound"])
	elif active.get("sound", "") != "": Audio.play_sfx(active["sound"])
	_render_frame()



func voice_file(id: int) -> String:
	var n: = (id & 65535) - 30
	if n < 0: return ""
	match game:
		"yugi": return "yugi_%02d" % (n + 1)
		"kaiba": return "ka%02d" % (n + 1)
		"joey": return "joey_%02d" % (n + 1)
	return ""

func _finish_music() -> void :
	if active.get("mode", "") == "joey_summon" and _duel_ref != null:
		Audio.play_music(load("res://scenes/duel/duel_music.gd").path(game, _duel_ref.game_mode if _duel_ref.game_mode != 0 else Game.duel_mode, [displayed_lp[0], displayed_lp[1]]))
	if active.get("mode", "") in ["summon_portrait", "blueeyes_portrait", "gofu_portrait"]:
		Audio.stop_music()
		if _restore_music != "": Audio.play_music(_restore_music)
	_restore_music = ""

func _clear() -> void :
	for node in get_children(): node.free()

func _asset(name: String, center: Vector2, scale_factor: float = 1.0, alpha: float = 1.0, rotation_value: float = 0.0, folder: String = "effect") -> Sprite2D:
	var path: = "%s/duel/%s/%s.png" % [game, folder, name]
	var texture: = Assets.texture(path)
	if texture == null: return null
	var sprite: = Sprite2D.new()
	sprite.texture = texture


	if folder == "phase_name" or name.begins_with("expl"): sprite.set_meta("crossfade", true)

	if name in ["atk_icon", "atk_icon2"]:
		sprite.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	sprite.position = center
	sprite.scale = Vector2.ONE * maxf(0.001, scale_factor)
	sprite.modulate.a = clampf(alpha, 0, 1)
	sprite.rotation = rotation_value
	add_child(sprite)
	return sprite

func _card(id: int, pos: Vector2, face: bool, size: Vector2 = SIZE, angle: float = 0.0) -> Sprite2D:
	var sprite: = Sprite2D.new()

	sprite.texture = CardDB.card_texture(id) if face and id >= 0 else Assets.texture("common/card/card_ura.png")
	sprite.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR
	if sprite.texture == null:
		sprite.free()
		return null
	sprite.position = pos
	sprite.scale = size / sprite.texture.get_size()
	sprite.rotation = angle
	add_child(sprite)
	return sprite

static func _rotation_between(source: float, target: float, counter: int) -> float:
	var src: = roundi(source * 512 / TAU) & 511
	var dst: = roundi(target * 512 / TAU) & 511
	if src == dst: return dst * TAU / 512.0
	var offset: = counter if (src ^ dst) == 256 else counter / 2 if ((dst - src) & 511) <= 256 else - (counter / 2)
	return ((src + offset) & 511) * TAU / 512.0

func _render_frame() -> void :
	_render()
	_interpolate()




func show_between(fraction: float) -> void :
	_visual_clock = clampf(fraction, 0.0, 0.999999)
	_render_frame()



func between() -> float:
	return _visual_clock


func _snapshot() -> Array:
	var out: = []
	_snapshot_children(self, out)
	return out




func _snapshot_children(parent: Node, out: Array) -> void :
	for node in parent.get_children():
		if node is Sprite2D:



			var piece: Variant = node.texture
			if node.has_meta("blend_key"): piece = node.get_meta("blend_key")
			elif node.region_enabled: piece = [node.texture, node.region_rect]

			out.append([node, piece, node.position, node.scale, node.rotation, node.modulate.a, 
				{"texture": node.texture, "hframes": node.hframes, "vframes": node.vframes, "frame": node.frame, 
				"region_enabled": node.region_enabled, "region_rect": node.region_rect, 
				"centered": node.centered, "offset": node.offset, "flip_h": node.flip_h, "flip_v": node.flip_v, 
				"material": node.material, "modulate": node.modulate, "self_modulate": node.self_modulate, 
				"texture_filter": node.texture_filter, "z_index": node.z_index, "top": parent == self, 
				"crossfade": node.has_meta("crossfade"), 
				"index": node.get_index()}])
		elif node is Polygon2D:
			out.append([node, ["polygon", node.texture, node.polygon.size()], node.position, node.polygon, node.color])
			_snapshot_children(node, out)











func _interpolate() -> void :
	var cur: = _snapshot()
	if visual_tick != _snap_tick:
		_snap_prev = _snap_cur
		_snap_tick = visual_tick
	_snap_cur = cur
	var t: = clampf(_visual_clock, 0.0, 1.0)
	if not NativeClock.interpolate or _snap_prev.is_empty() or t >= 1.0:
		return
	var pairs: = _pairs(_snap_prev, cur)
	var paired_prev: = {}
	var paired_cur: = {}
	for pair in pairs:
		paired_prev[pair[0]] = true
		paired_cur[pair[1]] = true


	for i in cur.size():


		if not paired_cur.has(i) and cur[i][0] is Sprite2D and cur[i].size() > 6 and cur[i][6]["top"] and cur[i][6]["crossfade"]:
			var sprite: Sprite2D = cur[i][0]
			var twin: = _nearest_twin(cur[i], _snap_prev)
			if not twin.is_empty():
				sprite.position = (twin[2] as Vector2).lerp(cur[i][2], t)
				sprite.scale = (twin[3] as Vector2).lerp(cur[i][3], t)
				sprite.rotation = lerp_angle(twin[4], cur[i][4], t)
			sprite.modulate.a *= t
	for i in _snap_prev.size():
		if not paired_prev.has(i) and _snap_prev[i].size() > 6:
			_fade_out(_snap_prev[i], 1.0 - t, _nearest_twin(_snap_prev[i], cur), t)
	for pair in pairs:
		var a: Array = _snap_prev[pair[0]]
		var b: Array = cur[pair[1]]
		if b[0] is Polygon2D:
			var polygon: Polygon2D = b[0]
			polygon.position = (a[2] as Vector2).lerp(b[2], t)
			var points: = PackedVector2Array()
			for k in (b[3] as PackedVector2Array).size():
				points.append((a[3][k] as Vector2).lerp(b[3][k], t))
			polygon.polygon = points
			polygon.color = (a[4] as Color).lerp(b[4], t)
			continue
		var sprite: Sprite2D = b[0]
		sprite.position = (a[2] as Vector2).lerp(b[2], t)
		sprite.scale = (a[3] as Vector2).lerp(b[3], t)
		sprite.rotation = lerp_angle(a[4], b[4], t)
		sprite.modulate.a = lerpf(a[5], b[5], t)




func _fade_out(entry: Array, weight: float, twin: Array = [], t: = 0.0) -> void :
	var props: Dictionary = entry[6]
	if not props["top"] or not props["crossfade"] or weight <= 0.0: return
	var ghost: = Sprite2D.new()
	for key in props:
		if key not in ["top", "index", "crossfade"]: ghost.set(key, props[key])
	ghost.position = entry[2] if twin.is_empty() else (entry[2] as Vector2).lerp(twin[2], t)
	ghost.scale = entry[3] if twin.is_empty() else (entry[3] as Vector2).lerp(twin[3], t)
	ghost.rotation = entry[4] if twin.is_empty() else lerp_angle(entry[4], twin[4], t)
	ghost.modulate.a = float(entry[5]) * weight
	add_child(ghost)
	move_child(ghost, mini(int(props["index"]), get_child_count() - 1))



static func _nearest_twin(entry: Array, others: Array) -> Array:
	var best: Array = []
	var best_distance: = INF
	for other: Array in others:


		if other.size() < 6 or typeof(other[1]) != typeof(entry[1]) or other[1] != entry[1]: continue
		var distance: = (other[2] as Vector2).distance_squared_to(entry[2])
		if distance < best_distance:
			best_distance = distance
			best = other
	return best




func _shown_shade(value: int) -> float:
	if visual_tick != _shade_shown_tick:
		_shade_shown = [_shade_shown[1], value]
		_shade_shown_tick = visual_tick
	_shade_shown[1] = value
	var t: = clampf(_visual_clock, 0.0, 1.0)
	if not NativeClock.interpolate or t >= 1.0: return float(value)
	return lerpf(_shade_shown[0], value, t)




static func _pairs(prev: Array, cur: Array) -> Array:
	return NativeBlend.pairs(prev, cur)


func _render() -> void :
	_clear()
	var start_shade_draw: = _start_banner_shade or _start_banner_last_draw
	var shade_progress: = _shown_shade(_shade_draw_c if start_shade_draw else _shade_c)

	var margin_alpha: = 0.5 * shade_progress / 256.0
	if active.get("mode", "") in ["fusion", "exodia"]: margin_alpha = 1.0 - (1.0 - margin_alpha) * 0.5
	background_shade_changed.emit(margin_alpha, shade_progress if start_shade_draw else -1.0)
	if shade_progress > 0:
		var shade: = ColorRect.new()
		shade.size = Vector2(800, 600)
		shade.color = Color(0, 0, 0, 0.5 * shade_progress / 256.0)
		if start_shade_draw:
			_start_shade_material.shader = StartShade.SHADER
			_start_shade_material.set_shader_parameter("progress", shade_progress)
			shade.material = _start_shade_material
		shade.mouse_filter = Control.MOUSE_FILTER_IGNORE
		add_child(shade)
	if end_banner != "":
		BasicEffects._asset(self, end_banner, Vector2(400, 300))
	_render_chains()
	_render_battle()
	for key in _sacrifice:
		if _sacrifice[key].get("kind", "") == "fusion":
			if _duel_ref != null: _render_fusion_mark(_sacrifice[key], _duel_ref)
		else:
			_render_sacrifice(_sacrifice[key])
	for overlay in overlays:
		if overlay["event"].get("mode", "") in ["phase_native", "portrait_native"]:
			PortraitEffects.render(self, overlay["event"], overlay["frame"])
		else:
			BasicEffects.render(self, overlay["event"], overlay["frame"])
	for p in _lp_number:
		var number: Dictionary = _lp_number[p]
		var progress: = (visual_tick - int(number["start"])) * 16
		if progress < 0: continue
		var z: int = number["zone"]
		BasicEffects._damage_number(self, number["amount"], zone(p, z) if z >= 0 else zone(p, 7), progress)

	if active.is_empty() or active["mode"] == "sacrifice_release": return
	if active["mode"] == "multi":
		for sub: Dictionary in active["events"]: BasicEffects.render(self, sub, frame)
		return

	if active.has("sounds"): PortraitEffects._timed_sounds(active, frame)
	if active["mode"] == "exodia_hand":
		_render_exodia_hand(frame)
		return
	if SpecialEffects.render(self, active, frame): return
	if BasicEffects.render(self, active, frame): return
	if FieldEffects.render(self, active, frame): return
	if active["mode"] in ["portrait_native", "phase_native", "next_turn", "summon_portrait", "blueeyes_portrait", "gofu_portrait", "joey_summon", "joey_summon_exit"]:
		var before: = get_child_count()
		PortraitEffects.render(self, active, frame)
		if active["mode"] == "portrait_native":


			for i in range(before, get_child_count()):
				var node: = get_child(i)
				if node is CanvasItem: (node as CanvasItem).z_index = PORTRAIT_Z
		return
	var mode: String = active["mode"]
	var t: = clampf(float(frame) / active["frames"], 0, 1)
	var center: Vector2 = active["center"]
	match mode:
		"zone_marker_joey":

			if frame < 15 and ((frame + 1) & 2) != 0:
				BasicEffects._asset(self, "chinka_mark2", center, 65536, 256, -4 * visual_tick)
				BasicEffects._asset(self, "chinka_mark1", center, 65536, 256, -8 * visual_tick)
		"move":
			var from: Vector2 = active["from_pos"]
			var to: Vector2 = active["to_pos"]
			var size_from: Vector2 = active["from_size"]
			var size_to: Vector2 = active["to_size"]
			if active.get("kind", "") == "cmd84":
				var counter: = frame * 8
				var scale_fx: = (DuelVisualMath.trunc_div(DuelVisualMath.cos_fx(counter - 128 if counter < 128 else (counter - 128) * 2), 256) + 256) * 64
				var transfer: = 0 if counter < 128 else (counter - 128) * 4
				_card(active.get("card", 0), DuelVisualMath.interpolate(from, to, transfer), true, Vector2(200, 290) * scale_fx / 65536.0, PI if (active.get("a", 0) & 1) else 0)
				return
			var weight: = DuelVisualMath.cos_fx(mini(frame * 32, 256) / 2 - 128)
			var angle_from: float = active.get("from_angle", PI if active.get("p", 0) == 1 else 0)
			var angle_to: float = active.get("to_angle", angle_from)
			var counter: = mini(frame * 32, 256)
			var face: bool = not active.get("hidden", false)
			var squeeze: = 1.0
			if active.has("face_from"):



				var flip: = counter if bool(active["face_to"]) else 256 - counter
				if bool(active["face_from"]) == bool(active["face_to"]): flip = 256 if bool(active["face_to"]) else 0
				face = flip >= 128
				if bool(active["face_from"]) != bool(active["face_to"]):
					squeeze = absf(DuelVisualMath.cos_fx(flip) / 65536.0)
			var moving: = _card(active.get("card", 0), DuelVisualMath.interpolate_fx(from, to, weight), face, size_from.lerp(size_to, t), _rotation_between(angle_from, angle_to, counter))
			if moving:
				moving.z_index = 20
				moving.scale.x *= maxf(squeeze, 0.001)
		"zone_swap":
			var from: Vector2 = active["from_pos"]
			var to: Vector2 = active["to_pos"]
			for i in 2:
				var card: Dictionary = active["cards"][i]
				var weight: = DuelVisualMath.cos_fx(frame * 16 - 128)
				var pos: = DuelVisualMath.interpolate_fx(from, to, weight) if i == 0 else DuelVisualMath.interpolate_fx(to, from, weight)
				_card(card["id"], pos, (card["flags"] & 2) != 0, SIZE, (PI if card["p"] == 1 else 0) + (PI / 2 if (card["flags"] & 1) else 0))
		"flip", "change_position":
			if active.has("native_turn"):
				var turn: Dictionary = active.native_turn
				DuelCardTable.field_turn_at(turn, frame)
				var phase: int = int(turn.face_phase)
				var folded: = 256 - phase if phase > 128 else phase
				var card: = _card(active.card, center, phase >= 128, SIZE, int(turn.angle) * TAU / 512.0)
				if card: card.scale.x *= float(DuelVisualMath.cos_fx(folded)) / 65536.0
				return
			var flags: int = active["flags"]
			var angle: = PI / 2 if (flags & 1) else 0.0
			if active.get("p", 0) == 1: angle += PI
			if mode == "change_position":
				_card(active["card"], center, (flags & 2) != 0 or active.get("b", 0) != 0, SIZE, _rotation_between(angle, angle + (PI / 2 if (flags & 1) == 0 else - PI / 2), frame * 32))
			else:
				var sprite: = _card(active["card"], center, ((flags & 2) != 0) if t < 0.5 else ((flags & 2) == 0), SIZE, angle)
				if sprite: sprite.scale.x *= absf(DuelVisualMath.cos_fx(mini(frame * 32, 256))) / 65536.0
		"card_blink":
			_draw_card_blink(active, 256 - frame * 16)
		"chain_disable":
			_asset("cha_mukou%d" % ((frame / 2) % 6 + 1), center, 1.0, 1.0, PI / 2 if active.get("defense", 0) else 0.0, "chain")
		"lp_total":
			_draw_lp_amount(active["p"], int(active["remaining_amount"]))






func _draw_lp_amount(p: int, amount: int) -> void :
	if amount == 0:
		return


	var z: int = active.get("number_zone", -1)
	var center: = zone(p, z) if z >= 0 else zone(p, 7)
	BasicEffects._damage_number(self, amount, center, 512 if active.get("settled", false) else frame * 16)

func _render_chains() -> void :
	for n in _chain:
		_draw_chain(_chain[n], int(_chain[n]["counter"]))



func _tick_chains() -> void :
	for n in _chain.keys():
		var c: Dictionary = _chain[n]
		if c["released"] or int(c["counter"]) < 128: c["counter"] = int(c["counter"]) + 4
		if int(c["counter"]) >= 192: _chain.erase(n)




func _draw_card_blink(e: Dictionary, counter: int) -> void :
	if counter <= 0 or ((counter >> 5) & 1) == 0: return
	var p: int = e["p"]
	var z: int = e["zone"]
	var obj: Dictionary = table.field[p][z]
	if obj.is_empty() or int(obj.get("card", -1)) < 0: return
	var center: = zone(p, z)
	var defense: = z < 5 and bool(obj.get("defense", false))
	var angle: = (PI / 2 if defense else 0.0) + (PI if p == 1 else 0.0)
	var copy: = _card(int(obj["card"]), center, bool(obj.get("face", true)), SIZE, angle)
	if copy:
		copy.modulate.a = 64.0 / 255.0
		BasicEffects._additive(copy)
	var owner: = int(obj.get("owner", p)) & 1
	var frame_sprite: = _asset("card_waku#s2" if owner != 0 else "card_waku#s", center, 1, 1, 
		PI / 2 if defense else 0.0, "card")
	if frame_sprite: frame_sprite.z_index = 1



func _markers_busy() -> bool:
	for m in _sacrifice.values():
		if m.get("kind", "") == "fusion" and m["release"]: return true
	return false



func _chains_busy() -> bool:
	for c in _chain.values():
		if c["released"] or int(c["counter"]) != 128: return true
	return false

func _draw_chain(entry: Dictionary, counter: int) -> void :
	if counter == 0: return

	var p: int = entry["p"]
	var loc: int = entry["location"]
	var center: = zone(p, loc) if loc < 11 else packed_position((loc << 1) | p, _duel_ref)
	if loc == 11 and _duel_ref.m.u8(DuelMem.pl(p) + 2) == 0:
		center = Vector2(525, 600 if p == 0 else 0)
	var tick: = counter / 4 if counter <= 128 else (counter - 128) / 4
	var index: = mini(tick, 25) if counter <= 128 else maxi(1, 15 - tick)
	var asset: = "cha_ani_?%02d" % index if index <= 15 else "cha_hyou_?%d" % (index - 15) if index < 25 else "cha_ani_?15"
	var marker: = _asset(asset, center + Vector2(0, -16), 1, 1, 0, "chain")
	if marker: marker.set_meta("blend_key", ["chain", entry.get("number", 0), 0])
	var reveal: = maxi(0, tick - 16) if counter <= 128 else 16 - tick
	var number: = _asset("chain_font", center + Vector2(0, 16), (32 - reveal) / 16.0, clampf((reveal << 4) / 255.0, 0, 1), 0, "chain")
	if number:
		number.set_meta("blend_key", ["chain", entry.get("number", 0), 1])
		number.hframes = 10
		number.frame = clampi(entry.get("number", 0), 0, 9)
