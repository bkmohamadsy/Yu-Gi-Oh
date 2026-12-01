class_name JoeyPortH
extends JoeyPortG










const _JH_GRAPHICS: = 6238848
const _JH_HAND_OBJ: = 6238220
const _JH_HELD: = 6235608

const _JH_GRAVE_N: = 10837354
const _JH_GRAVE_LAST: = 10839788
const _JH_MOVED: = 10836144




func f4067d0() -> int:
	var op: = m.u16(JoeyMem.CMD)
	var a: = cmd_a()
	var bc: = (cmd_c() << 16) | cmd_b()
	var lo: = a & 255
	var hi: = a >> 8
	var loc: = lo & 15
	var o4: = lo >> 4
	var p: = op >> 15
	var o8: = p
	var oc: = hi & 1
	var o10: = (hi >> 1) & 1
	var o18: = hi >> 4
	var card: = f402460(bc & 4095) & 4095
	var entry: = card | (bc & 4294963200)
	var sel: int
	var low: int
	if _s32(f44baa0()) < 1000:
		if loc == 14:
			sel = 1
			low = o4
		else:
			sel = o4
			low = o8
	else:
		if loc == 13 or loc == 12 or loc == 14:
			o8 = o4
			o4 = 1
		sel = o4
		low = o8
	var step: = cmd_step()
	if step > 4:
		return 0
	if step == 0:
		cmd_advance()
		step = 1
	match step:
		1:
			if visual_busy("effects", 0, 0, 4221203):
				return 0
			var info: = m.local(4)
			m.set_u32(info, o18)
			m.set_u16(info, (((((o10 & 1) | (oc << 1)) & 255) << 8) | (o18 & 255)) << 6 | (p & 1))
			f44fcc0(0, card, info)

			f41b050(card)
			cmd_advance(4294951039)
		2:
			if (cmd_tick() & 16256) >= 1024:
				cmd_advance(4294951039)
		3:
			var where: = m.local(4)
			m.set_u32(where, (((((sel & 255) | (oc << 9)) << 5) | (loc & 31)) << 1 | (low & 1)) & 65535)
			var info: = m.local(4)
			m.set_u32(info, ((((((o10 & 1) | (oc << 1)) & 255) << 8) | (o18 & 255)) << 6 | (p & 1)) & 65535)
			f40ce10(card, where, info)
			cmd_advance()
		4:
			if visual_busy("effects", 0, 0, 4221631):
				return 0
			f56d190(p)
			var at: = m.local(4)
			m.set_u32(at, entry)
			f568610(p, o18, at, o10, oc)
			cmd_finish()
	return 0




func f406b20() -> int:
	var p: = cmd_p()
	var card: = f402460(cmd_a()) & 65535
	var b: = cmd_b()
	var key: = (b >> 8) & 255
	var loc: = b & 255
	var idx: = cmd_c()
	if key != 0:
		var v: = f5687d0(key) & 4294967295
		idx = -1
		if (v & 255) == p and ((v >> 8) & 255) == loc:
			idx = v >> 16
	elif loc == 14:
		if f56cbd0(p, f4022e0(card)) == 0:
			idx = -1
	match cmd_step():
		0:
			if loc == 14:
				var moved: = false
				if key != 0:
					if idx >= 0 and idx != m.u8(_JH_GRAVE_N + (p & 1) * JoeyMem.PLAYER_SIZE) - 1:
						f56c9e0(p, key)
						moved = true
				elif f56cbd0(p, f4022e0(card)) != 0:
					if obj_u32(f41cf60(p, 14), 16) != card:
						f56c910(p, card)
						moved = true
				if moved:
					f44ef40(7)
					f43c730(f41cf60(p, 14), card)
			cmd_advance()
		1:
			if not visual_busy("effects") and f41d050(m.u32(_JH_HAND_OBJ)) & 255 == 0:
				if f402690(card) != 0:
					f403bf0(p, f4022e0(card) & 65535)
				cmd_advance()
		2:
			if visual_busy("effects", 0, 0, 4222211):
				return 0
			var obj: = f41cf60(p, loc)
			if obj == 0:
				obj = f41cee0(p, loc, idx & 4294967295)
				if obj == 0 and loc + idx <= 4:
					obj = f41cee0(p, (loc + idx) & 4294967295, 255)
			if idx == -1 or obj == 0 or obj_u32(obj, 16) != card:
				f450730(0, card)
			else:
				var place: = m.local(4)
				m.set_u32(place, key)
				f450260(0, card, f418b50(obj, place))


			f41b050(card)
			cmd_advance()
		3:
			if visual_busy("effects", 0, 0, 4222772):
				return 0
			cmd_finish()
	return 0



func f406f70() -> int:
	var p: = cmd_p()
	var card: = f402460(cmd_a()) & 65535
	match cmd_step():
		0:
			if f402690(card) != 0:
				f403bf0(p, f4022e0(card) & 65535)
			cmd_advance()
		1:
			if visual_busy("effects", 0, 0, 4222939):
				return 0
			f450730(0, card)
			cmd_advance()
		2:
			if visual_busy("effects", 0, 0, 4223011):
				return 0
			cmd_finish()
	return 0




func f407120() -> int:
	f41b050(f402460(cmd_a()))
	cmd_finish()
	return 0




func f407160() -> int:
	var p: = cmd_p()
	var card: = f402460(cmd_a()) & 65535
	var b: = cmd_b()
	var step: = cmd_step()
	if step == 0:
		if b == 0:
			if obj_u32(f41cf60(p, 14), 16) != card:
				f56c910(p, card)
				f44ef40(7)
				f43c730(f41cf60(p, 14), card)
				f41b050(card)
		else:
			var pl: = (p & 1) * JoeyMem.PLAYER_SIZE
			var last: = m.u32(_JH_GRAVE_LAST + m.u8(_JH_GRAVE_N + pl) * 4 + pl)
			if ((last >> 12) & 1) + ((last >> 24) & 127) * 2 != b:
				f56c9e0(p, b)
				f44ef40(7)
				f43c730(f41cf60(p, 14), card)
				f41b050(card)
		cmd_advance()
	elif step != 1:
		return 0
	if f41d050(m.u32(_JH_HAND_OBJ)) & 255 == 0:
		cmd_finish()
	return 0




func f4072b0() -> int:
	var p: = cmd_p()
	var card: = f402460(cmd_a()) & 65535
	var b: = cmd_b()
	var z: = (b >> 8) & 255
	var owner: = b & 255
	match cmd_step():
		0:
			if obj_u32(f41cf60(p, 14), 16) != card:
				f56c910(p, card)
				f44ef40(7)
				f43c730(f41cf60(p, 14), card)
			cmd_advance()
		1:
			if f41d050(m.u32(_JH_HAND_OBJ)) & 255 == 0:
				f56c7c0(p, (m.u8(_JH_GRAVE_N + (p & 1) * JoeyMem.PLAYER_SIZE) - 1) & 4294967295, _JH_MOVED)

				var both: = m.local(4)
				m.set_u16(both + 2, (p & 1) | 32860)
				m.set_u16(both, (((z % 5) & 255) << 6) | (owner & 1) | 32778)
				f40cdb0(m.u32(_JH_MOVED) & 4095, both + 2, both)
				cmd_advance()
		2:
			f5686e0(owner, z, _JH_MOVED, 1)
			cmd_finish()
	return 0



func f407440() -> int:
	var p: = cmd_p()
	var card: = f402460(cmd_a()) & 65535
	var b: = cmd_b()
	if cmd_step() == 0:
		f403c80(p, f4022e0(card) & 65535, b)
		cmd_advance()
	if visual_busy("effects", 0, 0, 4224204):
		return 0
	cmd_finish()
	return 0




func f4074f0() -> int:
	var p: = cmd_p()
	var a: = cmd_a()
	var b: = cmd_b()
	match cmd_step():
		0:
			if visual_busy("markers", 0, 0, 4224335):
				return 0
			cmd_advance()
		1:

			f486cc0(p, a)
			cmd_advance(4294951039)
		2:
			if visual_busy("markers", 0, 0, 4224502):
				return 0
			cmd_advance()
		3:
			var ptr: = f5700f0(p, a, 0)
			var e: = m.u32(ptr) & 4280287231
			m.set_u32(ptr, e)
			if p == ((e >> 12) & 1) and a < 5 and b == 0:
				if (f4022e0(e & 4095) & 65535) < 1920 or (f4022e0(m.u16(ptr) & 4095) & 65535) > 1923:
					var at: = 10839088 + (p & 1) * JoeyMem.PLAYER_SIZE
					m.set_u32(at, m.u32(at) | 16777216)
			f5675c0(_JH_MOVED, ptr)
			var flags: = m.u16(JoeyMem.zone(p, a) + JoeyMem.Z_FLAGS)
			var from: = (((((flags << 13) & 65535) | (a & 31)) << 1) | (p & 1)) & 65535


			var to: = (((m.u32(_JH_MOVED) >> 12) & 1) & 49217) | ((((int(b != 0) + 14) & 31) | 32) << 1)
			f570790(p & 1, a & 31, 0)
			var index: = 0 if b != 0 else (to >> 6) & 255
			f5708d0(to & 1, (to >> 1) & 31, index, _JH_MOVED)
			var r: = f5703a0(to & 1, (to >> 1) & 31, (to >> 6) & 255)
			to = ((r & 1) << 14) | (to & 49151)
			var r2: = f570420(to & 1, (to >> 1) & 31, (to >> 6) & 255)
			to = ((r2 << 15) & 65535) | (to & 32767)
			var from_at: = m.local(4)
			m.set_u32(from_at, from)
			var to_at: = m.local(4)
			m.set_u32(to_at, to)
			f40ce10(m.u32(_JH_MOVED) & 4095, from_at, to_at)
			cmd_advance()
		_:
			cmd_finish()
	return 0



func f407860() -> int:
	f413ad0()
	cmd_finish()
	return 0




func f407880() -> int:
	var p: = cmd_p()
	var a: = cmd_a()
	var b: = cmd_b()
	var c: = cmd_c()
	if cmd_step() == 0:
		var w: = m.u16(JoeyMem.BATTLE) & 65531
		w ^= ((w & 255) ^ p) & 1
		m.set_u16(JoeyMem.BATTLE, w)
		var side: = c - 1 if c != 0 else 1 - p
		var bits: = ((((((b & 7) << 3) | (a & 7)) << 7) | (side & 1)) << 1) | (m.u32(JoeyMem.BATTLE) & 49405)
		m.set_u16(JoeyMem.BATTLE, bits)
		f413af0(a)
		f413b30((c - 1) & 4294967295, b)
		cmd_advance()
	if f413b80() == 0:
		cmd_finish()
	return 0



func f407960() -> int:
	var p: = cmd_p()
	var a: = cmd_a()
	if cmd_step() == 0:
		m.set_u8(JoeyMem.BATTLE, m.u8(JoeyMem.BATTLE) | 4)
		var w: = m.u16(JoeyMem.BATTLE)
		w ^= ((w & 255) ^ p) & 1
		m.set_u16(JoeyMem.BATTLE, w)

		var side: = (((p + 1) & 255) * 254) & 2
		m.set_u16(JoeyMem.BATTLE, (side ^ (m.u32(JoeyMem.BATTLE) & 59645)) | ((((a & 7) | 40) & 255) << 8))
		f413af0(a)
		f413b30(1 - p, 4294967295)
		cmd_advance()
	if f413b80() == 0:
		cmd_finish()
	return 0




func f407a20() -> int:
	var c: = cmd_c()
	var v60: = m.u32(10844256)
	var v50: = m.u32(10844240)
	if cmd_step() == 0:
		f5b8210(0)
		f413ba0(v50, v60, c & 255, c >> 8)
		cmd_advance()
	if f413b80() == 0:
		cmd_finish()
	return 0



func f407a90() -> int:
	f486ca0(cmd_p(), cmd_a())
	cmd_finish()
	return 0



func f407ac0() -> int:
	if cmd_step() == 0:
		f486cc0(cmd_p(), cmd_b() + cmd_a())
		cmd_advance()
	if f486d30() == 0:
		cmd_finish()
	return 0



func f407b30() -> int:
	f486ce0(cmd_p(), cmd_a(), cmd_b())
	cmd_finish()
	return 0



func f407b70() -> int:
	if cmd_step() == 0:
		f486d00(cmd_p(), cmd_a(), cmd_b())
		cmd_advance()
	if f486d30() == 0:
		cmd_finish()
	return 0



func f407be0() -> int:
	if cmd_step() == 0:
		f403c20(cmd_p(), cmd_a(), cmd_c())
		cmd_advance()
	if visual_busy("effects", 0, 0, 4226125):
		return 0
	f44ba00()
	cmd_finish()
	return 0




func f407c70() -> int:
	var p: = cmd_p()
	var a: = cmd_a()
	var b: = cmd_b()
	var c: = cmd_c()
	var z: = JoeyMem.zone(p, a)
	if (m.u16(z) & 4095) == 0:
		cmd_finish()
		return 0
	match cmd_step():
		0:
			if c != 0 and b == 0:
				f403e10(p, 1 - (m.u8(z + 6) & 1))
			cmd_advance()
		1:
			if visual_busy("effects", 0, 0, 4226438):
				return 0
			var f: = m.u8(z + 6)
			var hi: = ((((f >> 1) & 1) ^ b) & 255) << 8 | ((1 - (f & 1)) & 255)
			f40cd70(1, (hi << 16) | ((a & 255) << 8) | (p & 255))
			if c != 0 and b != 0:
				f570710(p, a, 1, 1)
			cmd_advance()
		2:
			var flags: = m.u16(z + 6)
			var w: = ((((b & 1) << 1) ^ (flags & 2)) | ((flags ^ 1) & 65533)) & 65535
			m.set_u16(z + 6, w)
			if (w & 2) == 0 and b != 0:
				f56af90(p, a)
			cmd_finish()
	return 0




func f407e60() -> int:
	var p: = cmd_p()
	var a: = cmd_a()
	var b: = cmd_b()
	var c: = cmd_c()
	var z: = JoeyMem.zone(p, a)
	if (m.u32(z) & 4095) == 0:
		cmd_finish()
		return 0
	match cmd_step():
		0:
			if c & 1:
				f403dd0(p)
			cmd_advance()
		1:
			var f: = m.u8(z + 6)
			var hi: int
			if (c >> 8) != 0:
				hi = ((b & 255) << 8) | (f & 1)
			else:
				hi = (((1 - ((f >> 1) & 1)) & 255) << 8) | (f & 1)
			f40cd70(2, (hi << 16) | ((a & 255) << 8) | (p & 255))
			if c & 2:
				f570710(p, a, 1, 1)
			cmd_advance()
		2:
			if (c >> 8) == 0:
				var w: = m.u16(z + 6) ^ 2
				m.set_u16(z + 6, w)
				if w & 2:
					m.set_u16(z + 4, m.u16(JoeyMem.PLAYER))
					m.set_u16(JoeyMem.PLAYER, m.u16(JoeyMem.PLAYER) + 1)
					cmd_finish()
					return 0
				f56af90(p, a)
			cmd_finish()
	return 0




func f408030() -> int:
	var p: = cmd_p()
	var a: = cmd_a()
	var z: = JoeyMem.zone(p, a)
	var card: = m.u32(z) & 4095
	if card == 0:
		cmd_finish()
		return 0
	match cmd_step():
		0:
			f403bc0(p, f4022e0(card) & 65535)
			cmd_advance()
		1:
			if visual_busy("effects", 0, 0, 4227310):
				return 0
			var w: = m.u16(z + 6)
			if (w & 2) == 0:
				var hi: = (((1 - ((w >> 1) & 1)) & 255) << 8) | (m.u8(z + 6) & 1)
				f40cd70(2, (hi << 16) | ((a & 255) << 8) | (p & 255))
			cmd_advance()
		2:
			m.set_u8(z + 6, m.u8(z + 6) | 2)
			m.set_u16(z + 4, m.u16(JoeyMem.PLAYER))
			m.set_u16(JoeyMem.PLAYER, m.u16(JoeyMem.PLAYER) + 1)
			f570710(p, a, 1, 1)
			f403bf0(p, f4022e0(card) & 65535)
			cmd_advance()
		3:
			if visual_busy("effects", 0, 0, 4227537):
				return 0
			cmd_finish()
	return 0




func f408210() -> int:
	m.set_u32(_JH_HELD, f402460(cmd_a()) & 65535)
	m.set_u32(_JH_HELD + 4, f402460(cmd_b()) & 65535)
	m.set_u32(_JH_HELD + 8, f402460(cmd_c()) & 65535)
	cmd_finish()
	return 0




func f408270() -> int:
	var p: = cmd_p()
	var card: = f402460(cmd_a()) & 65535
	var step: = cmd_step()
	if step == 0:
		f403d40(p, f4022e0(card) & 65535)
		cmd_advance()
		return 0
	if step != 1:
		if visual_busy("effects", 0, 0, 4227797):
			return 0
		cmd_finish()
		return 0
	if visual_busy("effects", 0, 0, 4227865):
		return 0

	f4520e0(0, p, card, m.u32(_JH_HELD), m.u32(_JH_HELD + 4), m.u32(_JH_HELD + 8))
	cmd_advance()
	return 0



func f408410() -> int:
	var p: = cmd_p()
	m.set_u16(10837348 + (p & 1) * JoeyMem.PLAYER_SIZE, 0)
	f47c4d0(m.u32(_JH_GRAPHICS) + 3688 + (p << 6), 0)
	m.set_u16(JoeyMem.MODE, m.u16(JoeyMem.MODE) | 576)
	cmd_finish()
	return 0




func f408470(gain: int) -> int:
	var p: = cmd_p()
	var amount: = cmd_a()
	if gain == 0:
		amount = ( - amount) & 4294967295
	var this_lp: = m.u32(_JH_GRAPHICS) + 3688 + (p << 6)
	match cmd_step():
		0:

			if not visual_busy("lp_held", 1) and not visual_busy("lp_held", 0):
				f47c4f0(this_lp, amount, 4294967295, 1)
			cmd_advance()
		1:

			var busy1: = visual_busy("lp", 1)
			var busy0: = visual_busy("lp", 0)
			if busy1 or busy0:
				return 0
			if cmd_c() != 0:
				f403ce0(p, amount)
			cmd_advance(4294951039)
		2:
			if visual_busy("effects", 0, 0, 4228490):
				return 0
			if (cmd_tick() & 16256) > 1280:
				cmd_advance()
		3:
			f47c4f0(this_lp, amount, 4294967295, 0)
			cmd_advance()
		4:
			var busy0: = visual_busy("lp", 0)
			var busy1: = visual_busy("lp", 1)
			if busy0 or busy1:
				return 0
			f44ba00()
			cmd_finish()
	return 0




func f408670() -> int:
	m.set_u32(10844256 - (m.u32(JoeyMem.BATTLE) & 1) * 16, 0)
	f47c550(m.u32(_JH_GRAPHICS) + 3688)
	f47c550(m.u32(_JH_GRAPHICS) + 3752)
	cmd_finish()
	return 0




func f4086c0() -> int:
	var a: = cmd_a()
	var w: = m.u16(10844148)
	m.set_u16(10844148, w ^ (((w & 255) ^ (a & 255)) & 15))
	if cmd_step() == 0:
		cmd_advance()
		f449740(m.u32(_JH_GRAPHICS) + 784, a)
		return 0
	if visual_busy("field_effect", 0, 0, 4228893): return 0
	cmd_finish()
	return 0
