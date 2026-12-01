class_name JoeyPortL
extends JoeyPortK












const _JL_MOVED: = 10836144
const _JL_ZONE: = 10837364
const _JL_HAND: = 10839092



static func _jl_zone(p: int, z: int) -> int:
	return _JL_ZONE + (p & 1) * JoeyMem.PLAYER_SIZE + z * JoeyMem.ZONE_SIZE



static func _jl_hand(p: int, i: int) -> int:
	return _JL_HAND + (p & 1) * JoeyMem.PLAYER_SIZE + i * 4



func _jl_entry_ab() -> int:
	var local: = m.local(4)
	m.set_u32(local, (cmd_b() << 16) | cmd_a())
	var idx: = f402460(cmd_a() & 4095)
	m.set_u32(local, (idx & 4095) | (m.u32(local) & 4294963200))
	return local



func _jl_with_570420(w: int) -> int:
	w &= 65535
	var r: = f570420(w & 1, (w >> 1) & 31, (w >> 6) & 255)
	return ((r << 15) | (w & 32767)) & 65535





func _c5b9470_59() -> int:
	var a: = cmd_a()
	var b: = cmd_b()
	var a_lo: = a & 255
	var a_hi: = a >> 8
	var b_lo: = b & 255
	var b_hi: = b >> 8
	var step: = cmd_step()
	if step == 0:
		if a_hi > 10 or b_hi > 10:
			cmd_finish()
		else:
			cmd_advance()
		return 0
	if step == 1:
		f5675c0(_JL_MOVED, f5700f0(a_lo, a_hi, 0))
		var w_from: = ((((m.u16(_jl_zone(a_lo, a_hi) + JoeyMem.Z_FLAGS) << 13) & 65535)\
		| (a_hi & 31)) << 1 | (a_lo & 1)) & 65535
		var w_to: = ((b_hi & 31) << 1) | (b_lo & 1) | (w_from & 49152)
		if b_hi >= 5:
			w_to &= 49151
		var from: = m.local(4)
		var to: = m.local(4)
		m.set_u16(from, w_from)
		m.set_u16(to, w_to)
		f40cdb0(m.u32(_JL_MOVED) & 4095, from, to)
		cmd_advance()
		return 0
	var src: = _jl_zone(a_lo, a_hi)
	var dst: = _jl_zone(b_lo, b_hi)
	f5bde10(dst, src, 144)
	f5675c0(dst, _JL_MOVED)
	f5bddf0(src, 144)
	m.set_u32(10844144, m.u32(10844144) & ~ (1 << (((a_lo << 4) + a_hi) & 31)))
	m.set_u32(dst + JoeyMem.Z_STATUS, m.u32(dst + JoeyMem.Z_STATUS) & 4294836223)
	if b_hi >= 5:
		m.set_u16(dst + JoeyMem.Z_FLAGS, m.u16(dst + JoeyMem.Z_FLAGS) & 65534)
	f56b360((a_hi << 8) | a_lo, (b_hi << 8) | b_lo)
	cmd_finish()
	return 0





func _c5b9470_5b() -> int:
	var a_lo: = m.u8(JoeyMem.CMD + 2)
	var a_hi: = m.u8(JoeyMem.CMD + 3)
	var b_lo: = m.u8(JoeyMem.CMD + 4)
	var b_hi: = m.u8(JoeyMem.CMD + 5)
	var step: = cmd_step()
	if step == 0:
		var za: = _jl_zone(a_lo, a_hi)
		if (m.u32(za) & 4095) == 0:
			cmd_finish()
			return 0
		var zb: = _jl_zone(b_lo, b_hi)
		if (m.u32(zb) & 4095) == 0:
			cmd_finish()
			return 0
		var tmp: = m.local(144)
		f5bde10(tmp, zb, 144)
		f5bde10(zb, za, 144)
		f5bde10(za, tmp, 144)
		m.set_u32(za + JoeyMem.Z_STATUS, m.u32(za + JoeyMem.Z_STATUS) & 4294836223)
		var status_b: = m.u32(zb + JoeyMem.Z_STATUS) & 4294836223
		m.set_u32(zb + JoeyMem.Z_STATUS, status_b)


		var x: = (status_b & 4294901760) | (a_hi << 8) | a_lo
		var y: = (b_hi << 8) | ((b_lo + 2) & 255)
		var z: = (b_hi << 8) | b_lo
		f56b360(x, y)
		f56b360(z, x)
		f56b360(y, z)
		var entry_b: = m.u32(zb)
		var moved: = m.u32(_JL_MOVED)
		var entry_a: = m.u32(za)
		m.set_u32(za, entry_a & 4294963200)
		var keep_b: = m.u32(zb)
		m.set_u16(JoeyMem.CMD + 6, entry_a & 4095)
		m.set_u32(_JL_MOVED, moved ^ ((entry_b ^ moved) & 4095))
		m.set_u32(zb, keep_b & 4294963200)
	elif step == 1:
		var from: = m.local(4)
		var to: = m.local(4)
		m.set_u16(from, ((((m.u8(_jl_zone(a_lo, a_hi) + JoeyMem.Z_FLAGS) << 8) | a_hi) << 6) | (a_lo & 1)) & 65535)
		m.set_u16(to, ((((m.u8(_jl_zone(b_lo, b_hi) + JoeyMem.Z_FLAGS) << 8) | b_hi) << 6) | (b_lo & 1)) & 65535)
		f40ced0(from, to)
	else:
		if step == 2:
			var za: = _jl_zone(a_lo, a_hi)
			m.set_u32(za, (cmd_c() & 4095) | (m.u32(za) & 4294963200))
			var zb: = _jl_zone(b_lo, b_hi)
			var e: = m.u32(zb)
			m.set_u32(zb, ((e ^ m.u32(_JL_MOVED)) & 4095) ^ e)
		cmd_finish()
		return 0
	cmd_advance()
	return 0




func _c5b9470_5c() -> int:
	f56ab60(cmd_b(), cmd_a(), cmd_c())
	cmd_finish()
	return 0





func _c5b9470_5d() -> int:
	var c: = cmd_c()
	var all: = 1 if (c >> 8) == 0 else 0
	var kind: = c & 255
	if kind >= 1 and kind <= 8 and kind != 3:
		f56abe0(cmd_b(), cmd_a(), all)
	else:
		f56aca0(cmd_b(), cmd_a(), all)
	cmd_finish()
	return 0




func _c5b9470_5e() -> int:
	var at: = _jl_zone(cmd_p(), cmd_a() & 255) + JoeyMem.Z_COUNTER
	if cmd_c() != 0:
		m.set_u16(at, m.u16(at) + cmd_b())
	else:
		m.set_u16(at, cmd_b())
	cmd_finish()
	return 0




func _c5b9470_5f() -> int:
	var at: = _jl_zone(cmd_p(), cmd_a())
	if (m.u32(at) & 4095) != 0:
		var flags: = m.u16(at + JoeyMem.Z_FLAGS)
		m.set_u16(at + JoeyMem.Z_FLAGS, ((cmd_b() & 15) << 2) | (flags & 65475))
	cmd_finish()
	return 0




func _c5b9470_61() -> int:
	return _jl_clear_links()




func _c5b9470_6b() -> int:
	return _jl_clear_links()


func _jl_clear_links() -> int:
	m.set_u16(_jl_zone(cmd_p(), cmd_a()) + JoeyMem.Z_LINKS_N, 0)
	cmd_finish()
	return 0





func _c5b9470_66() -> int:
	var p: = cmd_p()
	var a: = cmd_a()
	var at: = _jl_zone(p, a)
	if (m.u8(JoeyMem.CMD + 4) & 1) != 0:
		m.set_u32(at, m.u32(at) | 16384)
	var status: = m.u32(at + JoeyMem.Z_STATUS)
	if (m.u8(JoeyMem.CMD + 4) & 4) != 0:
		status |= 8
	else:
		status |= 65536
	m.set_u32(at + JoeyMem.Z_STATUS, status)
	f570710(p, a, 1, 0)
	var turn: = m.u8(JoeyMem.TURN)
	if (turn & 14) == 6 and p == (turn & 1):
		var mask_at: = JoeyMem.PLAYER + 16 + (p & 1) * JoeyMem.PLAYER_SIZE
		m.set_u16(mask_at, m.u16(mask_at) & ~ (1 << (a & 31)))
	cmd_finish()
	return 0





func _c5b9470_67() -> int:
	var p: = cmd_p()
	var a: = cmd_a()
	var z: = cmd_c() + a
	var obj: = 0
	if z > 10:
		var battle: = m.u32(JoeyMem.BATTLE) & 65535
		if p == (battle & 1) and a == ((battle >> 8) & 7):
			obj = JoeyMem.DETACHED
		else:
			obj = JoeyMem.DETACHED_EMPTY
	else:
		obj = _jl_zone(p, z)
	m.set_u16(obj + JoeyMem.Z_FLAGS, ((cmd_b() & 1) << 9) | (m.u16(obj + JoeyMem.Z_FLAGS) & 65023))
	cmd_finish()
	return 0




func _c5b9470_6d() -> int:
	var local: = m.local(4)
	m.set_u32(local, (cmd_c() << 16) | cmd_b())
	var at: = _jl_zone(cmd_p(), cmd_a() & 255)
	var idx: = f402460(cmd_b() & 4095)
	m.set_u32(local, (idx & 4095) | (m.u32(local) & 4294963200))
	f5675c0(at, local)
	cmd_finish()
	return 0





func _c5b9470_6e() -> int:
	var p: = cmd_p()
	var a: = cmd_a()
	var b: = cmd_b()
	if cmd_step() != 0:
		cmd_finish()
		return 0
	var entry: = f5700f0(p, a, 0)
	m.set_u32(entry, (m.u32(entry) & 4294443007) | 1048576)
	var at: = _jl_zone(p, a)
	if p == ((m.u32(at) >> 12) & 1) and a < 5:
		var card_id: = f4022e0(m.u16(at) & 4095) & 65535
		if card_id < 1920 or (f4022e0(m.u16(at) & 4095) & 65535) > 1923:
			if b == 0:
				var flag_at: = 10839088 + (p & 1) * JoeyMem.PLAYER_SIZE
				m.set_u32(flag_at, m.u32(flag_at) | 16777216)
	f5675c0(_JL_MOVED, at)
	f56a650(p, a, b)
	var moved: = m.u32(_JL_MOVED)
	var from: = m.local(4)
	var to: = m.local(4)
	m.set_u16(from, ((((m.u8(at + JoeyMem.Z_FLAGS) << 8) | (a & 255)) << 6) | (p & 1)) & 65535)
	m.set_u16(to, (((((1 if b != 0 else 0) + 14) & 31) | 49184) << 1) | ((moved >> 12) & 1))
	f40cdb0(moved & 4095, from, to)
	cmd_advance()
	return 0





func _c5b9470_71() -> int:
	var turn: = m.u8(JoeyMem.TURN)
	if (turn & 16) == 0 or ((m.u8(JoeyMem.MODE) ^ turn) & 1) == 0:
		var n: = m.u16(10837120)
		if n > 1:
			var at: = 10836764 + n * 20
			m.set_u8(at, m.u8(at) | 4)
			if cmd_a() != 0:
				m.set_u16(at, m.u16(at) | 8)
	cmd_finish()
	return 0





func _c5b9470_75() -> int:
	return _jl_hand_to_grave(cmd_c())



func _c5b9470_7e() -> int:
	m.set_u16(JoeyMem.CMD + 6, 32)
	return _jl_hand_to_grave(cmd_c())


func _jl_hand_to_grave(c: int) -> int:
	var p: = cmd_p()
	var a: = cmd_a()
	if cmd_b() == 0:
		return 0
	var step: = cmd_step()
	if step == 0:
		cmd_advance()
		return 0
	if step == 1:
		_jl_send_hand(p, a, 32860)
		return 0
	if step == 2:
		f56d190(p)
		var moved: = m.u32(_JL_MOVED)
		if (c & 32) != 0:
			moved = (moved & 4294443007) | 1048576
			m.set_u32(_JL_MOVED, moved)
		if (c & 1) != 0:
			m.set_u32(_JL_MOVED, moved | 4194304)
		f56c590(_JL_MOVED)
	cmd_finish()
	return 0




func _jl_send_hand(p: int, a: int, to_base: int) -> void :
	var hand: = _jl_hand(p, a)
	f5675c0(_JL_MOVED, hand)
	m.set_u32(hand, m.u32(hand) & 4294963200)
	var moved: = m.u32(_JL_MOVED)
	var from: = m.local(4)
	var to: = m.local(4)
	m.set_u16(from, ((a & 255) << 6) | (p & 1) | 32790)
	m.set_u16(to, ((moved >> 12) & 1) | to_base)
	f40cdb0(moved & 4095, from, to)
	cmd_advance()






func _c5b9470_76() -> int:
	return _jl_hand_to_banish(cmd_c())



func _c5b9470_7f() -> int:
	m.set_u16(JoeyMem.CMD + 6, 32)
	return _jl_hand_to_banish(cmd_c())


func _jl_hand_to_banish(c: int) -> int:
	var p: = cmd_p()
	var a: = cmd_a()
	if cmd_b() == 0:
		return 0
	var step: = cmd_step()
	if step == 0:
		cmd_advance()
		return 0
	if step == 1:
		_jl_send_hand(p, a, 32862)
		return 0
	if step != 2 or f44ba10() != 0:
		return 0
	if cmd_b() != 0:
		f56d190(p)
	var moved: = m.u32(_JL_MOVED)
	if (c & 16) != 0:
		moved = (moved & 4293918719) | 524288
		m.set_u32(_JL_MOVED, moved)
	if (c & 32) != 0:
		moved = (moved & 4294443007) | 1048576
		m.set_u32(_JL_MOVED, moved)
	if (c & 1) != 0:
		m.set_u32(_JL_MOVED, moved | 4194304)
	f56c640(_JL_MOVED, 0)
	cmd_finish()
	return 0




func _c5b9470_77() -> int:
	var local: = _jl_entry_ab()
	f56d010(cmd_p(), local)
	cmd_finish()
	return 0





func _c5b9470_78() -> int:
	var p: = cmd_p()
	var a: = cmd_a()
	var step: = cmd_step()
	if step == 0:
		cmd_advance()
		step = 1
	if step == 1:
		var hand: = _jl_hand(p, a)
		f5675c0(_JL_MOVED, hand)
		m.set_u32(hand, m.u32(hand) & 4294963200)
		var moved: = m.u32(_JL_MOVED)
		var from: = m.local(4)
		var to: = m.local(4)
		m.set_u16(from, ((a & 255) << 6) | (p & 1) | 32790)
		m.set_u16(to, ((1 if cmd_b() == 0 else 0) << 6) | ((moved >> 12) & 1) | 26)
		f40cdb0(moved & 4095, from, to)
		cmd_advance()
		return 0
	if step == 2:
		f56d190(p)
		if cmd_b() != 0:
			f568c00((m.u32(_JL_MOVED) >> 12) & 1, _JL_MOVED)
		else:
			f568ca0((m.u32(_JL_MOVED) >> 12) & 1, _JL_MOVED)
	cmd_finish()
	return 0





func _c5b9470_7c() -> int:
	var p: = cmd_p()
	var q: = ( ~ p) & 1
	var step: = cmd_step()
	if step > 3:
		cmd_finish()
		return 0
	match step:
		0:
			f56cef0(p, _jl_hand(q, cmd_b()))
			_jl_swap_mail(q, cmd_b() & 255, p)
		1:
			f56d010(1 - p, _jl_hand(q, cmd_b()))
		2:
			f56cef0(1 - p, _jl_hand(p, cmd_a()))
			_jl_swap_mail(p & 1, cmd_a() & 255, q)
		3:
			f56d010(p, _jl_hand(p, cmd_a()))
	cmd_advance()
	return 0




func _jl_swap_mail(from_p: int, pos: int, to_p: int) -> void :
	var from: = m.local(4)
	var to: = m.local(4)
	m.set_u16(from, _jl_with_570420(from_p | 22 | (pos << 6)))
	var count: = m.u16(JoeyMem.PLAYER + JoeyMem.P_HAND_N + (to_p & 1) * JoeyMem.PLAYER_SIZE)
	var w: = (to_p & 1) | 22 | ((((count & 1023) + 1023) << 6) & 16320)
	m.set_u16(to, _jl_with_570420(w))
	f40cdb0(1, from, to)




func _c5b9470_7d() -> int:
	var local: = _jl_entry_ab()
	f56cef0(cmd_p(), local)
	cmd_finish()
	return 0





func _c5b9470_82() -> int:
	return _jl_place_found(26, true)



func _c5b9470_83() -> int:
	return _jl_place_found(90, false)


func _jl_place_found(to_base: int, face_up: bool) -> int:
	var p: = cmd_p()
	var idx: = f402460(cmd_a())
	var step: = cmd_step()
	if step == 0:
		cmd_advance()
		return 0
	if step == 1:
		if f56cac0(p, idx, _JL_MOVED) != 0:
			f56c870(p, _JL_MOVED)
			var from: = m.local(4)
			var to: = m.local(4)
			m.set_u16(from, (p & 1) | 32860)
			m.set_u16(to, (p & 1) | to_base)
			f40cdb0(m.u32(_JL_MOVED) & 4095, from, to)
			cmd_advance()
			return 0
		cmd_finish()
		return 0
	f5674a0(_JL_MOVED)
	if face_up:
		f568c00(p, _JL_MOVED)
	else:
		f568ca0(p, _JL_MOVED)
	cmd_finish()
	return 0





func _c5b9470_84() -> int:
	var p: = cmd_p()
	var local: = _jl_entry_ab()
	var step: = cmd_step()
	if step == 0:
		cmd_advance()
		step = 1
	if step == 1:
		f56c870(p, local)
		f5675c0(_JL_MOVED, local)
		var moved: = m.u32(_JL_MOVED)
		var from: = m.local(4)
		var to: = m.local(4)
		m.set_u16(from, (p & 1) | 32860)
		var count: = m.u8(JoeyMem.PLAYER + JoeyMem.P_HAND_N + (p & 1) * JoeyMem.PLAYER_SIZE)
		var w: = ((moved >> 12) & 1) | 22 | (count << 6)
		w = _jl_with_570420(w)
		if (f402740(m.u32(_JL_MOVED) & 4095) & 65535) == 2:
			w = (w & 16385) | 88
		m.set_u16(to, w)
		f40cdb0(m.u32(_JL_MOVED) & 4095, from, to)
		cmd_advance()
		return 0
	f5674a0(local)
	if (f402740(m.u32(_JL_MOVED) & 4095) & 65535) == 2:
		f568d10(p, local)
	else:
		f56cef0(p, local)
	cmd_finish()
	return 0




func _c5b9470_85() -> int:
	var local: = _jl_entry_ab()
	f56c870((m.u32(local) >> 12) & 1, local)
	cmd_finish()
	return 0





func _c5b9470_86() -> int:
	var p: = cmd_p()
	var local: = _jl_entry_ab()
	var step: = cmd_step()
	if step == 0:
		cmd_advance()
		return 0
	if step == 1:
		f56c870(p, local)
		f5675c0(_JL_MOVED, local)
		var from: = m.local(4)
		var to: = m.local(4)
		m.set_u16(from, (p & 1) | 32860)
		m.set_u16(to, (p & 1) | 32862)
		f40cdb0(m.u32(_JL_MOVED) & 4095, from, to)
		cmd_advance()
		return 0
	if step == 2 and f44ba10() == 0:
		f56c640(local, 0)
		cmd_finish()
	return 0





func _c5b9470_87() -> int:
	if cmd_step() != 0:
		return 0
	var p: = cmd_p()
	var counts: = JoeyMem.PLAYER + JoeyMem.P_GRAVE_N + (p & 1) * JoeyMem.PLAYER_SIZE
	var n: = m.u16(counts)
	if (n & 255) == 0:
		cmd_finish()
		return 0
	f5675c0(_JL_MOVED, f5700f0(p, 14, (n & 255) - 1))
	var from: = m.local(4)
	var to: = m.local(4)
	m.set_u16(from, (((((n & 1023) + 1023) << 6) & 16320) | (p & 1) | 28) | 32768)
	var r: = f567ad0(m.u32(_JL_MOVED) & 4095)
	var w: = ((((12 if r != 0 else 13) & 31) << 1) | (p & 1)) & 65535
	m.set_u16(to, w)
	f570790(p, 14, m.u8(counts) - 1)
	f5708d0(w & 1, (w >> 1) & 31, (w >> 6) & 255, _JL_MOVED)
	f40cdb0(m.u32(_JL_MOVED) & 4095, from, to)
	return 0




func _c5b9470_88() -> int:
	f56c590(_jl_entry_ab())
	cmd_finish()
	return 0




func _c5b9470_8a() -> int:
	var local: = _jl_entry_ab()
	f569200(cmd_p(), local)
	cmd_finish()
	return 0





func _c5b9470_8b() -> int:
	var p: = cmd_p()
	var c1: = cmd_c() & 1
	var local: = _jl_entry_ab()
	var step: = cmd_step()
	if step == 0:
		cmd_advance()
		return 0
	if step == 1:
		if f569200(p, local) == 0:
			cmd_finish()
			return 0
		f5675c0(_JL_MOVED, local)
		var from: = m.local(4)
		var to: = m.local(4)
		m.set_u16(from, (p & 1) | 32792)
		m.set_u16(to, (((((1 if c1 != 0 else 0) + 14) & 31) | 49184) << 1) | (p & 1))
		f40cdb0(m.u32(_JL_MOVED) & 4095, from, to)
		cmd_advance()
		return 0
	if f44ba10() != 0:
		return 0
	if c1 != 0:
		f56c640(_JL_MOVED, 0)
	else:
		f56c590(_JL_MOVED)
	cmd_finish()
	return 0





func _c5b9470_8c() -> int:
	var local: = _jl_entry_ab()
	var owner: = (m.u32(local) >> 12) & 1
	var step: = cmd_step()
	if step == 0:
		cmd_advance()
		return 0
	if step == 1:
		f56cd20(owner, local)
		f5675c0(_JL_MOVED, local)
		var from: = m.local(4)
		var to: = m.local(4)
		m.set_u16(from, owner | 32862)
		m.set_u16(to, owner | 32860)
		f40cdb0(m.u32(_JL_MOVED) & 4095, from, to)
		cmd_advance()
		return 0
	f56c590(local)
	cmd_finish()
	return 0
