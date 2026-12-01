class_name DuelPortN
extends DuelPortM



func f57aca0() -> int:
	var desc: = m.u32(10574816)
	var idx: = m.u16(10574820)
	var p: = desc & 1
	var z: = (desc >> 1) & 31
	match (m.u16(10574830) & 4064) >> 5:
		0:
			if (desc & 16384) != 0:
				issue((desc << 15) | 230, f401a70(idx), _n_summon_args(desc), ((desc >> 26) & 1) + ((desc >> 25) & 1))
			for i in range(2):
				if (desc & (33554432 << i)) != 0: issue((((desc >> (28 + i)) & 1) << 15) | 87, (desc >> (16 + i * 3)) & 7, 0, 0)
			for i in range(2):
				if (desc & (33554432 << i)) != 0: f54ea40((desc >> (28 + i)) & 1, (desc >> (16 + i * 3)) & 7)
			issue((desc << 15) | 196, f401a70(idx), _n_summon_args(desc), 0)
		1:
			if (desc & 16384) != 0:
				issue((desc << 15) | 111, f401a70(idx), z, 0)
				m.set_u16(10574830, (m.u16(10574830) & 61567) | 96)
			else: m.set_u16(10574830, (m.u16(10574830) & 61791) | 320)
			return 0
		3, 4, 5, 6, 7: return f57a7c0(31)
		8:
			if (m.u32(DuelMem.zone(p, z)) & 4095) == 0: return 1
			issue((desc << 15) | 146, z, m.u16(10574828), 0)
			f56dd40(p)
			var id: = f401a70(idx)
			if id in [1240, 1246, 1332, 1122, 1109, 499]:
				f53baa0((((desc & 62) | (desc << 16) | 5248) << 15) | idx, (z << 8) | p)
			elif id == 1413 or id == 1118: f54e250(p, z, 1)
			elif id == 796: f54e660(p, z, 0, 0)
		_: return 1
	_n_next_summon()
	return 0


func f57b6e0() -> int:
	var desc: = m.u32(10574816)
	var idx: = m.u16(10574820)
	var p: = desc & 1
	var z: = (desc >> 1) & 31
	match (m.u16(10574830) & 4064) >> 5:
		0:
			issue((desc << 15) | 230, f401a70(idx), _n_summon_args(desc), 3)
			var attack: = (m.u8(DuelMem.zone(p, z) + 6) & 1) == 0
			issue((desc << 15) | (128 if attack else 127), z, 1, 0)
			m.set_u8(10574834, 0 if attack else 1)
		1: issue((desc << 15) | 111, f401a70(idx), z, 0)
		2:
			var prop: = f401a20(idx)
			var kind: = (prop >> 20) & 31
			var level: = 10 if kind == 24 else (0 if kind > 20 and kind < 24 else ((prop >> 25) & 15))
			if level < 3 and (f542f30(0, 686) > 0 or f542f30(1, 686) > 0):
				issue((desc << 15) | 30, 686, 1, 0)
				f54e250(p, z, 1)
				return 1
		3, 4, 5, 6, 7: return f57a7c0(32)
		8:
			issue((desc << 15) | 146, z, m.u16(10574828), 0)
			f56dd40(p)
			var id: = f401a70(idx)
			var zone: = DuelMem.zone(p, z)
			if id == 796: f54e660(p, z, 0, 0)
			elif id in [1122, 1109, 499, 1240, 1246, 1332] or (id == 94 and m.u8(10574834) != 0):
				if f551c40(p, m.u16(zone) & 4095, z) != 0: f53baa0((((desc & 62) | (desc << 16) | 6272) << 15) | idx, (z << 8) | p)
			if f541d10(id, 0) != 0 and f551c40(p, m.u16(zone) & 4095, z) != 0 and f542f30(0, 1530) == 0 and f542f30(1, 1530) == 0:
				issue((desc << 15) | 173, id, 0, 0)
				f53baa0((((desc & 62) | (desc << 16) | 6272) << 15) | idx, (z << 8) | p)
		_: return 1
	_n_next_summon()
	return 0


func f57c0c0() -> int:
	var desc: = m.u32(10574816)
	var idx: = m.u16(10574820)
	var p: = desc & 1
	var z: = (desc >> 1) & 31
	match (m.u16(10574830) & 4064) >> 5:
		0:
			if (desc & 16384) != 0: issue((desc << 15) | 230, f401a70(idx), _n_summon_args(desc), 4)
			for i in range(3):
				if (desc & (33554432 << i)) != 0: issue((((desc >> (28 + i)) & 1) << 15) | 87, (desc >> (16 + i * 3)) & 7, 0, 0)
			for i in range(3):
				if (desc & (33554432 << i)) != 0: f54ea40((desc >> (28 + i)) & 1, (desc >> (16 + i * 3)) & 7)
		1:
			var card: = 10559416 + p * PS + ((desc >> 6) & 255) * 4
			issue((desc << 15) | 194, m.u16(card), m.u16(card + 2), 0)
			var dest: = (((((desc >> 15) & 1) | ((desc >> 1) << 3)) << 1 | ((desc >> 14) & 1)) << 8) | (((desc >> 6) & 255) << 4) | 11
			issue((desc << 15) | 113, dest & 65535, m.u16(card), m.u16(card + 2))
			if f57c050(idx) != 0: m.set_u16(10574830, (m.u16(10574830) & 61567) | 96)
			else: m.set_u16(10574830, (m.u16(10574830) & 61727) | 256)
			return 0
		3, 4, 5, 6, 7: return f57a7c0(33)
		8:
			issue((desc << 15) | 146, z, m.u16(10574828), 0)
			if f401a70(idx) == 1246: f53baa0((((desc & 62) | (desc << 16) | 5248) << 15) | idx, (z << 8) | p)
		_: return 1
	_n_next_summon()
	return 0


func f57c050(index: int) -> int:
	var id: = f401a70(index)
	if id in [766, 373, 55, 56, 66, 1350, 845, 1257]: return 1
	if id >= 726 and id <= 728: return 1
	if id >= 1514 and id < 1521: return 1
	return 0


func f578340() -> int:
	var p: = m.u8(10564594) & 1
	match m.u8(10564604):
		0, 1:
			var q: = p if m.u8(10564604) == 0 else 1 - p
			for i in range(m.u8(10557766 + q * 3412)):
				if m.u32(10559416 + q * 3412 + i * 4) & 262144:
					f54ef00(q, f401ad0(1091))
					f54e680(q, i, 0, 1)
					return 0
			if m.u8(10564604) == 1:
				m.set_u16(10564604, m.u8(10564604) + 1 + p)
				return 0
		3:
			issue((m.u16(10564594) << 15) | 2, 0, 0, 0)
		4:
			issue((m.u16(10564594) << 15) | 3, 0, 0, 0)
		2:
			pass
		_:
			if m.u8(10576257) & 1:
				f53ed60(61442, 0, 0, 0)
			m.set_u16(10564592, m.u16(10564592) + 1)
			return 1
	m.set_u8(10564604, m.u8(10564604) + 1)
	return 0


func f578a70() -> int:
	if not (m.u8(10576257) & 1):
		if f53aa20() == 0:
			return 0
	else:
		if m.u32(10574404) & 256:
			m.set_u8(10576256, m.u8(10576256) + 1)
			return 1
		if m.u32(10574404) & 1024:
			return 0
		if f5788f0() != 0 or not (m.u32(10574404) & 128):
			return 0
		m.set_u32(10574404, m.u32(10574404) & 4294967167)
	if not (m.u32(10556596) & 512):
		m.set_u8(10576256, m.u8(10576256) - 6)
	m.set_u16(10564594, m.u16(10564594) ^ 1)
	m.set_u8(10564605, 0)
	m.set_u8(10564604, 0)
	return 0


func f5786a0() -> int:
	return _n_effect_selection(10574795, 16, 10576000, 10575844)


func f578720() -> int:
	return _n_effect_selection(10574796, 20, 10576004, 10575845)

func _n_effect_selection(state: int, column: int, target: int, counter: int) -> int:
	if m.u8(state) == 0:
		var idx: = f56e540(m.u16(10574746))
		m.set_u16(10575828, idx)
		if idx >= 0:
			m.set_u32(target, effect_column(idx, column))
			if m.u32(target) != 0:
				m.set_u8(state, 1)
				m.set_u8(counter, 0)
				return 0
	elif m.u8(state) == 1:
		if invoke_original(m.u32(target), [10574746, 10574766]) == 0:
			return 0
		m.set_u8(state, 2)
		return 0
	return 1


func f5787a0() -> int:
	if m.u8(10574797) == 0:
		for a in [10574748, 10574768]:
			m.set_u8(a, m.u8(a) ^ 1)
		for a in [10574752, 10574754, 10574772, 10574774]:
			m.set_u8(a, 1 - m.u8(a))
		var idx: = f56e540(m.u16(10574746))
		m.set_u16(10575828, idx)
		if idx >= 0:
			m.set_u32(10575832, effect_column(idx, 4))
			if m.u32(10575832):
				m.set_u8(10574797, 1)
				m.set_u16(10575840, 128)
				return 0
	elif m.u8(10574797) == 1:
		var other: = 10574766 if m.u8(10574798) & 1 else 0
		var v: = invoke_original(m.u32(10575832), [10574746, other])
		m.set_u8(10575840, v)
		if v & 255:
			return 0
		m.set_u8(10574797, 2)
		return 0
	return 1


func f578bd0() -> int:
	return m.u8(10576129)


func f578b00(monster: int, mode: int, no_spell: int) -> int:
	if m.u8(10557766) == 0:
		return 1
	if f57a060(1):
		var i: = m.u32(10576300)
		var card: = m.u32(10559416 + i * 4)
		var valid: = true
		var typ: = (f401a20(card & 4095) >> 20) & 31
		if monster != 0 and typ > 20:
			valid = false
		if no_spell != 0 and typ == 22:
			valid = false
		if card & 131072:
			valid = false
		if not (card & 262144) and valid and f579890():
			f54e680(0, i, mode, 1)
			return 1
	return 0


func f578be0() -> int:
	if m.u8(10557766) == 0:
		return 1
	match m.u8(10576253):
		0:
			var flags: = m.u32(10564632)
			if f578b00(flags & 1, flags & 2, flags & 4) == 0:
				return 0
		1:
			pass
		2:
			m.set_u8(10576129, m.u8(10576129) - 1)
			if m.u8(10576129) == 0:
				return 1
			m.set_u8(10576253, 0)
			return 0
		_:
			return 0
	m.set_u8(10576253, m.u8(10576253) + 1)
	return 0


func f579890() -> int:
	return m.u32(10556584) & 513



func f57a060(mask: int) -> int:
	if f5407e0() != 0:
		if f579630(m.u32(10576292), m.u32(10576296), m.u32(10576300), mask) != 0:
			return 1
	return 0


func f579630(p: int, z: int, i: int, mask: int) -> int:
	var shift: = (p << 4) & 31
	var a: = 10557788 + (p & 1) * 3412 + (z + i) * 148
	var entry: = m.u32(a) if z < 10 else 0
	var flags: = m.u8(a + 6) if z < 10 else 0
	match z:
		0:
			if (entry & 4095) == 0:
				return 0
			var face: = ((mask & (32 << shift)) != 0 and (flags & 2) != 0) or ((mask & (16 << shift)) != 0 and (flags & 2) == 0)
			var pos: = ((mask & (128 << shift)) != 0 and (flags & 1) != 0) or ((mask & (64 << shift)) != 0 and (flags & 1) == 0)
			return int(face and pos)
		5:
			var bits: = mask & (14 << shift)
			if bits == 0 or (entry & 4095) == 0:
				return 0
			if not (flags & 2):
				return int((mask & (2 << shift)) != 0)
			if bits != ((2 << shift) & 65535):
				var typ: = (f401a20(entry & 4095) >> 20) & 31
				return int((mask & ((8 if typ == 21 else 4) << shift)) != 0)
		10:
			a = 10559268 + (p & 1) * 3412
			if m.u32(a) & 4095:
				return int((mask & ((4 if m.u8(a + 6) & 2 else 2) << shift)) != 0)
		11:
			return int((mask & (1 << shift)) != 0 and i < m.u8(10557766 + (p & 1) * 3412))
	return 0



func f578500() -> int:
	var id: = f401a70(m.u16(10574738))
	var special: = id == 1243 or id == 57 or (id >= 370 and id <= 372) or id == 1522 or id == 1901
	if m.u16(10574736) != 0:
		if m.u16(10574736) == 1:
			if not special:
				return 0
			m.set_u16(10574744, m.u16(10576248))
		return 1
	if id == 57 or id == 1901:

		dialog_format(227, [{"card": f401ad0(57)}])
		f540d60(1, 0)
	elif special:

		var msg: = 226 if id == 1243 else (248 if id == 1522 else 225)
		dialog_format(msg, [{"card": m.u16(10574738)}])
		f540d60(1, 0)
	m.set_u16(10574736, m.u16(10574736) + 1)
	return 0


func f5788f0() -> int:
	var flags: = m.u32(10574404)
	if (m.u32(10574732) & 1) and not (flags & 1024):
		if f578500() == 0:
			return 1
		m.set_u32(10574732, m.u32(10574732) & 4294967294)
		f53ed60(61528, m.u16(10574744), m.u16(10574740), m.u16(10574742))
		return 1
	if flags & 8388608:
		if f5786a0():
			m.set_u8(10574748, m.u8(10574748) | 1)
			m.set_u32(10574404, flags & 4286578687)
			f53ea40(61586, 10574746, 20)
	elif flags & 2097152:
		if f578720():
			m.set_u8(10574748, m.u8(10574748) | 1)
			m.set_u32(10574404, flags & 4292870143)
			f53ea40(61570, 10574746, 20)
	elif (flags & 32768) and not (flags & 1024):
		if f56a460():
			m.set_u32(10574404, flags & 4294934527)
	elif flags & 33554432:
		if f5787a0():
			m.set_u32(10574404, flags & 4261412863)
			f53ed60(61555, 0, 0, 0)
	elif flags & 134217728:
		if anim_busy():
			return 1
		m.set_u32(10574404, flags & 4160749567)
		f53ed60(61541, 0, 0, 0)
	else:
		return 0
	return 1


func f578da0(p: int, count: int, _unused: int, mode: int) -> int:
	if m.u8(10564646) == 0:
		m.set_u8(10576128, 0)
		m.set_u8(10576129, count)
		m.set_u8(10564646, 1)
		return 0
	if m.u8(10564646) != 1:
		return 1
	if p == 0:

		f53f7e0(0, 11, 0)
		f5417e0(235)
		f540d60(8, 0)
		m.set_u8(10564646, 2)
		return 0
	if m.u8(10576129) == 0 or m.u8(10557766 + (p & 1) * 3412) == 0:
		m.set_u8(10564646, 2)
		return 0
	var i: = f57e380()
	if i < 0:
		i = f57de50(10557764, 1)
	if mode == 0 and i < 0:
		i = f544f30(1)
	if i < 0:
		i = f544eb0(1)
		if i < 0:
			i = 0 if m.u8(10561178) < 3 else rng.rand() % m.u8(10561178)
	f54e680(p, i, 0, 1)
	m.set_u8(10576129, m.u8(10576129) - 1)
	return 0


func f578ee0(p: int, mode: int, count: int) -> int:
	return _n_random_hand(p, mode, count, 0)


func f578fb0(p: int, mode: int, count: int) -> int:
	return _n_random_hand(p, mode, count, 193)


func f579090(p: int, mode: int, count: int) -> int:
	return _n_random_hand(p, mode, count, 206)

func _n_random_hand(p: int, mode: int, count: int, opcode: int) -> int:
	var n: = m.u8(10557766 + (p & 1) * 3412)
	if n == 0:
		return 1
	if m.u8(10564646) == 0:
		m.set_u8(10564646, 1)
		m.set_u8(10576129, count)
		m.set_u8(10576128, 0)
		return 0
	if m.u8(10576129) == 0:
		return 1
	var r: = rng.rand()
	var i: = (m.u32(10576300) & 255) if opcode == 206 else r % n
	var flag: = 32768 if p != 0 else 0
	issue(flag | 33, 0, 0, 0)
	issue(flag | 8, p, (i << 8) | 11, 0)
	if opcode == 0:
		f54e680(p, i, mode, 1)
	else:
		issue(flag | opcode, m.u32(10576300) & 65535, 1, 0)
	m.set_u8(10576129, m.u8(10576129) - 1)
	m.set_u8(10576128, 0)
	return 0


func f579460() -> int:
	return _n_answer(241, 4, 10564648)


func f5794a0() -> int:
	return _n_answer(242, 5, 10564648)



func _n_answer(message: int, dialog: int, dest: int) -> int:
	if m.u8(10564646) == 0:
		f5417e0(message)
		f540d60(dialog, 0)
		m.set_u8(10564646, 1)
		return 0
	m.set_u16(dest, m.u16(10576248))
	return 1


func f5794e0() -> int:
	var state: = m.u8(10564646)
	if state > 0:

		m.set_u16(10564648 if state == 1 else 10564650, m.u16(10576248))
		if state != 1:
			return 1
	f5417e0(242 if state == 0 else 243)
	f540d60(5, 0)
	m.set_u8(10564646, state + 1)
	return 0


func f579fe0() -> int:
	if m.u16(10564626) & 1024:
		m.set_u16(10564648, m.u16(10564630 + (rng.rand() % 5) * 2))
		return 1
	if m.u8(10564646):

		m.set_u16(10564648, m.u16(10564630 + m.u16(10576248) * 2))
		return 1

	f5417e0(246)
	f540d60(10, 0)
	m.set_u8(10564646, 1)
	return 0



func f57a0a0(p: int) -> int:
	var blocked: = f542f30(0, 1418) > 0
	blocked = (f542f30(1, 1418) > 0) or blocked
	if p != 0 and f545060(p, 845) == 0:
		return 0
	var count: = 0
	for id in [737, 756, 800]:
		var available: = f543010(p, id) != 0 and not blocked
		if available:
			count += 1
		if f545060(p, id) == 0 and not available:
			return 0
	return int(f543330(p) != 0 or count != 0)


func f57a1d0(p: int) -> int:
	if f542f30(0, 1418) > 0 or f542f30(1, 1418) > 0:
		return 0
	var a: = f5430d0(p, 1410)
	var b: = f5430d0(p, 1412)
	return int((a != 0 or b != 0) and f544280(p, 4294967295) > 1)


func f57da00(p: int) -> int:
	var total: = 0
	for z in range(5):
		total += f547c60(p, z)
	return total


func f57dad0() -> int:
	var total: = 0
	for z in range(5):
		var idx: = m.u16(10561200 + z * 148) & 4095
		if idx:
			var id: = f401a70(idx)
			if id > 15 and id < 21:
				total += 1
	return total


func f57db20() -> int:
	var n: = m.u8(10557766)
	for priority in range(25):
		var wanted: = s16(m.u16(5952360 + priority * 2))
		for i in range(n):
			if s16(f401a70(m.u16(10559416 + i * 4) & 4095)) == wanted:
				return i

	return rng.rand() % n


func f578c40(p: int, count: int, _unused: int, mode: int) -> int:
	if m.u8(10557766 + (p & 1) * 3412) == 0:
		return 1
	match m.u8(10564646):
		0:
			m.set_u8(10576128, 0)
			m.set_u8(10576129, count)
		1:
			if f5720d0(p):

				f53f7e0(p, 11, 0)
				f5417e0(235)
				f540d60(8, 0)
				m.set_u8(10564646, 2)
				return 0
			if m.u8(10576129):
				var i: = f57e380()
				if i < 0:
					i = f57de50(10557764, 1)
				if i < 0:
					i = f544f30(1)
				if i < 0:
					i = f544eb0(1)
				if i < 0:
					i = 0 if m.u8(10561178) < 3 else rng.rand() % m.u8(10561178)
				f54e680(p, i, mode, 1)
				m.set_u8(10576129, m.u8(10576129) - 1)
				return 0
		2:
			f56a380(1 - (m.u8(10564594) & 1), 29, p & 255)
		_:
			return 1
	m.set_u8(10564646, m.u8(10564646) + 1)
	return 0


func f579160(p: int) -> int:
	if m.u8(10564646) == 0:
		if f543400(p, 4294967295):
			if p == 0:
				f5417e0(236)
				m.set_u8(10564646, 1)
				return 0
			var i: = f57ceb0(4294967295, 1)
			if i >= 0:
				f54ea40(p, i)
		return 1
	if f57a060(240) and f579890():
		var q: = m.u32(10576292)
		var z: = m.u32(10576296)
		var i: = m.u32(10576300)
		if z == 11:
			issue((32768 if p != 0 else 0) | 8, q, ((i & 255) << 8) | 11, 0)
		f54ea40(q, i + z)
		return 1
	return 0


func f579540(p: int) -> int:
	if p != 0:
		var i: = f57db20()
		m.set_u16(10564648, i)
		issue(32776, 0, ((i & 255) << 8) | 11, 0)
		return 1
	match m.u8(10564646):
		0:
			f5417e0(244)
			m.set_u8(10564646, 1)
		1:
			m.set_u32(10561188, m.u32(10561188) | 1)
			if f57a060(65536) and f579890():
				var i: = m.u32(10576300)
				m.set_u16(10564648, i)
				issue(8, m.u32(10576292), ((i & 255) << 8) | (m.u32(10576296) & 255), 0)
				m.set_u8(10564646, 2)
		_:
			m.set_u32(10561188, m.u32(10561188) & 4294967294)
			return 1
	return 0


func f57a250(p: int, idx: int) -> int:
	var base: = (p & 1) * 3412
	var field: = (m.u16(10557782 + base) & 512) != 0
	if f542f30(1 - p, 1511) > 0 and not field:
		return 0
	var id: = f401a70(idx)
	var count: = 1
	var attr: = 0
	match id:
		1514:
			count = 3
		1515:
			count = 2
			attr = 1
		1516:
			attr = 4
		1517:
			attr = 3
		1518:
			attr = 5
		1519:
			attr = 6
	if field:
		for z in range(5):
			if (m.u16(10557788 + base + z * 148) & 4095) == 0:
				continue
			var value: = f545c40(p, z) if id == 1514 else f545e70(p, z)
			if value == (3 if id == 1514 else attr):
				count -= 1
				if count == 0:
					return 1
	else:
		for i in range(m.u8(10557768 + base)):
			var prop: = f401a20(m.u16(10560056 + base + i * 4) & 4095)
			var valid: = ((prop >> 20) & 31) == 3 if id == 1514 else (((prop >> 20) & 31) < 21 and (prop >> 29) == attr)
			if valid:
				count -= 1
				if count == 0:
					return 1
	return 0


func f57c710() -> int:
	m.set_u16(10574832, m.u16(10574832) & 32768)
	var p: = m.u32(10574816) & 1
	var a: = 10557772 + p * 3412
	m.set_u8(a, m.u8(a) | 32)
	m.set_u8(10574834, 0)
	var bits: = m.u16(10574830) & 61469
	m.set_u16(10574830, bits | 1)
	if p != 0 and (m.u8(10576257) & 1):
		m.set_u16(10574830, bits | 3)
		f53ea40(61530, 10574816, 20)
		m.set_u32(10574404, m.u32(10574404) & 4294963199)
	return 0


func f57c7a0() -> int:
	m.set_u16(10574832, m.u16(10574832) & 32768)
	m.set_u16(10574830, (m.u16(10574830) & 61471) | 3)
	m.set_u32(10574816, m.u32(10574816) & 4294967294)
	m.set_u8(10574834, 0)
	m.set_u32(10574824, m.u32(10574824) ^ 4096)
	return 0


func f57cad0(p: int, z: int) -> int:
	m.set_u32(10574816, (((z & 255) | 256) << 5 | (z & 31)) << 1 | (m.u32(10574816) & 4190126080) | (p & 1))
	m.set_u16(10574820, m.u16(10557788 + (p & 1) * 3412 + z * 148) & 4095)
	m.set_u16(10574828, 3)
	m.set_u16(10574830, (m.u16(10574830) & 65519) | 12)
	f57c710()
	return 0


func f57cb60(p: int, card: int, a: int, b: int, flags: int, lo: int, hi: int) -> int:
	if f542f30(0, 1151) != 0 or f542f30(1, 1151) != 0:
		a = 1
	var v: = m.u32(10574816)
	v = v ^ ((v ^ p) & 1)
	var z: = f543360(p)
	m.set_u32(10574816, ((((b & 1) << 1 | (a & 1)) << 13 | (z & 31)) << 1) | (((hi * 16 + lo) & 255) << 6) | (v & 4190109697))
	m.set_u16(10574828, flags)
	m.set_u16(10574820, m.u16(card) & 4095)
	f541cb0(10574824, card)
	m.set_u16(10574830, (m.u16(10574830) & 65523) | 16)
	m.set_u16(10574828, flags | 4)
	f57c710()
	return 0


func f57cc50(p: int, card: int, a: int, flags: int, lo: int, hi: int) -> int:
	if f542f30(0, 1151) != 0 or f542f30(1, 1151) != 0:
		a = 1
	var v: = m.u32(10574816)
	v = v ^ ((v ^ p) & 1)
	var z: = f543360(p)
	m.set_u32(10574816, (((a & 1) << 13 | (z & 31)) << 1) | (((hi * 16 + lo) & 255) << 6) | (v & 4190109697))
	m.set_u16(10574820, m.u16(card) & 4095)
	f541cb0(10574824, card)
	m.set_u16(10574830, (m.u16(10574830) & 65527) | 20)
	m.set_u16(10574828, flags | 4)
	f57c710()
	return 0


func f57ce60(p: int) -> int:
	var count: = f542f30(1, 1078) + f542f30(0, 1078)
	return int(count * 500 < m.u16(10557764 + (p & 1) * 3412))

func _n_pack_position(v: int) -> int:
	return ((((((v >> 8) & 16) << 1 | (v & 16)) << 5 | ((v >> 8) & 135)) << 1 | (v & 128)) << 2 | (v & 7)) << 16


func f57c800(p: int, hand: int, zone: int, pos: int, mode: int) -> int:
	var location: = (((hand & 255) << 5) | (zone & 31)) << 1
	var v: = location | (m.u32(10574816) & (4294934528 if mode == 0 else 4294918144)) | (p & 1) | (32768 if mode == 0 else 16384)
	if f542f30(0, 1151) != 0 or f542f30(1, 1151) != 0:
		v |= 16384
	v = (v & 4190175231) if pos == 0 else _n_pack_position(pos) | (v & 3384868863)
	m.set_u32(10574816, v)
	m.set_u16(10574828, 3)
	m.set_u16(10574830, (m.u16(10574830) & 65511) | 4)
	var idx: = m.u16(10559416 + (p & 1) * 3412 + hand * 4) & 4095
	m.set_u16(10574820, idx)
	if f541ce0(f401a70(idx)) == 0:
		var a: = 10557772 + (p & 1) * 3412
		m.set_u8(a, m.u8(a) | 16)
		m.set_u16(10574828, 2)
	if f541ce0(f401a70(idx)) != 0:
		m.set_u32(10574816, m.u32(10574816) | 16384)
	f56e0b0(p)
	f57c710()
	return 0


func f57c9a0(p: int, hand: int, zone: int, pos: int) -> int:
	var v: = ((((hand & 255) << 5) | (zone & 31)) << 1) | (m.u32(10574816) & 4294934528) | (p & 1)
	if f542f30(0, 1151) != 0 or f542f30(1, 1151) != 0:
		v |= 16384
	v = (v & 4190175231) if pos == 0 else _n_pack_position(pos) | (v & 3384868863)
	m.set_u32(10574816, v)
	m.set_u16(10574828, 3)
	m.set_u16(10574830, (m.u16(10574830) & 65515) | 8)
	m.set_u16(10574820, m.u16(10559416 + (p & 1) * 3412 + hand * 4) & 4095)
	f56e0b0(p)
	f57c710()
	return 0


func f57cd30(p: int, hand: int, zone: int, pos: int, mode: int) -> int:
	var loc: = (((int(mode == 0) << 9) | (hand & 255) | 256) << 5 | (zone & 31)) << 1
	var v: = m.u32(10574816)
	if pos == 0:
		v = loc | (v & 4060037120) | (p & 1)
	else:
		var upper: = pos >> 16
		var packed: = (((upper & 16) << 1 | ((pos >> 8) & 16)) << 1 | (pos & 16))
		packed = (packed << 2) | (upper & 7)
		packed = (packed << 2) | (upper & 128)
		packed = (packed << 1) | ((pos >> 8) & 135)
		packed = (packed << 1) | (pos & 128)
		packed = (packed << 2) | (pos & 7)
		v = (packed << 16) | loc | (v & 2147500032) | (p & 1)
	m.set_u32(10574816, v)
	m.set_u16(10574828, 5)
	m.set_u16(10574830, (m.u16(10574830) & 65531) | 24)
	m.set_u16(10574820, m.u16(10559416 + (p & 1) * 3412 + hand * 4) & 4095)
	f56e0b0(p)
	f57c710()
	return 0


func f57d060(idx: int) -> int:
	var prop: = f401a20(idx)
	var typ: = (prop >> 20) & 31
	var level: = (prop >> 25) & 15
	if typ > 20 and typ < 24:
		level = 0
	elif typ == 24:
		level = 10
	if level <= 4:
		return 1
	var first: = f57ceb0(4294967295, 0)
	if level <= 6:
		return int(first != -1)
	var second: = f57ceb0(first, 0)
	return int(first != -1 and second != -1)


func f57d250(p: int, id: int, limit: int) -> int:
	for i in range(m.u8(10557767 + (p & 1) * 3412)):
		if limit <= i:
			return -1
		if s16(f401a70(m.u16(10559736 + (p & 1) * 3412 + i * 4) & 4095)) == s16(id):
			return i
	return -1


func f57d2c0(p: int, id: int) -> int:
	for i in range(m.u8(10557766 + (p & 1) * 3412)):
		if s16(f401a70(m.u16(10559416 + (p & 1) * 3412 + i * 4) & 4095)) == s16(id):
			return i
	return -1


func f57d6f0(p: int, exclude: int, atk: int, defense: int) -> int:
	return _n_best_stat(p, exclude, atk, defense, false)


func f57d7d0(p: int, exclude: int, atk: int, defense: int) -> int:
	return _n_best_stat(p, exclude, atk, defense, true)

func _n_best_stat(p: int, exclude: int, atk: int, defense: int, index_result: bool) -> int:
	var best: = -1
	var selected: = -1
	var tmp: = m.local(12)
	for z in range(5):
		var a: = 10557788 + (p & 1) * 3412 + z * 148
		if z == exclude or not (m.u32(a) & 4095):
			continue
		var hidden: = not (m.u16(a + 6) & 2)
		if hidden:
			m.set_u16(a + 6, m.u16(a + 6) | 2)
		f546470(p, z, tmp)
		if hidden:
			m.set_u8(a + 6, m.u8(a + 6) & 253)
		var value: = 0
		var attack_value: = _s32c(m.u32(tmp + 4))
		var defense_value: = _s32c(m.u32(tmp + 8))
		if atk != 0 and attack_value >= 0:
			value = attack_value
		if defense != 0 and value <= defense_value:
			value = defense_value
		if best < value:
			best = value
			selected = z
	return selected if index_result else best


func f57d110(exclude: int) -> int:
	for z in range(5):
		var idx: = m.u16(10561200 + z * 148) & 4095
		if idx:
			var id: = f401a70(idx)
			if id >= 1920 and id <= 1999:
				return z
	for wanted in [47, 573]:
		for z in range(5):
			var idx: = m.u16(10561200 + z * 148) & 4095
			if idx and z != exclude and s16(f401a70(idx)) == wanted:
				return z
	var selected: = -1
	var best: = 99999
	var tmp: = m.local(12)
	for z in range(5):
		if (m.u16(10561200 + z * 148) & 4095) and z != exclude:
			f546470(1, z, tmp)
			var score: = _s32c(m.u32(tmp + 4)) + _s32c(m.u32(tmp + 8))
			if score < best:
				best = score
				selected = z
	return selected


func f57d8b0(card: int, p: int, exclude: int) -> int:
	var selected: = -1
	var best: = -1
	for z in range(5):
		var a: = 10557788 + (p & 1) * 3412 + z * 148
		if z == exclude or not (m.u32(a) & 4095) or not (m.u8(a + 6) & 2):
			continue
		if f54fc80(card, (z << 8) | (p & 255)) == 0:
			continue
		var score: = f547c60(p, z)
		if f545620(p, z, 1027) != 0:
			continue
		var old: = m.u16(a + 6)
		m.set_u16(a + 6, old & 65534)
		var valid: = f571810(p, z, 0)
		m.set_u16(a + 6, (m.u16(a + 6) & 65534) | (old & 1))
		if (m.u16(a) & 4095) == f401ad0(492):
			score += 500
		if valid and best < score:
			best = score
			selected = z
	return selected



func f57ceb0(exclude: int, permissive: int) -> int:
	for z in range(5):
		if (m.u16(10561200 + z * 148) & 4095) and z != exclude and f545620(1, z, 1027) != 0 and f544210(1, z) != 0:
			return z
	for wanted in [47, 573]:
		for z in range(5):
			var idx: = m.u16(10561200 + z * 148) & 4095
			if idx and z != exclude and s16(f401a70(idx)) == wanted:
				return z
	var best: = 32000
	var selected: = -1
	var tmp: = m.local(12)
	for z in range(5):
		var idx: = m.u16(10561200 + z * 148) & 4095
		if idx == 0 or z == exclude:
			continue
		var special: = f542280(idx)
		var legal: = f544210(1, z)
		var id: = s16(f401a70(idx))
		if (id != 730 and id != 1334 and legal != 0 and special == 0) or permissive != 0:
			f546470(1, z, tmp)
			var score: = _s32c(m.u32(tmp + 8)) + _s32c(m.u32(tmp + 4)) * 2
			if score < best:
				best = score
				selected = z
	return selected


func f57da30(idx: int, mode: int) -> int:
	var id: = f401a70(idx)
	if mode == 0:
		if f541d10(id, 1) != 0 or f541d10(id, 0) != 0:
			return 1
	if s16(id) == 365:
		return 1
	if s16(id) == 730:
		return int(f5431b0(0) < 1)
	return int(f581bf0(f445810(idx), f445850(idx)) != 0)


func f57c440() -> int:
	var flags: = m.u16(10574830)
	if not (flags & 1):
		return 0
	var desc: = m.u32(10574816)
	if not (flags & 2) or not (desc & 1):
		var handler: int = [0, 5745824, 5747008, 5748448, 5749600, 5750080, 5750976][(flags & 28) >> 2]
		if handler and invoke_original(handler) == 0:
			return 1
	elif not (m.u32(10574404) & 4096):
		return 1
	m.set_u8(10574830, m.u8(10574830) & 254)
	desc = m.u32(10574816)
	var p: = desc & 1
	var z: = (desc >> 1) & 31
	var entry: = m.u32(10557788 + p * 3412 + z * 148)
	if entry & 4095:
		var face: = (m.u8(10557794 + p * 3412 + z * 148) & 2) != 0
		var count: = 0
		if m.u8(10574828) & 32:
			count = f542f30(p, 1429)
			if count > 0:
				issue((desc << 15) | 30, 1429, 0, 0)
				f54f470(p, count)
		if face and (f542f30(0, 1552) != 0 or f542f30(1, 1552) != 0):
			issue((desc << 15) | 30, 1552, 1, 0)
			issue((desc << 15) | 152, z, 1, 0)
		var id: = s16(f401a70(entry & 4095))
		if id == 751:
			if face:
				f54eed0(p, f401ad0(751), z)
				f56dfd0()
				f56e1c0(p, z)
		else:
			if id == 1124 and face:
				f56e120()
			if face:
				f56e1c0(p, z)
		var kind: = (m.u8(10574830) & 28) >> 2
		var trigger: = 7
		if kind > 0 and kind < 3:
			trigger = 5 if desc & 16384 else 8
		elif kind == 3:
			trigger = 6
		f56a380(1 - p, trigger, (z << 8) | p)
	if (m.u8(10574830) & 2) and not (m.u32(10574816) & 1):
		f53ed60(61531, 0, 0, 0)
	return m.u8(10574830) & 1


func f579260(p: int) -> int:
	if m.u8(10564646) == 0:
		f5417e0(237)

		m.set_u8(10564646, 1)
		return 0
	if m.u8(10564646) != 1:
		return 1
	if f57a060(1):
		var hand: = m.u32(10576300)
		var idx: = m.u16(10559416 + (p & 1) * 3412 + hand * 4) & 4095
		if f57a490(p, idx) != 0 and f5421c0(idx) == 0:
			var free: = f543360(p)
			if free < 5 and f579890():
				issue((32768 if p != 0 else 0) | 196, f401a70(idx), (free & 15) | ((hand & 15) << 4) | 512, 0)
				m.set_u8(10564646, 2)
	return 0


func f579370(p: int, idx: int, mode: int) -> int:
	var state: = m.u8(10564646)
	if state != 0:
		if state == 1:

			f407580(p, -1, f401a70(idx), mode)
			m.set_u8(10564646, 2)
			return 0

		var entry: = f4073b0()
		m.set_u16(10564650, m.u16(entry + 2))
		m.set_u16(10564648, m.u16(entry))
		return 1
	if p == 0:
		var id: = s16(f401a70(idx))
		var message: = 0
		match id:
			1116:
				message = 238
			1159:
				message = 239
			1520:
				message = 240
			_:
				return 1
		f5417e0(message)
		m.set_u8(10564646, 1)
		return 0
	var choice: = f57d330(idx)

	m.set_u16(10564648, m.u16(10556964 + choice * 4))
	m.set_u16(10564650, m.u16(10556966 + choice * 4))
	return 1


func f57a490(p: int, idx: int) -> int:
	if s16(idx) == 0 or f583e00(idx) != 0 or ((f401a20(idx) >> 20) & 31) > 20:
		return 0
	var kind: = f541950(idx)
	if kind == 3 or kind == 2:
		return 0
	var id: = f401a70(idx) & 65535
	if f541ce0(id) != 0 and f542fb0(p) == 0:
		return 0
	match id:
		741, 368, 62, 391, 1202:
			return 0
		55, 56, 66:
			if f56e660(p) == 0:
				return 0
			return f551c40(p, idx, 11)
		373:
			if f56e660(p) == 0 or f544280(p, 4294967295) < 3:
				return 0
			return int(f543010(p, 370) != 0 and f543010(p, 371) != 0 and f543010(p, 372) != 0)
		1257:
			return f57a1d0(p)
		845:
			return f57a0a0(p) if f56e660(p) != 0 else 0
		1250:
			if m.u8(10557766 + (p & 1) * 3412) == 1 and f543330(p) > 0:
				return 1
			return int(f544280(p, 4294967295) > 1)
		1350:
			var opposing: = f5431b0(1 - p)
			if f5431b0(p) + 1 < opposing and f543330(p) > 0:
				return 1
			return int(f544280(p, 4294967295) > 0)
	if id > 1513 and id < 1520:
		if f56e660(p) == 0:
			return 0
		if f543330(p) == 0 and not (m.u8(10557783 + (p & 1) * 3412) & 2):
			return 0
		return f57a250(p, idx)
	var level: = (f401a20(idx) >> 25) & 15
	if level <= 4:
		if f543330(p) > 0:
			return 1
		if p == 0:
			f4437a0(11)
		return 0
	var tributes: = f544280(p, 4294967295)
	if tributes > (0 if level <= 6 else 1):
		return 1
	if p == 0:
		f4437a0(0)
	return 0


func _n_next_summon() -> void :
	var flags: = m.u16(10574830)
	m.set_u16(10574830, flags ^ ((((flags & 65504) + 32) ^ flags) & 4064))

func _n_summon_args(desc: int) -> int:
	return (((((desc >> 15) & 1) << 1) | ((desc >> 14) & 1)) << 8) | (((desc >> 1) & 15) | (((desc >> 6) & 15) << 4))


func f57bd40() -> int:
	var desc: = m.u32(10574816)
	var idx: = m.u16(10574820)
	match (m.u16(10574830) & 4064) >> 5:
		0:
			if desc & 1:
				m.set_u16(10576248, f57da30(idx, (desc >> 14) & 1))
			else:


				f5417e0(247)
				f540d60(6, (f401a70(idx) & 65535) | ( ~ ((desc >> 14) << 16) & 65536))
		1:

			var choice: = m.u16(10576248)
			desc = desc ^ (((choice << 15) ^ desc) & 32768)
			if not (desc & 32768):
				desc |= 16384
			m.set_u32(10574816, desc)
			if desc & 16384:
				issue((desc << 15) | 230, f401a70(idx), _n_summon_args(desc), 4)
		2:
			var packed: = (((((desc >> 15) & 1) | (((desc >> 1) & 31) << 3)) << 1) | ((desc >> 14) & 1)) << 8 | ((desc >> 6) & 255)
			issue((desc << 15) | 113, packed, m.u16(10574824), m.u16(10574826))
		3:
			issue((desc << 15) | 146, (desc >> 1) & 31, m.u16(10574828), 0)
			var id: = s16(f401a70(idx))
			if id == 1246:
				f53baa0((((desc & 62) | (desc << 16) | 6272) << 15) | idx, (((desc >> 1) & 31) << 8) | (desc & 1))
			elif id == 1526:
				for z in range(5):
					if z != ((desc >> 1) & 31):
						f54e250(desc & 1, z, 1)
		_:
			return 1
	_n_next_summon()
	return 0








func f5798a0() -> int:
	var btn: = m.u32(10556584)
	var p: = m.u32(10576292)
	var loc: = m.u32(10576296)
	var i: = m.u32(10576300)
	if f5407a0() != 0:
		loc = m.u32(10576308)
		i = m.u32(10576312)
		p = m.u32(10576304)
	m.set_u32(10576288, m.u32(10576288) | 1)
	if (btn & 65536) != 0:
		if loc == 13: p ^= 1
		f53f7e0(p, 13, 0)
		return 0
	if (btn & 131072) != 0:
		if loc == 14: p ^= 1
		f53f7e0(p, 14, 0)
		return 0
	if (btn & 262144) != 0:
		if loc == 12: p ^= 1
		f53f7e0(p, 12, 0)
		return 0
	var hand0: = m.u8(10557766)
	var hand1: = m.u8(10561178)
	var go: = []
	if (btn & 32) != 0 and p in [0, 1]:
		if p == 0:
			match loc:
				0: go = [0, 10, 0] if _s32(i) < 1 else [0, 0, i - 1]
				5: go = [0, 12, 0] if _s32(i) < 1 else [0, 5, i - 1]
				10: go = [0, 14, 0]
				11:
					if hand0 == 0: return 0
					go = [0, 11, hand0 - 1 if _s32(i) < 1 else i - 1]
				12: go = [0, 13, 0]
				13: go = [0, 5, 4]
				14, 15: go = [0, 0, 4]
				_: return 0
		else:
			match loc:
				0: go = [1, 0, i + 1] if _s32(i) < 4 else [1, 14, 0]
				5: go = [1, 5, i + 1] if _s32(i) < 4 else [1, 13, 0]
				10: go = [1, 0, 0]
				11:
					if hand1 == 0: return 0
					go = [1, 11, i + 1 if _s32(i) < hand1 - 1 else 0]
				12: go = [1, 5, 0]
				13: go = [1, 12, 0]
				14, 15: go = [1, 10, 0]
				_: return 0
	elif (btn & 16) != 0 and p in [0, 1]:
		if p == 0:
			match loc:
				0: go = [0, 0, i + 1] if _s32(i) < 4 else [0, 14, 0]
				5: go = [0, 5, i + 1] if _s32(i) < 4 else [0, 13, 0]
				10: go = [0, 0, 0]
				11:
					if hand0 == 0: return 0
					go = [0, 11, i + 1 if _s32(i) < hand0 - 1 else 0]
				12: go = [0, 5, 0]
				13: go = [0, 12, 0]
				14, 15: go = [0, 10, 0]
				_: return 0
		else:
			match loc:
				0: go = [1, 10, 0] if _s32(i) < 1 else [1, 0, i - 1]
				5: go = [1, 12, 0] if _s32(i) < 1 else [1, 5, i - 1]
				10: go = [1, 14, 0]
				11:
					if hand1 == 0: return 0
					go = [1, 11, hand1 - 1 if _s32(i) < 1 else i - 1]
				12: go = [1, 13, 0]
				13: go = [1, 5, 4]
				14, 15: go = [1, 0, 4]
				_: return 0
	elif (btn & 64) != 0 and p in [0, 1]:
		if p == 0:
			match loc:
				0: go = [1, 0, 4 - i]
				5: go = [0, 0, i]
				10: go = [1, 15, 0]
				11: go = [0, 5, f540d30(0, 11, i, 0, 5)]
				12: go = [0, 10, 0]
				13: go = [0, 14, 0]
				14: go = [0, 15, 0]
				15: go = [1, 10, 0]
				_: return 0
		else:
			match loc:
				0: go = [1, 5, i]
				5: go = [1, 11, f540d30(1, 5, i, 1, 11)]
				10: go = [1, 12, 0]
				11: go = [0, 11, f540d30(1, 11, i, 0, 11)]
				12: go = [1, 11, f540d30(1, 12, i, 1, 11)]
				13: go = [1, 11, f540d30(1, 13, i, 1, 11)]
				14: go = [1, 13, 0]
				15: go = [1, 14, 0]
				_: return 0
	elif (btn & 128) != 0 and p in [0, 1]:
		if p == 0:
			match loc:
				0: go = [0, 5, i]
				5: go = [0, 11, f540d30(0, 5, i, 0, 11)]
				10: go = [0, 12, 0]
				11: go = [1, 11, f540d30(0, 11, i, 1, 11)]
				12: go = [0, 11, f540d30(0, 12, i, 0, 11)]
				13: go = [0, 11, f540d30(0, 13, i, 0, 11)]
				14: go = [0, 13, 0]
				15: go = [0, 14, 0]
				_: return 0
		else:
			match loc:
				0: go = [0, 0, 4 - i]
				5: go = [1, 0, i]
				10: go = [0, 15, 0]
				11: go = [1, 5, f540d30(1, 11, i, 1, 5)]
				12: go = [1, 10, 0]
				13: go = [1, 14, 0]
				14: go = [1, 15, 0]
				15: go = [0, 10, 0]
				_: return 0
	if go.is_empty():
		return 0
	f53f7e0(go[0], go[1], go[2])
	return 0



func f5407a0() -> int:
	return 1 if ui_key_cursor else 0



func f540d30(p: int, loc: int, i: int, p2: int, loc2: int) -> int:
	return f540c00(p, loc, i, p2, loc2)




func f540a90(p: int) -> Vector2i:
	var offset: = 0 if p == 0 else -1
	var direction: = -1 if p == 0 else 1
	return Vector2i((200 / 4 + offset) * direction, (290 / 4 + offset) * direction)






func f540c00(p: int, loc: int, i: int, p2: int, loc2: int) -> int:
	if loc == loc2 and p == p2:
		return i
	var x: = int(card_screen_position(p, loc, i).x)
	if loc == 11: x += f540a90(p).x
	var count: = p
	if loc2 >= 0 and loc2 <= 9:
		count = 5
	elif loc2 == 10 or (loc2 >= 12 and loc2 <= 15):
		count = 1
	elif loc2 == 11:
		count = m.u8(DuelMem.pl(p2 & 1) + 2)
	var best: = 0
	var best_d: = 9999
	for n in count:
		var target: = int(card_screen_position(p2, loc2, n).x)
		if loc2 == 11: target += f540a90(p2).x
		var d: = absi(target - x)
		if d < best_d:
			best_d = d
			best = n
	return best



func f57b140() -> int:
	var desc: = m.u32(10574816)
	var idx: = m.u16(10574820)
	var state: = (m.u16(10574830) & 4064) >> 5
	match state:
		0:
			if desc & 1:
				m.set_u16(10576248, f57da30(idx, 0))
			else:

				f5417e0(247)
				f540d60(6, (f401a70(idx) & 65535) | ( ~ ((desc >> 14) << 16) & 65536))
		1:
			var choice: = m.u16(10576248)
			desc ^= ((choice << 15) ^ desc) & 32768
			desc = (desc & 4294950911) if desc & 32768 else desc | 16384
			if f542f30(0, 1151) != 0 or f542f30(1, 1151) != 0:
				desc |= 16384
			m.set_u32(10574816, desc)
		2:
			if desc & 16384:
				issue((desc << 15) | 230, f401a70(idx), _n_summon_args(desc), ((desc >> 26) & 1) + ((desc >> 25) & 1))
			for b in [25, 26]:
				if desc & (1 << b):
					var sh: int = 16 if b == 25 else 19
					issue(((desc >> (b + 3)) << 15) | 87, (desc >> sh) & 7, 0, 0)
			for b in [25, 26]:
				if desc & (1 << b):
					var sh: int = 16 if b == 25 else 19
					f54ea40((desc >> (b + 3)) & 1, (desc >> sh) & 7)
			issue((desc << 15) | 196, f401a70(idx), _n_summon_args(desc), 0)
		3:
			issue((desc << 15) | 146, (desc >> 1) & 31, m.u16(10574828), 0)
			if not (desc & 16384):
				m.set_u16(10574830, (m.u16(10574830) & 61791) | 320)
				return 0
			issue((desc << 15) | 111, f401a70(idx), (desc >> 1) & 31, 0)
		4:
			f56dd40(desc & 1)
			var id: = f401a70(idx)
			if id in [1122, 1109, 499, 1240, 1246, 1332]:
				f53baa0((((desc & 62) | (desc << 16) | 5248) << 15) | idx, (((desc >> 1) & 31) << 8) | (desc & 1))
			elif id == 796:
				f54e660(desc & 1, (desc >> 1) & 31, 0, 0)
			elif id == 1118 or id == 1413:
				f54e250(desc & 1, (desc >> 1) & 31, 1)
		_:
			return 1
	_n_next_summon()
	return 0


func f57d330(idx: int) -> int:
	var id: = s16(f401a70(idx))
	var n: = f56ba50(1, id, 0)
	m.set_u16(10571522, 0)
	if n == 0:
		return -1
	if m.u32(10576260) & 512:
		for i in range(n):
			var target: = f401a70(m.u16(10556964 + i * 4) & 4095)
			var choose: = false
			if target == 47 or target == 573:
				choose = id == 1123
			elif target >= 16 and target <= 20:
				choose = id == 47 or id == 573 or id == 1147
			if choose:
				m.set_u16(10571522, i)
				return i & 65535
		if id == 1123:
			return -1
	if id in [101, 427, 1091]:
		for priority in range(20):
			var wanted: = s16(m.u16(5952320 + priority * 2))
			for i in range(n):
				if s16(f401a70(m.u16(10556964 + i * 4) & 4095)) == wanted:
					m.set_u16(10571522, i)
					return i & 65535
		var chosen: = rng.rand() % n
		m.set_u16(10571522, chosen)
		return chosen & 65535
	if n < 1:
		return -1
	var best: = 0
	var chosen: = -1
	if id != 1160:
		var strongest: = 0
		var tmp: = m.local(12)
		for z in range(5):
			f546470(0, z, tmp)
			strongest = maxi(strongest, _s32c(m.u32(tmp + 4)))
		for i in range(n):
			var target: = m.u16(10556964 + i * 4) & 4095
			var attack: = f445810(target)
			var defense: = f445850(target)
			if best < attack + defense and (strongest <= attack or attack != 0 or strongest <= defense):
				best = defense + attack
				chosen = i
		if chosen >= 0:
			m.set_u16(10571522, chosen)
			return chosen & 65535
	best = 0
	chosen = -1
	for i in range(n):
		var target: = m.u16(10556964 + i * 4) & 4095
		var attack: = f445810(target)
		if best < attack:
			best = attack
			chosen = i
	if chosen < 0:
		chosen = rng.rand() % n
	m.set_u16(10571522, chosen)
	return chosen & 65535


func f57bb60() -> int:
	var desc: = m.u32(10574816)
	var idx: = m.u16(10574820)
	match (m.u16(10574830) & 4064) >> 5:
		0:
			if desc & 16384:
				issue((desc << 15) | 230, f401a70(idx), _n_summon_args(desc), 4)
		1:
			var packed: = (((((desc >> 15) & 1) | (((desc >> 1) & 31) << 3)) << 1) | ((desc >> 14) & 1)) << 8 | ((desc >> 6) & 255)
			issue((desc << 15) | 113, packed, m.u16(10574824), m.u16(10574826))
		2:
			issue((desc << 15) | 146, (desc >> 1) & 31, m.u16(10574828), 0)
			if s16(f401a70(idx)) == 1246:
				f53baa0((((desc & 62) | (desc << 16) | 6272) << 15) | idx, (((desc >> 1) & 31) << 8) | (desc & 1))
		_:
			return 1
	_n_next_summon()
	return 0


func f57a7c0(reason: int) -> int:
	var state: = (m.u16(10574830) & 4064) >> 5
	var desc: = m.u32(10574816)
	var v: = m.u32(10574832)
	if state == 3:
		m.set_u16(10576248, 0)
		m.set_u16(10574832, (m.u16(10574832) & 65408) | (1 - (desc & 1)))
		_n_next_summon()
		state = 4
		v = m.u32(10574832)
	if state == 4 or state == 5:
		if state == 4 and not (m.u32(10557788 + (desc & 1) * 3412 + ((desc >> 1) & 31) * 148) & 4095):
			return 1

		if state == 5 and m.u16(10576248) != 0:
			_n_next_summon()
			return 0
		var p: = v & 127
		var id: = 1031 if state == 4 else 1028
		if f543cd0(p, id) != 0:
			var tmp: = m.local(20)
			m.clear(tmp, 20)
			m.set_u16(tmp, f401ad0(id))
			m.set_u32(tmp + 2, (v & 1) | (((f543c60(p, id) & 63) | (reason << 6)) << 4))
			m.set_u32(tmp + 6, ((((desc >> 1) & 255) << 8) | (desc & 255)) & 7937)
			var eligible: = f5535a0(tmp, 0, 0) if state == 4 else f5533d0(tmp, 0, 0)
			if eligible:
				m.set_u32(10574832, (v & (4294938623 if state == 4 else 4294938239)) | (3968 if state == 4 else 3584))
				if p == 0:

					dialog_format(250, [{"card": f401ad0(id)}])
					f540d60(1, 0)
				else:
					m.set_u16(10576248, 0)
		_n_next_summon()
		return 0
	if state == 6:

		if m.u16(10576248):

			var p: = v & 127
			var z: = f543c60(p, ((v & 65535) >> 7 & 255) + 1000)
			issue((32768 if p != 0 else 0) | 145, z, 0, 0)
			var idx: = m.u32(10557788 + (v & 1) * 3412 + z * 148) & 4095
			f53baa0(((((p << 6) | (reason & 63)) << 9 | (z & 31) | 32) << 16) | idx, (((desc >> 1) & 31) << 8) | (desc & 1))
			_n_next_summon()
			return 0
		m.set_u16(10574832, (m.u16(10574832) & 65408) | ((1 - (v & 255)) & 127))
		if (m.u16(10574832) & 127) != 1 - (desc & 1):
			m.set_u16(10574830, (m.u16(10574830) & 61599) | 128)
		else:
			_n_next_summon()
			_n_next_summon()
		return 0
	if state == 7:
		if f53d550() == 0:
			_n_next_summon()
		return 0
	return 1
