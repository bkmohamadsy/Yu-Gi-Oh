class_name JoeyPortI
extends JoeyPortH










const _JI_HAND_OBJ: = 6238220

const _JI_MOVED: = 10836144
const _JI_ZONE: = 10837364

const _JI_EXODIA_IDS: = 6136848
const _JI_EXODIA_END: = 6136868
const _JI_EXODIA_ANIM: = 6136868


static func _ji_zone(p: int, z: int) -> int:
	return _JI_ZONE + (p & 1) * JoeyMem.PLAYER_SIZE + z * JoeyMem.ZONE_SIZE




func _ji_hand_count(p: int) -> int:
	var hand: = m.u32(_JI_HAND_OBJ)
	if hand == 0:
		return 0
	var obj: = hand + p * 1120
	var first: = m.u32(obj + 4)
	if first == 0:
		return 0
	return _s32((m.u32(obj + 8) - first) & 4294967295) >> 4




func f408730() -> int:
	var p: = cmd_p()
	var a: = cmd_a()
	var b: = cmd_b()
	var c: = cmd_c()

	if cmd_step() == 0 and a <= 10 and (m.u32(_ji_zone(p, a)) & 4095) != 0:
		f570710(p, a, 5, b)
		if b != 0 and c == 0:


			var base: = 10
			var rem: = 0
			if a < 10:
				base = (a / 5) * 5
				rem = a % 5
			var flags: = m.u8(_ji_zone(p, a) + JoeyMem.Z_FLAGS)
			var info: = m.local(4)
			m.set_u16(info, ((((flags << 8) | rem) << 6) | ((base & 31) << 1) | (p & 1)) & 65535)
			f452f20(0, info)

		cmd_advance()
		return 0
	cmd_finish()
	return 0



func f4089c0() -> int:
	if cmd_step() == 0:
		f403d10(cmd_p())
		cmd_advance()
		return 0

	cmd_finish()
	return 0




func f408a40() -> int:
	if cmd_step() == 0:
		if f41f530(cmd_p(), cmd_a(), cmd_b()) == 0:
			cmd_finish()
	var s: = m.u32(JoeyMem.CMD_STATE)
	s ^= ((s + 1) ^ s) & 127
	if (s & 127) > 4:
		s &= 4294950911
	m.set_u32(JoeyMem.CMD_STATE, s)
	return 0



func f408ab0() -> int:
	if cmd_step() == 0:
		f41f550(cmd_p(), cmd_a(), cmd_b())
		cmd_advance()
		return 0
	if f41f570() == 0:
		cmd_finish()
	return 0




func f408b20(p: int) -> int:

	var flag: = int(f570420(p, 13, 0) != 0)
	f41cf60(p, 13)

	f43c550(f41cf60(p, 13), p, 13, flag)
	return 0




func f408b90() -> int:
	var p: = cmd_p()
	var seed: = ((cmd_b() << 16) | cmd_a()) & 4294967295
	var step: = cmd_step()
	if step == 0:
		if (m.u16(10837352 + (p & 1) * JoeyMem.PLAYER_SIZE) & 65280) < 512:
			cmd_finish()
			return 0
		f4532c0(0, p)

		f43c720(f41cf60(p, 13))
		cmd_advance()
	elif step == 1:

		rng.srand(seed)
		f568d80(p, 3)
		f408b20(p)
		cmd_finish()
	return 0




func f408d30() -> int:
	var a: = cmd_a()
	var pl: = a & 255
	var z: = (a >> 8) & 255
	var b: = cmd_b()
	var loc: = (b >> 8) & 255
	var step: = cmd_step()
	if step == 0:
		cmd_advance()
		return 0
	var zone: = _ji_zone(pl, z)
	if step != 1:
		f5bddf0(zone, 144)
		cmd_finish()
		return 0
	f5675c0(_JI_MOVED, zone)
	var flags: = m.u16(zone + JoeyMem.Z_FLAGS)
	var from: = ((((((flags << 13) & 65535) | (z & 31)) << 1) | (pl & 1))) & 65535


	var to: = (b & 1) | ((loc & 31) << 1) | (from & 49152)
	if loc >= 5:
		to &= 49151
	if loc == 14 or loc == 15:
		to = (to & 49279) | 32832
	var from_at: = m.local(4)
	m.set_u32(from_at, from)
	var to_at: = m.local(4)
	m.set_u32(to_at, to)
	f40cdb0(m.u32(_JI_MOVED) & 4095, from_at, to_at)
	cmd_advance()
	return 0




func _ji_place_bits(w: int) -> int:
	var r: = f5703a0(w & 1, (w >> 1) & 31, (w >> 6) & 255)
	w = ((r & 1) << 14) | (w & 4294950911)
	var r2: = f570420(w & 1, (w >> 1) & 31, (w >> 6) & 255)
	return (((r2 << 15) & 65535) | (w & 32767)) | (w & 4294901760)




func f408ee0() -> int:
	var a: = cmd_a()
	var p: = a & 1
	var src: = (a >> 1) & 127
	var v: = f5687d0(a >> 8) & 4294967295
	var idx: = v >> 16
	var b: = cmd_b()
	var bp: = b & 1
	var bhi: = b >> 8
	var c: = cmd_c()
	var loc: = (b >> 1) & 127
	var step: = cmd_step()
	if step == 0:
		if f41d050(m.u32(_JI_HAND_OBJ)) & 255 != 0:
			return 0
		if (v & 255) == p and ((v >> 8) & 255) == src:
			var ptr: = f5700f0(p, src, idx)
			var w: = ((c & 1) << 22) | (m.u32(ptr) & 4280287231)
			m.set_u32(ptr, w)
			if src == 11:
				m.set_u32(ptr, ((c & 48) << 15) | (w & 4293394431))
			if loc >= 11 and loc <= 13:
				m.set_u32(ptr, m.u32(ptr) & 4293378047)
			f5675c0(_JI_MOVED, ptr)
			if loc == 11:
				bhi = m.u8(10837352 + (bp & 1) * JoeyMem.PLAYER_SIZE)
			var from: = _ji_place_bits(((((idx & 255) << 5) | (src & 31)) << 1) | p)

			var to: = ((((bhi & 255) << 5) | (loc & 31)) << 1) | bp | (v & 4294950912)
			f570790(from & 1, (from >> 1) & 31, idx)
			var index: = 0 if loc == 15 else (to >> 6) & 255
			if c & 128:
				index = 128
			f5708d0(to & 1, (to >> 1) & 31, index, _JI_MOVED)
			to = _ji_place_bits(to)
			var from_at: = m.local(4)
			m.set_u32(from_at, from)
			var to_at: = m.local(4)
			m.set_u32(to_at, to)
			f40cdb0(m.u32(_JI_MOVED) & 4095, from_at, to_at)
			cmd_advance()
			return 0
	elif step == 1:
		if f41d050(m.u32(_JI_HAND_OBJ)) & 255 != 0:
			return 0
	else:
		return 0
	cmd_finish()
	return 0




func f409240() -> int:
	var a: = cmd_a()
	var b: = cmd_b()
	var c: = cmd_c()
	var bp: = b & 1
	var loc: = (b >> 1) & 127
	var bhi: = b >> 8
	var p: = a & 1
	var src: = (a >> 1) & 127
	var idx: = a >> 8
	if idx + src <= 10:
		src = idx + src
		idx = 0
	var step: = cmd_step()
	if step == 1:
		cmd_finish()
		return 0
	if step != 0:
		return 0
	var ptr: = f5700f0(p, src, idx)
	var e: = m.u32(ptr)
	var w: = (((((c & 1) << 3) | ((((c >> 5) & 1) << 1) | ((c >> 4) & 1))) << 19) | (e & 4278714367)) & 4294967295
	m.set_u32(ptr, w)
	if p == bp and src < 5 and loc == 14:
		if (c & 8) == 0:
			if (f4022e0(w & 4095) & 65535) < 1920 or (f4022e0(m.u16(ptr) & 4095) & 65535) > 1923:
				var at: = 10839088 + (p & 1) * JoeyMem.PLAYER_SIZE
				m.set_u32(at, m.u32(at) | 16777216)
	elif loc >= 11 and loc <= 13:
		m.set_u32(ptr, w & 4293378047)
	f5675c0(_JI_MOVED, ptr)
	var pq: = (bp & 1) * JoeyMem.PLAYER_SIZE
	match loc:
		11:
			bhi = m.u8(10837352 + pq)
			f5706b0(bp, 4, 1)
		12:
			if bhi > 0:
				bhi = m.u8(10837355 + pq)
		13:
			if bhi > 0:
				bhi = m.u8(10837353 + pq)
		14:
			if bhi > 0:
				bhi = m.u8(10837354 + pq)
		15:
			if bhi > 0:
				bhi = m.u8(10837356 + pq)


	var from: = _ji_place_bits(((((idx & 255) << 5) | (src & 31)) << 1) | p)
	var to: = ((((bhi & 255) << 5) | (loc & 31)) << 1) | bp | (idx & 4294950912)
	f570790(from & 1, (from >> 1) & 31, (from >> 6) & 255)
	var index: = 0 if loc == 15 else (to >> 6) & 255
	if c & 64:
		var hi: = (((from >> 14) & 1) | ((src << 2) & 255)) & 255
		hi = (((hi << 1) & 255) | ((from >> 15) & 1)) & 255
		hi = (((hi << 1) & 255) | (p & 15)) & 255
		index = (hi << 8) | 64
	f5708d0(to & 1, (to >> 1) & 31, index, _JI_MOVED)
	to = _ji_place_bits(to)
	var from_at: = m.local(4)
	m.set_u32(from_at, from)
	var to_at: = m.local(4)
	m.set_u32(to_at, to)
	f40cdb0(m.u32(_JI_MOVED) & 4095, from_at, to_at)
	cmd_advance()
	return 0




func f409700() -> int:
	var a: = cmd_a()
	var p: = a & 1
	var src: = (a >> 1) & 127
	var idx: = (f5687d0(a >> 8) & 4294967295) >> 16
	var b: = cmd_b()
	var bp: = b & 1
	var bhi: = b >> 8
	var c: = cmd_c()
	var loc: = (b >> 1) & 127
	var step: = cmd_step()
	if step == 1:
		cmd_finish()
		return 0
	if step != 0:
		return 0
	if f41d050(m.u32(_JI_HAND_OBJ)) & 255 != 0:
		return 0
	var ptr: = f5700f0(p, src, idx)
	m.set_u32(ptr, m.u32(ptr) & 4280287231)
	f5675c0(_JI_MOVED, ptr)
	var from: = _ji_place_bits(((((idx & 255) << 5) | (src & 31)) << 1) | p)

	var to: = ((((bhi + loc) << 1) & 62) | bp | ((((c & 255) << 1) | ((c >> 8) & 1)) << 14)) & 65535
	to |= idx & 4294901760
	f570790(from & 1, (from >> 1) & 31, (from >> 6) & 255)
	f5708d0(to & 1, (to >> 1) & 31, c, _JI_MOVED)
	var from_at: = m.local(4)
	m.set_u32(from_at, from)
	var to_at: = m.local(4)
	m.set_u32(to_at, to)
	f40cdb0(m.u32(_JI_MOVED) & 4095, from_at, to_at)
	cmd_advance()
	return 0



func f409940() -> int:
	var p: = cmd_p()
	var a: = cmd_a()
	var b: = cmd_b()
	var step: = cmd_step()
	if step == 0:

		var info: = m.local(4)
		m.set_u16(info, ((p & 1) | ((b % 5) << 6) | 10) & 65535)
		f4580f0(0, a, info)

		cmd_advance()
	elif step == 1:

		cmd_finish()
	return 0




func f409ab0() -> int:
	var p: = cmd_p()
	var step: = cmd_step()
	if step == 0:
		f458d00(0)

		cmd_advance()
		return 0
	if step != 1:

		cmd_finish()
		return 0


	var info: = (p & 1) | 10
	var k: = 0
	var at: = _JI_EXODIA_IDS
	while at < _JI_EXODIA_END:
		var z: = 0
		while z < 5:
			var card: = f402460(m.u16(at)) & 65535

			if (m.u32(_ji_zone(p, z + 5)) & 4095) == card:
				info = (((z & 255) << 6) | (info & 49215)) & 65535
				var info_at: = m.local(4)
				m.set_u16(info_at, info)
				f4580f0(0, k, info_at)

				break
			z += 1
		at += 4
		k += 1
	cmd_advance()
	return 0




func f409d00() -> int:
	var p: = cmd_p()
	var s: = m.u32(JoeyMem.CMD_STATE)
	match s & 127:
		0:
			if (s & 16256) == 0:
				f403f00(p)
			cmd_advance()
		1:
			if f40a0a0(m.u32(6238848) + 4900) & 255 == 0:
				cmd_advance()
		2:
			if (s & 1920) == 0:
				var n: = _ji_hand_count(p)
				var i: = 0
				while i < n:
					var obj: = f41cee0(p, 11, i)
					var want: = f402460(m.u16(_JI_EXODIA_ANIM + ((s >> 11) & 7) * 4)) & 65535
					if obj_u32(obj, 16) == want:

						f453830(0, obj)

						break
					i += 1
			if (cmd_tick() & 16256) >= 10240:
				cmd_advance()
		3:

			f45cf80(0, 1)

			cmd_advance()
		4:

			cmd_advance()
		5:
			f453b60(0)

			cmd_advance()
		6:

			cmd_finish()
	return 0




func f40a0d0() -> int:
	var card: = f402460(cmd_c()) & 65535
	if cmd_step() == 0:
		cmd_advance()
		var a: = cmd_a()
		var b: = cmd_b()
		var from: = m.local(4)
		m.set_u16(from, ((a >> 7) & 62) | (a & 1))
		var to: = m.local(4)
		m.set_u16(to, ((b >> 7) & 62) | (b & 1))
		f456490(0, card, to, from)

		return 0
	if visual_busy("effects"): return 0
	f56ab60(cmd_b(), cmd_a(), 1)
	cmd_finish()
	return 0




func f40a230() -> int:
	var a: = cmd_a()
	var p: = a & 1
	if cmd_step() == 0:
		cmd_advance()
		var z: = a >> 8
		var zone: = _ji_zone(p, z)
		var card: = m.u32(zone) & 4095
		var from: = m.local(4)
		m.set_u16(from, ((((((m.u16(zone + JoeyMem.Z_FLAGS) & 65534) << 13) | (z & 31)) << 1) | p) & 65535))
		var b: = cmd_b()
		var to: = m.local(4)
		m.set_u16(to, ((b >> 7) & 62) | (b & 1))
		f456490(0, card, to, from)

		return 0
	if visual_busy("effects"): return 0
	f56ab60(cmd_b(), a, cmd_c())
	cmd_finish()
	return 0





func f40a3c0() -> int:
	var hi: = (cmd_a() >> 8) & 255
	var z: = hi >> 4
	var pos: = hi & 1
	var face: = (hi >> 1) & 1
	var bc: = ((cmd_c() << 16) | cmd_b()) & 4294967295
	var p: = cmd_p()
	var card: = f402460(bc & 4095) & 4095
	var entry: = card | (bc & 4294963200)
	match cmd_step():
		0:
			var at: = m.local(4)
			m.set_u32(at, entry)
			f568610(p, z, at, face, pos)
			var st: = 10837504 + z * JoeyMem.ZONE_SIZE + (p & 1) * JoeyMem.PLAYER_SIZE
			m.set_u32(st, m.u32(st) | 131080)
			var ptr: = f5700f0(p, z, 0)
			var serial: = 10837350 + p * JoeyMem.PLAYER_SIZE
			m.set_u32(ptr, ((m.u8(serial) & 127) << 24) | (m.u32(ptr) & 2164260863))
			m.set_u16(serial, (m.u16(serial) + 1) & 65535)
			var info: = m.local(4)
			m.set_u16(info, (((((pos << 1) | (face & 1)) & 255) << 8 | (z & 255)) << 6 | (p & 1)) & 65535)
			f44fcc0(0, card, info)

			f41b050(card)
			cmd_advance(4294951039)
		1:
			if (cmd_tick() & 16256) >= 1024:
				cmd_advance(4294951039)
		2:
			var info: = m.local(4)
			m.set_u16(info, (((((pos << 1) | (face & 1)) & 255) << 8 | (z & 255)) << 6 | (p & 1)) & 65535)
			f40ce70(card, info)
			cmd_advance()
		3:

			cmd_finish()
	return 0



func f40a690() -> int:
	return f40a6a0()




func f40a6a0() -> int:
	if cmd_step() == 0:
		cmd_advance()
		var info: = m.local(4)
		m.set_u16(info, (((49152 | (cmd_b() & 31)) << 1) | cmd_p()) & 65535)
		f4568c0(0, info)


	cmd_finish()
	return 0




func f40a7c0() -> int:
	if cmd_step() == 0:
		cmd_advance()
		var info: = m.local(4)
		m.set_u16(info, (((49152 | (cmd_c() & 31)) << 1) | cmd_p()) & 65535)

		f4571d0(0, info)


	cmd_finish()
	return 0
