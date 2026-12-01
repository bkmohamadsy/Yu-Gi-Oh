class_name JoeyPortM
extends JoeyPortL








const _JM_FLAGS: = 10837370
const _JM_BANISH_TAG: = 10840552

const _JM_RULES: = 10844140
const _JM_PFLAGS: = 10839088
const _JM_ZMASK: = 10844144


const _JM_EQUIPS: = [300, 301, 302, 304, 305, 306, 307, 308, 309, 311, 314, 
	315, 316, 318, 321, 322, 323, 324, 325, 326, 327, 651, 653, 667, 
	962, 1012, 1013, 1046, 1047, 1058, 1182, 1422, 1540, 1550]



static func _jm_op(x: int, base: int) -> int:
	return (32768 if (x & 4294967295) != 0 else 0) | base



func _jm_detached(p: int, loc: int) -> int:
	var battle: = m.u32(JoeyMem.BATTLE) & 65535
	if (p & 4294967295) == (battle & 1) and (loc & 4294967295) == ((battle >> 8) & 7):
		return JoeyMem.DETACHED
	return JoeyMem.DETACHED_EMPTY



func f5703a0(p: int, loc: int, i: int) -> int:
	var sl: = _s32(loc)
	if sl >= 11 and sl <= 15:
		return 0
	var at: = _s32(loc + i)
	if at > 10:
		return m.u8(_jm_detached(p, loc) + 6) & 1
	return m.u8((_JM_FLAGS + at * JoeyMem.ZONE_SIZE + (p & 1) * JoeyMem.PLAYER_SIZE) & 4294967295) & 1




func f570420(p: int, loc: int, i: int) -> int:
	match loc & 4294967295:
		11:
			if (p & 4294967295) != (m.u32(JoeyMem.MODE) & 1) and f56d3c0(p) == 0:
				return 0
			return 1
		12:
			return 0
		13:
			return f570be0(p, (JoeyMem.PLAYER + JoeyMem.P_DECK + i * 4 + (p & 1) * JoeyMem.PLAYER_SIZE) & 4294967295)
		14:
			return 1
		15:
			var at: = (_JM_BANISH_TAG + i * 2 + (p & 1) * JoeyMem.PLAYER_SIZE) & 4294967295
			var tag: = m.u8(at)
			if tag == 64:
				return (m.u8(at + 1) >> 1) & 1
			if tag == 128:
				return 0
			return 1
	var z: = _s32(loc + i)
	if z > 10:
		return (m.u8(_jm_detached(p, loc) + 6) >> 1) & 1
	return (m.u8((_JM_FLAGS + z * JoeyMem.ZONE_SIZE + (p & 1) * JoeyMem.PLAYER_SIZE) & 4294967295) >> 1) & 1



func f570670(bit: int, value: int) -> int:
	var mask: = 1 << (bit & 31)
	if value != 0:
		m.set_u32(_JM_RULES, m.u32(_JM_RULES) | mask)
	else:
		m.set_u32(_JM_RULES, m.u32(_JM_RULES) & ~ mask)
	return 0



func f5706b0(p: int, bit: int, value: int) -> int:
	var at: = _JM_PFLAGS + (p & 1) * JoeyMem.PLAYER_SIZE
	var mask: = 1 << (bit & 31)
	if value != 0:
		m.set_u32(at, m.u32(at) | mask)
	else:
		m.set_u32(at, m.u32(at) & ~ mask)
	return 0





func f570790(p: int, loc: int, i: int) -> int:
	var entry: = f5700f0(p, loc, i)
	match loc & 4294967295:
		11:
			f56cfc0(p, i)
			f56d190(p)
			return 0
		12:
			f569200(p, entry)
			return 0
		13:
			f5690d0(p, entry)
			return 0
		14:
			f56c870(p, entry)
			f56ad50(entry)
			return 0
		15:
			f56cd20(p, entry)
			return 0
	var z: = _s32(loc + i)
	if z < 11:
		f56a490(p, z)
		f5bddf0((JoeyMem.zone(p, 0) + z * JoeyMem.ZONE_SIZE) & 4294967295, 144)
		var bit: = ((p << 4) + loc + i) & 31
		m.set_u32(_JM_ZMASK, m.u32(_JM_ZMASK) & ~ (1 << bit))
		return 0
	f5bddf0(_jm_detached(p, loc), 144)
	return 0






func f5708d0(p: int, loc: int, arg: int, src: int) -> int:
	match loc & 4294967295:
		11:
			f56cef0(p, src)
		12:
			f568d10(p, src)
		13:
			if arg != 0:
				f568ca0(p, src)
			else:
				f568c00(p, src)
		14:
			f56c590(src)
		15:
			f56c640(src, arg)
		_:
			if _s32(loc) < 5:
				f568610(p, loc, src, (arg >> 8) & 255, arg & 255)
			else:
				f5686e0(p, loc, src, arg & 255)
	var sl: = _s32(loc)
	if ((m.u32(src) >> 12) & 1) == (p & 4294967295) and sl != 14 and sl > 10:
		f56ad50(src)
	return 0




func f570a10(p: int, index: int) -> int:
	if f56b440(index, 4294967295) != 0:
		return 0
	var limit: = _s32(f5699c0(1078) * 500)
	return int(m.u16(JoeyMem.PLAYER + JoeyMem.P_LP + (p & 1) * JoeyMem.PLAYER_SIZE) > limit)



func f570a70(p: int) -> int:
	if (m.u32(_JM_PFLAGS + (p & 1) * JoeyMem.PLAYER_SIZE) & 1048576) != 0:
		return 0
	if f5699a0(p, 1426) != 0:
		return 0
	return int(f5699c0(1526) == 0)



func f570ac0(p: int) -> int:
	if f5699c0(1151) != 0:
		return f570a70(p)
	return 1



func f570af0(p: int) -> int:
	if (m.u32(_JM_PFLAGS + (p & 1) * JoeyMem.PLAYER_SIZE) & 2097152) != 0:
		return 0
	if f5699c0(1510) != 0:
		return 0
	return int(f5699c0(1526) == 0)



func f570b40(p: int) -> int:
	if f5699a0(p, 1426) != 0:
		return 0
	return f570af0(p)



func f570b70(p: int, index: int) -> int:
	if f567a00(index) == 0:
		return 1
	if f5675f0(index) != 0 and f569cb0(p) != 0:
		return 1
	return 0



func f570bb0(p: int) -> int:
	return int(_s32(f5699a0((1 - p) & 4294967295, 1511)) <= 0)




func f570be0(p: int, entry_at: int) -> int:
	var e: = m.u32(entry_at)
	var owner: = JoeyMem.ident(e)
	var slot: = JoeyMem.zone(p, 11)
	var i: = 0
	while i < m.u16(slot + JoeyMem.Z_LINKS_N):
		var kind_at: = slot + JoeyMem.Z_LINK_KIND + i * 2
		if (m.u8(kind_at) & 15) == 13:
			var ref: = f402460(762) & 65535
			if m.u16(kind_at - 64) == ref and m.u8(kind_at + 1) == owner:
				return i + 1
		i += 1
	return 0




func f570c70(p: int, data: int) -> int:
	var slot: = JoeyMem.zone(p, 11)
	var i: = 0
	while i < m.u16(slot + JoeyMem.Z_LINKS_N):
		var kind_at: = slot + JoeyMem.Z_LINK_KIND + i * 2
		if (m.u8(kind_at) & 15) == 3:
			var ref: = f402460(1091) & 65535
			if m.u16(kind_at - 64) == ref and m.u8(kind_at + 1) == (data & 65535):
				return i + 1
		i += 1
	return 0





func f573c30() -> int:
	var p: = (m.u32(JoeyMem.CMD) & 65535) >> 15
	var z: = m.u16(JoeyMem.CMD + 2)
	var at: = JoeyMem.zone(p, 0) + z * JoeyMem.ZONE_SIZE
	if (m.u8(JoeyMem.CMD + 4) & 1) != 0:
		m.set_u32(at, m.u32(at) | 16384)
	var status: = m.u32(at + JoeyMem.Z_STATUS)
	if (m.u8(JoeyMem.CMD + 4) & 4) != 0:
		status |= 8
	else:
		status |= 65536
	m.set_u32(at + JoeyMem.Z_STATUS, status)
	f570710(p, z, 1, 0)
	var turn: = m.u8(JoeyMem.TURN)
	if (turn & 14) == 6 and p == (turn & 1):
		var mask_at: = JoeyMem.PLAYER + 16 + p * JoeyMem.PLAYER_SIZE
		m.set_u16(mask_at, m.u16(mask_at) & ~ (1 << (z & 31)))
	m.set_u32(JoeyMem.CMD_STATE, m.u32(JoeyMem.CMD_STATE) & 4294950911)
	return 0




func f5743f0(p: int, z: int) -> int:
	if (m.u32(JoeyMem.zone(p, z)) & 4095) == 0:
		return 0
	var q: = f56c210(p, z)
	if (q & 4294967295) == (p & 4294967295):
		return 0
	var free: = f56a030(q)
	if _s32(free) == -1:
		f577840(p, z, 1, 0)
		return 1
	f575750(p, ((z & 255) << 8) | (p & 255), ((free & 255) << 8) | (q & 255))
	return 1





func f574480(p: int, z: int) -> int:
	var zo: = JoeyMem.zone(p, z)
	if (m.u8(zo + 6) & 2) == 0:
		f574d10(p, z, 0)
		return 0
	var i: = 0
	while i < m.u16(zo + JoeyMem.Z_LINKS_N):
		var ref: = m.u16(zo + JoeyMem.Z_LINK_REF + i * 2)
		var lo: = ref & 255
		var hi: = ref >> 8
		var equip_check: = true
		if (f4022e0(m.u16(zo) & 4095) & 65535) == 1351:
			var e: = m.u32(zo)
			if f56b440(e & 4095, JoeyMem.ident(e)) == 0:
				equip_check = false
				var kind: = m.u8(zo + JoeyMem.Z_LINK_KIND + i * 2) & 15
				if kind == 1 or kind == 4 or kind == 5:
					f577840(lo, hi, int(lo != (p & 4294967295)), m.u32(zo) & 4095)
		if equip_check and (m.u8(zo + JoeyMem.Z_LINK_KIND + i * 2) & 15) == 1:
			var tz: = JoeyMem.zone(lo, hi)
			var index: = m.u16(tz) & 4095
			if _JM_EQUIPS.has(f4022e0(index) & 65535):
				var local: = m.local(20)
				m.set_u16(local, index)
				m.set_u16(local + 2, ((hi & 31) << 1) | (lo & 1))
				m.set_u16(local + 4, (JoeyMem.ident(m.u32(tz)) << 5) & 8160)
				if f579ce0(local, ((z & 255) << 8) | (p & 255)) == 0:
					f577840(lo, hi, 0, index)
		i += 1
	return 0



func f5747e0(p: int, a: int, b: int, c: int) -> int:
	f5b9170(_jm_op(p, 134), a, b, c)
	return 0




func f574810(p: int, card: int, ref: int, c: int) -> int:
	var mode: = card & 57344
	var check: = false
	if mode == 0:
		check = (f4025d0(card) & 65535) == 22
	else:
		check = mode == 16384 or mode == 32768
	if check and f56c460(ref & 255, (ref >> 8) & 255) != 0:
		return 0
	f5b9170(_jm_op(p, 134), card, ref, c)
	return 1




func f574890(p: int, z: int, ref: int, keep: int) -> int:
	if _s32(f56dc10(p, z, ref & 255, (ref >> 8) & 255)) >= 0:
		f5b9170(_jm_op(p, 135), ref, ((z & 255) << 8) | (p & 255), (int(keep == 0) << 8) | 1)
	return 0




func f574900(p: int, z: int, card_id: int, keep: int) -> int:
	if f56db30(p, z, card_id) != 0:
		f5b9170(_jm_op(p, 135), f402460(card_id), ((z & 255) << 8) | (p & 255), (int(keep == 0) << 8) | 3)
	return 0



func f574960(p: int, a: int, b: int) -> int:
	f5b9170(_jm_op(p, 77), ((b & 255) << 8) | (a & 255), 0, 0)
	return 0



func f574990(p: int, ref: int, b: int) -> int:
	f5749b0(p, ref, b, 1)
	return 0




func f5749b0(p: int, ref: int, b: int, mode: int) -> int:
	var lo: = ref & 255
	var hi: = (ref >> 8) & 255
	if (mode & 4294967295) == 1:
		var zo: = JoeyMem.zone(lo, hi)
		if (f4022e0(m.u16(zo) & 4095) & 65535) == 1258:

			f5b9170(_jm_op(lo, 136), hi, 1 - (b & 255), 0)
		if (m.u8(zo + 6) & 60) != 0:
			f5b9170(_jm_op(lo, 138), hi, 0, 0)
	f5b9170(_jm_op(p, 178), ref, b, mode)
	f598590(m.u8(JoeyMem.TURN) & 1, 26, ((b & 65535) << 16) | (ref & 65535))
	return 0




func f574ac0(ref: int, b: int) -> int:
	var hi: = (ref >> 8) & 255
	var lo: = ref & 255
	var link: = f56fb40(lo, hi)
	var mode: = f56fbc0(lo, hi) & 65535
	if (link & 65535) == 65535:
		mode = 1
	else:
		f574890(link & 255, (link >> 8) & 255, ref & 65535, 1)
	f5749b0(lo, ref, b, mode)
	return 0



func f574b50(p: int, z: int) -> int:
	var ref: = ((z & 255) << 8) | (p & 255)
	for q in 2:
		for k in 5:
			f574890(q, k, ref, 1)
	return 0





func f574b80(p: int, z: int) -> int:
	var zo: = JoeyMem.zone(p, z)
	var i: = m.u16(zo + JoeyMem.Z_LINKS_N) - 1
	while i >= 0:
		if (m.u8(zo + JoeyMem.Z_LINK_KIND + i * 2) & 15) == 1:
			var ref: = m.u16(zo + JoeyMem.Z_LINK_REF + i * 2)
			var lo: = ref & 255
			var tz: = JoeyMem.zone(lo, (ref >> 8) & 255)
			if (m.u32(tz) & 4095) != 0 and (m.u8(tz + 6) & 2) != 0 and (m.u8(tz + JoeyMem.Z_STATUS) & 32) == 0:
				var card_id: = f4022e0(m.u16(tz) & 4095) & 65535
				var data: = -1
				if card_id == 1068 or card_id == 1514:
					data = lo
				elif card_id == 1258:
					data = m.u16(tz + JoeyMem.Z_COUNTER)
				if data >= 0:
					f5b9170(_jm_op(p, 77), ((i & 255) << 8) | (z & 255), m.u16(tz) & 4095, ((data & 255) << 8) | 13)
					return 0
		i -= 1
	return 0




func f574d10(p: int, z: int, fields: int) -> int:
	var zo: = JoeyMem.zone(p, z)
	var i: = 0
	while i < m.u16(zo + JoeyMem.Z_LINKS_N):
		var kind: = m.u8(zo + JoeyMem.Z_LINK_KIND + i * 2) & 15
		var ref: = m.u16(zo + JoeyMem.Z_LINK_REF + i * 2)
		var lo: = ref & 255
		var hi: = ref >> 8
		var tz: = JoeyMem.zone(lo, hi)
		match kind:
			1, 4, 5:
				if (m.u32(tz) & 4095) != 0:
					f577840(lo, hi, 0, 0)
			2, 6, 7, 8:
				var card_id: = f4022e0(m.u16(tz) & 4095) & 65535
				var free: = (m.u8(tz + JoeyMem.Z_STATUS) & 32) == 0
				if card_id == 1244 or card_id == 1417:
					if free:
						f577840(lo, hi, 0, 0)
				elif card_id == 348 or card_id == 1095:
					if free and fields != 0:
						f577840(lo, hi, 0, 0)
		i += 1
	if _s32(z) < 5:
		f574b50(p, z)
	return 0



func f574eb0(p: int, z: int) -> int:
	var zo: = JoeyMem.zone(p, z)
	var i: = 0
	while i < m.u16(zo + JoeyMem.Z_LINKS_N):
		if (m.u8(zo + JoeyMem.Z_LINK_KIND + i * 2) & 15) == 5:
			var ref: = m.u16(zo + JoeyMem.Z_LINK_REF + i * 2)
			f577840(ref & 255, (ref >> 8) & 255, 1, m.u32(zo) & 4095)
		i += 1
	return 0



func f574f40(at: int, p: int, z: int, flip: int) -> int:
	f574f70(p, z, flip, m.u16(at))
	return 0





func f574f70(p: int, z: int, flip: int, card: int) -> int:
	var zo: = JoeyMem.zone(p, z)
	var index: = m.u16(zo) & 4095
	var not_card: = int(card == 0)
	if (f4025d0(card) & 65535) == 22 and f56c460(p, z) != 0:
		return 0
	if index == 0:
		return 0
	var tag: = ((((z & 31) | (p << 15) | 5664) & 65535) << 16) | index
	var flags: = m.u16(zo + 6)
	var dl: = (((( ~ flags & 2) | (flags & 1)) << 4) | (z & 15)) << 1 & 255
	dl |= p & 1
	var w: = (dl << 8) | (p & 32768) | (JoeyMem.ident(m.u32(zo)) & 255)
	var effect: = 0
	if _s32(z) < 5 and f567620(index, 0) != 0 and f57ee80(tag, w & 255, 0) != 0:
		effect = 1
	f5b9170(_jm_op(p, 128), z, (( ~ m.u8(zo + 6) & 255) >> 1) & 1, int(not_card != 0 and effect != 0))
	if _s32(z) >= 5:
		return 0
	if (m.u8(zo + 6) & 2) == 0:
		if flip != 0 and effect != 0:
			f5ba490(tag, w & 255, w & 65535)
		return 0
	f598590(m.u8(JoeyMem.TURN) & 1, 8, w & 65535)
	return 0
