class_name DuelPortF
extends DuelPortE


func f53de40(p: int, id: int, z: int) -> int:
	var step: = m.u8(10564646)
	if step == 0:
		f54eed0(p, f401ad0(id), z)
		m.set_u8(10564646, 1)
		return 0
	if step != 1:
		m.set_u16(10564648, m.u16(10576248))
		return 1



	if (id & 65535) == 1161:
		f5417e0(9)
	elif (id & 65535) == 1517 or (id & 65535) == 1519:
		f5417e0(10)
	f540d60(1, 0)
	m.set_u8(10564646, 2)
	return 0


func f53dee0(p: int) -> int:
	var step: = m.u8(10564646)
	if step == 0:
		m.set_u16(10564648, 0)
		var eligible: = false
		var a: = DuelMem.pl(p & 1)
		for hand in m.u8(a + 2):
			var card: = m.u32(a + 1652 + hand * 4)
			if ctype(card & 4095) == 22 and (card & 262144) == 0:
				eligible = true
				break
		if not eligible:
			return 1
		if p != 0:
			m.set_u16(10564648, 1)
			for hand in m.u8(DuelMem.pl(1) + 2):
				if ctype(m.u16(DuelMem.pl(1) + 1652 + hand * 4) & 4095) == 22:
					f54e680(1, hand, 1, 1)
					return 1
			m.set_u16(10564648, 0)
			return 1

		f5417e0(11)
		f540d60(1, 0)
		m.set_u8(10564646, 1)
		return 0
	if step == 1:
		if m.u16(10576248) == 0:
			m.set_u16(10564648, 0)
			return 1
		f5417e0(12)
		m.set_u8(10564646, 2)
		return 0
	if (m.u32(10556584) & 258) != 0:
		m.set_u8(10564646, 0)
		return 0
	if f57a060(1) != 0:
		var hand: = m.u32(10576300)
		var card: = m.u32(DuelMem.pl(0) + 1652 + hand * 4)
		if ctype(card & 4095) == 22 and (card & 393216) == 0 and f579890() != 0:
			m.set_u16(10564648, 1)
			f54e680(0, hand, 1, 1)
			return 1
	return 0


func f53f860(index: int) -> int:
	var total: = 0
	for pair in [[10556096, 10556316], [10556286, 10556320]]:
		for i in m.u16(pair[1]):
			if m.u16(pair[0] + i * 2) == (index & 65535):
				total += 1
	return total


func f53a400() -> int:
	var action: = (m.u32(10564616) >> 2) & 15
	var p: = m.u8(10564623) & 1
	var loc: = m.u8(10564623) >> 1
	var z: = m.u8(10564624)
	var index: = m.u16(10564612)
	match action:
		0: return invoke_original(5695200, [1, 0])
		1:
			if loc == 0:
				return f56ffe0()
		2:
			m.set_u8(10564596, 2)
			m.set_u8(10564621, 0)
			m.set_u16(10556608, m.u16(10556608) ^ (((z << 8) ^ m.u16(10556608)) & 1792))
			m.set_u32(10564616, m.u32(10564616) & 4294967293)
			return action
		3:
			var packed: = m.u16(10564622)
			match loc:
				0:
					var id: = f401a70(index)
					if id in [390, 81, 365]:
						if m.u8(10564621) == 0:
							var result: = f54ea40(p, z)
							if result != 0:
								m.set_u8(10564621, 1)
								return result
						elif m.u8(10564621) == 1:
							var id2: int = {81: 741, 365: 368, 390: 391}[id]
							var card: = m.local(4)
							if f5428a0(p, id2, card) != 0:
								f57cc50(p, card, 1, 1, 13, 0)
								m.set_u8(10564621, 2)
								return 2
						_f_card_action_finish()
						return 0
					var special: = id == 416 or id == 579
					var code: = ((z + loc) & 31) << 16 | ((packed & (4294967048 if special else 4294967040)) << 23) | index | (71303168 if special else 4194304)
					var result: = f53baa0(code, 0)
					_f_card_action_finish()
					return result
				5:
					if (m.u8(DuelMem.zone(p, z + 5) + 6) & 2) == 0:
						issue((packed & 65281) << 7 | 145, z + loc, 0, 0)

					if (m.u32(DuelMem.zone(p, z)) & 262144) != 0:
						f54ef00(p, f401ad0(1091))
						f54ef90(p, 2000)
				10:
					if (m.u8(DuelMem.zone(p, 10) + 6) & 2) == 0:
						issue((packed & 65281) << 7 | 145, 10, 0, 0)
				11:
					if ctype(index) < 21:
						var id: = f401a70(index)
						if id == 424:
							f56e0b0(p)
							f54e680(p, z, 0, 1)
							var result: = f53baa0((packed & 4294967040) << 23 | index | 7208960, 0)
							_f_card_action_finish()
							return result
						if id != 71:
							_f_card_action_finish()
							return id
						m.set_u8(DuelMem.pl(p) + 8, m.u8(DuelMem.pl(p) + 8) | 16)
					return f570040(1, 0, 0)
				_:
					_f_card_action_finish()
					return packed
			var result: = f53baa0(((z + (packed >> 9)) & 31) << 16 | ((packed & 65280) << 23) | index | 2097152, 0)
			if (m.u8(10564594) & 14) > 2:
				m.set_u8(DuelMem.pl(p) + 16, m.u8(DuelMem.pl(p) + 16) | 2)
			_f_card_action_finish()
			return result
		4:
			if loc == 11:
				if ctype(index) > 20:
					return f570040(0, 0, 0)
				return invoke_original(5695200, [0, 0])
		5, 6:
			if loc == 0:
				return f570350(action)
		7:
			m.set_u8(10564604, m.u8(10564604) + 1)
		8:
			if m.u8(10564621) == 0:

				f5417e0(6)
				f540d60(1, 0)
				m.set_u8(10564621, 1)
				return 1
			if m.u8(10564621) - 1 != 0:
				return m.u8(10564621) - 1
			if m.u16(10576248) != 0:
				issue(64, 1, 0, 0)
				_f_card_action_finish()
				return 0
		9: return invoke_original(5702592)
		10: return invoke_original(5695200, [1, 1])
		11: return invoke_original(5695200, [0, 1])
	_f_card_action_finish()
	return action

func _f_card_action_finish() -> void :
	m.set_u32(10564616, m.u32(10564616) & 4294967293)
	m.set_u8(10564621, 0)


func f5808b0() -> int:
	return 1




func f53ea40(kind: int, src: int, size: int) -> int:
	if net == null:
		f5808b0()
		return 0
	var packet: = PackedByteArray()
	packet.resize(2 + maxi(size, 0))
	packet.encode_u16(0, kind & 65535)
	for i in size:
		packet[2 + i] = m.u8(src + i)
	net.send(packet)
	return 0


func f53ed60(kind: int, a: int, b: int, c: int) -> int:
	var buf: = m.local(6)
	m.set_u16(buf, a)
	m.set_u16(buf + 2, b)
	m.set_u16(buf + 4, c)
	return f53ea40(kind, buf, 6)



func _net_receive(dst: int, limit: int) -> int:
	if net == null:
		return 0
	var packet: PackedByteArray = net.receive()
	if packet.size() < 2:
		return 0
	for i in mini(packet.size(), limit):
		m.set_u8(dst + i, packet[i])
	return 1



func _net_active() -> bool:
	return net != null and net.active()







func net_waiting() -> bool:
	if (m.u16(10576256) & 256) == 0:
		return false
	if not dialog_open.is_empty() or not list_open.is_empty():
		return false
	if (m.u32(10574404) & 32768) != 0:
		return false
	if (m.u8(10564594) & 1) != 0:
		return true
	if m.u8(10576017) == 101 or m.u8(10576016) == 101:
		return true
	if (m.u8(10575822) & 1) != 0 and ((m.u8(10575822) >> 1) in [3, 5])\
	and f53b930(10575488 + m.u8(10575823) * 20) != 0:
		return true
	if (m.u8(10575824) & 1) != 0 and (((m.u8(10575824) >> 1) & 127) in [6, 7])\
	and f53b930(10575468 + m.u16(10575808) * 20) != 0:
		return true
	return false


func f539ac0(p: int, zero_attack: int) -> int:
	var flags: = m.u32(10556608)
	var other: = (flags >> 1) & 1
	var source: = (flags >> 8) & 7
	var target: = (flags >> 11) & 7
	for side in 2:
		var owner: = (flags & 1) if side == p else other
		var z: = source if side == p else target
		var a: = DuelMem.zone(owner, z)
		var out: = 10556612 + side * 12
		m.copy(10556636 + side * 148, a, 148)
		m.set_u16(out, (m.u16(out) & 65504) | z | ((m.u8(a + 6) & 1) << 4))
		m.set_u16(out + 2, m.u16(a) & 4095)
		m.set_u16(out + 4, f547c60(owner, z))
		m.set_u16(out + 6, f547c80(owner, z))
		m.set_u16(out + 10, 0)
	var atk: = 10556612 + p * 12
	var def: = 10556624 - p * 12
	if (flags & 4) != 0:
		m.set_u16(def + 2, 0)
		m.set_u16(def + 4, 0)
		m.set_u16(def + 6, 0)
	if (flags & 64) != 0:
		m.set_u16(atk + 4, 0)
	m.set_u16(atk + 8, m.u16(atk + 4))
	m.set_u16(def + 8, m.u16(def + 4))
	m.set_u8(atk, m.u8(atk) & 239)
	if (flags & 4) != 0:
		m.set_u16(def + 10, m.u16(atk + 4))
		m.set_u16(def + 8, 0)
		_f_battle_prevent_damage(def, other)
		_f_battle_prevent_destruction(def, other)
		_f_battle_prevent_destruction(atk, p)
	else:
		var id: = f401a70(m.u16(atk + 2))
		if id == 477 and f545e70(other, target) == 6:
			m.set_u16(atk + 4, m.u16(atk + 4) + 1000)
		elif id == 1253 and f545c40(other, target) == 15:
			m.set_u16(atk + 4, m.u16(atk + 4) + 2000)
			m.set_u16(atk + 6, m.u16(atk + 6) + 2000)
		var defending_id: = f401a70(m.u16(def + 2))
		if defending_id == 287 and f545e70(p, source) == 1:
			m.set_u16(def + 6, m.u16(def + 6) >> 1)
		elif defending_id == 1253 and f545c40(p, source) == 15:
			m.set_u16(def + 4, m.u16(def + 4) + 2000)
			m.set_u16(def + 6, m.u16(def + 6) + 2000)
		if zero_attack != 0:
			m.set_u16(atk + 4, 0)
		m.set_u16(atk + 8, m.u16(atk + 4))
		m.set_u16(def + 8, m.u16(def + (6 if (m.u16(def) & 16) != 0 else 4)))
		m.set_u16(atk + 8, m.u16(atk + 8) + f53fbd0(m.u16(def + 4)) * f545730(p, source, 657))
		var attack: = m.u16(atk + 8)
		var defense: = m.u16(def + 8)
		if attack == defense:
			if (m.u16(def) & 16) == 0 and attack != 0:
				m.set_u8(atk, m.u8(atk) | 8)
				m.set_u8(def, m.u8(def) | 8)
		elif attack > defense:
			if f545730(p, source, 1540) != 0 or id == 1341 or f545730(p, source, 1313) != 0 or (m.u16(def) & 16) == 0:
				m.set_u16(def + 10, attack - defense)
			m.set_u8(def, m.u8(def) | 8)
		else:
			m.set_u16(atk + 10, defense - attack)
			if (m.u16(def) & 16) == 0:
				m.set_u8(atk, m.u8(atk) | 8)
		if id == 409 and f545e70(other, target) == 2:
			m.set_u8(def, m.u8(def) | 8)
		elif id == 1231:
			m.set_u16(atk, m.u16(atk) & 65527)
			m.set_u16(atk + 10, 0)
			f54c860(p, m.u16(atk + 2), ((target << 8) | other) & 2047, 3)
		elif id == 1251 and m.u16(def + 4) > 1899:
			m.set_u16(atk, m.u16(atk) & 65527)
		if f545730(p, source, 1182) != 0 and f545c40(other, target) == 1:
			m.set_u8(def, m.u8(def) | 64)
		if f545730(other, target, 1182) != 0 and f545c40(p, source) == 1:
			m.set_u8(atk, m.u8(atk) | 64)
		if defending_id == 1251 and m.u16(atk + 4) > 1899:
			m.set_u16(def, m.u16(def) & 65527)


		_f_battle_prevent_destruction(def, other)
		_f_battle_prevent_destruction(atk, p)
		_f_battle_prevent_damage(def, other)
		_f_battle_prevent_damage(atk, p)
		for out in [10556612, 10556624]:
			m.set_u8(out, m.u8(out) ^ (((m.u8(out) * 4) ^ m.u8(out)) & 32))
	return 0

func _f_battle_prevent_destruction(out: int, p: int) -> void :
	if (m.u8(DuelMem.pl(p & 1) + 8) & 2) != 0:
		m.set_u16(out, m.u16(out) & 65527)
		m.set_u16(out + 10, 0)

func _f_battle_prevent_damage(out: int, p: int) -> void :
	if m.u16(out + 10) != 0 and f542e60(p, 1423, -1) > 0 and f543fc0() == 333:
		m.set_u16(out + 10, 0)


func f540d60(kind: int, value: int) -> int:
	m.set_u32(10550020, kind)
	m.set_u32(10550016, value)
	return 0


func f53e970(p: int) -> int:
	var a: = DuelMem.pl(p & 1)
	for i in m.u8(a + 2):
		var index: = m.u16(a + 1652 + i * 4) & 4095
		if f57a490(p, index) == 0 or f5421c0(index) != 0:
			continue
		var prop: = f401a20(index)
		var kind: = (prop >> 20) & 31
		if (kind > 20 and kind < 24) or (kind != 24 and ((prop >> 25) & 15) < 5):
			f53e760(p, 13, 0, 0)
			return 1
	return 0


func f53fc20() -> int:
	m.copy(10556058, 5941064, 8)
	return 0


func f53fc40() -> int:
	if m.u16(10556066) != 64421:
		return 0
	var total: = 0
	for i in 2242:
		total += m.u16(10551584 + i * 2)
	return int(m.u16(10556068) == (( - total) & 65535))


func f53fc90() -> int:
	m.set_u16(10556066, 64421)
	var total: = 0
	for i in 2242:
		total += m.u16(10551584 + i * 2)
	m.set_u16(10556068, - total)
	return 0


func f53fd00() -> int:
	m.clear(10551584, 4488)
	m.set_u16(10551592, 16)
	m.set_u16(10551590, 255)
	f53fc20()
	return 0


func f53fd30(index: int) -> int:
	var id: = f401a70(index)
	for row in 50:
		if m.u16(5941080 + row * 4) == id:
			var limit: = m.u16(5941082 + row * 4)
			if (m.u8(10556056) & 1) == 0 or limit == 0:
				return limit
	return 3


func f53fd90(index: int) -> int:
	var own: = m.u16(10551596 + (index & 65535) * 2)
	var total: = ((own >> 8) & 3) + ((own >> 10) & 3) + ((own >> 12) & 3)
	var id: = f401a70(index)
	var aliases: = {
		0: [2000], 2000: [0], 14: [2014], 2014: [14], 
		34: [1210, 2034], 1210: [34, 2034], 2034: [34, 1210], 
		37: [2037], 2037: [37], 40: [2040], 2040: [40], 
		57: [1901], 1901: [57], 61: [1249], 1249: [61], 
		63: [2063], 2063: [63], 68: [2068], 2068: [68], 
		387: [2387], 2387: [387], 389: [2389], 2389: [389], 
		1003: [1034], 1034: [1003], 
	}
	for alias in aliases.get(id, []):
		var value: = m.u16(10551596 + (f401ad0(alias) & 65535) * 2)
		if id in [14, 2014, 68, 2068]:
			total += (value >> 12) & 3
		else:
			total += ((value >> 8) & 3) + ((value >> 10) & 3)
	return int(total < f53fd30(index))


func f5402c0(index: int) -> int:
	if f53fd90(index) != 0 and m.u16(10556316) < 80:
		_f_deck_add(index, 10556316, 10556096, 256, 768)
	return 0


func f540330(index: int) -> int:
	if f53fd90(index) != 0 and m.u16(10556318) < 15:
		_f_deck_add(index, 10556318, 10556256, 1024, 3072)
	return 0


func f5403a0(index: int) -> int:
	var value: = m.u16(10551596 + (index & 65535) * 2)
	if ((value >> 12) & 3) < f53fd30(index) and m.u16(10556320) < 15:
		_f_deck_add(index, 10556320, 10556286, 4096, 12288)
	return 0

func _f_deck_add(index: int, counter: int, list: int, increment: int, mask: int) -> void :
	var a: = 10551596 + (index & 65535) * 2
	var value: = m.u16(a)
	m.set_u16(a, value ^ ((((value & mask) + increment) ^ value) & mask))
	var count: = m.u16(counter)
	m.set_u16(list + count * 2, index)
	m.set_u16(counter, count + 1)


func f540240(index: int) -> int:
	var a: = 10551596 + (index & 65535) * 2
	if m.u8(a) != 255:
		m.set_u8(a, m.u8(a) + 1)
		m.set_u16(10551594, m.u16(10551594) + 1)
	return 0


func f540270(index: int, count: int) -> int:
	var a: = 10551596 + (index & 65535) * 2
	while m.u8(a) < (count & 65535):
		m.set_u8(a, m.u8(a) + 1)
		m.set_u16(10551594, m.u16(10551594) + 1)
	return 0


func f5406b0() -> int:
	for a in range(10551596, 10553826, 2):
		m.set_u8(a + 1, m.u8(a + 1) & 192)
	for a in [10556316, 10556318, 10556320]:
		m.set_u16(a, 0)
	return 0


func f5406f0(opponent: int) -> int:
	var a: = 10555928 + opponent * 4
	var value: = m.u32(a)
	if (value & 2047) < 2047:
		m.set_u32(a, value ^ (((value + 1) ^ value) & 2047))
	return 0


func f540720(opponent: int) -> int:
	var a: = 10555928 + opponent * 4
	var value: = m.u32(a)
	if (value & 4192256) < 4192256:
		m.set_u32(a, value ^ ((((value & 4294965248) + 2048) ^ value) & 4192256))
	return 0


func f540760(opponent: int) -> int:
	var a: = 10555928 + opponent * 4
	var value: = m.u32(a)
	if (value & 4290772992) < 4290772992:
		m.set_u32(a, ((value & 4290772992) + 4194304) ^ (value & 4194303))
	return 0


func f551990(index: int) -> int:
	var kind: = (f401a20(index) >> 20) & 31
	var subtype: = (f401a20(index) >> 17) & 7 if kind == 21 or kind == 22 else 0
	if kind == 21:
		return 3 - int(subtype != 1)
	if kind == 22:
		return int(subtype == 5) + 1
	if f541950(index) == 1:
		return int(f541d10(f401a70(index), 0) != 0) + 1
	return 0




func f53d970() -> int:
	m.set_u8(10564588, m.u8(10564588) & 239)
	m.set_u16(10564594, (m.u16(10564594) & ~ 1) | (m.u16(10556592) & 1))
	if (m.u16(10576256) & 256) != 0 and (m.u16(10564594) & 1) != 0:
		m.set_u16(10564592, m.u16(10564592) + 1)
		f53ed60(61441, 0, 0, 0)
		m.set_u8(10576256, 8)
		return 0
	return 1



func f53b790() -> int:
	if duel_mode() == 0:
		if m.u8(10564604) == 0:
			issue(20, 0, 0, 0)
			issue(16, 0, 0, 0)
			var p: = m.u16(10564594) & 1
			issue((p << 15) | 97, 0, 5, 0)
			issue(((1 - p) << 15) | 97, 0, 5, 0)
			m.set_u8(10564604, 1)
			return 0
	else:
		fetch_incoming()
		m.set_u32(10556596, m.u32(10556596) & 4294950911)
	m.set_u8(10564664, 0)
	m.set_u8(10564665, 0)
	if (m.u32(10556596) & 512) == 0 and (m.u16(10564594) & 1) != 0:
		m.set_u8(10576256, 8)
		return 0
	return 1



func f53d650() -> int:
	return (m.u16(10564594) & 96) >> 5



func f53dbb0() -> int:
	if f53d730(0) == 0:
		return 0
	m.set_u8(10576256, 3 if (m.u32(10556596) & 512) != 0 else 9)
	m.set_u8(10564604, 0)
	m.set_u8(10564605, 0)
	return 1



func f53d9d0() -> int:
	var sub: = m.u8(10564604)
	if sub != 0:
		if sub != 1:
			return 1
		if m.u16(DuelMem.QUEUE_COUNT) != 0:
			return 0
		if (m.u16(10576256) & 256) == 0:
			return 1



		var result: = (m.u16(10564594) >> 5) & 3
		f53ed60(61443, 3 - result if result in [1, 2] else result, 0, 0)
		m.set_u8(10564604, sub + 1)
		return 0
	var flags0: = m.u16(10557770)
	var flags1: = m.u16(10561182)
	if ((flags0 | flags1) & 512) != 0:
		issue((( ~ (flags0 >> 9)) << 15) | 5, 0, 0, 0)
	if ((flags0 | flags1) & 1024) != 0:
		issue((( ~ (flags0 >> 10)) << 15) | 6, 0, 0, 0)
	f53d730(1)
	var result: = f53d650()
	present("duel_result", {"winner": result})
	if result >= 1 and result <= 3:
		issue(4, result - 1, 0, 0)
	m.set_u8(10564604, 1)
	return 0



func f53a130() -> int:
	m.set_u32(10576316, m.u32(10576292))
	m.set_u32(10576320, m.u32(10576296))
	m.set_u32(10576324, m.u32(10576300))
	return 0



func f53a160() -> int:
	return int(m.u32(10576316) != m.u32(10576292) or m.u32(10576320) != m.u32(10576296) or m.u32(10576324) != m.u32(10576300))






func f53a1a0() -> int:
	var mask: = m.u16(10564618)
	if mask == 0:
		m.set_u32(10564616, m.u32(10564616) & 4294967294)
		m.set_u8(10564620, 0)
		f540bb0()
		return 0
	if (m.u32(10564620) & 255) == 0:
		m.set_u8(10576288, m.u8(10576288) & 254)
		var low: = m.u16(10564616)
		var cleared: = m.u32(10564616) & 4294967243
		m.set_u32(10564616, cleared | 8)
		for i in 12:
			var action: = m.u8(5889820 + i * 4)
			if (mask & (1 << (action & 31))) != 0:
				var lowv: = ((low & 65483) | 8) ^ ((((action << 2) ^ m.u8(10564616)) & 60))
				m.set_u32(10564616, (cleared & 4294901760) | (lowv & 65535))
				break
		f53a130()
		f540b90((m.u32(10564616) >> 2) & 15)
		m.set_u8(10564620, m.u8(10564620) + 1)
		return 0
	if (m.u32(10564620) & 255) != 1:
		m.set_u32(10564616, m.u32(10564616) & 4294967294)
		m.set_u8(10564620, 0)
		return 0
	if f5407b0() != 0 and (m.u32(10556584) & 256) != 0:
		m.set_u32(10556584, (m.u32(10556584) & 4294967039) | 1024)
	if (m.u32(10556584) & 1024) != 0:
		var current: = (m.u32(10564616) >> 2) & 15
		var i: = 0
		while i < 12:
			if current == m.u32(5889820 + i * 4):
				break
			i += 1
		i += 1
		while i < 24:
			var action: = m.u8(5889820 + (i % 12) * 4)
			if ((m.u32(10564616) >> 16) & (1 << (action & 31))) != 0:
				var v: = m.u32(10564616)
				m.set_u32(10564616, v ^ (((action << 2) ^ (v & 255)) & 60))
				break
			i += 1
		f540b90((m.u32(10564616) >> 2) & 15)
		present("cursor_action_cycle", {})
	if f579890() != 0:
		m.set_u32(10564616, m.u32(10564616) | 2)


		m.set_u8(10564621, 0)
		m.set_u16(10564612, f5407b0())
		m.set_u8(10564624, m.u32(10576300))
		m.set_u8(10564623, ((m.u32(10576296) << 1) | (m.u32(10576292) & 1)) & 255)
		m.set_u8(10564620, m.u8(10564620) + 1)
		f540bb0()
		return 0
	return 0



func f53dbf0() -> int:
	var target: = m.u32(m.u32(10550008) + m.u8(10576256) * 4)
	if target == 0:
		m.set_u16(10556592, m.u16(10556592) ^ (((m.u8(10564594) << 1) ^ m.u8(10556592)) & 192))
		m.set_u32(10556596, m.u32(10556596) & 4294955007)
		return 1
	if (m.u16(10576256) & 256) != 0 and f53eda0() == 0:
		return 1

	if dialog_open.is_empty() and list_open.is_empty():
		f5798a0()
	frame_stage = 1
	var busy: = 0
	if (m.u16(10576256) & 256) != 0:


		if (m.u32(10574404) & 8192) != 0:
			busy = f53b650()
		if busy == 0:
			busy = f53b4e0()
	else:
		busy = int(exec_commands())
	if busy == 0:
		frame_stage = 2
		busy = f540db0()
	if (m.u16(10564626) & 512) != 0:
		if busy == 0:
			frame_stage = 3
			busy = f53e370()
		var action: = m.u16(10564628) & 63
		if (m.u16(10564626) & 512) == 0 and action > 0 and action <= 5:
			f56e280((m.u16(10564626) & 1024) >> 10, m.u16(10564630))
			busy = 1
	if busy == 0:
		frame_stage = 4
		busy = f57c440()
		if busy == 0:
			frame_stage = 5
			busy = f53d550()
	if f53d730(0) != 0 and duel_mode() == 0:
		m.set_u8(10576256, 3 if (m.u32(10556596) & 512) != 0 else 9)
		m.set_u8(10564604, 0)
		m.set_u8(10564605, 0)
		return 0
	if (m.u8(10564588) & 16) == 0:
		if busy != 0:
			return 0
		frame_stage = 6
		busy = f56a430()
	if busy != 0:
		return 0

	target = m.u32(m.u32(10550008) + m.u8(10576256) * 4)
	frame_stage = 7
	var done: = invoke_original(target)
	if duel_mode() == 0:
		if f53dbb0() != 0:
			return 0
	elif (m.u32(10556596) & 16384) != 0 and m.u8(10576256) < 9:
		m.set_u8(10564604, 0)
		m.set_u8(10564605, 0)
		m.set_u8(10576256, 9)
		return 0
	if done == 0:
		return 0
	var kind: = (m.u32(10556596) >> 10) & 3
	var state: = m.u8(10576256)
	if (kind == 0 and state == 7) or (kind == 1 and state == 2):
		m.set_u16(10564594, m.u16(10564594) ^ 1)
	elif kind == 2 and state == 7:
		m.set_u16(10564594, m.u16(10564594) ^ 1)
		state = 1
	m.set_u8(10576256, state + 1)
	m.set_u8(10564604, 0)
	m.set_u8(10564605, 0)
	return 0



func f53d550() -> int:
	if (m.u16(10575822) & 1) != 0:
		return f53c2a0()
	if (m.u8(10575824) & 1) != 0:
		return f53ca00()
	var count: = m.u16(10575810)
	if count == 0:

		var busy: = f53b8b0()
		return busy if rules_game != "yugi" else 0
	m.set_u16(10575808, 0)
	for i in count:
		m.copy(10575488 + i * 20, 10574848 + i * 20, 20)
		m.set_u16(10575808, m.u16(10575808) + 1)
	m.set_u16(10575810, 0)
	m.set_u16(10575822, int(m.u16(10575808) != 0))
	return 1





func f53b8b0() -> int:
	f56a9e0()
	f56dde0(1 - (m.u16(10564594) & 1))
	f56dc40(4294967295)
	for p in 2:
		for z in 5:
			if (m.u32(DuelMem.zone(p, z)) & 4095) != 0:
				if f54e6b0(p, z) != 0 and rules_game == "kaiba":
					return 1
				f545240(p, z)
	return 0



func f53aa20() -> int:
	var target: = m.u32(5940968 + m.u8(10564664) * 4)
	if target == 0:
		m.set_u8(10564664, 0)
		return 1
	var done: = invoke_original(target)
	if done != 0:
		m.set_u8(10564604, 0)
		m.set_u8(10564605, 0)
		m.set_u8(10564664, m.u8(10564664) + 1)
		m.set_u8(10564665, 0)
	return 0



func f53b930(entry: int) -> int:
	return int((m.u16(10576256) & 256) != 0 and (m.u8(entry + 2) & 1) != 0 and f401a70(m.u16(entry)) != 950)



func f53bac0(a: int, b: int) -> int:
	f53b960(1, a, b)
	return 0



func f53bae0(active: int, src: int) -> int:
	var counter: = 10575810 if active == 0 else 10575808
	var dst: = (10574848 if active == 0 else 10575488) + m.u16(counter) * 20
	m.copy(dst, src, 20)
	m.set_u8(dst + 2, m.u8(dst + 2) | 1)
	m.set_u16(dst + 4, (m.u16(dst + 4) & 65507) | 3)
	m.set_u16(dst + 6, (m.u8(src + 7) << 8) | ((1 - m.s8(src + 6)) & 255))
	m.set_u16(dst + 8, (m.u8(src + 9) << 8) | ((1 - m.s8(src + 8)) & 255))
	m.set_u16(counter, m.u16(counter) + 1)
	return 0



func f53e370() -> int:
	var flags: = m.u8(10564627)
	if (flags & 2) == 0:
		return 0
	var done: = 0
	var p: = (m.u16(10564626) & 1024) >> 10
	var a: = m.u16(10564630)
	var b: = m.u16(10564632)
	if (flags & 1) != 0 and (flags & 4) != 0:
		done = (m.u32(10574404) >> 20) & 1
	else:
		match m.u16(10564628) & 63:
			1: done = f578c40(p, a, b & 1, b & 2)
			2: done = f578da0(p, a, b & 1, b & 4)
			3: done = f578ee0(p, a, b)
			4: done = f578fb0(p, a, b)
			5: done = f579090(p, a, b)
			6: done = f579540(p)
			7: done = f579160(p)
			8: done = f579460()
			9: done = f5794a0()
			10: done = f5794e0()
			11: done = f5808b0()
			12: done = f579fe0()
			13: done = f579260(p)
			14: done = f579370(p, a, b)
			15: done = f53de40(p, a, b)
			16: done = f53e2a0(p, a)
			17: done = f53dee0(p)
			18: done = f53e100(p, a)
			19: done = f53e180(p)
			20: done = f53e220(p, a)
			_: return 0
	if done == 0:
		return 1
	if (flags & 1) != 0 and (flags & 4) == 0:
		f53ea40(61602, 10564648, 16)
	m.set_u8(10564627, m.u8(10564627) & 253)
	return 0



func f53e6c0() -> int:
	m.set_u32(10564626, (m.u32(10564626) & 4294967039) | 512)
	m.set_u16(10564646, 0)
	if (m.u32(10564626) & 1024) != 0 and (m.u16(10576256) & 256) != 0 and (m.u8(10564628) & 63) != 3:
		var packet: = m.local(18)
		m.set_u16(packet, m.u8(10564628) & 63)
		m.copy(packet + 2, 10564630, 16)
		f53ea40(61601, packet, 18)
		m.set_u32(10574404, m.u32(10574404) & 4293918719)
		m.set_u32(10564626, m.u32(10564626) | 256)
	return 0



func f53e760(p: int, action: int, a: int, b: int) -> int:
	m.set_u16(10564626, (m.u16(10564626) & ~ 1024) | ((p << 10) & 1024))
	m.set_u16(10564630, a)
	m.set_u16(10564632, b)
	m.set_u16(10564628, (m.u16(10564628) & ~ 63) | (action & 63))
	return f53e6c0()



func f53e7c0(p: int, action: int, src: int, count: int) -> int:
	m.set_u16(10564626, (m.u16(10564626) & ~ 1024) | ((p << 10) & 1024))
	m.set_u16(10564628, (m.u16(10564628) & ~ 63) | (action & 63))
	m.copy(10564630, src, mini(count, 8) * 2)
	return f53e6c0()



func f53e830(p: int, a: int, flag1: int, flag2: int) -> int:
	return f53e760(p, 1, a, int(flag1 != 0) | (int(flag2 != 0) << 1))



func f53e870(p: int, a: int, flag1: int, flag2: int) -> int:
	return f53e760(p, 2, a, int(flag1 != 0) | (int(flag2 != 0) << 2))



func f53e8b0(p: int, a: int, b: int) -> int:
	if (m.u32(10564626) & 512) != 0 and (m.u8(10564628) & 63) == 3:
		m.set_u16(10564632, m.u16(10564632) + b)
		return 0
	return f53e760(p, 3, a, b)



func f53e8f0(p: int, b: int) -> int:
	if (m.u32(10564626) & 512) != 0 and (m.u8(10564628) & 63) == 4:
		m.set_u16(10564632, m.u16(10564632) + b)
		return 0
	return f53e760(p, 4, 0, b)



func f53e930(p: int) -> int:
	return f53e760(p, 5, 0, 1)



func f53e950(p: int) -> int:
	return f53e760(p, 7, 0, 0)




func f53e100(_p: int, card: int) -> int:
	if m.u8(10564646) == 0:
		m.set_u16(10564648, 0)
		if (card & 65535) != 0:

			dialog_format(13, [{"card": card}])
			f540d60(1, 0)
			m.set_u8(10564646, 1)
			return 0
	else:
		m.set_u16(10564648, m.u16(10576248))
	return 1



func f53e180(p: int) -> int:
	if p != 0:
		m.set_u16(10564648, 1)
		return 1
	if m.u8(10564646) != 0:
		m.set_u16(10564648, m.u16(10576248))
		return 1
	m.set_u16(10564648, 0)

	dialog_format(14, [{"card": f401ad0(1520)}])
	f540d60(1, 0)
	m.set_u8(10564646, 1)
	return 0





func f53e220(_p: int, excluded: int) -> int:
	if m.u8(10564646) == 0:
		m.set_u16(10564648, 0)
		f5417e0(15)
		m.set_u8(10564646, 1)
		return 0
	if m.u8(10564646) != 1:
		return 1
	if f57a060(240) != 0 and m.u32(10576300) != (excluded & 4294967295):
		if f579890() != 0:
			m.set_u8(10564646, 2)
			m.set_u16(10564648, m.u32(10576300))
			return 0
	return 0



func f53e2a0(p: int, excluded: int) -> int:
	if m.u8(10564646) == 0:
		if p != 0:
			for z in 5:
				if z != excluded and (m.u32(DuelMem.zone(( ~ p) & 1, z)) & 4095) != 0:
					m.set_u16(10564648, z)
					return 1
			return 1
		m.set_u16(10564648, 0)
		f5417e0(16)
		m.set_u8(10564646, 1)
		return 0
	if m.u8(10564646) != 1:
		return 1

	if f57a060(15728640) != 0 and m.u32(10576300) != (excluded & 4294967295) and f579890() != 0:
		m.set_u8(10564646, 2)
		m.set_u16(10564648, m.u32(10576300))
		return 0
	return 0



func f542e00(p: int, id: int) -> int:
	for z in 5:
		var zone: = DuelMem.zone(p & 1, z)
		var index: = m.u16(zone) & 4095
		if index != 0 and (m.u8(zone + 6) & 2) != 0 and f401a70(index) == s16(id):
			return z
	return -1



func f543070(p: int, id: int) -> int:
	return f542e00(p, id)



func f5430d0(p: int, id: int) -> int:
	var count: = 0
	for z in 5:
		var index: = m.u16(DuelMem.zone(p & 1, z)) & 4095
		if index != 0 and f401a70(index) == s16(id):
			count += 1
	return count



func f5435a0(p: int, index: int) -> int:
	var prop: = f401a20(index)
	var kind: = (prop >> 20) & 31
	if kind > 20 and kind < 23 and ((prop >> 17) & 7) == 2:
		return 1
	for z in range(5, 10):
		if (m.u32(DuelMem.zone(p & 1, z)) & 4095) == 0:
			return 1
	return 0



func f4073a0(index: int) -> int:
	m.set_u16(10556962, index)
	return 0



func f4073b0() -> int:
	return 10556964 + m.u16(10556962) * 4



func f4073c0() -> int:
	return m.u8(10557476 + m.u16(10556962) * 2) & 31



func f541d10(id: int, mode: int) -> int:
	id &= 65535
	if id == 640:
		return int(mode == 0)
	if id == 735 or id == 1170:
		return mode & 4294967295
	return int(id in [39, 82, 83, 101, 170, 223, 265, 427, 461, 468, 
		489, 500, 539, 540, 561, 582, 585, 590, 601, 610, 615, 
		729, 731, 762, 1048, 1106, 1116, 1163, 1254, 1255, 1256, 
		1307, 1330, 1337, 1338, 1435, 1436, 1512, 1521, 1524])



func f547c60(p: int, z: int) -> int:
	var out: = m.local(12)
	f546470(p, z, out)
	return m.u32(out + 4)



func f547c80(p: int, z: int) -> int:
	var out: = m.local(12)
	f546470(p, z, out)
	return m.u32(out + 8)



func f403010(entries: int, resolving: int) -> int:
	var count: = m.u16(entries + 320)
	if resolving == 0:
		for i in count:
			var flags: = m.u16(entries + 2 + i * 20)
			issue((flags << 15) | 10, (flags >> 4) & 63, i + 1, 0)
	else:
		var flags: = m.u16(entries - 18 + count * 20)
		issue((flags << 15) | 11, (flags >> 4) & 63, count, 0)
	return 0



func f4030a0() -> int:
	return int( not anim_busy())


func _f_chain_advance(delta: int = 2) -> void :
	var flags: = m.u8(10575822)
	m.set_u8(10575822, (flags & 1) | (((flags & 254) + delta) & 254))



func f53c2a0() -> int:
	var state: = m.u8(10575822) >> 1
	if state == 0:
		m.set_u16(10575822, m.u16(10575822) & 255)
		_f_chain_advance()
		state = 1
	var entry: = 10575488 + m.u8(10575823) * 20
	if state == 1:
		var at: = f56e540(m.u16(entry))
		m.set_u32(10576000, 0 if at == -1 else effect_column(at, 16))
		m.set_u32(10576004, 0 if at == -1 else effect_column(at, 20))
		if (m.u8(entry + 4) & 1) != 0:
			m.set_u32(10576000, 0)
		if (m.u8(entry + 4) & 2) != 0:
			m.set_u32(10576004, 0)
		f54eed0(m.u16(entry + 2) & 1, m.u16(entry), (m.u16(entry + 2) >> 4) & 63)
		m.set_u32(10574404, m.u32(10574404) & 4273995775)
		m.set_u16(10575844, 0)
		_f_chain_advance()
		return 1
	if state == 2 or state == 4:
		var target: = m.u32(10576000 if state == 2 else 10576004)
		if target == 0:
			_f_chain_advance(4)
			return 1
		if f53b930(entry) != 0:
			f53ea40(61585 if state == 2 else 61569, entry, 20)
		_f_chain_advance()
		state += 1
	if state == 3 or state == 5:
		var done_flag: = 16777216 if state == 3 else 4194304
		if f53b930(entry) == 0:
			var previous: = 0 if m.u16(10575808) < 2 else 10575448 + m.u16(10575808) * 20
			var target: = m.u32(10576000 if state == 3 else 10576004)
			var done: = invoke_original(target, [entry, previous])
			if done != 0:
				m.set_u32(10574404, m.u32(10574404) | done_flag)
		if (m.u32(10574404) & done_flag) != 0:
			_f_chain_advance()
		return 1
	if state == 6:
		m.set_u8(10575823, m.u8(10575823) + 1)
		if m.u8(10575823) < m.u16(10575808):
			m.set_u16(10575822, (m.u16(10575822) & 65283) | 2)
			return 1
		_f_chain_advance()
		state = 7
	if state == 7:
		if m.u16(10575808) < 2:
			m.set_u16(10575822, (m.u16(10575822) & 65303) | 22)
			return 1
		if (m.u16(10576256) & 256) != 0:
			var count: = m.u16(10575808)
			f53ed60(61537, count, 0, 0)
			var packet: = m.local(22)
			for i in count:
				m.set_u16(packet, i)
				m.copy(packet + 2, 10575488 + i * 20, 20)
				f53ea40(61538, packet, 22)
			f53ed60(61539, count, 0, 0)
			m.set_u32(10574404, m.u32(10574404) & 4026531839)
		_f_chain_advance()
		return 1
	if state == 8:
		f403010(10575488, 0)
		_f_chain_advance()
		return 1
	if state == 9:
		if f4030a0() != 0:
			_f_chain_advance()
		return 1
	if state == 10:
		if (m.u16(10576256) & 256) != 0 and (m.u32(10574404) & 268435456) == 0:
			return 1
		m.set_u8(10576008, m.u8(10576008) & 254)
		_f_chain_advance()
		state = 11
	var last: = 10575468 + m.u16(10575808) * 20
	if state == 11 or state == 13:
		var player: = m.u8(last + 2) & 1
		if state == 11:
			player = 1 - player
		if f552090(last, player) == 0:
			_f_chain_advance()
		else:
			m.set_u8(10576018, m.u8(10576018) & 127)
			m.set_u8(10576016, 0)
		_f_chain_advance()
		return 1
	if state == 12 or state == 14:
		var player: = m.u8(last + 2) & 1
		if state == 12:
			player = 1 - player
		if f53bd50(last, player) == 0:
			return 1
		if m.s8(10576018) < 0:
			m.set_u16(10575822, (m.u16(10575822) & 65283) | 2)
			return 1
		_f_chain_advance()
		return 1
	m.set_u16(10575822, m.u16(10575822) & 65534)
	m.set_u16(10575824, 1)
	return 1




func f53bb70(entry: int) -> int:
	var index: = m.u16(entry)
	var kind: = ctype(index)
	if (m.u8(entry + 2) & 14) == 6 and kind != 21:
		return 0
	if kind < 21:
		return 0
	var subtype: = csub(index) if kind <= 22 else 0
	if subtype < 2 or subtype > 4:
		if f401a70(index) not in [1230, 71, 347, 657, 1258, 1545]:
			return 1
	return (m.u8(entry + 4) & 8) >> 3


func _f_resolve_advance() -> void :
	var flags: = m.u8(10575824)
	m.set_u8(10575824, (flags & 1) | (((flags & 254) + 2) & 254))


func _f_resolve_finish_effect() -> void :
	m.set_u32(10575824, (m.u32(10575824) & 4294967241) | 200)



func _f_resolve_remove(entry: int, negated: bool) -> void :
	var moving: = m.u32(10575836)
	if (moving & 4095) == 0:
		return
	var flags: = m.u16(entry + 2)
	var p: = flags & 1
	var loc: = (flags >> 4) & 63
	var alternate: = f543010(0, 1107) > 0 or f543010(1, 1107) > 0
	if alternate:
		issue((flags << 15) | 126, moving & 65535, moving >> 16, loc)
	else:
		if negated:
			issue((flags << 15) | 121, loc, 1, 0)
		else:
			issue((flags << 15) | 181, ((loc & 255) << 8) | p, 3584 | ((moving >> 12) & 1), 0)
		issue((flags << 15) | 125, moving & 65535, moving >> 16, 0)
	var id: = f401a70(moving & 4095)
	if negated and id == 333:
		f54cbb0(p, 1423)
		f54cbb0(1 - p, 1423)
	elif not alternate and id == 1042:
		f53baa0((((moving & 4294965133) << 19) | (moving & 4095) | 1013841920) & 4294967295, 0)
	if not alternate:
		f56e2e0((moving >> 12) & 1, 1)



func f53ca00() -> int:
	var state: = (m.u32(10575824) >> 1) & 127
	var count: = m.u16(10575808)
	var entry: = 10575468 + count * 20
	match state:
		0:
			if (m.u16(10576256) & 256) != 0:
				f53ed60(61537, count, 0, 0)
				var packet: = m.local(22)
				for i in count:
					m.set_u16(packet, i)
					m.copy(packet + 2, 10575488 + i * 20, 20)
					f53ea40(61538, packet, 22)
				f53ed60(61540, count, 0, 0)
				m.set_u32(10574404, m.u32(10574404) & 4026531839)
		1:
			f403010(10575488, 1)
		2:
			if f4030a0() == 0:
				return 1
		3:
			if (m.u16(10576256) & 256) != 0 and (m.u32(10574404) & 268435456) == 0:
				return 1
		4:
			var at: = f56e540(m.u16(entry))
			m.set_u16(10575828, at)
			if at < 0:
				_f_resolve_finish_effect()
				return 1
			m.set_u32(10575832, effect_column(at, 4))
			if m.u32(10575832) == 0:
				_f_resolve_finish_effect()
				return 1
			var index: = m.u16(entry)
			var kind: = ctype(index)
			if kind < 21:
				var id: = f401a70(index)
				if (f541d10(id, 1) != 0 or f541d10(id, 0) != 0) and (m.u8(entry + 4) & 4) != 0:
					_f_resolve_finish_effect()
					return 1
			else:
				var flags: = m.u16(entry + 2)
				var suppressed: = false
				if (flags & 14) != 6 and (m.u8(DuelMem.zone(flags & 1, (flags >> 4) & 63) + 143) & 4) != 0:
					suppressed = true
				var subtype: = f53b880(index)
				var global: = m.u32(10564588)
				if subtype == 2 and (global & 512) != 0:
					suppressed = true
				if subtype == 3 and (global & 384) != 0:
					suppressed = true
				if kind == 21:
					suppressed = suppressed or (global & 64) != 0 or (subtype == 4 and (global & 2048) != 0)
				elif kind == 22:
					suppressed = suppressed or (global & 32) != 0 or (subtype == 4 and (global & 1024) != 0)
				if f401a70(index) == 1539:
					m.set_u8(entry + 4, m.u8(entry + 4) & 251)
				elif suppressed:
					issue((flags << 15) | 177, (flags >> 4) & 63, 1, 0)
					m.set_u8(entry + 4, m.u8(entry + 4) | 4)
			var flags: = m.u16(entry + 2)
			var last: = m.u8(10557768 + (flags & 1) * PS) - 1 if (flags & 1008) == 224 else 0
			f541cb0(10575836, f5419b0(flags & 1, (flags >> 4) & 63, last))
			if f53bb70(entry) != 0:
				issue((flags << 15) | 120, (flags >> 4) & 63, 0, 0)
			if (m.u16(entry + 4) & 12) == 12:
				_f_resolve_remove(entry, true)
				_f_resolve_finish_effect()
				return 1
			m.set_u16(10575840, 128)
		5:
			if f53b930(entry) != 0:
				var packet: = m.local(44)
				m.set_u16(packet, count)
				m.set_u16(packet + 2, int(count >= 2))
				m.copy(packet + 4, entry, 20)
				if count >= 2:
					m.copy(packet + 24, entry - 20, 20)
				f53ea40(61553, packet, 44)
			m.set_u32(10574404, m.u32(10574404) & 4227858431)
		6:
			if f53b930(entry) != 0:




				_f_resolve_advance()
				return 1
			var target: = m.u32(10575832)
			var result: = invoke_original(target, [entry, 0 if count < 2 else entry - 20])
			m.set_u8(10575840, result)
			if m.u8(10575840) != 0:
				return 1
			m.set_u32(10574404, m.u32(10574404) | 67108864)
		7:
			if (m.u32(10574404) & 67108864) == 0:
				return 1
			if f53bb70(entry) != 0:
				_f_resolve_remove(entry, false)
			_f_resolve_finish_effect()
			return 1
		100:
			var flags: = m.u16(entry + 2)
			if (flags & 1008) <= 160:
				var at: = 10557932 + (flags & 1) * PS + ((flags >> 4) & 63) * 148
				m.set_u8(at, m.u8(at) & 254)

			if f53b8b0() != 0 and rules_game == "kaiba":
				return 1
			m.set_u16(10575808, count - 1)
			if m.u16(10575808) != 0:
				m.set_u32(10575824, m.u32(10575824) & 4294967041)
				return 1
			m.set_u32(10575824, m.u32(10575824) & 4294967294)
			return 1
		_:
			m.set_u32(10575824, m.u32(10575824) & 4294967294)
			return 1
	_f_resolve_advance()
	return 1



func f53b4e0() -> int:
	var phase: = m.u8(10564626)
	if phase == 0:
		var count: = m.u16(DuelMem.QUEUE_COUNT)
		if count == 0:
			return 0
		command_popping.emit()
		m.copy(DuelMem.CMD, DuelMem.QUEUE, 8)
		count -= 1
		m.set_u16(DuelMem.QUEUE_COUNT, count)
		if count != 0:
			m.copy(DuelMem.QUEUE, DuelMem.QUEUE + 8, count * 8)
		m.set_u32(10574404, m.u32(10574404) | 16384)
		m.set_u32(DuelMem.CMD_STATE, m.u32(DuelMem.CMD_STATE) | DuelMem.CMD_RUNNING)
		if m.u8(10576257) & 1:
			f53ea40(61505, DuelMem.CMD, 8)
			m.set_u32(10574404, m.u32(10574404) & 4294950911)
			m.set_u16(10574144, 0)
			m.set_u16(10574146, 0)
		m.set_u32(DuelMem.CMD_STATE, m.u32(DuelMem.CMD_STATE) & 4028612608)
		m.set_u8(10564626, 1)
		executed += 1
		phase = 1
	if phase == 1:
		dispatch()
		if is_running():
			return 1
		m.set_u8(10564626, 2)
	elif phase != 2:
		return 0
	if m.u32(10574404) & 16384:
		m.set_u16(10574146, 0)
		m.set_u8(10564626, 0)
		if commands_from_outside() and not is_running():
			if m.u16(DuelMem.QUEUE_COUNT) != 0:
				return 1
			f53db50(0)
		if m.u16(DuelMem.QUEUE_COUNT) == 0:
			return 0
	return 1


func f53b650() -> int:
	var state: = m.u8(10574794)
	if state == 0:
		m.copy(DuelMem.CMD, 10574786, 8)
		m.set_u32(DuelMem.CMD_STATE, (m.u32(DuelMem.CMD_STATE) & 4028628864) | DuelMem.CMD_RUNNING)
		m.set_u8(10574794, 1)
	elif state != 1:
		if state != 2:
			m.set_u32(10574404, m.u32(10574404) & 4294959103)
			return 0
		f53ed60(61507, 0, 0, 0)
		m.set_u8(10574794, state + 1)
		return 1
	dispatch()
	if not is_running():
		m.set_u8(10574794, m.u8(10574794) + 1)
	return 1


func f53bc40(effect: int, p: int, loc: int, index: int) -> int:
	if loc == 0:
		var zone: = DuelMem.zone(p & 1, index)
		if (m.u32(zone) & 4095) != 0 and (m.u8(zone + 6) & 2) != 0 and f401a70(m.u16(zone) & 4095) == 1525:
			if ((f401a20(m.u16(effect)) >> 20) & 31) == 22 and f542f30(0, 1418) == 0 and f542f30(1, 1418) == 0 and f401a70(m.u16(effect)) != 1539:
				return 8
	elif loc == 5:
		return 8 if f551dc0(effect, p, index + 5) != 0 else 0
	elif loc == 11:
		return 8 if f551f50(effect, p, index) != 0 else 0
	return 0



func f53db50(all_commands: int) -> int:
	while true:
		if incoming_left() == 0:
			m.set_u8(10556597, m.u8(10556597) | 64)
			return 0
		fetch_incoming()
		if all_commands == 0:
			return 0
	return 0



func f53ea90() -> int:
	var a: = m.u16(10573636)
	var b: = m.u16(10573638)
	var c: = m.u16(10573640)
	m.set_u16(10574786, m.u16(10573634) ^ 32768)
	m.set_u16(10574788, a)
	m.set_u16(10574790, b)
	m.set_u16(10574792, c)
	match m.u16(10574786) & 4095:
		4:
			if a < 2:
				a = 1 - a
			m.set_u32(10574404, m.u32(10574404) | 1024)
		8:
			a = 1 - a
		48, 49:
			m.set_u16(10574790, a)
			a = b
			if (m.u16(10574786) & 4095) == 49:
				m.set_u16(10574792, ((c & 255) << 8) | (c >> 8))
		100, 101, 102, 103, 104, 106, 125, 126, 194, 203, 210, 211, 212, 215, 219, 220, 221, 222:
			a ^= 4096
		119, 170:
			m.set_u16(10574790, b ^ 4096)
		113:


			m.set_u16(10574790, b ^ 4096)
		131, 132, 133, 181:
			a = (a & 65280) | ((1 - (a & 255)) & 255)
			m.set_u16(10574790, (b & 65280) | ((1 - (b & 255)) & 255))
		134, 135:
			m.set_u16(10574790, (b & 65280) | ((1 - (b & 255)) & 255))
			if (c & 255) == 0 or ((c & 255) > 2 and (c & 255) != 5):
				return 0
			a = (a & 65280) | ((1 - (a & 255)) & 255)
		164:
			a = (a & 65280) | ((1 - (a & 255)) & 255)
	m.set_u16(10574788, a)
	return 0







func f53eda0() -> int:
	if not _net_active():
		m.set_u8(10564594, m.u8(10564594) | 16)
		return 0
	if (m.u32(10574404) & 256) != 0:
		return 1
	m.set_u16(10573632, 61440)
	if _net_receive(10573632, 768) == 0:
		return 1
	var kind: = m.u16(10573632)
	match kind:
		61440:
			return 1
		61441:



			return 1
		61184:
			m.set_u8(10564594, m.u8(10564594) | 16)
			return 0
		61442:
			_net_flag(128)
		61443:

			_net_flag(256)
			var flags: = m.u8(10564594)
			m.set_u16(10564594, m.u16(10564594) ^ ((((m.u8(10573634) << 5) & 255) ^ flags) & 96))
		61444:

			var main: = m.u8(10573634)
			var fusion: = m.u8(10573635)
			m.set_u16(10556546, fusion)
			m.set_u16(10556542, main)
			m.set_u16(10556544, 0)
			for i in main:
				m.set_u16(10556322 + i * 2, m.u16(10573636 + i * 2))
			for i in fusion:
				m.set_u16(10556512 + i * 2, m.u16(10573636 + (main + i) * 2))
			_net_flag(32)
		61445:

			net_seed = m.u16(10573634) | (m.u16(10573636) << 16)
			_net_flag(64)
		61446:


			present("lan_chat", {"message": m.u16(10573634)})
		61505:
			f53ea90()
			_net_flag(8192)
			m.set_u8(10574794, 0)
		61506:
			m.set_u16(10574146, 0)
		61507:
			_net_flag(16384)
		61521:
			m.copy(10576062, 10573634, 20)
			m.set_u16(10576064, m.u16(10576064) ^ 1)
			match m.u16(10576064) >> 10:
				5, 6, 7, 8, 16, 17, 20, 21, 25, 26, 27, 29, 30:
					m.set_u16(10576068, m.u16(10576068) ^ 1)
					m.set_u16(10576070, m.u16(10576070) ^ 1)
				13, 14:
					m.set_u16(10576070, m.u16(10576070) ^ 257)
				15:
					m.set_u16(10576070, m.u16(10576070) ^ 1)
				19:
					if m.u16(10576068) != 65535:
						m.set_u16(10576068, m.u16(10576068) ^ 1)
					if m.u16(10576070) != 65535:
						m.set_u16(10576070, m.u16(10576070) ^ 1)
			m.set_u8(10576019, m.u8(10576019) & 1)
			m.set_u8(10576020, m.u8(10576020) & 254)
			_net_flag(32768)
		61522, 61525:
			_net_flag(65536)
		61523, 61526:
			f53bae0(0 if kind == 61523 else 1, 10573634)
			m.set_u8(10576018, m.u8(10576018) | 128)
			_net_flag(65536)
		61524:
			m.copy(10576082, 10573634, 20)
			m.set_u16(10576084, m.u16(10576084) ^ 1)
			m.set_u8(10576088, (1 - m.u8(10576088)) & 255)
			m.set_u8(10576090, (1 - m.u8(10576090)) & 255)
			m.copy(10576062, 10576082, 20)
			m.set_u8(10576019, m.u8(10576019) & 1)
			m.set_u8(10576020, m.u8(10576020) | 1)
			_net_flag(32768)
		61527:
			m.set_u32(10574732, m.u32(10574732) | 1)
			m.set_u16(10574742, m.u16(10573638))
			m.set_u16(10574736, 0)
			m.set_u16(10574738, m.u16(10573634))
			m.set_u16(10574740, m.u16(10573636))
		61528:
			m.set_u32(10574732, m.u32(10574732) | 2)
			m.set_u16(10574744, m.u16(10573634))
		61529:
			_net_notice()
		61530:
			m.copy(10574816, 10573634, 20)
			f57c7a0()
		61531:
			_net_flag(4096)
		61537:
			m.set_u16(10574728, m.u16(10573634))
		61538:
			var at: = 10574408 + m.u16(10573634) * 20
			m.copy(at, 10573636, 20)
			m.set_u16(at + 2, m.u16(at + 2) ^ 1)
		61539, 61540:
			f403010(10574408, 0 if kind == 61539 else 1)
			_net_flag(134217728)
		61541:
			_net_flag(268435456)
		61553:
			m.copy(10574746, 10573638, 40)
			m.set_u8(10574797, 0)
			var low: = m.u8(10574798)
			low ^= ((m.u8(10573634) << 1) ^ low) & 254
			low ^= (low ^ m.u8(10573636)) & 1
			m.set_u8(10574798, low)
			_net_flag(33554432)
		61554:
			f53b960(m.u16(10573634), (m.u16(10573638) << 16) | m.u16(10573636), 
				(m.u16(10573642) << 16) | m.u16(10573640))
		61555:
			_net_flag(67108864)
		61569, 61585:
			m.copy(10574746, 10573634, 40)
			m.set_u8(10574748, m.u8(10574748) & 254)
			m.set_u8(10574796 if kind == 61569 else 10574795, 0)
			m.set_u16(10574768, m.u16(10574768) ^ 1)
			_net_flag(2097152 if kind == 61569 else 8388608)
		61570, 61586:
			m.set_u32(10574404, (m.u32(10574404) & 4294965247) | (4194304 if kind == 61570 else 16777216))
			m.copy(10575488 + m.u8(10575823) * 20, 10573634, 20)
		61601:
			f53e7c0(0, m.u16(10573634), 10573636, 8)
			m.set_u16(10564626, m.u16(10564626) | 256)
		61602:
			m.copy(10564648, 10573634, 16)
			m.set_u32(10574404, (m.u32(10574404) & 4294965247) | 1048576)
		61617:
			var code: = (m.u16(10573636) << 16) | m.u16(10573634)
			f53baa0(code, code)
		_:

			f53ed60(61184, 0, 0, 0)
			m.set_u8(10564594, m.u8(10564594) | 16)
			return 0
	return 1


var net_seed: = -1

func _net_flag(bit: int) -> void :
	m.set_u32(10574404, m.u32(10574404) | bit)



func _net_notice() -> void :
	var p: = m.u16(10573634)
	var kind: = m.u16(10573636)
	var low: = m.u16(10573638)
	var high: = m.u16(10573640)
	match kind:
		5, 6, 7, 8, 16, 17, 25, 26, 27, 29, 30:
			high = (high & 65280) | ((1 - (high & 255)) & 255)
			low = (low & 65280) | ((1 - (low & 255)) & 255)
		13, 14:
			high = ((high & 255) << 8) | (high >> 8)
		15:
			high = (1 - high) & 65535
		19:
			var swap: = low
			low = high
			high = swap
	f56a380(p, kind, (high << 16) | low)



func f53bd50(effect: int, p: int) -> int:
	var state: = m.u8(10576016)
	if state == 0:
		m.set_u16(10576008, m.u16(10576008) | 1)
		if (m.u32(10576016) & 4194304) != 0 and m.u16(10576010) == (m.u16(effect + 2) >> 10):
			m.set_u32(10576016, m.u32(10576016) & 4290772991)
		m.set_u8(10576016, 1)
		state = 1
	match state:
		1:
			if p != 0:
				m.set_u8(10576016, 100 if (m.u8(10576257) & 1) != 0 else 200)
				return 0

			var template: = 7 if ((f401a20(m.u16(effect)) >> 20) & 31) < 21 else 8
			dialog_format(template, [{"card": m.u16(effect)}])
			f540d60(1, 0)
			m.set_u8(10576016, 2)
			return 0
		2:
			if m.u16(10576248) != 0:
				m.set_u16(10564616, m.u16(10564616) & 65532)
				m.set_u8(10576016, 10)
				return 0
			return 1
		10:



			f57a060(238 if (m.u16(10564594) & 1) != 0 else 15)
			if f5407e0() != 0 and (m.u32(10556584) & 2) == 0:
				var owner: = m.u32(10576292)
				var loc: = m.u32(10576296)
				var index: = m.u32(10576300)
				if f53a160() != 0 or (m.u16(10564616) & 1) == 0:
					m.set_u8(10564620, 0)
					present("card_menu_close")
					if loc == 0 or loc == 5 or loc == 10 or loc == 11:
						if owner == 0 and f5407b0() != 0:
							var mask: = f53bc40(effect, 0, loc, index)
							m.set_u16(10564618, mask)
							m.set_u16(10564616, (m.u16(10564616) & 65534) | int(mask != 0))
					elif loc >= 12 and loc <= 15:
						f571330(owner, loc)
				f53a130()
				if (m.u16(10564616) & 1) == 0:
					m.set_u8(10564620, 0)
					present("card_menu_close")
				else:
					f53a1a0()
				if m.u16(10564616) & 2:
					m.set_u8(10576016, 11)
				return 0
			m.set_u16(10564616, m.u16(10564616) & 65534)
			m.set_u8(10564620, 0)
			present("card_menu_close")
			if m.u32(10556584) & 258:
				m.set_u8(10576016, 1)
			return 0
		11:
			var descriptor: = m.u16(10564622)
			var loc: = descriptor >> 9
			if loc == 0 or loc == 5:
				m.set_u16(10564616, m.u16(10564616) & 65533)
				var zone_index: = m.u8(10564624) + loc
				if (m.u8(DuelMem.zone((descriptor >> 8) & 1, zone_index) + 6) & 2) == 0:
					issue(((descriptor & 65281) << 7) | 145, zone_index, 0, 0)
					descriptor = m.u16(10564622)
				var code: = ((((descriptor & 4294967043) << 8) | m.u16(effect + 2)) & 4294966336) | 64
				code = (code << 15) | (((m.u8(10564624) + (descriptor >> 9)) & 31) << 16) | m.u16(10564612)
				f53bac0(code, m.u32(effect + 6))
			elif loc == 11:
				f570040(1, 1, effect)
				if m.u16(10564616) & 2:
					return 0
			m.set_u32(10576016, (m.u32(10576016) & 4290772991) | 8388608)
			return 1
		100:
			f53ea40(61524, effect, 20)
			m.set_u8(10576016, 101)
			m.set_u32(10576016, m.u32(10576016) & 4286578687)
			m.set_u32(10574404, m.u32(10574404) & 4294901759)
			return 0
		101:
			return (m.u32(10574404) >> 16) & 1
		200:
			if f57fb00(effect) != 0:
				m.set_u32(10576016, m.u32(10576016) | 8388608)
	return 1


func f404070() -> int:
	var state: = m.u32(10573612)
	if (state & 127) == 0:
		present("portrait_reaction", {"player": m.u16(10571552) >> 15, "card_id": m.u16(10571554), "reaction": m.u16(10571558)})
		m.set_u32(10573612, state ^ (((state + 1) ^ state) & 127))


	f4376e0()
	m.set_u32(10573612, m.u32(10573612) & 4026531839)
	return 0




func f461350() -> int:
	var shown: = (m.u8(10564594) >> 1) & 7
	var hover: = f460f80()
	var result: = -1
	if shown == 2 and hover == 3 and f571d30(0) != 0:
		result = 3
	if shown == 3 and hover == 4:
		result = 4
	elif hover == 5:
		result = 5
	if ui_mouse_click:
		return result
	return -1


func f4613d0() -> int:
	return f461350()


func f53f8b0() -> int:
	m.set_u16(10556318, 0)
	m.set_u16(10556320, 0)
	m.set_u16(10556316, 0)
	for i in range(1, 41):
		var index: = f401ad0(m.u16(5889872 + i * 4))
		var count: = m.u16(10556316)
		m.set_u16(10556096 + count * 2, index)
		m.set_u16(10556316, count + 1)
		f540270(index, f53f860(index))
		var a: = 10551596 + index * 2
		m.set_u16(a, m.u16(a) | 16384)
	var fusion_count: = m.u32(5889872 + 41 * 4)
	if fusion_count & 2147483648:
		return 0
	for i in range(fusion_count):
		var index: = f401ad0(m.u16(5889872 + (42 + i) * 4))
		var count: = m.u16(10556320)
		m.set_u16(10556286 + count * 2, index)
		m.set_u16(10556320, count + 1)
		f540270(index, f53f860(index))
		var a: = 10551596 + index * 2
		m.set_u16(a, m.u16(a) | 16384)
	return 0


func f53fc10() -> int:
	f53fc90()
	present("collection_save_requested", {"address": 10551584, "size": 4488})
	return 0



func f540430(game_index: int) -> int:
	var shift: = (game_index + 1) & 31
	return ((1 << shift) - 1) & 65535


func f540450(game_index: int) -> int:
	for i in range(2048):
		var a: = 10551596 + i * 2
		m.set_u16(a, m.u16(a) & 49407)
	var changed: = 0
	for part in [[10556096, 10556316, 8], [10556286, 10556320, 12], [10556256, 10556318, 10]]:
		var i: = 0
		var base: int = part[0]
		var count_addr: int = part[1]
		var shift: int = part[2]
		while i < m.u16(count_addr):
			var index: = m.u16(base + i * 2)
			var allowed: = (f401b50(index) & f540430(game_index)) != 0
			if allowed:
				allowed = f53fd90(index) != 0
			var a: = 10551596 + index * 2
			var value: = m.u16(a)
			if not allowed or (value & 255) <= ((value >> shift) & 3):
				var count: = m.u16(count_addr) - 1
				m.set_u16(count_addr, count)
				m.set_u16(base + i * 2, m.u16(base + count * 2))
				changed = 1
			else:
				var field_mask: = 3 << shift
				m.set_u16(a, value ^ ((((value & field_mask) + (1 << shift)) ^ value) & field_mask))
				i += 1
	return changed



var _f_gui_input_packet: Array[int] = []

func submit_original_input(pressed: int, held: int, player: int, location: int, position: int) -> void :
	_f_gui_input_packet.assign([pressed, held, player, location, position])


func f5407f0() -> int:
	if _f_gui_input_packet.size() != 5:

		return _unported(5507056)
	var config: = f5407d0()
	m.set_u32(config + 8, _f_gui_input_packet[0])
	m.set_u16(config + 4, _f_gui_input_packet[1])
	m.set_u32(10576292, _f_gui_input_packet[2])
	m.set_u32(10576296, _f_gui_input_packet[3])
	m.set_u32(10576300, _f_gui_input_packet[4])
	_f_gui_input_packet.clear()
	return 0


func f541890() -> int:
	f5407f0()
	if not unported_calls.is_empty():
		return 0
	return f53dbf0()


func f542a20(p: int) -> int:
	var count: = mini(f4073e0(), 5)
	var ordered: Array[int] = []
	for rank in range(count):
		var selected: = -1
		for i in range(f4073e0()):
			if f407570(i) == rank + 1:
				selected = 10556964 + i * 4
		if selected < 0:

			return _unported(5515808)
		ordered.append(selected)
	for op in [101, 106]:
		for i in range(count - 1, -1, -1):
			var entry: = ordered[i]
			issue((32768 if p != 0 else 0) | op, m.u16(entry), m.u16(entry + 2), 0)
	return 0
