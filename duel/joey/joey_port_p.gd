class_name JoeyPortP
extends JoeyPortO






static func _jp_bit(p: int, z: int) -> int:
	return 1 << (((p << 4) + z) & 31)



func _jp_info(card: int, side: int) -> int:
	var at: = m.local(20)
	m.set_u16(at, card)
	m.set_u16(at + 2, side)
	return at


static func _jp_hi(p: int) -> int:
	return 32768 if p != 0 else 0



func f577880(info: int, p: int, z: int) -> int:
	var bit: = _jp_bit(p, z)
	return int(f576940(info, bit) & bit != 0)



func f5778b0(info: int, p: int, z: int) -> int:
	var bit: = _jp_bit(p, z)
	return int(f576960(info, bit, 14, 10) & bit != 0)



func f5778f0(p: int, z: int, flags: int) -> int:
	var bit: = _jp_bit(p, z)
	var info: = _jp_info(0, p & 1)
	return int(f576960(info, bit, 15, flags) & bit != 0)



func f577950(info: int, p: int, z: int, flags: int) -> int:
	var bit: = _jp_bit(p, z)
	return int(f576960(info, bit, 15, flags) & bit != 0)



func f577990(info: int, p: int, z: int) -> int:
	var bit: = _jp_bit(p, z)
	return int(f576960(info, bit, 11, 0) & bit != 0)



func f5779d0(p: int, z: int, side: int, card: int) -> int:
	var bit: = _jp_bit(p, z)
	var info: = _jp_info(card, (side ^ p) & 1)
	return int(f576960(info, bit, 11, 0) & bit != 0)



func f577a40(info: int, mask: int) -> int:
	return f576960(info, mask, 11, 0)



func f577a60(info: int, p: int, z: int) -> int:
	var bit: = _jp_bit(p, z)
	return int(f576960(info, bit, 13, 0) & bit != 0)



func f577aa0(info: int, mask: int) -> int:
	return f576960(info, mask, 13, 0)



func f577ac0(info: int, p: int, z: int) -> int:
	var bit: = _jp_bit(p, z)
	var e: = m.u32((10837364 + z * 144 + (p & 1) * JoeyMem.PLAYER_SIZE) & 4294967295)
	var flags: = 0 if ((e >> 12) & 1) != (p & 4294967295) else 131072
	return int(f576960(info, bit, 13, flags) & bit != 0)



func f577b30(p: int, z: int) -> int:
	var bit: = _jp_bit(p, z)
	var info: = _jp_info(0, p & 1)
	return int(f576960(info, bit, 14, 4096) & bit != 0)



func f577b90(p: int, z: int) -> int:
	var bit: = _jp_bit(p, z)
	var info: = _jp_info(0, p & 1)
	return int(f576960(info, bit, 14, 32) & bit != 0)



func f577bf0(p: int, z: int, side: int, card: int) -> int:
	var bit: = _jp_bit(p, z)
	var info: = _jp_info(card, (side ^ p) & 1)
	return int(f576960(info, bit, 14, 0) & bit != 0)



func f577c60(info: int, p: int, z: int) -> int:
	var bit: = _jp_bit(p, z)
	return int(f576960(info, bit, 14, 0) & bit != 0)



func f577ca0(info: int, p: int, z: int, owner: int, kind: int) -> int:
	var bit: = _jp_bit(p, z)
	var flags: = 131072 if (p & 4294967295) != (owner & 4294967295) else 0
	return int(f576960(info, bit, kind, flags) & bit != 0)




func f577cf0(p: int, z: int, at: int, tribute: int, desc: int) -> int:
	if m.u32(at) & 4095 == 0:
		return 0
	if _s32(z) >= 5:
		return 0
	var hi: = _jp_hi(p)
	var t: = int(tribute != 0)
	if is_token(m.u32(at) & 4095):
		f5b9170(hi | 124, z, 0, t)
	elif f5699c0(1107) != 0:
		f5b9170(hi | 124, z, 1, t)
	else:
		f5b9170(hi | 124, z, 0, t)
		f59d6e0((m.u32(at) >> 12) & 1, 1)
		var card_id: = f4022e0(m.u16(at) & 4095) & 65535
		var notify: = false
		match card_id:
			47, 303, 310, 312, 313, 320, 478, 573, 1042, 1044, 1108, \
			1110, 1114, 1115, 1117, 1119, 1120, 1123, 1242, 1257, 1405:
				notify = true
			461, 1116:
				notify = m.u8(at + 7) & 2 == 0
			1514:
				var e: = m.u32(at)
				var own: = (e >> 12) & 1
				if (p & 4294967295) == own and tribute != 0\
				and f56b440(e & 4095, own + ((e >> 24) & 127) * 2) == 0:
					e = m.u32(at)
					f5783c0(p, 14, m.u16(at) & 4095, JoeyMem.ident(e))
					e = m.u32(at)
					var b: = ((((e >> 24) & 127) << 1) + ((e >> 12) & 1)) & 255
					f579790(p, m.u16(at) & 4095, (b << 8) | 3)
		if notify:
			var e: = m.u32(at)
			f5ba490((((e & 4294964553) << 19) | (e & 4095) | 709754880) & 4294967295, JoeyMem.ident(e), desc)
	if f4022e0(m.u16(at) & 4095) & 65535 == 1241:
		var e: = m.u32(at)
		f5ba490(((e & 4095) | ((p << 31) & 4294967295) | 710868992) & 4294967295, JoeyMem.ident(e), desc)
	f598590(m.u8(JoeyMem.TURN) & 1, 21, desc)
	f577280(at, p, z, t + 6)
	return 0



func _jp_detached(idx: int) -> Array:
	var w: = m.u32(JoeyMem.BATTLE) & 65535
	if idx == 0:
		return [w & 1, (w >> 8) & 7]
	return [(w >> 1) & 1, (w >> 11) & 7]




func f578030(info: int, idx: int) -> int:
	var d: = _jp_detached(idx)
	var side: int = d[0]
	var loc: int = d[1]
	var at: = (JoeyMem.DETACHED + idx * 144) & 4294967295
	var index: = m.u16(at) & 4095
	if f4025d0(m.u16(info)) & 65535 == 22 and f56c460(side, loc) != 0:
		return 0
	if index == 0:
		return 0
	var v453: = f5699c0(1107)
	var guarded: = int(_s32(v453) > 0)
	var to_grave: = 0
	if guarded == 0 and not is_token(index):
		to_grave = 1
	var e: = m.u32(at)
	var other: = int((m.u8(info + 2) & 1) != side)
	var fl: = m.u16(at + 6)
	var c: = ((15 - to_grave) & 15) << 1 | ((other ^ side) & 1)
	c = (c << 2) | (fl & 2)
	c = (c << 2) | (fl & 1) | 2
	c = (c << 4) | (loc & 15)
	c = (c << 1) | (side & 1)
	var desc: = ((c << 8) | (JoeyMem.ident(e) & 255)) & 4294967295
	var how: = 3 if other != 0 else 2
	f5b9170(_jp_hi(side) | 121, ((loc & 255) << 8) | 255, (( - guarded) & 15) + 1, how)
	if to_grave:
		f59d6e0((m.u32(at) >> 12) & 1, 1)
	f576f40(desc, at)
	if not is_token(index):
		f598590(m.u8(JoeyMem.TURN) & 1, 28, desc)
	f577280(at, side, loc, how)
	return 1




func f578250(info: int, idx: int, flags: int) -> int:
	var d: = _jp_detached(idx)
	var side: int = d[0]
	var loc: int = d[1]
	var at: = (JoeyMem.DETACHED + idx * 144) & 4294967295
	var index: = m.u16(at) & 4095
	if f4025d0(m.u16(info)) & 65535 == 22 and f56c460(side, loc) != 0:
		return 0
	if index == 0:
		return 0
	if is_token(index):
		f5b9170(_jp_hi(side) | 121, ((loc & 255) << 8) | 255, 1, 0)
	else:
		if (m.u8(info + 2) & 1) != side:
			flags |= 1
		var b: = ((m.u32(at) >> 12) & 1) | 286
		var a: = ((((loc & 127) | 65408) << 1) | (side & 1)) & 65535
		f5b9170(143, a, b, flags)
	f577280(at, side, loc, flags)
	return 1



func f578390(p: int, index: int, where: int) -> int:
	return f5b9170(_jp_hi(p) | 114, f4022e0(index), where, 0)



func f5783c0(p: int, loc: int, index: int, ident: int) -> int:
	return f5b9170(_jp_hi(p) | 114, f4022e0(index), ((ident & 255) << 8) | (loc & 255), 0)



func f578400(p: int, index: int) -> int:
	return f5b9170(_jp_hi(p) | 115, f4022e0(index), 1, 0)



func f578430(p: int, index: int) -> int:
	return f5b9170(_jp_hi(p) | 117, f4022e0(index), 1, 0)



func f578460(p: int, amount: int) -> int:
	if amount & 4294967295 == 0:
		return 0
	if _s32(amount) > 65535:
		amount = 65535
	return f5b9170(_jp_hi(p) | 67, amount, 0, 0)



func f5784a0(p: int, amount: int) -> int:
	if amount & 4294967295 == 0:
		return 0
	if _s32(amount) > 65535:
		amount = 65535
	return f5b9170(_jp_hi(p) | 67, amount, 0, 1)




func f5784e0(p: int, amount: int) -> int:
	if amount & 4294967295 == 0:
		return 0
	if _s32(amount) > 65535:
		amount = 65535
	f5b9170(_jp_hi(p) | 67, amount, 0, 1)
	return f598590(m.u8(JoeyMem.TURN) & 1, 16, ((p & 65535) << 16) | (amount & 65535))





func f578540(p: int, amount: int, src: int, dst: int) -> int:
	if amount & 4294967295 == 0:
		return 0
	if _s32(amount) > 65535:
		amount = 65535
	var low: = amount & 65535
	var w: = m.u16(dst)
	var v: = 0
	if w & 64:
		var s: = m.u16(src)
		v = ((((s & 14) << 3) | (s & 1)) << 16) | low
		v = ((16777216 - ((w & 1) << 24)) ^ v) & 268435455
		v |= 1342177280
	elif w & 128:
		var c: = w & 1
		v = (((((c | 80) << 5) | (w & 14)) << 3) | c) << 16 | low
	else:
		var s: = m.u16(src)
		var x: = ((((w & 14) << 3) | (w & 1)) << 5) | (s & 14)
		v = (((x << 3) | (s & 1)) << 16) | low
	v &= 4294967295
	f5b9170(_jp_hi(p) | 67, amount, 0, 1)
	if ((v >> 8) & 983040) != (v & 983040):
		var card_id: = f4022e0(m.u16(src + 2)) & 65535
		if card_id in [522, 113, 219, 1328, 1511]:
			var a: = ((((v & 4294916160) | 14400) << 15) | ((v >> 4) & 983040) | m.u16(src + 2)) & 4294967295
			f5ba490(a, m.u8(src + 1), v)
		if ((v >> 16) & 15) != (p & 4294967295):
			var q: = (-1 - p) & 1
			for z in range(5, 11):
				var at: = JoeyMem.zone(q, z)
				var index: = m.u32(at) & 4095
				if f4022e0(index) & 65535 != 1045:
					continue
				var st: = m.u32(at + 140)
				if ((m.u8(at + 6) >> 1) & ~ (st >> 5) & ~ (st >> 1)) & 1 == 0:
					continue
				var e: = m.u32(at)
				var hi: = 2147483648 if (p + 1) & 1 else 0
				f5ba490((((z & 31) | 7200) << 16) | hi | index, JoeyMem.ident(e), v)
	if s16(f4022e0(m.u16(dst + 2))) == 730 and m.u8(dst) & 192 == 0:
		var q: = (v >> 24) & 15
		var zz: = v >> 28
		if f56d560(q, zz) & 65535 != 65535:
			f578390(q, m.u16(dst + 2), zz)
			f5784e0((1 - q) & 4294967295, v & 65535)
	return f598590(m.u8(JoeyMem.TURN) & 1, 14, v)




func f5787f0(p: int, amount: int) -> int:
	if amount & 4294967295 == 0:
		return 0
	if _s32(amount) > 65535:
		amount = 65535
	f5b9170(_jp_hi(p) | 66, amount, 0, 1)
	f598590(m.u8(JoeyMem.TURN) & 1, 17, ((p & 65535) << 16) | (amount & 65535))
	return f59da10(p)





func f578860(p: int, n: int, reveal: int) -> int:
	var count: = m.u8(JoeyMem.pl(p) + JoeyMem.P_HAND_N)
	var info: = (((1 - p) & 255) << 16) | (p & 255)
	var has294: = f5709d0(p, 660)
	var sent_spell: = false
	if n & 4294967295 == 0:
		return 0
	if has294 != 0:
		f578400((1 - p) & 4294967295, f402460(660))
	if _s32(n) > 0:
		var at: = JoeyMem.pl(p) + JoeyMem.P_DECK
		var hi: = _jp_hi(p)
		var left: = _s32(n)
		while left != 0:
			f5b9170(hi | 97, 1, 1, 0)
			if f4022e0(m.u16(at) & 4095) & 65535 == 762 and f570be0(p, at) != 0:
				var e: = m.u32(at)
				var r: = f5ba490(((e & 4095) | ((p << 31) & 4294967295) | 912195584) & 4294967295, JoeyMem.ident(e), info)
				if r == 0:
					f574960(p, 11, (f570be0(p, at) - 1) & 4294967295)
				count += 1
			elif reveal == 0 and has294 == 0:
				count += 1
			else:
				var index: = m.u16(at) & 4095
				f578430(p, index)
				f5b9170(hi | 31, f4022e0(index), count, 0)
				if has294 != 0 and f402690(index) != 0 and f4027b0(index) & 65535 >= 1500:
					f579310(p, count, at, 1)
				elif reveal != 0 and f4025d0(index) & 65535 == 22:
					f5759a0(p, count, at, 1)
					sent_spell = true
				else:
					count += 1
			at += 4
			left -= 1
	var q: = (-1 - p) & 1
	for z in range(5, 10):
		var at: = JoeyMem.zone(q, z)
		if f4022e0(m.u16(at) & 4095) & 65535 != 1141:
			continue
		var st: = m.u32(at + 140)
		if ((m.u8(at + 6) >> 1) & ~ (st >> 5) & ~ (st >> 1)) & 1 == 0:
			continue
		var e: = m.u32(at)
		var hi: = 2147483648 if (p + 1) & 1 else 0
		f5ba490((((z & 31) | 13856) << 16) | hi | (e & 4095), JoeyMem.ident(e), info)
	f579810()
	f59d560(p)
	if not sent_spell:
		f598590(m.u8(JoeyMem.TURN) & 1, 27, info)
	return f579890()



func f578b60(p: int, n: int) -> int:
	return f578860(p, n, 0)



func f578b80(p: int, n: int) -> int:
	return f5b9170(_jp_hi(p) | 98, n, 1, 0)





func f578bb0(p: int, n: int, flag: int) -> int:
	var own: = 0
	var deck: = m.u8(JoeyMem.pl(p) + JoeyMem.P_DECK_N)
	if _s32(n) >= deck:
		n = deck
	if f5699c0(1107) != 0:
		return f578b80(p, n)
	f5b9170(_jp_hi(p) | 98, n, 0, flag)
	if _s32(n) > 0:
		var at: = JoeyMem.pl(p) + JoeyMem.P_DECK
		var left: = _s32(n)
		while left != 0:
			own = (own + ((((m.u32(at) >> 12) & 1) ^ p) & 4294967295)) & 4294967295
			var card_id: = f4022e0(m.u16(at) & 4095) & 65535
			if card_id == 1042 or card_id == 478 or card_id == 1242 or (card_id == 198 and flag != 0):
				var e: = m.u32(at)
				f5ba490(((e & 4095) | ((p << 31) & 4294967295) | 978190336) & 4294967295, JoeyMem.ident(e), 0)
			at += 4
			left -= 1
	f59d6e0(p, (n - own) & 4294967295)
	f59d6e0((1 - p) & 4294967295, own)
	return f598590(m.u8(JoeyMem.TURN) & 1, 29, 0)
