class_name JoeyPortZI
extends JoeyPortZH



func f5a0090() -> int:
	if f5a00c0() & 65535 == 0:
		m.set_u16(10844164, m.u16(10844164) & 65534)
		m.set_u16(10844168, m.u16(10844168) & 65280)
		m.set_u16(10844166, 0)
	return 0


func f5a00c0() -> int:
	var location: = m.u32(10833992)
	var card: = f5beeb0()
	if location not in [0, 5, 10, 11, 12, 13, 14, 15]:
		return 0
	if location in [0, 5, 10, 11] and card & 65535 == 0:
		return 0
	m.set_u16(10844168, m.u16(10844168) & 65280)
	var actions: = f5a0140() & 65535
	m.set_u16(10844164, (m.u16(10844164) & 65534) | int(actions != 0))
	m.set_u16(10844166, actions)
	return m.u16(10844164) & 1


func f5a0140() -> int:
	return f5a0150(f5beeb0())


func f5a0150(card: int) -> int:
	var p: = m.u32(10833988)
	var location: = m.u32(10833992)
	var index: = m.u32(10833996)
	match location:
		0:
			return card if card & 65535 == 0 else f5a0530(card, p, index)
		5:
			return card if card & 65535 == 0 else f5a08f0(card, p, index)
		10:
			return card if card & 65535 == 0 else f5a08f0(card, p, 5)
		11:
			return card if card & 65535 == 0 else f5a02a0(card, p, index)
		12, 13, 14, 15:
			var result: = (f5a0010(p, location) | f5a0070(0, p, location)) & 65535
			if p == (m.u16(JoeyMem.MODE) & 1) and location == 13 and (result != 0 or f5aa480() != 0):
				result |= 256
			return result
	return 0


func _zi_effect(card: int, p: int, z: int, bits: int) -> int:
	var desc: = m.local(20)
	m.set_u16(desc, card)
	m.set_u16(desc + 2, (p & 1) | ((z & 31) << 1) | bits)
	m.set_u16(desc + 4, _zi_identity(p, z) * 32)
	f45e240(4)
	return f57e490(desc, 0)


func f5a0800(card: int, p: int, z: int) -> int:
	if f402690(card) != 0 and f568030(card & 65535) != 0:
		return _zi_effect(card, p, z, 4096)
	return 0


func f5a0530(card: int, p: int, z: int) -> int:
	var at: = JoeyMem.zone(p, z)
	var flags: = m.u16(at + 6)
	if p == ( ~ m.u8(JoeyMem.MODE) & 1):
		if f402690(card) == 0 or flags & 2 == 0 or f568310(card & 65535) == 0:
			return 0
		return 8 if _zi_effect(card, p, z, 20480) != 0 else 0
	var phase: = (m.u8(JoeyMem.TURN) >> 1) & 7
	if phase == 1:
		if flags & 2 == 0 or f4022e0(card) not in [416, 579]:
			return 0
		return 8 if f57ec70(p, z, card & 65535) != 0 else 0
	var actions: = 0
	if phase in [2, 4]:
		if f56b440(card & 65535, _zi_identity(p, z)) == 0:
			if f56b5a0(p, z) != 0:
				if flags & 2 == 0:
					if flags & 1 == 0:
						actions = 32
					if f570a70(p) != 0:
						var can_flip: = f5675f0(card)
						actions |= 2
						if can_flip != 0 and (f570b40(p) == 0 or f569cb0(p) == 0):
							actions &= ~ 2
				else:
					actions = 64 if flags & 1 else 32
		elif p == (m.u16(JoeyMem.MODE) & 1):
			f45e240(16)
		if flags & 2 and f5a0800(card, p, z) != 0:
			actions |= 8
	elif phase == 3:
		if (m.u16(JoeyMem.pl(p) + 16) & (1 << (z & 31))) == 0:
			f45e240(7)
			if f56b730(p, z, 1) != 0:
				return 4
		else:
			f45e240(8)
	return actions


func f5a02a0(card: int, p: int, hand: int) -> int:
	if p == ( ~ m.u8(JoeyMem.MODE) & 1):
		return 0
	var local: = p == (m.u16(JoeyMem.MODE) & 1)
	if f56b440(card & 65535, 4294967295) != 0:
		if local:
			f45e240(16)
		return 0
	if f570a10(p, card & 65535) == 0:
		if local:
			f45e240(23)
		return 0
	var phase: = (m.u8(JoeyMem.TURN) >> 1) & 7
	var kind: = f4025d0(card) & 65535
	var actions: = 0
	if phase in [2, 4]:
		if kind == 21:
			if f56a430(p, card) != 0:
				actions = 16
			else:
				f45e240(12)
		elif kind == 22:
			if f56a430(p, card) != 0:
				actions = 8 if f57edd0(p, hand, card & 65535) != 0 else 0
				if f5685c0(card & 65535) == 0:
					actions |= 16
			else:
				f45e240(12)
		else:
			if f567a00(card) == 0:
				if m.u32(JoeyMem.pl(p) + 1744) & 131072:
					f45e240(2)
					actions = f5aae00(p, card)
				else:
					actions = f5aab90(p, card) | f5aae00(p, card)
			else:
				f45e240(13)
				actions = f5aae00(p, card)
			if f5682d0(card & 65535) != 0 and f57edd0(p, hand, card & 65535) != 0:
				actions |= 8
	elif phase == 3:
		if kind == 21:
			f45e240(15)
		elif kind == 22:
			if f402700(card) & 65535 != 5:
				f45e240(5)
		else:
			f45e240(6)
	if local and kind == 22 and f402700(card) & 65535 == 5 and f56a430(p, card) != 0 and f57edd0(p, hand, card & 65535) != 0:
		actions |= 8
	if kind == 22 and actions & 8 and f5699c0(1180) != 0:
		actions &= 65527
	if f402690(card) == 0 and f5709d0(p, 1312) != 0:
		actions &= 65511
	return actions & 65535


func f5a08f0(card: int, p: int, z: int) -> int:
	var at: = JoeyMem.zone(p, z + 5)
	var flags: = m.u16(at + 6)
	if m.u32(10833992) < 11 and f56b440(card & 65535, _zi_identity(p, z + 5)) != 0:
		if p == (m.u16(JoeyMem.MODE) & 1):
			f45e240(16)
		return 0
	if p == ( ~ m.u8(JoeyMem.MODE) & 1):
		if f402690(card) == 0 and flags & 2 and f568310(card & 65535) != 0:
			return 8 if _zi_effect(card, p, z + 5, 20480) != 0 else 0
		return 0
	var result: = 0
	var kind: = f4025d0(card) & 65535
	var valid: = 0
	if kind == 21:
		if flags & 2 == 0:
			f45e240(4)
			if flags & 1024:
				valid = f57ed20(p, z + 5, card & 65535)
			else:
				f45e240(1)
		elif f402690(card) == 0 and f568030(card & 65535) != 0:
			valid = _zi_effect(card, p, z + 5, 4096)
	elif kind == 22:
		if flags & 2:
			if f402690(card) == 0 and f568030(card & 65535) != 0:
				f45e240(4)
				valid = f57ec70(p, z + 5, card & 65535)
		else:
			f45e240(4)
			if flags & 1024:
				var phase: = m.u16(JoeyMem.TURN) & 14
				var allowed: = f402700(card) & 65535 == 5 or (phase in [4, 8] and (m.u8(JoeyMem.TURN) ^ m.u8(JoeyMem.MODE)) & 1 == 0)
				if (phase == 2 and f4022e0(card) == 1064) or allowed:
					if f402700(card) & 65535 == 3:
						f45e240(10)
					valid = f57ed20(p, z + 5, card & 65535)
				elif phase == 6:
					f45e240(5)
	if valid != 0:
		result = 8
	if f402690(card) == 0 and f56db30(p, 11, 1312) != 0:
		result = 0
	return result


func _zi_identity(p: int, z: int) -> int:
	var entry: = m.u32(JoeyMem.zone(p, z))
	return ((entry >> 12) & 1) + ((entry >> 24) & 127) * 2


func f57edd0(p: int, hand: int, card: int) -> int:
	var descriptor: = m.local(20)
	var entry: = m.u32(JoeyMem.pl(p) + 1748 + hand * 4)
	m.set_u16(descriptor, card)
	m.set_u16(descriptor + 2, (p & 1) | 22)
	m.set_u16(descriptor + 4, (((entry >> 12) & 1) + ((entry >> 24) & 127) * 2) * 32)
	return f57e650(descriptor, 0)


func f59def0(card: int) -> int:
	match f4022e0(card) & 65535:
		1514: return 3
		1515: return 2
		1516, 1517, 1518, 1519: return 1
	return 0


func f40ccb0(index: int) -> int:
	for i in range(m.u16(10847652)):
		if index == m.u16(10847396 + i * 2) >> 8:
			m.set_u16(10846882, i)
			return 0
	m.set_u16(10846882, 65535)
	return 0
