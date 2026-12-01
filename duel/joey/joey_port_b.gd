class_name JoeyPortB
extends JoeyPortA









static func _jb_za(p: int, z: int) -> int:
	return (10837364 + (p & 1) * 3396 + z * 144) & 4294967295



func _jb_active(za: int) -> bool:
	var st: = m.u32(za + JoeyMem.Z_STATUS)
	return ((m.u8(za + JoeyMem.Z_FLAGS) >> 1) & ~ (st >> 5) & ~ (st >> 1) & 1) != 0



func f5699a0(p: int, card_id: int) -> int:
	return f569820(p, card_id, 4294967295)



func f5699c0(card_id: int) -> int:
	var a: = f569820(1, card_id, 4294967295)
	var b: = f569820(0, card_id, 4294967295)
	return (b + a) & 4294967295




func f5699f0(p: int, card_id: int, skip: int) -> int:
	var count: = 0
	var kind: = f4025d0(f402460(card_id)) & 65535
	if kind < 21:
		for z in 5:
			var za: = _jb_za(p, z)
			var e: = m.u32(za) & 4095
			if e != 0 and z != skip:
				if (f4022e0(e) & 65535) == (card_id & 65535) and (m.u8(za + 6) & 2) != 0:
					count += 1
		return count
	for z in range(5, 11):
		var za: = _jb_za(p, z)
		var e: = m.u32(za) & 4095
		if e != 0 and z != skip:
			if (f4022e0(e) & 65535) == (card_id & 65535) and (m.u8(za + 6) & 2) != 0\
			and (m.u8(za + JoeyMem.Z_STATUS) & 2) == 0:
				count += 1
	return count



func f569ae0(p: int, card_id: int) -> int:
	return f5699f0(p, card_id, 4294967295)



func f569b00(card_id: int) -> int:
	var a: = f5699f0(1, card_id, 4294967295)
	var b: = f5699f0(0, card_id, 4294967295)
	return (b + a) & 4294967295




func f569b30(p: int, card_id: int, limit: int) -> int:
	var count: = 0
	for z in range(5, 11):
		var za: = _jb_za(p, z)
		var entry: = m.u32(za)
		var e: = entry & 4095
		if e == 0:
			continue
		if (f4022e0(e) & 65535) != (card_id & 65535) or not _jb_active(za):
			continue
		if f56b440(e, ((entry >> 12) & 1) + ((entry >> 24) & 127) * 2) & 4294967295 != 0:
			continue
		if (m.u8(za + 6) >> 2) & 15 < _s32(limit):
			count += 1
	return count



func f569bf0(p: int, value: int) -> int:
	var count: = 0
	for z in 5:
		if (m.u8(_jb_za(p, z) + 6) & 2) != 0:
			if (f56f6d0(p, z) & 65535) == (value & 65535):
				count += 1
	return count



func f569c50(p: int, card_id: int) -> int:
	var count: = 0
	for z in 11:
		if (f4022e0(m.u16(_jb_za(p, z)) & 4095) & 65535) == (card_id & 65535):
			count += 1
	return count



func f569cb0(p: int) -> int:
	return int(_s32(f569720(p, 954)) >= 0)



func f569cd0(p: int, card_id: int, bit: int) -> int:
	var count: = 0
	for z in 5:
		var za: = _jb_za(p, z)
		if (m.u32(za) & 4095) == 0:
			continue
		var flags: = m.u16(za + 6)
		if (flags & 2) == 0 or (flags & 1) != (bit & 65535):
			continue
		if (f4022e0(m.u16(za) & 4095) & 65535) == (card_id & 65535):
			count += 1
	return count



func f569d50(p: int) -> int:
	var count: = 0
	for z in 5:
		if (m.u32(_jb_za(p, z)) & 4095) != 0:
			count += 1
	return count & 65535




func f569d90(p: int, face_up: int, no_bit0: int) -> int:
	var count: = 0
	for z in 5:
		var za: = _jb_za(p, z)
		if (m.u32(za) & 4095) == 0:
			continue
		var flags: = m.u8(za + 6)
		var a: = face_up == 0 or (flags & 2) != 0
		var b: = no_bit0 == 0 or (flags & 1) == 0
		if a and b:
			count += 1
	return count & 65535





func f569e10(p: int, z: int) -> int:
	var player: = JoeyMem.pl(p)
	var i: = 0
	while i < m.u16(player + 1614):
		var kind_at: = player + 1680 + i * 2
		if (m.u8(kind_at) & 15) == 2:
			var ref: = m.u16(kind_at - 64)

			var target: = (10837364 + (ref & 1) * 3396 + ((ref >> 8) & 255) * 144) & 4294967295
			if (f4022e0(m.u16(target) & 4095) & 65535) == 1320 and z == m.u8(kind_at + 1)\
			and _jb_active(target):
				return 0
		i += 1
	for s in 2:
		var other: = JoeyMem.pl(s)
		var n: = m.u8(other + 12)
		for k in n:
			var at: = other + 3208 + k * 2
			var b1: = m.u8(at + 1)
			if m.u8(at) == 64 and p == (b1 & 1) and z == (b1 >> 4):
				return 0
	return 1



func f569f70(p: int, z: int) -> int:
	if (m.u32(_jb_za(p, z)) & 4095) != 0:
		return 0
	return int(f569e10(p, z) != 0)



func f569fc0() -> int:
	var mask: = 0
	var bit: = 0
	for p in 2:
		for z in 5:
			mask |= int(f569e10(p, z) == 0) << bit
			bit += 1

	f4497b0(mask)
	return 0



func f56a000(p: int) -> int:
	var count: = 0
	for z in 5:
		if f569f70(p, z) != 0:
			count += 1
	return count





func f56a030(p: int) -> int:
	if (m.u8(10844140) & 1) != 0:
		for z in 5:
			if f569f70(p, z) == 0:
				continue
			var b: = m.u32(10844224) & 65535
			if p == (b & 1) and z == ((b >> 8) & 7) and (m.u32(10844260) & 4095) != 0:
				continue
			if p != ((b >> 1) & 1) or z != ((b >> 11) & 7) or (m.u32(10844404) & 4095) == 0:
				return z
	for z in 5:
		if f569f70(p, z) != 0:
			return z
	return 4294967295



func f56a0d0(who: int, p: int, z: int) -> int:
	var card_id: = f4022e0(m.u16(_jb_za(p, z)) & 4095) & 65535
	if card_id >= 1921 and card_id <= 1922:
		return 0
	return f56a140(who, p, z)




func f56a140(who: int, p: int, z: int) -> int:
	var za: = _jb_za(p, z)
	if (m.u16(za) & 4095) == 0:
		return 0
	if _s32(z) >= 5:
		return 0
	if _s32(f5699c0(1418)) > 0:
		return 0
	if who != p:
		var i: = f56da10(p, z, 1220)
		if _s32(i) < 0:
			return 0
		if m.u8((za + JoeyMem.Z_LINK_KIND + 1 + i * 2) & 4294967295) != who:
			return 0
	return 1




func f56a200(who: int, skip: int) -> int:
	if _s32(f5699c0(1418)) > 0:
		return 0
	var total: = 0
	for p in 2:
		for z in 5:
			if (m.u32(_jb_za(p, z)) & 4095) != 0 and ((z << 8) | p) != skip:
				total = (total + f56a0d0(who, p, z)) & 4294967295
	return total



func f56a290(who: int, skip: int) -> int:
	if _s32(f5699c0(1418)) > 0:
		return 0
	var total: = 0
	for p in 2:
		for z in 5:
			if (m.u32(_jb_za(p, z)) & 4095) != 0 and ((z << 8) | p) != skip:
				total = (total + f56a140(who, p, z)) & 4294967295
	return total





func f56a320(p: int, face_up: int, face_down: int, with_field: int) -> int:
	var count: = 0
	var end: = int(with_field != 0) + 10
	var z: = 5
	while (z & 65535) < end:
		var za: = _jb_za(p, z & 65535)
		if (m.u32(za) & 4095) != 0:
			var up: = (m.u8(za + 6) & 2) != 0
			var counted: bool
			if face_up == 0:
				counted = true if face_down == 0 else not up
			elif face_down != 0:
				counted = true
			else:
				counted = up
			if counted:
				count += 1
		z += 1
	return count & 65535



func f56a3c0(p: int, z: int) -> int:
	return int((m.u32(_jb_za(p, z)) & 4095) == 0)



func f56a400(p: int) -> int:
	for z in range(5, 10):
		if f56a3c0(p, z) != 0:
			return z
	return 4294967295



func f56a430(p: int, index: int) -> int:
	if (f402700(index) & 65535) == 2:
		return 1
	for z in range(5, 10):
		if (m.u32(_jb_za(p, z)) & 4095) == 0:
			return 1
	return 0




func f56a490(p: int, z: int) -> int:
	var key: = ((z & 255) << 8) | (p & 255)
	for s in 2:
		for zone in 12:
			var za: = _jb_za(s, zone)
			var i: = 0
			while i < m.u16(za + JoeyMem.Z_LINKS_N):
				var kind: = m.u8(za + JoeyMem.Z_LINK_KIND + i * 2) & 15
				var ref: = m.u16(za + JoeyMem.Z_LINK_REF + i * 2)
				if kind >= 1 and kind <= 8 and kind != 3 and ref == key:
					f5695e0(s, zone, i)
					i -= 1
				i += 1
	return 0



func f56a570(p: int, z: int) -> int:
	f56c590(_jb_za(p, z))
	f56a490(p, z)
	f56a5c0(p, z)
	return 0



func f56a5c0(p: int, z: int) -> int:
	f5bddf0(_jb_za(p, z), 144)
	return 0



func f56a600(p: int, z: int) -> int:
	f56c640(_jb_za(p, z), 0)
	f56a490(p, z)
	f56a5c0(p, z)
	return 0



func f56a650(p: int, z: int, mode: int) -> int:
	if mode != 0:
		return f56a600(p, z)
	return f56a570(p, z)




func f56a680(p: int, z: int) -> int:
	var za: = _jb_za(p, z)
	if f567ad0(m.u16(za) & 4095) != 0:
		f568d10((m.u32(za) >> 12) & 1, za)
	else:
		f56cef0((m.u32(za) >> 12) & 1, za)
	f56a490(p, z)
	f56a5c0(p, z)
	return 0



func f56a700(p: int, z: int) -> int:
	var za: = _jb_za(p, z)
	if f567ad0(m.u16(za) & 4095) != 0:
		f568d10((m.u32(za) >> 12) & 1, za)
	else:
		f568c00((m.u32(za) >> 12) & 1, za)
	f56a490(p, z)
	f56a5c0(p, z)
	return 0



func f56a780(p: int) -> int:
	for z in 5:
		var za: = _jb_za(p, z)
		var e: = m.u16(za) & 4095
		if e == 0 or (m.u8(za + 6) & 2) == 0:
			continue
		if f5675f0(e) == 0:
			continue
		var entry: = m.u32(za)
		if f56b440(e, ((entry >> 12) & 1) + ((entry >> 24) & 127) * 2) == 0:
			return 1
	return 0



func f56a810(p: int) -> int:
	for z in 5:
		var za: = _jb_za(p, z)
		if (m.u32(za) & 4095) != 0 and (m.u8(za + 6) & 2) != 0:
			var v: = f56f9e0(p, z) & 65535
			if v < 3 or v > 5:
				return 0
	return 1



func f56a880(p: int) -> int:
	var count: = 0
	for z in range(5, 10):
		var za: = _jb_za(p, z)
		if (m.u32(za) & 4095) != 0 and (m.u8(za + 6) & 2) != 0:
			if (f4025d0(m.u16(za) & 4095) & 65535) == 22:
				count += 1
	return count



func f56a8e0(p: int, kind: int) -> int:
	var player: = JoeyMem.pl(p)
	var count: = 0
	if m.u8(player + JoeyMem.P_GRAVE_N) == 0:
		return 0
	var i: = 0
	while i < m.u8(player + JoeyMem.P_GRAVE_N):
		if (f4025d0(m.u16(player + JoeyMem.P_GRAVE + i * 4) & 4095) & 65535) == (kind & 65535):
			count += 1
		i += 1
	return count




func f56a960(_unused: int, p: int, card_id: int) -> int:
	var count: = 0
	for z in 11:
		var za: = _jb_za(p, z)
		var e: = m.u16(za) & 4095
		if e == 0:
			continue
		var flags: = m.u16(za + 6)
		if (flags & 2) != 0 or (m.u8(za + JoeyMem.Z_STATUS) & 32) != 0 or (flags & 1024) == 0:
			continue
		if (card_id & 65535) != 0 and (f4022e0(e) & 65535) != (card_id & 65535):
			continue
		count += 1
	return count




func f56a9e0(p: int, card_id: int) -> int:
	for z in range(5, 11):
		var za: = _jb_za(p, z)
		var index: = f402460(card_id) & 65535
		if (m.u32(za) & 4095) != index:
			continue
		var flags: = m.u16(za + 6)
		if (flags & 2) == 0 and (m.u8(za + JoeyMem.Z_STATUS) & 32) == 0 and (flags & 1024) != 0:
			return z
	return 4294967295



func f56aa50(p: int, card_id: int) -> int:
	return f56a960(10837348, p, card_id)




func f56aa70(p: int, z: int) -> int:
	var za: = _jb_za(p, z)
	var own: = m.u16(za) & 4095
	if (m.u8(za + 6) & 2) == 0:
		return 0
	if own == 0:
		return 0
	var count: = 0
	for k in 2:
		for j in 5:
			var side: int
			if k != 0:
				side = p
				if z == j:
					continue
			else:
				side = (1 - p) & 4294967295

				if p == side and z == j:
					continue
			var other: = _jb_za(side, j)
			var e: = m.u16(other) & 4095
			if e != 0 and (m.u8(other + 6) & 2) != 0 and f5674e0(e, own) != 0:
				count += 1
	return count




func f56ab60(at: int, ref: int, kind: int) -> int:
	var q: = at & 1
	var z: = (at >> 8) & 255
	var count_at: = 10837374 + z * 144 + q * 3396
	var slot: = m.u16(count_at) + z * 72 + q * 1698
	m.set_u16(10837376 + slot * 2, ref)
	m.set_u16(10837440 + slot * 2, kind)
	m.set_u16(count_at, m.u16(count_at) + 1)
	return 0




func f56abe0(at: int, ref: int, all: int) -> int:
	var p8: = at & 255
	var z: = (at >> 8) & 255
	var za: = _jb_za(p8, z)
	var i: = 0
	while i < m.u16(za + JoeyMem.Z_LINKS_N):
		var kind: = m.u8(za + JoeyMem.Z_LINK_KIND + i * 2) & 15
		if kind >= 1 and kind <= 8 and kind != 3\
		and m.u16(za + JoeyMem.Z_LINK_REF + i * 2) == (ref & 65535):
			f5695e0(p8, z, i)
			if all == 0:
				return 0
		else:
			i += 1
	return 0




func f56aca0(at: int, ref: int, all: int) -> int:
	var p8: = at & 255
	var z: = (at >> 8) & 255
	var za: = _jb_za(p8, z)
	var i: = 0
	while i < m.u16(za + JoeyMem.Z_LINKS_N):
		var kind: = m.u8(za + JoeyMem.Z_LINK_KIND + i * 2) & 15
		var value: = m.u16(za + JoeyMem.Z_LINK_REF + i * 2)
		if kind == 3 or (kind > 10 and kind <= 13):
			if (value & 57344) != 0:
				value &= 57344
			if value == (ref & 65535):
				f5695e0(p8, z, i)
				if all == 0:
					return 0
				continue
		i += 1
	return 0





func f56ad50(entry_at: int) -> int:
	var entry: = m.u32(entry_at)
	var key: = ((entry >> 12) & 1) + ((entry >> 24) & 127) * 2
	for s in 2:
		for z in range(5, 11):
			var za: = _jb_za(s, z)
			if (f4022e0(m.u16(za) & 4095) & 65535) != 1162 or not _jb_active(za):
				continue
			var i: = m.u16(za + JoeyMem.Z_LINKS_N) - 1
			while i >= 0:
				var at: = za + JoeyMem.Z_LINK_KIND + i * 2
				if (m.u8(at) & 15) == 11 and m.u16(at - 64) == (f402460(1162) & 65535)\
				and m.u8(at + 1) == key:
					f5695e0(s, z, i)
				i -= 1
	return 0




func f56aea0() -> int:
	for s in 2:
		for z in 12:
			var za: = _jb_za(s, z)
			if (m.u16(za) & 4095) == 0 and z != 11:
				continue
			var i: = m.u16(za + JoeyMem.Z_LINKS_N) - 1
			while i >= 0:
				var at: = za + JoeyMem.Z_LINK_KIND + i * 2
				var w: = m.u16(at)
				var kind: = w & 15
				if kind == 0:
					f5695e0(s, z, i)
				elif kind == 3 or kind == 12:
					var turns: = (w & 255) >> 4
					if turns == 0:
						f5695e0(s, z, i)
					else:
						m.set_u16(at, ((turns + 4095) << 4) | (w & 65295))
				i -= 1
	return 0





func f56af90(p: int, z: int) -> int:
	var za: = _jb_za(p, z)
	if (m.u32(za) & 4095) == 0:
		return 0
	var i: = m.u16(za + JoeyMem.Z_LINKS_N) - 1
	while i >= 0:
		match m.u8(za + JoeyMem.Z_LINK_KIND + i * 2) & 15:
			6, 8, 11, 12:
				f5695e0(p, z, i)
		i -= 1
	var key: = ((z & 255) << 8) | (p & 255)
	for s in 2:
		for j in 5:
			var other: = _jb_za(s, j)
			var k: = m.u16(other + JoeyMem.Z_LINKS_N) - 1
			while k >= 0:
				if (m.u8(other + JoeyMem.Z_LINK_KIND + k * 2) & 15) == 8\
				and m.u16(other + JoeyMem.Z_LINK_REF + k * 2) == key:
					f5695e0(s, j, k)
				k -= 1
	m.set_u16(za + 6, m.u16(za + 6) & 65027)
	var card_id: = f4022e0(m.u16(za) & 4095) & 65535
	match card_id:
		15, 98, 370, 371, 372, 428, 461, 579, 730, 742, 1112, 1116, 1254, \
		1334, 1344, 1513:
			m.set_u8(za + 7, m.u8(za + 7) | 2)
	return 0



func f56b1c0(at: int, i: int, ref: int, kind: int) -> int:
	var slot: = (i + ((at >> 8) & 255) * 72 + (at & 1) * 1698) & 4294967295
	m.set_u16((10837376 + slot * 2) & 4294967295, ref)
	m.set_u16((10837440 + slot * 2) & 4294967295, kind)
	return 0



func f56b220(p: int) -> int:
	var v: = f569660(p) & 65535
	return int((m.u8(10844148) & 15) == v)
