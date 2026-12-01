class_name JoeyPortZN
extends JoeyPortZM



func f579c40(context: int, target: int) -> int:
	var p: = target & 255
	var z: = (target >> 8) & 255
	if (m.u8(context + 2) & 1) == p or z > 4: return 0
	if f56c510(p, z) == 0: return 0
	if (f4025d0(m.u16(context)) & 65535) == 22 and f56c460(p, z) != 0: return 0
	return int((m.u32(JoeyMem.zone(target & 1, z)) & 4095) != 0)


func f579ce0(context: int, target: int) -> int:
	var p: = target & 255
	var z: = (target >> 8) & 255
	var source: = m.u16(context + 2)
	var at: = JoeyMem.zone(target & 1, z)
	var index: = m.u16(at) & 4095
	var skip: = m.u16(JoeyMem.zone(source & 1, (source >> 1) & 31) + 4) if (source & 62) < 21 else 0
	var species: = f56f6f0(p, z, skip) & 65535
	var attribute: = f56f9e0(p, z) & 65535
	if z >= 5 or index == 0 or (m.u8(at + 6) & 2) == 0: return 0
	var id: = f4022e0(m.u16(context)) & 65535
	match id:
		71:
			return int((f4022e0(index) & 65535) == 277 and (source & 1) == p and f56d660(p, z, 71) == 0)
		300, 1182, 1422, 1550: return int(species == 15)
		301: return int(attribute == 2)
		302: return int(species == 3)
		303, 310, 312, 313, 320, 656, 657, 1042, 1060, 1242, 1257, 1258, 1313, 1419, 1420, 1448, 1449, 1450, 1548: return 1
		304, 305: return int(species == 10)
		306, 667: return int(attribute == 1)
		307: return int(species == 11)
		308: return int(attribute == 3)
		309: return int(species == 13)
		311: return int(species == 17)
		314: return int(species == 1)
		315: return int(species == 19)
		316: return int((f4022e0(index) & 65535) in [61, 62, 1249])
		318: return int(species == 12)
		321: return int(species == 2)
		322: return int(species == 18)
		323: return int(attribute == 5)
		324, 962: return int(species == 7)
		325: return int(species == 9)
		326: return int(species == 16)
		327: return int(species == 14)
		650, 1058: return int((source & 1) == p)
		651: return int((f4022e0(index) & 65535) == 365)
		653, 1012: return int(attribute == 4)
		1013: return int(attribute == 6)
		1046, 1047: return int(species != 7)
		1068, 1514: return int((source & 1) != p)
		1540: return int((f4022e0(index) & 65535) == 1339)
	return 0


func f57a470(context: int, target: int) -> int:
	if f579ce0(context, target) == 0: return 0
	return int(f56c510(target & 255, (target >> 8) & 255) != 0)


func f583470(context: int, slot: int, out: int) -> int:
	var ref: = m.u16(context + 6 + slot * 2)
	var p: = ref & 1
	var z: = (ref & 255) >> 4

	if out != 0: m.set_u32(out, (z << 8) | (ref & 15))
	if (m.u16(context + 4) >> 13) <= slot: return 0
	var entry: = m.u32(JoeyMem.zone(p, z))
	if (entry & 4095) == 0: return 0
	return int(((entry >> 12) & 1) + ((entry >> 24) & 127) * 2 == (ref >> 8))


func f583f30() -> int:
	return 0


func f584500(context: int) -> int:
	var source: = m.u16(context + 2)
	if (m.u16(JoeyMem.zone(source & 1, (source >> 1) & 31)) & 4095) != m.u16(context): return 0
	var out: = m.local(4)
	if f583470(context, 0, out) != 0 and f57a470(context, m.u32(out)) != 0:
		if (f4025d0(m.u16(context)) & 65535) == 21 and (m.u16(context + 4) & 4) != 0:
			m.set_u16(context + 4, m.u16(context + 4) | 8)
			return 0
		f574990(source & 1, ((source >> 1) & 31) << 8 | (source & 1), m.u32(out))
		if (f4022e0(m.u16(context)) & 65535) in [962, 1448]:
			f5b9170((source << 15) | 136, (source >> 1) & 31, m.u16(context + 8), 0)
	else:
		m.set_u8(context + 4, m.u8(context + 4) | 8)

	return 0
