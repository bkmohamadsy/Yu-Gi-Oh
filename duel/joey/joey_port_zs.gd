class_name JoeyPortZS
extends JoeyPortZR


var network_transport: Object


func f479b30() -> int:
	if visual_busy_query.is_valid(): return int(visual_busy("modifier_shift"))
	return super.f479b30()



func f5bdc40() -> int:
	return f40cf20()


func f48dd20(player: int) -> int:
	if not visual_busy_query.is_valid(): return super.f48dd20(player)
	return int(f44b980() != 0 and visual_busy("quick_message", player))


func f443e40(source: int, size: int) -> int:
	if network_transport == null:
		return super.f443e40(source, size)
	var packet: = PackedByteArray()
	for i in size: packet.append(m.u8(source + i))
	return int(network_transport.send(packet))


func f444140(target: int) -> int:
	if network_transport == null: return 0
	var packet: PackedByteArray = network_transport.receive()
	for i in packet.size(): m.set_u8(target + i, packet[i])
	return packet.size()


func f444210() -> int:
	return int(network_transport != null and network_transport.is_host)


func f444220() -> int:
	return int(network_transport != null and network_transport.players() == 2)


func f444230() -> int:
	if network_transport != null: network_transport.close()
	return 0


func f44b9c0() -> int:
	return m.u32(6238864)


func f44b9d0(seed: int) -> int:
	m.set_u32(6238864, seed)
	return 0


func f5bd210() -> int:
	var main_count: = m.u16(10833724)
	var fusion_count: = m.u16(10833728)
	m.set_u16(10846560, 61444)
	m.set_u16(10846562, ((fusion_count & 255) << 8) | (main_count & 255))
	m.copy(10846564, 10833504, main_count * 2)
	m.copy(10846564 + main_count * 2, 10833694, fusion_count * 2)
	f443e40(10846560, (main_count + fusion_count + 2) * 2)
	return 0


func f5bd2a0() -> int:
	var seed: = f44b9c0()
	m.set_u16(10846560, 61445)
	m.set_u16(10846562, seed)
	m.set_u16(10846564, seed >> 16)
	f443e40(10846560, 6)
	return 0


func f5bdac0() -> int:
	return (m.u8(JoeyMem.TURN) & 32) >> 5


func f5bdad0() -> int:
	if m.u32(JoeyMem.CMD_STATE) & 16384: return 0
	var remote: = int(m.u8(JoeyMem.TURN) & 16 != 0 and (( ~ m.u32(JoeyMem.MODE) ^ m.u8(JoeyMem.TURN)) & 1) == 0)
	var pending: = _s32(m.u32(10846816) << 7) >> 28
	return int(pending + remote > 0)


func f5bdb20() -> int:
	m.clear(10846048, 828)
	m.set_u16(JoeyMem.TURN, m.u16(JoeyMem.TURN) & 65503)
	return 0


func f5bdb40() -> int:
	if f5bd2d0() == 0: return 1
	match m.u32(10846816) & 7:
		0: f5bd210()
		1:
			if m.u32(10846816) & 8 == 0: return 0
		2:
			if f444210() != 0: f5bd2a0()
			elif m.u32(10846816) & 16 == 0: return 0
		_: return 1
	var flags: = m.u32(10846816)
	m.set_u32(10846816, flags ^ ((flags + 1 ^ flags) & 7))
	return 0


func f5bd2d0() -> int:
	if m.u32(10846816) & 32:
		f444230()
		return 1
	m.set_u16(10846048, 61440)
	var size: = f444140(10846048)
	if size == 0:
		if f444220() != 0 and f5bdac0() == 0: return 1
		m.set_u16(JoeyMem.TURN, m.u16(JoeyMem.TURN) | 32)
		return 0
	var op: = m.u16(10846048)
	var data: = 10846050
	var value: = m.u16(data)
	f5bd0f0(op, 0)
	match op:
		61440: pass
		61442:
			m.set_u32(10846816, m.u32(10846816) | 32)
			var result: = 3 - value if value < 3 else 3
			m.set_u16(JoeyMem.TURN, ((result & 3) << 6) | (m.u16(JoeyMem.TURN) & 65343))
			f44b9e0(result & 3)
			f5bd050(61443, 0, 0, 0)
		61443: m.set_u32(10846816, m.u32(10846816) | 32)
		61444:
			var main_count: = m.u8(data)
			var fusion_count: = m.u8(data + 1)
			m.set_u16(10833950, main_count)
			m.set_u16(10833952, 0)
			m.set_u16(10833954, fusion_count)
			m.copy(10833730, data + 2, main_count * 2)
			m.copy(10833920, data + 2 + main_count * 2, fusion_count * 2)
			m.set_u32(10846816, m.u32(10846816) | 8)
		61445:
			f44b9d0(value | (m.u16(data + 2) << 16))
			m.set_u32(10846816, m.u32(10846816) | 16)
		61446: f48dd00(1, f402560(value + 2500))
		61505: f5b93f0(value, m.u16(data + 2), m.u16(data + 4), m.u16(data + 6))
		61506: m.set_u32(10846816, m.u32(10846816) | 256)
		61521:
			m.set_u8(10837226, 0)
			m.set_u32(10846816, m.u32(10846816) | 512)
		61522, 61525: m.set_u32(10846816, m.u32(10846816) | 1024)
		61523, 61526:
			f5ba960(int(op == 61526), data)
			m.set_u8(10837225, m.u8(10837225) | 64)
			m.set_u32(10846816, m.u32(10846816) | 1024)
		61524:
			m.copy(10837288, data, 20)
			m.set_u8(10837226, 128)
			m.set_u32(10846816, m.u32(10846816) | 512)
		61527: f598590(value, m.u16(data + 2), m.u16(data + 4) | (m.u16(data + 6) << 16))
		61528:
			if value == 0: f579890()
			elif value == 1: f579810()
		61529:
			var count: = m.u8(data)
			m.set_u16(10837140, ((count & 127) << 8) | (m.u16(10837140) & 33023))
			for i in count:
				m.set_u8(10837142 + i, m.u8(data + 1 + i * 5))
				m.set_u32(10837160 + i * 4, m.u32(data + 2 + i * 5))
		61530:
			m.copy(10834048, data, 20)
			f5ad710()
		61531: m.set_u32(10846816, m.u32(10846816) | 64)
		61553:
			var bits: = (m.u8(data) & 127) << 1
			var old: = m.u16(10846872)
			m.set_u16(10846872, (bits | (old & 65281)) ^ (int((bits & 255) > 2) ^ (old & 1)))
			m.copy(10846820, data + 2, 40)
			m.set_u8(10846871, 0)
			m.set_u32(10846816, m.u32(10846816) | 524288)
		61554: f5ba310(value, m.u32(data + 2), m.u16(data + 10), m.u32(data + 6))
		61555:
			m.set_u32(10846816, m.u32(10846816) | 1048576)
			var count: = m.u16(10837120)
			m.copy(10836780 + count * 20, data, 20)
			if count > 1: m.copy(10836760 + count * 20, data + 20, 20)
		61569, 61585:
			m.set_u32(10846840, 0)
			m.copy(10846820, data, size)
			m.set_u8(10846870 if op == 61569 else 10846869, 0)
			m.set_u32(10846816, m.u32(10846816) | (32768 if op == 61569 else 131072))
		61570, 61586:
			m.set_u32(10846816, m.u32(10846816) | (65536 if op == 61570 else 262144))
			m.copy(10836800 + m.u8(10837127) * 20, data, 20)
		61601:
			f5bcd60(m.u32(JoeyMem.MODE) & 1, value, data + 2, 8)
			m.set_u8(10844176, m.u8(10844176) | 1)
		61602:
			m.copy(10844194, data, 16)
			m.set_u32(10846816, m.u32(10846816) | 16384)
		_:
			if op != 61184: f5bd050(61184, 0, 0, 0)
			m.set_u16(JoeyMem.TURN, m.u16(JoeyMem.TURN) | 32)
			return 0
	return 1
