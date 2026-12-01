class_name JoeyPortZB
extends JoeyPortZA


func f57e160(at: int, p: int, owner: int, z: int) -> int:
	var obj: = JoeyMem.zone(owner, z)
	var entry: = m.u32(obj)
	m.set_u16(at, entry & 4095)
	m.set_u16(at + 2, (((int(p != owner) << 13) | (z & 31)) << 1) | ((m.u16(at + 2) & 49088) ^ (owner & 1)))
	m.set_u16(at + 4, (m.u16(at + 4) & 57375) | (JoeyMem.ident(entry) << 5))
	return f57e490(at, 0) if m.u8(obj + 6) & 2 else f57e650(at, 0)

func f57e220(at: int, p: int, z: int) -> int:
	var entry: = m.u32(10839092 + (p & 1) * 3396 + z * 4)
	m.set_u16(at, entry & 4095)
	m.set_u16(at + 2, ((m.u16(at + 2) & 49110) ^ (p & 1)) | 22)
	m.set_u16(at + 4, (m.u16(at + 4) & 57375) | (JoeyMem.ident(entry) << 5))
	return f57e650(at, 0)

func f5975c0(at: int, p: int, kind: int, z: int) -> int:
	match kind:
		0, 5: return 8 if f57e160(at, m.u16(JoeyMem.MODE) & 1, p, kind + z) != 0 else 0
		11:
			var index: = m.u16(10839092 + (p & 1) * 3396 + z * 4) & 4095
			if _s32(f57e0c0(index)) > 0:
				f45e240(4)
				if _s32(f57e0c0(index)) > 1 and f57e220(at, p, z) != 0:
					return 8
		12, 13, 14, 15: return f5a0010(p, kind) | f5a0070(at, m.u32(10833988), m.u32(10833992))
	return 0

func f5976f0(p: int, index: int, event: int) -> int:
	match event:
		1:
			if _jv_ai(p):
				return 1
			return int(p != m.u8(JoeyMem.TURN) & 1 and s16(f4025d0(index)) == 21)
		3: return 1 if _jv_ai(p) else int(p != m.u8(JoeyMem.TURN) & 1)
		5, 6, 7:
			var card: = f4022e0(index) & 65535
			if (event in [5, 6] and card in [969, 680, 681, 1002, 1425]) or (event == 7 and card in [969, 1325, 1425]):
				return 1
			return int(f402690(index) != 0)
		8: return int(s16(f4022e0(index)) == 1325)
		13, 14, 19, 20, 21: return f5683f0(index, event)
		16: return int(s16(f4022e0(index)) in [1140, 1304])
		18: return 1
		22: return int(p != m.u8(JoeyMem.TURN) & 1 and s16(f4022e0(index)) == 1017)
		26: return int(s16(f4022e0(index)) == 1136)
		27: return int(s16(f4022e0(index)) == 1141)
		28: return int(f4022e0(index) & 65535 in [1134, 1135, 1149, 1301])
		30: return int(s16(f4022e0(index)) == 1142)
	return 0

func f597a00(p: int) -> int:
	var at: = m.local(20)
	for owner in range(2):
		for z in range(10):
			var index: = m.u16(JoeyMem.zone(owner, z)) & 4095
			if index != 0 and f57e160(at, p, owner, z) != 0 and f5976f0(p, index, (m.u32(at + 2) >> 6) & 63) != 0:
				return 1
	if p == m.u8(JoeyMem.TURN) & 1:
		for z in range(m.u8(JoeyMem.pl(p) + 8)):
			var index: = m.u16(10839092 + (p & 1) * 3396 + z * 4) & 4095
			if index != 0 and f57e220(at, p, z) != 0 and f5976f0(p, index, (m.u32(at + 2) >> 6) & 63) != 0:
				return 1
	return 0

func f597b50(text: int) -> int:
	m.set_u8(text, 0)
	var count: = (m.u32(10837140) >> 8) & 127
	if count != 0:
		var event: = m.u8(10837141 + count)
		var data: = m.u32(10837156 + count * 4)
		var message: = -1
		match event:
			1: message = 258
			3: message = 251
			5, 6, 7, 8:
				message = {5: 252, 6: 254, 7: 256, 8: 175}[event] + (((data >> 8) & 1) ^ (m.u16(JoeyMem.MODE) & 1))
			10: message = 178
			11: message = 179
			12: message = 180
			13:
				if m.u32(10844224) & 14336 < 8193:
					var temp: = m.local(256)
					f5bdfc0(temp, 266, data & 65535)
					f5bdfc0(text, temp, data >> 16)
			14: message = 186 - int((( ~ m.u8(JoeyMem.MODE)) & 1) != ((data >> 24) & 15))
			16: message = 189 + int(((data >> 16) & 255) == ( ~ m.u32(JoeyMem.MODE)) & 1)
			18: message = 182 + ((m.u32(JoeyMem.MODE) ^ m.u32(10844224)) & 1)
			19:
				var battle: = m.u32(10844224)
				if battle & 14336 < 8193:
					var obj: = JoeyMem.zone((battle >> 1) & 1, (battle >> 11) & 7)
					if m.u16(obj) & 4095 and m.u8(obj + 6) & 2:
						f5bdf40(text, 177, f402290(m.u16(obj) & 4095))
			21: message = 184
			22: message = 272
			23, 24, 25, 26: message = 193 + event - 23
			27: message = 197 + int((data & 255) == ( ~ m.u32(JoeyMem.MODE)) & 1)
			28:
				if data & 16384:
					message = 267
				elif (data >> 18) & 15 == 11:
					message = 199
				elif (data >> 18) & 15 == 14:
					message = 268
			29: message = 200
			30: message = 201 + int((data & 255) == ( ~ m.u32(JoeyMem.MODE)) & 1)
		if message >= 0:
			f5bde30(text, message)
		f5bde70(text, 6206936)
	f5bde70(text, 269)
	return 0

func f598590(p: int, event: int, data: int) -> int:
	if m.u8(JoeyMem.TURN) & 16 and (( ~ m.u32(JoeyMem.MODE) ^ m.u8(JoeyMem.TURN)) & 1) == 0:
		var packet: = m.local(8)
		m.set_u16(packet, p)
		m.set_u16(packet + 2, event)
		m.set_u32(packet + 4, data)
		f5bd090(61527, packet, 8)
		return 0
	if m.u32(10837140) & 32768 == 0:
		if m.u32(10837140) & 255 == 0:
			m.set_u32(10837140, ((m.u32(10837140) & 4278223359) | ((event & 255) << 16) | 256))
			m.set_u32(10837160, data)
		else:
			var i: = mini((m.u32(10837140) >> 8) & 127, 15)
			m.set_u8(10837142 + i, event)
			m.set_u32(10837160 + i * 4, data)
			_jw_step(10837140, 32512)
		m.set_u16(10837224, ((((p & 1) | 2) << 1 | (p & 1)) << 11) | (m.u16(10837224) & 40991))
	return 0

func _jzb_select(at: int, chain: bool, repeat_hover: bool = false) -> void :
	var changed: = f5b88d0()
	var p: = m.u32(10833988)
	var kind: = m.u32(10833992)
	var z: = m.u32(10833996)
	if changed != 0 or m.u16(10844164) & 1 == 0:
		var select: = kind in [12, 13, 14, 15]
		var hover: = s16(f5beeb0()) if repeat_hover else 0
		if kind in [0, 5, 10, 11]:
			if not repeat_hover:
				hover = s16(f5beeb0())
			select = hover != 0 and (s16(f5beeb0()) != 0 if repeat_hover else f5beed0() != 0)
		if select:
			m.set_u16(10844168, m.u16(10844168) & 65280)
			m.set_u16(10844166, f5baa00(at, p, kind, z) if chain else f5975c0(at, p, kind, z))
			m.set_u16(10844164, (m.u16(10844164) & 65534) | int(m.u16(10844166) != 0))
		f5b88a0()
		if m.u16(10844164) & 1 == 0:
			m.set_u16(10844168, m.u16(10844168) & 65280)
			f5bf4b0()
			return
	f5b8910()

func _jzb_reset_selection() -> void :
	m.set_u16(10844164, m.u16(10844164) & 65534)
	m.set_u16(10844168, m.u16(10844168) & 65280)
	f5bf4b0()

func _jzb_packet() -> void :
	var count: = (m.u32(10837140) >> 8) & 127
	var packet: = m.local(1 + count * 5)
	m.set_u8(packet, count)
	for i in range(count):
		m.set_u8(packet + 1 + i * 5, m.u8(10837142 + i))
		m.set_u32(packet + 2 + i * 5, m.u32(10837160 + i * 4))
	f5bd090(61529, packet, 1 + count * 5)

func f597e90() -> int:
	var step: = (m.u32(10837224) >> 5) & 63
	if step == 0:
		if f5bc050() != 0:
			return 1
		m.set_u32(10837224, m.u32(10837224) & 4294950911)
		f5bddf0(10837248, 20)
		m.set_u16(10837250, (m.u16(10837250) & 65534) | ((m.u32(10837224) >> 11) & 1))
		if f597a00((m.u32(10837224) >> 11) & 1) == 0:
			_jw_state(10837224, 416, 1600)
			return 0
		_jw_step(10837224, 2016)
		step = 1
	match step:
		1:
			var p: = (m.u32(10837224) >> 11) & 1
			if _jv_ai(p):
				if f5b3b50(p) == 0:
					_jw_state(10837224, 416, 1600)
				else:
					_jw_state(10837224, 1664, 352)
				return 0
			if m.u8(JoeyMem.TURN) & 16 and p == ( ~ m.u8(JoeyMem.MODE)) & 1:
				_jw_state(10837224, 1376, 640)
				return 0
			var text: = m.local(256)
			f597b50(text)
			f5bf800(text)
			f5bf9a0(1, 0)
			_jw_step(10837224, 2016)
			return 0
		2:
			if m.u16(10836148) != 0:
				m.set_u16(10844164, m.u16(10844164) & 65532)
				_jw_state(10837224, 1696, 320)
				return 0
		10:
			if f5beed0() == 0 or m.u32(10833492) & 2:
				_jzb_reset_selection()
				if m.u32(10833492) & 258:
					_jw_state(10837224, 1984, 32)
				return 0
			_jzb_select(10837248, false)
			if m.u16(10844164) & 2:
				_jw_step(10837224, 2016)
			return 0
		11:
			var p: = (m.u16(10844170) >> 8) & 1
			var kind: = m.u16(10844170) >> 9
			if m.u8(10844164) & 120 == 96:
				f41cea0(p, kind)
				f40c940(p, kind - 11, 4294967295, kind)
				_jw_clear_window()
				_jw_step(10837224, 2016, -1)
				return 0
			match kind:
				0, 5:
					_jw_clear_window()
					var z: = m.u8(10844172) + kind
					var obj: = JoeyMem.zone(p, z)
					var face: = int(m.u8(obj + 6) & 2 != 0)
					if face == 0:
						f5b9170((m.u16(10844170) & 65281) << 7 | 145, z, 0, 0)
					f5ba4d0(((((m.u16(10844170) >> 8) << 10) | face) << 21) | ((z & 31) << 16) | m.u16(10844162), JoeyMem.ident(m.u32(obj)), 0)
				11:
					f59fd60(1, 0, 10837248)
					if m.u16(10844164) & 2:
						return 0
				13, 14: f59ff50(0, p, kind)
			_jw_state(10837224, 8192, 16384)
			return 1
		20:
			_jzb_packet()
			f5bd090(61521, 0, 0)
			m.set_u32(10837224, m.u32(10837224) & 4294950911)
			m.set_u32(10846816, m.u32(10846816) & 4294966271)
			_jw_step(10837224, 2016)
			return 0
		21:
			if m.u32(10846816) & 1024 == 0:
				return 0
			if m.u32(10837224) & 16384:
				m.set_u32(10837224, m.u32(10837224) & 4294959103)
				return 1
		50:

			m.set_u16(10837224, m.u16(10837224) ^ 2048)
			if ((m.u16(10837224) >> 1) & 2048) != m.u16(10837224) & 2048:
				m.set_u32(10837224, m.u32(10837224) & 4294965279)
				return 0
			m.set_u32(10837140, m.u32(10837140) & 4294934783)
			m.set_u32(10837224, m.u32(10837224) & 4294959103)
			return 1
		_: return 1
	_jw_state(10837224, 416, 1600)
	return 0

func f5986a0() -> int:
	var chain: = m.u8(10837226) & 128 != 0
	var at: = 10837288 if chain else 0
	match m.u8(10837226) & 127:
		0:
			var text: = m.local(256)
			if chain:
				f5bdf40(text, 7 if f4025d0(m.u16(at)) & 65535 < 21 else 8, f402290(m.u16(at)))
			else:
				f597b50(text)
			f5bf800(text)
			f5bf9a0(1, 0)
		1:
			if m.u16(10836148) != 0:
				m.set_u16(10844164, m.u16(10844164) & 65532)
			else:
				f5bd050(61525, 0, 0, 0)
				return 1
		2:
			if f5beed0() == 0 or m.u32(10833492) & 2:
				_jzb_reset_selection()
				if m.u32(10833492) & 258:
					m.set_u32(10837226, m.u32(10837226) & 4294967168)
				return 0
			_jzb_select(at if chain else 10837268, chain, true)
			if m.u16(10844164) & 2 == 0:
				return 0
		3:
			var p: = (m.u16(10844170) >> 8) & 1
			var kind: = m.u16(10844170) >> 9
			if m.u8(10844164) & 120 == 96:
				f41cea0(p, kind)
				f40c940(p, kind - 11, 4294967295, kind)
				_jw_clear_window()
				_jw_step(10837226, 127, -1)
				return 0
			_jw_clear_window()
			if chain:
				f5b9170((m.u16(10844170) & 65280) << 7 | 7, 0, 0, 0)
			f5bddf0(10837268, 20)
			var ref: = ((p & 1) | (((m.u8(10844171) & 254) + m.u8(10844172) * 2) & 62))
			var obj: = JoeyMem.zone(ref & 1, (ref >> 1) & 31)
			m.set_u32(10837268, m.u16(obj) & 4095)
			m.set_u16(10837270, (ref & 57343) | 4096)
			m.set_u16(10837272, (m.u16(10837272) & 57375) | (JoeyMem.ident(m.u32(obj)) << 5))
			if m.u8(JoeyMem.zone(p, m.u8(10844172) + kind) + 6) & 2 == 0:
				m.set_u16(10837270, ref & 53247)
				f5b9170((m.u16(10844170) & 65281) << 7 | 145, m.u8(10844172) + kind, 0, 0)
		4:
			f5ba880(10837268, at, 0)
			return 1
		_: return 1
	_jw_step(10837226, 127)
	return 0
