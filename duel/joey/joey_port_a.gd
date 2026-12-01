class_name JoeyPortA
extends JoeyBase





const _JA_HAND_N: = 10837352
const _JA_GRAVE_N: = 10837354
const _JA_BANISH_N: = 10837356
const _JA_HAND: = 10839092
const _JA_DECK: = 10839412
const _JA_FUSION: = 10839732
const _JA_GRAVE: = 10839792
const _JA_BANISH: = 10840172


const _JA_SAME_NAME: = [[34, 1210], [61, 1249], [57, 1901], [1003, 1034], [1245, 1902]]
const _JA_567620: = [39, 82, 83, 101, 170, 223, 265, 427, 461, 468, 489, 500, 
	539, 540, 561, 582, 585, 590, 601, 610, 729, 731, 762, 1048, 1106, 
	1116, 1163, 1254, 1255, 1256, 1307, 1330, 1337, 1338, 1435, 1436, 1512, 1521, 1524]
const _JA_567A00: = [55, 56, 62, 66, 368, 373, 391, 726, 727, 728, 741, 766, 
	845, 1202, 1257, 1514, 1515, 1516, 1517, 1518, 1519]
const _JA_567B00: = [300, 301, 302, 303, 304, 305, 306, 307, 308, 309, 310, 
	311, 312, 313, 314, 315, 316, 318, 320, 321, 322, 323, 324, 325, 
	326, 327, 650, 651, 653, 656, 657, 667, 962, 1012, 1013, 1042, 1046, 
	1047, 1058, 1060, 1068, 1182, 1313, 1419, 1420, 1422, 1448, 1449, 1450, 1540, 
	1548, 1550]
const _JA_567C90: = [319, 348, 680, 681, 684, 939, 960, 969, 990, 1002, 1015, 
	1016, 1023, 1027, 1043, 1072, 1073, 1075, 1076, 1082, 1098, 1157, 1179, 1211, 
	1214, 1220, 1244, 1248, 1301, 1316, 1317, 1319, 1325, 1415, 1428, 1451, 1527, 
	1534, 1546]
const _JA_567F80: = [337, 338, 339, 340, 341, 342, 343, 344, 345, 968, 970, 
	1006, 1007, 1010, 1014, 1025, 1039, 1070, 1071, 1077]
const _JA_568030: = [15, 81, 88, 261, 370, 371, 372, 390, 401, 416, 419, 428, 
	505, 511, 579, 651, 730, 742, 845, 1017, 1112, 1161, 1324, 1334, 1428, 
	1430, 1432, 1433, 1439, 1442, 1444, 1510, 1513, 1525, 1532, 1547]
const _JA_568310: = [81, 390, 651, 845, 1430, 1433, 1439, 1444, 1547]
const _JA_5683F0_13: = [650, 657, 688, 1015, 1016, 1075, 1076, 1082, 1178, 1203, 1204, 
	1244, 1314, 1415, 1534]



static func _ja_dec_high(v: int) -> int:
	return ((( ~ v) & 255) ^ ((v & 65280) - 1)) & 65535



func f5674a0(entry: int) -> int:
	m.set_u32(entry, m.u32(entry) & 4278697983)
	return 0



func f5674b0(p: int, z: int) -> int:
	f5674a0(JoeyMem.zone(p, z))
	return 0




func f5674e0(a: int, b: int) -> int:
	var u1: = f4022e0(a) & 65535
	var u2: = f4022e0(b) & 65535
	if u1 > 1999:
		u1 -= 2000
	if u2 > 1999:
		u2 -= 2000
	if u1 == u2:
		return 1
	for pair in _JA_SAME_NAME:
		if u1 in pair:
			return int(u2 in pair)
	return 0



func f5675c0(dst: int, src: int) -> int:
	m.set_u32(dst, m.u32(src))
	return 0



func f5675f0(index: int) -> int:
	var card_id: = f4022e0(index) & 65535
	return int((card_id > 725 and card_id < 729) or card_id == 766)



func f567620(index: int, mode: int) -> int:
	var card_id: = f4022e0(index) & 65535
	if card_id == 640:
		return int(mode != 1)
	return int(card_id in _JA_567620)



func f567990(index: int) -> int:
	if (f4025d0(index) & 65535) >= 21:
		return 0
	var frame1: = int(s16(f402740(index)) == 1)
	var card_id: = f4022e0(index) & 65535
	if card_id in [730, 812, 1241, 1334, 1526]:
		return 1
	return frame1



func f567a00(index: int) -> int:
	if (f4025d0(index) & 65535) >= 21:
		return 0
	var frame: = f402740(index) & 65535
	if frame == 0:
		return 0
	if frame > 1 and frame < 4:
		return 1
	return int((f4022e0(index) & 65535) in _JA_567A00)



func f567ad0(index: int) -> int:
	if (f4025d0(index) & 65535) < 21 and s16(f402740(index)) == 2:
		return 1
	return 0



func f567b00(index: int) -> int:
	return int((f4022e0(index) & 65535) in _JA_567B00)




func f567c90(entry: int) -> int:
	if f567b00(m.u16(entry)) != 0:
		if (f4022e0(m.u16(entry)) & 65535) == 650:
			return int(m.u16(entry + 10) != 2)
		return 1
	return int((f4022e0(m.u16(entry)) & 65535) in _JA_567C90)



func f567f80(index: int) -> int:
	return int((f4022e0(index) & 65535) in _JA_567F80)



func f568030(index: int) -> int:
	return int((f4022e0(index) & 65535) in _JA_568030)



func f5682d0(index: int) -> int:
	return int((f4022e0(index) & 65535) in [57, 71, 424, 1901])



func f568310(index: int) -> int:
	return int((f4022e0(index) & 65535) in _JA_568310)



func f5683f0(index: int, loc: int) -> int:
	var card_id: = f4022e0(index) & 65535
	if card_id in [1028, 1029, 1030, 1321, 1525, 1531]:
		return 1
	match loc & 4294967295:
		13:
			card_id = f4022e0(index) & 65535
			return int((card_id > 369 and card_id < 373) or card_id == 1535)
		14:
			return int((f4022e0(index) & 65535) in [1140, 1179, 1304])
		19:
			return int((f4022e0(index) & 65535) in _JA_5683F0_13)
		21:
			return int((f4022e0(index) & 65535) in [950, 1301])
	return 0



func f568580(index: int) -> int:
	return int((f4022e0(index) & 65535) in [108, 257, 268, 641])



func f5685c0(index: int) -> int:
	var card_id: = f4022e0(index) & 65535
	if card_id >= 1541 and card_id <= 1544:
		return 1
	if f5709d0(0, 1312) != 0:
		return 1
	return f56b440(index, 4294967295)




func f568610(p: int, z: int, entry: int, face: int, position: int) -> int:
	var at: = JoeyMem.zone(p, z)
	f5bddf0(at, 144)
	f5675c0(at, entry)
	m.set_u16(at + 4, m.u16(JoeyMem.PLAYER))
	m.set_u16(JoeyMem.PLAYER, m.u16(JoeyMem.PLAYER) + 1)
	m.set_u16(at + 6, ((m.u16(at + 6) & 65532) ^ (face & 1)) | ((position & 1) << 1) | 512)
	m.set_u32(at + 140, m.u32(at + 140) | 131072)
	f570710(p, z, 0, int((p & 4294967295) != ((m.u32(entry) >> 12) & 1)))
	var mask: = JoeyMem.PLAYER + 16 + (p & 1) * JoeyMem.PLAYER_SIZE
	m.set_u16(mask, m.u16(mask) & ~ (1 << (z & 31)))
	return 0




func f5686e0(p: int, z: int, entry: int, flag: int) -> int:
	var at: = JoeyMem.zone(p, z)
	var index: = m.u16(entry) & 4095
	f5bddf0(at, 144)
	f5675c0(at, entry)
	m.set_u16(at + 4, m.u16(JoeyMem.PLAYER))
	m.set_u16(JoeyMem.PLAYER, m.u16(JoeyMem.PLAYER) + 1)
	m.set_u16(at + 8, 0)
	m.set_u16(at + 6, ((flag & 1) << 1) | (m.u16(at + 6) & 64448))
	f570710(p, z, 0, int((p & 4294967295) != ((m.u32(entry) >> 12) & 1)))
	if flag & 4294967295 == 0 and s16(f4025d0(index)) == 22 and s16(f402700(index)) != 5:
		if f5699c0(1180) == 0:
			m.set_u8(at + 7, m.u8(at + 7) | 4)
	return 0





func f5687d0(key: int) -> int:
	key &= 4294967295
	for p in 2:
		for z in 11:
			var e: = m.u32(JoeyMem.zone(p, z))
			if (e & 4095) != 0 and JoeyMem.ident(e) == key:
				return (z << 8) | p
	for p in 2:
		var pl: = p * JoeyMem.PLAYER_SIZE
		var counts: = m.u16(_JA_GRAVE_N + pl)
		for i in counts & 255:
			if JoeyMem.ident(m.u32(_JA_GRAVE + pl + i * 4)) == key:
				return (i << 16) | 3584 | p
		for i in m.u8(_JA_BANISH_N + pl):
			if JoeyMem.ident(m.u32(_JA_BANISH + pl + i * 4)) == key:
				return (i << 16) | 3840 | p
		for i in m.u16(_JA_HAND_N + pl) >> 8:
			if JoeyMem.ident(m.u32(_JA_DECK + pl + i * 4)) == key:
				return (i << 16) | 3328 | p
		for i in counts >> 8:
			if JoeyMem.ident(m.u32(_JA_FUSION + pl + i * 4)) == key:
				return (i << 16) | 3072 | p
	for p in 2:
		var pl: = p * JoeyMem.PLAYER_SIZE
		for i in m.u8(_JA_HAND_N + pl):
			if JoeyMem.ident(m.u32(_JA_HAND + pl + i * 4)) == key:
				return (i << 16) | 2816 | p
	for slot in 2:
		if JoeyMem.ident(m.u32(JoeyMem.DETACHED + slot * JoeyMem.ZONE_SIZE)) == key:
			var battle: = m.u32(JoeyMem.BATTLE) & 65535
			if slot == 0:
				return 4294901760 | (((battle >> 8) & 7) << 8) | (battle & 1)
			return 4294901760 | (((battle >> 11) & 7) << 8) | ((battle >> 1) & 1)
	return 4096



func f568ad0(p: int, key: int) -> int:
	var pl: = (p & 1) * JoeyMem.PLAYER_SIZE
	for i in m.u8(_JA_GRAVE_N + pl):
		if JoeyMem.ident(m.u32(_JA_GRAVE + pl + i * 4)) == key & 4294967295:
			return i
	return -1



func f568b30(p: int, key: int) -> int:
	var pl: = (p & 1) * JoeyMem.PLAYER_SIZE
	for i in m.u8(_JA_HAND_N + pl):
		if JoeyMem.ident(m.u32(_JA_HAND + pl + i * 4)) == key & 4294967295:
			return i
	return -1



func f568b90(key: int) -> int:
	var at: = f5687d0(key)
	if at == 4096:
		return 0
	return f570230(at & 255, (at >> 8) & 255, at >> 16) & 65535



func f568bd0(entry: int) -> int:
	if f567a00(m.u16(entry) & 4095) != 0:
		return (m.u32(entry) >> 14) & 1
	return 1



func f568c00(p: int, src: int) -> int:
	var pl: = (p & 1) * JoeyMem.PLAYER_SIZE
	var n: = m.u16(_JA_HAND_N + pl) >> 8
	while n > 0:
		f5675c0(_JA_DECK + pl + n * 4, _JA_DECK + pl + (n - 1) * 4)
		n -= 1
	var v: = m.u16(_JA_HAND_N + pl)
	m.set_u16(_JA_HAND_N + pl, ((v & 65280) + 256) ^ (v & 255))
	f5675c0(_JA_DECK + pl, src)
	return 0



func f568ca0(p: int, src: int) -> int:
	var pl: = (p & 1) * JoeyMem.PLAYER_SIZE
	f5675c0(_JA_DECK + pl + (m.u16(_JA_HAND_N + pl) >> 8) * 4, src)
	var v: = m.u16(_JA_HAND_N + pl)
	m.set_u16(_JA_HAND_N + pl, ((v & 65280) + 256) ^ (v & 255))
	return 0



func f568d10(p: int, src: int) -> int:
	var pl: = (p & 1) * JoeyMem.PLAYER_SIZE
	f5675c0(_JA_FUSION + pl + (m.u16(_JA_GRAVE_N + pl) >> 8) * 4, src)
	var v: = m.u16(_JA_GRAVE_N + pl)
	m.set_u16(_JA_GRAVE_N + pl, ((v & 65280) + 256) ^ (v & 255))
	return 0



func f568fa0(p: int, index: int, out: int) -> int:
	var pl: = (p & 1) * JoeyMem.PLAYER_SIZE
	var n: = m.u16(_JA_HAND_N + pl) >> 8
	for i in n:
		if (m.u32(_JA_DECK + pl + i * 4) & 4095) == (index & 65535):
			f5675c0(out, _JA_DECK + pl + i * 4)
			return 1
	return 0




func f569010(p: int, i: int, out: int) -> int:
	var pl: = (p & 1) * JoeyMem.PLAYER_SIZE
	var count: = _JA_HAND_N + pl
	i = _s32(i)
	if i >= m.u16(count) >> 8:
		return 0
	var at: = _JA_DECK + pl + i * 4
	f5675c0(out, at)
	m.set_u16(count, _ja_dec_high(m.u16(count)))
	while i < m.u16(count) >> 8:
		f5675c0(at, at + 4)
		i += 1
		at += 4
	return 1




func _ja_remove(count: int, list: int, entry: int) -> int:
	if m.u16(count) & 65280 == 0:
		return 0
	var i: = 0
	while true:
		var same: bool
		if _s32(f44baa0()) < 1001:
			same = ((m.u32(list + i * 4) ^ m.u32(entry)) & 4095) == 0
		else:
			same = m.u32(entry) == m.u32(list + i * 4)
		if same:
			m.set_u16(count, _ja_dec_high(m.u16(count)))
			while i < m.u16(count) >> 8:
				f5675c0(list + i * 4, list + i * 4 + 4)
				i += 1
			return 1
		i += 1
		if i >= m.u16(count) >> 8:
			return 0
	return 0



func f5690d0(p: int, entry: int) -> int:
	var pl: = (p & 1) * JoeyMem.PLAYER_SIZE
	return _ja_remove(_JA_HAND_N + pl, _JA_DECK + pl, entry)



func f5691d0(p: int) -> int:
	var card: = m.local(4)
	m.set_u32(card, p)
	if f569010(p, 0, card) != 0:
		f56cef0(p, card)
	return 0



func f569200(p: int, entry: int) -> int:
	var pl: = (p & 1) * JoeyMem.PLAYER_SIZE
	return _ja_remove(_JA_GRAVE_N + pl, _JA_FUSION + pl, entry)



func f569300(p: int, card_id: int) -> int:
	var pl: = (p & 1) * JoeyMem.PLAYER_SIZE
	if m.u16(_JA_HAND_N + pl) & 65280 == 0:
		return 0
	var n: = 0
	var i: = 0
	while true:
		if (f4022e0(m.u16(_JA_DECK + pl + i * 4) & 4095) & 65535) == (card_id & 65535):
			n += 1
		i += 1
		if i >= m.u16(_JA_HAND_N + pl) >> 8:
			break
	return n



func f5695e0(p: int, z: int, k: int) -> int:
	var at: = JoeyMem.zone(p, z)
	k = _s32(k)
	if k >= m.u16(at + 10):
		return 0
	m.set_u16(at + 10, m.u16(at + 10) - 1)
	while k < m.u16(at + 10):
		var ref: = at + 12 + k * 2
		m.set_u16(ref, m.u16(ref + 2))
		m.set_u16(ref + 64, m.u16(ref + 66))
		k += 1
	return 0




func f569660(card_id: int) -> int:
	var v: = card_id & 65535
	if v == 1069:
		return 7
	if v == 1547:
		return 14
	if v > 1547:
		return 0
	var d: = 0
	var first: = 0
	if v < 1069:
		d = (v - 329) & 4294967295
		first = 1
	else:
		d = (v - 1125) & 4294967295
		first = 8
	if d <= 5:
		return first + d
	return d & 4294901760



func f569720(p: int, card_id: int) -> int:
	for z in range(5, 11):
		var at: = JoeyMem.zone(p, z)
		var index: = m.u16(at) & 4095
		if index != 0 and (m.u8(at + 6) & 2) != 0:
			if (f4022e0(index) & 65535) == (card_id & 65535):
				return z
	return -1




func f569790(p: int, z: int, card_id: int) -> int:
	var at: = JoeyMem.zone(p, z)
	if (f4022e0(m.u16(at) & 4095) & 65535) != (card_id & 4294967295):
		return 0
	if (m.u8(at + 6) & 2) == 0 or (m.u8(at + 140) & 34) != 0:
		return 0
	var e: = m.u32(at)
	if f56b440(e & 4095, JoeyMem.ident(e)) == 0:
		return 1
	return 0





func f569820(p: int, card_id: int, skip: int) -> int:
	var count: = 0
	var monster: = (f4025d0(f402460(card_id)) & 65535) < 21
	var first: = 0 if monster else 5
	var last: = 5 if monster else 11
	for z in range(first, last):
		var at: = JoeyMem.zone(p, z)
		var index: = m.u32(at) & 4095
		if index == 0 or z == (skip & 4294967295):
			continue
		if (f4022e0(index) & 65535) != (card_id & 65535):
			continue
		var status: = m.u32(at + 140)
		if ((m.u8(at + 6) >> 1) & ~ (status >> 5) & ~ (status >> 1) & 1) == 0:
			continue

		if monster and ((1 << (((p << 4) + z) & 31)) & m.u32(10844144)) != 0:
			continue
		var e: = m.u32(at)
		if f56b440(index, JoeyMem.ident(e)) == 0:
			count += 1
	return count
