class_name JoeyPortC
extends JoeyPortB





const _JC_ZONES: = 10837364

const _JC_GRAVE: = 10839792
const _JC_GRAVE_N: = 10837354
const _JC_BANISH: = 10840172
const _JC_BANISH_N: = 10837356

const _JC_BANISH_TAG: = 10840552



static func _jc_zo(p: int, z: int) -> int:
	return ((p & 1) * JoeyMem.PLAYER_SIZE + z * JoeyMem.ZONE_SIZE) & 4294967295



func _jc_face_up_live(at: int) -> bool:
	var status: = m.u32(at + 140)
	return ((m.u8(at + 6) >> 1) & ~ (status >> 5) & ~ (status >> 1) & 1) != 0





func f56b250(p: int, z: int) -> int:
	if (m.u32(_JC_ZONES + _jc_zo(p, z)) & 4095) == 0:
		return (z & 4294901760) | 65535
	var key: = ((z & 255) << 8) | (p & 255)
	for q in 2:
		for i in 5:
			var at: = JoeyMem.zone(q, i)
			if (m.u32(at) & 4095) == 0 or (m.u8(at + 6) & 2) == 0:
				continue
			var n: = m.u16(at + JoeyMem.Z_LINKS_N)
			for k in n:
				match m.u8(at + JoeyMem.Z_LINK_KIND + k * 2) & 15:
					1, 2, 4, 5, 6, 7, 8:
						if m.u16(at + JoeyMem.Z_LINK_REF + k * 2) == key:
							return (i << 8) | q
	return 65535




func f56b360(ref: int, value: int) -> int:
	ref &= 65535
	for q in 2:
		for z in 11:
			var at: = JoeyMem.zone(q, z)
			if (m.u32(at) & 4095) == 0 or m.u16(at + JoeyMem.Z_LINKS_N) == 0:
				continue
			var k: = 0
			while k < m.u16(at + JoeyMem.Z_LINKS_N):
				var kind: = m.u8(at + JoeyMem.Z_LINK_KIND + k * 2) & 15
				if (kind == 2 or (kind > 5 and kind < 8)) and m.u16(at + JoeyMem.Z_LINK_REF + k * 2) == ref:
					m.set_u16(at + JoeyMem.Z_LINK_REF + k * 2, value & 65535)
				k += 1
	return 0





func f56b440(index: int, ident: int) -> int:
	if ident == 0:
		return 0
	for q in 2:
		for z in range(5, 11):
			var at: = JoeyMem.zone(q, z)
			if (f4022e0(m.u16(at) & 4095) & 65535) != 1162 or not _jc_face_up_live(at):
				continue
			var k: = 0
			while true:
				if k >= m.u16(at + JoeyMem.Z_LINKS_N):
					return 1
				var link: = at + JoeyMem.Z_LINK_REF + k * 2
				var kind: = m.u8(at + JoeyMem.Z_LINK_KIND + k * 2) & 15
				if kind == 9:
					if f5674e0(index, m.u16(link)) == 0:
						break
					if _s32(ident) < 0:
						return 1
				elif kind == 11 and m.u16(link) == (f402460(1162) & 65535):
					if m.u8(at + JoeyMem.Z_LINK_KIND + k * 2 + 1) == ident:
						break
				k += 1
	return 0




func f56b5a0(p: int, z: int) -> int:
	var off: = _jc_zo(p, z)
	if (m.u32(_JC_ZONES + off) & 4095) == 0:
		return 0
	if (m.u32(10837504 + off) & 131072) != 0:
		if p == (m.u32(JoeyMem.MODE) & 1):
			f45e240(3)
		return 0
	var blocked: = true
	if f5709d0(p, 970) == 0 and f56d790(p, z, 348) == 0 and f56d790(p, z, 1244) == 0:
		var own: = int((f4022e0(m.u16(_JC_ZONES + off) & 4095) & 65535) == 1334)
		if _s32(f5699c0(1334) - own) <= 0 and f56db30(p, z, 1344) == 0:
			if _s32(f5699c0(328)) <= 0 or (m.u8(10837370 + off) & 2) == 0\
			or (f56f6d0(p, z) & 65535) != 1:
				blocked = false
	if blocked:
		if p == (m.u32(JoeyMem.MODE) & 1):
			f45e240(18)
		return 0
	var entry: = m.u32(_JC_ZONES + off)
	if f56b440(entry & 4095, JoeyMem.ident(entry)) == 0:
		return 1
	if p == (m.u32(JoeyMem.MODE) & 1):
		f45e240(16)
	return 0




func f56b730(p: int, z: int, check: int) -> int:
	var off: = _jc_zo(p, z)
	var index: = m.u32(_JC_ZONES + off) & 4095
	if index == 0:
		return 0
	var flags: = m.u16(10837370 + off)
	if (flags & 2) == 0:
		return 0
	if (flags & 1) != 0 and (f4022e0(index) & 65535) != 796:
		return 0
	if ((1 << (z & 31)) & m.u16(JoeyMem.pl(p) + 16)) != 0:
		return 0
	return f56b7d0(p, z, check)





func f56b7d0(p: int, z: int, check: int) -> int:
	var off: = _jc_zo(p, z)
	var index: = m.u32(_JC_ZONES + off) & 4095
	var shield: = f56c460(p, z)
	var r: = _jc_attack_eval(p, z, check, off, index, shield)
	if r < 0 and p == (m.u32(JoeyMem.MODE) & 1):
		f45e240(19)
	return int(r == 1)




func _jc_attack_eval(p: int, z: int, check: int, off: int, index: int, shield: int) -> int:
	if (m.u32(10837504 + off) & 262144) != 0:
		return -1
	if f56b440(index, JoeyMem.ident(m.u32(_JC_ZONES + off))) != 0:
		if p == (m.u32(JoeyMem.MODE) & 1):
			f45e240(16)
		return 0
	var info: = m.local(12)
	f56dd30(p, z, info)
	var kind: = m.u8(info + 2)
	var value: = m.u32(info + 4)
	if shield == 0:
		if f569b30(p, 1230, 2) != 0 or f569b30(1 - p, 1230, 2) != 0:
			return -1
		if f56d790(p, z, 1548) != 0 or f56d790(p, z, 1419) != 0:
			return -1
	for card_id in [1244, 348, 729, 1332]:
		if f56d790(p, z, card_id) != 0:
			return -1
	if _s32(f5699c0(1323)) > 0 and (f4026c0(index) & 65535) >= 4:
		return -1
	if (f4022e0(index) & 65535) == 1523 and f569d50(1 - p) == 0:
		return -1
	var own: = int((f4022e0(index) & 65535) == 1334)
	if _s32(f5699c0(1334) - own) > 0:
		return -1
	if f56db30(p, z, 609) != 0:
		return -1
	if f5699c0(1538) != 0:
		var at: = f5709f0(p, 1538)
		if _s32(at) >= 0:
			var slot: = (10839025 + (at + (p & 1) * 1698) * 2) & 4294967295
			if m.u8(slot) != JoeyMem.ident(m.u32(_JC_ZONES + off)):
				return -1
	if check == 0:
		return 1
	if shield == 0:
		if f569b30(1 - p, 347, 3) != 0:
			return -1
		if f56d790(p, z, 1047) != 0 and kind != 7:
			return -1
		if _s32(f5699c0(1131)) > 0 and value >= 1500:
			return -1
		if _s32(f5699a0(1 - p, 1352)) > 0 and kind == 10:
			return -1
	if f56bce0(kind) != 0:
		return -1
	var need: = 0
	match f4022e0(index) & 65535:
		550:
			need = 1000
		726, 727, 728, 766:
			need = 500
		744, 761:
			if f56a290(p, ((z & 255) << 8) | (p & 255)) == 0:
				return 0
	if shield == 0:
		if (m.u16(10837352 + (p & 1) * JoeyMem.PLAYER_SIZE) >> 8) < _s32(f5699a0(1 - p, 1063)):
			return -1
		need = _s32(need + f5699c0(1066) * 500)
	if m.u16(10837348 + (p & 1) * JoeyMem.PLAYER_SIZE) > need:
		return 1
	return -1




func f56bce0(value: int) -> int:
	for q in 2:
		for z in range(5, 10):
			var at: = JoeyMem.zone(q, z)
			if (m.u32(at) & 4095) == 0 or not _jc_face_up_live(at):
				continue
			if (f4022e0(m.u16(at) & 4095) & 65535) == 1146\
			and m.u16(at + JoeyMem.Z_COUNTER) == (value & 65535):
				return 1
	return 0




func f56bd80(p: int, z: int, q: int, w: int) -> int:
	var own_at: = _JC_ZONES + _jc_zo(p, z)
	var own: = m.u32(own_at) & 4095
	var target_off: = _jc_zo(q, w)
	var target: = m.u32(_JC_ZONES + target_off) & 4095
	if target == 0:
		return 0
	if (f4022e0(target) & 65535) == 1326 and f56b220(333) != 0\
	and (m.u8(10837370 + target_off) & 2) != 0\
	and f56b440(target, JoeyMem.ident(m.u32(_JC_ZONES + target_off))) == 0:
		return 0
	if f56c460(p, z) == 0 and _s32(f56dcc0(q, 1058)) > 0:
		return f56d740(q, w, 1058)
	if f5675f0(own) != 0 and f56b440(own, JoeyMem.ident(m.u32(own_at))) == 0 and f56a780(q) != 0:
		if (m.u8(10837370 + target_off) & 2) == 0 or f5675f0(target) == 0:
			return 0
		if f56b440(target, JoeyMem.ident(m.u32(_JC_ZONES + target_off))) != 0:
			return 0
	return 1




func f56bf20(p: int, z: int) -> int:
	var rival: = (-1 - p) & 1
	for i in 5:
		var at: = JoeyMem.zone(rival, i)
		var index: = m.u32(at) & 4095
		if index == 0:
			continue
		if (f4022e0(index) & 65535) != 1326 or f56b220(333) == 0 or (m.u8(at + 6) & 2) == 0:
			return 0
	return int((f4022e0(m.u16(_JC_ZONES + _jc_zo(p, z)) & 4095) & 65535) != 1523)




func f56bfd0(p: int, z: int) -> int:
	var entry: = m.u32(_JC_ZONES + _jc_zo(p, z))
	if f56b440(entry & 4095, JoeyMem.ident(entry)) != 0:
		return 0
	match f4022e0(entry & 4095) & 65535:
		386, 396, 397, 421, 487, 634:
			return 1
		726, 727, 728, 766:
			return int(f56a780(1 - p) == 0)
		812:
			return f56a810(1 - p)
	return 0





func f56c180(p: int, z: int) -> int:
	var off: = _jc_zo(p, z)
	m.set_u32(10837504 + off, m.u32(10837504 + off) | 131072)
	if (f4022e0(m.u16(_JC_ZONES + off) & 4095) & 65535) == 1336:
		var flags: = m.u16(10837370 + off)
		if (flags & 512) != 0:
			m.set_u16(10837370 + off, flags & 65023)
			return 0
	var at: = JoeyMem.pl(p) + 16
	m.set_u16(at, m.u16(at) | ((1 << (z & 31)) & 65535))
	return 0





func f56c210(p: int, z: int) -> int:
	var entry_at: = f5700f0(p, 0, z)
	var off: = _jc_zo(p, z)
	var owner: = ((m.u32(entry_at) >> 12) & 1) ^ (m.u32(10837504 + off) & 1)
	var shield: = f56c460(p, z)
	var at: = _JC_ZONES + off

	var high: = off & 4294901760
	var k: = 0
	while k < m.u16(at + JoeyMem.Z_LINKS_N):
		var ref: = m.u16(at + JoeyMem.Z_LINK_REF + k * 2)
		var kind: = m.u8(at + JoeyMem.Z_LINK_KIND + k * 2)
		var extra: = m.u8(at + JoeyMem.Z_LINK_KIND + k * 2 + 1)
		var arg: = high | ref
		match kind & 15:
			1:
				var other: = (((ref & 255) & 1) * JoeyMem.PLAYER_SIZE + (ref >> 8) * JoeyMem.ZONE_SIZE)
				var other_index: = m.u32(_JC_ZONES + other) & 4095
				if other_index != 0 and (m.u8(10837370 + other) & 2) != 0\
				and (m.u8(10837504 + other) & 32) == 0\
				and (m.u32(10844140) & 65536) == 0 and (m.u32(10844140) & 16) == 0\
				and (shield == 0 or (f4025d0(m.u16(_JC_ZONES + other) & 4095) & 65535) == 21):
					match f4022e0(m.u16(_JC_ZONES + other) & 4095) & 65535:
						1068, 1514:
							owner = ref & 255
						1258:
							owner = m.u16(10837372 + other)
			3, 13:
				if (shield == 0 or (f4025d0(arg) & 65535) != 22)\
				and (f567620(arg, 4294967295) == 0 or f569b00(1530) == 0):
					match f4022e0(arg) & 65535:
						552, 640, 990, 1027, 1068, 1213, 1255, 1258, 1514:
							owner = extra & 1
		k += 1
	return owner




func f56c460(p: int, z: int) -> int:
	var off: = _jc_zo(p, z)
	var index: = m.u16(_JC_ZONES + off) & 4095
	if index == 0:
		return 0
	var card_id: = f4022e0(index) & 65535
	if card_id != 1326 and card_id != 1329:
		return 0
	if f56b220(333) == 0 or _s32(z) >= 5 or (m.u8(10837370 + off) & 2) == 0:
		return 0
	if f56b440(index, JoeyMem.ident(m.u32(_JC_ZONES + off))) != 0:
		return 0
	return 1




func f56c510(p: int, z: int) -> int:
	var off: = _jc_zo(p, z)
	if (m.u32(_JC_ZONES + off) & 4095) == 0:
		return 0
	if (m.u8(10837370 + off) & 2) != 0 and _s32(z) < 5 and f5699c0(740) != 0:
		return int((f56f6d0(p, z) & 65535) != 1)
	return 1




func f56c590(ptr: int) -> int:
	var entry: = m.u32(ptr)
	var q: = (entry >> 12) & 1
	var count_at: = _JC_GRAVE_N + q * JoeyMem.PLAYER_SIZE
	var dst: = _JC_GRAVE + q * JoeyMem.PLAYER_SIZE + m.u8(count_at) * 4
	if (entry & 4095) == 0:
		return 0
	if (f4022e0(entry & 4095) & 65535) >= 1920 and (f4022e0(m.u16(ptr) & 4095) & 65535) <= 1923:
		return 0
	f5675c0(dst, ptr)
	_jc_bump_low(count_at, 1)
	return 0



func _jc_bump_low(at: int, delta: int) -> int:
	var v: = m.u16(at)
	v = (v & 65280) | ((v + delta) & 255)
	m.set_u16(at, v)
	return v




func f56c640(ptr: int, tag: int) -> int:
	var entry: = m.u32(ptr)
	var q: = (entry >> 12) & 1
	var count_at: = _JC_BANISH_N + q * JoeyMem.PLAYER_SIZE
	var n: = m.u8(count_at)
	if (entry & 4095) == 0:
		return 0
	if (f4022e0(entry & 4095) & 65535) >= 1920 and (f4022e0(m.u16(ptr) & 4095) & 65535) <= 1923:
		return 0
	f5675c0(_JC_BANISH + q * JoeyMem.PLAYER_SIZE + n * 4, ptr)
	m.set_u16(_JC_BANISH_TAG + q * JoeyMem.PLAYER_SIZE + n * 2, tag & 65535)
	_jc_bump_low(count_at, 1)
	return 0



func f56c720(p: int, i: int) -> int:
	var count_at: = _JC_GRAVE_N + (p & 1) * JoeyMem.PLAYER_SIZE
	if _s32(i) >= (m.u16(count_at) & 255):
		return 0
	var n: = _jc_bump_low(count_at, -1) & 255
	var j: = _s32(i)
	if j < n:
		var at: = (_JC_GRAVE + (p & 1) * JoeyMem.PLAYER_SIZE + j * 4) & 4294967295
		while true:
			f5675c0(at, at + 4)
			j += 1
			at += 4
			if j >= m.u8(count_at):
				break
	return 1



func f56c7c0(p: int, i: int, dst: int) -> int:
	var count_at: = _JC_GRAVE_N + (p & 1) * JoeyMem.PLAYER_SIZE
	if _s32(i) >= m.u8(count_at):
		return 0
	var j: = _s32(i)
	var at: = (_JC_GRAVE + (p & 1) * JoeyMem.PLAYER_SIZE + j * 4) & 4294967295
	f5675c0(dst, at)
	var n: = _jc_bump_low(count_at, -1) & 255
	if j < n:
		while true:
			f5675c0(at, at + 4)
			j += 1
			at += 4
			if j >= m.u8(count_at):
				break
	return 1



func _jc_same_entry(entry_at: int, ptr: int) -> bool:
	if _s32(f44baa0()) > 1000:
		return m.u32(ptr) == m.u32(entry_at)
	return ((m.u32(entry_at) ^ m.u32(ptr)) & 4095) == 0



func f56c870(p: int, ptr: int) -> int:
	var i: = m.u8(_JC_GRAVE_N + (p & 1) * JoeyMem.PLAYER_SIZE) - 1
	while i >= 0:
		if _jc_same_entry(_JC_GRAVE + (p & 1) * JoeyMem.PLAYER_SIZE + i * 4, ptr):
			return f56c720(p, i)
		i -= 1
	return 0




func _jc_grave_to_end(p: int, i: int) -> void :
	var count_at: = _JC_GRAVE_N + (p & 1) * JoeyMem.PLAYER_SIZE
	var grave: = _JC_GRAVE + (p & 1) * JoeyMem.PLAYER_SIZE
	var at: = grave + i * 4
	f5675d0(at, grave + m.u8(count_at) * 4)
	while i < m.u8(count_at):
		f5675c0(at, at + 4)
		i += 1
		at += 4



func f56c910(p: int, index: int) -> int:
	var grave: = _JC_GRAVE + (p & 1) * JoeyMem.PLAYER_SIZE
	var i: = m.u8(_JC_GRAVE_N + (p & 1) * JoeyMem.PLAYER_SIZE) - 1
	while i >= 0:
		if (m.u32(grave + i * 4) & 4095) == (index & 65535):
			_jc_grave_to_end(p, i)
			return 0
		i -= 1
	return 0



func f56c9e0(p: int, ident: int) -> int:
	var grave: = _JC_GRAVE + (p & 1) * JoeyMem.PLAYER_SIZE
	var i: = m.u8(_JC_GRAVE_N + (p & 1) * JoeyMem.PLAYER_SIZE) - 1
	while i >= 0:
		if JoeyMem.ident(m.u32(grave + i * 4)) == (ident & 65535):
			_jc_grave_to_end(p, i)
			return 0
		i -= 1
	return 0




func f56cac0(p: int, index: int, dst: int) -> int:
	var grave: = _JC_GRAVE + (p & 1) * JoeyMem.PLAYER_SIZE
	var i: = m.u8(_JC_GRAVE_N + (p & 1) * JoeyMem.PLAYER_SIZE) - 1
	while i >= 0:
		if (m.u32(grave + i * 4) & 4095) == (index & 65535):
			f5675c0(dst, grave + i * 4)
			return 1
		i -= 1
	return 0




func f56cb40(p: int, ptr: int) -> int:
	var count_at: = _JC_GRAVE_N + (p & 1) * JoeyMem.PLAYER_SIZE
	var grave: = _JC_GRAVE + (p & 1) * JoeyMem.PLAYER_SIZE
	var i: = 0
	while i < m.u8(count_at):
		if _jc_same_entry(grave + i * 4, ptr):
			return i + 1
		i += 1
	return 0



func f56cbd0(p: int, card_id: int) -> int:
	var count_at: = _JC_GRAVE_N + (p & 1) * JoeyMem.PLAYER_SIZE
	var grave: = _JC_GRAVE + (p & 1) * JoeyMem.PLAYER_SIZE
	var found: = 0
	var i: = 0
	while i < m.u8(count_at):
		if (f4022e0(m.u16(grave + i * 4) & 4095) & 65535) == (card_id & 65535):
			found += 1
		i += 1
	return found
