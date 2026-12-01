class_name JoeyPortZH
extends JoeyPortZG


func _jh_state(value: int) -> int:
	m.set_u8(10844169, value)
	return 0

func _jh_next() -> int:
	return _jh_state(m.u8(10844169) + 1)

func _jh_done(result: int = 0) -> int:
	m.set_u16(10844164, m.u16(10844164) & 65533)
	return result

func _jh_cpu() -> bool:
	return ((m.u32(10833500) >> 1) >> (m.u8(10844171) & 1)) & 1 != 0

func _jh_cancel() -> bool:
	return (m.u32(10833492) & 258) != 0

func _jh_pick(slot: int, p: int, z: int) -> void :
	var masks: = [4026073087, 3754426367, 3191865343]
	var shifts: = [16, 19, 22]
	var owner: = [12, 10, 8]
	var present: = [512, 128, 32]
	m.set_u32(10834048, (m.u32(10834048) & masks[slot]) | (((p & 1) << owner[slot] | (z & 7) | present[slot]) << shifts[slot]))

func _jh_accept(slot: int, z: int) -> int:
	f44ef40(1)
	f486ca0(m.u32(10833988), z)
	_jh_pick(slot, m.u32(10833988), m.u32(10833996))
	return _jh_state(15)

func _jh_special_locked(p: int, ordinal: int, table: bool) -> bool:
	if f56a000(p):
		return false
	var locked: = true
	for n in range(ordinal + 1, 3):
		var index: = f402460(m.u16(6148100 + n * 4) if table else n + 370) & 65535
		for z in range(5):
			if (m.u32(JoeyMem.zone(p, z)) & 4095) == index and f56a140(p, p, z) and f569e10(p, z):
				locked = false
				break
	return locked

func f59df40(face: int, set_card: int, announce: int) -> int:
	var state: = m.u8(10844169)
	var p: = m.u8(10844171) & 1
	var hand: = m.u8(10844172)
	var index: = m.u16(10844162)
	var first: = m.local(256)
	var second: = m.local(256)
	match state:
		0:
			m.set_u16(10844170, m.u16(10844170) & 65280)
			m.set_u32(10834048, m.u32(10834048) & 4060086271)
			var id: = f4022e0(index) & 65535
			var special: = {1250: 90, 373: 30, 55: 20, 56: 20, 66: 20, 845: 40, 1257: 80}
			if special.has(id):
				return _jh_state(special[id])
			var kind: = (m.u32(10844164) >> 3) & 15
			if id == 1350 and kind in [10, 11]:
				f5adbf0(p, hand, f56a030(p), 0, face)
				return _jh_done(1)
			if id >= 1514 and id <= 1519:
				return _jh_state(50)
			var level: = f4026c0(index) & 65535
			if level <= 4:
				var dest: = f56a030(p)
				if set_card:
					f5adbf0(p, hand, dest, 0, face)
				else:
					f5ad740(p, hand, dest, 0, face)
					if announce:
						f579930(p, 17, 1)
				if (f4022e0(m.u16(10844162)) & 65535) == 1520 and ((m.u32(10844164) >> 3) & 15) in [10, 11]:
					if f599e30(1 - p, 1520, 0) and _s32(f56a000(1 - p)) > 0 and f570b40(1 - p):
						var z: = f56a030(p)
						f5ba860((((p << 15 | (z & 255)) & 4294967071 | 32) << 16) | m.u16(10844162), m.u8(10844174))
				return _jh_done(1)
			return _jh_state(10 if level in [5, 6] else 1)
		1:
			if not _jh_cpu():
				f5bf800(m.u32(6224436))
				f5bf9a0(1, 0)
				return _jh_next()
			var a: = f5aed60(p, 4294967295, int(set_card == 0))
			var b: = f5aed60(p, a, int(set_card == 0))
			if _s32(a) != -1 and _s32(b) != -1:
				m.set_u32(10834048, (((((b & 1) << 1 | (a & 1)) << 9 | ((b >> 8) & 255)) & 4294967047 | 192) << 3 | ((a >> 8) & 7)) << 16 | (m.u32(10834048) & 3485532159))
				return _jh_state(15)
			return _jh_done()
		2:
			if m.u16(10836148) == 0:
				return _jh_done()
			_jh_next()
			return _jh_select_tribute(3, p, set_card)
		3, 4, 5, 11:
			if state == 4:
				_jh_next()
			return _jh_select_tribute(5 if state == 4 else state, p, set_card)
		10:
			if _jh_cpu():
				var chosen: = f5aed60(p, 4294967295, int(set_card == 0))
				if _s32(chosen) == -1:
					return _jh_done()
				_jh_pick(0, chosen & 1, (chosen >> 8) & 7)
				return _jh_state(15)
			f5bf800(m.u32(6224432))
			f5bf9a0(1, 0)
			return _jh_next()
		15:
			var picks: = m.u32(10834048)
			var dest: = 4294967295
			for n in range(3):
				var z: = (picks >> (16 + n * 3)) & 7
				if (picks & (33554432 << n)) and ((picks >> (28 + n)) & 1) == p and f569e10(p, z):
					dest = z
					break
			if dest == 4294967295:
				dest = f56a030(p)
			if _s32(dest) < 0:
				f486d20()
				return _jh_done(1)
			var tributes: = ((picks >> 4) & 8388608) + ((picks >> 10) & 1048576) + ((picks >> 6) & 458752)
			tributes |= ((picks >> 17) & 4096) + ((picks >> 11) & 1792) + ((picks >> 11) & 32768)
			tributes |= ((picks >> 24) & 16) + ((picks >> 16) & 7) + ((picks >> 18) & 128)
			if set_card:
				f5adbf0(p, hand, dest, tributes, face)
				return _jh_done(1)
			f5ad740(p, hand, dest, tributes, face)
			if announce:
				f579930(p, 17, 1)
			return _jh_done(1)
		20:
			f5bdf40(first, 209, f402290(index))
			f5bdf40(second, first, f402290(f402460(277)))
			f5bf800(second)
			return _jh_next()
		21:
			if _jh_cancel():
				f44ef40(2)
				return _jh_done()
			if f5aa440(15728880) == 0:
				return 0
			var effect: = m.local(20)
			m.set_u16(effect, index)
			m.set_u32(effect + 2, p)
			if f579a00(effect, ((m.u32(10833996) & 255) << 8) | (m.u32(10833988) & 255)) == 0 or f5aa480() == 0:
				return 0
			return _jh_accept(0, m.u32(10833992) + m.u32(10833996))
		30:
			f5bdf40(second, 210, f402290(f402460(m.u8(10844170) + 370)))
			f5bf800(second)
			return _jh_next()
		31:
			return _jh_sequential(p, false)
		40:
			if not _jh_cpu():
				f5bdf40(second, 211, f402290(f402460(m.u16(6148088 + m.u8(10844170) * 4))))
				f5bf800(second)
			return _jh_next()
		41:
			return _jh_sequential(p, true)
		42, 53:
			if state == 53 or f56a000(p):
				f5adbf0(p, hand, f56a030(p), 0, face)
			return _jh_done(1)
		50:
			var count: = _s32(f59def0(index))
			var messages: = {1514: 503, 1515: 531, 1516: 534, 1517: 533, 1518: 535, 1519: 536}
			var text_id: int = messages.get(f4022e0(index) & 65535, 0)
			m.set_u8(10844170, count)
			var own: = f5709d0(p, 1551) != 0
			if count < 2:
				f5bdf40(second, 216 if own else 217, text_id)
			else:
				f5bdf40(first, 214 if own else 215, text_id)
				f5bdfc0(second, first, count)
			if own:
				_jh_state(55)
			else:
				_jh_next()
			if not _jh_cpu():
				f5bf800(second)
			return 0
		51:
			if not _jh_cpu():
				f40c940(p, m.u8(10844170) + 6, f4022e0(index), 0)
			_jh_next()
			m.set_u8(10844170, 0)
			return 0
		52:
			var count: = _s32(f59def0(index))
			m.set_u8(10844170, m.u8(10844170) + 1)
			if m.u8(10844170) <= count:
				if _jh_cpu():
					if _s32(f5af5a0(p, index, 0)) < 0:
						return _jh_done()
				else:
					f40ccb0(m.u8(10844170))
				f575fe0(p, f40cab0(), 0)
				return 0
			return _jh_next()
		55:
			if _jh_cpu():
				m.set_u32(10833988, p)
				m.set_u32(10833996, f5bddb0(5))
			elif f5aa440(240) == 0:
				return 0
			var q: = m.u32(10833988)
			var z: = m.u32(10833996)
			if (f4022e0(index) & 65535) == 1514:
				if (f56f6d0(q, z) & 65535) != 3:
					return 0
			elif (f56f9e0(q, z) & 65535) != (f402650(index) & 65535):
				return 0
			if not _jh_cpu() and f5aa480() == 0:
				return 0
			f5778f0(q, z, 0)
			m.set_u8(10844170, m.u8(10844170) - 1)
			return _jh_state(53) if m.u8(10844170) == 0 else 0
		80:
			f5bdf40(first, 218, f402290(f402460(1410)))
			f5bdf40(second, first, f402290(f402460(1412)))
			f5bf800(second)
			return _jh_next()
		81, 83:
			if _jh_cancel():
				_jh_state(80)
				f486d20()
				return 0
			if f5aa440(15728880) == 0:
				return 0
			var q: = m.u32(10833988)
			var z: = m.u32(10833992) + m.u32(10833996)
			if state == 83 and q == ((m.u32(10834048) >> 28) & 1) and z == ((m.u32(10834048) >> 16) & 7):
				return 0
			if f56a140(p, q, z) == 0:
				return 0
			if state == 81 and (f4022e0(m.u16(JoeyMem.zone(q, z)) & 4095) & 65535) not in [1410, 1412]:
				return 0
			if f5aa480() == 0:
				return 0
			_jh_accept(0 if state == 81 else 1, z)
			return _jh_state(82 if state == 81 else 15)
		82:
			f5bf800(m.u32(6224444))
			return _jh_next()
		90:
			if face == 0 or m.u8(JoeyMem.pl(p) + 8) != 1 or f56a000(p) == 0:
				m.set_u16(10836148, 0)
			elif _s32(f56a200(p, 4294967295)) < 2:
				m.set_u16(10836148, 1)
			else:
				f5bdf40(second, 114, f402290(index))
				f5bf800(second)
				f5bf9a0(1, 0)
			return _jh_next()
		91:
			if m.u16(10836148) == 0:
				return _jh_state(1)
			f5ad740(p, hand, f56a030(p), 0, 1)
			if announce:
				f579930(p, 17, 1)
			return _jh_done(1)
	return _jh_done()


func _jh_select_tribute(state: int, p: int, set_card: int) -> int:
	if state == 11 and m.u16(10836148) == 0:
		return _jh_done()
	if _jh_cancel():
		f486d20()
		return _jh_state(10 if state == 11 else 1)
	if f5aa440(15728880) == 0:
		return 0
	var q: = m.u32(10833988)
	var z: = m.u32(10833996)
	if state == 5 and q == ((m.u32(10834048) >> 28) & 1) and z == ((m.u32(10834048) >> 16) & 7):
		return 0
	if f56a0d0(p, q, z) == 0 and (set_card == 0 or f56a140(p, q, z) == 0):
		return 0
	if state != 5 and f56a000(p) == 0 and (q != p or f569e10(q, z) == 0):
		return 0
	if f5aa480() == 0:
		return 0
	f44ef40(1)
	f486ca0(q, m.u32(10833992) + z)
	_jh_pick(1 if state == 5 else 0, q, z)
	return _jh_next() if state == 3 else _jh_state(15)


func _jh_sequential(p: int, table: bool) -> int:
	var ordinal: = m.u8(10844170)
	var locked: = _jh_special_locked(p, ordinal, table)
	var q: = m.u32(10833988)
	var z: = m.u32(10833996)
	var area: = m.u32(10833992)
	if not table:
		if _jh_cancel():
			f486d20()
			return _jh_done()
		if f5aa440(15728880) == 0:
			return 0
		q = m.u32(10833988)
		z = m.u32(10833996)

		if (f4022e0(m.u16(JoeyMem.zone(q, z)) & 4095) & 65535) != ordinal + 370:
			return 0
		if f56a140(p, q, z) == 0:
			return 0
		if locked:
			if q != p or f569e10(q, z) == 0:
				return 0
		elif q != p and (m.u8(JoeyMem.zone(q, z) + 6) & 2) == 0:
			return 0
		if f5aa480() == 0:
			return 0
		f486ca0(q, z)
		if ordinal < 3:
			_jh_pick(ordinal, q, z)
		m.set_u8(10844170, ordinal + 1)
		return _jh_state(30 if m.u8(10844170) < 3 else 15)
	var desired: = f402460(m.u16(6148100 + ordinal * 4)) & 65535
	var found: = false
	if _jh_cpu():
		if not locked:
			for i in range(m.u8(JoeyMem.pl(p) + 8)):
				if (m.u32(JoeyMem.pl(p) + 1748 + i * 4) & 4095) == desired:
					q = p
					z = i
					area = 11
					found = true
					break
		if not found:
			for side in [1 - p, p]:
				for slot in range(5):
					var entry: = JoeyMem.zone(side, slot)
					if (m.u32(entry) & 4095) == desired and f56a140(p, side, slot) and (side == p or (m.u8(entry + 6) & 2)):
						q = side
						z = slot
						area = 0
						found = true
						break
				if found:
					break
		if not found:
			return 0
	else:
		if _jh_cancel():
			return _jh_state(40)
		if f5aa440(15794417) == 0:
			return 0
		q = m.u32(10833988)
		z = m.u32(10833996)
		area = m.u32(10833992)
		if (f570230(q, area, z) & 65535) != desired:
			return 0
		if locked or q != p or area != 11:
			if area > 4 or f56a140(p, q, area + z) == 0:
				return 0
			if locked:
				if q != p or f569e10(q, area + z) == 0:
					return 0
			elif q != p and (m.u8(JoeyMem.zone(q, area + z) + 6) & 2) == 0:
				return 0
		if f5aa480() == 0:
			return 0
	if area == 11:
		if z < m.u8(10844172):
			m.set_u8(10844172, m.u8(10844172) - 1)
		f575af0(q, f5700f0(q, 11, z), 0)
	else:
		f577b30(q, z + area)
	m.set_u8(10844170, ordinal + 1)
	return _jh_state(42 if m.u8(10844170) > 2 else 40)
