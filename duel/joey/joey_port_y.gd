class_name JoeyPortY
extends JoeyPortW




func _jy_chain(p: int, z: int, entry: int, kind: int) -> void :
	f5ba490((((z & 31) | (p << 15) | kind) << 16) | (entry & 4095), JoeyMem.ident(entry), 0)


func _jy_mark(p: int, z: int, entry: int) -> void :
	f578390(p, entry & 4095, z)


func _jy_link(p: int, z: int, ref: int) -> bool:
	if ref & 65535 == 65535:
		return false
	var target: = (ref & 65535) >> 8
	var link: = f56dc10(ref & 255, target, p, z)
	return m.u16(10837440 + (ref & 1) * 3396 + target * 144 + link * 2) & 15 == 1


func _jy_trigger(p: int, z: int, entry: int, action: String) -> bool:
	match action:
		"chain820", "chain20":
			_jy_chain(p, z, entry, 2080 if action == "chain820" else 32)
		"final":
			if _s32(f56a400(p)) < 0:
				return false
			_jy_chain(p, z, entry, 2080)
		"destroy":
			_jy_mark(p, z, entry)
			f5779d0(p, z, 0, 0)
		"return":
			if f569d50(p) != 1:
				return false
			_jy_mark(p, z, entry)
			if m.u8(JoeyMem.zone(p, z) + 6) & 1 == 0:
				f575190(p, z, 0, 0, 0)
			f579990(p, z, 17, 1)
		"heal_atk", "heal_def", "heal800":
			var def_mode: = m.u8(JoeyMem.zone(p, z) + 6) & 1
			if (action == "heal_atk" and def_mode != 0) or (action == "heal_def" and def_mode == 0):
				return false
			_jy_mark(p, z, entry)
			f5787f0(p, 800 if action == "heal800" else 1000)
		"damage300", "damage_other", "heal_other", "heal_hand":
			if action == "heal_hand" and _s32(f56d240(1 - p)) == -1:
				return false
			_jy_mark(p, z, entry)
			match action:
				"damage300": f5784e0(p, 300)
				"damage_other": f5784e0(1 - p, 500)
				_: f5787f0(1 - p, 1000)
		"linked":
			var ref: = f56fb40(p, z) & 65535
			if ref == 65535:
				return false
			_jy_mark(p, z, entry)
			f5784e0(ref & 255, 500)
		"linked_heal", "linked_destroy":
			var ref: = f56fb40(p, z)
			if not _jy_link(p, z, ref):
				return false
			if action == "linked_destroy" and m.u8(JoeyMem.zone(p, z) + 6) & 60:
				return false
			_jy_mark(p, z, entry)
			var q: = ref & 255
			var target: = (ref & 65535) >> 8
			if action == "linked_heal":
				f5787f0(p, f5be050(f56f690(q, target)))
			elif f56c460(q, target) == 0:
				var damage: = f56f690(q, target)
				f577840(q, target, int(q != p), entry & 4095)
				f5784e0(1 - p, damage)
			else:
				f577840(p, z, 0, entry & 4095)
		"insect":
			var count: = _s32(f56ce40(1 - p, 1))
			if count == 0:
				return false
			_jy_mark(p, z, entry)
			f5784e0(1 - p, count * 100)
		"token", "jam":
			if action == "token" and (f570af0(p) == 0 or f56a000(p) == 0):
				return false
			if action == "jam" and (f56db30(p, z, 761) == 0 or _s32(f56a030(p)) < 0 or f570b40(p) == 0):
				return false
			var at: = m.local(4)
			m.set_u32(at, (f402460(1923 if action == "token" else 1920) & 4095) | ((p & 1) << 12))
			_jy_mark(p, z, entry)
			f5ada20(p, at, 1, 0, 1, 0, 0)
			if action == "jam":
				f574900(p, z, 761, 0)
				return true
	return true


func _jy_scan(p: int, card: int, offset: int, limit: int, owner: int, action: String) -> int:
	while m.u16(_JS_WORK) & 32512 < limit * 256:
		var count: = (m.u32(_JS_WORK) >> 8) & 127
		var q: = p
		var z: = count + offset
		if owner == 1:
			q = 1 - p
		elif owner == 2:
			q = (count / 5) ^ p
			z = count % 5 + offset
		var entry: = m.u32(JoeyMem.zone(q, z))
		if f569790(q, z, card) != 0:
			if action == "damage500":
				_jy_mark(q, z, entry)
				f5784e0(p, 500)
				_js_next_zone()
				return 0
			if _jy_trigger(q, z, entry, action):

				if action != "jam":
					_js_next_zone()
				return 0
		_js_next_zone()
	return 1



func f5a4370(p: int) -> int:
	return _jy_scan(p, 552, 0, 5, 0, "chain820")



func f5a4480(p: int) -> int:
	return _jy_scan(p, 22, 0, 5, 0, "destroy")



func f5a4ab0(p: int) -> int:
	return _jy_scan(p, 761, 0, 10, 2, "jam")



func f5a4860(p: int) -> int:
	return _jy_scan(p, 1528, 5, 5, 1, "final")



func f5a4990(p: int) -> int:
	return _jy_scan(p, 1519, 0, 5, 1, "chain820")



func f5a6120(p: int) -> int:
	return _jy_scan(p, 1113, 0, 5, 0, "return")



func f5a6240(p: int) -> int:
	return _jy_scan(p, 1437, 0, 5, 0, "heal_atk")



func f5a6340(p: int) -> int:
	return _jy_scan(p, 1438, 0, 5, 0, "heal_def")



func f5a6440(p: int) -> int:
	return _jy_scan(p, 1441, 0, 5, 0, "heal800")



func f5a6630(p: int) -> int:
	if m.u16(_JS_WORK) & 32512 == 0:
		m.set_u16(_JS_WORK, (m.u16(_JS_WORK) & 34303) | 1280)
	return _jy_scan(p, 1533, 0, 10, 0, "insect")



func f5a6870(p: int) -> int:
	return _jy_scan(p, 1417, 5, 5, 0, "linked")



func f5a6990(p: int) -> int:
	return _jy_scan(p, 1419, 5, 5, 0, "linked")



func f5a7940(p: int) -> int:
	return _jy_scan(p, 731, 0, 5, 0, "chain20")



func f5a6030(p: int) -> int:
	return _jy_scan(p, 552, 0, 5, 0, "damage300")



func f5a6760(p: int) -> int:
	return _jy_scan(p, 1311, 5, 10, 2, "damage500")



func f5a6f90(p: int) -> int:
	return _jy_scan(p, 1170, 5, 5, 1, "linked_heal")



func f5a6dc0(p: int) -> int:
	return _jy_scan(p, 735, 5, 5, 1, "linked_destroy")



func f5a6cc0(p: int) -> int:
	return _jy_scan(p, 1302, 5, 5, 1, "damage_other")



func f5a6ab0(p: int) -> int:
	return _jy_scan(p, 1068, 5, 5, 1, "heal_other")



func f5a6bb0(p: int) -> int:
	return _jy_scan(p, 1093, 5, 5, 1, "heal_hand")



func f5a7800(p: int) -> int:
	return _jy_scan(p, 1426, 5, 5, 0, "token")



func f5a76e0(p: int) -> int:
	return _jy_scan(p, 1517, 0, 5, 1, "chain20")



func f59dbe0(index: int) -> int:
	var id: = f4022e0(index) & 65535
	var lo: = 0
	var hi: = 442
	var mid: = 221
	while true:
		var value: = m.u16(6213800 + mid * 24)
		if id == value:
			return mid
		if lo == hi:
			return 4294967295
		if value < id:
			lo = mid
		if id < value:
			hi = mid
		if (hi + lo) / 2 == mid:
			lo = hi
		mid = (hi + lo) / 2
	return 4294967295



var _jy_arities: Dictionary = {}


func _jy_effect(address: int, args: Array) -> int:
	var name: = "f%06x" % address
	if not _jy_arities.has(name):
		for method in get_method_list():
			if method.name == name:
				_jy_arities[name] = method.args.size()
				break
	if not _jy_arities.has(name):
		return _unported(address)
	var arity: = int(_jy_arities[name])
	var actual: = args.slice(0, arity)
	while actual.size() < arity:
		actual.append(0)
	return int(callv(name, actual))


func f59dd90(effect: int, target: int, flag: int) -> int:
	var row: = _s32(f59dbe0(m.u16(effect)))
	if row < 0:
		return 0
	var at: = 6213800 + row * 24
	var filter: = m.u32(at + 12)
	if filter != 0:
		var result: = _s32(_jy_effect(filter, [effect, target, flag]))
		if result == 0:
			return 0
		if result > 1:
			return 1
	var candidate: = m.u32(at + 8)
	if candidate == 0:
		return 1
	for p in 2:
		for z in 11:
			if _jy_effect(candidate, [effect, (z << 8) | p]) != 0:
				return 1
	return 0


func f57e0c0(index: int) -> int:
	f4022e0(index)
	var kind: = s16(f4025d0(index))
	f402740(index)
	var subtype: = s16(f402700(index))
	if kind == 21:
		return 3 - int(subtype != 1)
	if kind == 22:
		return int(subtype == 5) + 1
	var id: = f4022e0(index) & 65535
	return 2 if id in [1525, 57, 370, 371, 372, 1901] else 1


func f57c450(p: int, index: int) -> int:
	match f4022e0(index) & 65535:
		401, 954, 1030, 1070, 1071, 1183: return 1000
		1160: return 800
		1161, 1017: return 500
		1212, 1028: return f5be070(m.u16(JoeyMem.pl(p) + 4))
		419: return 5000
		505: return 3000
	return 0



func f57eac0(effect: int, target: int) -> int:
	var bits: = m.u16(effect + 2)
	var p: = ((bits >> 14) & 1) ^ (bits & 1)
	var special: = bits & 62 == 22
	var id: = s16(f4022e0(m.u16(effect)))
	if id != 81 and id != 390 and f56b440(m.u16(effect), (m.u16(effect + 4) & 8160) >> 5) != 0:
		if p == m.u32(JoeyMem.MODE) & 1:
			f45e240(16)
		return 0
	var kind: = s16(f4025d0(m.u16(effect)))
	if (kind == 21 and f5699c0(751) != 0) or (f567620(m.u16(effect), 4294967295) != 0 and f5699c0(1530) != 0):
		if p == m.u32(JoeyMem.MODE) & 1:
			f45e240(20)
		return 0
	if target != 0 and _s32(f57e0c0(m.u16(effect))) < _s32(f57e0c0(m.u16(target))):
		return 0
	var cost: = _s32(f57c450(p, m.u16(effect)))
	if special:
		cost += _s32(f5699c0(1078)) * 500
	if m.u16(JoeyMem.pl(p) + 4) <= cost:
		if p == m.u32(JoeyMem.MODE) & 1:
			f45e240(23)
		return 0
	return f59dd90(effect, target, int(special))


func f57ee80(packed: int, ident: int, data: int) -> int:
	var at: = m.local(20)
	var bits: = (((((packed >> 24) & 1) << 2) | ((packed >> 21) & 3)) << 6) | ((packed >> 25) & 63)
	bits = (((bits << 5) | ((packed >> 16) & 31)) << 1) & 65535
	m.set_u16(at, packed)
	m.set_u16(at + 2, bits | ((packed >> 31) & 1))
	m.set_u16(at + 4, (ident & 255) << 5)
	m.set_u32(at + 14, data << 16)
	m.set_u16(at + 18, data >> 16)
	if bits & 12288 == 4096 and m.u8(at + 2) & 62 < 21:
		if m.u8(JoeyMem.zone(m.u16(at + 2) & 1, (bits >> 1) & 31) + 140) & 32:
			return 0
	return f57eac0(at, 0)


func f581050(effect: int, target: int) -> int:
	var bits: = m.u16(effect + 2)
	if bits & 12288 == 8192:
		var p: = bits & 1
		if target != 0 or (bits ^ m.u8(JoeyMem.TURN)) & 1 or m.u32(10844140) & 1:
			return 0
		if f570b40(p) == 0 or f56a000(p) == 0 or m.u32(JoeyMem.pl(p) + 1744) & 16777216 == 0:
			return 0
		var id: = f4022e0(m.u16(effect))
		if f5709d0(p, id) == 0 or f599e30(p, id, 0) == 0:
			return 0
	return 1


func f582d80(effect: int, target: int) -> int:
	var bits: = m.u16(effect + 2)
	if bits & 12288 == 8192:
		var p: = bits & 1
		if target != 0 or (bits ^ m.u8(JoeyMem.TURN)) & 1 or m.u32(10844140) & 1:
			return 0
		var id: = f4022e0(m.u16(effect))
		if f5709d0(p, id) == 0 or f599e30(p, id, 0) == 0:
			return 0
	elif f56a140(((bits >> 14) & 1) ^ (bits & 1), bits & 1, (bits >> 1) & 31) == 0:
		return 0
	return 1


func f40cab0() -> int:
	return 10846884 + m.u16(10846882) * 4


func f5929d0() -> int:
	var loc: = _s32(m.u32(10833992))
	if loc >= 0 and loc < 12:
		f45e240(9)
	return 0


func f5b88a0() -> int:
	m.copy(10834012, 10833988, 12)
	return 0


func f5b88d0() -> int:
	return int(m.u32(10834020) != m.u32(10833996) or m.u32(10834012) != m.u32(10833988) or m.u32(10834016) != m.u32(10833992))


func f5bdbd0(p: int, loc: int, n: int) -> int:
	m.set_u32(10834000, p)
	m.set_u32(10834004, loc)
	m.set_u32(10834008, n)
	if loc == 0:
		if n == 10:
			m.set_u32(10834004, n)
			m.set_u32(10834008, loc)
			f5bee80(p, 0, 10)
			return 0
		if _s32(n) > 4:
			m.set_u32(10834008, n - 5)
			m.set_u32(10834004, 5)
	f5bee80(p, loc, n)
	return 0


func f5a0cd0() -> int:
	if f5beed0() != 0 and m.u8(10833492) & 2 == 0:
		if f5b88d0() != 0 or m.u16(10844164) & 1 == 0:
			m.set_u16(10844168, m.u16(10844168) & 65280)
			f5bf4b0()
			f5a0090()
		f5b88a0()
		if m.u16(10844164) & 1 == 0:
			m.set_u16(10844168, m.u16(10844168) & 65280)
			f5bf4b0()
		elif f5b8910() != 0:
			m.set_u16(10844164, m.u16(10844164) | 4)
			return 1
		return 1
	m.set_u16(10844164, m.u16(10844164) & 65534)
	m.set_u16(10844168, m.u16(10844168) & 65280)
	f5bf4b0()
	return 0


func f5a0dd0(p: int) -> int:
	if m.u16(10844152) == 0 or m.u32(JoeyMem.pl(p) + 1744) & 262144:
		return 0
	f5a0d60(10837348, p, 0, 1)
	return int(m.u16(JoeyMem.pl(p) + 14) != 0)


func f5a0d60(base: int, p: int, _unused: int, fresh: int) -> int:
	var at: = base + (p & 1) * 3396
	var old: = m.u16(at + 12)
	m.set_u16(at + 10, 0)
	if fresh != 0:
		m.set_u16(at + 12, 0)
	for z in 5:
		if f56b730(p, z, 1) != 0:
			m.set_u16(at + 10, m.u16(at + 10) | (1 << z))
	m.set_u16(at + 12, old)
	return 0


func _jy_windows(effect: int, target: int) -> int:
	if m.u32(10837140) & 32512 == 0:
		return int(f57e880(effect, target) != 0 and f57eac0(effect, target) != 0)
	var i: = 0
	while i < ((m.u32(10837140) >> 8) & 127):
		m.set_u16(effect + 2, ((m.u8(10837142 + i) & 63) << 6) | (m.u16(effect + 2) & 61503))
		m.copy(effect + 16, 10837160 + i * 4, 4)
		if f57e880(effect, target) != 0 and f57eac0(effect, target) != 0:
			return 1
		i += 1
	return 0


func f57e490(effect: int, target: int) -> int:
	if (m.u8(JoeyMem.MODE) ^ m.u8(effect + 2)) & 1 == 0:
		f45e240(4)
	if m.u16(effect) == 0:
		return 0
	var bits: = (m.u16(effect + 2) & 57343) | 4096
	m.set_u16(effect + 2, bits)
	if m.u8(JoeyMem.zone(bits & 1, (bits >> 1) & 31) + 6) & 2 == 0 or f568030(m.u16(effect)) == 0:
		return 0
	if m.u8(effect + 3) & 64 and f568310(m.u16(effect)) == 0:
		return 0
	if f402690(m.u16(effect)) == 0:
		if m.u8(effect + 2) & 62 < 10:
			return 0
		if f5709d0(0, 1312) != 0 and (((m.u16(effect + 2) >> 14) & 1) ^ (m.u16(effect + 2) & 1)) == m.u8(JoeyMem.MODE) & 1:
			f45e240(20)
	elif m.u8(effect + 2) & 62 > 9:
		return 0
	return _jy_windows(effect, target)


func f57e650(effect: int, target: int) -> int:
	if m.u16(effect) == 0:
		return 0
	if (m.u8(effect + 2) ^ m.u8(JoeyMem.MODE)) & 1 == 0:
		f45e240(4)
	m.set_u16(effect + 2, m.u16(effect + 2) & 53247)
	var bits: = m.u16(effect + 2)
	if bits & 16384:
		return 0
	if bits & 62 == 22:
		if f402690(m.u16(effect)) == 0:
			if f56a430(bits & 1, m.u16(effect)) == 0 or (bits ^ m.u8(JoeyMem.TURN)) & 1:
				return 0
			if s16(f4025d0(m.u16(effect))) != 22 or f5699c0(1180) != 0:
				return 0
		elif f5682d0(m.u16(effect)) == 0:
			return 0
	else:
		if f402690(m.u16(effect)) != 0 or bits & 62 < 10:
			return 0
		var flags: = m.u16(JoeyMem.zone(bits & 1, (bits >> 1) & 31) + 6)
		if flags & 2 or flags & 1024 == 0:
			return 0
	if f402690(m.u16(effect)) == 0 and f5709d0(0, 1312) != 0 and (((m.u16(effect + 2) >> 14) & 1) ^ (m.u16(effect + 2) & 1)) == m.u8(JoeyMem.MODE) & 1:
		f45e240(20)
	return _jy_windows(effect, target)


func f57e880(effect: int, target: int) -> int:
	var bits: = m.u16(effect + 2)
	var p: = ((bits >> 14) & 1) ^ (bits & 1)
	if target == 0:
		if _s32(f57e0c0(m.u16(effect))) < 2:
			var valid: = false
			if bits & 4032 == 0 or (f402690(m.u16(effect)) != 0 and m.u8(effect + 2) & 62 != 22):
				var id: = f4022e0(m.u16(effect)) & 65535
				valid = id in [1064, 416, 579, 1161]
				valid = valid or (m.u8(JoeyMem.TURN) & 1 == p and m.u32(JoeyMem.TURN) & 14 in [4, 8])
			if not valid:
				if p == m.u32(JoeyMem.MODE) & 1:
					f45e240(22)
				return 0
	else:
		if _s32(f57e0c0(m.u16(effect))) < _s32(f57e0c0(m.u16(target))) or _s32(f57e0c0(m.u16(effect))) < 2:
			return 0
		if f57ea00(bits & 1, (bits >> 1) & 31) != 0:
			return 0
	if m.u32(10844140) & 1 and f5683f0(m.u16(effect), (m.u16(effect + 2) & 4032) >> 6) == 0:
		if p == m.u32(JoeyMem.MODE) & 1:
			f45e240(21)
		return 0
	return 1


func f59de30(effect: int, target: int) -> int:
	var row: = _s32(f59dbe0(m.u16(effect)))
	if row < 0:
		return 1
	var address: = m.u32(6213816 + row * 24)
	return 1 if address == 0 else _jy_effect(address, [effect, target])


func f59de70(effect: int, target: int) -> int:
	var row: = _s32(f59dbe0(m.u16(effect)))
	if row < 0:
		return 1
	var address: = m.u32(6213820 + row * 24)
	return 1 if address == 0 else _jy_effect(address, [effect, target])


func f59deb0(effect: int, target: int) -> int:
	var row: = _s32(f59dbe0(m.u16(effect)))
	if row < 0:
		return 0
	var address: = m.u32(6213804 + row * 24)
	return 0 if address == 0 else _jy_effect(address, [effect, target]) & 65535




var phase_choice: = 0


func f481a10() -> int:
	return _frontier(4725264, [], phase_choice)


func f5bf800(text: int) -> int:
	m.set_u16(10836148, 0)
	m.set_u32(10827632, 0)
	m.set_u8(10827636, 1)
	return _frontier(6027264, [text], 0)


func f5bf9a0(kind: int, argument: int) -> int:
	m.set_u32(10827632, kind)
	m.set_u32(10827608, argument)
	return _frontier(6027680, [kind, argument], 0)


func f5bf9c0() -> int:
	return _frontier(6027712, [], 0)



func f57ea00(p: int, z: int) -> int:
	var spell_zone: = _s32(z) >= 5 and _s32(z) <= 10
	for pair in [[10837120, 10836802], [10837124, 10836162]]:
		for i in range(m.u16(pair[0])):
			var bits: = m.u16(pair[1] + i * 20)
			if (bits & 1) == p and (bits >> 1 & 31) == z and ( not spell_zone or (bits & 12288) == 0):
				return 1
	return 0



func f5bd090(op: int, source: int, count: int) -> int:
	var packet: = m.local(256)
	m.set_u16(packet, op)
	if _s32(count) > 0:
		m.copy(packet + 2, source, count)
	f5bd0f0(op & 65535, 1)
	f443e40(packet, (count + 2) & 4294967295)
	return 0



func f5bd0f0(op: int, sent: int) -> int:
	if op in [61442, 61443, 61505, 61506, 61521, 61522, 61523, 
			61524, 61525, 61526, 61530, 61531, 61553, 61555, 
			61569, 61570, 61585, 61586, 61601, 61602]:
		var state: = m.u32(10846816)
		var signed_counter: = _s32((state & 4292870144) << 7) >> 7
		var delta: = 2097152 if sent != 0 else -2097152
		m.set_u32(10846816, state ^ ((signed_counter + delta ^ state) & 31457280))
	return 0




func f44b9e0(result: int) -> int:
	return f44baf0(result)


func f44baf0(result: int) -> int:
	var kind: = m.u32(6238868)
	if kind not in [0, 1, 3]:
		return 0
	m.set_u8(6238807 + m.u8(6238811), result)
	if kind != 1:
		m.set_u32(6238804, result)
		return 0
	var count: = m.u8(6238811)
	var wins: = [0, 0, 0, 0]
	for i in range(count):
		wins[m.u8(6238808 + i) & 3] += 1
	var lead: int = wins[1] - wins[2]
	if lead == 2 or (count == 3 and lead == 1):
		m.set_u32(6238804, 1)
	elif lead == -2 or (count == 3 and lead == -1):
		m.set_u32(6238804, 2)
	elif count == 3 and lead == 0:
		m.set_u32(6238804, 3)
	return 0



func _c5b9470_2a() -> int:
	return f408470(1)


func _c5b9470_2b() -> int:
	return f408470(0)


func _c5b9470_2d() -> int:
	return f404920(0)


func _c5b9470_2e() -> int:
	return f404920(1)


func _c5b9470_2f() -> int:
	return f404920(2)


func _c5b9470_30() -> int:
	return f404920(3)


func _c5b9470_31() -> int:
	return f404920(4)


func _c5b9470_32() -> int:
	return f404920(5)
