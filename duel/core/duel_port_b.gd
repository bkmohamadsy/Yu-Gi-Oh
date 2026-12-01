class_name DuelPortB
extends DuelPortA







static func _s32(v: int) -> int:
	v &= 4294967295
	return v - 4294967296 if v >= 2147483648 else v






func f42e820(a1: int, kind: int, a3: int) -> int:
	present("card_list", {"a1": a1, "kind": _s32(kind), "a3": a3})
	return 0





func f42fda0(answer: int) -> int:
	f540d80(answer)
	return 0





var _dialog_constructor_closed: = false

func f431ee0(text: int) -> int:
	_dialog_constructor_closed = input_right_held()
	if _dialog_constructor_closed:
		return f42fda0(0)
	present("dialog", {"type": 1, "text": text})
	return 0


func f432050(text: int, n: int, default: int) -> int:
	default = _s32(default)
	_dialog_constructor_closed = default >= 0 and input_right_held()
	if _dialog_constructor_closed:
		return f42fda0(default)
	present("dialog", {"type": n, "text": text, "options": n, "default": default})
	return 0




func f437530() -> int:
	var track: = 536870916
	var diff: = m.u16(10561176) - m.u16(10557764)
	if game_mode == 6:
		track = 536870915
	elif diff > 2999:
		track = 536870919
	elif diff < -2999:
		track = 536870918
	elif game_mode == 1:
		track = 536870917
	present("bgm", {"track": track})
	return 0



func f4376e0() -> int:
	return f437530()




func f465480(p: int, a2: int, a3: int) -> int:
	present("zone_marker", {"type": 0, "p": p & 1, "zone": a2 + a3})
	return 0




func f465550(p: int, a2: int, a3: int) -> int:
	present("zone_marker", {"type": 1, "p": p & 1, "zone": a2 + a3})
	return 0



func f465640(p: int, z: int, v: int) -> int:
	present("zone_marker", {"type": 2, "p": p & 1, "zone": z, "value": v & 511})
	return 0





func f4437a0(index: int) -> int:
	if _s32(index) < 15:
		help_index = _s32(index)
	return 0




func f464d20() -> int:
	present("zone_marker_clear", {})
	return 0



func f465720(p: int, z: int) -> int:
	return f465480(p, z, 0)



func f465740(p: int, z: int) -> int:
	return f465550(p, z, 0)



func f465760(p: int, z: int, v: int) -> int:
	return f465640(p, z, v)





func f53aca0() -> int:
	dispatch()
	return 0







func f53b960(list: int, code: int, extra: int) -> int:
	code &= 4294967295
	extra &= 4294967295
	if (code & 65535) == 0:
		return code
	if (m.u8(10576257) & 1) != 0 and (m.u8(10564594) & 1) != 0:

		var v: = (code & 2147483647) if (code & 2147483648) != 0 else (code | 2147483648)
		var buf: = m.local(12)
		m.set_u16(buf, list)
		m.set_u16(buf + 2, v)
		m.set_u16(buf + 4, v >> 16)
		m.set_u16(buf + 6, extra)
		m.set_u16(buf + 8, extra >> 16)
		return f53ea40(61554, buf, 10)
	var e: int
	if list == 0:
		e = 10574848 + m.u16(10575810) * 20
	else:
		e = 10575488 + m.u16(10575808) * 20
	m.set_u8(e + 4, m.u8(e + 4) & 224)
	m.set_u16(e, code)
	m.set_u16(e + 6, extra)
	var packed: = ((((((code >> 16) & 31) | ((code >> 25) << 6)) << 3)\
	| ((code >> 21) & 7)) << 1) | ((code >> 31) & 1)
	m.set_u16(e + 2, packed)
	m.set_u16(e + 8, extra >> 16)
	if list == 0:
		m.set_u16(10575810, m.u16(10575810) + 1)
	else:
		m.set_u16(10575808, m.u16(10575808) + 1)
	var w: = m.u16(e + 2)
	if (w & 1008) > 160:
		return w & 1008
	var at: = 10557932 + (w & 1) * PS + ((w >> 4) & 63) * 148
	m.set_u8(at, m.u8(at) | 1)
	return at



func f53baa0(code: int, extra: int) -> int:
	f53b960(0, code, extra)
	return 0







func f53f7e0(p: int, loc: int, i: int) -> int:
	m.set_u32(10576304, p)
	m.set_u32(10576308, loc)
	m.set_u32(10576312, i)
	if loc == 0:
		if i == 10:
			m.set_u32(10576308, i)
			m.set_u32(10576312, loc)
		elif _s32(i) >= 5:
			m.set_u32(10576312, i - 5)
			m.set_u32(10576308, 5)
	present("cursor", {"p": p, "loc": loc, "i": i})
	return 0



func f5407d0() -> int:
	return 10556576



func f540a50() -> int:
	return 1 if (m.u32(f5407d0() + 8) & 513) != 0 else 0



func f540a70() -> int:
	return 1 if (m.u32(f5407d0() + 8) & 1282) != 0 else 0




func f540d80(answer: int) -> int:
	m.set_u16(10576248, answer)
	f53f7e0(m.u32(10576292), m.u32(10576296), m.u32(10576300))
	return 0






func f540db0() -> int:


	if not dialog_open.is_empty() or not list_open.is_empty():
		return 1
	if m.u8(10550024) == 0:
		return 0
	_dialog_constructor_closed = false
	var kind: = m.u32(10550020)
	var arg: = m.u32(10550016)
	match kind:
		0:
			present("dialog", {"type": 0, "text": _dialog_msg})
		1:
			f431ee0(0)
		2:
			f432050(0, 2, -1)
		3:
			f432050(0, 3, arg)
		4, 5:
			f431ee0(0)
		6:
			present("dialog", {"type": 6, "text": _dialog_msg, "card": arg})
		7, 8:
			present("dialog", {"type": kind, "text": _dialog_msg})
		9:
			present("dialog", {"type": 9, "text": _dialog_msg, "arg": arg})
		_:
			f431ee0(0)
	if _dialog_constructor_closed:
		pass
	elif auto_answer != -1:
		f540d80(scripted_answer())
	else:








		var t: = kind if kind in [0, 2, 3, 6, 7, 8, 9] else 1
		dialog_open = {"type": t, "msg": _dialog_msg, "subs": dialog_subs_for_scene(), 
			"buttons": {0: 0, 1: 2, 2: 2, 3: 3, 6: 2, 7: 2}.get(t, 0), 
			"default": arg if t == 3 else -1}
		match t:
			4, 5:
				dialog_open["icon_arg"] = arg
			6:
				dialog_open["card"] = arg & 65535
				dialog_open["defense_face_down"] = (arg & 4294901760) != 0
			8:
				dialog_open["count"] = m.u8(10576129)
			9:
				dialog_open["level"] = arg
		present("dialog_open", dialog_open.duplicate())
	m.set_u8(10550024, 0)
	return 1





func f5417e0(msg: int) -> int:
	m.set_u8(10576250, 0)
	m.set_u8(10576251, 0)
	m.set_u8(10576252, 0)
	m.set_u8(10576253, 0)
	m.set_u16(10576248, 0)
	m.set_u32(10550020, 0)
	_dialog_msg = msg
	_dialog_subs = []
	present("dialog_text", {"msg": msg})
	m.set_u8(10550024, 1)
	return 0






func f542280(index: int) -> int:
	if ((f401a20(index) >> 20) & 31) < 21:
		if (f541950(index) & 65535) == 2:
			return 1
	return 0



func f542c70(p: int, z: int, i: int) -> int:
	var zone: = 10557788 + (p & 1) * PS + z * 148
	i = _s32(i)
	var n: = m.u16(zone + 136)
	if i < n:
		n = (n - 1) & 65535
		m.set_u16(zone + 136, n)
		if i < n:
			var at: = zone + 8 + i * 2
			while true:
				m.set_u16(at, m.u16(at + 2))
				m.set_u16(at + 64, m.u16(at + 66))
				i += 1
				at += 2
				if i >= m.u16(zone + 136):
					break
	return 0



func f542f50(p: int, card_id: int) -> int:
	var count: = 0
	for z in 5:
		if (m.u8(10557794 + (p & 1) * PS + z * 148) & 2) != 0:
			if (f545c40(p, z) & 65535) == (card_id & 65535):
				count += 1
	return count



func f542fb0(p: int) -> int:
	var zone: = 10558528 + (p & 1) * PS
	for z in range(5, 10):
		if (m.u32(zone) & 4095) != 0 and (m.u8(zone + 6) & 2) != 0:
			if s16(f401a70(m.u16(zone) & 4095)) == 954:
				return 1
		zone += 148
	return 0



func f543010(p: int, card_id: int) -> int:
	var count: = 0
	for z in 5:
		var zone: = 10557788 + (p & 1) * PS + z * 148
		if (m.u16(zone) & 4095) != 0 and (m.u8(zone + 6) & 2) != 0:
			if s16(f401a70(m.u16(zone) & 4095)) == s16(card_id):
				count += 1
	return count



func f543130(p: int, card_id: int, pos: int) -> int:
	var count: = 0
	for z in 5:
		var zone: = 10557788 + (p & 1) * PS + z * 148
		if (m.u32(zone) & 4095) != 0 and (m.u16(zone + 6) & 2) != 0\
		and (m.u16(zone + 6) & 1) == (pos & 65535):
			if s16(f401a70(m.u16(zone) & 4095)) == s16(card_id):
				count += 1
	return count



func f5431b0(p: int) -> int:
	var count: = 0
	for z in 5:
		if (m.u32(10557788 + (p & 1) * PS + z * 148) & 4095) != 0:
			count += 1
	return count




func f5431f0(p: int, face_up: int, not_bit0: int) -> int:
	var count: = 0
	for z in 5:
		var zone: = 10557788 + (p & 1) * PS + z * 148
		if (m.u32(zone) & 4095) != 0:
			var ok1: = face_up == 0 or (m.u8(zone + 6) & 2) != 0
			var ok2: = not_bit0 == 0 or (m.u8(zone + 6) & 1) == 0
			if ok1 and ok2:
				count += 1
	return count




func f543260(p: int, z: int) -> int:
	p &= 1
	var zone: = 10557788 + p * PS + z * 148
	if (m.u32(zone) & 4095) != 0:
		return 0
	if ((1 << (z & 31)) & 255 & m.u8(10557782 + p * PS) & 31) != 0:
		return 0
	var i: = 0
	if m.u16(zone + 136) != 0:
		while true:
			if m.u8(zone + 72 + i * 2) == 2:
				var link: = m.u16(zone + 8 + i * 2)
				var other: = m.u16(DuelMem.zone(link & 1, (link >> 8) & 255)) & 4095
				if other != 0 and s16(f401a70(other)) == 1320:
					return 0
			i += 1
			if i >= m.u16(zone + 136):
				break
	return 1



func f543330(p: int) -> int:
	var count: = 0
	for z in 5:
		if f543260(p, z) != 0:
			count += 1
	return count



func f543360(p: int) -> int:
	for z in 5:
		if f543260(p, z) != 0:
			return z
	return -1




func f543390(p: int, z: int) -> int:
	var zone: = 10557788 + (p & 1) * PS + z * 148
	if (m.u16(zone) & 4095) != 0:
		if ((f401a20(m.u16(zone) & 4095) >> 20) & 31) < 21:
			if f542f30(0, 1418) < 1:
				return 1 if f542f30(1, 1418) < 1 else 0
	return 0




func f543400(p: int, skip: int) -> int:
	if f542f30(0, 1418) >= 1:
		return 0
	if f542f30(1, 1418) >= 1:
		return 0
	var count: = 0
	for z in 5:
		if (m.u16(10557788 + (p & 1) * PS + z * 148) & 4095) != 0 and z != skip:
			if f543390(p, z) != 0:
				count += 1
	return count




func f543480(p: int, face_up: int, face_down: int, with_field: int) -> int:
	var count: = 0
	var limit: = (1 if with_field != 0 else 0) + 10
	var i: = 5
	if limit > 5:
		p &= 1
		var z: = 5
		while true:
			var zone: = 10557788 + z * 148 + p * PS
			if (m.u32(zone) & 4095) != 0:
				var up: = (m.u8(zone + 6) & 2) != 0
				var ok: = false
				if face_up == 0:
					ok = ( not up) if face_down != 0 else true
				elif face_down != 0:
					ok = true
				else:
					ok = up
				if ok:
					count += 1
			i += 1
			z = i & 65535
			if z >= limit:
				break
	return count




func f543520(p: int, z: int) -> int:
	if (m.u32(10557788 + z * 148 + (p & 1) * PS) & 4095) != 0:
		return 0
	return 1 if ((m.u16(10557780 + (p & 1) * PS) >> 2) & 1023 & (1 << (z & 31))) == 0 else 0



func f543570(p: int) -> int:
	for z in range(5, 10):
		if f543520(p, z) != 0:
			return z
	return -1






func f543610(p: int, z: int, banish: int) -> int:
	var zone: = 10557788 + (p & 1) * PS + z * 148
	if banish != 0:
		f5443a0(zone)
	else:
		f544300(zone)
	f542c40(p, z)
	return 0




func f543670(p: int, z: int) -> int:
	var link: = ((z & 255) << 8) | (p & 255)
	for pl in 2:
		for zz in 5:
			var zone: = 10557788 + (pl & 1) * PS + zz * 148
			if m.u16(zone + 136) == 0:
				continue
			var i: = 0
			while true:
				match m.u8(zone + 72 + i * 2):
					1, 2, 5, 7, 10:
						if m.u16(zone + 8 + i * 2) == link:
							f542c70(pl, zz, i)
							i -= 1
				i += 1
				if i >= m.u16(zone + 136):
					break
	return 0




func f543740(p: int, z: int) -> int:
	f544300(10557788 + (p & 1) * PS + z * 148)
	f543670(p, z)
	f542c40(p, z)
	return 0



func f543780(p: int, z: int) -> int:
	f5443a0(10557788 + (p & 1) * PS + z * 148)
	f542c40(p, z)
	return 0




func f5437c0(p: int, z: int) -> int:
	var zone: = 10557788 + (p & 1) * PS + z * 148
	if f542280(m.u16(zone) & 4095) == 0:
		f544c50((m.u32(zone) >> 12) & 1, zone)
	else:
		f5425e0((m.u32(zone) >> 12) & 1, zone)
	f543670(p, z)
	f542c40(p, z)
	return 0




func f543840(p: int, z: int) -> int:
	var zone: = 10557788 + (p & 1) * PS + z * 148
	if f542280(m.u16(zone) & 4095) == 0:
		f542520((m.u32(zone) >> 12) & 1, zone)
	else:
		f5425e0((m.u32(zone) >> 12) & 1, zone)
	f543670(p, z)
	f542c40(p, z)
	return 0
