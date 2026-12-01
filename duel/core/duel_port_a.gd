class_name DuelPortA
extends DuelPrims






func _a_step_clear() -> void :
	var s: = m.u32(DuelMem.CMD_STATE)
	m.set_u32(DuelMem.CMD_STATE, ((s + 1) & 127) | (s & 4294950912))



func _a_step_clear_hi() -> void :
	var s: = m.u32(DuelMem.CMD_STATE) & 4028628991
	m.set_u32(DuelMem.CMD_STATE, s ^ (((s + 1) ^ s) & 127))




func _a_wait_lo(limit: int) -> void :
	var s: = m.u32(DuelMem.CMD_STATE)
	s = s ^ ((((s & 4294967168) + 128) ^ s) & 16256)
	m.set_u32(DuelMem.CMD_STATE, s)
	if (s & 16256) > limit:
		next_step()



func _a_wait_hi() -> void :
	var s: = m.u32(DuelMem.CMD_STATE)
	s = s ^ ((((s & 4292870144) + 2097152) ^ s) & 266338304)
	m.set_u32(DuelMem.CMD_STATE, s)
	if (s & 266338304) > 16777215:
		_a_step_clear_hi()




func _a_grave_top(p: int) -> int:
	return maxi(visual_card_index(p, 14), 0)






func f401ca0(p: int, card_id: int, extra: Dictionary = {}) -> int:
	present("reaction_card", {"p": p, "card": card_id}.merged(extra))
	return 0



func f4024c0(p: int, _a2: int, delta: int) -> int:
	present("reaction_lp", {"p": p, "delta": delta})
	return 0




func f402610(p: int, card_id: int, extra: Dictionary = {}) -> int:
	if game_mode != 6:
		f401ca0(p, card_id, extra)
	return 0




func f4026b0(p: int, delta: int) -> int:
	if game_mode != 6:
		f4024c0(p, 0, delta)
	return 0





func f4028d0() -> int:
	var p: = cmd_player()
	var entry: = (cmd_b() << 16) | cmd_a()
	entry = entry ^ ((f401ad0(cmd_a() & 4095) ^ entry) & 4095)
	var s: = step()
	if s == 0:
		present("card_to_banish", {"p": p, "card": f401a70(entry & 4095), "c": cmd_c()})
		var tmp: = m.local(4)
		m.set_u32(tmp, entry)
		if (entry & 4095) != 0:
			f5443a0(tmp)
		next_step()
	elif s == 1:

		if not anim_busy(): finish()
	return 0



func f402a00() -> int:
	var p: = cmd_player()
	var index: = f401ad0(cmd_a()) & 65535
	var s: = step()
	if s == 0:
		if _a_grave_top(p) != index:
			f544890(p, index)
			present("grave_top", {"p": p, "card": cmd_a()})

			present("detail", {"card": f401a70(index)})
		next_step()
	elif s != 1:
		return 0

	finish()
	return 0



func f402b30() -> int:
	if step() == 0:
		m.set_u8(10576288, m.u8(10576288) & 254)
		present("cmd34", {"p": cmd_player(), "a": cmd_a()})
		next_step()

	finish()
	return 0



func f402c00() -> int:
	f465720(cmd_player(), cmd_a())
	finish()
	return 0



func f402c30() -> int:
	if step() == 0:
		f465740(cmd_player(), cmd_b() + cmd_a())
		next_step()

	finish()
	return 0



func f402c90() -> int:
	f465760(cmd_player(), cmd_a(), cmd_b())
	finish()
	return 0





func f402d30() -> int:
	var p: = cmd_player()
	var zone: = DuelMem.zone(p, cmd_a())
	if (m.u32(zone) & 4095) == 0:
		finish()
		return 0
	var s: = step()
	if s == 0:
		if p != 0 and cmd_c() != 0:
			present("sound", {"id": 268435527})
		next_step()
	elif s == 1:
		present("flip", {"p": p, "zone": cmd_a(), "flags": m.u8(zone + 6)})
		next_step()
	elif s == 2:
		var f: = m.u16(zone + 6)
		f = f ^ (((( ~ (f >> 1)) << 1) ^ f) & 2)
		m.set_u16(zone + 6, f)
		if (f & 2) != 0:
			m.set_u16(zone + 4, m.u16(DuelMem.PLACE_SEQ))
			m.set_u16(DuelMem.PLACE_SEQ, m.u16(DuelMem.PLACE_SEQ) + 1)
			finish()
			return 0
		m.set_u16(zone + 6, f & 65027)
		var cid: = f401a70(m.u32(zone) & 4095) & 65535
		if cid == 1112 or cid == 98 or cid == 461 or cid == 1116:
			m.set_u8(zone + 7, m.u8(zone + 7) | 16)
		finish()
	return 0



func f402f20() -> int:
	var p: = cmd_player()
	m.set_u16(10557764 + (p & 1) * PS, 0)
	present("lp_zero", {"p": p})
	m.set_u8(10556597, m.u8(10556597) | 65)
	finish()
	return 0



func f402fa0() -> int:
	var a: = cmd_a()
	var v: = m.u16(10564588)
	m.set_u16(10564588, v ^ (((v & 255) ^ a) & 15))
	if step() == 0:
		next_step()
		present("cmd11", {"a": a})
		return 0

	finish()
	return 0




func f403150(p: int) -> int:
	present("deck_top", {"p": p & 1})
	return 0




func f403180() -> int:
	var a: = cmd_a()
	var z: = a >> 8
	var zone: = DuelMem.zone(a & 1, z)
	var s: = step()
	if s == 0:
		next_step()
		return 0
	if s != 1:
		m.clear(zone, 148)
		finish()
		return 0
	f541cb0(DuelMem.MOVING_CARD, zone)
	present("zone_lift", {"p": a & 1, "zone": z, "b": cmd_b(), 
		"card": f401a70(m.u32(DuelMem.MOVING_CARD) & 4095)})
	next_step()
	return 0




func f403420() -> int:
	var p: = cmd_player()
	if m.u8(10557766 + p * PS) >= 2:
		present("hand_shuffle", {"p": p})
	finish()
	return 0




func f4034c0() -> int:
	var p: = cmd_player()
	var z: = cmd_a()
	var zone: = DuelMem.zone(p, z)
	if (m.u32(zone) & 4095) == 0:
		finish()
		return 0
	var s: = step()
	if s == 0:
		if visual_card_index(p, z) >= 0:
			var f: = m.u16(zone + 6)
			var v: = ((f >> 2) & 15) + cmd_b()
			if v >= 16:
				v = 15
			m.set_u16(zone + 6, f ^ (((v * 4) ^ f) & 60))
			present("zone_counter", {"p": p, "zone": z, "counter_type": 3})
		next_step()
	elif s == 1:

		if not anim_busy(): finish()
	return 0




func f4035a0() -> int:
	var p: = cmd_player()
	var z: = cmd_a()
	var zone: = DuelMem.zone(p, z)
	var v: = (m.u16(zone + 6) & 448) >> 6
	if v == 0 or cmd_b() < v:
		v = cmd_b()
	if (m.u32(zone) & 4095) == 0:
		finish()
		return 0
	var s: = step()
	if s == 0:
		if visual_card_index(p, z) >= 0:
			var f: = m.u16(zone + 6)
			m.set_u16(zone + 6, f ^ (((v << 6) ^ f) & 448))
			present("zone_counter", {"p": p, "zone": z, "counter_type": 4})
		next_step()
	elif s == 1:
		if not anim_busy(): finish()
	return 0





func f4036c0() -> int:
	if tutorial_interactive:
		if not ui_hover_object:
			if cmd_b() < 16: return 0
		elif m.u32(10576292) != cmd_player() or m.u32(10576296) != cmd_b() or m.u32(10576300) != cmd_c():
			return 0
		if cmd_a() != 0 and (f540a50() if cmd_a() == 1 else f540a70()) == 0: return 0
		finish()
		return 0
	present("tutorial_wait_cursor", {"p": cmd_player(), "button": cmd_a(), "loc": cmd_b(), 
		"index": cmd_c()})
	finish()
	return 0





func f403760() -> int:
	var p: = cmd_player()
	var z: = cmd_a()
	var c: = cmd_c()
	var q: = p & 1
	var tmp: = m.local(4)
	m.set_u32(tmp, (f401ad0(cmd_b()) & 4095) | ((((q | 6) << 1) | q) << 12))
	if z < 5:
		present("tutorial_place", {"p": p, "zone": z, "card": cmd_b(), "c": c})
		f5422b0(p, z % 5, tmp, c % 10, 1 if c < 10 else 0)
	elif z < 11:
		present("tutorial_place", {"p": p, "zone": z, "card": cmd_b(), "c": c})
		f5423a0(p, z % 5, tmp, 1 if c == 0 else 0)
	finish()
	return 0




func f4039c0() -> int:
	var b: = cmd_b()
	if cmd_a() == 1:
		var i: = 0
		if f4073e0() > 0:
			while f407570(i) != b:
				i += 1
				if i >= f4073e0():
					finish()
					return 0
			m.set_u16(10576248, f401a70(f4073f0(i)))
	finish()
	return 0



func f403a60() -> int:
	if m.u16(10576248) == cmd_b():
		f403960()
	finish()
	return 0




func f403cb0() -> int:
	var p: = cmd_player()
	var a: = cmd_a()
	var z: = a & 255
	var s: = step()
	if s == 0:
		var entry: = (cmd_c() << 16) | cmd_b()
		entry = entry ^ ((f401ad0(cmd_b() & 4095) ^ entry) & 4095)
		var tmp: = m.local(4)
		m.set_u32(tmp, entry)
		f5422b0(p, z, tmp, (a >> 9) & 1, (a >> 8) & 1)
		present("monster_appear", {"p": p, "zone": z, "card": f401a70(entry & 4095), "a": a})
		next_step()
	elif s == 1:
		next_step()
	elif s == 2:

		next_step()
	else:
		finish()
	return 0




func f403ea0() -> int:
	var p: = cmd_player()
	var z: = cmd_a()
	var b: = cmd_b()
	match step():
		0:

			next_step()
		1:


			f465740(p, z)
			_a_step_clear()
		2:
			next_step()
		3:
			f541cb0(DuelMem.MOVING_CARD, DuelMem.zone(p, z))
			f543610(p, z, b)

			present("zone_to", {"p": p, "zone": z, "b": b, "instant": true, 
				"card": f401a70(m.u32(DuelMem.MOVING_CARD) & 4095)})
			next_step()
		_:
			finish()
	return 0




func f4040f0() -> int:
	var p: = cmd_player()
	var z: = cmd_a()
	var zone: = DuelMem.zone(p, z)
	var index: = m.u32(zone) & 4095
	if index == 0:
		finish()
		return 0
	match step():
		0:
			f402610(p, f401a70(index))
			next_step()
		1:

			present("flip", {"p": p, "zone": z, "flags": m.u8(zone + 6)})
			next_step()
		2:
			var f: = m.u16(zone + 6)
			f = (f ^ (((( ~ (f >> 1)) << 1) ^ f) & 2))
			m.set_u16(zone + 6, f)
			if (f & 2) != 0:
				m.set_u16(zone + 4, m.u16(DuelMem.PLACE_SEQ))
				m.set_u16(DuelMem.PLACE_SEQ, m.u16(DuelMem.PLACE_SEQ) + 1)

			present("reaction_flip", {"p": p, "card": f401a70(index)})
			next_step()
		3:
			finish()
	return 0




func f404270(gain: int) -> int:
	var p: = cmd_player()
	var amount: = cmd_a()
	if gain == 0:
		amount = - amount
	match step():
		0:
			present("lp_change", {"p": p, "amount": amount})
			next_step()
		1:
			if cmd_c() != 0:
				f4026b0(p, amount)
			_a_step_clear()
		2:
			_a_wait_lo(1280)
		3:




			f54b910(p, amount)
			next_step()
		4:

			present("music_by_lp", {})
			finish()
	return 0





func f404890() -> int:
	var a: = cmd_a()
	var b: = cmd_b()
	var c: = cmd_c()
	if step() == 0:
		next_step()


		present("tutorial_text", {"text": b, "kind": a, "c": c})
		f5417e0(b)
		if b >= 169 and b <= 203:
			_dialog_subs.append({"append": 204})
		elif b == 140:
			_dialog_subs.append({"card": f401a70(f401ad0(c))})
		if a == 8:
			m.set_u16(10564632, m.u16(10564632) | ((c >> 8) & 1))
			m.set_u8(10576129, c)

		m.set_u32(10550020, a)
		m.set_u32(10550016, c)
		f540db0()
	if dialog_open.is_empty(): finish()
	return 0





func f404a40() -> int:
	if step() == 0:
		next_step()
		f407580(cmd_player(), -1, cmd_a(), cmd_b())
		return 0
	if not list_open.is_empty():
		return 0
	finish()
	m.set_u16(10576248, m.u16(10556962))
	return 0





func f4052b0() -> int:
	var p: = cmd_player()
	var z: = cmd_a()
	var zone: = DuelMem.zone(p, z)
	match step():
		0:
			m.set_u32(5958920, m.u32(zone) & 4095)
		1:
			if (cmd_b() & 255) != 0:
				if visual_card_index(p, z) < 0:
					finish()
				else:
					present("destroy_effect", {"p": p, "zone": z, "card": f401a70(visual_card_index(p, z))})
		2:
			f541cb0(DuelMem.MOVING_CARD, zone)
			m.set_u32(zone, m.u32(zone) & 4294705151)
			f543740(p, z)


			present("zone_to_grave", {"p": p, "zone": z, "instant": true, 
				"card": f401a70(m.u32(DuelMem.MOVING_CARD) & 4095)})
			next_step()
			return 0
		3:

			present("reaction_destroy", {"p": p, "card": f401a70(m.u16(5958920))})
			next_step()
			return 0
		4:
			finish()
			return 0
		_:
			return 0
	next_step()
	return 0






func f4054b0() -> int:
	var p: = cmd_player()
	var z: = cmd_a()
	var zone: = DuelMem.zone(p, z)
	match step():
		0:
			m.set_u32(5958920, maxi(visual_card_index(p, z), 0))
			next_step()
		1:
			present("cmd7a", {"p": p, "zone": z})
			_a_step_clear()
		2:
			_a_wait_lo(1792)
		3:
			f541cb0(DuelMem.MOVING_CARD, zone)
			m.set_u32(zone, m.u32(zone) & 4294705151)
			var owner: = (m.u32(DuelMem.MOVING_CARD) >> 12) & 1
			var destination: = 14

			present("zone_move", {"p": p, "zone": z, "to": (destination << 8) | owner, 
				"card": f401a70(m.u32(DuelMem.MOVING_CARD) & 4095), "instant": true})
			next_step()
		4:

			present("reaction_destroy", {"p": p, "card": f401a70(m.u16(5958920))})
			next_step()
		5:
			finish()
	return 0




func f405d10() -> int:
	var p: = cmd_player()
	var a: = cmd_a()
	var dst: = a >> 12
	var entry: = (cmd_c() << 16) | cmd_b()
	entry = entry ^ ((f401ad0(cmd_b() & 4095) ^ entry) & 4095)
	var s: = step()
	if s == 0:
		next_step()
		s = 1
	match s:
		1:
			present("special_summon", {"p": p, "card": f401a70(entry & 4095), "from": a & 15, 
				"index": (a & 255) >> 4, "zone": dst, "a": a})
			present("detail", {"card": f401a70(entry & 4095)})
			_a_step_clear_hi()
		2:
			_a_wait_hi()
		3:
			if rules_game == "yugi":
				present("special_summon_place", {"p": p, "a": a, "card": f401a70(entry & 4095)})
			next_step()
		4:
			f544e00(p)
			var tmp: = m.local(4)
			m.set_u32(tmp, entry)
			f5422b0(p, dst, tmp, (a >> 9) & 1, (a >> 8) & 1)
			finish()
	return 0




func f405f90() -> int:
	var p: = cmd_player()
	var index: = f401ad0(cmd_a()) & 65535
	var loc: = cmd_b()
	match step():
		0:
			if loc == 14:
				if f544a00(p, f401a70(index)) != 0 and _a_grave_top(p) != index:
					f544890(p, index)
					present("grave_top", {"p": p, "card": f401a70(index)})
			next_step()
		1:
			if ctype(index) != 0 and ctype(index) < 21:


				present("reaction_flip", {"p": p, "card": f401a70(index), "cmd_72": true})
			next_step()
		2:
			present("card_effect", {"p": p, "card": f401a70(index), "loc": loc, "c": cmd_c()})
			present("detail", {"card": f401a70(index)})
			next_step()
		3:
			finish()
	return 0




func f4062b0() -> int:
	var p: = cmd_player()
	var z: = cmd_a()
	var zone: = DuelMem.zone(p, z)
	if (m.u16(zone) & 4095) == 0:
		finish()
		return 0
	match step():
		0:
			if p != 0 and cmd_c() != 0:
				present("voice", {"id": 268435524 + (1 if (m.u8(zone + 6) & 1) != 1 else 0)})
			next_step()
		1:
			present("change_position", {"p": p, "zone": z, "flags": m.u8(zone + 6), 
				"b": cmd_b()})
			next_step()
		2:
			var f: = m.u16(zone + 6) ^ 1
			m.set_u16(zone + 6, f)
			if cmd_b() != 0 and (f & 2) == 0:
				m.set_u16(zone + 6, f | 2)
			finish()
	return 0




func f406540() -> int:
	var p: = cmd_player()
	var z: = cmd_a()
	var b: = cmd_b()
	if step() == 0 and z < 11 and (m.u32(DuelMem.zone(p, z)) & 4095) != 0:
		var at: = DuelMem.zone(p, z) + 142
		m.set_u16(at, m.u16(at) ^ (((b << 10) ^ m.u16(at)) & 1024))
		if b != 0 and cmd_c() == 0:


			present("chain_disable", {"p": p, "zone": z, "defense": (m.u8(DuelMem.zone(p, z) + 6) & 1) if z < 5 else 0})
		next_step()
		return 0
	finish()
	return 0




func f4068c0() -> int:
	var p: = cmd_player()
	match step():
		0:
			next_step()
		1:
			var found: = []
			for k in 5:
				var index: = f401ad0(m.u16(5875128 + k * 4))
				for z in 5:
					if (m.u16(10558528 + p * PS + z * 148) & 4095) == index:
						found.append([k, z])
						break
			present("destiny_board", {"p": p, "cards": found})
			next_step()
		_:
			finish()
	return 0



func f406c40() -> int:
	if step() == 0:
		next_step()
		present("cmd84", {"card": cmd_c(), "a": cmd_a(), "b": cmd_b()})
		return 0
	f543e20(cmd_b(), cmd_a(), 1)
	finish()
	return 0




func f406d20() -> int:
	var p: = cmd_player()
	var z: = cmd_a() & 255
	var b: = cmd_b()
	var index: = f401ad0(b + 1920)
	var pos: = 0
	match b:
		0, 3:
			pos = 0
		1, 2:
			pos = 1
		_:
			finish()
			return 0
	match step():
		0:
			var q: = p & 1
			var tmp: = m.local(4)
			m.set_u32(tmp, ((((q | 10) << 1) | q) << 12) | (index & 4095))
			f5422b0(p, z, tmp, pos, 1)
			var at: = p * PS + 10557795 + z * 148
			m.set_u8(at, m.u8(at) | 2)
			present("token", {"p": p, "zone": z, "card": b + 1920, "pos": pos})
			present("detail", {"card": b + 1920})
			_a_step_clear_hi()
		1:
			_a_wait_hi()
		2:
			next_step()
		3:
			finish()
	return 0




func f407190() -> int:
	var index: = f401ad0(cmd_a()) & 65535
	if ctype(index) != 0 and ctype(index) < 21:

		present("reaction_card", {"p": cmd_player(), "card": f401a70(index)})


	present("highlight_card", {"p": cmd_player(), "card": cmd_a(), "both": cmd_b()})
	present("detail", {"card": f401a70(index)})
	finish()
	return 0





func f4073e0() -> int:
	return m.u16(10557732)




func f4073f0(i: int) -> int:
	var head: = m.u32(10556960)
	var entry: = m.u32(10556964 + i * 4)
	if (head & 1) != 0 and (head & 65534) == 30:
		if m.u8(10561016 + (((entry >> 12) & 1) * 1706 + i) * 2) == 2:
			return 0
	return entry & 4095



func f407570(i: int) -> int:
	return m.u8(10557477 + i * 2)









func f407580(p: int, loc: int, a3: int, a4: int) -> int:
	var q: = (p & 1) * PS
	m.set_u16(10556960, (loc * 2) | (p & 1))
	m.set_u16(10556962, 0)
	m.clear(10556964, 512)
	m.clear(10557476, 256)
	if loc == -1:
		f56ba50(p, a3, a4)
	else:
		var src: = -1
		var kind: = 0
		match loc:
			12:
				m.set_u16(10557732, m.u8(10557769 + q))
				src = 10560376 + q
				kind = 8
			13:
				m.set_u16(10557732, m.u8(10557767 + q))
				src = 10559736 + q
				kind = 2
			14:
				m.set_u16(10557732, m.u8(10557768 + q))
				src = 10560056 + q
				kind = 4
			15:
				m.set_u16(10557732, m.u8(10557770 + q))
				src = 10560696 + q
				kind = 16


		if src >= 0:
			for i in m.u16(10557732):
				f541cb0(10556964 + i * 4, src + i * 4)
				m.set_u16(10557476 + i * 2, kind)
	var mode: = 0
	if loc == -1:
		mode = 3 if a3 == 170 else 2 if a3 == 1081 else 1
	if auto_answer == -1:
		list_open = {"p": p, "loc": loc, "mode": mode}
		present("list_open", list_open.duplicate())
	return 0




func f407540(i: int, n: int) -> int:
	m.set_u16(10557476 + i * 2, (m.u8(10557476 + i * 2) & 31) + n * 256)
	return 0






func f407440(i: int) -> int:
	var kind: = m.u8(10557476 + i * 2) & 31
	var entry: = m.u32(10556964 + i * 4)
	var bits: = kind
	if (entry & 524288) != 0:
		bits |= 32
	var prop: = f401a20(entry & 4095)
	if ((prop >> 20) & 31) != 0 and ((prop >> 20) & 31) < 21 and kind in [16, 4]:
		if call("f5421c0", entry & 4095) != 0 and (entry & 49152) == 0:
			bits |= 64
		if (entry & 1048576) != 0:
			bits |= 128
	if kind == 16:
		var mark: = m.u8(10561016 + (((entry >> 12) & 1) * 1706 + i) * 2)
		if mark == 1:
			bits |= 256
		elif mark == 2:
			bits |= 512
	if (entry & 4096) != 0:
		bits |= 1024
	return bits




func f413f50(_index: int, _loc_addr: int) -> int:
	return 0
