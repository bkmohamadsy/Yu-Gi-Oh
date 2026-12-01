class_name JoeyPortZM
extends JoeyPortZL


const _ZM_ENTRIES: = 10846884
const _ZM_KINDS: = 10847396
const _ZM_COUNT: = 10847652


func _zm_fusion_row(index: int) -> Array:
	var id: = f4022e0(index) & 65535
	if id > 1999: id -= 2000
	for table in [[6213392, 6213704, 6, 2], [6213704, 6213728, 8, 3]]:
		for at in range(table[0], table[1], table[2]):
			if m.u16(at) == id: return [at, table[3]]
	return []


func f5918c0(index: int, material: int) -> int:
	var row: = _zm_fusion_row(index)
	material &= 65535
	if not row.is_empty() and material < row[1]:
		return f402460(m.u16(row[0] + 2 + material * 2))


	return 0


func f5919b0(index: int) -> int:
	var row: = _zm_fusion_row(index)
	return 0 if row.is_empty() else int(row[1])


func f591ca0(player: int, ref: int) -> int:
	if ref & 32768: return m.u32(JoeyMem.pl(player) + JoeyMem.P_HAND + (ref & 4095) * 4) & 4095
	if ref & 16384: return m.u32(JoeyMem.zone(player, ref & 4095)) & 4095
	return ref & 4294901760


func f591a10(player: int, card_id: int, exclude_a: int, exclude_b: int) -> int:
	card_id &= 65535
	for substitute in 2:
		for hand in 2:
			var count: = m.u8(JoeyMem.pl(player) + JoeyMem.P_HAND_N) if hand else 5
			for slot in count:
				var at: = JoeyMem.pl(player) + JoeyMem.P_HAND + slot * 4 if hand else JoeyMem.zone(player, slot)
				var entry: = m.u32(at)
				var index: = entry & 4095
				if index == 0: continue
				if not hand and f56c460(player, slot) != 0: continue
				if f56b440(index, JoeyMem.ident(entry)) != 0: continue
				var matches: = f568580(index) != 0 if substitute else ((f4022e0(index) & 65535) in [card_id, card_id + 2000])
				var ref: = slot + (32768 if hand else 16384)
				if matches and ref != (exclude_a & 65535) and ref != (exclude_b & 65535): return ref
	return 65535


func f591d10(player: int, index: int, out: int) -> int:
	if (f4025d0(index) & 65535) >= 21 or (f402740(index) & 65535) != 2: return 0
	if f56b440(index & 65535, 4294967295) != 0: return 0
	var row: = _zm_fusion_row(index)
	if row.is_empty(): return 0
	var refs: Array[int] = []
	for i in int(row[1]):
		var ref: = f591a10(player, m.u16(row[0] + 2 + i * 2), refs[0] if refs.size() else 65535, refs[1] if refs.size() > 1 else 65535)
		refs.append(ref & 65535)
		m.set_u16(out + (int(row[1]) - i - 1) * 2, ref)
	if refs.has(65535): return 0
	var substitutes: = 0
	for ref in refs:
		substitutes += int(f568580(f591ca0(player, ref)) != 0)
	if substitutes > 1: return 0
	if _s32(f56a030(player)) >= 0: return 1
	for ref in refs:
		if ref & 16384 and f569e10(player, ref & 4095) != 0: return 1
	return 0


func _zm_add(entry: int, kind: int) -> void :
	var count: = m.u16(_ZM_COUNT)
	m.set_u32(_ZM_ENTRIES + count * 4, entry)
	m.set_u16(_ZM_KINDS + count * 2, kind)
	m.set_u16(_ZM_COUNT, count + int(count < 127))


func _zm_source(player: int, kind: int) -> Array:
	var base: = JoeyMem.pl(player)
	match kind:
		1: return [base + JoeyMem.P_HAND, m.u8(base + JoeyMem.P_HAND_N)]
		2: return [base + JoeyMem.P_DECK, m.u8(base + JoeyMem.P_DECK_N)]
		4: return [base + JoeyMem.P_GRAVE, m.u8(base + JoeyMem.P_GRAVE_N)]
		8: return [base + JoeyMem.P_FUSION, m.u8(base + JoeyMem.P_FUSION_N)]
		16: return [base + JoeyMem.P_BANISH, m.u8(base + JoeyMem.P_BANISH_N)]
	return [0, 0]


func _zm_accept(player: int, selector: int, extra: int, side: int, slot: int, at: int) -> bool:
	var entry: = m.u32(at)
	var index: = entry & 4095
	match selector:
		170, 1018, 419, 505, 1512, 1024, 1081: return true
		15: return (f4022e0(index) & 65535) == 1202
		317: return (f4022e0(index) & 65535) in [61, 62, 1249]
		424, 1114, 1115, 1307: return (f4022e0(index) & 65535) == selector
		401, 1040: return (f4022e0(index) & 65535) in [1003, 1034]
		101: return (f4025d0(index) & 65535) == 21
		427, 1091, 1202: return (f4025d0(index) & 65535) == 22
		47: return (f4025d0(index) & 65535) < 21 and (f4027b0(index) & 65535) < 1501
		573: return (f4025d0(index) & 65535) < 21 and (f402800(index) & 65535) < 1501
		945:
			return f402690(index) == 0 and not ((f4022e0(index) & 65535) >= 1541 and (f4022e0(index) & 65535) <= 1544)
		1011, 1511: return f402690(index) != 0
		1008, 1095, 1159, 1160, 1520:
			return (f4025d0(index) & 65535) < 21 and f599e00(side, slot) != 0
		1003, 1034, 1547: return f591d10(player, index, m.local(8)) != 0
		1054:
			return (f4025d0(index) & 65535) < 21 and (f4027b0(index) & 65535) < 1501 and f570b70(player, index) != 0
		1109: return (f4025d0(index) & 65535) < 21 and (f402740(index) & 65535) == 3
		1116: return f402690(index) != 0 and f599e00(player, slot) != 0 and JoeyMem.ident(entry) != extra
		1122: return (f4025d0(index) & 65535) == 22 and (f402700(index) & 65535) == 6
		1147: return f402690(index) != 0 and (f4027b0(index) & 65535) < 1501 and f567990(index) == 0
		1212: return (f4022e0(index) & 65535) in [34, 1210, 2034]
		1240: return (f4022e0(index) & 65535) == 746
		1241: return (f4022e0(index) & 65535) in [746, 1240]
		1318: return (f4025d0(index) & 65535) == 10 and (f4026c0(index) & 65535) == extra and f570b70(player, index) != 0
		1328: return (f4022e0(index) & 65535) == 762 and f570be0(player, at) == 0
		1421, 1430, 1433, 1444: return f402690(index) != 0 and (entry & 2097152) != 0
		1439: return (f4025d0(index) & 65535) == 22 and (entry & 4194304) != 0
		1513, 1532: return (f4025d0(index) & 65535) < 21
		1514: return (f4025d0(index) & 65535) == 3
		1515, 1516, 1517, 1518, 1519:
			return (f4025d0(index) & 65535) < 21 and (f402650(index) & 65535) == (f402650(f402460(selector)) & 65535)
		1524: return (entry & 1572864) == 1048576
		1549: return (f4025d0(index) & 65535) < 21 and m.u8(JoeyMem.pl(player) + 3208 + slot * 2) != 128
		1108, 1110, 1117, 1119, 1120, 1123:
			var attributes: = {1108: 5, 1110: 4, 1117: 1, 1119: 3, 1120: 6, 1123: 2}
			return (f4025d0(index) & 65535) < 21 and (f4027b0(index) & 65535) < 1501 and (f402650(index) & 65535) == attributes[selector] and f570b70(player, index) != 0
	return false


func _zm_collect(player: int, selector: int, extra: int, side: int, kind: int, limit: int = 256) -> void :
	var source: = _zm_source(side, kind)
	for slot in mini(int(source[1]), limit):
		var at: = int(source[0]) + slot * 4
		if _zm_accept(player, selector, extra, side, slot, at): _zm_add(m.u32(at), kind)


func _zm_filter(player: int, allow_toons: bool, keep_top: bool) -> int:
	if m.u16(_ZM_COUNT) != 0 and not allow_toons and f569cb0(player) == 0:
		var i: = 0
		while i < m.u16(_ZM_COUNT):
			if f5675f0(m.u16(_ZM_ENTRIES + i * 4) & 4095) == 0:
				i += 1
			else:
				for j in range(i, m.u16(_ZM_COUNT) - 1):
					m.set_u32(_ZM_ENTRIES + j * 4, m.u32(_ZM_ENTRIES + (j + 1) * 4))
					m.set_u16(_ZM_KINDS + j * 2, m.u16(_ZM_KINDS + (j + 1) * 2))
				m.set_u16(_ZM_COUNT, m.u16(_ZM_COUNT) - 1)
	if not keep_top:
		var i: = 0
		while i < m.u16(_ZM_COUNT):
			if m.u16(_ZM_KINDS + i * 2) == 2 and f570be0(player, _ZM_ENTRIES + i * 4) != 0:

				for j in range(i, m.u16(_ZM_COUNT)):
					m.set_u32(_ZM_ENTRIES + j * 4, m.u32(_ZM_ENTRIES + (j + 1) * 4))
					m.set_u16(_ZM_KINDS + j * 2, m.u16(_ZM_KINDS + (j + 1) * 2))
				m.set_u16(_ZM_COUNT, m.u16(_ZM_COUNT) - 1)
			else: i += 1
	return m.u16(_ZM_COUNT)


func f599e30(player: int, code: int, extra: int) -> int:
	var selector: = code & 65535
	m.set_u16(_ZM_COUNT, 0)
	var own: = player & 1
	var opponent: = own ^ 1
	if selector == 65535:
		var kinds: = {12: 8, 13: 2, 14: 4, 15: 16}
		if not kinds.has(extra): return 0
		var kind: int = kinds[extra]
		var source: = _zm_source(own, kind)
		m.set_u16(_ZM_COUNT, source[1])
		var i: = 0
		while i < m.u16(_ZM_COUNT):
			f5675c0(_ZM_ENTRIES + i * 4, source[0] + i * 4)
			m.set_u16(_ZM_KINDS + i * 2, kind)
			i += 1
		return m.u16(_ZM_COUNT)
	var allow_toons: = selector in [47, 170, 573, 1011, 1018, 1024, 1081, 1414, 1421, 1430, 1433, 1444, 1511, 1513, 1514, 1515, 1516, 1517, 1518, 1519, 1532, 1549]
	match selector:
		15, 317:
			_zm_collect(player, selector, extra, own, 1)
			_zm_collect(player, selector, extra, own, 2)
		170, 1018:
			_zm_collect(player, selector, extra, opponent if selector == 1018 else own, 2, 5)
		419, 505, 1512, 1003, 1034, 1547:
			_zm_collect(player, selector, extra, own, 8)
		1008:
			_zm_collect(player, selector, extra, own, 4)
			_zm_collect(player, selector, extra, opponent, 4)
		1024:
			_zm_collect(player, selector, extra, opponent, 4)
			_zm_collect(player, selector, extra, own, 4)
		1011, 1091, 1511:
			_zm_collect(player, selector, extra, opponent, 4)
		1081:
			if extra == 0: _zm_collect(player, selector, extra, own, 2)
			else:
				var source: = _zm_source(opponent, 2)
				for i in 5:
					var slot: = 0
					while slot < int(source[1]) and (m.u32(source[0] + slot * 4) & 4095) != m.u16(10844180 + i * 2): slot += 1
					_zm_add(m.u32(source[0] + slot * 4), 2)
		1414:
			for i in 3: _zm_add(m.u32(JoeyMem.pl(opponent) + JoeyMem.P_HAND + m.u16(10844180 + i * 2) * 4), 1)
		1546:
			var substitute_used: = false
			var source: = _zm_source(own, 4)
			for material in range(f5919b0(extra) - 1, -1, -1):
				var found: = false
				for slot in int(source[1]):
					var entry: = m.u32(source[0] + slot * 4)
					if f599e00(player, slot) == 0 or (entry & 1572864) == 0: continue
					if f5674e0(entry & 4095, f5918c0(extra, material)) == 0: continue
					var duplicate: = false
					for i in m.u16(_ZM_COUNT):
						if m.u32(_ZM_ENTRIES + i * 4) == entry: duplicate = true;break
					if not duplicate: _zm_add(entry, 4);found = true;break
				if not found and not substitute_used:
					for slot in int(source[1]):
						var entry: = m.u32(source[0] + slot * 4)
						if f599e00(player, slot) != 0 and (entry & 1572864) != 0 and f568580(entry & 4095) != 0:
							substitute_used = true;_zm_add(entry, 4);break
		1549:
			_zm_collect(player, selector, extra, own, 16)
		101, 401, 427, 1095, 1116, 1147, 1159, 1160, 1241, 1421, 1430, 1433, 1439, 1444, 1513, 1514, 1515, 1516, 1517, 1518, 1519, 1520, 1524, 1532:
			_zm_collect(player, selector, extra, own, 4)
		47, 424, 573, 945, 1040, 1054, 1108, 1109, 1110, 1114, 1115, 1117, 1119, 1120, 1122, 1123, 1202, 1212, 1240, 1307, 1318, 1328:
			_zm_collect(player, selector, extra, own, 2)
		_: return 0
	return _zm_filter(player, allow_toons, selector in [170, 1018])
