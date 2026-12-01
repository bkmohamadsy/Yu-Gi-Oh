class_name JoeyPortT
extends JoeyPortS



const _JT_B: = 10844224
const _JT_STEP: = 10844156


func f5be070(value: int) -> int:
	return _cdiv(_s32(value * 5 + 4), 10) & 4294967295


func _jt_next() -> void :
	m.set_u8(_JT_STEP, m.u8(_JT_STEP) + 1)


func _jt_step(n: int) -> void :
	m.set_u8(_JT_STEP, n)


func _jt_turn(n: int) -> void :
	m.set_u8(JoeyMem.TURN + 1, n)


func _jt_ai(p: int) -> bool:
	return ((m.u32(JoeyMem.MODE) >> 1 & 3) >> (p & 31) & 1) != 0


func _jt_atk() -> int:
	return m.u32(_JT_B) >> 8 & 7


func _jt_def() -> int:
	return m.u32(_JT_B) >> 11 & 7


func _jt_other() -> int:
	return m.u32(_JT_B) >> 1 & 1


func _jt_pair() -> int:
	return (_jt_def() << 8 | _jt_other()) << 16 | _jt_atk() << 8 | m.u8(_JT_B) & 1


func f5a1200(p: int) -> int:
	var flag: = 32768 if p != 0 else 0
	f5b9170(flag | 50, 1, 0, 0)
	f5b9170(flag | 83, 0, 0, 0)
	return 1


func f5a1240(p: int) -> int:
	m.set_u16(_JT_B, m.u16(_JT_B) ^ ((m.u8(_JT_B) ^ p) & 1))
	var work: = m.u16(_JT_B)
	match m.u8(_JT_STEP):
		0:
			f5798f0(0, 0)
			f5a0d60(10837348, p, 0, 0)
			m.set_u16(_JT_B, m.u16(_JT_B) & 65435)
			if p == (m.u32(JoeyMem.MODE) & 1):
				f5bdbd0(p, 0, 0)
			f5b9170(86, m.u16(JoeyMem.pl(p) + 14), 0, 0)
			_jt_next()
		1:
			if _jt_ai(p):
				if f5b1310(p) == 0:
					_jt_step(0)
					_jt_turn(12)
					return 0
				m.set_u16(_JT_B, (m.u8(10844582) & 112) << 4 | m.u16(_JT_B) & 63719)
				return 1
			if f5a0cd0() != 0:
				return 0
			var input: = _s32(f481a10())
			var action: = 0
			if input >= 1 and f5709d0(p, 582) != 0:
				action = 2
			elif input == 4 or input == 5:
				f44ef40(1)
				m.set_u16(10836148, input - 4)
				_jt_step(10)
				return 0
			if m.u32(10833492) & 258:
				action = f5709d0(p, 582) + 1
			if action == 0:
				return 0
			f5bf800(220 if action == 2 else 221)
			f5bf9a0(3, 2)
			_jt_step(10)
		10:
			var answer: = m.u16(10836148)
			if answer == 2:
				_jt_step(1)
				return 0
			var card: = f5709d0(p, 582)
			var delta: = answer - card
			if delta < -1 or delta > 1:
				return 0
			_jt_step(0)
			m.set_u16(10844160, (m.u16(10844160) | 32768) if delta == 1 else (m.u16(10844160) & 32767))
			_jt_turn(12)
			if delta == 0:
				f5797c0(p, 582, 1)
		_:
			m.set_u32(_JT_B, m.u32(_JT_B) & 4294967143)
			f413af0(work >> 8 & 7)
			return 1
	return 0


func f5a1580(p: int) -> int:
	m.set_u16(_JT_B, m.u16(_JT_B) ^ (((p + 1) * -2 ^ m.u8(_JT_B)) & 2))
	match m.u8(_JT_STEP):
		0:
			if f56bf20(p, _jt_atk()) != 0:
				m.set_u32(_JT_B, m.u32(_JT_B) | 4)
				_jt_step(4)
				return 0
			if f56c460(p, _jt_atk()) == 0:
				var other: = 1 - p
				var n: = _s32(f56dcc0(other, 1058))
				if n > 0:
					f5b9170(_jq_op(other, 30), 1058, 0, 0)
					if f56dcc0(other, 1058) == 1:
						var z: = 0
						while z < 5 and f56d740(other, z, 1058) == 0:
							z += 1
						m.set_u16(_JT_B, (z & 7) << 11 | m.u16(_JT_B) & 51199)
						_jt_step(4)
						return 0
					_jt_step(2)
					return 0
			if f56bfd0(p, _jt_atk()) == 0:
				_jt_step(2)
			elif not _jt_ai(p):
				f5bf800(223)
				f5bf9a0(1, 0)
				_jt_step(1)
			else:
				m.set_u32(_JT_B, m.u32(_JT_B) | 4)
				_jt_step(4)
		1:
			if m.u16(10836148) != 0:
				m.set_u32(_JT_B, m.u32(_JT_B) | 4)
				_jt_step(4)
			else:
				_jt_next()
		2:
			if not _jt_ai(p):
				f413b20()
				_jt_next()
				return 0
			if f5b1320(p, _jt_atk()) == 0:
				f5b9170(_jq_op(p, 53), _jt_atk(), 1, 0)
				_jt_step(0)
				_jt_turn(1)
				return 0
			if m.u16(10844582) & 2:
				m.set_u32(_JT_B, m.u32(_JT_B) | 4)
				_jt_step(4)
				return 0
			m.set_u16(_JT_B, (m.u16(10844582) & 896) << 4 | m.u16(_JT_B) & 51199)
			f5b9170(_jq_op(p, 51), _jt_atk(), _jt_def(), _jt_other() + 1)
			return 1
		3:
			f5929d0()
			if f5aa440(15728640) == 0 or f56bd80(p, _jt_atk(), m.u32(10833988), m.u32(10833996)) == 0 or f5aa480() == 0:
				if m.u32(10833492) & 258:
					f44ef40(2)
					f5bdbd0(p, 0, _jt_atk())
					_jt_step(0)
					_jt_turn(1)
					if m.u32(_JT_B) & 128:
						f5b9170(m.u32(_JT_B) << 15 | 53, _jt_atk(), 1, 0)
				return 0
			m.set_u16(_JT_B, (m.u32(10833996) & 7) << 11 | m.u16(_JT_B) & 51199)
			_jt_next()
		4:
			if m.u32(_JT_B) & 4:
				f5b9170(_jq_op(p, 52), _jt_atk(), 1, 0)
				m.set_u32(_JT_B, m.u32(_JT_B) & 4294963199 | 10240)
			else:
				f5b9170(_jq_op(p, 51), _jt_atk(), _jt_def(), _jt_other() + 1)
			return 1
		_: return 1
	return 0


func f5a1a00(p: int) -> int:
	var entry: = m.u16(JoeyMem.zone(p, _jt_atk()))
	match m.u8(_JT_STEP):
		0:
			if m.u32(_JT_B) & 8:
				return 1
			if f56b730(p, _jt_atk(), 1) == 0:
				f5b9170(_jq_op(p, 53), _jt_atk(), 1, 0)
				_jt_turn(1)
				return 0
			f5a0e30()
			m.set_u32(_JT_B, m.u32(_JT_B) | 8)
			var card: = f4022e0(entry & 4095) & 65535
			if card == 744 or card == 761:
				if not _jt_ai(p):
					f5bf800(224)
					_jt_step(100)
					return 0
				var target: = _s32(f5aed60(p, (_jt_atk() << 8 | p & 255) & 2047, 0))
				if target >= 0:
					f577b30(target & 255, target >> 8 & 255)
					return 1
				f5b9170(m.u32(_JT_B) << 15 | 53, _jt_atk(), 1, 0)
				_jt_step(0)
				_jt_turn(1)
				return 0
			if card == 550:
				f578460(p, 1000)
			elif card in [726, 727, 728, 766]:
				f578460(p, 500)
			elif card == 366:
				if not _jt_ai(p):
					f5bf800(56)
					f5bf9a0(7, 0)
				else:
					m.set_u16(10836148, 0)
				_jt_step(200)
				return 0
		100:
			if f5aa440(15728880) != 0:
				var q: = m.u32(10833988)
				var z: = (m.u32(10833996) + m.u32(10833992)) & 4294967295
				if f56a140(p, q, z) != 0 and (q != p or z != _jt_atk()) and f5aa480() != 0:
					f577b30(q, z)
					_jt_next()
			return 0
		101: return int(f5a0f00() == 0)
		200:
			var result: = f5bddb0(2)
			f5b9170(_jq_op(p, 224), m.u16(10836148), result, _jt_atk())
			if result != m.u16(10836148):
				f578460(p, f5be070(m.u16(JoeyMem.pl(p) + 4)))
	return 1


func f5a1f30(p: int) -> int:
	var other: = _jt_other()
	match m.u8(_JT_STEP):
		0: f5a0e30()
		1:
			if f5699c0(1538) != 0:
				f579790(p, f402460(1538), (JoeyMem.ident(m.u32(JoeyMem.zone(p, _jt_atk()))) & 255) << 8 | 3)
		2:
			var q: = 1 - p
			for z in range(5, 10):
				var a: = JoeyMem.zone(q, z)
				var state: = m.u32(a + 140)
				if f4022e0(m.u16(a) & 4095) == 1099 and (m.u8(a + 6) >> 1 & ~ (state >> 5) & ~ (state >> 1) & 1) != 0 and _s32(f56dc10(p, _jt_atk(), q, z)) < 0:
					f578390(q, m.u16(a) & 4095, z)
					f5747e0(q, z << 8 | q & 255, (_jt_atk() << 8 | p & 255) & 2047, 6)
		3:
			if f5a0f00() != 0:
				return 0
			f5798f0(1, 1)
			if f5699a0(other, 1424) != 0:
				for z in range(5, 10):
					var a: = JoeyMem.zone(other, z)
					var entry: = m.u32(a)
					var state: = m.u32(a + 140)
					if f4022e0(entry & 4095) == 1424 and (m.u8(a + 6) >> 1 & ~ (state >> 5) & ~ (state >> 1) & 1) != 0:
						f5ba490(((z & 31 | other << 15 | 9248) << 16 | entry & 4095) & 4294967295, JoeyMem.ident(entry), _jt_pair())
			f598590(m.u8(JoeyMem.TURN) & 1, 18, _jt_pair())
		_: return int(f5a0f00() == 0)
	_jt_next()
	return 0


func f5a22c0() -> int:
	var work: = m.u32(_JT_B)
	var pair: = _jt_pair()
	var attack: = m.u32(JoeyMem.zone(work & 1, _jt_atk()))
	var other: = _jt_other()
	var defense: = m.u32(JoeyMem.zone(other, _jt_def()))
	match m.u8(_JT_STEP):
		0:
			f5798f0(0, 1)
			f5b9170(m.u32(_JT_B) << 15 | 53, _jt_atk(), 1, 0)
		1:
			m.set_u32(_JT_B, m.u32(_JT_B) & 65535)
			if (work & 4) == 0 and (m.u8(JoeyMem.zone(other, _jt_def()) + 6) & 2) == 0:
				f574f70(other, _jt_def(), 0, 0)
				f578430(_jt_other(), m.u16(JoeyMem.zone(_jt_other(), _jt_def())) & 4095)
				m.set_u32(_JT_B, (m.u16(JoeyMem.zone(_jt_other(), _jt_def())) << 16 | m.u16(_JT_B)) & 268435455)
		2:
			if f56b440(attack & 4095, JoeyMem.ident(attack)) == 0 and f4022e0(attack & 4095) == 1344:
				f5b9170(m.u32(_JT_B) << 15 | 148, _jt_atk(), 0, 0)
			if (m.u32(_JT_B) & 4) == 0 and f56b440(defense & 4095, JoeyMem.ident(m.u32(JoeyMem.zone(_jt_other(), _jt_def())))) == 0 and f4022e0(defense & 4095) == 1201:
				if m.u8(JoeyMem.zone(_jt_other(), _jt_def()) + 6) & 1:
					f5747e0(_jt_other(), m.u16(JoeyMem.zone(_jt_other(), _jt_def())) & 4095, (_jt_def() << 8 | m.u8(_JT_B) >> 1) & 1793, 3)
			if m.u32(_JT_B) & 64:
				return 1
		3:
			if (m.u32(_JT_B) & 4) == 0 and ((other ^ m.u8(_JT_B)) & 1) != 0:
				var card: = f4022e0(m.u16(JoeyMem.zone(other, _jt_def())) & 4095) & 65535
				if card == 1522 or (card in [1243, 735, 1170] and m.u16(_JT_B + 2) != 0):
					var z: = _jt_def()
					var entry: = m.u32(JoeyMem.zone(_jt_other(), z))
					f5ba490((((m.u32(_JT_B) & 65534) << 14 | z | 9760) << 16 | entry & 4095) & 4294967295, JoeyMem.ident(entry), pair)
			f598590(m.u8(JoeyMem.TURN) & 1, 19, pair)
		_: return 1
	_jt_next()
	return 0


func _jt_flags(a: int) -> int:
	var f: = m.u8(a)
	return (((((f >> 7) << 1 | f >> 6 & 1) << 1 | int(m.u32(a + 12) != 0)) << 1 | f >> 4 & 1) << 1 | f >> 5 & 1) & 255


func f5a2740(p: int) -> int:
	match m.u8(_JT_STEP):
		0:
			f5b9170(m.u32(_JT_B) << 15 | 48, m.u16(10844230), m.u16(10844246), 0)
			f5b7c50(1)
			if (m.u32(_JT_B) & 64) == 0:
				var a: = 10844248 if (m.u8(10844244 - p * 16) & 32) == 0 else 10844252
				f598590(m.u8(JoeyMem.TURN) & 1, 13, (m.u32(a - p * 16) << 16 | m.u32(10844232 + p * 16) & 65535) & 4294967295)
		1: f5b8210(1)
		2:
			f5b9170(m.u32(_JT_B) << 15 | 49, mini(m.u32(10844240), 65535), mini(m.u32(10844256), 65535), _jt_flags(10844244) << 8 | _jt_flags(10844228))
		3:
			var player: = m.u32(_JT_B) & 1
			if m.u8(10844228 + player * 16) & 16:
				f5b9170(m.u32(_JT_B) << 15 | 60, _jt_atk(), 0, 0)
			if m.u8(10844244 - player * 16) & 16:
				f5b9170((m.u32(_JT_B) & 65534) << 14 | 60, _jt_def(), 1, 0)
			return 1
		_: return 1
	_jt_next()
	return 0


func f5a2990(p: int) -> int:
	var a: = 10844228 + p * 16
	var b: = 10844244 - p * 16
	var other: = _jt_other()
	match m.u8(_JT_STEP):
		0:
			if (m.u32(_JT_B) & 64) == 0 and (m.u8(b) >> 6 & 1 ^ other) == 1 - p and m.u32(b + 12) != 0:
				var q: = ( - p - 1) & 1
				for i in range(m.u8(JoeyMem.pl(q) + 8)):
					var entry: = m.u32(JoeyMem.pl(q) + 1748 + i * 4)
					if f4022e0(entry & 4095) == 57 or f4022e0(entry & 4095) == 1901:
						var local: = m.local(20)
						m.set_u16(local, entry & 4095)
						m.set_u16(local + 2, q | 854)
						m.set_u16(local + 4, JoeyMem.ident(entry) * 32)
						if f57eac0(local, 0) != 0:
							_jt_step(10)
							return 0
		1:
			f579810()
			f578540(m.u8(a) >> 6 & 1 ^ p, m.u32(a + 12), b, a)
			f578540(m.u8(b) >> 6 & 1 ^ other, m.u32(b + 12), a, b)
			f579890()
		2: f59d090()
		10: f5bcf40(other, 57)
		11:
			if m.u16(10844194) != 0:
				for i in range(m.u8(JoeyMem.pl(other) + 8)):
					var entry: = m.u32(JoeyMem.pl(other) + 1748 + i * 4)
					var index: = entry & 4095
					if f4022e0(index) == 57 or f4022e0(index) == 1901:
						f5783c0(other, 11, index, JoeyMem.ident(entry))
						m.set_u32(b + 12, 0)
						f5b9170(_jq_op(other, 234), 0, 0, 0)
						f575a10(other, i)
						f59d040(other)
						break
			_jt_step(1)
			return 0
		_: return 1
	_jt_next()
	return 0


func f5a1e50(p: int) -> int:
	var other: = _jt_other()
	if m.u32(_JT_B) & 16:
		return 1
	m.set_u32(_JT_B, m.u32(_JT_B) | 16)
	if f56c460(p, _jt_atk()) == 0:
		var n: = _s32(f5699a0(other, 1063))
		if n > 0:
			f5b9170(_jq_op(other, 30), 1063, 0, 0)
			f578bb0(p, n, 1)
		n = _s32(f5699c0(1066))
		if n > 0:
			f5b9170(_jq_op(p, 30), 1066, 1, 0)
			f578460(p, n * 500)
	return 1


func f5a0e30() -> int:
	var n: = 0
	for z in range(5):
		if f56bd80(m.u32(_JT_B) & 1, _jt_atk(), _jt_other(), z) != 0:
			n += 1
	var count: = f569d50(_jt_other())
	m.set_u16(10844548, n << 8 | count & 255)
	m.set_u16(10844550, JoeyMem.ident(m.u32(JoeyMem.zone(m.u32(_JT_B) & 1, _jt_atk()))))
	m.set_u16(10844552, JoeyMem.ident(m.u32(JoeyMem.zone(_jt_other(), _jt_def()))))
	return 0


func _jt_cancel() -> int:
	m.set_u32(_JT_B, m.u32(_JT_B) & 4294967291)
	m.set_u16(_JT_STEP, m.u16(_JT_STEP) & 65280)
	_jt_turn(1)
	return 1


func _jt_replay() -> int:
	var work: = m.u32(_JT_B)
	m.set_u16(_JT_STEP, m.u16(_JT_STEP) & 65280)
	m.set_u32(_JT_B, work & 4294967291 | 128)
	_jt_turn(2)
	f413af0(work >> 8 & 7)
	f579990(m.u32(_JT_B) & 1, _jt_atk(), 17, 1)
	return 1


func f5a0f00() -> int:
	var p: = m.u32(_JT_B) & 1
	if m.u32(10844548) >> 16 != JoeyMem.ident(m.u32(JoeyMem.zone(p, _jt_atk()))):
		return _jt_cancel()
	if f56b730(p, _jt_atk(), 0) == 0:
		f5b9170(m.u32(_JT_B) << 15 | 53, _jt_atk(), 1, 0)
		return _jt_cancel()
	var n: = 0
	for z in range(5):
		if f56bd80(p, _jt_atk(), _jt_other(), z) != 0:
			n += 1
	var count: = f569d50(_jt_other())
	var old: = m.u32(10844548)
	if (m.u32(_JT_B) & 4) == 0:
		var other: = _jt_other()
		var target: = _jt_def()
		var entry: = m.u32(JoeyMem.zone(other, target))
		if (entry & 4095) == 0 or m.u16(10844552) != JoeyMem.ident(entry):
			return _jt_replay()
		if f56d740(other, target, 1058) == 0:
			for z in range(5):
				if z != _jt_def() and (m.u32(JoeyMem.zone(_jt_other(), z)) & 4095) != 0 and f56d740(_jt_other(), z, 1058) != 0:
					return _jt_replay()
	elif _s32(f569d50(_jt_other())) > 0 and f56bf20(m.u32(_JT_B) & 1, _jt_atk()) == 0 and f56bfd0(m.u32(_JT_B) & 1, _jt_atk()) == 0:
		return _jt_replay()
	if n == (old >> 8 & 255) and count == (old & 255):
		return 0
	return _jt_replay()


func f5a2d60(p: int) -> int:
	if m.u32(_JT_B) & 4:
		return 1
	var a: = 10844228 + p * 16
	var b: = 10844244 - p * 16
	var other: = _jt_other()
	if f56b440(m.u16(a + 2), m.u16(a) >> 8) == 0:
		var card: = f4022e0(m.u16(a + 2)) & 65535
		if card == 398 or card == 392:
			f578390(p, m.u16(a + 2), _jt_atk())
			f5b9170(_jq_op(other, 151), _jt_def(), 5, 0)
		elif card == 255:
			f5ba490((((m.u32(_JT_B) & 1792 | p << 23 | 2629632) << 8) | m.u16(a + 2)) & 4294967295, m.u8(a + 1), 0)
		elif card == 1523 and (m.u16(b) & 16) != 0 and (m.u32(JoeyMem.zone(p, _jt_atk())) & 4095) != 0:
			f578390(p, m.u16(a + 2), _jt_atk())
			f5747e0(p, f402460(1523), (_jt_atk() << 8 | p & 255) & 2047, 11)
	if f56b440(m.u16(b + 2), m.u16(b) >> 8) != 0:
		return 1
	var packed: = (((m.u32(_JT_B) & 14336 | other << 26 | 21037056) << 5) | m.u16(b + 2)) & 4294967295
	var card: = f4022e0(m.u16(b + 2)) & 65535
	if card == 609:
		if (f56f6d0(p, _jt_atk()) & 65535) != 2:
			f578390(other, m.u16(b + 2), _jt_def())
			f5747e0(m.u32(_JT_B) & 1, m.u16(b + 2), m.u32(_JT_B) & 1793, 35)
	elif card == 255 or card == 1049:
		f5ba490(packed, m.u8(b + 1), 0)
	elif card == 393:
		if (f56f6d0(p, _jt_atk()) & 65535) != 7:
			f578390(other, m.u16(b + 2), _jt_def())
			f5b9170(_jq_op(p, 151), _jt_atk(), 3, 0)
	elif card == 1523 and (m.u8(a) & 16) != 0 and (m.u32(JoeyMem.zone(other, _jt_def())) & 4095) != 0:
		f578390(other, m.u16(b + 2), _jt_def())
		f5747e0(other, f402460(1523), (_jt_def() << 8 | other) & 2047, 11)
	if m.u16(_JT_B + 2) != 0 and f567620(m.u16(_JT_B + 2), 1) != 0:
		var ident: = m.u8(b + 1)
		var arg: = ((m.u8(b) & 46 | other) << 8 | ident | 16384 | p & 49152) & 65535
		if f57ee80(packed, ident, arg) != 0:
			f5b9170(_jq_op(other, 173), f4022e0(m.u16(_JT_B + 2)), 1, 0)
			f5ba490(packed, m.u8(b + 1), arg)
	return 1


func f5a3a10(p: int) -> int:
	var other: = _jt_other()
	if f56db30(other, _jt_def(), 1201) != 0:
		f574900(other, _jt_def(), 1201, 0)
		if m.u8(JoeyMem.zone(other, _jt_def()) + 6) & 1:
			f578390(other, m.u16(10844246 - p * 16), _jt_def())
			f575190(other, _jt_def(), 0, 0, 0)
	f5798f0(0, 0)
	m.set_u16(_JT_STEP, m.u16(_JT_STEP) & 65280)
	_jt_turn(1)
	return 0


func f5a4010(p: int) -> int:
	for q in range(2):
		for z in range(5, 10):
			if f4022e0(m.u16(JoeyMem.zone(q, z)) & 4095) == 1424:
				f574b50(q, z)
	f579930(p, 18, 1)
	return 1


func f5a4090(p: int) -> int:
	var target: = m.u32(6224488 + (m.u16(JoeyMem.TURN) >> 8) * 4)
	if target == 0:
		return 1

	var result: = f5a22c0() if target == 5907136 else int(callv("f%06x" % target, [p]))
	if result != 0:
		m.set_u16(_JT_STEP, m.u16(_JT_STEP) & 65280)
		m.set_u16(JoeyMem.TURN, ((m.u16(JoeyMem.TURN) & 65280) + 256) ^ m.u16(JoeyMem.TURN) & 255)
	return 0


func f5a3af0(p: int) -> int:
	var phase: = m.u8(_JT_STEP)
	match phase:
		0: f598590(m.u8(JoeyMem.TURN) & 1, 22, 0)
		1:
			for order in range(2):
				var q: = (m.u8(JoeyMem.TURN) & 1) ^ order
				for z in range(5):
					var a: = JoeyMem.zone(q, z)
					var entry: = m.u16(a)
					if f569790(q, z, 1344) != 0 and (m.u16(a + 6) & 513) == 0:
						f578390(q, entry & 4095, z)
						f575190(q, z, 0, 0, 0)
						f574900(q, z, 1344, 1)
						f5747e0(q, entry & 4095, z << 8 | q & 255, 44)
		2:
			for order in range(2):
				var q: = (m.u8(JoeyMem.TURN) & 1) ^ order
				for z in range(5):
					if f56db30(q, z, 1182) != 0:
						f578400(q, f402460(1182))
						f577840(q, z, 1, f402460(1182) & 65535)
		3:
			for q in range(2):
				for z in range(5):
					var a: = JoeyMem.zone(q, z)
					var entry: = m.u16(a)
					if f4022e0(entry & 4095) == 1327 and (m.u8(a + 6) & 2) != 0:
						var link: = _s32(f56da10(q, z, 1327))
						if link >= 0:
							var ref: = m.u16(a + 76 + link * 2)
							var ident: = ref >> 8
							var owner: = ref >> 4 & 15
							var free: = _s32(f56a400(owner))
							var card: = f5687d0(ident)
							if free >= 0 and (card >> 8 & 255) == 14:
								f578390(q, entry & 4095, z)
								f576110(card & 255, 14, ident, owner, free, 1, 0)
								f5749b0(owner, (free & 255) << 8 | owner & 255, z << 8 | q, 4)
								f574900(q, z, 1327, 0)
								return 0
		4:
			for q in range(2):
				if f5709d0(q, 1340) != 0:
					var card: = f402460(1340)
					if f5ba490(card & 65535 | q << 31 | 6225920, 0, 0) != 0:
						return 0
					f5797c0(q, 1340, 0)
					return 0
		5:
			for order in range(2):
				var q: = (m.u8(JoeyMem.TURN) & 1) ^ order
				for z in range(5):
					if m.u32(JoeyMem.zone(q, z)) & 4095:
						f574900(q, z, 990, 1)
		6:
			var mask: = 0
			for order in range(2):
				var q: = (m.u8(JoeyMem.TURN) & 1) ^ order
				for z in range(5):
					if (m.u32(JoeyMem.zone(q, z)) & 4095) != 0 and f56db30(q, z, 945) != 0:
						mask |= 1 << ((q << 4) + z & 31)
			f5777f0(1 - p, 0, mask)
		_:
			f5797c0(p, 1538, 1)
			if f5709d0(p, 582) != 0:
				f5797c0(p, 582, 1)
				m.set_u16(JoeyMem.TURN, m.u16(JoeyMem.TURN) & 255)
				_jt_step(0)
				return 0
			return 1
	_jt_next()
	return 0


func f5a31a0(p: int) -> int:
	var a: = 10844228 + p * 16
	var b: = 10844244 - p * 16
	var fa: = m.u16(a)
	var fb: = m.u16(b)
	var other: = _jt_other()
	var za: = fa >> 1 & 7
	var zb: = fb >> 1 & 7
	var src: = JoeyMem.zone(p, za) if (fa & 16) == 0 else 10844260
	var dst: = JoeyMem.zone(other, zb) if (fb & 16) == 0 else 10844404
	var dead_a: = (fa & 16) != 0 and (m.u32(10844260) & 4095) != 0
	var dead_b: = (fb & 16) != 0 and (m.u32(10844404) & 4095) != 0
	var valid_a: = JoeyMem.ident(m.u32(JoeyMem.zone(p, za))) == fa >> 8
	var valid_b: = JoeyMem.ident(m.u32(JoeyMem.zone(other, zb))) == fb >> 8
	if m.u32(_JT_B) & 4:
		return 1
	match m.u8(_JT_STEP):
		0:
			if dead_a:
				if f56b440(m.u16(a + 2), fa >> 8) == 0:
					var card: = f4022e0(m.u16(a + 2)) & 65535
					if card > 1253 and card < 1257 and valid_b:
						f578390(p, m.u16(a + 2), _jt_atk())
						f5747e0(p, m.u16(a + 2), (_jt_def() << 8 | other) & 2047, 11)
				if f56b440(m.u16(b + 2), m.u16(b) >> 8) == 0:
					var card: = f4022e0(m.u16(b + 2)) & 65535
					if card == 761 and valid_b:
						f5747e0(other, m.u16(b + 2), (_jt_def() << 8 | other) & 2047, 3)
					elif card == 1327 and valid_b and f402690(m.u16(a + 2)) != 0:
						f5747e0(other, f402460(1327), (_jt_def() << 8 | other) & 2047, m.u8(a + 1) << 8 | (other << 4) | 11)
					elif card == 1340:
						f579790(other, f402460(1340), (JoeyMem.ident(m.u32(src)) & 255) << 8 | 3)
			if dead_b:
				if f56b440(m.u16(b + 2), m.u16(b) >> 8) == 0:
					var card: = f4022e0(m.u16(b + 2)) & 65535
					if card > 1253 and card < 1257 and valid_a:
						f578390(other, m.u16(b + 2), _jt_def())
						f5747e0(other, m.u16(b + 2), (_jt_atk() << 8 | p & 255) & 2047, 11)
				if f56b440(m.u16(a + 2), m.u16(a) >> 8) == 0:
					var card: = f4022e0(m.u16(a + 2)) & 65535
					if card == 761 and valid_a:
						f5747e0(p, m.u16(a + 2), (_jt_atk() << 8 | p & 255) & 2047, 3)
					elif card == 1327 and valid_a and f402690(m.u16(b + 2)) != 0:
						var arg: = m.u8(b + 1) << 8 | (p << 4) | 11
						f5747e0(p, f402460(1327), (_jt_atk() << 8 | p & 255) & 2047, arg)
					elif card == 1340:
						f579790(p, f402460(1340), (JoeyMem.ident(m.u32(dst)) & 255) << 8 | 3)
		1:
			f579810()
			fa = m.u16(a)
			if fa & 16:
				var card: = f4022e0(m.u16(a + 2)) & 65535
				var kind: = 15 if (card >= 1920 and card <= 1923) or _s32(f5699c0(1107)) > 0 else 14
				f577cf0(p & 1, fa >> 1 & 7, src, int(p != other), (kind << 18 | (other << 9 | fa & 46 | p & 1 | 448) << 8 | fa >> 8) & 4294967295)
			fb = m.u16(b)
			if fb & 16:
				var card: = f4022e0(m.u16(b + 2)) & 65535
				var kind: = 15 if (card >= 1920 and card <= 1923) or _s32(f5699c0(1107)) > 0 else 14
				f577cf0(other, fb >> 1 & 7, dst, int(p != other), (kind << 18 | (fb & 46 | (p & 1) << 9 | other | 448) << 8 | fb >> 8) & 4294967295)
			if f56db30(p, _jt_atk(), 730) != 0 and (f56d560(p, _jt_atk()) & 65535) != 65535:
				f574eb0(p, _jt_atk())
			if f56db30(other, _jt_def(), 730) != 0 and (f56d560(other, _jt_def()) & 65535) != 65535:
				f574eb0(other, _jt_def())
			if f56db30(other, _jt_def(), 1535) != 0 and valid_a:
				f578400(other, f402460(1535))
				f577840(p, _jt_atk(), 1, f402460(1535) & 65535)
			if f56db30(other, _jt_def(), 409) != 0 and valid_b:
				f578390(p, m.u16(a + 2), _jt_atk())
				f577840(other, _jt_def(), 1, m.u16(a + 2))
			f579890()
		_: return 1
	_jt_next()
	return 0


func _jt_half_n(value: int, n: int) -> int:
	while _s32(n) > 0:
		value = f5be050(value)
		n -= 1
	return _s32(value)


func f5b7c50(announce: int) -> int:
	var attacker: = m.u32(_JT_B) & 1
	var defender: = _jt_other()
	var stats: = m.local(24)
	for q in range(2):
		var p: = attacker if q == attacker else defender
		var z: = _jt_atk() if q == attacker else _jt_def()
		var a: = 10844228 + q * 16
		var zone: = JoeyMem.zone(p, z)
		var entry: = m.u32(zone)
		m.set_u16(a, (((m.u8(zone + 6) & 1) << 4 | z) << 1 | p) ^ JoeyMem.ident(entry) * 256)
		m.set_u16(a + 2, m.u16(zone) & 4095)
		m.set_u32(a + 4, 0)
		m.set_u32(a + 8, 0)
		m.set_u32(a + 12, 0)
		f56dd30(p, z, stats + q * 12)
	var a: = 10844228 + attacker * 16
	var b: = 10844244 - attacker * 16
	if m.u32(_JT_B) & 4:
		m.set_u16(b + 2, 0)
		m.set_u32(b + 4, 0)
		m.set_u32(b + 8, 0)
	else:
		if f56b440(m.u16(a + 2), m.u16(a) >> 8) == 0:
			var halves: = f56d740(attacker, _jt_atk(), 1099)
			var card: = f4022e0(m.u16(a + 2)) & 65535
			if card == 477 and (f56f9e0(defender, _jt_def()) & 65535) == 6:
				var value: = _jt_half_n(-1000 if m.u32(10844140) & 1048576 else 1000, halves)
				m.set_u32(stats + attacker * 12 + 4, m.u32(stats + attacker * 12 + 4) + value)
				if announce != 0:
					f578390(attacker, m.u16(a + 2), _jt_atk())
			elif card == 1253 and (f56f6d0(defender, _jt_def()) & 65535) == 15:
				var value: = _jt_half_n(-2000 if m.u32(10844140) & 1048576 else 2000, halves)
				m.set_u32(stats + attacker * 12 + 4, m.u32(stats + attacker * 12 + 4) + value)
				m.set_u32(stats + attacker * 12 + 8, m.u32(stats + attacker * 12 + 8) + value)
				if announce != 0:
					f578390(attacker, m.u16(a + 2), _jt_atk())
		if f56b440(m.u16(b + 2), m.u16(b) >> 8) == 0:
			var halves: = f56d740(defender, _jt_def(), 1099)
			var card: = f4022e0(m.u16(b + 2)) & 65535
			if card == 287 and (f56f9e0(attacker, _jt_atk()) & 65535) == 1:
				m.set_u32(stats + defender * 12 + 8, f5be050(m.u32(stats + defender * 12 + 8)))
				if announce != 0:
					f578390(defender, m.u16(b + 2), _jt_def())
			elif card == 1253 and (f56f6d0(attacker, _jt_atk()) & 65535) == 15:
				var value: = _jt_half_n(-2000 if m.u32(10844140) & 1048576 else 2000, halves)
				m.set_u32(stats + defender * 12 + 4, m.u32(stats + defender * 12 + 4) + value)
				m.set_u32(stats + defender * 12 + 8, m.u32(stats + defender * 12 + 8) + value)
				if announce != 0:
					f578390(defender, m.u16(b + 2), _jt_def())
		var halves: = f56d740(attacker, _jt_atk(), 1099)
		var equips: = f56d790(attacker, _jt_atk(), 657)
		var value: = _jt_half_n((equips * f5be050(m.u32(stats + defender * 12 + 4))) & 4294967295, halves)
		m.set_u32(stats + attacker * 12 + 4, m.u32(stats + attacker * 12 + 4) + value)
		if announce != 0:
			var i: = 0
			while i < m.u16(JoeyMem.zone(attacker, _jt_atk()) + 10):
				var zone: = JoeyMem.zone(attacker, _jt_atk())
				var ref: = m.u16(zone + 12 + i * 2)
				if (m.u16(zone + 76 + i * 2) & 15) == 1 and f569790(ref & 255, ref >> 8, 657) != 0:
					f578390(ref & 255, m.u16(JoeyMem.zone(ref & 255, ref >> 8)) & 4095, ref >> 8)
				i += 1
	for q in range(2):
		m.set_u32(10844232 + q * 16, maxi(_s32(m.u32(stats + q * 12 + 4)), 0))
		m.set_u32(10844236 + q * 16, maxi(_s32(m.u32(stats + q * 12 + 8)), 0))
	return 0


func _jt_survive(a: int, p: int, z: int, opponent: int, opposite_record: int, announce: int, attacking: bool) -> void :
	var card: = f4022e0(m.u16(a + 2)) & 65535
	if card == 1231:
		if (m.u8(JoeyMem.TURN) & 1) == p and (m.u8(JoeyMem.TURN) & 14) == 6:
			m.set_u16(a, m.u16(a) & 65519)
			if (m.u8(a) & 192) == 0:
				m.set_u32(a + 12, 0)
			if attacking and announce != 0:
				f578390(p, m.u16(a + 2), _jt_atk())
				f5747e0(p, m.u16(a + 2), (_jt_def() << 8 | opponent) & 2047, 12)
	elif attacking and card == 409:
		if (f56f9e0(opponent, _jt_def()) & 65535) == 2 and announce != 0:
			f5747e0(opponent, m.u16(a + 2), _jt_def() << 8 | opponent, 3)
	elif card == 1251:
		if m.u32(opposite_record + 4) > 1899:
			m.set_u16(a, m.u16(a) & 65519)
	elif card == 730 or card == 1334:
		if (m.u16(a) & 16) != 0 and (f56d560(p, z) & 65535) != 65535:
			m.set_u16(a, m.u16(a) & 65519)
			if announce != 0:
				f5747e0(p, f402460(730), (z << 8 | p) & 2047, 3)


func f5b8210(announce: int) -> int:
	var attacker: = m.u32(_JT_B) & 1
	var defender: = _jt_other()
	var a: = 10844228 + attacker * 16
	var b: = 10844244 - attacker * 16
	var blocked_a: = f56b440(m.u16(a + 2), m.u16(a) >> 8)
	var blocked_b: = 0
	if (m.u32(_JT_B) & 4) == 0:
		blocked_b = f56b440(m.u16(b + 2), m.u16(b) >> 8)
	if m.u32(_JT_B) & 32:
		m.set_u32(a + 4, 0)
	for record in [10844228, 10844244]:
		m.set_u16(record, m.u16(record) & 65327)
		m.set_u32(record + 12, 0)
	var attack: = _s32(m.u32(a + 4))
	if (m.u32(_JT_B) & 4) == 0:
		var in_defense: = (m.u16(b) & 32) != 0
		var defense: = _s32(m.u32(b + 8 if in_defense else b + 4))
		if attack == defense:
			if not in_defense and attack > 0:
				m.set_u16(a, m.u16(a) | 16)
				m.set_u16(b, m.u16(b) | 16)
		elif defense < attack:
			var damage: = attack - defense
			if not in_defense:
				m.set_u8(b, m.u8(b) | 16)
				m.set_u32(b + 12, damage)
			else:
				if (blocked_a == 0 and f4022e0(m.u16(a + 2)) == 1341) or f56d8d0(attacker, _jt_atk(), 1313, attacker) != 0 or f56d8d0(attacker, _jt_atk(), 1540, attacker) != 0:
					m.set_u32(b + 12, damage)
					m.set_u16(b, int(attacker == defender) << 6 | m.u16(b) & 65471)
				if f56d8d0(attacker, _jt_atk(), 1313, 1 - attacker) != 0 or f56d8d0(attacker, _jt_atk(), 1540, 1 - attacker) != 0:
					m.set_u8(a, m.u8(a) | 128)
					m.set_u32(a + 12, damage)
				m.set_u8(b, m.u8(b) | 16)
		else:
			m.set_u32(a + 12, defense - attack)
			if not in_defense:
				m.set_u16(a, m.u16(a) | 16)
	else:
		m.set_u32(b + 12, attack)
	m.set_u32(a + 12, mini(m.u32(a + 12), 65535))
	m.set_u32(b + 12, mini(m.u32(b + 12), 65535))
	if attacker != defender:
		if m.u32(10839088 + defender * 3396) & 4194304:
			m.set_u16(b, m.u16(b) & 65519)
			m.set_u32(b + 12, 0)
		if m.u32(10839088 + attacker * 3396) & 4194304:
			m.set_u16(a, m.u16(a) & 65519)
			m.set_u32(a + 12, 0)
	if f56b220(333) != 0:
		if m.u32(b + 12) != 0 and _s32(f5699a0(m.u8(b) >> 6 & 1 ^ defender, 1423)) > 0:
			m.set_u32(b + 12, 0)
		if m.u32(a + 12) != 0 and _s32(f5699a0(m.u8(a) >> 6 & 1 ^ attacker, 1423)) > 0:
			m.set_u32(a + 12, 0)
	if m.u32(_JT_B) & 4:
		return 0
	if blocked_a == 0:
		_jt_survive(a, attacker, _jt_atk(), defender, b, announce, true)
	if blocked_b == 0:
		_jt_survive(b, defender, _jt_def(), attacker, a, announce, false)
	if announce != 0:
		if f56d790(attacker, _jt_atk(), 1182) != 0 and (f56f6d0(defender, _jt_def()) & 65535) == 1:
			f5747e0(defender, f402460(1182), (_jt_def() << 8 | defender) & 2047, 3)
		if f56d790(defender, _jt_def(), 1182) != 0 and (f56f6d0(attacker, _jt_atk()) & 65535) == 1:
			f5747e0(attacker, f402460(1182), (_jt_atk() << 8 | attacker) & 2047, 3)
	return 0
