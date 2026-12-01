class_name JoeyPortR
extends JoeyPortQ





const _JR_LIST_ENTRIES: = 10846884
const _JR_LIST_ORDER: = 10847396
const _JR_LIST_N: = 10847652



func _jr_active(zat: int) -> bool:
	var st: = m.u32(zat + JoeyMem.Z_STATUS)
	return ((m.u8(zat + JoeyMem.Z_FLAGS) >> 1) & ~ (st >> 5) & ~ (st >> 1) & 1) != 0




func f40cd00(n: int) -> int:
	var count: = m.u32(_JR_LIST_N) & 65535
	var i: = 0
	while i < count:
		if (n & 4294967295) == m.u16(_JR_LIST_ORDER + i * 2) >> 8:
			break
		i += 1
	return _JR_LIST_ENTRIES + i * 4




func f59ca20(p: int) -> int:
	if _s32(f569b00(82)) <= 0:
		return 0
	for q in 2:
		for z in 5:
			var zat: = JoeyMem.zone(q, z)
			if m.u16(zat) & 4095 == f402460(98) & 65535 and m.u16(zat + JoeyMem.Z_FLAGS) & 2:
				if m.u16(zat + JoeyMem.Z_FLAGS) & 512:
					f578390(q, m.u16(zat) & 4095, z)
					f5b9170(_jq_op(q, 148), z, 0, 0)
				if q == (p & 4294967295) and (m.u8(zat + JoeyMem.Z_FLAGS) & 60) < 16:
					f578390(q, m.u16(zat) & 4095, z)
					f5b9170(_jq_op(q, 139), z, 1, 0)
	return 0




func f59cb10(p: int, z: int) -> int:
	for k in 2:
		var q: = p if k == 0 else (1 - p) & 4294967295
		for zz in 5:
			if (q != (p & 4294967295) or zz != z) and f569790(q, zz, 165) != 0:
				f578390(q, m.u16(JoeyMem.zone(q, zz)) & 4095, zz)
				f5787f0(q, 500)
	return 0




func f59cbb0() -> int:
	var turn: = m.u8(JoeyMem.TURN) & 1
	if _s32(f5699c0(328)) <= 0:
		return 0
	var any: = false
	for q in 2:
		for z in 5:
			var zat: = JoeyMem.zone(q, z)
			var fl: = m.u16(zat + JoeyMem.Z_FLAGS)
			if m.u32(zat) & 4095 and fl & 2 and fl & 1 == 0:
				if f56f6d0(q, z) & 65535 == 1:
					any = true
	if not any:
		return 0

	f5b9170((32768 if turn != 1 else 0) | 30, 328, 1, 0)
	for q in 2:
		for z in 5:
			var zat: = JoeyMem.zone(q, z)
			var fl: = m.u16(zat + JoeyMem.Z_FLAGS)
			if m.u32(zat) & 4095 and fl & 2 and fl & 1 == 0:
				if f56f6d0(q, z) & 65535 == 1:
					f575190(q, z, 0, 0, f402460(328) & 65535)
	return 1



func f59ccf0() -> int:
	for q in 2:
		for z in range(5, 10):
			var zat: = JoeyMem.zone(q, z)
			if m.u16(zat) & 4095 and m.u8(zat + JoeyMem.Z_FLAGS) & 2:
				if f4025d0(m.u16(zat) & 4095) & 65535 == 21:
					f5b9170(_jq_op(q, 177), z, 1, 0)
	return 0




func f59cd70() -> int:
	if f5699c0(1026) == 0:
		return 0
	var mask: = 0
	for q in 2:
		for z in 5:
			if f56db30(q, z, 1008) != 0:
				mask |= 1 << ((q * 16 + z) & 31)
	if mask == 0:
		return 0
	f5b9170(((m.u8(JoeyMem.TURN) << 15) & 65535) | 30, 1026, 1, 0)
	for k in 2:
		var q: = (m.u8(JoeyMem.TURN) & 1) ^ k
		var other: = int(_s32(f5699a0(1 - q, 1026)) > 0)
		for z in 5:
			if mask & (1 << ((q << 4) + z)):
				f577bf0(q, z, other, f402460(1026) & 65535)
	return 1



func f59ce90(p: int, v: int) -> int:
	var q: = (1 - p) & 4294967295
	for z in range(5, 10):
		var zat: = JoeyMem.zone(q, z)
		if f4022e0(m.u32(zat) & 4095) & 65535 == 1038 and _jr_active(zat):
			f5b9170(_jq_op(q, 136), z, v, 1)
	return 0




func f59cf30() -> int:
	var hit: = 0
	for k in 2:
		var q: = k ^ (m.u8(JoeyMem.TURN) & 1)
		for z in range(5, 10):
			var zat: = JoeyMem.zone(q, z)
			var e: = m.u32(zat)
			if f4022e0(e & 4095) & 65535 == 1038 and m.u16(zat + JoeyMem.Z_COUNTER) != 0:
				f5b9170(_jq_op(q, 136), z, 0, 0)
				if _jr_active(zat):
					f578390(q, e & 4095, z)
					f5784e0(1 - q, m.u16(zat + JoeyMem.Z_COUNTER) * 500)
					hit = 1
	return hit



func f59d040(p: int) -> int:
	var n: = f5699c0(1078)
	if _s32(n) > 0:
		f5b9170(_jq_op(p, 30), 1078, 1, 0)
		f578460(p, (n * 500) & 4294967295)
	return 0





func f59d090() -> int:
	for k in 2:
		var q: = (m.u8(JoeyMem.TURN) & 1) ^ k
		for z in 5:
			var zat: = JoeyMem.zone(q, z)
			var e: = m.u32(zat)
			if f4022e0(e & 4095) & 65535 != 1124 or m.u8(zat + JoeyMem.Z_FLAGS) & 2 == 0:
				continue
			if f56b440(e & 4095, JoeyMem.ident(m.u32(zat))) != 0:
				continue
			var mask: = 0
			for t in 2:
				for tz in 5:
					var tat: = JoeyMem.zone(t, tz)
					if m.u32(tat) & 4095 and m.u8(tat + JoeyMem.Z_FLAGS) & 2\
					and f56d790(t, tz, 1124) == 0:
						if f56aa70(t, tz) == 0:
							f5747e0(q, (z << 8) | q, (tz << 8) | t, 8)
						else:
							mask |= 1 << ((t * 16 + tz) & 31)
			if mask == 0:
				return 0
			var own: = f5699a0(m.u8(JoeyMem.TURN) & 1, 1124)
			var side: = int(own == 0) ^ (m.u8(JoeyMem.TURN) & 1)
			f5b9170(30, 1124, 1, 0)
			f5777f0(side, f402460(1124) & 65535, mask)
			return 1
	return 0




func f59d240(p: int) -> int:
	if f5699a0(p, 1142) == 0:
		return 0
	for z in range(5, 11):
		var zat: = JoeyMem.zone(p, z)
		var e: = m.u32(zat)
		if f4022e0(e & 4095) & 65535 != 1142:
			continue
		var st: = m.u32(zat + JoeyMem.Z_STATUS)
		if ((m.u8(zat + JoeyMem.Z_FLAGS) >> 1) & ~ (st >> 5) & ~ (st >> 1) & 1) == 0:
			continue
		if st & 16 == 0:
			f579990(p, z, 4, 1)
			f5b9170(_jq_op(p, 136), z, 0, 0)
			var ident: = JoeyMem.ident(m.u32(zat))
			f5ba490(((((z & 31) | (p << 15) | 15392) << 16) & 4294967295) | (e & 4095), ident, p & 255)
		else:
			f5b9170(_jq_op(p, 136), z, 1, 1)
	return 0





func f59d370(p: int, z: int) -> int:
	var low: = p & 1
	var zat: = JoeyMem.zone(low, 0) + z * JoeyMem.ZONE_SIZE
	if f4022e0(m.u16(zat) & 4095) & 65535 != 1162:
		return 0
	var key: = f402460(1162) & 65535
	var src: = ((z & 255) << 8) | (p & 255)
	var target: = 0
	var n: = m.u16(zat + JoeyMem.Z_LINKS_N)
	var i: = 0
	while i < n:
		if m.u8(zat + JoeyMem.Z_LINK_KIND + i * 2) & 15 == 9:
			target = m.u16(zat + JoeyMem.Z_LINK_REF + i * 2)
			break
		i += 1
	f574900(p, z, key, 1)
	for q in 2:
		for zz in 11:
			var at: = JoeyMem.zone(q, zz)
			if f5674e0(m.u16(at) & 4095, target) != 0:
				var e: = m.u32(at)
				f5747e0(p, key, src, ((JoeyMem.ident(e) & 255) << 8) | 11)
	if f4022e0(target) & 65535 != 762:
		return 0
	for q in 2:
		var pat: = JoeyMem.zone(q, 11)
		var j: = 0
		while j < m.u16(pat + JoeyMem.Z_LINKS_N):
			var kind_at: = pat + JoeyMem.Z_LINK_KIND + j * 2
			if m.u8(kind_at) & 15 == 13 and m.u16(pat + JoeyMem.Z_LINK_REF + j * 2) == target:
				f5747e0(p, key, src, (m.u8(kind_at + 1) << 8) | 11)
			j += 1
	return 0



func f59d560(p: int) -> int:
	for z in range(5, 10):
		var zat: = JoeyMem.zone(p, z)
		if f4022e0(m.u32(zat) & 4095) & 65535 == 1305 and _jr_active(zat):
			f5b9170(_jq_op(p, 136), z, 1, 1)
	return 0




func f59d5f0() -> int:
	var hit: = 0
	for k in 2:
		var q: = (m.u8(JoeyMem.TURN) & 1) ^ k
		for z in range(5, 10):
			var zat: = JoeyMem.zone(q, z)
			var e: = m.u32(zat)
			if f4022e0(e & 4095) & 65535 == 1305 and m.u16(zat + JoeyMem.Z_COUNTER) != 0:
				f5b9170(_jq_op(q, 136), z, 0, 0)
				if _jr_active(zat):
					f578390(q, e & 4095, z)
					f5787f0(q, 500)
					hit = 1
	return hit




func f59d6e0(p: int, n: int) -> int:
	var shift: = ((p & 255) * 8) & 31
	for q in 2:
		for z in range(5, 10):
			var zat: = JoeyMem.zone(q, z)
			if f4022e0(m.u32(zat) & 4095) & 65535 == 1306 and _jr_active(zat):
				f5b9170(_jq_op(q, 136), z, (n << shift) & 4294967295, 1)
	return 0




func f59d790() -> int:
	var hit: = 0
	for k in 2:
		var q: = (m.u8(JoeyMem.TURN) & 1) ^ k
		for z in range(5, 10):
			var zat: = JoeyMem.zone(q, z)
			var e: = m.u32(zat)
			if f4022e0(e & 4095) & 65535 == 1306 and m.u16(zat + JoeyMem.Z_COUNTER) != 0:
				f5b9170(_jq_op(q, 136), z, 0, 0)
				if _jr_active(zat):
					var t: = m.u8(JoeyMem.TURN) & 1
					f578390(q, e & 4095, z)
					f5784e0(t, ((m.u16(zat + JoeyMem.Z_COUNTER) >> (t << 3)) & 255) * 300)
					f5784e0(t ^ 1, ((m.u16(zat + JoeyMem.Z_COUNTER) >> ((t ^ 1) << 3)) & 255) * 300)
					hit = 1
	return hit




func f59d8f0() -> int:
	var hit: = 0
	for k in 2:
		var q: = (m.u8(JoeyMem.TURN) & 1) ^ k
		for z in range(5, 10):
			var zat: = JoeyMem.zone(q, z)
			var e: = m.u32(zat)
			if f4022e0(e & 4095) & 65535 == 1429 and m.u16(zat + JoeyMem.Z_COUNTER) != 0:
				f5b9170(_jq_op(q, 136), z, 0, 0)
				if _jr_active(zat):
					var ident: = JoeyMem.ident(m.u32(zat))
					f5ba490(((((z & 31) | (q << 15) | 2592) << 16) & 4294967295) | (e & 4095), ident, 0)
					hit = 1
	return hit




func f59da10(p: int) -> int:
	var eax: = 0
	for z in 5:
		var zat: = JoeyMem.zone(p, z)
		var e: = m.u32(zat)
		eax = f4022e0(e & 4095)
		if eax & 65535 != 1434 or m.u8(zat + JoeyMem.Z_FLAGS) & 2 == 0:
			continue
		eax = f56b440(e & 4095, JoeyMem.ident(m.u32(zat)))
		if eax == 0:
			eax = f5b9170(_jq_op(p, 136), z, 1, 1)
	return eax




func f59dab0() -> int:
	var hit: = 0
	var k: = 0
	while k < 2:
		var q: = (m.u8(JoeyMem.TURN) & 1) ^ k
		for z in 5:
			var zat: = JoeyMem.zone(q, z)
			var e: = m.u32(zat)
			var count: = m.u16(zat + JoeyMem.Z_COUNTER)
			if f4022e0(e & 4095) & 65535 != 1434 or count == 0:
				continue
			f5b9170(_jq_op(q, 136), z, 0, 0)
			if not _jr_active(zat):
				continue
			f578390(q, e & 4095, z)
			for _i in count:
				f5784e0(1 - q, 500)

			k = count
			hit = 1
		k += 1
	return hit





func f5ba060() -> int:
	var turn: = m.u8(JoeyMem.TURN)
	if turn & 16 and (m.u8(JoeyMem.MODE) ^ turn) & 1:
		return 0
	if f598d70() != 0:
		return 1
	f59ca20(4294967295)
	if f59cbb0() != 0 or f59d5f0() != 0 or f59cf30() != 0 or f59d790() != 0 or f59dab0() != 0\
	or f59d8f0() != 0 or f59cd70() != 0:
		return 1
	if m.u32(_JQ_RULES) & 1 == 0 and f59d090() != 0:
		return 1
	for k in 2:
		var q: = (m.u8(JoeyMem.TURN) & 1) ^ k
		if f56d3f0(q) == 0:
			f579930(q, 3, 0)
			if m.u8(JoeyMem.pl(q) + 1744) & 16:
				f5797e0(q)
		else:
			f579930(q, 3, 1)
			f579930(q, 4, 1)
	for k in 2:
		var q: = (m.u8(JoeyMem.TURN) & 1) ^ k
		for z in 5:
			var zat: = JoeyMem.zone(q, z)
			if m.u32(zat) & 4095:
				if m.u8(zat + JoeyMem.Z_FLAGS) & 2 == 0:
					f574b80(q, z)
				f574480(q, z)
				if f5743f0(q, z) != 0:
					return 1
	return 0
