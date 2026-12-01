class_name JoeyPortG
extends JoeyPortF









const _JG_A: = JoeyMem.CMD + 2
const _JG_B: = JoeyMem.CMD + 4
const _JG_C: = JoeyMem.CMD + 6
const _JG_HELD: = 10836144
const _JG_FX_HELD: = 6235608
const _JG_FIELD_OBJ: = 6238220
const _JG_PHASE_OBJ: = 6239216



func _jg_local16(value: int) -> int:
	var at: = m.local(4)
	m.set_u16(at, value & 65535)
	return at




func f404460() -> int:
	var bc: = m.u32(_JG_B)
	var hi: = (bc >> 8) & 255
	var lo: = bc & 255
	var a: = m.u16(_JG_A)
	if (bc & 65536) != 0:
		var s: = m.u32(JoeyMem.CMD_STATE)
		s ^= ((s + 1) ^ s) & 127
		m.set_u32(JoeyMem.CMD_STATE, s)
		if (s & 127) >= 15:
			m.set_u32(JoeyMem.CMD_STATE, s & 4294950911)
			return 0
		if (s & 2) != 0:
			f449780(a, hi + lo)
		return 0
	if lo == 14:


		f41cf60(a, 14)
		if (m.u32(JoeyMem.CMD_STATE) & 127) == 0:
			cmd_advance()
			return 0
		if not visual_busy("zone", a, lo):
			cmd_finish()
		return 0
	var obj: = f41cee0(a, lo, hi)
	if obj != 0:


		if (m.u32(JoeyMem.CMD_STATE) & 127) == 0:
			cmd_advance()
			return 0
		if visual_busy("zone", a, lo + hi):
			return 0
	cmd_finish()
	return 0




func f404580() -> int:
	if (m.u32(JoeyMem.CMD_STATE) & 127) == 0:
		f4516a0(0)
		if f44b990() != 0:
			f455d90(0)
		if f44b980() != 0:
			f456100(0)
		cmd_advance()
		return 0
	if not visual_busy("effects"):
		cmd_finish()
	return 0




func f44b990() -> int:
	var kind: = m.u32(GAME_KIND)
	return int(kind == 5 or kind == 7)




func f404770() -> int:
	if (m.u32(JoeyMem.CMD_STATE) & 127) == 0:
		var a: = m.u16(_JG_A)
		if a < 3:
			var v: = a
			if cmd_p() == (( ~ m.u8(JoeyMem.MODE)) & 1):
				v = int(a == 0) if a < 2 else 2
			f451b80(0, v, 0)
		cmd_advance()
		return 0
	if not visual_busy("effects"):
		cmd_finish()
	return 0




func f4048c0() -> int:
	m.set_u16(10844152, m.u16(10844152) + 1)
	m.set_u16(10844158, 0)
	m.set_u16(JoeyMem.TURN, (m.u16(JoeyMem.TURN) ^ 1) | 14)
	f4811f0(1 - cmd_p(), 4294967295)
	cmd_finish()
	return 0





func f404920(phase: int) -> int:
	var p: = cmd_p()
	if (m.u32(JoeyMem.CMD_STATE) & 127) == 0:
		cmd_advance()
		if phase == 3:
			f413a90(p)
		elif (m.u8(JoeyMem.TURN) & 14) == 6:
			f413ac0()
		m.set_u16(JoeyMem.TURN, ((phase & 7) << 1) | (m.u16(JoeyMem.TURN) & 65521))
		f481230(m.u32(_JG_PHASE_OBJ), p, phase)
		return 0
	if not visual_busy("phase"):
		cmd_finish()
	return 0




func f4049c0() -> int:
	var a: = m.u16(_JG_A)
	var z: = a & 255
	var hi: = a >> 8
	var face: = (hi >> 1) & 1
	var pos: = hi & 1
	var p: = cmd_p()
	var entry: = m.local(4)
	var raw: = m.u32(_JG_B)
	m.set_u32(entry, (f402460(raw & 4095) & 4095) | (raw & 4294963200))
	var step: = m.u32(JoeyMem.CMD_STATE) & 127
	if step == 0:
		f568610(p, z, entry, face, pos)
		var where: = _jg_local16((((face & 1) | (pos * 2)) << 13 | (z & 31)) << 1 | (p & 1))
		f41d160(m.u32(_JG_FIELD_OBJ), m.u32(entry) & 4095, where)
		cmd_advance()
		return 0
	if step == 1 or step == 2:
		if step == 2 and visual_busy("effects"):
			return 0

		cmd_advance()
		return 0
	cmd_finish()
	return 0





func f404b40() -> int:
	var hi: = m.u8(_JG_A + 1)
	var lo: = m.u8(_JG_A)
	var p: = cmd_p()
	var to_banish: = int(m.u16(_JG_B) == 16)
	var c: = m.u16(_JG_C)
	var keep: = c & 8
	match m.u32(JoeyMem.CMD_STATE) & 127:
		0:
			cmd_advance()
		1:
			var card: = f570230(p, hi, lo) & 65535
			if card == 0:
				cmd_finish()
			else:
				var r1: = f570420(p, hi, lo)
				var r2: = f5703a0(p, hi, lo)
				var idx: = 0
				if hi == 13:
					idx = 0
				elif hi >= 12:
					idx = 1
				else:
					idx = lo
				var high: = ((r2 & 1) | ((r1 << 1) & 255)) & 255
				var where: = _jg_local16(((((high << 8) | (idx & 255)) << 5 | (hi & 31)) << 1) | (p & 1))
				f450c30(0, card, where)
			cmd_advance()
		2:
			var ptr: = f5700f0(p, hi, lo)
			var v: = (((c & 1) | 2) << 22) | (m.u32(ptr) & 4288675839)
			m.set_u32(ptr, v)
			if keep != 0:
				m.set_u32(ptr, v & 4294950911)
			if p == ((m.u32(ptr) >> 12) & 1) and hi < 5 and to_banish == 0 and keep == 0:
				if (f4022e0(m.u16(ptr) & 4095) & 65535) < 1920\
				or (f4022e0(m.u16(ptr) & 4095) & 65535) > 1923:
					var flags: = JoeyMem.pl(p) + 1744
					m.set_u32(flags, m.u32(flags) | 16777216)
			f5675c0(_JG_HELD, ptr)
			var from: = (((lo << 5) | (hi & 31)) << 1 | ((((p ^ keep) & 1) ^ keep) & 49153)) & 65535
			from = ((f5703a0(p, hi, lo) & 1) << 14) | (from & 49151)
			from = ((f570420(p, hi, lo) << 15) | (from & 32767)) & 65535


			var to: = ((m.u32(_JG_HELD) >> 12) & 1) | ((((to_banish + 14) & 31) | 32) << 1)
			f570790(from & 1, (from >> 1) & 31, lo)
			f5708d0(to & 1, (to >> 1) & 31, 0 if to_banish != 0 else (to >> 6) & 255, _JG_HELD)
			to = ((f5703a0(to & 1, (to >> 1) & 31, (to >> 6) & 255) & 1) << 14) | (to & 49151)
			to = ((f570420(to & 1, (to >> 1) & 31, (to >> 6) & 255) << 15) | (to & 32767)) & 65535
			f40ce10(m.u32(_JG_HELD) & 4095, _jg_local16(from), _jg_local16(to))
			cmd_advance()
		3:
			if (c & 1) != 0 and lo + hi <= 10:
				f403cb0(p, f4022e0(m.u32(_JG_HELD) & 4095) & 65535)
			cmd_advance()
		4:
			if not visual_busy("effects"):
				cmd_finish()
	return 0




func f405020() -> int:
	var p: = cmd_p()
	var b: = m.u16(_JG_B)
	var a: = m.u16(_JG_A)
	var at: = JoeyMem.zone(p, a)
	match m.u32(JoeyMem.CMD_STATE) & 127:
		0:
			var from: = ((((m.u8(at + 6) << 8) | (a & 255)) << 6) | p) & 65535


			var to: = (from & 49152) | 16320 | ((a & 31) << 1) | p
			f40ce10(m.u16(at) & 4095, _jg_local16(from), _jg_local16(to))
			cmd_advance()
		1:
			f56a490(p, a)

			m.copy(JoeyMem.DETACHED + b * JoeyMem.ZONE_SIZE, at, JoeyMem.ZONE_SIZE)
			f5bddf0(at, JoeyMem.ZONE_SIZE)
			m.set_u32(10844144, m.u32(10844144) & ~ (1 << (((p << 4) + a) & 31)))
			cmd_finish()
	return 0





func f405190() -> int:
	var sel: = m.u16(JoeyMem.BATTLE)
	var a: = m.u16(_JG_A)
	var p: = cmd_p()
	var b1: = m.u16(_JG_B) & 1
	var c1: = m.u8(_JG_C) & 1
	var obj: = JoeyMem.DETACHED_EMPTY
	if p == (sel & 1) and a == ((sel >> 8) & 7):
		obj = JoeyMem.DETACHED
	match m.u32(JoeyMem.CMD_STATE) & 127:
		0:

			var here: = (((((m.u16(obj + 6) << 13) & 65535) | (a & 31) | 8160) << 1) | p) & 65535
			f4511d0(0, m.u32(obj) & 4095, _jg_local16(here))
			var s: = m.u32(JoeyMem.CMD_STATE)
			m.set_u32(JoeyMem.CMD_STATE, (s ^ (((s + 1) ^ s) & 127)) & 4294951039)
		1:
			if (cmd_tick() & 16256) > 1792:
				cmd_advance()
		2:
			var v: = (c1 << 22) | (m.u32(obj) & 4290772991) | 10485760
			m.set_u32(obj, v)
			if p == ((v >> 12) & 1) and a < 5 and b1 == 0:
				if (f4022e0(m.u16(obj) & 4095) & 65535) < 1920\
				or (f4022e0(m.u16(obj) & 4095) & 65535) > 1923:
					var flags: = JoeyMem.pl(p) + 1744
					m.set_u32(flags, m.u32(flags) | 16777216)
			f5675c0(_JG_HELD, obj)
			var here: = (((((m.u16(obj + 6) << 13) & 65535) | (a & 31) | 8160) << 1) | p) & 65535

			var to: = ((m.u32(_JG_HELD) >> 12) & 1) | ((((int(b1 != 0) + 14) & 31) | 32) << 1)
			f570790(here & 1, (here >> 1) & 31, (here >> 6) & 255)
			f5708d0(to & 1, (to >> 1) & 31, (to >> 6) & 255, _JG_HELD)
			to = ((f5703a0(to & 1, (to >> 1) & 31, (to >> 6) & 255) & 1) << 14) | (to & 49151)
			to = ((f570420(to & 1, (to >> 1) & 31, (to >> 6) & 255) << 15) | (to & 32767)) & 65535
			f40ce10(m.u32(_JG_HELD) & 4095, _jg_local16(here), _jg_local16(to))
			cmd_advance()
		3:
			f403cb0(p, f4022e0(m.u32(_JG_HELD) & 4095) & 65535)
			cmd_advance()
		4:
			if not visual_busy("effects"):
				cmd_finish()
	return 0




func f405620() -> int:
	var a: = m.u16(_JG_A)
	var p: = cmd_p()
	var b1: = m.u16(_JG_B) & 1
	var at: = JoeyMem.zone(p, a)
	match m.u32(JoeyMem.CMD_STATE) & 127:
		0:
			var obj: = f41cee0(p, a, 0)

			m.set_u32(_JG_FX_HELD, 0 if obj == 0 else m.u32(obj + 16))
			cmd_advance()
		1:

			var here: = ((((m.u8(at + 6) << 8) | (a & 255)) << 6) | (p & 1)) & 65535
			f4511d0(0, m.u32(_JG_FX_HELD), _jg_local16(here))
			var s: = m.u32(JoeyMem.CMD_STATE)
			m.set_u32(JoeyMem.CMD_STATE, (s ^ (((s + 1) ^ s) & 127)) & 4294951039)
		2:
			if (cmd_tick() & 16256) > 1792:
				cmd_advance()
		3:
			f5675c0(_JG_HELD, at)
			var here: = ((((m.u8(at + 6) << 8) | (a & 255)) << 6) | (p & 1)) & 65535
			var to: = (((((int(b1 != 0) + 14) & 31) | 49184) << 1) | ((m.u32(_JG_HELD) >> 12) & 1)) & 65535
			f40ce10(m.u32(_JG_HELD) & 4095, _jg_local16(here), _jg_local16(to))
			cmd_advance()
		4:

			f403cb0(p, f4022e0((m.u32(JoeyMem.CMD_STATE) & 4294901760) | m.u16(_JG_FX_HELD)) & 65535)
			cmd_advance()
		5:
			if not visual_busy("effects"):
				cmd_finish()
	return 0




func f405960() -> int:
	if (m.u8(JoeyMem.CMD_STATE) & 127) == 0:
		var b0: = m.u8(_JG_B)
		var b1: = m.u8(_JG_B + 1)
		m.set_u16(_JG_B, ((b0 & 15) << 8) | (b0 >> 4))
		m.set_u16(_JG_C, (((b1 >> 1) & 1) << 8) | (b1 & 1))
	return f4059c0()





func f4059c0() -> int:
	var p: = cmd_p()
	var card: = f402460(m.u16(_JG_A))
	var b_lo: = m.u8(_JG_B)
	var b_hi: = m.u8(_JG_B + 1)
	var c_lo: = m.u8(_JG_C)
	var c_hi: = m.u8(_JG_C + 1)
	match m.u32(JoeyMem.CMD_STATE) & 127:
		0:
			cmd_advance()
		1:
			f5675c0(_JG_HELD, JoeyMem.pl(p) + JoeyMem.P_HAND + b_lo * 4)
			var from: = ((((b_lo | (c_lo << 9)) << 6) | (p & 1)) | 22) & 65535
			var to: = ((((((c_hi & 1) | (c_lo << 1)) & 255) << 8) | b_hi) << 6 | (p & 1)) & 65535
			f570790(from & 1, (from >> 1) & 31, (from >> 6) & 255)
			f568610(p, b_hi, _JG_HELD, c_hi, c_lo)
			f40cdb0(card, _jg_local16(from), _jg_local16(to))
			if c_lo != 0:
				f570710(p, b_hi, 1, 1)
			cmd_advance()
		2:
			if c_lo == 0:
				var where: = _jg_local16(((((c_hi & 1) << 8) | b_hi) << 6) | (p & 1))
				f44efd0(0, card & 65535, where)
			cmd_advance()
		3:
			if not visual_busy("effects"):
				cmd_finish()
	return 0




func f405c60() -> int:
	if (m.u8(JoeyMem.CMD_STATE) & 127) == 0:
		var b0: = m.u8(_JG_B)
		var b1: = m.u8(_JG_B + 1)
		var c0: = m.u8(_JG_C)
		m.set_u16(_JG_B, ((b0 & 15) << 8) | (b0 >> 4))
		m.set_u16(_JG_C, (c0 << 8) | (b1 & 1))
	return f405cb0()





func f405cb0() -> int:
	var p: = cmd_p()
	var card: = f402460(m.u16(_JG_A))
	var col: = m.u8(_JG_B + 1)
	var c_lo: = m.u8(_JG_C)
	var c_hi: = m.u8(_JG_C + 1)
	var b_lo: = m.u8(_JG_B)
	var base: = 5
	if col >= 5:
		col -= 5
	if (f4025d0(card) & 65535) == 22 and (f402700(card) & 65535) == 2:
		base = 10
		col = 0
	match m.u32(JoeyMem.CMD_STATE) & 127:
		0:
			if c_hi == 0:
				if c_lo == 0:
					f403c50(p, f4022e0(card) & 65535)
				else:
					f403bc0(p, f4022e0(card) & 65535)
			cmd_advance()
		1:
			if visual_busy("effects"):
				return 0

			f5675c0(_JG_HELD, JoeyMem.pl(p) + JoeyMem.P_HAND + b_lo * 4)
			var from: = ((((b_lo | (c_lo << 9)) << 6) | (p & 1)) | 22) & 65535
			var to: = (((((col & 255) | (c_lo << 9)) << 5 | (base & 31)) << 1) | (p & 1)) & 65535
			f570790(from & 1, (from >> 1) & 31, (from >> 6) & 255)
			var z: = base + col
			f5686e0(p, z, _JG_HELD, c_lo)
			f40cdb0(card, _jg_local16(from), _jg_local16(to))
			if c_hi == 0 and c_lo != 0:
				f570710(p, z, 1, 1)
			cmd_advance()
		2:
			if c_lo == 0:
				var where: = _jg_local16((((col & 255) << 5 | (base & 31)) << 1) | (p & 1))
				f44efd0(0, card & 65535, where)
			elif c_hi == 0:
				f403bf0(p, f4022e0(card) & 65535)
			cmd_advance()
		3:
			if not visual_busy("effects"):
				cmd_finish()
	return 0





func f406060() -> int:
	var p: = cmd_p()
	match m.u32(JoeyMem.CMD_STATE) & 127:
		0:
			if visual_busy("effects"):
				return 0

			rng.srand((m.u16(_JG_B) << 16) | m.u16(_JG_A))
			if f56d460(p) != 0:
				var before: = {}
				var count: = JoeyMem.pl(p) + JoeyMem.P_HAND_N
				var i: = 0
				if m.u8(count) != 0:
					while true:
						var obj: = f41cee0(p, 11, i)
						if obj != 0:
							before[i] = m.u32(obj + 16)
						i += 1
						if i >= m.u8(count):
							break
				if not before.is_empty():
					present("native_hand_shuffle", {"p": p, "before": before})
			var flags: = JoeyMem.pl(p) + 1744
			m.set_u32(flags, m.u32(flags) & 4294967279)
			cmd_advance()
		1:
			if not visual_busy("effects") and f41d050(m.u32(_JG_FIELD_OBJ)) == 0:
				cmd_finish()
	return 0




func f4061b0() -> int:
	var p: = cmd_p()
	var card: = f402460(m.u16(_JG_A)) & 65535
	var b: = m.u16(_JG_B)
	var c: = m.u16(_JG_C)
	var step: = m.u32(JoeyMem.CMD_STATE) & 127
	if step == 0:
		cmd_advance()
	elif step == 2:
		if not visual_busy("effects", 0, 0, 4219440):
			cmd_finish()
		return 0
	elif step != 1:
		return 0

	if visual_busy("effects", 0, 0, 4219534):
		return 0


	var spot: = m.local(4)
	var obj: = f41cee0(p, b, 0)
	var where: = f418b50(obj, spot)


	var loc: = _jg_local16(0 if where == 0 else m.u16(where))
	if c == 2:
		f44fcc0(0, card, loc)
	else:
		f44f630(0, card, loc)

	f41b050(card)
	cmd_advance()
	return 0





func f4063e0() -> int:
	var a_lo: = m.u8(_JG_A)
	var z: = m.u8(_JG_A + 1)
	var b: = m.u16(_JG_B)
	var c_lo: = m.u8(_JG_C)
	var c_hi: = m.u8(_JG_C + 1)
	match m.u32(JoeyMem.CMD_STATE) & 127:
		0:
			if visual_busy("effects"):
				return 0

			var card: = f568b90(b)
			var where: = _jg_local16((((c_lo * 2) | (c_hi & 1)) << 13 | (z & 31)) << 1 | (a_lo & 1))
			f44fcc0(0, card, where)
			f41b050(card)
			var s: = m.u32(JoeyMem.CMD_STATE) & 4294951039
			m.set_u32(JoeyMem.CMD_STATE, s ^ (((s + 1) ^ s) & 127))
		1:
			var s: = cmd_tick()
			if (s & 16256) >= 1024:
				s &= 4294951039
				m.set_u32(JoeyMem.CMD_STATE, s ^ (((s + 1) ^ s) & 127))
		2:
			var key: = f5687d0(b)
			var ptr: = f5700f0(key & 255, (key >> 8) & 255, (key >> 16) & 65535)
			f5675c0(_JG_HELD, ptr)

			var from: = (((((key >> 8) & 31) | (((key >> 16) & 255) << 5)) << 1) | (key & 1)) & 65535
			from = ((f5703a0(from & 1, (from >> 1) & 31, (from >> 6) & 255) & 1) << 14) | (from & 49151)
			from = ((f570420(from & 1, (from >> 1) & 31, (from >> 6) & 255) << 15) | (from & 32767)) & 65535
			var to: = ((((c_lo * 2) | (c_hi & 1)) << 13 | (z & 31)) << 1 | (a_lo & 1)) & 65535
			f570790(from & 1, (from >> 1) & 31, (from >> 6) & 255)
			f5708d0(to & 1, (to >> 1) & 31, (c_hi << 8) | c_lo, _JG_HELD)
			f40ce10(m.u32(_JG_HELD) & 4095, _jg_local16(from), _jg_local16(to))
			f570710(a_lo, z, 1, 1)
			cmd_advance()
		3:
			if not visual_busy("effects"):
				cmd_finish()
	return 0
