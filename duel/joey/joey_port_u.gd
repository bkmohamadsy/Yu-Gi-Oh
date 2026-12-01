class_name JoeyPortU
extends JoeyPortT



const _JU_ACTION: = 10834048
const _JU_FLAGS: = 10834062


func _ju_next() -> void :
	var v: = m.u16(_JU_FLAGS)
	m.set_u16(_JU_FLAGS, v ^ (((v & 65504) + 32 ^ v) & 4064))


func _ju_step() -> int:
	return (m.u16(_JU_FLAGS) >> 5) & 127


func _ju_at() -> int:
	var a: = m.u32(_JU_ACTION)
	return JoeyMem.zone(a & 1, (a >> 1) & 31)


func _ju_ref(with_face: bool = false) -> int:
	var a: = m.u32(_JU_ACTION)
	var e: = m.u32(_ju_at())
	var ref: = ((a & 1) << 8) | (((a >> 1) & 15) << 9) | JoeyMem.ident(e)
	if with_face:
		ref |= (m.u8(_ju_at() + 6) & 3) << 13
	else:
		ref |= ((a >> 15) & 1) << 13
	return ref & 65535


func _ju_tribute(packed: int) -> int:
	var b: = (packed >> 8) & 255
	var c: = (packed >> 16) & 255
	return ((((((((c & 16) << 1 | b & 16) << 1 | packed & 16) << 2 | c & 7) << 2 | c & 128) << 1 | b & 135) << 1 | packed & 128) << 2 | packed & 7) << 16


func _ju_pay_tributes() -> void :
	for i in range(3):
		var a: = m.u32(_JU_ACTION)
		if a & (33554432 << i):
			f5b9170(((a >> (28 + i)) << 15) | 87, (a >> (16 + i * 3)) & 7, 0, 0)
	for i in range(3):
		var a: = m.u32(_JU_ACTION)
		if a & (33554432 << i):
			f577b30((a >> (28 + i)) & 1, (a >> (16 + i * 3)) & 7)


func f5aa180(p: int, kind: int, z: int, mask: int) -> int:
	var at: = JoeyMem.zone(p, kind + z)
	var card_kind: = f4025d0(m.u16(at) & 4095) if kind < 10 else mask
	var shift: = 16 if p == (( ~ m.u8(JoeyMem.MODE)) & 1) else 0
	match kind:
		0:
			if mask & (240 << shift) and m.u32(at) & 4095:
				var flags: = m.u8(at + 6)
				var face: = (mask & (32 << shift) != 0 and flags & 2 != 0) or (mask & (16 << shift) != 0 and flags & 2 == 0)
				var pos: = (mask & (128 << shift) != 0 and flags & 1 != 0) or (mask & (64 << shift) != 0 and flags & 1 == 0)
				return int(face and pos)
		5:
			var selected: = mask & (14 << shift)
			if selected and m.u32(at) & 4095:
				if m.u8(at + 6) & 2 == 0:
					return int(mask & (2 << shift) != 0)
				if selected != ((2 << shift) & 65535):
					return int(mask & ((8 if card_kind == 21 else 4) << shift) != 0)
		10:
			at = JoeyMem.zone(p, 10)
			if m.u32(at) & 4095:
				return int(mask & ((4 if m.u16(at + 6) & 2 else 2) << shift) != 0)
		11:
			return int(mask & (1 << shift) != 0 and z < m.u8(JoeyMem.pl(p) + 8))
	return 0


func f5aa440(mask: int) -> int:
	if f5beed0():
		return f5aa180(m.u32(10833988), _s32(m.u32(10833992)), _s32(m.u32(10833996)), mask)
	return 0


func f5aa480() -> int:
	f4182d0()
	return m.u32(10833492) & 513


func f5aa490() -> int:
	var p: = m.u32(10833988)
	var kind: = _s32(m.u32(10833992))
	var z: = _s32(m.u32(10833996))
	var keys: = m.u32(10833492)
	if f5bee70():
		p = m.u32(10834000)
		kind = _s32(m.u32(10834004))
		z = _s32(m.u32(10834008))
	var other: = p == (( ~ m.u8(JoeyMem.MODE)) & 1)
	m.set_u32(10833984, m.u32(10833984) | 1)
	if f44b980() == 0:
		for i in range(4):
			if keys & (65536 << i):
				var dest: int = [13, 14, 12, 15][i]
				f5bdbd0(p ^ int(kind == dest), dest, 0)
				return 0
	elif f48dd20(0) == 0 and keys & 268369920:
		var i: = 0
		while keys & (65536 << i) == 0:
			i += 1
		if f479b30():
			i += 12
		f48dd00(0, f402560(i + 2500))
		var local: = m.local(2)
		m.set_u16(local, i)
		f5bd090(61446, local, 2)
	var direction: = -1
	if keys & 32:
		direction = 1 if other else 0
	elif keys & 16:
		direction = 0 if other else 1
	elif keys & 64:
		direction = 3 if other else 2
	elif keys & 128:
		direction = 2 if other else 3
	if direction < 0 or kind not in [0, 5, 10, 11, 12, 13, 14, 15]:
		return 0
	if direction < 2:
		if kind == 11:
			var count: = m.u8(JoeyMem.pl(p) + 8)
			if count == 0:
				return 0
			z = (z + 1 if z < count - 1 else 0) if direction == 1 else (z - 1 if z > 0 else count - 1)
		elif kind in [0, 5]:
			if direction == 1:
				if z < 4:
					z += 1
				else:
					kind = 14 if kind == 0 else 13
					z = 0
			elif z > 0:
				z -= 1
			else:
				kind = 10 if kind == 0 else 12
				z = 0
		elif direction == 1:
			kind = {10: 0, 12: 5, 13: 12, 14: 10, 15: 10}[kind]
			z = 0
		else:
			kind = {10: 14, 12: 13, 13: 5, 14: 0, 15: 0}[kind]
			z = 4 if kind in [0, 5] else 0
	elif direction == 3:
		if kind == 11:
			z = f5bf300(p, 11, z, 1 - p, 11)
			p = 1 - p
		elif kind in [5, 12, 13]:
			z = f5bf300(p, kind, z, p, 11)
			kind = 11
		else:
			kind = {0: 5, 10: 12, 14: 13, 15: 14}[kind]
			if kind != 5:
				z = 0
	else:
		if kind == 0:
			p = 1 - p
			z = 4 - z
		elif kind == 5:
			kind = 0
		elif kind == 11:
			z = f5bf300(p, 11, z, p, 5)
			kind = 5
		elif kind in [10, 15]:
			p = 1 - p
			kind = 15 if kind == 10 else 10
			z = 0
		else:
			kind = {12: 10, 13: 14, 14: 15}[kind]
			z = 0
	f5bdbd0(p, kind, z)
	f44ef40(0)
	return 0


func f5aab30(p: int, mode: int) -> int:
	if _s32(f56a030(p)) >= 0:
		return 1
	for z in range(5):
		if (f56a0d0(p, p, z) if mode == 0 else f56a140(p, p, z)) and f569e10(p, z):
			return 1
	return 0


func _ju_error(p: int, code: int, value: int = 0) -> int:
	if p == m.u32(JoeyMem.MODE) & 1:
		f45e240(code)
	return value


func f5aab90(p: int, card: int) -> int:
	if card & 65535 == 0 or f402690(card) == 0:
		return 0
	if f56b440(card & 65535, 4294967295):
		return _ju_error(p, 16)
	if f570a10(p, card & 65535) == 0:
		return _ju_error(p, 23)
	if f567a00(card):
		return 0
	var normal: = 1
	var settable: = 16
	if f570a70(p) == 0:
		if f5699c0(1151):
			settable = 0
		normal = 0
		_ju_error(p, 17)
	var result: = 0
	if s16(f4022e0(card)) == 1250 and m.u8(JoeyMem.pl(p) + 8) == 1 and f56a000(p):
		result = normal
	var level: = f4026c0(card) & 65535
	if level <= 4:
		if f56a000(p) == 0:
			return _ju_error(p, 11, result)
	else:
		if _s32(f56a200(p, 4294967295)) < (1 if level <= 6 else 2):
			return _ju_error(p, 0, result)
		if f5aab30(p, 0) == 0:
			return _ju_error(p, 11, result)
	return result | settable | normal


func f5aae00(p: int, card: int) -> int:
	if card & 65535 == 0 or f402690(card) == 0:
		return 0
	var id: = f4022e0(card) & 65535
	if id != 378 and f56b440(card & 65535, 4294967295):
		return _ju_error(p, 16)
	if f570a10(p, card & 65535) == 0:
		return _ju_error(p, 23)
	if f570b40(p) == 0:
		return _ju_error(p, 17)
	var ok: = 0
	match id:
		55, 56, 66: ok = f5ab1a0(p, card & 65535)
		373: ok = f5ab280(p)
		378: ok = int(f56a000(p) != 0 and f5699c0(1243) != 0)
		726, 727, 728, 766:
			if f569cb0(p):
				var level: = f4026c0(card) & 65535
				if level <= 4:
					ok = f56a000(p)
				else:
					if _s32(f56a290(p, 4294967295)) < (1 if level <= 6 else 2):
						return _ju_error(p, 0)
					ok = f5aab30(p, 1)
				if ok == 0:
					return _ju_error(p, 11)
		845: ok = f5ab3f0(p)
		1257: ok = f5ab580(p)
		1350:
			if f56a000(p):
				ok = int(_s32(f569d50(1 - p)) > _s32(f569d50(p)) + 1)
		1514, 1515, 1516, 1517, 1518, 1519: ok = f5ab640(p, card)
		1520: ok = f56a000(p)
	return 3072 if ok else 0


func f5ab1a0(p: int, card: int) -> int:
	var local: = m.local(20)
	m.set_u16(local, card)
	m.set_u32(local + 2, (p & 1) | 22)
	for z in range(5):
		if f579a00(local, (z << 8) | (p & 255)):
			if f56a000(p) or f569e10(p, z):
				return 1
	if f56a000(p):
		for z in range(5):
			if f579a00(local, (z << 8) | ((1 - p) & 255)):
				return 1
	return 0


func _ju_parts(p: int, ids: Array, grave: bool) -> int:
	var available: = f56a000(p)
	if _s32(f5699c0(1418)) > 0:
		return 0
	for id: int in ids:
		var index: = f402460(id) & 65535
		var found: = false
		for z in range(5):
			if m.u32(JoeyMem.zone(p, z)) & 4095 == index and f56a140(p, p, z):
				found = true
				if f569e10(p, z):
					available += 1
		for z in range(5):
			var at: = JoeyMem.zone(1 - p, z)
			if m.u32(at) & 4095 == index and f56a140(p, 1 - p, z) and m.u8(at + 6) & 2:
				found = true
				break
		if grave:
			if f56d2c0(p, id) == 0 and not found:
				return 0
		elif not found:
			return 0
	return int(available != 0)


func f5ab280(p: int) -> int:
	return _ju_parts(p, [370, 371, 372], false)


func f5ab3f0(p: int) -> int:
	return _ju_parts(p, [737, 756, 800], true)


func f5ab580(p: int) -> int:
	if _s32(f5699c0(1418)) < 1 and _s32(f56a290(p, 4294967295)) > 1:
		for q in range(2):
			for z in range(5):
				if f56a140(p, p ^ q, z) and s16(f4022e0(m.u16(JoeyMem.zone(p ^ q, z)) & 4095)) in [1410, 1412]:
					return 1
	return 0


func f5ab640(p: int, card: int) -> int:
	var field: = f5709d0(p, 1551)
	if f570b40(p) == 0 or f570bb0(p) == 0:
		return 0
	if f56a000(p) == 0 and field == 0:
		return 0
	var id: = s16(f4022e0(card))
	var need: = 3 if id == 1514 else (2 if id == 1515 else 1)
	if field:
		for z in range(5):
			if m.u32(JoeyMem.zone(p, z)) & 4095:
				var same: = s16(f56f6d0(p, z)) == 3 if id == 1514 else s16(f56f9e0(p, z)) == s16(f402650(card))
				if same:
					need -= 1
					if need == 0:
						return 1
		return 0
	return int(need <= _s32(f599e30(p, f4022e0(card), 0)))


func f5ab7a0(card: int) -> int:
	return int((f4022e0(card) & 65535) in [55, 56, 66, 373, 726, 727, 728, 766, 845, 1202, 1257, 1350, 1514, 1515, 1516, 1517, 1518, 1519, 1520])


func f5ab820() -> int:
	if m.u16(_JU_FLAGS) & 1 == 0:
		return 0
	var a: = m.u32(_JU_ACTION)
	if m.u16(_JU_FLAGS) & 2 == 0 or m.u32(JoeyMem.MODE) & 1 == a & 1:
		var action: = (m.u8(_JU_FLAGS) >> 2) & 7
		var done: = 1
		match action:
			1: done = f5abd00()
			2: done = f5ac870()
			3: done = f5ac990()
			4: done = f5acf10()
			5: done = f5ad210()
			6: done = f5ad350()
		if done == 0:
			return 1
	elif m.u8(10846816) & 64 == 0:
		return 1
	m.set_u16(_JU_FLAGS, m.u16(_JU_FLAGS) & 65534)
	a = m.u32(_JU_ACTION)
	var at: = _ju_at()
	var entry: = m.u32(at)
	if entry & 4095:
		var face: = m.u8(at + 6) & 2
		var card: = entry & 4095
		var ref: = _ju_ref() | (((a >> 14) & 1) << 14)
		var action: = (m.u8(_JU_FLAGS) >> 2) & 7
		var event: = 7
		if action in [1, 2]:
			event = 5 if a & 16384 else 8
		elif action == 3:
			event = 7 if f5675f0(card) else 6
		if m.u8(10834060) & 32:
			var owner: = (entry >> 12) & 1
			for z in range(5, 10):
				var e: = m.u32(JoeyMem.zone(owner, z))
				if s16(f4022e0(e & 4095)) == 1429:
					if m.u8(10837140) == 0:
						f5ba490(((((event & 63) | (owner << 6)) << 9 | z | 32) << 16) | (e & 4095), JoeyMem.ident(e), ref)
					else:
						f5b9170(_jq_op(owner, 136), z, 1, 0)
		if face:
			if f56c460(a & 1, (a >> 1) & 31) == 0 and f5699c0(1552):
				f5b9170((a << 15) | 30, 1552, 1, 0)
				f579990(a & 1, (a >> 1) & 31, 18, 1)
			if f56b440(card, JoeyMem.ident(m.u32(_ju_at()))) == 0:
				match f4022e0(card) & 65535:
					726, 727, 728, 766:
						f579990(a & 1, (a >> 1) & 31, 18, 1)
					751:
						f578390(a & 1, f402460(751), (a >> 1) & 31)
						f59ccf0()
		f598590(m.u16(JoeyMem.TURN) & 1, event, ref)
	if m.u16(_JU_FLAGS) & 2 and m.u32(JoeyMem.MODE) & 1 == m.u32(_JU_ACTION) & 1:
		f5bd050(61531, 0, 0, 0)
	return m.u8(_JU_FLAGS) & 1


func f5abd00() -> int:
	var a: = m.u32(_JU_ACTION)
	var phase: = _ju_step()
	if phase == 0:
		m.set_u16(_JU_FLAGS, (m.u16(_JU_FLAGS) & 61503) | 32)
		phase = 1
	match phase:
		1:
			if a & 16384:
				f5b9170((a << 15) | 230, f4022e0(m.u16(10834052)), 0, ((a >> 26) & 1) + ((a >> 25) & 1))
			_ju_pay_tributes()
			a = m.u32(_JU_ACTION)
			f5b9170((a << 15) | 206, f4022e0(m.u16(10834052)), (((a >> 1) & 31) << 8) | ((a >> 6) & 255), (((a >> 15) & 1) << 8) | ((a >> 14) & 1))
			_ju_next()
			return 0
		2:
			if a & 16384:
				f5b9170((a << 15) | 111, f4022e0(m.u16(10834052)), (a >> 1) & 31, 0)
				m.set_u16(_JU_FLAGS, (m.u16(_JU_FLAGS) & 61567) | 96)
			else:
				m.set_u16(_JU_FLAGS, (m.u16(_JU_FLAGS) & 61791) | 320)
			return 0
		3, 4, 5, 6, 7:
			return f5ac310(32)
		8:
			if m.u32(_ju_at()) & 4095 == 0:
				return 1
			f5b9170((a << 15) | 146, (a >> 1) & 31, m.u16(10834060) | (m.u32(_ju_at()) & 4294901760), 0)
			f59cb10(a & 1, (a >> 1) & 31)
			a = m.u32(_JU_ACTION)
			var card: = m.u16(10834052)
			if a & 16384 and f56b440(card, JoeyMem.ident(m.u32(_ju_at()))) == 0:
				var ref: = _ju_ref()
				var id: = f4022e0(card) & 65535
				if id in [499, 615, 1109, 1122, 1240, 1246, 1332]:
					f5ba490((((a & 62) | (a << 16) | 5184) << 15) | card, JoeyMem.ident(m.u32(_ju_at())), ref)
				elif id == 796 and a & 32768 == 0:
					f575190(a & 1, (a >> 1) & 31, 0, 0, 0)
				elif id in [1118, 1413]:
					f578390(a & 1, card, (a >> 1) & 31)
					f577840(a & 1, (a >> 1) & 31, 0, card)
			_ju_next()
			return 0
	return 1


func f5ac310(event: int) -> int:
	var ref: = _ju_ref(true)
	var phase: = _ju_step()
	var work: = m.u32(10834064)
	if phase == 3:
		if m.u16(10837120) > 1:
			m.set_u16(_JU_FLAGS, (m.u16(_JU_FLAGS) & 61727) | 256)
			return 0
		if m.u32(JoeyMem.zone((ref >> 8) & 1, (ref >> 9) & 15)) & 4095 == 0:
			return 1
		m.set_u16(10837140, m.u16(10837140) & 33023)
		m.set_u16(10834064, (work & 32768) | (m.u16(JoeyMem.TURN) & 1))
		m.set_u8(10844194, 0)
		_ju_next()
		phase = 4
	if phase == 4:
		while m.u32(10834064) & 32640 < 256:
			work = m.u32(10834064)
			var p: = work & 127
			var id: = m.u16(6148260 + (((work & 65535) >> 7) & 255) * 2)
			if f56aa50(p, id):
				var local: = m.local(20)
				m.set_u16(local, f402460(id))
				var zone: = f56a9e0(p, id)
				m.set_u16(local + 2, ((((event & 63) << 5) | (zone & 31)) << 1) | (p & 1))
				m.set_u16(local + 4, JoeyMem.ident(m.u32(JoeyMem.zone(work & 1, (zone & 31)))) << 5)
				m.set_u16(local + 16, ref)
				if f57e650(local, 0):
					f5bcf40(p, id)
					_ju_next()
					return 0
			var v: = m.u16(10834064)
			m.set_u16(10834064, v ^ (((v & 65408) + 128 ^ v) & 32640))
		work = m.u32(10834064)
		var toggled: = work ^ (((1 - (work & 127)) ^ work) & 127)
		m.set_u32(10834064, toggled & 4294934655)
		if m.u16(JoeyMem.TURN) & 1 == toggled & 127:
			m.set_u16(_JU_FLAGS, (m.u16(_JU_FLAGS) & 61727) | 256)
		return 0
	match phase:
		5:
			if m.u8(10844194) == 0:
				var v: = m.u16(10834064)
				m.set_u16(10834064, v ^ (((v & 65408) + 128 ^ v) & 32640))
				v = m.u16(_JU_FLAGS)
				m.set_u16(_JU_FLAGS, v ^ (((v & 65504) - 1 ^ v) & 4064))
			else:
				_ju_next()
			return 0
		6:
			var p: = work & 127
			var z: = f56a9e0(p, m.u16(6148260 + (((work & 65535) >> 7) & 255) * 2))
			f5b9170(_jq_op(p, 145), z, 0, 0)
			var e: = m.u32(JoeyMem.zone(work & 1, z))
			f5ba490(((((p << 6) | (event & 63)) << 9) | (z & 31)) << 16 | (e & 4095), JoeyMem.ident(e), ref)
			_ju_next()
			return 0
		7:
			if f5bbe40() == 0:
				m.set_u16(_JU_FLAGS, (m.u16(_JU_FLAGS) & 61727) | 256)
			return 0
	return 1


func _ju_position_prompt() -> void :
	var a: = m.u32(_JU_ACTION)
	if ((m.u32(JoeyMem.MODE) >> 1) >> (a & 1)) & 1:
		m.set_u16(10836148, f5ae270(a & 1, m.u16(10834052), (a >> 14) & 1, 0))
	else:
		f5bf800(247)
		f5bf9a0(6, (f4022e0(m.u16(10834052)) & 65535) | ((( ~ a >> 14) & 1) << 16))
	_ju_next()


func _ju_position_answer() -> void :
	var a: = m.u32(_JU_ACTION)
	a = (a & 4294934527) | ((m.u8(10836148) & 1) << 15)
	if m.u16(10836148) & 1 == 0:
		a |= 16384
	m.set_u32(_JU_ACTION, a)


func f5ac870() -> int:
	var phase: = _ju_step()
	if phase == 0:
		_ju_position_prompt()
		return 0
	if phase == 1:
		_ju_position_answer()
	return f5abd00()


func f5ac990() -> int:
	var a: = m.u32(_JU_ACTION)
	var card: = m.u16(10834052)
	match _ju_step():
		0:
			f5b9170((a << 15) | 230, f4022e0(card), 0, 3)
			if m.u8(_ju_at() + 6) & 1:
				f5b9170((a << 15) | 127, (a >> 1) & 31, 1, 1)
				m.set_u16(10834066, (m.u16(10834066) & 65281) | 1)
			else:
				f5b9170((a << 15) | 128, (a >> 1) & 31, 1, 2)
				m.set_u16(10834066, m.u16(10834066) & 65280)
		1:
			var effect: = f5675f0(card)
			f5b9170((a << 15) | 111, f4022e0(card), (a >> 1) & 31, int(effect != 0) + 1)
		2:
			if f4026c0(card) & 65535 < 3 and _s32(f5699c0(686)) > 0:
				f5b9170((a << 15) | 30, 686, 1, 0)
				var count: = f5699a0(1 - (a & 1), 686)
				f577840(a & 1, (a >> 1) & 31, int(_s32(count) > 0), card)
				return 1
		3, 4, 5, 6, 7:
			return f5ac310(33)
		8:
			if m.u32(_ju_at()) & 4095 == 0:
				return 1
			f5b9170((a << 15) | 146, (a >> 1) & 31, m.u16(10834060), 0)
			f579990(a & 1, (a >> 1) & 31, 17, 1)
			f59cb10(a & 1, (a >> 1) & 31)
			var ref: = _ju_ref()
			var id: = f4022e0(card) & 65535
			if id in [499, 615, 1109, 1122, 1240, 1246, 1332] or (id == 94 and m.u8(10834066)):
				f5ba490((((a & 62) | (a << 16) | 6208) << 15) | card, ref & 255, ref)
			elif id == 796 and a & 32768 == 0:
				f575190(a & 1, (a >> 1) & 31, 0, 0, 0)
			if f567620(card, 0):
				var packed: = (((a & 62) | (a << 16) | 6208) << 15) | card
				if f57ee80(packed, ref & 255, ref):
					f5b9170((a << 15) | 173, f4022e0(card), 0, 0)
					f5ba490(packed, ref & 255, ref)
			_ju_next()
			return 0
		_:
			return 1
	_ju_next()
	return 0


func _ju_relocate_command() -> void :
	var a: = m.u32(_JU_ACTION)
	f5b9170(112, (((a >> 1) & 31) << 8) | (a & 1), JoeyMem.ident(m.u32(10834056)), (((a >> 15) & 1) << 8) | ((a >> 14) & 1))


func _ju_relocate_finish() -> int:
	var a: = m.u32(_JU_ACTION)
	if m.u32(_ju_at()) & 4095 == 0:
		return 1
	f5b9170((a << 15) | 146, (a >> 1) & 31, (m.u32(_ju_at()) & 4294901760) | m.u16(10834060), 0)
	if a & 16384:
		var ref: = _ju_ref()
		if s16(f4022e0(m.u16(10834052))) in [1246, 1526]:
			f5ba490((((a & 62) | (a << 16) | 7232) << 15) | m.u16(10834052), ref & 255, ref)
	_ju_next()
	return 0


func f5acf10() -> int:
	var a: = m.u32(_JU_ACTION)
	var phase: = _ju_step()
	if phase == 0:
		m.set_u16(_JU_FLAGS, (m.u16(_JU_FLAGS) & 61535) | 64)
		phase = 2
	match phase:
		2:
			if a & 16384:
				f5b9170((a << 15) | 230, f4022e0(m.u16(10834052)), 0, 4)
			_ju_next()
			return 0
		3:
			var id: = f4022e0(m.u16(10834052)) & 65535
			if id >= 1920 and (f4022e0(m.u16(10834052)) & 65535) < 1924:
				f5b9170((a << 15) | 165, (((((a >> 15) & 1) | (((a >> 1) & 255) << 3)) << 1 | ((a >> 14) & 1)) & 255) << 8, m.u16(10834056), m.u16(10834058))
			else:
				_ju_relocate_command()
			_ju_next()
			return 0
		4:
			return _ju_relocate_finish()
	return 1


func f5ad210() -> int:
	var phase: = _ju_step()
	if phase == 0:
		_ju_position_prompt()
		return 0
	if phase == 1:
		_ju_position_answer()
		_ju_next()
	return f5acf10()


func f5ad350() -> int:
	var a: = m.u32(_JU_ACTION)
	match _ju_step():
		0:
			if a & 16384:
				f5b9170((a << 15) | 230, f4022e0(m.u16(10834052)), 0, 5)
			_ju_pay_tributes()
			_ju_next()
			return 0
		1:
			_ju_relocate_command()
			if f5ab7a0(m.u16(10834052)) == 0:
				m.set_u16(_JU_FLAGS, (m.u16(_JU_FLAGS) & 61727) | 256)
			else:
				m.set_u16(_JU_FLAGS, (m.u16(_JU_FLAGS) & 61567) | 96)
			return 0
		3, 4, 5, 6, 7:
			return f5ac310(34)
		8:
			return _ju_relocate_finish()
	return 1


func f5ad710() -> int:
	m.set_u16(10834064, m.u16(10834064) & 32768)
	m.set_u16(10834066, m.u16(10834066) & 65280)
	m.set_u16(_JU_FLAGS, (m.u16(_JU_FLAGS) & 61471) | 3)
	return 0


func f5ad740(p: int, hand: int, dest: int, tributes: int, face: int) -> int:
	if _s32(dest) < 0:
		return 0
	var a: = (((hand & 255) << 5) | (dest & 31)) << 1
	var old: = (m.u32(_JU_ACTION) & 4294950912) ^ (p & 1)
	a |= (old & 4294950911) | 32768 if face == 0 else (old & 4294934527) | 16384
	if f5699c0(1151):
		a |= 16384
	a = (a & 4060086271) if tributes == 0 else (_ju_tribute(tributes) | (a & 2147549183))
	m.set_u32(_JU_ACTION, a)
	m.set_u16(10834060, 2)
	m.set_u16(_JU_FLAGS, (m.u16(_JU_FLAGS) & 65511) | 4)
	m.set_u16(10834052, m.u32(10839092 + hand * 4 + (p & 1) * 3396) & 4095)
	f59d040(p)
	f5ad8c0()
	return 0


func f5ad8c0() -> int:
	m.set_u16(10834064, m.u16(10834064) & 32768)
	m.set_u16(10834066, m.u16(10834066) & 65280)
	m.set_u16(_JU_FLAGS, (m.u16(_JU_FLAGS) & 61469) | 1)
	var a: = m.u32(_JU_ACTION)
	if a & 16384 or m.u8(10834060) & 4:
		f579930(a & 1, 16, 1)
	if m.u16(JoeyMem.TURN) & 16 and ( ~ m.u8(JoeyMem.MODE)) & 1 == a & 1:
		m.set_u16(_JU_FLAGS, m.u16(_JU_FLAGS) | 2)
		f5bd090(61530, _JU_ACTION, 20)
		m.set_u32(10846816, m.u32(10846816) & 4294967231)
	return 0


func f5ad960(p: int, z: int) -> int:
	p &= 1
	m.set_u16(10834060, 2)
	m.set_u32(_JU_ACTION, ((((256 | (z & 255)) << 5) | (z & 31)) << 1) | ((m.u32(_JU_ACTION) & 4060037120) ^ p))
	m.set_u16(10834052, m.u32(JoeyMem.zone(p, z)) & 4095)
	m.set_u16(_JU_FLAGS, (m.u16(_JU_FLAGS) & 65519) | 12)
	if f5675f0(m.u16(JoeyMem.zone(p, z)) & 4095):
		m.set_u16(10834060, 4)
	f5ad8c0()
	return 0


func f5ada20(p: int, src: int, face: int, defense: int, flags: int, kind: int, z: int) -> int:
	var dest: = _s32(f56a030(p))
	if dest >= 0:
		if _s32(kind) == -1:
			kind = 0
			dest = z
		var force: = f5699c0(1151)
		var actual: = 1 if force else face
		m.set_u32(_JU_ACTION, ((((z * 16 + kind) & 255) << 6) ^ (((m.u32(_JU_ACTION) & 4294967040) ^ (p & 1)) & 4060020799 | ((dest & 31) << 1))) | ((((defense & 1) << 1) | (actual & 1)) << 14))
		m.set_u16(10834052, m.u32(src) & 4095)
		f5675c0(10834056, src)
		m.set_u16(_JU_FLAGS, (m.u16(_JU_FLAGS) & 65523) | 16)
		m.set_u16(10834060, flags | 4 | (32 if kind == 14 else 0))
		f5ad8c0()
	return 0


func f5adb10(p: int, src: int, face: int, flags: int, kind: int, z: int) -> int:
	var dest: = _s32(f56a030(p))
	if dest >= 0:
		if _s32(kind) == -1:
			kind = 0
			dest = z
		var force: = f5699c0(1151)
		var actual: = 1 if force else face
		m.set_u32(_JU_ACTION, ((((z * 16 + kind) & 255) << 6) ^ (((m.u32(_JU_ACTION) & 4294967040) ^ (p & 1)) & 4060020799 | ((dest & 31) << 1))) | ((actual & 1) << 14))
		m.set_u16(10834052, m.u32(src) & 4095)
		f5675c0(10834056, src)
		m.set_u16(_JU_FLAGS, (m.u16(_JU_FLAGS) & 65527) | 20)
		m.set_u16(10834060, flags | 4 | (32 if kind == 14 else 0))
		f5ad8c0()
	return 0


func f5adbf0(p: int, hand: int, dest: int, tributes: int, defense: int) -> int:
	if _s32(dest) < 0:
		return 0
	var packed: = (((((512 if defense == 0 else 0) | (hand & 255) | 256) << 5) | (dest & 31)) << 1)
	var a: = (m.u32(_JU_ACTION) & 4294918144) ^ (p & 1)
	if tributes == 0:
		a = packed | (a & 4060086271)
	else:
		a = _ju_tribute(tributes) | packed | (a & 2147549183)
	m.set_u32(_JU_ACTION, a)
	var src: = 10839092 + hand * 4 + (p & 1) * 3396
	m.set_u16(10834052, m.u32(src) & 4095)
	f5675c0(10834056, src)
	m.set_u16(_JU_FLAGS, (m.u16(_JU_FLAGS) & 65531) | 24)
	m.set_u16(10834060, 5)
	f59d040(p)
	f5ad8c0()
	return 0


func f5add60(p: int, z: int, out: int) -> int:
	var at: = JoeyMem.zone(p, z) + 6
	var hidden: = m.u16(at) & 2 == 0
	if hidden:
		m.set_u16(at, m.u16(at) | 2)
	f56dd30(p, z, out)
	if hidden:
		m.set_u16(at, m.u16(at) & 65533)
	return 0


func f5addc0(p: int, z: int, out: int) -> int:
	var at: = JoeyMem.zone(p, z)
	if m.u8(at + 6) & 2 == 0:
		var stat: = 1000 if (f4026c0(m.u16(at) & 4095) & 65535) <= 4 else 1900
		m.set_u32(out + 4, stat)
		m.set_u32(out + 8, stat)
		m.set_u16(out + 2, 0)
		m.set_u16(out, 0)
	else:
		f56dd30(p, z, out)
	return 0


func f5ade40(p: int, excluded: int) -> int:
	var maximum: = -1
	var local: = m.local(12)
	for z in range(5):
		if z != excluded and m.u32(JoeyMem.zone(p, z)) & 4095 and f56b7d0(p, z, 1):
			f5addc0(p, z, local)
			maximum = maxi(maximum, _s32(m.u32(local + 4)))
	return maximum


func f5adec0(p: int, z: int) -> int:
	var at: = JoeyMem.zone(p, z)
	var entry: = m.u32(at)
	var id: = f4022e0(entry & 4095) & 65535
	var hidden: = m.u8(at + 6) & 2 == 0
	if id in [1243, 735, 1170] and hidden:
		return 1
	if id == 1438 and not hidden and f569d50(1 - p) == 0 and _s32(f569d50(p)) > 1:
		return 1
	if id == 1510 and hidden:

		var enemy: = false
		for i in range(5):
			var ptr: = 10837504 + (( - p - 1) & 1) * 3396 + i * 144
			if m.u32(ptr - 140) & 4095 and m.u8(ptr) & 8:
				enemy = true
		if enemy:
			var own: = false
			for i in range(5):
				var ptr: = 10837504 + (p & 1) * 3396 + i * 144
				if m.u32(ptr - 140) & 4095 and m.u8(ptr) & 8:
					own = true
			if not own:
				return 0
	if f567620(entry & 4095, 4294967295) and hidden:
		return 1
	var local: = m.local(12)
	f5add60(p, z, local)
	return f5ae0a0(p, m.u32(local + 4), m.u32(local + 8))
