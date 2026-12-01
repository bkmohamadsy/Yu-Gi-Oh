class_name JoeyPortZ
extends JoeyPortY




func _jz_pos() -> int:
	return m.u32(_JS_WORK) >> 8 & 127


func _jz_shift(delta: int) -> void :
	var w: = m.u32(_JS_WORK)
	m.set_u32(_JS_WORK, w ^ (((w & 65280) + delta ^ w) & 32512))


func _jz_prompt(index: int, message: int = 250, size: int = 256) -> void :
	var buffer: = m.local(size)
	f5bdf40(buffer, message, f402290(index))
	f5bf800(buffer)
	f5bf9a0(1, 0)


func f5a4c00(p: int) -> int:
	if f5709d0(p, 1421) != 0:
		f5ba490(f402460(1421) & 65535 | p << 31 | 139329536, 0, 0)
		f5797c0(p, 1421, 0)
		return 0
	return 1


func f5a4f00(p: int) -> int:
	var pos: = _jz_pos()
	var count: = _s32(m.u32(6224484))
	if count <= pos:
		var card: = m.u16(6224452 + (pos - count) * 6)
		if m.u16(10836148) == 0:
			f5797c0(p, card, 0)
			_jz_shift(256)
		else:
			f5ba490(f402460(card) & 65535 | p << 31 | 140443648, 0, 0)
		_jz_shift( - (count << 8))
		return int(count <= _jz_pos())
	while true:
		var index: = f402460(m.u16(6224452 + pos * 6)) & 65535
		if f57ee80(index | p << 31 | 140443648, 0, 0) != 0:
			if _jt_ai(p) or m.s16(6224456 + pos * 6) == 0:
				m.set_u16(10836148, 1)
			else:
				_jz_prompt(index)
			_jz_shift(count << 8)
			return 0
		_jz_shift(256)
		pos = _jz_pos()
		if pos >= count:
			return 1
	return 1


func f5a4560(p: int) -> int:
	if _jz_pos() == 0 and f5699c0(1322) != 0:
		var mask: = 0
		for q in range(2):
			for z in range(5):
				var a: = JoeyMem.zone(q, z)
				var entry: = m.u16(a) & 4095
				if entry != 0 and (m.u8(a + 6) & 2) != 0 and (f4026c0(entry) & 65535) < 4 and (m.u32(a + 140) & 65536) != 0:
					mask |= 1 << ((q << 4) + z & 31)
		if mask != 0:
			var owner: = 1 - p if f5699a0(1 - p, 1322) != 0 else p
			f5b9170(_jq_op(owner, 30), 1322, 1, 0)
			f5777f0(owner, f402460(1322) & 65535, mask)
			_jz_shift(256)
			return 0
	return 1


func f5a4e00(p: int) -> int:
	while _jz_pos() < 2:
		var q: = _jz_pos() ^ p
		var link: = _s32(f56da10(q, 11, 1514))
		if link >= 0:
			var ident: = m.u8(10839025 + link * 2 + (q & 1) * 3396)
			if (f5687d0(ident) >> 8 & 255) == 14:
				f5ba490(f402460(1514) & 65535 | q << 31 | 139329536, ident, 0)
			f5797c0(q, 1514, 0)
			return 0
		_jz_shift(256)
	return 1


func f5a4c60(p: int) -> int:
	while _jz_pos() < 2:
		var q: = _jz_pos() ^ p
		if f5709d0(q, 1091) != 0:
			for i in range(m.u8(JoeyMem.pl(q) + 8) - 1, -1, -1):
				var entry: = m.u32(JoeyMem.pl(q) + 1748 + i * 4)
				if f570c70(q, JoeyMem.ident(entry)) != 0:
					f578400(q, f402460(1091))
					f575970(q, i, 0)
			for z in range(5, 11):
				var a: = JoeyMem.zone(q, z)
				var entry: = m.u32(a)
				if (entry & 4095) != 0 and (m.u8(a + 6) & 2) == 0 and f570c70(q, JoeyMem.ident(entry)) != 0:
					f578400(q, f402460(1091))
					f577bf0(q, z, 0, f402460(1091) & 65535)
			_jz_shift(256)
			return 0
		_jz_shift(256)
	return 1


func f5a5ea0(p: int) -> int:
	if f5709d0(p, 1319) != 0:
		var i: = 0
		var q: = p & 1
		while i < m.u16(10838958 + q * 3396):
			var a: = 10839024 + q * 3396 + i * 2
			if (m.u8(a) & 15) == 3 and f4022e0(m.u16(a - 64)) == 1319:
				var ident: = m.u8(a + 1)
				var ref: = f5687d0(ident)
				if (ref >> 8 & 255) == 15 and m.u8(10840552 + (ref >> 16) * 2 + (ref & 1) * 3396) == 64:
					var flags: = m.u8(10840553 + (ref >> 16) * 2 + (ref & 1) * 3396)
					q = flags
					var z: = flags >> 4
					f578400(p, f402460(1319))
					f576110(ref & 255, 15, ident, flags & 1, z, flags >> 1 & 1, flags >> 2 & 1)
					if (flags & 1) != (ref & 255):
						f5b9170(_jq_op(flags & 1, 14), z, 0, 0)
					f5b9170(_jq_op(flags & 1, 14), z, 17, 0)
					return 0
			i += 1
	return 1


func f5a7440(p: int) -> int:
	if f5709d0(p, 964) != 0:
		var q: = p & 1
		var i: = 0
		while i < m.u16(10838958 + q * 3396):
			var a: = 10839024 + q * 3396 + i * 2
			if (m.u8(a) & 15) == 3 and f4022e0(m.u16(a - 64)) == 964 and (m.u8(a) >> 4) == 0:
				var ident: = m.u8(a + 1)
				var ref: = f5687d0(ident) & 65535
				if (ref >> 8 & 255) == 15:
					f578400(p, f402460(964))
					f5b9170(142, (ident << 8 | ref & 255) & 65281 | 30, (m.u8(JoeyMem.pl(p) + 8) << 8 | p & 255) & 65281 | 22, 0)
			i += 1
	return 1


func f5a6530(p: int) -> int:
	if f56cbd0(p, 1446) != 0:
		var i: = 0
		while i < m.u8(JoeyMem.pl(p) + 10):
			var entry: = m.u32(JoeyMem.pl(p) + 2448 + i * 4)
			if f4022e0(entry & 4095) == 1446 and f56b440(entry & 4095, JoeyMem.ident(entry)) == 0:
				f5783c0(p, 14, f402460(1446), JoeyMem.ident(m.u32(JoeyMem.pl(p) + 2448 + i * 4)))
				f5787f0(p, 200)
			i += 1
	return 1


func _jz_optional_monster(p: int, card: int, tail_result: bool) -> int:
	if _jt_ai(p):
		return 1
	if _jz_pos() <= 4:
		while _jz_pos() <= 4:
			var z: = _jz_pos()
			var entry: = m.u32(JoeyMem.zone(p, z))
			if f4022e0(entry & 4095) == card and f57ec70(p, z, entry & 4095) != 0:
				_jz_prompt(m.u16(JoeyMem.zone(p, z)) & 4095)
				_jz_shift(1280)
				return 0
			_jz_shift(256)
		return 1
	var z: = _jz_pos() - 5
	if m.u16(10836148) != 0:
		var entry: = m.u32(JoeyMem.zone(p, z))
		f5ba860((((p << 15 | z & 31 | 32) << 16) | entry & 4095) & 4294967295, JoeyMem.ident(entry))
	_jz_shift(-769)
	return int(_jz_pos() > 4) if tail_result else 0


func f5a7c50(p: int) -> int:
	return _jz_optional_monster(p, 579, true)


func f5a7e50(p: int) -> int:
	return _jz_optional_monster(p, 416, false)


func f5a5ce0(p: int) -> int:
	var count: = f569d90(1, 1, 0)
	count += f569d90(0, 1, 0)
	if (count & 4294967295) != 0:
		while _jz_pos() < 5:
			var z: = _jz_pos() + 5
			var entry: = m.u32(JoeyMem.zone(p, z))
			if f569790(p, z, 1536) != 0:
				var roll: = f5bddb0(6)
				f578390(p, entry & 4095, z)
				f5b9170(_jq_op(p, 228), roll + 1, z, 0)
				var mask: = 0
				for q in range(2):
					for target in range(5):
						var a: = JoeyMem.zone(q, target)
						var index: = m.u16(a) & 4095
						if index != 0 and (m.u8(a + 6) & 2) != 0 and mini(f4026c0(index) & 65535, 6) == roll + 1:
							mask |= 1 << ((q << 4) + target & 31)
				f5777f0(p, entry & 4095, mask)
			_jz_shift(256)
	return 1


func f5a7100(p: int) -> int:
	var pos: = _jz_pos()
	if pos == 0 or (pos == 1 and m.u16(10836148) != 0):
		for i in range(m.u8(JoeyMem.pl(p) + 10) - 1, -1, -1):
			var a: = JoeyMem.pl(p) + 2448 + i * 4
			var entry: = m.u32(a)
			if f4022e0(entry & 4095) == 474 and f56b440(entry & 4095, JoeyMem.ident(entry)) == 0:
				if pos == 0:
					if not _jt_ai(p):
						_jz_prompt(f402460(474), 208, 128)
					else:
						m.set_u16(10836148, 1)
					_jz_shift(256)
				else:
					f5783c0(p, 14, m.u16(a) & 4095, JoeyMem.ident(m.u32(a)))
					f575c40(p, a)
					_jz_shift(-1)
				return 0
	return 1


func f5a7350(p: int) -> int:
	var link: = _s32(f5709f0(p, 1405))
	if link >= 0:
		var ref: = m.u16(10839024 + link * 2 + (p & 1) * 3396)
		if (ref & 255) >> 4 == 0:
			var ident: = ref >> 8
			f5797c0(p, 1405, 0)
			if f570b40(p) != 0 and f56a000(p) != 0 and _s32(f568ad0(p, ident)) >= 0:
				f5783c0(p, 14, f402460(1405), ident)
				var i: = _s32(f568ad0(p, ident))
				f5ada20(p, JoeyMem.pl(p) + 2448 + i * 4, 1, 1, 32, 14, p)
			return 0
	return 1


func f5a7550(p: int) -> int:
	var other: = 1 - p
	var initial: = m.u32(_JS_WORK) >> 8
	var pos: = initial & 127
	if pos == 0:
		m.set_u32(_JS_WORK, m.u32(_JS_WORK) & 4294936063 | 1280)
		while true:
			pos = _jz_pos()
			var entry: = m.u32(JoeyMem.zone(other, pos))
			if f4022e0(entry & 4095) == 1161 and f57ec70(other, pos, entry & 4095) != 0:
				f5bcf40(other, 1161)
				return 0
			_jz_shift(256)
			if _jz_pos() >= 10:
				break
	elif m.u16(10844194) != 0:
		var entry: = m.u32(JoeyMem.zone(other, pos))
		f5b9170(_jq_op(other, 145), pos, 0, 0)
		f5ba860(((initial & 31 | other * 32768 | 32) << 16 | entry & 4095) & 4294967295, JoeyMem.ident(m.u32(JoeyMem.zone(other, pos))))
		m.set_u32(_JS_WORK, m.u32(_JS_WORK) & 4294934783)
		return 0
	return 1


func f5a7a50(p: int) -> int:
	var initial: = m.u32(_JS_WORK) >> 8
	var pos: = initial & 127
	if pos == 0:
		m.set_u32(_JS_WORK, m.u32(_JS_WORK) & 4294936063 | 1280)
		while true:
			pos = _jz_pos()
			var entry: = m.u32(JoeyMem.zone(p, pos))
			if f4022e0(entry & 4095) == 1064 and f57ed20(p, pos, entry & 4095) != 0:
				if not _jt_ai(p):
					_jz_prompt(m.u16(JoeyMem.zone(p, pos)) & 4095)
				else:
					m.set_u16(10836148, 1)
				return 0
			_jz_shift(256)
			if _jz_pos() >= 10:
				break
	elif m.u16(10836148) != 0:
		var entry: = m.u32(JoeyMem.zone(p, pos))
		f5b9170(_jq_op(p, 145), pos, 0, 0)
		f5ba860(((initial & 31 | p << 15) << 16 | entry & 4095) & 4294967295, JoeyMem.ident(m.u32(JoeyMem.zone(p, pos))))
		m.set_u32(_JS_WORK, m.u32(_JS_WORK) & 4294934783)
		return 0
	return 1


func f5a46b0(p: int) -> int:
	while _jz_pos() <= 4:
		var z: = _jz_pos()
		var a: = JoeyMem.zone(p, z)
		var index: = m.u32(a) & 4095
		if index != 0 and (m.u8(a + 6) & 2) != 0 and f4022e0(index) == 615:
			var link: = _s32(f56da10(p, z, 615))
			if link >= 0:
				var flag: = m.u8(a + 77 + link * 2)
				if (flag & 1) == 0 and flag / 2 < m.u16(10844152):
					if f56b440(index, JoeyMem.ident(m.u32(a))) == 0:
						f578390(p, index, z)
					f5b9170(_jq_op(p, 77), (link & 255) << 8 | z & 255, f402460(615), 267)
					_jz_shift(256)
					return 0
		_jz_shift(256)
	return 1
