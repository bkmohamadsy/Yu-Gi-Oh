class_name JoeyPortQ
extends JoeyPortP





const _JQ_RULES: = 10844140

const _JQ_HOLD: = 10837140
const _JQ_HOLD_FLAGS: = 10837224

const _JQ_ID_TABLE: = 6213728


static func _jq_op(p: int, op: int) -> int:
	return (32768 if p != 0 else 0) | op



static func _jq_chains(card_id: int, flag: int) -> bool:
	match card_id & 65535:
		1042, 478, 1242:
			return true
		198:
			return flag != 0
	return false





func f578d00(p: int, card_id: int, all: int, flag: int) -> int:
	var found: = 0
	if f5699c0(1107) != 0:
		f579020(p, card_id, all, flag)
		return 0
	var pl: = JoeyMem.pl(p)
	var low: = p & 1
	var i: = 0
	var stop: = false
	while i < m.u8(pl + JoeyMem.P_DECK_N):
		var at: = pl + JoeyMem.P_DECK + i * 4
		var key: = f402460(card_id)
		if f5674e0(m.u16(at) & 4095, key) != 0 and ((m.u32(at) >> 12) & 1) == (p & 4294967295):
			if all == 0 and found != 0:
				break
			found += 1
			var e: = m.u32(at)
			f5b9170(142, ((JoeyMem.ident(e) & 255) << 8) | low | 26, low | 284, int(flag != 0))
			if _jq_chains(card_id, flag):
				var ident: = JoeyMem.ident(m.u32(at))
				f5ba490((f402460(card_id) & 65535) | ((p << 31) & 4294967295) | 978190336, ident, 0)
		i += 1
	i = 0
	while i < m.u8(pl + JoeyMem.P_FUSION_N):
		var at: = pl + JoeyMem.P_FUSION + i * 4
		var key: = f402460(card_id)
		if f5674e0(m.u16(at) & 4095, key) != 0:
			if all == 0 and found != 0:
				break
			found += 1
			var e: = m.u32(at)
			f5b9170(142, ((JoeyMem.ident(e) & 255) << 8) | low | 24, low | 284, int(flag != 0))
			if _jq_chains(card_id, flag):
				var ident: = JoeyMem.ident(m.u32(at))
				f5ba490((f402460(card_id) & 65535) | ((p << 31) & 4294967295) | 978190336, ident, 0)
		i += 1
	f59d6e0(p, found)
	f598590(m.u8(JoeyMem.TURN) & 1, 29, 0)
	return 0




func f579020(p: int, card_id: int, all: int, flag: int) -> int:
	var pl: = JoeyMem.pl(p)
	var low: = p & 1
	var found: = 0
	var i: = 0
	while i < m.u8(pl + JoeyMem.P_DECK_N):
		var at: = pl + JoeyMem.P_DECK + i * 4
		if f5674e0(m.u16(at) & 4095, f402460(card_id)) != 0:
			if all == 0 and found != 0:
				break
			found += 1
			var e: = m.u32(at)
			f5b9170(142, ((JoeyMem.ident(e) & 255) << 8) | low | 26, ((e >> 12) & 1) | 286, int(flag != 0))
		i += 1
	i = 0
	while i < m.u8(pl + JoeyMem.P_FUSION_N):
		var at: = pl + JoeyMem.P_FUSION + i * 4
		if f5674e0(m.u16(at) & 4095, f402460(card_id)) != 0:
			if all == 0 and found != 0:
				return 0
			found += 1
			var e: = m.u32(at)
			f5b9170(142, ((JoeyMem.ident(e) & 255) << 8) | low | 24, ((e >> 12) & 1) | 286, int(flag != 0))
		i += 1
	return 0




func f5791d0(p: int, card_id: int, d: int) -> int:
	var pl: = JoeyMem.pl(p)
	var i: = 0
	while i < m.u8(pl + JoeyMem.P_DECK_N):
		var at: = pl + JoeyMem.P_DECK + i * 4
		if f5674e0(m.u16(at) & 4095, f402460(card_id)) != 0:
			f576110(p, 13, JoeyMem.ident(m.u32(at)), p, d, 1, 0)
			return 1
		i += 1
	return 0




func f5792a0(p: int) -> int:
	var n: = 5
	if _s32(f40cae0()) <= 5:
		n = f40cae0()
	n = _s32(n)
	if n - 1 < 0:
		return 0
	var k: = n
	while k != 0:
		var serial: = (m.u32(f40cd00(k)) >> 24) & 127
		var owner: = (m.u32(f40cd00(k)) >> 12) & 1
		f5b9170(_jq_op(p, 108), 13, owner + serial * 2, 0)
		k -= 1
	return 0



func f579310(p: int, i: int, at: int, flag: int) -> int:
	return f579330(p, 11, i, at, flag)






func f579330(p: int, loc: int, i: int, at: int, flag: int) -> int:
	var index: = m.u16(at) & 4095
	var forbidden: = int(_s32(f5699c0(1107)) > 0)
	var lost: = false
	if forbidden == 0:
		lost = not is_token(index)
	f5b9170(_jq_op(p, 121), ((loc & 255) << 8) | (i & 255), 16 if forbidden else 1, 3 if flag != 0 else 2)
	if lost:
		f59d6e0((m.u32(at) >> 12) & 1, 1)
	var chain: = false
	match f4022e0(index) & 65535:
		1042, 478, 1242:
			chain = forbidden == 0
		198:
			chain = forbidden == 0 and flag != 0 and (loc & 4294967295) == 13
		954:
			for k in 2:
				var q: = p if k == 0 else (1 - p) & 4294967295

				var flags_at: = JoeyMem.zone(q, k) + JoeyMem.Z_FLAGS
				for z in 5:
					var zat: = JoeyMem.zone(q, z)
					var idx: = m.u16(zat) & 4095
					if m.u8(flags_at) & 2 and f5675f0(idx) != 0 and f56b440(idx, JoeyMem.ident(m.u32(zat))) == 0:
						f577840(q, z, flag, 0)
		1514:
			var e: = m.u32(at)
			var owner: = (e >> 12) & 1
			if (p & 4294967295) == owner and lost and flag != 0\
			and f56b440(index, owner + ((e >> 24) & 127) * 2) == 0:
				e = m.u32(at)
				f5783c0(p, 14, e & 4095, JoeyMem.ident(e))
				e = m.u32(at)
				f579790(p, e & 4095, ((JoeyMem.ident(e) & 255) << 8) | 3)
	if chain:
		var e: = m.u32(at)
		f5ba490((((e & 4294965193) << 19) & 4294967295) | index | 1045299200, JoeyMem.ident(e), 0)
	var tail: = m.u32(at)
	f598590(m.u8(JoeyMem.TURN) & 1, 31, (JoeyMem.ident(tail) & 65535) | (int(_s32(flag) > 0) << 16))
	return 0



func f579660(p: int, i: int, flag: int) -> int:
	return f579330(p, 13, i, f5700f0(p, 13, i), flag)



func f579690(p: int, i: int, flag: int) -> int:
	return f579330(p, 12, i, f5700f0(p, 12, i), flag)




func f5796c0(p: int, i: int, b: int) -> int:
	var z: = f56a400(p)
	var index: = m.u32(JoeyMem.pl(p) + JoeyMem.P_HAND + i * 4) & 4095
	if f4025d0(index) & 65535 == 22 and f402700(index) & 65535 == 2:
		if m.u32(JoeyMem.zone(p, 10)) & 4095 != 0:
			f577840(p, 10, 0, index)
		z = 10
	f59d040(p)
	f5b9170(_jq_op(p, 207), f4022e0(index), ((z & 255) << 8) | (i & 255), b & 255)
	return z




func f579790(p: int, a: int, c: int) -> int:
	return f5747e0(p, a, 2816 | (p & 255), c)



func f5797c0(p: int, card_id: int, keep: int) -> int:
	return f574900(p, 11, card_id, keep)



func f5797e0(p: int) -> int:
	var r: = rng.rand()
	f5b9170(_jq_op(p, 198), r, r >> 16, 0)
	return 0




func f579810() -> int:
	var hold: = m.u32(_JQ_HOLD)
	if hold & 32768:
		return 0
	var turn: = m.u8(JoeyMem.TURN)
	if turn & 16 and (m.u8(JoeyMem.MODE) ^ turn) & 1:
		var packet: = m.local(4)
		m.set_u32(packet, 1)
		f5bd090(61528, packet, 2)
		return 0
	var old: = m.u8(_JQ_HOLD)
	m.set_u16(_JQ_HOLD, m.u16(_JQ_HOLD) ^ (((hold + 1) ^ old) & 255))
	if old == 0:
		m.set_u16(_JQ_HOLD, m.u16(_JQ_HOLD) & 33023)
		m.set_u16(_JQ_HOLD_FLAGS, m.u16(_JQ_HOLD_FLAGS) & 57343)
	return 0




func f579890() -> int:
	var hold: = m.u32(_JQ_HOLD)
	if hold & 32768:
		return 0
	var turn: = m.u8(JoeyMem.TURN)
	if turn & 16 and (m.u8(JoeyMem.MODE) ^ turn) & 1:
		var packet: = m.local(4)
		m.set_u32(packet, 0)
		f5bd090(61528, packet, 2)
		return 0
	var old: = m.u8(_JQ_HOLD)
	m.set_u16(_JQ_HOLD, m.u16(_JQ_HOLD) ^ (((hold - 1) ^ old) & 255))
	return 0




func f5798f0(bit: int, value: int) -> int:
	if (m.u32(_JQ_RULES) >> (bit & 31)) & 1 != (value & 4294967295):
		f570670(bit, value)
		f5b9170(12, bit, value, 0)
	return 0




func f579930(p: int, bit: int, value: int) -> int:
	if (m.u32(JoeyMem.pl(p) + 1744) >> (bit & 31)) & 1 != (value & 4294967295):
		f5706b0(p, bit, value)
		f5b9170(_jq_op(p, 13), bit, value, 0)
	return 0




func f579990(p: int, z: int, bit: int, value: int) -> int:
	var at: = (JoeyMem.zone(p, 0) + JoeyMem.Z_STATUS + z * JoeyMem.ZONE_SIZE) & 4294967295
	if (m.u32(at) >> (bit & 31)) & 1 != (value & 4294967295):
		f570710(p, z, bit, value)
		f5b9170(_jq_op(p, 14), z, bit, value)
	return 0





func f598b50(p: int, z: int, idx: int) -> int:
	if idx & 4294967295 == 0:
		return 0
	var zs: = _s32(z)
	if zs > 4 and zs < 10 and f402690(idx) != 0:
		return 1
	if f402700(idx) & 65535 == 3:
		if zs <= 4:
			return 0
		if zs > 10:
			return 1
		return (m.u8(JoeyMem.zone(p, z) + JoeyMem.Z_FLAGS) >> 1) & 1
	var card_id: = f4022e0(idx) & 65535
	if card_id == 650 or card_id == 657 or card_id == 1258:
		if zs > 4 and zs < 10:
			var at: = JoeyMem.zone(p, z)
			if m.u8(at + JoeyMem.Z_FLAGS) & 2 and m.u8(at + JoeyMem.Z_STATUS) & 2 == 0:
				return 1
	return 0




func f598c40(p: int, z: int, idx: int) -> int:
	var on: = 0
	if f4025d0(idx) & 65535 == 21:
		on = int(m.u32(_JQ_RULES) & 8 != 0)
	else:
		if _s32(z) <= 4:
			if f567620(idx, 4294967295) != 0 and m.u8(_JQ_RULES) & 32:
				return 1
			return 0
		on = int(m.u32(_JQ_RULES) & 4 != 0)
	if f402700(idx) & 65535 == 3 or f598b50(p, z, idx) != 0:
		var rules: = m.u32(_JQ_RULES)
		if rules & 16 or rules & 65536:
			on = 1
	if f4022e0(idx) & 65535 == 1033 and f5699c0(751) == 0:
		on = 0
	match f402700(idx) & 65535:
		2:
			if m.u32(_JQ_RULES) & 131072:
				on = 1
		4:
			match f4025d0(idx) & 65535:
				21:
					if m.u32(_JQ_RULES) & 524288:
						on = 1
				22:
					if m.u32(_JQ_RULES) & 262144:
						on = 1
	if f4022e0(idx) & 65535 == 1539:
		on = 0
	return on





func f598d70() -> int:
	var locked: = (m.u32(_JQ_RULES) >> 19) & 1
	var b3: = 0
	var b2: = 0
	var b4: = 0
	var b5: = 0
	if f5699c0(751) != 0:
		b3 = 1
	elif locked == 0:
		if f569b00(1033) != 0:
			b3 = 1
		else:
			b2 = int(f569b00(1154) != 0)
			b4 = int(f569b00(1537) != 0)
			b5 = int(f569b00(1530) != 0)
	f5798f0(3, b3)
	f5798f0(2, b2)
	f5798f0(4, b4)
	f5798f0(5, b5)
	var changed: = 0
	for q in 2:
		for z in 11:
			var at: = JoeyMem.zone(q, z)
			var index: = m.u32(at) & 4095
			if index == 0 or m.u8(at + JoeyMem.Z_FLAGS) & 2 == 0:
				continue
			var off: = f598c40(q, z, index)
			var status: = m.u8(at + JoeyMem.Z_STATUS)
			if off == 0:
				if status & 32:
					f579990(q, z, 5, 0)
					changed = 1
					f59d370(q, z)
			elif status & 32 == 0:
				f579990(q, z, 5, 1)
				changed = 1
	return changed



func f598ed0(idx: int) -> int:
	if m.u32(_JQ_ID_TABLE) & 67100672 == 0:
		return 4294967295
	var at: = _JQ_ID_TABLE
	var i: = 0
	while true:
		var card_id: = f4022e0(idx) & 65535
		if (m.u32(at) >> 13) & 8191 == card_id:
			return i
		at += 4
		i += 1
		if m.u32(at) & 67100672 == 0:
			break
	return 4294967295




func f598f30(p: int, k: int) -> int:
	var pl: = JoeyMem.pl(p)
	var i: = 0
	while i < m.u8(pl + JoeyMem.P_HAND_N):
		var at: = pl + JoeyMem.P_HAND + i * 4
		var card_id: = f4022e0(m.u16(at) & 4095) & 65535
		if card_id == m.u32((_JQ_ID_TABLE + k * 4) & 4294967295) & 8191:
			if f56b440(m.u32(at) & 4095, 4294967295) == 0:
				return 1
		i = (i + 1) & 65535
	return 0



func f598ff0(p: int, index: int) -> int:
	var pl: = JoeyMem.pl(p)
	if m.u8(pl + JoeyMem.P_HAND_N) == 0:
		return 0
	var target: = index & 65535
	var sum: = 0
	var found: = false
	var i: = 0
	while true:
		var card: = m.u16(pl + JoeyMem.P_HAND + i * 4) & 4095
		if found or card != target:
			sum += f4026c0(card) & 65535
			if target == card:
				found = true
		else:
			found = true
		i += 1
		if m.u8(pl + JoeyMem.P_HAND_N) <= i:
			return sum & 4294967295
	return 0





func f59c8d0(p: int, z: int) -> int:
	var at: = (JoeyMem.zone(p, 0) + z * JoeyMem.ZONE_SIZE) & 4294967295
	var fl: = m.u16(at + JoeyMem.Z_FLAGS)
	if fl & 512 or fl & 60 >= 16:
		return 0
	if m.u8(at + JoeyMem.Z_STATUS) & 32:
		f5b9170(_jq_op(p, 139), z, 1, 0)
		return 0
	f578390(p, m.u16(at) & 4095, z)
	f5b9170(_jq_op(p, 139), z, 1, 0)
	for q in 2:
		for zz in 5:
			var qat: = JoeyMem.zone(q, zz)
			if m.u32(qat) & 4095 == 0 or m.u8(qat + JoeyMem.Z_FLAGS) & 2 == 0:
				continue
			if f56f6d0(q, zz) & 65535 != 2:
				continue
			if _s32(f56dc10(q, zz, p, z)) < 0:
				continue
			f5747e0(p, ((z & 255) << 8) | (p & 255), ((zz & 255) << 8) | q, 6)
	return 0
