class_name JoeyPortO
extends JoeyPortN





const _JO_DESTROYING: = 10844144



func f576940(info: int, mask: int) -> int:
	return f576960(info, mask, 14, 2)





func f576960(info: int, mask: int, kind: int, flags: int) -> int:
	var old: = m.u32(_JO_DESTROYING)
	var face: = (flags >> 1) & 1
	var hit: = f576300(info, mask, face) & 4294967295
	for i in 2:
		var q: = (m.u8(JoeyMem.TURN) & 1) ^ i
		for z in 11:
			if hit & (1 << (((q << 4) + z) & 31)):
				f576360(q, z, face, m.u16(info))
	if m.u32(_JO_DESTROYING) != 0:
		f598d70()
		if f5699c0(1107) != 0:
			flags |= 65536
		f579810()
		m.set_u32(_JO_DESTROYING, hit | old)
		for i in 2:
			var q: = (m.u8(JoeyMem.TURN) & 1) ^ i
			for z in 11:
				var bit: = 1 << (((q << 4) + z) & 31)
				if hit & bit == 0:
					continue
				var k: = kind
				if f567ad0(m.u16(JoeyMem.zone(q, z)) & 4095) != 0 and (kind == 11 or kind == 13):
					k = 12
				m.set_u32(_JO_DESTROYING, m.u32(_JO_DESTROYING) & ~ bit)
				var w: = m.u16(info + 2)
				var side: = ((w >> 14) & 1) ^ (w & 1)
				f576b30(q, z, k, (int(side != q) + flags) & 4294967295, m.u16(info))
		f579890()
	return (m.u32(_JO_DESTROYING) ^ old) & 4294967295






func f576b30(p: int, z: int, kind: int, flags: int, card: int) -> int:
	var side: = p & 1
	var at: = JoeyMem.zone(p, z)
	var index: = m.u16(at) & 4095
	if f4025d0(card) & 65535 == 22 and f56c460(p, z) != 0:
		return 0
	if kind != 14 and kind != 15 and m.u8(at + 140) & 4 != 0:
		return 0
	if index == 0:
		return 0
	var bit: = 1 << (((p << 4) + z) & 31)
	if m.u32(_JO_DESTROYING) & bit:
		return 0
	var lost: = 0
	if kind == 14 and not is_token(index):
		lost = 1
	var face: = (flags >> 1) & 1
	var e: = m.u32(at)
	var desc: = (((e >> 12) & 1) + ((e >> 24) & 127) * 2) & 255
	if kind == 14 and flags & 65536:
		kind = 15
		lost = 0
	var fl: = m.u16(at + 6)
	var c: = (int(flags & 8 != 0) << 4) | (kind & 15)
	c = (c << 1) | (((flags & 1) ^ p) & 1)
	c = (c << 2) | (fl & 2)
	c = (c << 1) | face
	c = (c << 1) | (fl & 1)
	c = (c << 4) | (z & 15)
	c = (c << 1) | side
	desc = (desc | (c << 8)) & 4294967295
	m.set_u32(_JO_DESTROYING, m.u32(_JO_DESTROYING) | bit)
	var op_hi: = 32768 if p != 0 else 0
	if flags & 4096:
		f5b9170(op_hi | 149, z, int(lost == 0), 0)
	elif face:
		f5b9170(op_hi | 121, z, 1 if lost else 16, flags)
	elif _s32(kind) <= 10:
		f5b9170(op_hi | 141, z, 1, 0)
		var pb: = p & 255
		var turned: = int(flags & 131072 != 0) ^ pb
		f5b9170(op_hi | 131, ((z & 255) << 8) | pb, ((kind & 255) << 8) | (turned & 255), 0)
	elif is_token(index):
		f5b9170(op_hi | 121, z, 1, 0)
	else:
		var own: = int(flags & 131072 != 0) ^ ((m.u32(at) >> 12) & 1)
		var extra: = 0

		var hi: = (kind - 11) & 4294901760
		match kind - 11:
			0:
				extra = m.u8(JoeyMem.pl(own) + JoeyMem.P_HAND_N)
				hi = 0
			1, 3, 4:
				extra = 1
		var b: = ((((extra << 7) | (kind & 127) | hi) << 1) | own) & 4294967295
		var a: = ((hi << 1) | ((z & 127) << 1) | (b & 4294901760) | (p & 1)) & 4294967295
		f5b9170(143, a, b, flags)
	if lost:
		f59d6e0((m.u32(at) >> 12) & 1, 1)
	if _s32(kind) > 10:
		f576f40(desc, at)
		if not is_token(index):
			f598590(m.u8(JoeyMem.TURN) & 1, 28, desc)
	f577280(at, p, z, flags)
	return 1




func f576f40(desc: int, at: int) -> int:
	var own_bit: = (desc >> 8) & 1
	var index: = m.u32(at) & 4095
	var bit14: = (desc >> 14) & 1
	var not22: = (( ~ desc) >> 22) & 1
	var grave: = int((desc & 3932160) == 3670016)
	var level: = (desc >> 9) & 15
	var crossed: = (((desc >> 9) ^ desc) >> 8) & 1
	if f4022e0(index) & 65535 >= 1920:
		var id0: = f4022e0(index)
		if id0 & 65535 <= 1923:
			return id0
	var id: = f4022e0(index) & 65535
	var ret: = id
	var tail: = false
	if id > 1110:
		if id > 1241:
			if id > 1405:
				if id != 1514:
					return id
				var e: = m.u32(at)
				var owner: = (e >> 12) & 1
				if own_bit != owner or level >= 5 or bit14 == 0 or grave == 0 or crossed == 0:
					return owner
				var r: = f56b440(index, owner + ((e >> 24) & 127) * 2)
				if r != 0:
					return r
				e = m.u32(at)
				f5783c0((e >> 12) & 1, 14, index, ((e >> 12) & 1) + ((e >> 24) & 127) * 2)
				e = m.u32(at)
				var serial: = ((((e >> 24) & 127) << 1) + ((e >> 12) & 1)) & 255

				return f579790(own_bit, index, (serial << 8) | 3)
			if id == 1405:
				return id
			if id == 1242:
				if grave == 0:
					return 0
				tail = true
			elif id != 1257:
				return (id - 1257) & 4294967295
			else:
				ret = 0
		elif id == 1241:
			if bit14 == 0:
				return 0
			var e: = m.u32(at)
			return f5ba490(index | (own_bit << 31) | 945750016, ((e >> 12) & 1) + ((e >> 24) & 127) * 2, desc)
		else:
			ret = (id - 1114) & 4294967295
			if ret != 2:
				return ret
			return _jo_576f40_1cd(at, desc, index, ret, not22, grave)
	else:
		if id == 1110:
			return id
		if id > 461:
			if id > 1042:
				return (id - 1044) & 4294967295
			if id == 1042 or id == 478:
				if grave == 0:
					return 0
				tail = true
			elif id != 573:
				return (id - 573) & 4294967295
			else:
				ret = 0
		elif id == 461:
			return _jo_576f40_1cd(at, desc, index, id, not22, grave)
		elif id <= 310:
			if id != 310 and id != 47 and id != 303:
				return id
		elif id < 312:
			return id
		elif id > 313 and id != 320:
			return id
	if not tail:
		if not22 == 0:
			return ret
		if grave == 0:
			return 0
	return _jo_576f40_insert(at, desc, index)



func _jo_576f40_1cd(at: int, desc: int, index: int, ret: int, not22: int, grave: int) -> int:
	if not22 == 0:
		return ret
	if grave == 0:
		return 0
	if m.u8(at + 7) & 2:
		return grave
	return _jo_576f40_insert(at, desc, index)



func _jo_576f40_insert(at: int, desc: int, index: int) -> int:
	var e: = m.u32(at)
	var key: = (((e & 4294965001) << 19) | index | 944635904) & 4294967295
	return f5ba490(key, ((e >> 12) & 1) + ((e >> 24) & 127) * 2, desc)





func f577280(at: int, p: int, z: int, flags: int) -> int:
	var index: = m.u32(at) & 4095
	var face: = (flags >> 1) & 1
	var keep: = flags & 65536
	var id: = f4022e0(index) & 65535
	var linked: = false
	if id > 1160:
		if (id == 1528 or (id > 1540 and id <= 1544)) and _s32(z) >= 5 and f5699a0(p, 1528) != 0:
			for zz in range(5, 10):
				if zz == z:
					continue
				var o: = JoeyMem.zone(p, zz)
				if m.u32(o) & 4095 == 0 or m.u8(o + 6) & 2 == 0:
					continue
				var id2: = f4022e0(m.u16(o) & 4095) & 65535
				if id2 == 1528 or (id2 > 1540 and id2 <= 1544):
					f576b30(p, zz, 14, (keep + 2) & 4294967295, f402460(1528) & 65535)
	elif id == 1160:
		linked = face != 0
	elif id == 954:
		if face:
			for q in 2:
				for zz in 5:
					var o: = JoeyMem.zone(q, zz)
					if m.u8(o + 6) & 2 == 0 or f5675f0(m.u16(o) & 4095) == 0:
						continue
					var e: = m.u32(o)
					if f56b440(e & 4095, ((e >> 12) & 1) + ((e >> 24) & 127) * 2) == 0:
						f576b30(q, zz, 14, (int(q != p) + 2 + keep) & 4294967295, index)
	elif id == 1095:
		linked = true
	if linked:
		var o: = JoeyMem.zone(p, z)
		if m.u32(o) & 4095 == index:
			var st: = m.u32(o + 140)
			if ((m.u8(o + 6) >> 1) & ~ (st >> 5) & ~ (st >> 1) & 1) != 0:
				var r: = f56b250(p, z)
				if r & 65535 != 65535:
					var q: = r & 255
					var zz: = (r >> 8) & 255
					var t: = JoeyMem.zone(q, zz)
					if m.u32(t) & 4095 != 0 and m.u8(t + 6) & 2 != 0:
						f576b30(q, zz, 14, (int(q != p) + 2 + keep) & 4294967295, index)
	if z == 10 and m.u8(JoeyMem.zone(p, 10) + 6) & 2 != 0:
		var o: = JoeyMem.zone( ~ p & 1, 10)
		var go: = m.u32(o) & 4095 == 0 or m.u8(o + 6) & 2 == 0
		if not go:
			go = m.u32(_JO_DESTROYING) & (1 << ((26 - (p << 4)) & 31)) != 0
		if go:
			f5b9170((32768 if p != 0 else 0) | 17, 0, 0, 0)
			if f4022e0(index) & 65535 == 333:
				for q in 2:
					for zz in range(5, 11):
						var t: = JoeyMem.zone(q, zz)
						if f4022e0(m.u16(t) & 4095) & 65535 != 1423:
							continue
						if m.u8(t + 6) & 2 == 0 or m.u8(t + 140) & 32 != 0:
							continue
						f576b30(q, zz, 14, (int(q != p) + keep + 2) & 4294967295, f402460(1423) & 65535)
	var i: = 0
	while i < m.u16(at + JoeyMem.Z_LINKS_N):
		var kind: = m.u8(at + JoeyMem.Z_LINK_KIND + i * 2) & 15
		var ref: = m.u16(at + JoeyMem.Z_LINK_REF + i * 2)
		var q: = ref & 255
		var zz: = (ref >> 8) & 255
		var t: = JoeyMem.zone(q, zz)
		match kind:
			1, 4, 5:
				if m.u32(t) & 4095 != 0:
					f576b30(q, zz, 14, (keep + 2) & 4294967295, 0)
			2, 6, 7, 8:
				var lid: = f4022e0(m.u16(t) & 4095) & 65535
				var hit: = false
				if lid == 1244 or lid == 1417:
					hit = m.u8(t + 140) & 32 == 0
				elif lid == 348 or lid == 1095:
					hit = m.u8(t + 140) & 32 == 0 and face != 0
				if hit:
					f576b30(q, zz, 14, (keep + 2) & 4294967295, 0)
		i += 1
	return 0




func f5777f0(p: int, card: int, mask: int) -> int:
	var info: = m.local(20)
	m.set_u16(info, card)
	m.set_u16(info + 2, p & 1)
	return f576960(info, mask, 14, 2)




func f577840(p: int, z: int, who: int, card: int) -> int:
	var bit: = 1 << (((p << 4) + z) & 31)
	var r: = f5777f0(p ^ who, card, bit)
	return int(r & bit != 0)
