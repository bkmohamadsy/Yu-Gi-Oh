class_name JoeyPortE
extends JoeyPortD




const _JE_M32: = 4294967295

const _JE_RULES: = 10844140

const _JE_FIELD_KIND: = 10844148

const _JE_ATTR_TABLE: = 6147992

const _JE_FIELD_TYPE_TABLE: = 6147608

const _JE_FIELD_ATTR_TABLE: = 6147896


const _JE_ATK: = 0
const _JE_DEF: = 1
const _JE_ATK_EQ: = 2
const _JE_DEF_EQ: = 3
const _JE_ATK_LINK: = 4
const _JE_DEF_LINK: = 5
const _JE_FIELD_ATK: = 6
const _JE_FIELD_DEF: = 7
const _JE_SPECIAL: = 8


const _JE_FD40_IDS: = [300, 301, 302, 303, 304, 305, 306, 307, 308, 309, 
	310, 311, 312, 313, 314, 315, 316, 318, 320, 321, 322, 323, 324, 
	325, 326, 327, 650, 653, 657, 667, 1012, 1013, 1042, 1058, 1182, 1242, 
	1420, 1422, 1540]


const _JE_FD40_KIND: = {300: 15, 302: 3, 304: 10, 307: 11, 309: 13, 311: 17, 
	314: 1, 315: 19, 318: 12, 321: 2, 322: 18, 324: 7, 325: 9, 326: 16, 
	327: 14}

const _JE_FD40_ATTR: = {301: 512, 306: 256, 308: 768, 323: 1280, 1012: 1024, 
	1013: 1536}



static func _je_key(entry: int) -> int:
	return ((entry >> 12) & 1) + ((entry >> 24) & 127) * 2



func _je_link_live(at: int) -> bool:
	if (m.u32(at) & 4095) == 0 or (m.u8(at + JoeyMem.Z_STATUS) & 32) != 0:
		return false
	var rules: = m.u32(_JE_RULES)
	return (rules & 65536) == 0 and (rules & 16) == 0





func f56dd30(p: int, z: int, out: int) -> int:
	var v: = [0, 0, 0, 0, 0, 0, 0, 0, 0]
	v[_JE_SPECIAL] = f56c460(p, z)
	var q: = p & 1
	m.set_u16(out + 2, 0)
	m.set_u32(out + 4, 0)
	m.set_u32(out + 8, 0)
	var zo: = JoeyMem.zone(q, z)
	var index: = m.u16(zo) & 4095
	m.set_u16(out, index)
	if index == 0 or _s32(z) >= 5:
		return 0
	m.set_u16(out + 2, f56f6d0(p, z) & 255)
	m.set_u16(out + 2, ((f56f9e0(p, z) & 255) << 8) | m.u8(out + 2))
	m.set_u32(out + 4, f4027b0(m.u16(out)) & 65535)
	m.set_u32(out + 8, f402800(m.u16(out)) & 65535)
	if (m.u8(zo + JoeyMem.Z_FLAGS) & 2) == 0:
		return 0
	if (f56b440(m.u16(out), _je_key(m.u32(zo))) & _JE_M32) == 0:
		_je_own_effect(p, z, out, zo, v)
	var attr: = m.u16(out + 2)
	if (attr & 255) != 0 and (attr & 255) < 21 and (attr & 255) == 13:
		v[_JE_ATK] += f569cd0(p, 1252, 1) * 500
		v[_JE_DEF] += f569cd0(p, 1252, 1) * 500
	attr = m.u16(out + 2) & 65280
	if attr != 0 and attr < 1792 and v[_JE_SPECIAL] == 0:
		for k in 6:
			var n: = f5699c0(m.s16(_JE_ATTR_TABLE + k * 16) & _JE_M32)
			v[_JE_ATK] += m.s16(_JE_ATTR_TABLE + ((m.u16(out + 2) >> 8) + k * 8) * 2) * n
		if (m.u16(out + 2) & 65280) == 768:
			v[_JE_ATK] += f5699c0(1422) * -500
	var turn: = m.u8(JoeyMem.TURN)
	if (p & _JE_M32) == (turn & 1) and (turn & 14) == 6:
		v[_JE_ATK] += f5699a0((1 - p) & _JE_M32, 1515) * -300
	var n_520: = f56d520(p, z)
	v[_JE_ATK] += n_520 * 500
	v[_JE_DEF] += n_520 * 500
	if (m.u32(_JE_RULES) & 131072) == 0 and v[_JE_SPECIAL] == 0:
		_je_field_bonus(p, z, out, zo, v)
	var i: = 0
	while i < m.u16(zo + JoeyMem.Z_LINKS_N):
		_je_link(p, z, out, zo, i, v)
		i += 1

	if (f56daa0(p, z, 967) & 1) != 0:
		var atk: = m.u32(out + 4)
		m.set_u32(out + 4, m.u32(out + 8))
		m.set_u32(out + 8, atk)
	var atk_bonus: int = v[_JE_ATK] + v[_JE_ATK_LINK] + v[_JE_ATK_EQ]
	var def_bonus: int = v[_JE_DEF] + v[_JE_DEF_LINK] + v[_JE_DEF_EQ]
	if (m.u32(_JE_RULES) & 1048576) == 0:
		m.set_u32(out + 4, m.u32(out + 4) + atk_bonus)
		m.set_u32(out + 8, m.u32(out + 8) + def_bonus)
	else:
		m.set_u32(out + 4, m.u32(out + 4) - atk_bonus)
		m.set_u32(out + 8, m.u32(out + 8) - def_bonus)
	if _s32(m.u32(out + 4)) < 0:
		m.set_u32(out + 4, 0)
	if _s32(m.u32(out + 8)) < 0:
		m.set_u32(out + 8, 0)

	var halves: = f56d740(p, z, 1099) & _JE_M32
	if _s32(halves - 1) >= 0:
		while halves != 0:
			m.set_u32(out + 4, f5be050(m.u32(out + 4)))
			halves -= 1
	return 0



func _je_own_effect(p: int, z: int, out: int, zo: int, v: Array) -> void :
	var q: = p & 1
	var pl: = JoeyMem.PLAYER + q * JoeyMem.PLAYER_SIZE
	match f4022e0(m.u16(out)) & 65535:
		98:
			var flags: = m.u16(zo + JoeyMem.Z_FLAGS)
			var count: = 4 if (flags & 60) > 16 else (flags & 60) >> 2
			v[_JE_ATK] = (count + (( ~ flags >> 9) & 1)) * 100
			v[_JE_DEF] = v[_JE_ATK]
		11:
			v[_JE_ATK] = f569ae0(p, 553) * 500
		234:
			var a: = f569bf0(0, 13) * 100
			v[_JE_ATK] = a + f569bf0(1, 13) * 100
		367:
			var i: = 0
			while i < m.u8(pl + JoeyMem.P_GRAVE_N):
				if (f4025d0(m.u16(pl + JoeyMem.P_GRAVE + i * 4) & 4095) & 65535) < 21:
					v[_JE_ATK] += 100
				i += 1
		385:
			var a: = f569b00(1249)
			v[_JE_ATK] = (a + f569b00(61)) * 300
			v[_JE_DEF] = v[_JE_ATK]
		406:
			var a: = f569bf0(0, 7) * 100
			v[_JE_ATK] = a + f569bf0(1, 7) * 100
		492:
			v[_JE_ATK] = f56d5c0(p, z) * 500
		515:
			v[_JE_ATK] = m.u8(pl + JoeyMem.P_HAND_N) * 300
			v[_JE_DEF] = v[_JE_ATK]
		553:
			v[_JE_ATK] = f569ae0(p, 11) * 500
		615:
			if (m.u8(zo + JoeyMem.Z_FLAGS + 1) & 2) != 0:
				return
			var li: = _s32(f56da10(p, z, 615))

			if li >= 0 and m.u8(10837441 + (li + z * 72 + q * 1698) * 2) == 1:
				m.set_u32(out + 4, (f4027b0(m.u16(out)) & 65535) << 1)
				m.set_u32(out + 8, (f402800(m.u16(out)) & 65535) << 1)
			else:
				m.set_u32(out + 4, f5be050(f4027b0(m.u16(out)) & 65535))
				m.set_u32(out + 8, f5be050(f402800(m.u16(out)) & 65535))
		759:
			for c in 2:
				var plc: = JoeyMem.PLAYER + c * JoeyMem.PLAYER_SIZE
				var i: = 0
				while i < m.u8(plc + JoeyMem.P_GRAVE_N):
					var card_id: = f4022e0(m.u16(plc + JoeyMem.P_GRAVE + i * 4) & 4095) & 65535
					if card_id == 34 or card_id == 721 or card_id == 1210 or card_id == 2034:
						v[_JE_ATK] += 300
					i += 1
		761:
			var a: = f569bf0(0, 10) * 200
			v[_JE_ATK] = a + f569bf0(1, 10) * 200
		808:
			var plo: = JoeyMem.PLAYER + (( ~ p) & 1) * JoeyMem.PLAYER_SIZE
			var i: = 0
			while i < m.u8(plo + JoeyMem.P_GRAVE_N):
				if (f4025d0(m.u16(plo + JoeyMem.P_GRAVE + i * 4) & 4095) & 65535) == 1:
					v[_JE_ATK] += 500
				i += 1
			v[_JE_ATK] += f569bf0((1 - p) & _JE_M32, 1) * 500
		1111:
			v[_JE_ATK] = m.u8(pl + JoeyMem.P_HAND_N) * -400
			v[_JE_DEF] = v[_JE_ATK]
		1118:
			if _s32(f569d50((1 - p) & _JE_M32)) > 0:
				v[_JE_ATK] = -1000
		1254:
			if (f569b00(1530) & _JE_M32) == 0 and (m.u8(zo + JoeyMem.Z_FLAGS + 1) & 2) == 0:
				v[_JE_ATK] = 500
				v[_JE_DEF] = 500
		1413:
			v[_JE_ATK] = f569d50((1 - p) & _JE_M32) * -200
		1516:
			var turn: = m.u8(JoeyMem.TURN)
			if (p & _JE_M32) == (turn & 1) and (turn & 14) == 6:
				v[_JE_ATK] = 300
		1518:
			var turn: = m.u8(JoeyMem.TURN)
			if (p & _JE_M32) != (turn & 1) and (turn & 14) == 6:
				v[_JE_ATK] = 300




func _je_field_bonus(p: int, z: int, out: int, zo: int, v: Array) -> void :
	for c in 2:
		var fz: = JoeyMem.zone(c, 10)
		var fi: = m.u16(fz) & 4095
		if fi == 0 or (m.u8(fz + JoeyMem.Z_STATUS) & 32) != 0 or (m.u8(fz + JoeyMem.Z_FLAGS) & 2) == 0:
			continue
		if (f569660(f4022e0(fi)) & 65535) != (m.u8(_JE_FIELD_KIND) & 15):
			continue
		var field_id: = f4022e0(fi) & 65535
		if field_id == 1069:
			if (m.u8(zo + JoeyMem.Z_FLAGS) & 1) != 0:
				v[_JE_FIELD_DEF] = 500
		elif field_id >= 329 and field_id <= 334:
			var kind: = m.u16(out + 2) & 255
			if kind != 0 and kind < 21:
				v[_JE_FIELD_ATK] = m.s16(_JE_FIELD_TYPE_TABLE
					+ (m.u8(out + 2) + ((f4022e0(fi) & 65535) - 329) * 24) * 2)
				v[_JE_FIELD_DEF] = m.s16(_JE_FIELD_TYPE_TABLE
					+ (m.u8(out + 2) + ((f4022e0(fi) & 65535) - 329) * 24) * 2)
		elif field_id >= 1125 and field_id <= 1130:
			var attr: = m.u16(out + 2) & 65280
			if attr != 0 and attr < 1792:
				v[_JE_FIELD_ATK] = m.s16(_JE_FIELD_ATTR_TABLE
					+ ((m.u16(out + 2) >> 8) + (f4022e0(fi) & 65535) * 8 - 9000) * 2) * 500
				v[_JE_FIELD_DEF] = m.s16(_JE_FIELD_ATTR_TABLE
					+ ((m.u16(out + 2) >> 8) + (f4022e0(fi) & 65535) * 8 - 9000) * 2) * -400
		if (f56dc10(p, z, c, 10) & _JE_M32) == _JE_M32:
			v[_JE_DEF] += v[_JE_FIELD_DEF]
			v[_JE_ATK] += v[_JE_FIELD_ATK]
			v[_JE_FIELD_ATK] = 0
			v[_JE_FIELD_DEF] = 0
		return



func _je_link(p: int, z: int, out: int, zo: int, i: int, v: Array) -> void :
	var kind: = m.u8(zo + JoeyMem.Z_LINK_KIND + i * 2) & 15
	var data: = m.u8(zo + JoeyMem.Z_LINK_KIND + i * 2 + 1)
	var ref: = m.u16(zo + JoeyMem.Z_LINK_REF + i * 2)
	var rp: = ref & 255
	var tz: = JoeyMem.zone(rp & 1, ref >> 8)
	match kind:
		1:
			_je_link_equip(p, z, out, rp, tz, v)
		2, 6, 7, 8:
			var entry: = m.u32(tz)
			if (entry & 4095) == 0 or (m.u8(tz + JoeyMem.Z_STATUS) & 32) != 0:
				return
			if (f56b440(entry & 4095, _je_key(entry)) & _JE_M32) != 0:
				return
			var card_id: = f4022e0(m.u16(tz) & 4095) & 65535
			if (card_id >= 1125 and card_id <= 1130) or (card_id >= 329 and card_id <= 334)\
			or card_id == 1069:
				v[_JE_ATK] += v[_JE_FIELD_ATK]
				v[_JE_DEF] += v[_JE_FIELD_DEF]
				v[_JE_FIELD_DEF] = 0
				v[_JE_FIELD_ATK] = 0
			elif card_id == 82:
				if m.u8(out + 2) == 2:
					v[_JE_ATK] += 200
					v[_JE_DEF] += 200
			elif card_id == 1244:
				v[_JE_ATK] -= 700
			elif card_id == 1424:
				v[_JE_ATK_LINK] = 0
				v[_JE_ATK_EQ] = 0
				m.set_u32(out + 4, 0)
				v[_JE_ATK] = 0
		3, 11, 12:
			_je_link_card(out, kind, data, ref, v)
		4:
			if _je_link_live(tz):
				v[_JE_ATK_EQ] += 200
		5:
			var own: = f4022e0(m.u16(out)) & 65535
			if own != 730 and own != 1334:
				return
			if (m.u8(tz + JoeyMem.Z_FLAGS) & 2) != 0:
				m.set_u32(out + 4, f4027b0(m.u16(tz) & 4095) & 65535)
				m.set_u32(out + 8, f402800(m.u16(tz) & 4095) & 65535)
			else:
				m.set_u32(out + 4, 0)
				m.set_u32(out + 8, 0)
			v[_JE_DEF_LINK] = 0
			v[_JE_ATK_LINK] = 0



func _je_link_equip(p: int, z: int, out: int, rp: int, tz: int, v: Array) -> void :
	if _je_link_live(tz) and (m.u8(tz + JoeyMem.Z_FLAGS) & 2) != 0\
	and (v[_JE_SPECIAL] == 0 or (f4025d0(m.u16(tz) & 4095) & 65535) == 21):
		var card_id: = f4022e0(m.u16(tz) & 4095) & 65535
		var level: = (m.u8(tz + JoeyMem.Z_FLAGS) >> 2) & 15
		if card_id in _JE_FD40_IDS:
			var acc: = m.local(8)
			m.set_u32(acc, v[_JE_ATK_EQ])
			m.set_u32(acc + 4, v[_JE_DEF_EQ])
			f56fd40(out, m.u32(tz) & 4095, acc, acc + 4)
			v[_JE_ATK_EQ] = m.u32(acc)
			v[_JE_DEF_EQ] = m.u32(acc + 4)
		else:
			match card_id:
				1046:
					if m.u8(out + 2) != 7:
						v[_JE_ATK_EQ] += level * -300
				656:

					var own_lp: = m.u16(JoeyMem.PLAYER + (rp & 1) * JoeyMem.PLAYER_SIZE + JoeyMem.P_LP)
					var other_lp: = m.u16(JoeyMem.PLAYER + (( ~ rp) & 1) * JoeyMem.PLAYER_SIZE + JoeyMem.P_LP)
					if own_lp < other_lp:
						m.set_u32(out + 4, (f4027b0(m.u16(out)) & 65535) << 1)
					if own_lp > other_lp:
						m.set_u32(out + 4, f5be050(f4027b0(m.u16(out)) & 65535))
				962:
					if m.u8(out + 2) == 7:
						var counter: = m.u16(tz + JoeyMem.Z_COUNTER)
						if counter == 1:
							v[_JE_ATK_EQ] += 700
						elif counter == 2:
							v[_JE_DEF_EQ] += 700
				1060:
					v[_JE_ATK_EQ] += 700 - level * 200
				1449:
					v[_JE_ATK_EQ] += f569d90(rp, 1, 0) * 800
					v[_JE_DEF_EQ] += f569d90(rp, 1, 0) * 800
				1450:
					v[_JE_ATK_EQ] += f56a320(rp, 0, 0, 1) * 500
					v[_JE_DEF_EQ] += f56a320(rp, 0, 0, 1) * 500
				1550:
					if (f56f6f0(p, z, m.u16(tz + 4)) & 65535) == 15:
						v[_JE_ATK_EQ] += 500
						v[_JE_DEF_EQ] += 500
	if (f4022e0(m.u16(out)) & 65535) == 277 and (f4022e0(m.u16(tz) & 4095) & 65535) == 71:
		m.set_u32(out + 4, 0)
		m.set_u32(out + 8, 2000)




func _je_link_card(out: int, kind: int, data: int, ref: int, v: Array) -> void :
	var mode: = ref & 57344
	if mode == 24576:
		m.set_u32(out + 4, f4027b0(ref & 8191) & 65535)
		m.set_u32(out + 8, f402800(ref & 8191) & 65535)
	elif mode == 16384:
		var atk: = (ref & 8191) * 5
		if data == 0:
			v[_JE_ATK_LINK] = 0
			v[_JE_ATK_EQ] = 0
			v[_JE_ATK] = 0
			m.set_u32(out + 4, atk)
		else:
			m.set_u32(out + 4, m.u32(out + 4) + atk)
	elif mode == 32768:
		m.set_u32(out + 4, (ref & 8191) * 10)
		v[_JE_ATK_LINK] = 0
		v[_JE_ATK_EQ] = 0
		v[_JE_ATK] = 0
	elif mode == 0:
		match f4022e0(ref) & 65535:
			1112:
				m.set_u32(out + 4, (f4027b0(m.u16(out)) & 65535) << 1)
			1016:
				v[_JE_DEF_LINK] += 500
			428:
				var total: int = m.u32(out + 4) + v[_JE_ATK] + v[_JE_ATK_LINK] + v[_JE_ATK_EQ]
				if data == 0:
					m.set_u32(out + 4, f5be050(total & _JE_M32))
				else:
					m.set_u32(out + 4, total * 2)
				v[_JE_ATK_LINK] = 0
				v[_JE_ATK_EQ] = 0
				v[_JE_ATK] = 0
			98:
				v[_JE_ATK] += 100
				v[_JE_DEF] += 100
			261, 1075:
				v[_JE_ATK_LINK] += 700
			1015:
				v[_JE_ATK_LINK] += 500
			1076:
				v[_JE_DEF_LINK] += 700
			1082:
				v[_JE_DEF_LINK] -= 500
			1415:
				v[_JE_ATK_LINK] -= 700
			1203:
				v[_JE_ATK_LINK] += data * 100
				v[_JE_DEF_LINK] += data * 100
			1204:
				v[_JE_ATK_LINK] -= data * 100
				v[_JE_DEF_LINK] -= data * 100
			1231:
				v[_JE_ATK_LINK] -= 500
			1254, 1255, 1256:
				if kind == 11:
					v[_JE_ATK_LINK] -= 500
					v[_JE_DEF_LINK] -= 500
			1513:
				v[_JE_ATK_LINK] += data * 300
			1523:
				v[_JE_ATK_LINK] -= 200
			1534:
				v[_JE_ATK_LINK] += data * 100



func f56f690(p: int, z: int) -> int:
	var stats: = m.local(12)
	f56dd30(p, z, stats)
	return m.u32(stats + 4)



func f56f6b0(p: int, z: int) -> int:
	var stats: = m.local(12)
	f56dd30(p, z, stats)
	return m.u32(stats + 8)



func f56f6d0(p: int, z: int) -> int:
	return f56f6f0(p, z, _JE_M32)





func f56f6f0(p: int, z: int, skip: int) -> int:
	var q: = p & 1
	var zo: = JoeyMem.zone(q, z)
	var index: = m.u16(zo) & 4095
	var special: = f56c460(p, z)
	if index == 0:
		return 0
	var result: = f4025d0(index) & 65535
	if _s32(z) >= 5 or (m.u8(zo + JoeyMem.Z_FLAGS) & 2) == 0:
		return result
	var best: = 0
	for c in 2:
		for i in 5:
			var at: = JoeyMem.zone(c, i)
			if (m.u32(at) & 4095) != 0 and (f4022e0(m.u32(at) & 4095) & 65535) == 762\
			and (m.u8(at + JoeyMem.Z_FLAGS) & 2) != 0:
				var li: = _s32(f56da10(c, i, 762))
				if li >= 0 and m.u8(10837441 + (i * 72 + c * 1698 + li) * 2) == (p & _JE_M32):
					var placed: = m.u16(at + 4)
					if placed > best and placed != (skip & _JE_M32):
						best = placed
						result = 10

			var st: = at + 5 * JoeyMem.ZONE_SIZE
			if (m.u32(st) & 4095) != 0 and (f4022e0(m.u32(st) & 4095) & 65535) == 1145:
				var flags: = m.u16(st + JoeyMem.Z_FLAGS)
				var status: = m.u32(st + JoeyMem.Z_STATUS)
				if (flags & 2) != 0 and ((flags >> 1) & ~ (status >> 5) & ~ (status >> 1) & 1) != 0:
					var placed: = m.u16(st + 4)
					if placed > best and placed != (skip & _JE_M32) and m.u16(st + JoeyMem.Z_COUNTER) != 0:
						best = placed
						result = m.u16(st + JoeyMem.Z_COUNTER)
	var i: = 0
	while i < m.u16(zo + JoeyMem.Z_LINKS_N):
		var ref: = m.u16(zo + JoeyMem.Z_LINK_REF + i * 2)
		var at: = JoeyMem.zone(ref & 1, ref >> 8)
		if (m.u8(zo + JoeyMem.Z_LINK_KIND + i * 2) & 15) == 1 and _je_link_live(at)\
		and (special == 0 or (f4025d0(m.u16(at) & 4095) & 65535) == 21)\
		and (f4022e0(m.u16(at) & 4095) & 65535) == 1550:
			var placed: = m.u16(at + 4)
			if placed > best and placed != (skip & _JE_M32):
				result = 1
		i += 1
	return result




func f56f9e0(p: int, z: int) -> int:
	var q: = p & 1
	var zo: = JoeyMem.zone(q, z)
	var index: = m.u16(zo) & 4095
	var special: = f56c460(p, z)
	if index == 0:
		return 0
	var result: = f402650(index) & 65535
	if _s32(z) >= 5 or (m.u8(zo + JoeyMem.Z_FLAGS) & 2) == 0:
		return result
	var i: = 0
	while i < m.u16(zo + JoeyMem.Z_LINKS_N):
		var ref: = m.u16(zo + JoeyMem.Z_LINK_REF + i * 2)
		var at: = JoeyMem.zone(ref & 1, ref >> 8)
		if (m.u8(zo + JoeyMem.Z_LINK_KIND + i * 2) & 15) == 1 and _je_link_live(at)\
		and (special == 0 or (f4025d0(m.u16(at) & 4095) & 65535) == 21)\
		and (f4022e0(m.u16(at) & 4095) & 65535) == 1448:
			result = m.u16(at + JoeyMem.Z_COUNTER)
		i += 1
	return result




func f56fb40(p: int, z: int) -> int:
	if (m.u32(JoeyMem.zone(p, z)) & 4095) != 0:
		for q in 2:
			for i in 11:
				if _s32(f56dc10(q, i, p, z)) >= 0:
					return (i << 8) | q
	return 65535




func f56fbc0(p: int, z: int) -> int:
	if (m.u32(JoeyMem.zone(p, z)) & 4095) == 0:
		return 0
	var last: = 0
	for q in 2:
		for i in 11:
			last = f56dc10(q, i, p, z) & _JE_M32
			if _s32(last) >= 0:
				var slot: = (last + i * 72) & _JE_M32
				return (slot & 4294901760) | (m.u8(10837440 + (slot + (q & 1) * 1698) * 2) & 15)
	return last & 4294901760




func f56fc50(p: int, z: int, a: int, b: int) -> int:
	var zo: = JoeyMem.zone(p, z)
	var card: = m.local(20)
	m.set_u16(card, m.u16(zo) & 4095)
	m.set_u16(card + 2, (p & 1) | ((z & 31) << 1))
	m.set_u16(card + 4, (_je_key(m.u32(zo)) << 5) & 8160)
	var arg: = ((b & 255) << 8) | (a & 255)
	if (f56fbc0(p, z) & 65535) != 5:
		return f579ce0(card, arg)

	return f57a4b0(card, arg)




func f56fd40(stats: int, index: int, atk: int, def: int) -> int:
	var a: = 0
	var d: = 0
	var kind: = m.u8(stats + 2)
	var attr: = m.u16(stats + 2) & 65280
	var card_id: = f4022e0(index) & 65535
	if _JE_FD40_KIND.has(card_id):
		if kind == _JE_FD40_KIND[card_id]:
			a = 300
			d = 300
	elif _JE_FD40_ATTR.has(card_id):
		if attr == _JE_FD40_ATTR[card_id]:
			a = 400
			d = -200
	else:
		match card_id:
			303:
				a = 1000
			305:
				if kind == 10:
					a = 700
			310, 650:
				a = 500
			312:
				d = 800
			313:
				a = 700
				d = 700
			316:
				if (f4022e0(m.u16(stats)) & 65535) in [61, 62, 1249]:
					a = 500
			320:
				a = 700
			653:
				if attr == 1024:
					a = 700
			657:
				a = 300
				d = 300
			667:
				if attr == 256:
					a = 700
			1042:
				a = 500
				d = 500
			1058:
				a = -500
				d = -500
			1182:
				if kind == 15:
					a = 700
			1242:
				a = -500
			1420:
				a = 1000
				d = -1000
			1422:
				if kind == 15:
					a = 800
			1540:
				if (f4022e0(m.u16(stats)) & 65535) == 1339:
					a = 300
	m.set_u32(atk, m.u32(atk) + a)
	m.set_u32(def, m.u32(def) + d)
	return 0
