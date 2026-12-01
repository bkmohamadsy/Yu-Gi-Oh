class_name JoeyPortN
extends JoeyPortM








const _JN_MARKS: = 10844144
const _JN_TURN: = 10844154



static func _jn_side(p: int) -> int:
	return 32768 if (p & 4294967295) != 0 else 0



static func _jn_key_hi(e: int) -> int:
	return (JoeyMem.ident(e) & 255) << 8



func _jn_hand_n(p: int) -> int:
	return m.u8(JoeyMem.pl(p) + JoeyMem.P_HAND_N)



func _jn_bound_live(p: int, z: int) -> bool:
	var at: = JoeyMem.zone(p, z)
	var status: = m.u32(at + JoeyMem.Z_STATUS)
	return ((m.u8(at + 6) >> 1) & ~ (status >> 5) & ~ (status >> 1) & 1) != 0



func f575160(a: int, b: int, c: int) -> int:
	f5b9170(_jn_side(a) | 128, b, c, 256)
	return 0



func f575190(p: int, z: int, a: int, b: int, e: int) -> int:
	if (f4025d0(e) & 65535) == 22 and f56c460(p, z) != 0:
		return 0
	return f575210(p, z, a, b, 0)



func f5751e0(ptr: int, a: int, b: int, c: int, d: int) -> int:
	return f575190(a, b, c, d, m.u16(ptr))





func f575210(p: int, z: int, face: int, check: int, notify: int) -> int:
	var at: = JoeyMem.zone(p, z)
	var index: = m.u16(at) & 4095
	if _s32(z) >= 5 or index == 0:
		return 0
	var flags: = m.u16(at + 6)
	var up: = (flags >> 1) & 1
	var down: = ( ~ flags) & 1
	var hi: = (((((((up ^ face) & 1) << 1) | down) << 4) | (z & 15)) << 1 | (p & 1)) & 255
	var word: = ((hi << 8) | (z & 33023)) & 65535
	word ^= ((JoeyMem.ident(m.u32(at)) ^ z) & 255)
	f5b9170(_jn_side(p) | 127, z, face, notify)
	if notify != 0:
		f579990(p, z, 17, 1)
	var chain: = (((z & 31) | (p << 15) | 5152) << 16 | index) & 4294967295
	if (face == 0) != (up == 0):
		var card_id: = f4022e0(index) & 65535
		var hit: = card_id == 94
		if down != 0:
			hit = card_id == 119 or card_id == 161 or card_id == 496
		if hit:
			f5ba490(chain, word & 255, word)
	if check != 0:
		if face == 0:
			return 1
		if up == 0 and f567620(index, 0) != 0 and f5699c0(1530) == 0:
			f5ba490(chain, word & 255, word)
	if face != 0 and up != 0:
		f598590(m.u8(_JN_TURN) & 1, 8, word)
	return 1




func f5754a0(p: int, z: int, e: int) -> int:
	var free: = f5699c0(1151) == 0
	if (f4025d0(e) & 65535) == 22 and f56c460(p, z) != 0:
		return 0
	var flags: = m.u16(JoeyMem.zone(p, z) + 6)
	if free and (flags & 2) != 0:
		if (flags & 1) != 0:
			f574f70(p, z, 0, e)
			return 0
		f575190(p, z, 1, 0, e)
		return 0
	if (m.u8(JoeyMem.zone(p, z) + 6) & 1) == 0:
		f575190(p, z, 0, 0, e)
	return 0





func f575570(a: int, b: int) -> int:
	var p: = a & 255
	var z: = (a >> 8) & 255
	var q: = b & 255
	var qz: = (b >> 8) & 255
	if p == q:
		return 0
	var at: = JoeyMem.zone(p, z)
	if (m.u8(at + 6) & 2) == 0:
		return 0
	var i: = 0
	while i < m.u16(at + JoeyMem.Z_LINKS_N):
		var ref: = m.u16(at + JoeyMem.Z_LINK_REF + i * 2)
		if (m.u8(at + JoeyMem.Z_LINK_KIND + i * 2) & 15) == 1:
			var rp: = ref & 255
			var rz: = ref >> 8
			if (f4022e0(m.u16(JoeyMem.zone(rp, rz)) & 4095) & 65535) == 1548:
				f5b9170(_jn_side(rp) | 138, rz, 0, 0)
		i += 1
	var card_id: = f4022e0(m.u16(at) & 4095) & 65535
	if card_id != 483 and card_id != 546:
		return 0
	if qz >= 5 or (m.u8(at + 7) & 2) == 0:
		return 0
	f578390(q, m.u16(at) & 4095, qz)
	if card_id == 483:
		f5784e0(q, 2000)
	else:
		f5787f0(p, 3000)
	f5b9170(_jn_side(q) | 148, qz, 0, 0)
	return 0



func f575750(_unused: int, a: int, b: int) -> int:
	if (m.u32(JoeyMem.zone(a & 1, (a >> 8) & 255)) & 4095) != 0\
	and (m.u32(JoeyMem.zone(b & 1, (b >> 8) & 255)) & 4095) == 0:
		f5b9170(_jn_side(a & 255) | 131, a, b, 0)
		f575570(a, b)
	return 0




func f575800(side: int, a: int, b: int) -> int:
	if (m.u16(JoeyMem.zone(a & 1, (a >> 8) & 255)) & 4095) != 0\
	and (m.u16(JoeyMem.zone(b & 1, (b >> 8) & 255)) & 4095) != 0:
		f5b9170(_jn_side(side) | 133, a, b, 0)
		f575570(a, b)
		f575570(b, a)
	return 0




func f5758a0(p: int, i: int, flag: int) -> int:
	var e: = m.u32(f5700f0(p, 11, i))
	var bit: = (e >> 12) & 1
	f5b9170(142, _jn_key_hi(e) | ((p & 1) | 22), (int(flag == 0) << 8) | (bit | 26), 0)
	return 0




func f575900(p: int, k: int, flag: int) -> int:
	if _s32(f568ad0(p, k)) < 0:
		return 0
	var dest: = 13 - int(f567ad0(f568b90(k)) != 0)
	var b: = ((((dest & 127) | (int(flag == 0) << 7)) << 1) | (p & 1)) & 65535
	f5b9170(142, ((k & 255) << 8) | ((p & 1) | 28), b, 0)
	return 0



func f575970(p: int, i: int, d: int) -> int:
	return f5759a0(p, i, f5700f0(p, 11, i), d)




func f5759a0(p: int, i: int, ptr: int, d: int) -> int:
	if _s32(i) < 0:
		return 0
	f575af0(p, ptr, int(d != 0))
	if (p & 4294967295) == ((m.u32(ptr) >> 12) & 1):
		f59ce90(p, 1)
	f59d240(p)
	f598590(m.u8(_JN_TURN) & 1, 30, p & 255)
	return 0




func f575a10(p: int, i: int) -> int:
	if _s32(i) < 0:
		return 0
	var ptr: = f5700f0(p, 11, i)
	f5759a0(p, i, ptr, 0)
	if f570c70(p, JoeyMem.ident(m.u32(ptr))) != 0:
		f578400(p, f402460(1091))
		f5784e0(p, 2000)
	return 0



func f575a80(p: int, ptr: int, c: int) -> int:
	var e: = m.u32(ptr)
	var bit: = (e >> 12) & 1
	var banished: = m.u8(JoeyMem.pl(bit) + JoeyMem.P_BANISH_N)
	f5b9170(142, _jn_key_hi(e) | ((p & 1) | 22), (banished << 8) | (bit | 30), c)
	return 0





func f575af0(p: int, ptr: int, c: int) -> int:
	if f5699c0(1107) != 0:
		f575a80(p, ptr, c)
		return 0
	var e: = m.u32(ptr)
	var bit: = (e >> 12) & 1
	f5b9170(142, _jn_key_hi(e) | ((p & 1) | 22), bit | 284, c)
	var card_id: = f4022e0(m.u16(ptr) & 4095) & 65535
	var hit: = card_id == 478 or card_id == 1042 or card_id == 1242
	if card_id == 533 or card_id == 462:
		hit = (c & 1) != 0 and ((m.u32(ptr) >> 12) & 1) == (p & 4294967295)
	if hit:
		var v: = m.u32(ptr)
		f5ba490((((v & 4294965193) << 19) | (v & 4095) | 1045299200) & 4294967295, JoeyMem.ident(v), 0)
	f59d6e0((m.u32(ptr) >> 12) & 1, 1)
	f598590(m.u8(_JN_TURN) & 1, 31, (JoeyMem.ident(m.u32(ptr)) & 65535) | (int((c & 1) != 0) << 16))
	return 0




func f575c40(p: int, ptr: int) -> int:
	if _s32(f56cb40(p, ptr)) < 0:
		return 0
	var hand: = _jn_hand_n(p)
	var dest: = 11 + int(f567ad0(m.u16(ptr) & 4095) != 0)
	var b: = ((((dest & 127) | (hand << 7)) << 1) | (p & 1)) & 65535
	f5b9170(142, _jn_key_hi(m.u32(ptr)) | ((p & 1) | 28), b, 0)
	if f567ad0(m.u16(ptr) & 4095) == 0:
		var card_id: = f4022e0(m.u16(ptr) & 4095)
		f5b9170(_jn_side(p) | 31, card_id, _jn_hand_n(p), 0)
	return 1




func f575d50(e: int, p: int, ptr: int) -> int:
	if _s32(f56cb40(p, ptr)) < 0:
		return 0
	var foreign: = int((m.u8(e + 2) & 1) != (p & 4294967295))
	var hand: = _jn_hand_n(p)
	var dest: = 11 + int(f567ad0(m.u16(ptr) & 4095) != 0)
	var b: = ((((dest & 127) | (hand << 7)) << 1) | (p & 1)) & 65535
	f5b9170(142, _jn_key_hi(m.u32(ptr)) | ((p & 1) | 28), b, foreign)
	if f567ad0(m.u16(ptr) & 4095) == 0:
		var owner: = m.u8(e + 2) & 1
		var card_id: = f4022e0(m.u16(ptr) & 4095)
		f5b9170(((m.u16(e + 2) & 1) << 15) | 31, card_id, _jn_hand_n(owner), 0)
	return 1




func f575e80(e: int, p: int, ptr: int) -> int:
	if _s32(f56cb40(p, ptr)) < 0:
		return 0
	var foreign: = int((m.u8(e + 2) & 1) != ((1 - p) & 4294967295))
	var other: = ( ~ p) & 1
	var hand: = _jn_hand_n(other)
	var dest: = 11 + int(f567ad0(m.u16(ptr) & 4095) != 0)
	var b: = ((((dest & 127) | (hand << 7)) << 1) | other) & 65535
	f5b9170(142, _jn_key_hi(m.u32(ptr)) | ((p & 1) | 28), b, foreign)
	if f567ad0(m.u16(ptr) & 4095) == 0:
		var rival: = 1 - (m.u8(e + 2) & 1)
		var card_id: = f4022e0(m.u16(ptr) & 4095)
		f5b9170(_jn_side(rival) | 31, card_id, _jn_hand_n(rival), 0)
	return 1




func f575fe0(p: int, ptr: int, c: int) -> int:
	f5687d0(JoeyMem.ident(m.u32(ptr)))
	var e: = m.u32(ptr)
	f5b9170(142, _jn_key_hi(e) | ((p & 1) | 28), (p & 1) | 286, int(c != 0))
	return 0




func f576050(p: int, card_id: int) -> int:
	var pl: = JoeyMem.pl(p)
	if (m.u16(pl + JoeyMem.P_HAND_N) & 65280) == 0:
		return 0
	var at: = pl + JoeyMem.P_DECK
	var i: = 0
	while true:
		if (f4022e0(m.u16(at) & 4095) & 65535) == (card_id & 65535):
			var e: = m.u32(at)
			f5b9170(142, _jn_key_hi(e) | ((p & 1) | 26), (m.u8(pl + JoeyMem.P_HAND_N) << 8) | ((p & 1) | 22), 0)
			return 1
		i += 1
		at += 4
		if i >= (m.u16(pl + JoeyMem.P_HAND_N) >> 8):
			break
	return 0




func f576110(a: int, b: int, c: int, d: int, e: int, f: int, g: int) -> int:
	var x: = ((((b & 127) | ((c & 255) << 7)) << 1) | (a & 1)) & 65535
	var y: = (((e & 127) << 1) | (d & 1)) & 65535
	f5b9170(144, x, y, ((g & 255) << 8) | (f & 255))
	return 0




func f576170(p: int, mask: int) -> int:
	var r: = rng.rand()
	var count: = 0
	for i in 5:
		var at: = JoeyMem.zone(p, i)
		var flags: = m.u16(at + 6)
		if (m.u32(at) & 4095) == 0 or (flags & 2) != 0 or (flags & 1) == 0:
			mask &= ~ (1 << i)
		else:
			count += 1
	if count > 1:
		f5b9170(_jn_side(p) | 174, r, r >> 16, mask)
	return 0





func f576200(e: int, p: int, z: int, flag: int) -> int:
	var at: = JoeyMem.zone(p, z)
	var index: = m.u32(at) & 4095
	if index == 0:
		return 0
	if (m.u32(_JN_MARKS) & (1 << (((p << 4) + z) & 31))) != 0:
		return 0
	if (f4025d0(m.u16(e)) & 65535) == 22 and f56c460(p, z) != 0:
		return 0
	if (m.u8(e + 4) & 16) != 0 and flag != 0:
		var desc: = m.u16(e + 2)
		var rival: = 1 - (((desc >> 14) & 1) ^ (desc & 1))
		if (p & 4294967295) == rival and _s32(z) >= 5 and (f4025d0(index) & 65535) == 21:
			if (f4022e0(index) & 65535) != 689 or (m.u8(at + JoeyMem.Z_STATUS) & 4) == 0:
				return 0
	return 1



func f576300(e: int, mask: int, flag: int) -> int:
	var result: = 0
	for p in 2:
		for z in 11:
			var bit: = 1 << ((p * 16 + z) & 31)
			if (mask & bit) != 0 and f576200(e, p, z, flag) != 0:
				result |= bit
	return result






func f576360(p: int, z: int, deep: int, e: int) -> int:
	var index: = f570230(p, z, 0)
	if (f4025d0(e) & 65535) == 22 and f56c460(p, z) != 0:
		return 0
	if (index & 65535) == 0:
		return 0
	var shift: = (p << 4) & 4294967295
	var bit: = 1 << ((shift + z) & 31)
	var marks: = m.u32(_JN_MARKS)
	if (bit & marks) != 0:
		return 0
	m.set_u32(_JN_MARKS, marks | bit)
	var card_id: = f4022e0(index) & 65535
	if card_id == 1160:
		if deep != 0 and _jn_bound_live(p, z):
			var ref: = f56b250(p, z)
			if (ref & 65535) != 65535:
				var rp: = ref & 255
				var rz: = (ref >> 8) & 255
				var at: = JoeyMem.zone(rp, rz)
				if (m.u32(at) & 4095) != 0 and (m.u8(at + 6) & 2) != 0:
					f576360(rp, rz, 1, index & 65535)
	elif card_id == 954:
		if deep != 0:
			for q in 2:
				for k in 5:
					var at: = JoeyMem.zone(q, k)
					if (m.u8(at + 6) & 2) != 0 and f5675f0(m.u16(at) & 4095) != 0:
						var v: = m.u32(at)
						if f56b440(v & 4095, JoeyMem.ident(v)) == 0:
							f576360(q, k, 1, index & 65535)
	elif card_id == 1095:
		if _jn_bound_live(p, z):
			var ref: = f56b250(p, z)
			if (ref & 65535) != 65535:
				f576360(ref & 255, (ref >> 8) & 255, 1, index & 65535)
	elif card_id == 1528 or (card_id > 1540 and card_id <= 1544):
		if _s32(z) >= 5 and (m.u8(JoeyMem.zone(p, z) + 6) & 2) != 0 and f5699a0(p, 1528) != 0:
			for k in range(5, 10):
				var at: = JoeyMem.zone(p, k)
				if k == (z & 4294967295) or (m.u32(at) & 4095) == 0 or (m.u8(at + 6) & 2) == 0:
					continue
				var other: = f4022e0(m.u16(at) & 4095) & 65535
				if other == 1528 or (other > 1540 and other <= 1544):
					f576360(p, k, 1, f402460(1528) & 65535)
	if (z & 4294967295) == 10 and (m.u8(JoeyMem.zone(p, 10) + 6) & 2) != 0:
		var rival: = JoeyMem.zone((-1 - p) & 1, 10)
		var go: = (m.u32(rival) & 4095) == 0 or (m.u8(rival + 6) & 2) == 0\
		or ((1 << ((26 - shift) & 31)) & m.u32(_JN_MARKS)) != 0
		if go and (f4022e0(index) & 65535) == 333:
			for q in 2:
				for k in range(5, 11):
					var at: = JoeyMem.zone(q, k)
					if (f4022e0(m.u16(at) & 4095) & 65535) == 1423 and (m.u8(at + 6) & 2) != 0\
					and (m.u8(at + JoeyMem.Z_STATUS) & 32) == 0:
						f576360(q, k, 1, index & 65535)
	var zone: = JoeyMem.zone(p, z)
	var i: = 0
	while i < m.u16(zone + JoeyMem.Z_LINKS_N):
		var ref: = m.u16(zone + JoeyMem.Z_LINK_REF + i * 2)
		var rp: = ref & 255
		var rz: = ref >> 8
		match m.u8(zone + JoeyMem.Z_LINK_KIND + i * 2) & 15:
			1, 4, 5:
				if (m.u32(JoeyMem.zone(rp, rz)) & 4095) != 0:
					f576360(rp, rz, 1, 0)
			2, 6, 7:
				var at: = JoeyMem.zone(rp, rz)
				var other: = f4022e0(m.u16(at) & 4095) & 65535
				var free: = (m.u8(at + JoeyMem.Z_STATUS) & 32) == 0
				if other == 1244 or other == 1417:
					if free:
						f576360(rp, rz, 1, 0)
				elif other == 348 or other == 1095:
					if free and deep != 0:
						f576360(rp, rz, 1, 0)
		i += 1
	return 0
