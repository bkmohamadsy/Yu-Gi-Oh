class_name JoeyPortS
extends JoeyPortR





const _JS_PHASE: = 10844158
const _JS_WORK: = 10844160


func _js_next_phase() -> void :
	m.set_u16(_JS_PHASE, m.u16(_JS_PHASE) + 256)


func _js_phase(value: int) -> void :
	m.set_u8(_JS_PHASE + 1, value)


func _js_next_zone() -> void :
	var work: = m.u16(_JS_WORK)
	m.set_u16(_JS_WORK, work ^ (((work & 65280) + 256 ^ work) & 32512))


func _js_table(table: int, index: int, args: Array = []) -> int:
	return int(callv("f%06x" % m.u32(table + index * 4), args))



func f5a41c0() -> int:
	var p: = m.u32(JoeyMem.TURN) & 1
	match m.u16(_JS_PHASE) >> 8:
		0:
			if m.u32(JoeyMem.pl(p) + 1744) & 8388610:
				f579930(p, 1, 0)
				return 1
			f5b9170(_jq_op(p, 80), 0, 0, 0)
		1:
			var z: = _s32(f5709f0(p, 1312))
			if z >= 0:
				var stamp: = m.u8(10839025 + p * 3396 + z * 2)
				if p == stamp & 2147483649 and stamp / 2 <= m.u16(10844152):
					f5797c0(0, 1312, 0)
					f5797c0(1, 1312, 0)
					return 0
		2: f578b60(p, 1)
		3: f598590(p, 1, 0)
		_: return 1
	_js_next_phase()
	return 0



func f5a5120() -> int:
	var p: = m.u8(JoeyMem.TURN) & 1
	var skipped: = (m.u32(JoeyMem.pl(p) + 1744) >> 23) & 1
	var phase: = m.u16(_JS_PHASE) >> 8
	if phase == 0:
		if skipped == 0:
			f5b9170(_jq_op(p, 85), 0, 0, 0)
			f598590(p, 3, 0)
		m.set_u16(_JS_WORK, m.u16(_JS_WORK) & 32768)
		_js_phase(2)
		return 0
	if phase == 2:
		if f5a46b0(p) == 0:
			return 0
		_js_next_phase()
		m.set_u16(_JS_WORK, (m.u16(_JS_WORK) & 34303) | 1280)
		phase = 3
	if phase == 3:
		while m.u16(_JS_WORK) & 32512 < 2560:
			var z: = (m.u32(_JS_WORK) >> 8) & 127
			var at: = JoeyMem.zone(p, z)
			if m.u32(at) & 4095 and m.u8(at + 6) & 2:
				if f4022e0(m.u16(at) & 4095) == 71 and m.u8(at + 140) & 32 == 0 and m.u32(10844140) & 65552 == 0:
					f5b9170(_jq_op(p, 139), z, 1, 0)
					_js_next_zone()
					return 0
			_js_next_zone()
		_js_next_phase()
		m.set_u16(_JS_WORK, (m.u16(_JS_WORK) & 34303) | 1280)
		phase = 4
	if phase == 4:
		var q: = 1 - p
		while m.u16(_JS_WORK) & 32512 < 2560:
			var z: = (m.u32(_JS_WORK) >> 8) & 127
			var at: = JoeyMem.zone(q, z)
			if m.u32(at) & 4095 and m.u8(at + 6) & 2:
				var id: = s16(f4022e0(m.u16(at) & 4095))
				if id == 347 or id == 1230:
					f5b9170(_jq_op(q, 139), z, 1, 0)
					if skipped == 0 and m.u8(at + 6) & 60 == (8 if id == 347 else 4):
						f577840(q, z, 0, 0)
					_js_next_zone()
					return 0
			_js_next_zone()
		_js_next_phase()
		return 0
	if phase == 5:
		for k in 2:
			var q: = k ^ p
			for z in range(5, 10):
				var at: = JoeyMem.zone(q, z)
				if m.u16(at) & 4095 == f402460(1548) & 65535 and m.u8(at + 6) & 2:
					var ref: = f56fb40(q, z)
					var owner: = ref & 255
					if owner == p:
						f5b9170(_jq_op(q, 139), z, 1, 0)
						if skipped == 0 and m.u32(at + 140) & 32 == 0 and m.u8(at + 6) & 60 == 4:
							f578390(q, m.u16(at) & 4095, z)
							m.set_u32(at, m.u32(at) & 4294963200)
							var done: = f577840(owner, (ref >> 8) & 255, int(q != owner), f402460(1548))
							m.set_u32(at, (f402460(1548) & 4095) | (m.u32(at) & 4294963200))
							if done != 0:
								f5779d0(q, z, 0, 0)
		_js_next_phase()
		return 0
	if phase == 6:
		for k in 2:
			var q: = k ^ p
			for z in 5:
				var at: = JoeyMem.zone(q, z)
				if m.u16(at) & 4095:
					var linked: = f56c460(q, z)
					var destroy: = false
					var reason: = 0
					var count: = (m.u16(at + 6) & 448) >> 6
					if q == p and count != 0:
						f5b9170(_jq_op(q, 151), z, count - 1, 0)
						if skipped == 0 and count == 1:
							destroy = true
							reason = 1
					if f56db30(q, z, 1112) != 0:
						destroy = true
					if linked == 0 and f56dbe0(q, z, 32768) != 0:
						destroy = true
					if f56db30(q, z, 1512) != 0 or destroy:
						f577840(q, z, reason, 0)
		_js_next_phase()
		return 0
	if phase == 7:
		if skipped != 0:
			return 1
		_js_phase(10)
		phase = 10
	if phase == 10:
		_js_next_phase()
		m.set_u16(_JS_WORK, m.u16(_JS_WORK) & 32768)
		phase = 11
	if phase == 11:
		while m.u8(_JS_WORK) <= 9:
			if _js_table(6148112, m.u8(_JS_WORK), [p]) == 0:
				return 0
			m.set_u16(_JS_WORK, m.u16(_JS_WORK) & 33023)
			m.set_u8(_JS_WORK, m.u8(_JS_WORK) + 1)
		_js_phase(100)
		return 0
	if phase == 100:
		var n: = m.u8(JoeyMem.pl(p) + 8)
		if f5699c0(1427) == 0 and n > 6:
			f5bcdc0(p, n - 6, 0, 0)
			return 0
		_js_next_phase()
		return 0
	return 1


func f5a59b0() -> int:
	var p: = m.u8(JoeyMem.TURN) & 1
	var phase: = m.u16(_JS_PHASE) >> 8
	if phase != 0:
		if phase == 1 and f5709d0(p, 1303) != 0:
			f579930(p, 23, 1)
		return 1
	f5b9170(_jq_op(p, 1), 0, 0, 0)
	_js_next_phase()
	return 0


func f5a5a40() -> int:
	var p: = m.u8(JoeyMem.TURN) & 1
	match m.u16(_JS_PHASE) >> 8:
		0:
			if m.u32(JoeyMem.pl(p) + 1744) & 8388608:
				return 1
			f5b9170((m.u16(JoeyMem.TURN) << 15) | 82, 0, 0, 0)
			m.set_u16(10844164, m.u16(10844164) & 65532)
			_js_next_phase()
		10:
			if f5a0dd0(p) != 0:
				f5bf800(229)
				f5bf9a0(3, 2)
				_js_phase(20)
			else:
				f5bf800(230)
				f5bf9a0(1, 0)
				_js_next_phase()
		11:
			if m.u16(10836148) != 0:
				return 1
			_js_phase(1)
		20:
			match m.u16(10836148):
				0:
					m.set_u16(_JS_WORK, m.u16(_JS_WORK) & 32767)
					m.set_u16(JoeyMem.TURN, m.u16(JoeyMem.TURN) & 255)
					_js_next_phase()
				1: return 1
				_: _js_phase(1)
		21:
			if f5a4090(p) != 0:
				if m.u32(_JS_WORK) & 32768:
					return 1
				f5b9170((m.u16(JoeyMem.TURN) << 15) | 84, 0, 0, 0)
				_js_phase(1)
		_:
			if f5a0cd0() == 0:
				if m.u32(10833492) & 258:
					_js_phase(10)
				var choice: = f481a10()
				if choice == 3:
					f44ef40(1)
					m.set_u16(_JS_WORK, m.u16(_JS_WORK) & 32767)
					m.set_u16(JoeyMem.TURN, m.u16(JoeyMem.TURN) & 255)
					_js_phase(21)
				elif choice == 5:
					f44ef40(1)
					return 1
	return 0


func f5a8040(card_id: int) -> int:
	match card_id & 65535:
		1154: return 700
		1099: return 2000
		1131: return 100
		1420: return 1000
		1424: return 500
	return 0


func f5a8090() -> int:
	var p: = m.u8(JoeyMem.TURN) & 1
	var skipped: = m.u32(JoeyMem.pl(p) + 1744) & 8388612 != 0
	var phase: = m.u16(_JS_PHASE) >> 8
	if phase == 0:
		if skipped:
			_js_phase(200)
		else:
			f5b9170(_jq_op(p, 81), 0, 0, 0)
			m.set_u16(_JS_WORK, m.u16(_JS_WORK) & 32768)
			_js_next_phase()
		return 0
	if phase == 1:
		while m.u8(_JS_WORK) <= 26:
			if _js_table(6148152, m.u8(_JS_WORK), [p]) == 0:
				return 0
			m.set_u16(_JS_WORK, m.u16(_JS_WORK) & 33023)
			m.set_u8(_JS_WORK, m.u8(_JS_WORK) + 1)
		_js_phase(100)
		return 0
	if phase == 100:
		m.set_u16(_JS_WORK, m.u16(_JS_WORK) & 33023)
		_js_next_phase()
		phase = 101
	if phase == 101:
		while m.u16(_JS_WORK) & 32512 < 2560:
			var z: = (m.u32(_JS_WORK) >> 8) & 127
			var at: = JoeyMem.zone(p, z)
			var index: = m.u16(at) & 4095
			if index != 0 and m.u8(at + 6) & 2:
				var id: = f4022e0(index) & 65535
				if id in [1154, 1099, 1131, 1420, 1424]:
					if f5a8040(f4022e0(index)) < m.u16(JoeyMem.pl(p) + 4):
						_js_phase(110)
						return 0
					f577840(p, z, 0, index)
				elif id == 1146 or id == 1431:
					if _s32(f56a290(p, (z << 8) | p)) > 0:
						_js_phase(120)
						return 0
					f577840(p, z, 0, index)
			_js_next_zone()
		_js_phase(200)
		return 0
	var z: = (m.u32(_JS_WORK) >> 8) & 127
	var index: = m.u32(JoeyMem.zone(p, z)) & 4095
	match phase:
		110:
			if (m.u8(JoeyMem.MODE) >> 1) & 3 & (1 << p) == 0:
				var prefix: = m.local(128)
				var text: = m.local(256)
				f5bdf40(prefix, 232, f402290(index))
				f5bdfc0(text, prefix, f5a8040(f4022e0(index)))
				f5bf800(text)
				f5bf9a0(1, 0)
			else:
				m.set_u16(10836148, 1)
				var id: = s16(f4022e0(index))
				if id == 1099:
					m.set_u16(10836148, int(m.u16(JoeyMem.pl(p) + 4) > 6000))
				elif id == 1154:
					m.set_u16(10836148, int(_s32(f5afe90(p)) < 1))
			f578390(p, index, z)
			_js_next_phase()
		111:
			if m.u16(10836148) == 0:
				f577840(p, z, 0, index)
			else:
				f578460(p, f5a8040(f4022e0(index)))
			_js_next_zone()
			_js_phase(101)
		120:
			if (m.u8(JoeyMem.MODE) >> 1) & 3 & (1 << p) == 0:
				var text: = m.local(256)
				f5bdf40(text, 233, f402290(index))
				f5bf800(text)
				f5bf9a0(1, 0)
			else:
				m.set_u16(10836148, 0)
			_js_next_phase()
		121:
			if m.u16(10836148) == 0:
				f577840(p, z, 0, index)
				_js_next_zone()
				_js_phase(101)
			else:
				_js_next_phase()
		122:
			if m.u32(10833492) & 258:
				_js_phase(120)
				return 0
			if f5aa440(15728880) == 0:
				return 0
			var q: = m.u32(10833988)
			var target: = (m.u32(10833996) + m.u32(10833992)) & 4294967295
			if f56a140(p, q, target) == 0 or (q == p and target == z):
				return 0
			if f5aa480() == 0:
				return 0
			f577b30(m.u32(10833988), m.u32(10833996))
			_js_next_zone()
			_js_phase(101)
		200:
			for zz in 5:
				var at: = JoeyMem.zone(p, zz)
				if m.u32(at) & 4095 and m.u8(at + 6) & 2 and s16(f4022e0(m.u16(at) & 4095)) == 82:
					f59c8d0(p, zz)
			f59ca20(p)
			for zz in range(5, 10):
				var at: = JoeyMem.zone(p, zz)
				if m.u32(at) & 4095 and m.u8(at + 6) & 2 and s16(f4022e0(m.u16(at) & 4095)) in [1046, 1060]:
					f5b9170(_jq_op(p, 139), zz, 1, 0)
			for zz in range(5, 10):
				var at: = JoeyMem.zone(1 - p, zz)
				if m.u32(at) & 4095 and m.u8(at + 6) & 2 and s16(f4022e0(m.u16(at) & 4095)) == 735:
					var ref: = f56fb40(1 - p, zz)
					var target: = (ref & 65535) >> 8
					if ref & 65535 != 65535:
						var link: = f56dc10(ref & 255, target, 1 - p, zz)
						if m.u16(10837440 + target * 144 + (ref & 1) * 3396 + link * 2) & 15 == 1:
							f5b9170(_jq_op(1 - p, 139), zz, 1, 0)
			f579930(p, 2, 0)
			_js_next_phase()
		_: return 1
	return 0


func f5a8a50() -> int:
	var phase: = m.u16(_JS_PHASE) >> 8
	if phase < 2:
		f5b9170(_jq_op(m.u8(JoeyMem.TURN) & 1, 2 + phase), 0, 0, 0)
		_js_next_phase()
	return 0


func f5a8b00() -> int:
	var extra: = 10846840 if m.u16(10846840) != 0 else 0
	var phase: = m.u16(10846868) >> 8
	if phase == 0:
		m.set_u16(10837132, m.u16(10837132) & 255)
		m.set_u16(10837134, m.u16(10837134) & 255)
		m.set_u16(10846868, m.u16(10846868) + 256)
	elif phase != 1:
		if phase == 2:
			f5bd090(61586, 10846820, 20)
		return 1
	var result: = _s32(f59de30(10846820, extra))
	if result != 0:
		m.set_u16(10846822, (int(result > 0) << 15) | (m.u16(10846822) & 32767))
		m.set_u16(10846868, m.u16(10846868) + 256)
	return 0


func f5a8be0() -> int:
	var extra: = 10846840 if m.u16(10846840) != 0 else 0
	var phase: = m.u8(10846870)
	if phase == 0:
		m.set_u16(10837134, 0)
		m.set_u16(10846870, m.u16(10846870) ^ 1)
	elif phase != 1:
		if phase == 2:
			f5bd090(61570, 10846820, 20)
		return 1
	var result: = _s32(f59de70(10846820, extra))
	if result != 0:
		m.set_u16(10846824, m.u16(10846824) ^ ((int(result > 0) ^ m.u8(10846824)) & 1))
		m.set_u8(10846870, m.u8(10846870) + 1)
	return 0


func f5a8c90() -> int:
	var phase: = m.u16(10846870) >> 8
	if phase == 0:
		m.set_u16(10846870, m.u16(10846870) + 256)
		m.set_u16(10837130, 128)
	elif phase != 1:
		if phase == 2:
			f5bd090(61555, 10846820, ((m.u32(10846872) & 1) + 1) * 20)
		return 1
	var result: = f59deb0(10846820, 10846840 if m.u8(10846872) & 1 else 0) & 255
	m.set_u16(10837130, m.u16(10837130) ^ (result ^ m.u8(10837130)))
	if m.u8(10837130) == 0:
		m.set_u16(10846870, m.u16(10846870) + 256)
	return 0


func f5a8d70() -> int:
	for pair in [[131072, 5933824], [32768, 5934048], [512, 5867168], [524288, 5934224]]:
		if m.u32(10846816) & pair[0]:
			if int(call("f%06x" % pair[1])) != 0:
				m.set_u32(10846816, m.u32(10846816) & ~ int(pair[0]))
			return 1
	return 0


func f5a8e00() -> int:
	f5a8d70()
	return 0


func f5b9f50() -> int:
	var old: = m.u16(JoeyMem.TURN)
	m.set_u16(10844148, m.u16(10844148) & 65519)
	m.set_u16(JoeyMem.TURN, ((m.u8(JoeyMem.MODE) >> 3) & 1) | (old & 65534))
	if m.u32(JoeyMem.MODE) & 384 == 128:
		m.set_u16(JoeyMem.MODE, m.u16(JoeyMem.MODE) & 65023)
		f5bc580(0)
		return 1
	if (old & 16 == 0 or ( ~ m.u8(JoeyMem.MODE) ^ m.u8(JoeyMem.TURN)) & 1) and m.u8(_JS_PHASE + 1) == 0:
		f5b9170(20, 0, 0, 0)
		f5b9170(16, 0, 0, 0)
		f5b9170((m.u16(JoeyMem.TURN) << 15) | 97, 0, 5, 0)
		f5b9170(_jq_op(1 - (m.u8(JoeyMem.TURN) & 1), 97), 0, 5, 0)
		_js_next_phase()
		return 0
	return 1


func f5bbf70(p: int) -> int:
	for id in range(16, 21):
		if f56d2c0(p, id) == 0:
			return 0
	return 1


func f5bbfd0(p: int) -> int:
	if f5699a0(p, 1528) == 0:
		return 0
	for id in range(1541, 1545):
		if _s32(f569720(p, id)) < 0:
			return 0
	return 1


func f5bc050() -> int:
	var local: = m.u32(JoeyMem.MODE) & 1
	var other: = 1 - local
	var turn: = m.u16(JoeyMem.TURN)
	if turn & 16 and ( ~ m.u8(JoeyMem.MODE) ^ turn) & 1 == 0:
		return 0
	var a: = JoeyMem.pl(local) + 12
	var b: = JoeyMem.pl(other) + 12
	var result: = turn | 192
	if (m.u16(a) | m.u16(b)) & 256:
		if m.u16(a) & 256 == 0:
			result = (result & 65407) | 64
		if m.u16(b) & 256 == 0:
			result = (result & 65471) | 128
	else:
		m.set_u16(a, ((f5bbf70(local) & 1) << 9) | (m.u16(a) & 65023))
		m.set_u16(b, ((f5bbf70(other) & 1) << 9) | (m.u16(b) & 65023))
		var bit: = 512
		if (m.u16(a) | m.u16(b)) & bit == 0:
			m.set_u16(a, ((f5bbfd0(local) & 1) << 10) | (m.u16(a) & 64511))
			m.set_u16(b, ((f5bbfd0(other) & 1) << 10) | (m.u16(b) & 64511))
			bit = 1024
		if (m.u16(a) | m.u16(b)) & bit:
			if m.u16(b) & bit == 0:
				result = (result & 65407) | 64
			if m.u16(a) & bit == 0:
				result = (result & 65471) | 128
		else:
			var lp_a: = m.u16(JoeyMem.pl(local) + 4)
			var lp_b: = m.u16(JoeyMem.pl(other) + 4)
			if lp_a != 0 and lp_b != 0:
				return 0
			if lp_b < lp_a:
				result = (result & 65407) | 64
			if lp_a < lp_b:
				result = (result & 65471) | 128
	m.set_u16(JoeyMem.TURN, result)
	m.set_u8(10844148, m.u8(10844148) | 16)
	return 1


func f5bc3c0() -> int:
	if m.u16(JoeyMem.TURN) & 16 and m.u8(10846816) & 32:
		return 1
	var phase: = m.u16(_JS_PHASE) >> 8
	if phase == 0:
		var local: = m.u32(JoeyMem.MODE) & 1
		for pair in [[512, 5], [1024, 6]]:
			if (m.u16(JoeyMem.pl(0) + 12) | m.u16(JoeyMem.pl(1) + 12)) & pair[0]:
				var p: = local if m.u16(JoeyMem.pl(local) + 12) & pair[0] else 1 - local
				f5b9170(_jq_op(p, pair[1]), 0, 0, 0)
		var result: = m.u8(JoeyMem.TURN) >> 6
		f44b9e0(result)
		if result in [1, 2, 3]:
			f5b9170((m.u32(JoeyMem.MODE) << 15) | 4, result - 1, 0, 0)
	elif phase == 1:
		if m.u16(JoeyMem.QUEUE_COUNT) != 0:
			return 0
		if m.u16(JoeyMem.TURN) & 16 == 0:
			return 1
		f5bd050(61442, m.u8(JoeyMem.TURN) >> 6, 0, 0)
	else:
		return 0
	_js_next_phase()
	return 0


func f5bc580(all_commands: int) -> int:
	while true:
		if f449e20() != 0:
			m.set_u8(10833501, m.u8(10833501) | 2)
			return 0
		var at: = f449df0()
		f5b9370(m.u16(at), m.u16(at + 2), m.u16(at + 4), m.u16(at + 6))
		f449e00()
		if all_commands == 0:
			return 0
	return 0


func f5bc5d0() -> int:
	var at: = 6224788 + m.u8(_JS_PHASE) * 4
	if m.u32(at) == 0:
		return 1
	if _js_table(6224788, m.u8(_JS_PHASE)) != 0:
		m.set_u16(_JS_PHASE, (m.u8(_JS_PHASE) + 1) & 255)
	return 0


func f5bc620() -> int:
	var p: = m.u8(JoeyMem.TURN) & 1
	var mode: = m.u32(JoeyMem.MODE)
	if mode & 384 == 128:
		return (mode >> 9) & 1
	if (m.u8(JoeyMem.TURN) & 16 and m.u8(10846816) & 32) or m.u8(10844148) & 16:
		return 1
	if f5bf9c0() != 0 or f5bc9b0() != 0 or f5ab820() != 0 or f5b8c00() != 0 or f5bbe40() != 0 or f5ba060() != 0:
		return 0
	if f5bc050() != 0:
		return 1
	if ((m.u8(JoeyMem.MODE) >> 1) & 3) & (1 << p):
		f5b7bd0()
	elif m.u8(JoeyMem.TURN) & 16 and p == ( ~ m.u8(JoeyMem.MODE) & 1):
		f5a8e00()
	else:
		f5bc5d0()
	return 0


func f5bc700() -> int:
	var index: = m.u16(10844156) >> 8
	if m.u32(6224816 + index * 4) == 0:
		m.set_u16(JoeyMem.MODE, ((m.u8(JoeyMem.TURN) >> 2) & 48) | (m.u16(JoeyMem.MODE) & 65103))
		return 1
	if m.u8(JoeyMem.TURN) & 16 and f5bd2d0() == 0:
		return 1
	if f40ca70() == 0:
		f5aa490()
	if f40cf20() == 0 and f5b9ca0() == 0 and _js_table(6224816, m.u16(10844156) >> 8) != 0:
		m.set_u16(10844156, m.u16(10844156) + 256)
		m.set_u16(_JS_PHASE, m.u16(_JS_PHASE) & 255)
	f569fc0()
	return 0
