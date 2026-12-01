class_name JoeyPortV
extends JoeyPortU



func _jv_next() -> void :
	m.set_u16(10844176, m.u16(10844176) + 512)

func _jv_back() -> void :
	m.set_u16(10844176, m.u16(10844176) - 512)

func _jv_ai(p: int) -> bool:
	return ((m.u32(JoeyMem.MODE) >> 1) >> (p & 31)) & 1 != 0

func _jv_count() -> void :
	m.set_u8(10837308, m.u8(10837308) - 1)

func f5a40f0(p: int, announce: int) -> int:
	match m.u16(10844176) >> 9:
		0:
			m.set_u8(10844155, 6)
			m.set_u16(10844156, (m.u16(10844156) & 65280) | 1)
			f5798f0(0, 1)
			var battle: = m.u32(10844224)
			if announce != 0:
				f5b9170((battle << 15) | 53, (battle >> 8) & 7, 1, 0)
			m.set_u32(10844224, m.u32(10844224) | 64)
			_jv_next()
		1:
			f5a4090(p)
			return int(m.u16(10844154) & 65280 == 2304)
	return 0

func f5a90e0(p: int, count: int, kind: int, arg: int) -> int:
	if m.u8(JoeyMem.pl(p) + 8) == 0:
		return 1
	match m.u16(10844176) >> 9:
		0: m.set_u8(10837308, count)
		1:
			if not _jv_ai(p):
				f5bdbd0(p, 11, 0)
				f5bf800(235)
				f5bf9a0(8, 0)
			elif m.u8(10837308) != 0:
				f575970(p, f5af450(p, kind, 0, 0), arg)
				_jv_count()
				return 0
		_: return 1
	_jv_next()
	return 0

func f5a91f0(p: int, count: int, a: int, b: int, c: int) -> int:
	match m.u16(10844176) >> 9:
		0: m.set_u8(10837308, count)
		1:
			if not _jv_ai(p):
				f5bdbd0(p, 11, 0)
				f5bf800(235)
				f5bf9a0(8, 0)
			elif m.u8(10837308) != 0:
				f575a10(p, f5af450(p, a, b, c))
				_jv_count()
				return 0
		_: return 1
	_jv_next()
	return 0

func f5a92d0(p: int, arg: int, count: int) -> int:
	var n: = m.u8(JoeyMem.pl(p) + 8)
	if n == 0:
		return 1
	if m.u16(10844176) & 65024 == 0:
		m.set_u8(10837308, count)
		_jv_next()
		return 0
	if m.u8(10837308) != 0:
		var z: = f5bddb0(n)
		f5b9170(_jq_op(p, 33), 0, 0, 0)
		f5b9170(_jq_op(p, 8), p, ((z & 255) << 8) | 11, 0)
		f575970(p, z, arg)
		_jv_count()
		return 0
	return 1

func f5a93c0(p: int, arg: int, count: int) -> int:
	var n: = m.u8(JoeyMem.pl(p) + 8)
	if n == 0:
		return 1
	if m.u16(10844176) & 65024 == 0:
		m.set_u8(10837308, count + int(count == 0))
		_jv_next()
		return 0
	if m.u8(10837308) != 0:
		var z: = f5bddb0(n)
		f5b9170(_jq_op(p, 33), 0, 0, 0)
		f5b9170(_jq_op(p, 8), p, ((z & 255) << 8) | 11, 0)
		if count != 0:
			f575a80(p, 10839092 + z * 4 + (p & 1) * 3396, int(arg != 0))
			_jv_count()
			return 0
		m.set_u16(10844194, z)
	return 1

func f5a9500(p: int, excluded: int, count: int) -> int:
	match m.u16(10844176) >> 9:
		0:
			if f56a290(p, excluded) == 0:
				return 1
			m.set_u8(10837308, count)
		1:
			if not _jv_ai(p):
				f5bf800(236)
		2:
			if not _jv_ai(p):
				f5929d0()
				if f5aa440(15728880) != 0:
					var owner: = m.u32(10833988)
					var z: = m.u32(10833996) + m.u32(10833992)
					if f56a140(p, owner, z) != 0:
						var ref: = ((z & 255) << 8) | (owner & 255)
						if ref != excluded and f5aa480() != 0:
							m.set_u16(10844194, ref)
							_jv_next()
				if m.u32(10833492) & 258:
					_jv_back()
				return 0
			m.set_u16(10844194, f5aed60(p, excluded, 0))
		3:
			if count != 0:
				f577b30(m.u8(10844194), m.u8(10844195))
			if m.u8(10837308) < 2:
				return 1
			_jv_count()
			_jv_back()
			return 0
		_: return 0
	_jv_next()
	return 0

func _jv_list_result(mask: int = 65535) -> int:
	var at: = f40cab0()
	m.set_u16(10844194, m.u16(at) & mask)
	return at

func f5a9750(p: int, index: int, arg: int) -> int:
	var step: = m.u16(10844176) >> 9
	if step > 1 or (step == 0 and _jv_ai(p)):
		if step == 0:
			f5af5a0(p, index, arg)
		var at: = _jv_list_result()
		m.set_u16(10844196, m.u16(at + 2))
		return 1
	if step == 1:
		f40c940(p, 6, f4022e0(index), arg & 65535)
	else:
		var card: = s16(f4022e0(index))
		if card != 1116 and card != 1159 and card != 1520:
			return 1
		f5bf800(239 if card == 1159 else 240)
	_jv_next()
	return 0

func f5a9870(p: int, index: int) -> int:
	if m.u16(10844176) & 65024:
		m.set_u16(10844194, m.u16(10836148))
		return 1
	if not _jv_ai(p):
		f5bf800(241)
		f5bf9a0(4, 0)
	else:
		var result: = 0
		var card: = s16(f4022e0(index))
		if card == 1145:
			if f5b0540(p, 1352) != 0:
				result = 10
			if f5b0540(p, 1253) != 0:
				result = 15
			m.set_u16(10836148, result - 1)
		elif card == 1146:
			var z: = _s32(f5b0090(p, 1 - p, 4294967295, 1, 0))
			if z >= 0:
				result = s16(f4025d0(m.u16(JoeyMem.zone(1 - p, z)) & 4095))
			m.set_u16(10836148, result - 1)
	_jv_next()
	return 0

func f5a99c0(p: int, options: int) -> int:
	if not _jv_ai(p):
		if m.u16(10844176) & 65024 == 0:
			f5bf800(242)
			f5bf9a0(5, options)
			_jv_next()
			return 0
		m.set_u16(10844194, m.u16(10836148))
		return 1
	var available: = (options >> 8) & 255
	var count: = options & 255
	var z: = -1
	m.set_u16(10836148, 0)
	for _i in range(2):
		z = _s32(f5b0090(p, 1 - p, z, 1, 0))
		if z >= 0:
			var attr: = f402650(m.u16(JoeyMem.zone(1 - p, z)) & 4095) & 65535
			if attr > 0 and attr < 7:
				var bit: = 1 << ((attr - 1) & 31)
				if available & bit and count != 0:
					m.set_u16(10836148, m.u16(10836148) | bit)
					available ^= bit
					count -= 1
	while count > 0:
		var start: = _s32(f5bddb0(6))
		for i in range(6):
			var bit: = 1 << (((start + i) % 6) & 31)
			if available & bit:
				m.set_u16(10836148, m.u16(10836148) | bit)
				available ^= bit
				break
		count -= 1
	m.set_u16(10844194, m.u16(10836148))
	return 1

func f5a9b50(p: int) -> int:
	match m.u16(10844176) >> 9:
		0:
			if not _jv_ai(p):
				f5bf800(244)
			_jv_next()
		1:
			f579930(1 - p, 3, 1)
			f579930(1 - p, 4, 1)
			f5929d0()
			if _jv_ai(p):
				m.set_u16(10844194, f5b04f0(p))
				_jv_next()
			elif f5aa440(65536) == 0:
				if m.u32(10833492) & 258:
					_jv_back()
			elif f5aa480() != 0:
				f44ef40(1)
				m.set_u16(10844194, m.u16(10833996))
				_jv_next()
		2:
			f5b9170(_jq_op(p, 8), 1 - p, (m.u8(10844194) << 8) | 11, 0)
			_jv_next()
		3:
			f579930(1 - p, 3, f56d3f0(p))
			return 1
		_: return 1
	return 0

func f5a9d20(p: int, index: int) -> int:
	var step: = m.u16(10844176) >> 9
	if step == 0:
		if not _jv_ai(p):
			var card: = s16(f4022e0(index))
			if card == 1077 or card == 1094:
				f5bf800(31 if card == 1077 else 46)
		_jv_next()
		m.set_u16(10844194, 0)
		return 0
	if step != 1:
		return 1
	var z: int
	if not _jv_ai(p):
		f5929d0()
		if m.u32(10833492) & 258:
			_jv_back()
			return 0
		if f5aa440(1) == 0:
			return 0
		z = m.u16(10833996)
	else:
		z = f5bddb0(m.u8(JoeyMem.pl(p) + 8)) & 65535
	var chosen: = m.u32(10839092 + z * 4 + (p & 1) * 3396) & 4095
	m.set_u16(10844194, z)
	var card: = s16(f4022e0(index))
	if card != 1077:
		if card == 1094:
			if f402690(chosen) != 0 or f5685c0(chosen) != 0:
				return 0
		elif card == 1149:
			if f402690(chosen) == 0 or f4026c0(chosen) & 65535 > 4 or f567a00(chosen) != 0:
				return 0
		else:
			return 0
	if not _jv_ai(p) and f5aa480() == 0:
		return 0
	f5b9170(_jq_op(p, 8), p, (m.u8(10844194) << 8) | 11, 0)
	return 1

func f5a9f50(p: int) -> int:
	if _jv_ai(p) or m.u8(JoeyMem.pl(1 - p) + 9) == 0:
		return 1
	match m.u16(10844176) >> 9:
		0: f5bf800(249)
		1: f40c940(1 - p, 2, 4294967295, 13)
		_: return 1
	_jv_next()
	return 0

func f5aa020(p: int, index: int) -> int:
	if _jv_ai(p):
		var card: = s16(f4022e0(index))
		if card == 1081 or card == 1414:
			var z: = f5bddb0(5 if card == 1081 else 3)
			m.set_u16(10844194, m.u16(10844180 + z * 2))
		return 1
	match m.u16(10844176) >> 9:
		0: f5bf800(246)
		1:
			var card: = s16(f4022e0(index))
			if card == 1081 or card == 1414:
				f40c940(p, 6 if card == 1081 else 41, f4022e0(index), int(card == 1081))
		_:
			_jv_list_result(4095)
			return 1
	_jv_next()
	return 0

func f5bc7d0(p: int, index: int, arg: int) -> int:
	match m.u16(10844176) >> 9:
		0:
			if _jv_ai(p):
				m.set_u16(10844194, int(index & 65535 in [57, 1321, 1520]))
				return 1
		1:
			var text: = m.local(256)
			var confirm: = true
			match index & 65535:
				1162:
					f5bdf40(text, 262, f402290(arg))
					confirm = false
				1149:
					f5bde30(text, 237)
					confirm = false
				1321: f5bde30(text, 11)
				_:
					var id: = index & 65535
					f5bdf40(text, 227 if id == 57 else (14 if id == 1520 else 250), f402290(f402460(index)))
			f5bf800(text)
			if confirm:
				f5bf9a0(1, 0)
		_:
			m.set_u16(10844194, m.u16(10836148))
			return 1
	_jv_next()
	return 0

func f5bc9b0() -> int:
	var request: = m.u32(10844176)
	if request & 2 == 0:
		return 0
	var p: = (request >> 2) & 1
	var done: = 0
	if request & 1 == 0 or (( ~ m.u32(JoeyMem.MODE)) & 1) != p:
		var arg: = request >> 16
		var extra: = m.u32(10844180)
		match (request >> 3) & 63:
			1: done = f5a90e0(p, arg, extra & 1, extra & 2)
			2: done = f5a91f0(p, arg, extra & 1, extra & 4, extra & 8)
			3: done = f5a92d0(p, arg, extra & 65535)
			4: done = f5a93c0(p, arg, extra & 65535)
			5: done = f5a9b50(p)
			6: done = f5a9d20(p, arg)
			7: done = f5a9f50(p)
			8: done = f5a9500(p, arg, extra & 65535)
			9: done = f5a9870(p, arg)
			10: done = f5a99c0(p, arg)
			11: done = f5aa020(p, arg)
			12: done = f5a9750(p, arg, extra & 65535)
			13: done = f5bc7d0(p, arg, extra & 65535)
			14: done = f5a40f0(p, arg)
			_: return 0
	else:
		done = (m.u32(10846816) >> 14) & 1
	if done != 0:
		if m.u32(10844176) & 1 and p == m.u32(JoeyMem.MODE) & 1:
			f5bd090(61602, 10844194, 16)
		m.set_u32(10844176, m.u32(10844176) & 4294967293)
	return 1
