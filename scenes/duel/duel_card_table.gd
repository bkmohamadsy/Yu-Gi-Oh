class_name DuelCardTable
extends RefCounted


















const PILES: = [DuelMem.LOC_FUSION, DuelMem.LOC_DECK, DuelMem.LOC_GRAVE, DuelMem.LOC_BANISH]

var field: Array = [[], []]
var hand: Array = [[], []]
var piles: Array = [{}, {}]

var inflight: Array = [{}, {}]


var departed: Array = [{}, {}]



var arrivals: Array = [{}, {}]
var ahead: Array = [{}, {}]

var behind: Array = [{}, {}]


var awaiting: Array = [{}, {}]

var corrections: Array = []

var revision: = 0


func _init() -> void :
	clear()


func clear() -> void :
	revision += 1
	for p in 2:
		field[p] = []
		for z in 11: field[p].append({})
		hand[p] = []
		piles[p] = {}
		for loc in PILES: piles[p][loc] = {"count": 0, "top": -1}
		inflight[p] = {}
		departed[p] = {}
		arrivals[p] = {}
		ahead[p] = {}
		behind[p] = {}
		awaiting[p] = {}
	corrections.clear()




static func memory_zone(duel: Duel, p: int, z: int) -> Dictionary:
	var at: = DuelMem.zone(p, z)
	var index: = duel.m.u16(at) & 4095
	if index == 0: return {}
	var flags: = duel.m.u8(at + 6)
	return {"card": duel.cards.id_of(index), "face": (flags & 2) != 0, "defense": z < 5 and (flags & 1) != 0, 
		"owner": (duel.m.u16(at) >> 12) & 1}


static func memory_hand(duel: Duel, p: int) -> Array:
	var out: = []
	for i in duel.m.u8(DuelMem.pl(p) + DuelMem.P_HAND_N):
		var index: = duel.m.u16(DuelMem.pl(p) + DuelMem.P_HAND + i * 4) & 4095

		if index == 0: continue
		out.append({"card": duel.cards.id_of(index), "face": true, "defense": false, "owner": p})
	return out


static func memory_pile(duel: Duel, p: int, loc: int) -> Dictionary:
	var count_at: int = {DuelMem.LOC_FUSION: DuelMem.P_FUSION_N, DuelMem.LOC_DECK: DuelMem.P_DECK_N, 
		DuelMem.LOC_GRAVE: DuelMem.P_GRAVE_N, DuelMem.LOC_BANISH: DuelMem.P_BANISH_N}[loc]
	var list_at: int = {DuelMem.LOC_FUSION: DuelMem.P_FUSION, DuelMem.LOC_DECK: DuelMem.P_DECK, 
		DuelMem.LOC_GRAVE: DuelMem.P_GRAVE, DuelMem.LOC_BANISH: DuelMem.P_BANISH}[loc]
	var n: = duel.m.u8(DuelMem.pl(p) + count_at)
	var top: = -1
	if n > 0:

		var slot: = 0 if loc == DuelMem.LOC_DECK else n - 1
		top = duel.cards.id_of(duel.m.u16(DuelMem.pl(p) + list_at + slot * 4) & 4095)
	return {"count": n, "top": top}



func sync(duel: Duel) -> void :
	clear()
	for p in 2:
		for z in 11: field[p][z] = memory_zone(duel, p, z)
		hand[p] = memory_hand(duel, p)
		for loc in PILES: piles[p][loc] = memory_pile(duel, p, loc)












func follow_memory(duel: Duel, rest: bool, retained: Dictionary = {}) -> void :
	for p in 2:
		for z in 11:
			var mem: = memory_zone(duel, p, z)
			var obj: Dictionary = field[p][z]
			if mem.is_empty() and not obj.is_empty() and retained.has("%d:%d" % [p, z]): continue
			if arrivals[p].has(z):
				if mem.is_empty() and not obj.is_empty() and int(obj["card"]) == int(arrivals[p][z]): continue
				arrivals[p].erase(z)
			if departed[p].has(z):
				if not mem.is_empty() and int(mem["card"]) == int(departed[p][z]) and obj.is_empty(): continue
				departed[p].erase(z)


			if not rest and (mem.is_empty() or not obj.is_empty()): continue

			if obj.is_empty() and duel.has_method("pending_mail_destination") and duel.call("pending_mail_destination", p, z): continue
			if obj.is_empty() and not rest and awaiting[p].has(z): continue
			if not _same(obj, mem):
				revision += 1
				corrections.append({"where": "campo", "p": p, "z": z, "tabla": obj.duplicate(), "memoria": mem, "descanso": rest})
				field[p][z] = mem
		if not rest: continue


		var raw: = []
		for i in duel.m.u8(DuelMem.pl(p) + DuelMem.P_HAND_N):
			raw.append(duel.m.u16(DuelMem.pl(p) + DuelMem.P_HAND + i * 4) & 4095)
		if raw.size() == hand[p].size() and raw.has(0):
			for i in range(raw.size() - 1, -1, -1):
				if raw[i] == 0: hand[p].remove_at(i)
			revision += 1
		var mem_hand: = memory_hand(duel, p)
		if _hand_cards(hand[p]) != _hand_cards(mem_hand):
			revision += 1
			corrections.append({"where": "mano", "p": p, "tabla": _hand_cards(hand[p]), "memoria": _hand_cards(mem_hand), "descanso": rest})
			hand[p] = mem_hand
		for loc in PILES:
			var mem_pile: = memory_pile(duel, p, loc)
			var removed: = int(behind[p].get(loc, 0))
			if removed > 0:
				var table_count: = int(piles[p][loc]["count"])
				if int(mem_pile["count"]) <= table_count: behind[p].erase(loc)
				elif int(mem_pile["count"]) <= table_count + removed: continue
				else: behind[p].erase(loc)
			var lag: = int(ahead[p].get(loc, 0))
			if lag > 0:
				var table_count: = int(piles[p][loc]["count"])
				if int(mem_pile["count"]) >= table_count: ahead[p].erase(loc)
				elif int(mem_pile["count"]) >= table_count - lag: continue
				else: ahead[p].erase(loc)

			var same: = int(mem_pile["count"]) == int(piles[p][loc]["count"])
			if loc not in [DuelMem.LOC_DECK, DuelMem.LOC_FUSION]: same = same and int(mem_pile["top"]) == int(piles[p][loc]["top"])
			if not same:
				revision += 1
				corrections.append({"where": "pila", "p": p, "loc": loc, "tabla": piles[p][loc].duplicate(), "memoria": mem_pile, "descanso": rest})
				piles[p][loc] = mem_pile


static func _same(a: Dictionary, b: Dictionary) -> bool:
	if a.is_empty() or b.is_empty(): return a.is_empty() == b.is_empty()
	return int(a["card"]) == int(b["card"]) and bool(a["face"]) == bool(b["face"]) and bool(a["defense"]) == bool(b["defense"])


static func _hand_cards(list: Array) -> Array:
	return list.map( func(o: Dictionary) -> int: return int(o["card"]))






func take(duel: Duel, p: int, loc: int, i: int) -> Dictionary:
	revision += 1
	if loc < 11:
		var z: = _field_slot(loc, i)
		var obj: Dictionary = field[p][z]
		field[p][z] = {}
		if not obj.is_empty(): departed[p][z] = int(obj["card"])
		return obj
	if loc == DuelMem.LOC_HAND:
		if i < 0 or i >= hand[p].size(): return {}
		return hand[p].pop_at(i)
	if loc in PILES:
		var pile: Dictionary = piles[p][loc]
		if int(pile["count"]) == 0: return {}
		var obj: = {"card": int(pile["top"]), "face": loc != DuelMem.LOC_DECK, "defense": false, "owner": p}
		var mem: = memory_pile(duel, p, loc)
		pile["count"] = maxi(0, int(pile["count"]) - 1)

		if int(mem["count"]) > int(pile["count"]):
			behind[p][loc] = int(mem["count"]) - int(pile["count"])
		else: behind[p].erase(loc)
		pile["top"] = mem["top"] if int(mem["count"]) == int(pile["count"]) else _pile_top_below(duel, p, loc, int(pile["count"]))
		return obj
	return {}




static func _pile_top_below(duel: Duel, p: int, loc: int, count: int) -> int:
	if count <= 0: return -1
	var list_at: int = {DuelMem.LOC_FUSION: DuelMem.P_FUSION, DuelMem.LOC_DECK: DuelMem.P_DECK, 
		DuelMem.LOC_GRAVE: DuelMem.P_GRAVE, DuelMem.LOC_BANISH: DuelMem.P_BANISH}[loc]
	var slot: = 0 if loc == DuelMem.LOC_DECK else count - 1
	return duel.cards.id_of(duel.m.u16(DuelMem.pl(p) + list_at + slot * 4) & 4095)




func place(p: int, loc: int, i: int, obj: Dictionary) -> void :
	revision += 1
	if loc < 11:
		field[p][_field_slot(loc, i)] = obj
		departed[p].erase(_field_slot(loc, i))
		awaiting[p].erase(_field_slot(loc, i))
		if not obj.is_empty(): arrivals[p][_field_slot(loc, i)] = int(obj["card"])
	elif loc == DuelMem.LOC_HAND:
		hand[p].insert(hand[p].size() if i < 0 else clampi(i, 0, hand[p].size()), obj)
	elif loc in PILES:
		inflight[p][loc] = obj



func land(p: int, loc: int, on_top: = true) -> void :
	if not inflight[p].has(loc): return
	revision += 1
	var obj: Dictionary = inflight[p][loc]
	inflight[p].erase(loc)
	var pile: Dictionary = piles[p][loc]
	pile["count"] = int(pile["count"]) + 1
	ahead[p][loc] = int(ahead[p].get(loc, 0)) + 1
	if on_top or int(pile["count"]) == 1: pile["top"] = int(obj.get("card", -1))


static func _field_slot(loc: int, i: int) -> int:
	if loc == 0 or loc == 5: return mini(loc + i, 10)
	return loc





func object_index(duel: Duel, p: int, loc: int) -> int:
	if loc in PILES:
		var top: = int(piles[p][loc]["top"])
		return duel.cards.index_of(top) if int(piles[p][loc]["count"]) > 0 and top >= 0 else 0
	if loc < 0 or loc >= 11: return -1
	var obj: Dictionary = field[p][loc]
	if obj.is_empty(): return -1
	return duel.cards.index_of(int(obj["card"])) if int(obj["card"]) >= 0 else 0




static func field_turn(previous: int, target: int, player: int) -> Dictionary:
	return {"previous": previous & 3, "target": target & 3, "player": player & 1, 
		"counter": 0, "state": 0, "subcounter": 0, "angle": ((previous & 1) + (player & 1) * 2) * 128, 
		"scale": 65536, "face_phase": ((previous >> 1) & 1) * 256, "tick": 0}

static func field_turn_busy(obj: Dictionary) -> bool:
	return int(obj.counter) != 256 or int(obj.state) != 0

static func field_turn_tick(obj: Dictionary) -> void :
	obj.tick = int(obj.tick) + 1
	if int(obj.counter) == 256:
		if int(obj.state) >= 1 and int(obj.state) <= 4:
			obj.subcounter = int(obj.subcounter) - 16
			if int(obj.subcounter) == 0: obj.state = 0
		return
	obj.counter = int(obj.counter) + 32
	var old_angle: int = ((int(obj.previous) & 1) + int(obj.player) * 2) * 128
	var new_angle: int = ((int(obj.target) & 1) + int(obj.player) * 2) * 128
	var constant_fields: = 2
	if old_angle == new_angle:
		obj.angle = new_angle
		constant_fields += 1
	elif ((new_angle - old_angle) & 511) < 257:
		obj.angle = (old_angle + int(obj.counter) / 2) & 511
	else:
		obj.angle = (old_angle - int(obj.counter) / 2) & 511
	var old_face: int = (int(obj.previous) >> 1) & 1
	var new_face: int = (int(obj.target) >> 1) & 1
	if old_face == new_face:
		constant_fields += 1
		obj.face_phase = new_face * 256
	else:
		obj.face_phase = int(obj.counter) if new_face != 0 else 256 - int(obj.counter)
	if constant_fields == 4: obj.counter = 256

static func field_turn_at(obj: Dictionary, tick: int) -> void :
	while int(obj.tick) < tick: field_turn_tick(obj)
