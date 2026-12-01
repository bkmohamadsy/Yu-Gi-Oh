class_name JoeyPortD
extends JoeyPortC





const _JD_HAND_N: = 10837352
const _JD_GRAVE_N: = 10837354
const _JD_BANISH_N: = 10837356
const _JD_HAND: = 10839092
const _JD_GRAVE: = 10839792
const _JD_BANISH: = 10840172
const _JD_BANISH_AUX: = 10840552
const _JD_FLAGS: = 10839088

const _JD_Z_ENTRY: = 10837364
const _JD_Z_FLAGS: = 10837370
const _JD_Z_LINKS_N: = 10837374
const _JD_Z_LINK_REF: = 10837376
const _JD_Z_LINK_KIND: = 10837440
const _JD_Z_STATUS: = 10837504



static func _jd_zoff(p: int, z: int) -> int:
	return (p & 1) * JoeyMem.PLAYER_SIZE + _s32(z) * JoeyMem.ZONE_SIZE




static func _jd_ref_off(ref: int) -> int:
	return (ref & 1) * JoeyMem.PLAYER_SIZE + ((ref >> 8) & 255) * JoeyMem.ZONE_SIZE



func _jd_dec_count(addr: int) -> int:
	var v: = m.u16(addr)
	v = ((((v - 1) ^ v) & 255) ^ v) & 65535
	m.set_u16(addr, v)
	return v & 255



func _jd_same_entry(a: int, b: int) -> bool:
	if _s32(f44baa0()) < 1001:
		return ((m.u32(a) ^ m.u32(b)) & 4095) == 0
	return m.u32(a) == m.u32(b)




func f56cc50(p: int, i: int) -> int:
	var q: = p & 1
	var n_at: = _JD_BANISH_N + q * JoeyMem.PLAYER_SIZE
	i = _s32(i)
	if i >= m.u8(n_at):
		return 0
	var n: = _jd_dec_count(n_at)
	while i < n:
		var at: = _JD_BANISH + q * JoeyMem.PLAYER_SIZE + i * 4
		f5675c0(at, at + 4)
		var aux: = _JD_BANISH_AUX + q * JoeyMem.PLAYER_SIZE + i * 2
		m.set_u16(aux, m.u16(aux + 2))
		i += 1
		n = m.u8(n_at)
	return 1



func f56cd20(p: int, entry: int) -> int:
	var q: = p & 1
	var n_at: = _JD_BANISH_N + q * JoeyMem.PLAYER_SIZE
	var i: = 0
	while i < m.u8(n_at):
		if _jd_same_entry(_JD_BANISH + q * JoeyMem.PLAYER_SIZE + i * 4, entry):
			return f56cc50(p, i)
		i += 1
	return 0



func f56cdc0(p: int) -> int:
	var q: = p & 1
	var n_at: = _JD_GRAVE_N + q * JoeyMem.PLAYER_SIZE
	var count: = 0
	var i: = 0
	while i < m.u8(n_at):
		if (f4025d0(m.u16(_JD_GRAVE + q * JoeyMem.PLAYER_SIZE + i * 4) & 4095) & 65535) < 21:
			count += 1
		i += 1
	return count




func f56ce40(p: int, marked: int) -> int:
	var q: = p & 1
	var n_at: = _JD_BANISH_N + q * JoeyMem.PLAYER_SIZE
	var count: = 0
	var i: = 0
	while i < m.u8(n_at):
		if m.u8(_JD_BANISH_AUX + q * JoeyMem.PLAYER_SIZE + i * 2) == 128:
			if marked != 0:
				count += 1
		elif (f4025d0(m.u16(_JD_BANISH + q * JoeyMem.PLAYER_SIZE + i * 4) & 4095) & 65535) < 21:
			count += 1
		i += 1
	return count




func f56cef0(p: int, src: int) -> int:
	var q: = p & 1
	var n_at: = _JD_HAND_N + q * JoeyMem.PLAYER_SIZE

	var dst: = _JD_HAND + q * JoeyMem.PLAYER_SIZE + m.u8(n_at) * 4
	if (m.u32(src) & 4095) == 0:
		return 0
	if (f4022e0(m.u32(src) & 4095) & 65535) >= 1920 and (f4022e0(m.u16(src) & 4095) & 65535) <= 1923:
		return 0
	if (f402740(m.u16(src) & 4095) & 65535) == 2:
		f568d10((m.u32(src) >> 12) & 1, src)
		return 0
	f5675c0(dst, src)
	var v: = m.u16(n_at)
	m.set_u16(n_at, (((v + 1) ^ v) & 255) ^ v)
	return 0



func f56cfc0(p: int, i: int) -> int:
	var q: = p & 1
	if _s32(i) < m.u8(_JD_HAND_N + q * JoeyMem.PLAYER_SIZE):
		var at: = _JD_HAND + q * JoeyMem.PLAYER_SIZE + _s32(i) * 4
		m.set_u32(at, m.u32(at) & 4294963200)
	return 0



func f56d010(p: int, entry: int) -> int:
	var q: = p & 1
	var n_at: = _JD_HAND_N + q * JoeyMem.PLAYER_SIZE
	var i: = 0
	while i < m.u8(n_at):
		if _jd_same_entry(_JD_HAND + q * JoeyMem.PLAYER_SIZE + i * 4, entry):
			var n: = _jd_dec_count(n_at)
			while i < n:
				var at: = _JD_HAND + q * JoeyMem.PLAYER_SIZE + i * 4
				f5675c0(at, at + 4)
				i += 1
				n = m.u8(n_at)
			return 1
		i += 1
	return 0



func f56d100(p: int, entry: int) -> int:
	var q: = p & 1
	var n_at: = _JD_HAND_N + q * JoeyMem.PLAYER_SIZE
	var i: = 0
	while i < m.u8(n_at):
		if _jd_same_entry(_JD_HAND + q * JoeyMem.PLAYER_SIZE + i * 4, entry):
			return i
		i += 1
	return -1



func f56d190(p: int) -> int:
	var q: = p & 1
	var n_at: = _JD_HAND_N + q * JoeyMem.PLAYER_SIZE
	var i: = 0
	while i < m.u8(n_at):
		var at: = _JD_HAND + q * JoeyMem.PLAYER_SIZE + i * 4
		if (m.u32(at) & 4095) == 0:
			var n: = _jd_dec_count(n_at)
			var j: = i
			while j < n:
				var cur: = _JD_HAND + q * JoeyMem.PLAYER_SIZE + j * 4
				f5675c0(cur, cur + 4)
				j += 1
				n = m.u8(n_at)
		else:
			i += 1
	return 0



func f56d240(p: int) -> int:
	var q: = p & 1
	var n_at: = _JD_HAND_N + q * JoeyMem.PLAYER_SIZE
	var i: = 0
	while i < m.u8(n_at):
		var index: = m.u16(_JD_HAND + q * JoeyMem.PLAYER_SIZE + i * 4) & 4095
		if index != 0 and (f4025d0(index) & 65535) == 22:
			return i
		i += 1
	return -1



func f56d2c0(p: int, card_id: int) -> int:
	var q: = p & 1
	var n_at: = _JD_HAND_N + q * JoeyMem.PLAYER_SIZE
	var count: = 0
	var i: = 0
	while i < m.u8(n_at):
		if (f4022e0(m.u16(_JD_HAND + q * JoeyMem.PLAYER_SIZE + i * 4) & 4095) & 65535) == (card_id & 65535):
			count += 1
		i += 1
	return count



func f56d340(p: int, card_id: int) -> int:
	var q: = p & 1
	var n_at: = _JD_HAND_N + q * JoeyMem.PLAYER_SIZE
	var i: = 0
	while i < m.u8(n_at):
		if (f4022e0(m.u16(_JD_HAND + q * JoeyMem.PLAYER_SIZE + i * 4) & 4095) & 65535) == (card_id & 65535):
			return i
		i += 1
	return -1



func f56d3c0(p: int) -> int:
	return (m.u32(_JD_FLAGS + (p & 1) * JoeyMem.PLAYER_SIZE) >> 3) & 1




func f56d3f0(p: int) -> int:
	if _s32(f5699a0((1 - p) & 4294967295, 1093)) > 0:
		return 1
	if _s32(f5699c0(1121)) > 0:
		return 1
	if p == (m.u8(JoeyMem.TURN) & 1) and _s32(f5699c0(1152)) > 0:
		return 1
	return 0




func f56d460(p: int) -> int:
	if f56d3c0(p) != 0:
		return 0
	var q: = p & 1
	var n: = m.u8(_JD_HAND_N + q * JoeyMem.PLAYER_SIZE)
	if n < 2:
		return 0
	var hand: = _JD_HAND + q * JoeyMem.PLAYER_SIZE
	var tmp: = m.local(4)
	var k: = n - 1
	var bound: = n
	while k > 0:
		var at: = hand + (bound - 1) * 4
		var other: = hand + _s32(f5bddb0(bound)) * 4
		f5675c0(tmp, other)
		f5675c0(other, at)
		f5675c0(at, tmp)
		bound -= 1
		k -= 1
	return 1



func f56d520(p: int, z: int) -> int:
	var n: = f5699c0(1178)
	if _s32(n) > 0 and _s32(f56aa70(p, z)) > 0:
		return n
	return 0




func f56d560(p: int, z: int) -> int:
	var off: = _jd_zoff(p, z)
	var high: = (off & 4294967295) & 4294901760
	var n: = m.u16(_JD_Z_LINKS_N + off)
	for i in n:
		if (m.u8(_JD_Z_LINK_KIND + off + i * 2) & 15) == 5:
			return high | m.u16(_JD_Z_LINK_REF + off + i * 2)
	return high | 65535



func f56d5c0(p: int, z: int) -> int:
	var off: = _jd_zoff(p, z)
	var count: = 0
	var n: = m.u16(_JD_Z_LINKS_N + off)
	for i in n:
		var kind: = m.u8(_JD_Z_LINK_KIND + off + i * 2) & 15
		if kind == 1 or (kind > 3 and kind < 6):
			var ref: = m.u16(_JD_Z_LINK_REF + off + i * 2)
			if (m.u32(_JD_Z_ENTRY + _jd_ref_off(ref)) & 4095) != 0:
				count += 1
	return count



func f56d660(p: int, z: int, card_id: int) -> int:
	var off: = _jd_zoff(p, z)
	var count: = 0
	var i: = 0
	while i < m.u16(_JD_Z_LINKS_N + off):
		var kind: = m.u8(_JD_Z_LINK_KIND + off + i * 2) & 15
		if kind in [1, 2, 6, 7, 8]:
			var ref: = m.u16(_JD_Z_LINK_REF + off + i * 2)
			if (f4022e0(m.u16(_JD_Z_ENTRY + _jd_ref_off(ref)) & 4095) & 65535) == (card_id & 65535):
				count += 1
		i += 1
	return count



func f56d740(p: int, z: int, card_id: int) -> int:
	if (f4025d0(f402460(card_id)) & 65535) == 22 and f56c460(p, z) != 0:
		return 0
	return f56d790(p, z, card_id)




func f56d790(p: int, z: int, card_id: int) -> int:
	var off: = _jd_zoff(p, z)
	var count: = 0
	var i: = 0
	while i < m.u16(_JD_Z_LINKS_N + off):
		var kind: = m.u8(_JD_Z_LINK_KIND + off + i * 2) & 15
		if kind in [1, 2, 6, 7, 8]:
			var target: = _jd_ref_off(m.u16(_JD_Z_LINK_REF + off + i * 2))
			var index: = m.u16(_JD_Z_ENTRY + target) & 4095
			if (f4022e0(index) & 65535) == (card_id & 65535) and (m.u8(_JD_Z_STATUS + target) & 32) == 0:
				var entry: = m.u32(_JD_Z_ENTRY + target)
				if f56b440(index, ((entry >> 12) & 1) + ((entry >> 24) & 127) * 2) == 0:
					count += 1
		i += 1
	return count




func f56d8d0(p: int, z: int, card_id: int, owner: int) -> int:
	if (f4025d0(f402460(card_id)) & 65535) == 22 and f56c460(p, z) != 0:
		return 0
	var off: = _jd_zoff(p, z)
	var count: = 0
	var i: = 0
	while i < m.u16(_JD_Z_LINKS_N + off):
		var kind: = m.u8(_JD_Z_LINK_KIND + off + i * 2) & 15
		if kind in [1, 2, 6, 7, 8]:
			var ref: = m.u16(_JD_Z_LINK_REF + off + i * 2)
			var target: = _jd_ref_off(ref)
			if owner == (ref & 255) and (m.u8(_JD_Z_STATUS + target) & 32) == 0:
				if (f4022e0(m.u16(_JD_Z_ENTRY + target) & 4095) & 65535) == (card_id & 65535):
					count += 1
		i += 1
	return count




func f56da10(p: int, z: int, card_id: int) -> int:
	var off: = _jd_zoff(p, z)
	var i: = 0
	while i < m.u16(_JD_Z_LINKS_N + off):
		var kind: = m.u8(_JD_Z_LINK_KIND + off + i * 2) & 15
		if kind == 3 or (kind > 10 and kind < 14):
			if (f4022e0(m.u16(_JD_Z_LINK_REF + off + i * 2)) & 65535) == (card_id & 65535):
				return i
		i += 1
	return -1



func f56daa0(p: int, z: int, card_id: int) -> int:
	var off: = _jd_zoff(p, z)
	var count: = 0
	var i: = 0
	while i < m.u16(_JD_Z_LINKS_N + off):
		var kind: = m.u8(_JD_Z_LINK_KIND + off + i * 2) & 15
		if kind == 3 or (kind > 10 and kind < 14):
			if (f4022e0(m.u16(_JD_Z_LINK_REF + off + i * 2)) & 65535) == (card_id & 65535):
				count += 1
		i += 1
	return count



func f56db30(p: int, z: int, card_id: int) -> int:
	return int(_s32(f56da10(p, z, card_id)) >= 0)




func f56db60(p: int, z: int, bits: int) -> int:
	var off: = _jd_zoff(p, z)
	var n: = m.u16(_JD_Z_LINKS_N + off)
	for i in n:
		var kind: = m.u8(_JD_Z_LINK_KIND + off + i * 2) & 15
		if kind == 3 or (kind > 10 and kind < 14):
			if (m.u16(_JD_Z_LINK_REF + off + i * 2) & 57344) == (bits & 65535):
				return i
	return -1



func f56dbe0(p: int, z: int, bits: int) -> int:
	return int(_s32(f56db60(p, z, bits)) >= 0)




func f56dc10(p: int, z: int, owner: int, target: int) -> int:
	var off: = _jd_zoff(p, z)
	if (m.u32(_JD_Z_ENTRY + off) & 4095) == 0:
		return -1
	var n: = m.u16(_JD_Z_LINKS_N + off)
	for i in n:
		var kind: = m.u8(_JD_Z_LINK_KIND + off + i * 2) & 15
		if kind in [1, 2, 4, 5, 6, 7, 8]:
			var ref: = m.u16(_JD_Z_LINK_REF + off + i * 2)
			if (ref & 255) == owner and ((ref >> 8) & 255) == target:
				return i
	return -1



func f56dcc0(p: int, card_id: int) -> int:
	var q: = p & 1
	var count: = 0
	for z in 5:
		var at: = JoeyMem.zone(q, z)
		if (m.u32(at) & 4095) != 0 and (m.u8(_JD_Z_FLAGS + q * JoeyMem.PLAYER_SIZE + z * JoeyMem.ZONE_SIZE) & 2) != 0:
			if f56d740(p, z, card_id) != 0:
				count += 1
	return count
