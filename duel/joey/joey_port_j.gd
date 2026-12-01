class_name JoeyPortJ
extends JoeyPortI











const _JJ_POINTED: = 6238172
const _JJ_SELECTED: = 6238176
const _JJ_HAND_OBJ: = 6238220


const _JJ_LIST: = 10846880
const _JJ_LIST_CHOICE: = 10846882
const _JJ_LIST_ENTRIES: = 10846884
const _JJ_LIST_ORDER: = 10847396
const _JJ_LIST_N: = 10847652

const _JJ_ANSWER: = 10836148

const _JJ_MAIL: = 10834026
const _JJ_MAIL_DATA: = 10834028
const _JJ_MAIL_FROM: = 10834032
const _JJ_MAIL_TO: = 10834034

const _JJ_NET_CMD: = 10846860
const _JJ_NET_PHASE: = 10846868
const _JJ_NET_FLAGS: = 10846816

const _JJ_QUEUE_PHASE: = 10844174




var tutorial_wait: = 0




func _jj_u16_at(addr: int) -> int:
	if addr == 0:
		return 0
	return m.u16(addr)



func f40a900() -> int:
	if cmd_step() == 0:
		cmd_advance()
		var info: = m.local(4)
		m.set_u16(info, 32768 | ((m.u8(JoeyMem.CMD + 6) & 31) << 1) | cmd_p())


		f4571d0(0, info)
	if visual_busy("effects", 0, 0, 4237845):
		return 0
	cmd_finish()
	return 0




func f40aa40() -> int:
	var p: = cmd_p()
	var card: = f402460(cmd_a()) & 65535
	var b: = cmd_b()
	match cmd_step():
		0:
			if f402690(card) != 0:
				f403bf0(p, f4022e0(card) & 65535)
			cmd_advance()
		1:
			if visual_busy("effects", 0, 0, 4238018):
				return 0
			var created: = 0
			var first: = 5
			var last: = 10
			if f402690(card) != 0:
				first = 0
				last = 4
			for q in 2:
				if b == 0 and q != p:
					continue
				for z in range(first, last + 1):
					var at: = JoeyMem.zone(q, z)
					var status: = m.u32(at + 140)
					if (m.u32(at) & 4095) != card:
						continue
					if ((m.u8(at + 6) >> 1) & ~ (status >> 5) & ~ (status >> 1) & 1) == 0:
						continue
					var obj: = f41cee0(q, z, 0)
					if obj == 0:
						continue

					var place: = m.local(4)
					f450260(0, card, f418b50(obj, place))
					created += 1
			if created == 0:
				f450730(0, card)
			f41b050(card)
			cmd_advance()
		2:
			if visual_busy("effects", 0, 0, 4238091):
				return 0
			cmd_finish()
	return 0




func f40ad90() -> int:
	var p: = cmd_p()
	f402460(cmd_a())
	var obj: = f41cee0(p, 11, cmd_b())
	match cmd_step():
		0:
			if obj != 0:
				var loc: = m.local(4)
				var where: = _jj_u16_at(f418b50(obj, loc + 2)) | 32768
				m.set_u16(loc, where)
				f4189d0(obj, loc)

				var flags: = JoeyMem.PLAYER + 1744 + (p & 1) * JoeyMem.PLAYER_SIZE
				m.set_u32(flags, m.u32(flags) | 16)
			cmd_advance()
		1:
			if obj != 0:
				m.set_u32(_JJ_POINTED, obj)
			if f41d050(m.u32(_JJ_HAND_OBJ)) & 255 == 0:
				cmd_finish()
	return 0



func f40ae80() -> int:
	var p: = cmd_p()
	f402460(cmd_a())
	match cmd_step():
		0:
			var obj: = f41cf60(p, cmd_b())
			if obj != 0:
				f44ef40(6)
				f43c750(obj)
			cmd_advance()
		1:
			if f41d050(m.u32(_JJ_HAND_OBJ)) & 255 == 0:
				cmd_finish()
	return 0




func f40af10() -> int:
	var p: = cmd_p()
	var n: = m.u8(JoeyMem.PLAYER + JoeyMem.P_HAND_N + (p & 1) * JoeyMem.PLAYER_SIZE)
	if n < 2:
		cmd_finish()
		return 0
	var s: = m.u32(JoeyMem.CMD_STATE)
	if (s & 127) > 32:
		cmd_finish()
		return 0
	var i: = ((s >> 1) & 63) % n
	cmd_advance()
	var obj: = f41cee0(p, 11, i)
	if obj != 0:
		m.set_u32(_JJ_POINTED, obj)
		m.set_u8(_JJ_SELECTED, 1)
	return 0




func f40afc0() -> int:
	var p: = cmd_p()
	var c: = cmd_c()
	match cmd_step():
		0:


			var slots: = PackedInt32Array([0, 0, 0, 0, 0, 0, 0, 0, 0, 0])
			var n: = 0
			for i in 5:
				if (c >> i) & 1:
					slots[n] = i
					slots[5 + n] = i
					n += 1
			if n < 2:
				cmd_finish()
				return 0
			rng.srand(((cmd_b() << 16) | cmd_a()) & 4294967295)
			var k: = n - 1
			while k > 0:
				var r: = f5bddb0(k + 1)
				var t: = slots[k]
				slots[k] = slots[r]
				slots[r] = t
				k -= 1

			var visual_flags: Array[int] = []
			for z in 5:
				visual_flags.append(m.u16(JoeyMem.zone(p, z) + JoeyMem.Z_FLAGS))
			var p2: = (p + 2) & 255
			for j in n:
				var from: = slots[5 + j] << 8
				f56b360(from | p, from | p2)
			var buf: = m.local(720)
			for j in n:
				m.copy(buf + slots[5 + j] * JoeyMem.ZONE_SIZE, JoeyMem.zone(p, slots[5 + j]), JoeyMem.ZONE_SIZE)
			for j in n:
				m.copy(JoeyMem.zone(p, slots[j]), buf + slots[5 + j] * JoeyMem.ZONE_SIZE, JoeyMem.ZONE_SIZE)
			for j in n:
				f56b360((slots[5 + j] << 8) | p2, (slots[j] << 8) | p)


			var objects: Array[int] = []
			for i in 5:
				if (c >> i) & 1:
					var obj: = f41cee0(p, 0, i)
					if obj != 0:
						objects.append(i)
			if not objects.is_empty():
				present("native_field_shuffle", {"p": p, "objects": objects, "visual_flags": visual_flags})
			cmd_advance()
		1:
			if not visual_busy("effects") and f41d050(m.u32(_JJ_HAND_OBJ)) & 255 == 0:
				cmd_finish()
	return 0




func f40b270() -> int:
	var p: = cmd_p()
	var z: = cmd_a()
	var at: = JoeyMem.zone(p, z)
	if m.u32(at) & 4095 == 0:
		cmd_finish()
		return 0
	match cmd_step():
		0:
			if f41cee0(p, z, 0) != 0:
				var v: = m.u16(at + 6)
				var n: = ((v >> 2) & 15) + cmd_b()
				if n > 15:
					n = 15
				m.set_u16(at + 6, ((n & 15) << 2) | (v & 65475))

			cmd_advance()
		1:
			if f41d050(m.u32(_JJ_HAND_OBJ)) & 255 == 0:
				cmd_finish()
	return 0




func f40b370() -> int:
	var p: = cmd_p()
	var z: = cmd_a()
	var at: = JoeyMem.zone(p, z)
	var n: = (m.u16(at + 6) >> 6) & 7
	var b: = cmd_b()
	if n == 0 or n > b:
		n = b
	if m.u32(at) & 4095 == 0:
		cmd_finish()
		return 0
	match cmd_step():
		0:
			if f41cee0(p, z, 0) != 0:
				m.set_u16(at + 6, ((n & 7) << 6) | (m.u16(at + 6) & 65087))

			cmd_advance()
		1:
			if f41d050(m.u32(_JJ_HAND_OBJ)) & 255 == 0:
				cmd_finish()
	return 0



func f40b470() -> int:
	var bit: = 1 << (cmd_a() & 31)
	var v: = m.u32(10844140)
	if cmd_b() != 0:
		v |= bit
	else:
		v &= ~ bit
	cmd_finish()
	m.set_u32(10844140, v & 4294967295)
	return 0



func f40b4d0() -> int:
	var at: = JoeyMem.PLAYER + 1744 + (cmd_p() & 1) * JoeyMem.PLAYER_SIZE
	var bit: = 1 << (cmd_a() & 31)
	if cmd_b() != 0:
		m.set_u32(at, m.u32(at) | bit)
	else:
		m.set_u32(at, m.u32(at) & ~ bit & 4294967295)
	cmd_finish()
	return 0



func f40b560() -> int:
	var at: = JoeyMem.zone(cmd_p(), cmd_a()) + 140
	var bit: = 1 << (cmd_b() & 31)
	if cmd_c() != 0:
		m.set_u32(at, m.u32(at) | bit)
	else:
		m.set_u32(at, m.u32(at) & ~ bit & 4294967295)
	cmd_finish()
	return 0



func f40b610() -> int:
	if cmd_step() == 0:
		cmd_advance()
		f48cbd0(0, cmd_a())
		return 0

	cmd_finish()
	return 0



func f40b670() -> int:
	if cmd_step() == 0:
		cmd_advance()

		return 0
	cmd_finish()
	return 0




func f40b6c0() -> int:
	if cmd_step() == 0:
		var table: = [260, 500, 4294967295, 260, 100, 4294967295, 16, 500, 4294967295, 
			16, 100, 4294967295, 260, 500, 4, 260, 100, 5, 16, 500, 6, 16, 100, 7, 
			260, 100, 4]
		cmd_advance()
		var b: = cmd_b()
		var c_zero: = int(cmd_c() == 0)
		var text: = f402560(cmd_a())

		var row: = [0, 0, 0]
		for i in 3:
			if b * 3 + i < table.size():
				row[i] = table[b * 3 + i]
		f48c3a0(0, row[0], row[1], text, row[2], c_zero)
		return 0
	cmd_finish()
	return 0



func f40b800() -> int:
	if cmd_step() == 0:
		cmd_advance()

		return 0
	cmd_finish()
	return 0




func f40b850() -> int:
	if cmd_step() != 0:
		cmd_finish()
		return 0
	cmd_advance()
	var a: = cmd_a()
	var b: = cmd_b()
	var c: = cmd_c()
	var to: = m.local(8)
	if m.u16(JoeyMem.CMD) & 32768:
		var x0: = a / 10
		var y0: = b / 100 + (a % 10) * 100
		var dx: = _cdiv(c / 1000 + (b % 100) * 10 - x0, 2)
		var dy: = _cdiv(c % 1000 - y0, 2)
		var step: = m.local(8)
		m.set_u32(to, x0 + dx)
		m.set_u32(to + 4, y0 + dy)
		m.set_u32(step, dx & 4294967295)
		m.set_u32(step + 4, dy & 4294967295)
		f48d0f0(0, to, step)
		return 0
	m.set_u32(to, a)
	m.set_u32(to + 4, b)
	f48d190(0, to, c)
	return 0



func f40b9c0() -> int:
	if cmd_step() == 0:
		cmd_advance()
		f48d230(0)
		return 0
	cmd_finish()
	return 0




func f40ba20() -> int:
	var s: = m.u32(JoeyMem.CMD_STATE)
	var next: = s ^ (((s + 1) ^ s) & 127)
	if (s & 127) >= cmd_a():
		next &= 4294950911
	m.set_u32(JoeyMem.CMD_STATE, next)
	return 0



func f40ba60() -> int:


	cmd_finish()
	return 0




func f40bad0() -> int:
	var p: = cmd_p()
	var a: = cmd_a()
	var b: = cmd_b()
	var c: = cmd_c()
	var obj: = m.u32(_JJ_POINTED)
	if obj == 0:
		if b < 16:
			return 0
	else:
		var loc: = m.local(4)
		var where: = _jj_u16_at(f418b50(obj, loc))
		if (where & 1) != p or ((where >> 1) & 31) != b or ((where >> 6) & 255) != c:
			return 0
		m.set_u8(_JJ_SELECTED, 1)
	if a != 0:
		var ok: = f5bf180() if a == 1 else f5bf1a0()
		if ok == 0:
			return 0
	cmd_finish()
	return 0




func f40bbb0() -> int:
	var p: = cmd_p()
	var a: = cmd_a()
	var b: = cmd_b()
	var c: = cmd_c()
	var entry: = m.local(4)
	m.set_u32(entry, (f402460(b) & 4095) | ((p & 1) << 12) | 16384)
	var where: = m.local(4)
	var slot: int
	if a < 5:
		var face: = c % 10
		var up: = int(c / 10 == 0)
		var code: = ((((((face & 1) | (up << 1)) << 8) | (a % 5)) << 5) | ((a / 5) * 5 & 31)) << 1
		m.set_u16(where, (code | (p & 1)) & 65535)
		f41d160(m.u32(_JJ_HAND_OBJ), f402460(b) & 65535, where)
		f568610(p, a % 5, entry, face, up)
		slot = f5700f0(p, a, 0)
	elif a > 10:
		cmd_finish()
		return 0
	else:
		var down: = int(c == 0)
		var col: = 0
		var base: = a
		if a < 10:
			col = a % 5
			base = (a / 5) * 5
		var code: = (((((col & 255) | (down << 9)) << 5) | (base & 31)) << 1) | (p & 1)
		m.set_u16(where, code & 65535)
		f41d160(m.u32(_JJ_HAND_OBJ), f402460(b) & 65535, where)
		f5686e0(p, a, entry, down)
		slot = f5700f0(p, a, 0)

	var ident: = JoeyMem.PLAYER + p * JoeyMem.PLAYER_SIZE + 6
	m.set_u32(slot, ((m.u8(ident) & 127) << 24) | (m.u32(slot) & 2164260863))
	m.set_u16(ident, m.u16(ident) + 1)
	cmd_finish()
	return 0




func f40be00() -> int:
	var a: = cmd_a()
	var b: = cmd_b()
	var c: = cmd_c()
	if cmd_step() == 0:
		cmd_advance()
		if b < 169 or b > 203:
			if b == 140:
				var text: = m.local(256)
				f5bdf40(text, 140, f402290(f402460(c)))
				f5bf800(text)
			else:
				f5bf800(b)
		else:
			var text: = m.local(256)
			f5bde30(text, b)
			f5bde70(text, 6206936)
			f5bde70(text, 204)
			f5bf800(text)
		if a == 8:
			var v: = m.u32(10837308)
			m.set_u32(10837308, v ^ ((v ^ c) & 255))
			m.set_u16(10844180, m.u16(10844180) | ((c >> 8) & 1))
		f5bf9a0(a, c)
		f5bf9c0()
	if visual_busy("dialog", 0, 0, 4243223): return 0
	cmd_finish()
	return 0



func f40bf30() -> int:
	f413af0(cmd_a())
	f413b20()
	cmd_finish()
	return 0




func f40bf60() -> int:
	if cmd_step() == 0:
		cmd_advance()
		tutorial_wait = ((cmd_b() << 16) + cmd_a()) & 4294967295
		return 0
	if tutorial_wait == 0:
		cmd_finish()
	return 0




func f40bfc0() -> int:
	if m.u16(_JJ_ANSWER) == cmd_b():
		f40bff0()
	cmd_finish()
	return 0




func f40bff0() -> int:
	var a: = cmd_a()
	f449e10()
	var end: = f449e20()
	while end == 0:
		f449e00()
		if _jj_u16_at(f449df0()) == 250 and _jj_u16_at(f449df0() + 2) == a:
			cmd_finish()
			return 0
		end = f449e20()
	f449e10()
	cmd_finish()
	return 0



func f40c050() -> int:
	cmd_finish()
	return 0



func f40c060() -> int:
	f48d6a0(0, cmd_a())
	cmd_finish()
	return 0




func f40c090() -> int:
	var c: = m.u16(JoeyMem.CMD + 6)
	if cmd_step() != 0:
		if visual_busy("dialog", 0, 0, 4243730): return 0
		cmd_finish()
		m.set_u16(_JJ_ANSWER, m.u16(_JJ_LIST_CHOICE))
		return 0
	cmd_advance()
	if c == 0:
		c = 11 if cmd_a() == 170 else 6
	f40c940(cmd_p(), c, cmd_a(), cmd_b())
	return 0




func f40c140() -> int:
	var b: = cmd_b()
	if cmd_a() == 1:
		var i: = 0
		if _s32(f40cae0()) > 0:
			while f40cc90(i) != b:
				i += 1
				if i >= _s32(f40cae0()):
					cmd_finish()
					return 0
			m.set_u16(_JJ_ANSWER, f4022e0(f40caf0(i)) & 65535)
	cmd_finish()
	return 0




func f40c1b0() -> int:
	var a: = cmd_a()
	var loc: = a & 255
	var i: = a >> 8
	var p: = cmd_p()
	var card: = f402460(cmd_b()) & 65535
	if f41cee0(p, loc, i) != 0:

		var at: = f5700f0(p, loc, i)
		var v: = m.u32(at)
		m.set_u32(at, ((v ^ card) & 4095) ^ v)
	cmd_finish()
	return 0





func f40c940(p: int, n: int, a: int, b: int) -> int:
	m.set_u16(_JJ_LIST, ((n * 2) | (p & 1)) & 65535)
	m.set_u16(_JJ_LIST_CHOICE, 0)
	f5bddf0(_JJ_LIST_ENTRIES, 512)
	f5bddf0(_JJ_LIST_ORDER, 256)
	var sn: = _s32(n)
	if sn < 6 or ((((m.u8(JoeyMem.MODE) >> 1) & 3) >> (p & 31)) & 1) == 0:
		f599e30(p, a, b)


		f43a060(0, p, n)
		return 0
	if sn == 6:
		f5af5a0(p, f402460(a), b)
		return 0
	if sn > 6 and sn <= 22:
		f5afe10(p, f402460(a), b, sn - 6)
	elif sn > 23 and sn <= 39:
		f5afe10(p, f402460(a), b, sn - 23)
	return 0



func f40cae0() -> int:
	return m.u16(_JJ_LIST_N)




func f40caf0(i: int) -> int:
	var at: = _JJ_LIST_ENTRIES + i * 4
	var owner: = (m.u32(at) >> 12) & 1
	if (m.u16(_JJ_LIST) & 65534) == 8 and owner == (( ~ m.u8(JoeyMem.MODE)) & 1):
		if f570420(owner, 15, i) == 0:
			return 0
	return m.u32(at) & 4095



func f40cc90(i: int) -> int:
	return m.u16(_JJ_LIST_ORDER + i * 2) >> 8



func f40cd70(t: int, d: int) -> int:
	m.set_u32(_JJ_MAIL_DATA, d & 4294967295)
	m.set_u16(_JJ_MAIL, ((t & 127) << 1) | 1)
	return 0



func f40cdb0(v: int, from: int, to: int) -> int:
	m.set_u32(_JJ_MAIL_DATA, v & 65535)
	m.set_u16(_JJ_MAIL_FROM, m.u16(from))
	m.set_u16(_JJ_MAIL_TO, m.u16(to))
	m.set_u16(_JJ_MAIL, 7)
	return 0



func f40ce10(v: int, from: int, to: int) -> int:
	m.set_u32(_JJ_MAIL_DATA, v & 65535)
	m.set_u16(_JJ_MAIL_FROM, m.u16(from))
	m.set_u16(_JJ_MAIL_TO, m.u16(to))
	m.set_u16(_JJ_MAIL, 9)
	return 0




func f40ce70(v: int, at: int) -> int:
	m.set_u32(_JJ_MAIL_DATA, v & 65535)
	var where: = m.u16(at)
	m.set_u16(_JJ_MAIL_FROM, where)
	m.set_u16(_JJ_MAIL_TO, where)
	m.set_u16(_JJ_MAIL, 11)
	return 0



func f40ced0(from: int, to: int) -> int:
	m.set_u16(_JJ_MAIL_FROM, m.u16(from))
	m.set_u16(_JJ_MAIL_TO, m.u16(to))
	m.set_u16(_JJ_MAIL, 13)
	return 0



func f5b9370(op: int, a: int, b: int, c: int) -> int:
	var n: = m.u16(JoeyMem.QUEUE_COUNT)
	if n >= JoeyMem.QUEUE_MAX:
		return 0
	m.set_u16(JoeyMem.QUEUE + n * 8, op)
	m.set_u16(JoeyMem.QUEUE + m.u16(JoeyMem.QUEUE_COUNT) * 8 + 2, a)
	m.set_u16(JoeyMem.QUEUE + m.u16(JoeyMem.QUEUE_COUNT) * 8 + 4, b)
	m.set_u16(JoeyMem.QUEUE + m.u16(JoeyMem.QUEUE_COUNT) * 8 + 6, c)
	m.set_u16(JoeyMem.QUEUE_COUNT, m.u16(JoeyMem.QUEUE_COUNT) + 1)
	return 0




func f5b93f0(op: int, a: int, b: int, c: int) -> int:
	m.set_u16(_JJ_NET_PHASE, m.u16(_JJ_NET_PHASE) & 65280)
	m.set_u16(_JJ_NET_CMD, op)
	m.set_u16(_JJ_NET_CMD + 2, a)
	m.set_u16(_JJ_NET_CMD + 4, b)
	m.set_u16(_JJ_NET_CMD + 6, c)
	m.set_u32(_JJ_NET_FLAGS, m.u32(_JJ_NET_FLAGS) | 128)
	var copy: = m.local(8)
	m.set_u16(copy, op)
	m.set_u16(copy + 2, a)
	m.set_u16(copy + 4, b)
	m.set_u16(copy + 6, c)
	f449d50(copy)
	return 0



func _jj_next_net_phase() -> void :
	var v: = m.u16(_JJ_NET_PHASE)
	m.set_u16(_JJ_NET_PHASE, v ^ (((v + 1) ^ (v & 255)) & 255))



func _jj_next_queue_phase() -> void :
	var v: = m.u16(_JJ_QUEUE_PHASE)
	m.set_u16(_JJ_QUEUE_PHASE, (((v & 65280) + 256) ^ (v & 255)) & 65535)




func f5b9bf0() -> int:
	var phase: = m.u8(_JJ_NET_PHASE)
	if phase > 2:
		return 1
	if phase == 0:
		m.copy(JoeyMem.CMD, _JJ_NET_CMD, 8)
		m.set_u32(JoeyMem.CMD_STATE, (m.u32(JoeyMem.CMD_STATE) & 4294967168) | 16384)
		_jj_next_net_phase()
		phase = 1
	if phase == 1:
		f5b9470()
		if m.u32(JoeyMem.CMD_STATE) & 16384:
			return 1
		_jj_next_net_phase()
	f5bd050(61506, 0, 0, 0)
	m.set_u32(_JJ_NET_FLAGS, m.u32(_JJ_NET_FLAGS) & 4294967167)
	return 1





func f5b9ca0() -> int:
	if m.u8(JoeyMem.TURN) & 16 and m.u32(_JJ_NET_FLAGS) & 128:
		return f5b9bf0()
	var phase: = m.u16(_JJ_QUEUE_PHASE) >> 8
	if phase > 2:
		return 0
	if phase == 0:
		if m.u16(JoeyMem.QUEUE_COUNT) == 0:
			return 0
		m.copy(JoeyMem.CMD, JoeyMem.QUEUE, 8)
		m.set_u16(JoeyMem.QUEUE_COUNT, m.u16(JoeyMem.QUEUE_COUNT) - 1)
		if m.u16(JoeyMem.QUEUE_COUNT) != 0:
			var i: = 0
			var at: = JoeyMem.QUEUE
			while true:
				m.copy(at, at + 8, 8)
				i += 1
				at += 8
				if i >= m.u16(JoeyMem.QUEUE_COUNT):
					break
		m.set_u32(_JJ_NET_FLAGS, m.u32(_JJ_NET_FLAGS) | 256)
		m.set_u32(JoeyMem.CMD_STATE, m.u32(JoeyMem.CMD_STATE) | 16384)
		if m.u8(JoeyMem.TURN) & 16:
			f5bd090(61505, JoeyMem.CMD, 8)
			m.set_u32(_JJ_NET_FLAGS, m.u32(_JJ_NET_FLAGS) & 4294967039)
		m.set_u32(JoeyMem.CMD_STATE, m.u32(JoeyMem.CMD_STATE) & 4294950912)
		_jj_next_queue_phase()
		phase = 1
	if phase == 1:
		f5b9470()
		if m.u32(JoeyMem.CMD_STATE) & 16384:
			return 1
		_jj_next_queue_phase()
	if m.u32(_JJ_NET_FLAGS) & 256 == 0:
		return 1
	m.set_u16(_JJ_QUEUE_PHASE, m.u16(_JJ_QUEUE_PHASE) & 255)
	if m.u16(JoeyMem.QUEUE_COUNT) != 0:
		return 1
	if (m.u32(JoeyMem.MODE) & 384) == 128 and m.u32(JoeyMem.CMD_STATE) & 16384 == 0:
		f5bc580(0)
		return 1
	return 0
