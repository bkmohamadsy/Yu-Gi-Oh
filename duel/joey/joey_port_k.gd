class_name JoeyPortK
extends JoeyPortJ









const _JK_ENTRY: = 10836144
const _JK_PHASE_FLAGS: = 10844140


func _jk_s() -> int:
	return m.u32(JoeyMem.CMD_STATE)



func _jk_finish(s: int) -> void :
	m.set_u32(JoeyMem.CMD_STATE, s & 4294950911)



func _jk_next(s: int) -> void :
	m.set_u32(JoeyMem.CMD_STATE, s ^ (((s + 1) ^ s) & 127))



func _jk_back(s: int) -> void :
	m.set_u32(JoeyMem.CMD_STATE, s ^ (((s - 1) ^ s) & 127))



func _jk_tick_down() -> int:
	var s: = _jk_s()
	return s ^ ((((s & 4294967168) - 1) ^ s) & 16256)



func _jk_load_ticks(s: int, a: int) -> void :
	var v: = ((a & 127) << 7) | (s & 4294951039)
	if v & 16256 == 0:
		_jk_finish(v)
	else:
		_jk_next(v)


static func _jk_zone(p: int, z: int) -> int:
	return 10837364 + (p & 1) * JoeyMem.PLAYER_SIZE + z * JoeyMem.ZONE_SIZE


func _jk_u16_local(value: int) -> int:
	var at: = m.local(4)
	m.set_u16(at, value & 65535)
	return at



func _jk_entry_local() -> int:
	var at: = m.local(4)
	var x: = (cmd_b() << 16) | cmd_a()
	m.set_u32(at, x)
	var card: = f402460(x & 4095) & 4095
	m.set_u32(at, card | (x & 4294963200))
	return at




func _jk_hand_dest(p: int) -> int:
	var op: = (p & 1) | 22
	var n: = m.u16(JoeyMem.PLAYER + (p & 1) * JoeyMem.PLAYER_SIZE + JoeyMem.P_HAND_N)
	op = ((((n & 1023) + 1023) << 6) & 16320) ^ (op & 32831)
	return _jk_dest_bit15(op & 65535)


func _jk_dest_bit15(op: int) -> int:
	var r: = f570420(op & 1, (op >> 1) & 31, (op >> 6) & 255)
	return ((r << 15) | (op & 32767)) & 65535





func _c5b9470_00() -> int:
	var p: = cmd_p()
	if f481210() != 0:
		return 0
	for s in 2:
		for z in 5:
			var za: = _jk_zone(s, z)
			if m.u8(za + 6) & 2 == 0:
				continue
			var v: = f4022e0(m.u16(za) & 4095) & 65535
			match v:
				742, 579, 15, 428, 730, 1344, 1112, 1334, 1513:
					m.set_u8(za + 7, m.u8(za + 7) | 2)
	for s in 2:
		var any: = f5699c0(1180)
		for z in range(5, 11):
			var za: = _jk_zone(s, z)
			var card: = m.u16(za) & 4095
			if card == 0 or m.u8(za + 6) & 2 != 0:
				continue
			var v: = f4025d0(card) & 65535
			if v == 21 or (v == 22 and (s == p or any == 0)):
				m.set_u8(za + 7, m.u8(za + 7) | 4)
	_jk_finish(_jk_s())
	return 0





func _c5b9470_01() -> int:
	f403ec0(cmd_p())
	for s in 2:
		for z in 12:
			var at: = _jk_zone(s, z) + JoeyMem.Z_STATUS
			m.set_u32(at, m.u32(at) & 65535)
	m.set_u32(_JK_PHASE_FLAGS, m.u32(_JK_PHASE_FLAGS) & 65535)
	for s in 2:
		var pl: = JoeyMem.PLAYER + (s & 1) * JoeyMem.PLAYER_SIZE

		for spec in [[8, JoeyMem.P_HAND], [9, JoeyMem.P_DECK], [11, JoeyMem.P_FUSION], 
				[10, JoeyMem.P_GRAVE], [12, JoeyMem.P_BANISH]]:
			var i: = 0
			while i < m.u8(pl + spec[0]):
				var at: int = pl + spec[1] + i * 4
				m.set_u32(at, m.u32(at) & 4280287231)
				i += 1
	f56aea0()
	_jk_finish(_jk_s())
	return 0



const _JK_FLAG_BITS: = [16, 17, 19, 18, 3, 2, 4]



func _jk_flag_bit() -> int:
	var index: = ((m.u32(JoeyMem.CMD) & 4095) - 21) & 4294967295
	if index <= 6:
		var bit: int = 1 << _JK_FLAG_BITS[index]
		if m.u16(JoeyMem.CMD + 2) != 0:
			m.set_u32(_JK_PHASE_FLAGS, m.u32(_JK_PHASE_FLAGS) | bit)
		else:
			m.set_u32(_JK_PHASE_FLAGS, m.u32(_JK_PHASE_FLAGS) & ~ bit & 4294967295)
	_jk_finish(_jk_s())
	return 0



func _c5b9470_11() -> int:
	return _jk_flag_bit()



func _c5b9470_12() -> int:
	return _jk_flag_bit()



func _c5b9470_13() -> int:
	return _jk_flag_bit()



func _c5b9470_14() -> int:
	return _jk_flag_bit()



func _c5b9470_15() -> int:
	return _jk_flag_bit()



func _c5b9470_16() -> int:
	return _jk_flag_bit()



func _c5b9470_17() -> int:
	return _jk_flag_bit()



func _c5b9470_1c() -> int:
	f5b7c50(0)
	f5b8210(0)
	_jk_finish(_jk_s())
	return 0




func _c5b9470_1e() -> int:
	var p: = cmd_p()
	if m.u32(JoeyMem.MODE) & 384 == 128:
		f413a90(p)
	for z in 5:
		var za: = _jk_zone(p, z)
		if f4022e0(m.u16(za) & 4095) & 65535 == 1336:
			m.set_u8(za + 7, m.u8(za + 7) | 2)
	m.set_u16(JoeyMem.PLAYER + (p & 1) * JoeyMem.PLAYER_SIZE + 16, 0)
	f5a0d60(10837348, p, 0, 1)
	_jk_finish(_jk_s())
	return 0



func _c5b9470_21() -> int:
	f56c180(cmd_p(), cmd_a())
	_jk_finish(_jk_s())
	return 0



func _jk_turn_owned(turn: int) -> bool:
	return turn & 16 == 0 or (m.u8(JoeyMem.MODE) ^ turn) & 1 == 0





func _c5b9470_22() -> int:
	var turn: = m.u8(JoeyMem.TURN)
	var a: = cmd_a()
	if _jk_turn_owned(turn):
		m.set_u16(10837358, 0)
		m.set_u16(10840754, 0)
		if a != 0:
			var card: = f402460(582)

			f56aca0(2816 | (m.u8(JoeyMem.TURN) & 1), card, 1)
			turn = m.u8(JoeyMem.TURN)
		m.set_u16(JoeyMem.PHASE_STEP, m.u16(JoeyMem.PHASE_STEP) & 65280)
		m.set_u16(JoeyMem.TURN, (turn & 255) | 3072)
	m.set_u32(_JK_PHASE_FLAGS, m.u32(_JK_PHASE_FLAGS) & 4294967292)
	_jk_finish(_jk_s())
	return 0




func _c5b9470_23() -> int:
	var cl: = ( ~ m.u8(JoeyMem.CMD + 2)) & 1
	var ax: = (m.u8(JoeyMem.TURN) & 255) | 1536
	var step: = (m.u32(JoeyMem.PHASE_STEP) & 65280) ^ cl
	m.set_u16(JoeyMem.TURN, ax)
	m.set_u16(JoeyMem.PHASE_STEP, step)
	m.set_u32(_JK_PHASE_FLAGS, m.u32(_JK_PHASE_FLAGS) | 1)
	_jk_finish(_jk_s())
	return 0



func _c5b9470_24() -> int:
	f5b7c50(0)
	var turn: = m.u8(JoeyMem.TURN)
	m.set_u16(JoeyMem.PHASE_STEP, m.u16(JoeyMem.PHASE_STEP) & 65280)
	m.set_u16(JoeyMem.TURN, turn | 2304)
	_jk_finish(_jk_s())
	return 0



func _c5b9470_25() -> int:
	m.set_u8(JoeyMem.BATTLE, m.u8(JoeyMem.BATTLE) | 32)
	_jk_finish(_jk_s())
	return 0




func _c5b9470_26() -> int:
	var p: = cmd_p()
	var a: = cmd_a()
	var turn: = m.u8(JoeyMem.TURN)
	if _jk_turn_owned(turn):
		m.set_u16(JoeyMem.PHASE_STEP, m.u16(JoeyMem.PHASE_STEP) & 65280)
		m.set_u16(JoeyMem.TURN, turn | 2816)
	f56c180(p, a)
	m.set_u32(_JK_PHASE_FLAGS, m.u32(_JK_PHASE_FLAGS) & 4294967293)
	_jk_finish(_jk_s())
	return 0




func _c5b9470_2c() -> int:
	var a: = cmd_a()
	f56b1c0(cmd_p() | ((a & 255) << 8), (a >> 8) & 255, cmd_b(), cmd_c())
	_jk_finish(_jk_s())
	return 0





func _c5b9470_39() -> int:
	var s: = _jk_s()
	var p: = cmd_p()
	match s & 127:
		0:
			var s1: = s ^ (((s + 1) ^ s) & 127)
			m.set_u32(JoeyMem.CMD_STATE, s1)
			var pl: = JoeyMem.PLAYER + (p & 1) * JoeyMem.PLAYER_SIZE
			if m.u8(pl + 9) != 0:
				return 0
			m.set_u8(pl + 13, m.u8(pl + 13) | 1)
			_jk_finish(s1)
		1:
			f5675c0(_JK_ENTRY, JoeyMem.PLAYER + (p & 1) * JoeyMem.PLAYER_SIZE + JoeyMem.P_DECK)

			f5691d0(p)
			var info: = _jk_u16_local((p & 1) | 26)
			var op: = _jk_hand_dest(p)
			f40cdb0(m.u32(_JK_ENTRY) & 4095, info, _jk_u16_local(op))
			_jk_next(_jk_s())
		2:
			var b: = (m.u16(JoeyMem.CMD + 4) - 1) & 65535
			m.set_u16(JoeyMem.CMD + 4, b)
			if b == 0:
				_jk_finish(s)
			else:
				_jk_back(s)
		_:
			_jk_finish(s)
	return 0





func _c5b9470_3a() -> int:
	var s: = _jk_s()
	var p: = cmd_p()
	var a: = cmd_a()
	var b: = cmd_b()
	var c: = cmd_c()
	match s & 127:
		0:
			_jk_load_ticks(s, a)
		1:
			if f569010(p, 0, _JK_ENTRY) == 0:
				_jk_finish(_jk_s())
				return 0
			var v: = m.u32(_JK_ENTRY)
			if c != 0:
				v |= 4194304
				m.set_u32(_JK_ENTRY, v)
			var info: = _jk_u16_local((p & 1) | 32794)
			var op: = (((((int(b != 0) + 14) & 31) | 49184) << 1) | ((v >> 12) & 1)) & 65535
			f40cdb0(v & 4095, info, _jk_u16_local(op))
			_jk_next(_jk_s())
		2:
			if b != 0:
				f56c640(_JK_ENTRY, 0)
			else:
				f56c590(_JK_ENTRY)
			var v: = _jk_tick_down()
			if v & 16256 == 0:
				_jk_next(v)
			else:
				_jk_back(v)
		_:
			_jk_finish(s)
	return 0




func _c5b9470_3b() -> int:
	var s: = _jk_s()
	var p: = cmd_p()
	match s & 127:
		0:
			_jk_load_ticks(s, m.u8(JoeyMem.CMD + 2))
		1:
			if f569010(p, 0, _JK_ENTRY) == 0:
				_jk_finish(_jk_s())
				return 0
			var info: = _jk_u16_local((p & 1) | 32794)
			var op: = _jk_u16_local((p & 1) | 32862)
			f40cdb0(m.u32(_JK_ENTRY) & 4095, info, op)
			_jk_next(_jk_s())
		2:
			if f44ba10() != 0:
				return 0
			f56c640(_JK_ENTRY, 0)
			var v: = _jk_tick_down()
			if v & 16256 == 0:
				_jk_finish(v)
			else:
				_jk_back(v)
	return 0




func _c5b9470_3c() -> int:
	var p: = cmd_p()
	var x: = _jk_entry_local()
	var s: = _jk_s()
	match s & 127:
		0:
			_jk_next(s)
		1:
			if f5690d0((m.u32(x) >> 12) & 1, x) == 0:
				_jk_finish(_jk_s())
				return 0
			f56cef0(p, x)
			var info: = _jk_u16_local((p & 1) | 26)
			var op: = _jk_hand_dest(p)
			f40cdb0(m.u32(x) & 4095, info, _jk_u16_local(op))
			_jk_next(_jk_s())
		_:
			_jk_finish(s)
	return 0




func _c5b9470_3d() -> int:
	var p: = cmd_p()
	var x: = _jk_entry_local()
	f5690d0(p, x)
	_jk_finish(_jk_s())
	return 0




func _c5b9470_3e() -> int:
	var p: = cmd_p()
	var c: = cmd_c()
	var x: = _jk_entry_local()
	var s: = _jk_s()
	match s & 127:
		0:
			_jk_next(s)
		1:
			if f5690d0(p, x) == 0:
				_jk_finish(_jk_s())
				return 0
			f5675c0(_JK_ENTRY, x)
			var bit: = p & 1
			var info: = _jk_u16_local(bit | 32794)
			var base: = (c / 5) * 5 if c < 10 else c
			var op: = (((((c % 5) & 255) | 65024) << 5 | (base & 31)) << 1 | bit) & 65535
			f40cdb0(m.u32(_JK_ENTRY) & 4095, info, _jk_u16_local(op))
			_jk_next(_jk_s())
		_:
			f568610(p, c, _JK_ENTRY, 0, 1)
			_jk_finish(_jk_s())
	return 0





func _jk_deck_out() -> int:
	var c1: = m.u8(JoeyMem.CMD + 6) & 1
	var p: = cmd_p()
	var x: = _jk_entry_local()
	var s: = _jk_s()
	match s & 127:
		0:
			_jk_next(s)
		1:
			if f5690d0(p, x) == 0:
				_jk_finish(_jk_s())
				return 0
			f5675c0(_JK_ENTRY, x)
			var bit: = p & 1
			var info: = _jk_u16_local(bit | 32794)
			var op: = (((((int(c1 != 0) + 14) & 31) | 49184) << 1) | bit) & 65535
			f40cdb0(m.u32(_JK_ENTRY) & 4095, info, _jk_u16_local(op))
			_jk_next(_jk_s())
		_:
			if f44ba10() != 0:
				return 0
			if c1 != 0:
				f56c640(_JK_ENTRY, 0)
			else:
				f56c590(_JK_ENTRY)
			_jk_finish(_jk_s())
	return 0




func _c5b9470_3f() -> int:
	return _jk_deck_out()




func _c5b9470_40() -> int:
	m.set_u16(JoeyMem.CMD + 6, 1)
	return _jk_deck_out()




func _c5b9470_41() -> int:
	var p: = cmd_p()
	var x: = _jk_entry_local()
	f568c00((m.u32(x) >> 12) & 1, x)
	f408b20(p)
	_jk_finish(_jk_s())
	return 0




func _c5b9470_42() -> int:
	var x: = _jk_entry_local()
	f568ca0((m.u32(x) >> 12) & 1, x)
	_jk_finish(_jk_s())
	return 0




func _c5b9470_43() -> int:
	var p: = cmd_p()
	var a: = cmd_a()
	var v: = f5687d0(cmd_b()) & 4294967295
	var loc: = (v >> 8) & 255
	if loc == a:
		var at: = f5700f0(v & 255, loc, v >> 16)
		var x: = m.local(4)
		m.set_u32(x, m.u32(at))
		f5690d0(p, x)
		f568c00(p, x)
		f408b20(p)
	_jk_finish(_jk_s())
	return 0




func _c5b9470_4e() -> int:
	var za: = _jk_zone(cmd_p(), cmd_a())
	m.set_u32(za, m.u32(za) & 4294963200)
	_jk_finish(_jk_s())
	return 0




func _c5b9470_51() -> int:
	var s: = _jk_s()
	var p: = cmd_p()
	var a: = cmd_a()
	var b: = cmd_b()
	match s & 127:
		0:
			var za: = _jk_zone(p, a)
			if m.u32(za) & 4095 == 0:
				_jk_finish(_jk_s())
				return 0
			if b == 17:
				var e: = f5700f0(p, a, 0)
				m.set_u32(e, (m.u32(e) & 4294443007) | 1048576)
			elif b == 18:
				var e: = f5700f0(p, a, 0)
				m.set_u32(e, (m.u32(e) & 4293918719) | 524288)
			f5675c0(_JK_ENTRY, za)
			f56a600(p, a)
			var entry: = m.u32(_JK_ENTRY)
			var op: = _jk_u16_local(((entry >> 12) & 1) | 32862)
			var info: = _jk_u16_local(((a & 255) << 6) | (p & 1))
			f40cdb0(entry & 4095, info, op)
			_jk_next(_jk_s())
		1:
			if f44ba10() == 0:
				_jk_finish(_jk_s())
	return 0




func _c5b9470_53() -> int:
	var x: = _jk_entry_local()
	if m.u32(x) & 4095 != 0:
		f56c590(x)
	_jk_finish(_jk_s())
	return 0




func _c5b9470_54() -> int:
	var x: = _jk_entry_local()
	if m.u32(x) & 4095 != 0:
		f56c640(x, 0)
	_jk_finish(_jk_s())
	return 0



func _jk_zone_info(p: int, a: int) -> int:
	var flags: = m.u8(_jk_zone(p, a) + 6)
	return ((((flags << 8) | (a & 255)) << 6) | (p & 1)) & 65535



func _jk_zone_step0(s: int, p: int, a: int) -> void :
	if m.u32(_jk_zone(p, a)) & 4095 == 0:
		_jk_finish(s)
	else:
		_jk_next(s)




func _c5b9470_57() -> int:
	var s: = _jk_s()
	var p: = cmd_p()
	var a: = cmd_a()
	match s & 127:
		0:
			_jk_zone_step0(s, p, a)
		1:
			f5675c0(_JK_ENTRY, _jk_zone(p, a))
			f5674b0(p, a)
			if not is_token(m.u32(_JK_ENTRY) & 4095):
				var entry: = m.u32(_JK_ENTRY)
				var info: = _jk_u16_local(_jk_zone_info(p, a))
				var op: = (entry >> 12) & 1
				var r: = f567ad0(entry & 4095)
				op = (op & 65473) | ((((int(r != 0) + 11) & 31) << 1))
				var n: int
				if f567ad0(m.u32(_JK_ENTRY) & 4095) != 0:
					n = 1
				else:
					n = m.u8(JoeyMem.PLAYER + ((m.u32(_JK_ENTRY) >> 12) & 1) * JoeyMem.PLAYER_SIZE + JoeyMem.P_HAND_N)
				op = (((n & 255) << 6) | (op & 32831)) & 65535
				op = _jk_dest_bit15(op)
				f40cdb0(m.u32(_JK_ENTRY) & 4095, info, _jk_u16_local(op))
			_jk_next(_jk_s())
		_:
			f56a680(p, a)
			_jk_finish(_jk_s())
	return 0




func _c5b9470_58() -> int:
	var s: = _jk_s()
	var p: = cmd_p()
	var a: = cmd_a()
	match s & 127:
		0:
			_jk_zone_step0(s, p, a)
		1:
			f5675c0(_JK_ENTRY, _jk_zone(p, a))
			if not is_token(m.u32(_JK_ENTRY) & 4095):
				var entry: = m.u32(_JK_ENTRY)
				var info: = _jk_u16_local(_jk_zone_info(p, a))
				var op: = (entry >> 12) & 1
				var r: = f567ad0(entry & 4095)
				op = (op & 65473) | ((((12 if r != 0 else 13) & 31) << 1))
				var r2: = f567ad0(m.u32(_JK_ENTRY) & 4095)
				op = ((int(r2 != 0) << 6) | (op & 63)) & 65535
				f40cdb0(m.u32(_JK_ENTRY) & 4095, info, _jk_u16_local(op))
			_jk_next(_jk_s())
		_:
			f5674b0(p, a)
			f56a700(p, a)
			_jk_finish(_jk_s())
	return 0
