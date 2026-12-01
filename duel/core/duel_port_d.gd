class_name DuelPortD
extends DuelPortC





const _D_MV: = DuelMem.MOVING_CARD
const _D_CS: = DuelMem.CMD_STATE





func _d_prev_step() -> void :
	var s: = m.u32(_D_CS)
	m.set_u32(_D_CS, s ^ (((s - 1) ^ s) & 127))




func _d_entry(lo: int, hi: int) -> int:
	var v: = ((hi & 65535) << 16) | (lo & 65535)
	v = v ^ ((f401ad0(lo & 4095) ^ v) & 4095)
	var t: = m.local(4)
	m.set_u32(t, v)
	return t



func _d_expect_found(found: int, card_id: int, what: String) -> void :
	if found == 0:
		mismatches.append("cmd %d op 0x%02x: no esta la carta %d en %s" % [
			executed, cmd_op() & 4095, card_id & 4095, what])



func _d_move(index: int, src: int, dst: int, grave_inserted: bool = false) -> void :
	present("move", {"index": index & 4095, "card": f401a70(index & 4095), 
		"from": src & 65535, "to": dst & 65535, "grave_inserted": grave_inserted})





func f548c00() -> int:
	f543ee0(cmd_b(), cmd_a(), cmd_c())
	finish()
	return 0



func f548c40() -> int:
	var at: = DuelMem.zone(cmd_player(), cmd_a() & 255) + 142
	m.set_u16(at, (m.u16(at) & 2047) | (cmd_b() << 11))
	finish()
	return 0



func f548c90() -> int:
	var at: = DuelMem.zone(cmd_player(), cmd_a())
	var v: = m.u32(at)
	m.set_u32(at, v ^ (((cmd_b() << 22) ^ v) & 4194304))
	finish()
	return 0



func f548ce0() -> int:
	var zone: = DuelMem.zone(cmd_player(), cmd_a())
	if (m.u32(zone) & 4095) != 0:
		var v: = m.u8(zone + 6)
		m.set_u8(zone + 6, v ^ ((((cmd_b() & 255) * 4) ^ v) & 60))
	finish()
	return 0



func f548d40() -> int:
	var zone: = DuelMem.zone(cmd_player(), cmd_a())
	if (m.u32(zone) & 4095) != 0:
		m.set_u8(zone + 6, m.u8(zone + 6) & 195)
		m.set_u16(zone + 142, (m.u16(zone + 142) & 2047) | (cmd_b() << 11))
	finish()
	return 0



func f548db0() -> int:
	m.set_u16(DuelMem.zone(cmd_player(), cmd_a()) + 136, 0)
	finish()
	return 0



func f548df0() -> int:
	var p: = cmd_player()
	var src: = DuelMem.zone(p, cmd_a())
	var dst: = DuelMem.zone(p, cmd_b())
	m.copy(dst + 8, src + 8, 64)
	m.copy(dst + 72, src + 72, 64)
	m.set_u16(dst + 136, m.u16(src + 136))
	m.set_u16(src + 136, 0)
	finish()
	return 0



func f4039b0() -> int:
	if rules_game == "yugi": finish()
	else: return _unported(4209072)
	return 0



func f548fd0() -> int:
	var p: = cmd_player()
	var s: = step()
	if s == 0:
		next_step()
		return 0
	if s == 1:
		if cmd_a() == 0:
			finish()
			return 0
		if f542790(p, 0, _D_MV) == 0:
			finish()
			return 0
		_d_move(m.u32(_D_MV), p | 32794, p | 32828)
	elif s == 2:
		f544300(_D_MV)
		m.set_u16(10571554, cmd_a() - 1)
		if cmd_a() != 0:
			_d_prev_step()
			return 0
	else:
		finish()
		return 0
	next_step()
	return 0




func f5490e0() -> int:
	var p: = cmd_player()
	var s: = step()
	if s == 0:
		var st: = m.u32(_D_CS)
		st = st ^ (((cmd_a() << 7) ^ st) & 16256)
		if (st & 16256) != 0:
			m.set_u32(_D_CS, st ^ (((st + 1) ^ st) & 127))
		else:
			m.set_u32(_D_CS, st & 4026531839)
		return 0
	if s == 1:
		if f542790(p, 0, _D_MV) != 0:
			_d_move(m.u32(_D_MV), p | 32794, p | 32830)
			next_step()
			return 0
	else:
		if s != 2:
			return 0
		if anim_busy():
			return 0
		f5443a0(_D_MV)
		var st: = m.u32(_D_CS)
		st = st ^ (((((st >> 7) - 1) * 128) ^ st) & 16256)
		m.set_u32(_D_CS, st)
		if (st & 16256) != 0:
			_d_prev_step()
			return 0
	finish()
	return 0




func f549220() -> int:
	var p: = cmd_player()
	var e: = _d_entry(cmd_a(), cmd_b())
	var s: = step()
	if s == 0:
		next_step()
		return 0
	if s != 1:
		finish()
		return 0
	var owner: = (m.u32(e) >> 12) & 1
	var found: = f542810(owner, e)
	_d_expect_found(found, cmd_a(), "el mazo")
	if found == 0:
		finish()
		return 0
	f544c50(p, e)
	_d_move(m.u32(e), p | 26, ((((m.u8(10557766 + p * PS) - 1) & 511) << 5) | p | 22))
	next_step()
	return 0



func f549370() -> int:
	var p: = cmd_player()
	var e: = _d_entry(cmd_a(), cmd_b())
	_d_expect_found(f542810(p, e), cmd_a(), "el mazo")
	present("deck_top", {"p": p})
	finish()
	return 0



func f5493e0() -> int:
	var p: = cmd_player()
	var z: = cmd_c()
	var e: = _d_entry(cmd_a(), cmd_b())
	var s: = step()
	if s == 0:
		next_step()
		return 0
	if s == 1:
		var found: = f542810(p, e)
		_d_expect_found(found, cmd_a(), "el mazo")
		if found != 0:
			f541cb0(_D_MV, e)
			var zz: = z
			if z < 10:
				zz = (z / 5) * 5
			_d_move(m.u32(_D_MV), p | 32794, (((((z % 5) | 64512) << 4) | (zz & 15)) << 1) | p)
			next_step()
			return 0
	else:
		f5422b0(p, z, _D_MV, 0, 1)
	finish()
	return 0



func f549550() -> int:
	var p: = cmd_player()
	var e: = _d_entry(cmd_a(), cmd_b())
	var s: = step()
	if s == 0:
		next_step()
		return 0
	if s == 1:
		var found: = f542810(p, e)
		_d_expect_found(found, cmd_a(), "el mazo")
		if found != 0:
			f541cb0(_D_MV, e)
			_d_move(m.u32(_D_MV), p | 32794, p | 32828)
			next_step()
			return 0
	else:
		f544300(_D_MV)
	finish()
	return 0



func f549660() -> int:
	var p: = cmd_player()
	var e: = _d_entry(cmd_a(), cmd_b())
	var s: = step()
	if s == 0:
		next_step()
	elif s == 1:
		var found: = f542810(p, e)
		_d_expect_found(found, cmd_a(), "el mazo")
		if found != 0:
			f541cb0(_D_MV, e)
			_d_move(m.u32(_D_MV), p | 32794, p | 32830)
			next_step()
			return 0
		finish()
	elif s == 2:
		if not anim_busy():
			f5443a0(_D_MV)
			finish()
	return 0



func f549780() -> int:
	var p: = cmd_player()
	var e: = _d_entry(cmd_a(), cmd_b())
	var s: = step()
	if s == 0:
		next_step()
		return 0
	if s == 1:
		var found: = f542990(p, e)
		_d_expect_found(found, cmd_a(), "el mazo de fusion")
		if found != 0:
			f541cb0(_D_MV, e)
			_d_move(m.u32(_D_MV), p | 32792, p | 32828)
			next_step()
			return 0
	else:
		f544300(_D_MV)
	finish()
	return 0



func f549890() -> int:
	var p: = cmd_player()
	var e: = _d_entry(cmd_a(), cmd_b())
	f542520((m.u32(e) >> 12) & 1, e)
	present("deck_top", {"p": p})
	finish()
	return 0



func f549900() -> int:
	var e: = _d_entry(cmd_a(), cmd_b())
	f5425a0((m.u32(e) >> 12) & 1, e)
	finish()
	return 0



func f549960() -> int:
	var at: = 10557780 + cmd_player() * PS
	var v: = m.u16(at)
	m.set_u16(at, v ^ (((cmd_a() << 12) ^ v) & 28672))
	finish()
	return 0



func f5499a0() -> int:
	var e: = _d_entry(cmd_a(), cmd_b())
	_d_expect_found(f542990(cmd_player(), e), cmd_a(), "el mazo de fusion")
	finish()
	return 0






func f549a00() -> int:
	var p: = cmd_player()
	var e: = _d_entry(cmd_a(), cmd_b())
	var s: = step()
	if s == 0:
		next_step()
	elif s != 1:
		f541bd0(e)
		if f541950(m.u32(_D_MV) & 4095) == 2:
			f5425e0(p, e)
		else:
			f544c50(p, e)
		finish()
		return 0
	_d_expect_found(f5447d0(p, e), cmd_a(), "el cementerio")
	f541cb0(_D_MV, e)
	_d_move(m.u32(_D_MV), p | 32828, (m.u8(10557766 + p * PS) << 5) | 22
		| ((m.u32(_D_MV) >> 12) & 1))
	next_step()
	return 0



func f549bc0() -> int:
	var p: = cmd_player()
	var ix: = f401ad0(cmd_a())
	var s: = step()
	if s == 0:
		next_step()
		return 0
	if s == 1:
		var found: = f544950(p, ix, _D_MV)
		_d_expect_found(found, cmd_a(), "el cementerio")
		if found != 0:
			f5447d0(p, _D_MV)
			_d_move(m.u32(_D_MV), p | 32828, p | 26)
			next_step()
			return 0
	else:
		f541bd0(_D_MV)
		f542520(p, _D_MV)
	finish()
	return 0



func f549ca0() -> int:
	var p: = cmd_player()
	var ix: = f401ad0(cmd_a())
	var s: = step()
	if s == 0:
		next_step()
		return 0
	if s == 1:
		var found: = f544950(p, ix, _D_MV)
		_d_expect_found(found, cmd_a(), "el cementerio")
		if found != 0:
			f5447d0(p, _D_MV)
			_d_move(m.u32(_D_MV), p | 32828, p | 26)
			next_step()
			return 0
	else:
		f541bd0(_D_MV)
		f5425a0(p, _D_MV)
	finish()
	return 0



func f549d80() -> int:
	var p: = cmd_player()
	var e: = _d_entry(cmd_a(), cmd_b())
	var s: = step()
	if s == 0:
		next_step()
	elif s == 1:
		_d_expect_found(f5447d0(p, e), cmd_a(), "el cementerio")
		f541cb0(_D_MV, e)
		_d_move(m.u32(_D_MV), p | 32828, p | 32830)
		next_step()
	elif s == 2:
		if not anim_busy():
			f5443a0(e)
			finish()
	return 0



func f549ea0() -> int:
	var e: = _d_entry(cmd_a(), cmd_b())
	_d_expect_found(f5447d0((m.u32(e) >> 12) & 1, e), cmd_a(), "el cementerio")
	finish()
	return 0




func f549f00() -> int:
	var p: = cmd_player()
	var s: = step()
	if s == 0:
		next_step()
		return 0
	if s == 2:
		f541bd0(_D_MV)
		if f541950(m.u32(_D_MV) & 4095) == 2:
			f5425e0(p, _D_MV)
		else:
			f542520(p, _D_MV)
		m.set_u32(_D_CS, (m.u32(_D_CS) & 4294967169) | 1)
		return 0
	if s != 1:
		finish()
		return 0
	var n: = m.u16(10557768 + (p & 1) * PS)
	if (n & 255) != 0:
		f544740(p, (n & 255) - 1, _D_MV)
		var dst: = (((0 if f541950(m.u32(_D_MV) & 4095) == 2 else 1) + 12) << 1) | (p & 1)
		_d_move(m.u32(_D_MV), (p & 1) | 32828, dst)
		next_step()
		return 0
	m.set_u32(_D_CS, (m.u32(_D_CS) & 4294967178) | 10)
	return 0



func f54a070() -> int:
	var p: = cmd_player()
	var other: = 1 - p
	var ix: = f401ad0(cmd_a())
	var s: = step()
	if s == 0:
		next_step()
		return 0
	if s != 1:
		m.set_u32(_D_MV, m.u32(_D_MV) | 262144)
		f544c50(p, _D_MV)
		finish()
		return 0
	_d_expect_found(f544950(other, ix, _D_MV), cmd_a(), "el cementerio del rival")
	f544830(other, ix)
	_d_move(m.u32(_D_MV), (other & 1) | 32828, (m.u8(10557766 + p * PS) << 5) | (p & 1) | 22)
	next_step()
	return 0



func f54a1c0() -> int:
	var owner: = (cmd_a() & 4096) >> 12
	var e: = _d_entry(cmd_a(), cmd_b())
	var s: = step()
	if s == 0:
		next_step()
		return 0
	if s != 1:
		f544300(e)
		finish()
		return 0
	f544b20(owner, e)
	f541cb0(_D_MV, e)
	_d_move(m.u32(_D_MV), owner | 32830, owner | 32828)
	next_step()
	return 0



func f54a2c0() -> int:
	f544300(_d_entry(cmd_a(), cmd_b()))
	finish()
	return 0



func f54a310() -> int:
	var at: = 10560056 + cmd_player() * PS + cmd_a() * 4
	m.set_u32(at, m.u32(at) & 4278190079)
	finish()
	return 0




func f54a350() -> int:
	var p: = cmd_player()
	var s: = step()
	if s == 0:
		next_step()
		return 0
	if s != 1:
		f5423a0(1 - p, ((m.u32(_D_CS) >> 7) & 127) - 5, _D_MV, 1)
		var o: = (1 - p) & 255
		f543e20(((((m.u32(_D_MV) >> 25) & 7) << 8) | o) & 65535, 
			((((m.u32(_D_CS) >> 7) & 127) << 8) | o) & 65535, 10)
		finish()
		return 0
	f544740(p, cmd_a(), _D_MV)
	m.set_u32(_D_MV, m.u32(_D_MV) & 4278190079)
	var r: = f543570(1 - p)
	var st: = m.u32(_D_CS)
	m.set_u32(_D_CS, st ^ (((r << 7) ^ st) & 16256))
	_d_move(m.u32(_D_MV), (p & 1) | 32828, 
		((((m.u32(_D_CS) >> 7) & 127) << 5) | ((255 - p) & 1) | 32778))
	next_step()
	return 0



func f54a4a0() -> int:
	var at: = 10560056 + cmd_player() * PS + cmd_a() * 4
	m.set_u32(at, m.u32(at) & 4026531839)
	finish()
	return 0



func f54a4e0() -> int:
	var p: = cmd_player()
	var q: = p * PS
	var v: = (cmd_b() << 16) | cmd_a()
	v = v ^ ((f401ad0(cmd_a() & 4095) ^ v) & 4095)
	if m.u8(10557768 + q) != 0:
		var i: = 0
		while m.u32(10560056 + q + i * 4) != v:
			i += 1
			if m.u8(10557768 + q) <= i:
				_d_expect_found(0, cmd_a(), "el cementerio")
				finish()
				return 0
		var at: = 10560056 + q + i * 4
		m.set_u32(at, m.u32(at) | 8388608)
	else:
		_d_expect_found(0, cmd_a(), "el cementerio")
	finish()
	return 0






func f54a590() -> int:
	var p: = cmd_player()
	var a: = cmd_a()
	var c: = cmd_c()
	if cmd_b() == 0:
		return 0
	var s: = step()
	if s == 0:
		next_step()
		return 0
	if s == 1:
		var slot: = 10559416 + (p & 1) * PS + a * 4
		f541cb0(_D_MV, slot)
		m.set_u32(slot, m.u32(slot) & 4294963200)
		_d_move(m.u32(_D_MV), ((a & 511) << 5) | (p & 1) | 32790, 
			((m.u32(_D_MV) >> 12) & 1) | 32828)
		next_step()
		return 0
	if s == 2:
		f544e00(p)
		var mv: = m.u32(_D_MV)
		m.set_u32(_D_MV, mv ^ (((c << 20) ^ mv) & 1048576))
		f544300(_D_MV)
	finish()
	return 0




func f54a6c0() -> int:
	var p: = cmd_player()
	var a: = cmd_a()
	var c: = cmd_c()
	if cmd_b() == 0:
		return 0
	var s: = step()
	if s == 0:
		next_step()
	elif s == 1:
		var slot: = 10559416 + (p & 1) * PS + a * 4
		f541cb0(_D_MV, slot)
		m.set_u32(slot, m.u32(slot) & 4294963200)
		_d_move(m.u32(_D_MV), ((a & 511) << 5) | (p & 1) | 32790, 
			((m.u32(_D_MV) >> 12) & 1) | 32830)
		next_step()
	elif s == 2:
		if not anim_busy():
			if cmd_b() != 0:
				f544e00(p)
			var mv: = m.u32(_D_MV)
			m.set_u32(_D_MV, mv ^ (((c << 20) ^ mv) & 1048576))
			f5443a0(_D_MV)
			finish()
	return 0




func f54a810() -> int:
	var p: = cmd_player()
	var a: = cmd_a()
	var s: = step()
	if s == 0:
		next_step()
	elif s != 1:
		if s == 2:
			f544e00(p)
			var owner: = (m.u32(_D_MV) >> 12) & 1
			if cmd_b() != 0:
				f542520(owner, _D_MV)
				finish()
				return 0
			f5425a0(owner, _D_MV)
		finish()
		return 0
	var slot: = 10559416 + (p & 1) * PS + a * 4
	f541cb0(_D_MV, slot)
	m.set_u32(slot, m.u32(slot) & 4294963200)
	_d_move(m.u32(_D_MV), ((a & 511) << 5) | p | 32790, 
		((1 if cmd_b() == 0 else 0) << 5) | ((m.u32(_D_MV) >> 12) & 1) | 26)
	next_step()
	return 0



func f54a960() -> int:
	var e: = _d_entry(cmd_a(), cmd_b())
	_d_expect_found(f544d10(cmd_player(), e), cmd_a(), "la mano")
	finish()
	return 0



func f54a9c0() -> int:
	f544e00(cmd_player())
	finish()
	return 0



func f54a9f0() -> int:
	f544c50(cmd_player(), _d_entry(cmd_a(), cmd_b()))
	finish()
	return 0



func f54aa50() -> int:
	var p: = cmd_player()
	var a: = cmd_a()
	var s: = step()
	if s == 0:
		next_step()
		return 0
	if s != 1:
		if s == 2:
			if cmd_b() != 0:
				f544e00(p)
			f544610(_D_MV)
		finish()
		return 0
	var slot: = 10559416 + p * PS + a * 4
	f541cb0(_D_MV, slot)
	m.set_u32(slot, m.u32(slot) & 4294963200)
	_d_move(m.u32(_D_MV), ((a & 511) << 5) | p | 32790, ((m.u32(_D_MV) >> 12) & 1) | 62)
	next_step()
	return 0



func f54ab60() -> int:
	var p: = cmd_player()
	var a: = cmd_a()
	var s: = step()
	if s == 0:
		next_step()
		return 0
	if s != 1:
		if s == 2:
			f544c50(p, 10560696 + p * PS + a * 4)
			f544a80(p, a)
		finish()
		return 0
	_d_move(1, p | 30, (m.u8(10557766 + p * PS) << 5) | p | 22)
	next_step()
	return 0




func f54ac50() -> int:
	var p: = cmd_player()
	var o: = ( - p - 1) & 1
	match step():
		0:
			f544c50(p, 10559416 + o * PS + cmd_b() * 4)
			_d_move(1, ((cmd_b() & 511) << 5) | o | 22, 
				(((m.u8(10557766 + p * PS) - 1) & 511) << 5) | p | 22)
			next_step()
		1:
			f544d10(1 - p, 10559416 + o * PS + cmd_b() * 4)
			next_step()
		2:
			f544c50(1 - p, 10559416 + p * PS + cmd_a() * 4)
			_d_move(1, ((cmd_a() & 511) << 5) | p | 22, 
				(((m.u8(10557766 + o * PS) - 1) & 511) << 5) | o | 22)
			next_step()
		3:
			f544d10(p, 10559416 + p * PS + cmd_a() * 4)
			next_step()
		_:
			finish()
	return 0



func f54af20() -> int:
	m.set_u16(10571558, 1)
	f54a590()
	return 0



func f54af30() -> int:
	m.set_u16(10571558, 1)
	f54a6c0()
	return 0






func f54af40() -> int:
	if ((m.u8(10576257) & 1) == 0 or (m.u8(10564594) & 1) == 0) and m.u16(10575808) > 1:
		var at: = 10575452 + m.u16(10575808) * 20
		m.set_u8(at, m.u8(at) | 4)
		if cmd_a() != 0:
			m.set_u16(at, m.u16(at) | 8)
	finish()
	return 0



func f54afa0() -> int:
	var b: = cmd_b() & 255
	var a: = cmd_a()
	var p: = cmd_player()
	var zone: = DuelMem.zone(p, a)
	if (b & 1) != 0:
		m.set_u32(zone, m.u32(zone) | 16384)
	if (b & 2) != 0:
		m.set_u32(zone, m.u32(zone) | 32768)
	if (b & 4) != 0:
		m.set_u32(zone, m.u32(zone) | 65536)
	if (b & 8) != 0:
		m.set_u32(zone, m.u32(zone) | 131072)
	if (b & 16) != 0:
		m.set_u8(zone + 7, m.u8(zone + 7) | 32)
	if (b & 32) != 0:
		m.set_u8(zone + 7, m.u8(zone + 7) | 64)
	if (m.u8(10564594) & 14) == 6 and p == (m.u8(10564594) & 1):
		var at: = 10557786 + p * PS
		m.set_u16(at, m.u16(at) & ~ (1 << (a & 31)))
	finish()
	return 0



func f54b050() -> int:
	var b: = cmd_b() & 255
	var zone: = DuelMem.zone(cmd_player(), cmd_a())
	if step() != 0:
		if (b & 1) != 0:
			m.set_u32(zone, m.u32(zone) & 4294950911)
		if (b & 2) != 0:
			m.set_u32(zone, m.u32(zone) & 4294934527)
		if (b & 4) != 0:
			m.set_u32(zone, m.u32(zone) & 4294901759)
		if (b & 8) != 0:
			m.set_u32(zone, m.u32(zone) & 4294836223)
		if (b & 16) != 0:
			m.set_u8(zone + 7, m.u8(zone + 7) & 223)
		if (b & 32) != 0:
			m.set_u8(zone + 7, m.u8(zone + 7) & 191)
		finish()
		return 0
	next_step()
	return 0



func f54b0f0() -> int:
	var at: = DuelMem.zone(cmd_player(), cmd_a()) + 6
	var v: = m.u16(at)
	m.set_u16(at, v ^ (((cmd_b() << 12) ^ v) & 4096))
	finish()
	return 0



func f54b140() -> int:
	var p: = cmd_player()
	var a: = cmd_a()
	var zone: = DuelMem.zone(p, a)
	var s: = step()
	if s == 0:
		next_step()
		return 0
	if s != 1:
		f542520(p - 1, _D_MV)
		m.set_u32(zone, m.u32(zone) & 4294963200)
		finish()
		return 0
	f541cb0(_D_MV, zone)
	var src: = ((((m.u16(zone + 6) << 9) & 65535) | (a & 511)) << 5) | p
	var index: = m.u32(_D_MV) & 4095
	m.set_u32(_D_MV, m.u32(_D_MV) | 131072)
	_d_move(index, src, ((p - 1) & 1) | 32794)
	next_step()
	return 0



func f54b270() -> int:
	var at: = DuelMem.zone(cmd_player(), cmd_a()) + 142
	m.set_u8(at, m.u8(at) | 16)
	finish()
	return 0



func f54b2b0() -> int:
	var at: = DuelMem.zone(cmd_player(), cmd_a()) + 142
	var v: = m.u16(at)
	m.set_u16(at, v ^ (((cmd_b() << 2) ^ v) & 4))
	finish()
	return 0



func f54b300() -> int:
	var at: = DuelMem.zone(cmd_player(), cmd_a()) + 142
	var v: = m.u16(at)
	m.set_u16(at, v ^ (((cmd_b() << 3) ^ v) & 8))
	finish()
	return 0



func f54b350() -> int:
	var at: = DuelMem.zone(cmd_player(), cmd_a()) + 6
	var v: = m.u16(at)
	m.set_u16(at, v ^ (((cmd_b() << 9) ^ v) & 512))
	finish()
	return 0



func f54b3a0() -> int:
	var a: = cmd_a()
	var at: = DuelMem.zone(a & 1, a >> 8) + 142
	var v: = m.u16(at)
	m.set_u16(at, v ^ (((cmd_b() << 1) ^ v) & 2))
	finish()
	return 0



func f54b3e0() -> int:
	var e: = _d_entry(cmd_b(), cmd_c())
	f541cb0(DuelMem.zone(cmd_player(), cmd_a() & 255), e)
	finish()
	return 0



func f54b460() -> int:
	var p: = cmd_player()
	if step() != 0:
		finish()
		return 0
	var src: = DuelMem.zone(p, cmd_a())
	var dst: = DuelMem.zone(p, cmd_b())
	m.copy(dst, src, 148)
	m.set_u16(dst + 6, (m.u16(dst + 6) & 65533) | 1)
	m.set_u32(src, m.u32(src) & 4294963200)
	next_step()
	return 0




func f54b500() -> int:
	var p: = cmd_player()
	var a: = cmd_a()
	var face: = (a >> 8) & 1
	var e: = _d_entry(cmd_b(), cmd_c())
	var cid: = f401a70(m.u32(e) & 4095) & 65535
	if cid > 1919:
		if (f401a70(m.u32(e) & 4095) & 65535) < 2000:
			face = 1
	if step() != 0:
		finish()
		return 0
	f5422b0(p, a & 255, e, 1, face)
	if ((f401a20(m.u32(e) & 4095) >> 20) & 31) > 20:
		var at: = DuelMem.zone(p, a & 255) + 142
		m.set_u8(at, m.u8(at) | 1)
	next_step()
	return 0



func f54b610() -> int:
	var p: = cmd_player()
	var a: = cmd_a()
	var s: = step()
	if s == 0:
		next_step()
		return 0
	if s != 1:
		f544450(_D_MV, a)
		finish()
		return 0
	var zone: = DuelMem.zone(p, a)
	f541cb0(_D_MV, zone)
	m.set_u32(zone, m.u32(zone) & 4294963200)
	_d_move(m.u32(_D_MV), ((((a & 511) | 64512) << 5) | p) & 65535, 
		((m.u32(_D_MV) >> 12) & 1) | 62)
	next_step()
	return 0



func f54b710() -> int:
	var p: = cmd_player()
	var s: = step()
	if s == 0:
		next_step()
		return 0
	if s != 1:
		f544520(p, cmd_a())
		finish()
		return 0
	_d_move(1, p | 62, ((cmd_a() & 511) << 5) | p)
	next_step()
	return 0




func f54b7c0() -> int:
	var p: = cmd_player()
	var a: = cmd_a()
	var b: = cmd_b()
	if step() != 0:
		finish()
		return 0
	var zone: = DuelMem.zone(p, a)
	m.set_u32(zone, m.u32(zone) | 1048576)
	f541cb0(_D_MV, zone)
	f543610(p, a, b)
	var src: = ((((m.u16(zone + 6) << 9) & 65535) | (a & 511)) << 5) | p
	var dst: = ((((1 if b != 0 else 0) + 14) | 49168) << 1) | ((m.u32(_D_MV) >> 12) & 1)
	_d_move(m.u32(_D_MV), src, dst, b == 0)
	next_step()
	return 0



func f54b8c0() -> int:
	var at: = DuelMem.zone(cmd_player(), cmd_a()) + 6
	m.set_u16(at, (m.u16(at) & 32767) | (cmd_b() << 15))
	finish()
	return 0





func f54b950() -> int:
	var a: = cmd_a()
	var v: = m.u16(10564588)
	match cmd_op() & 4095:
		21:
			v ^= (((a & 255) << 8) ^ v) & 256
		22:
			v ^= ((a << 9) ^ v) & 512
		23:
			v ^= ((a << 11) ^ v) & 2048
		24:
			v ^= ((a << 10) ^ v) & 1024
		25:
			v ^= ((a << 6) ^ v) & 64
		26:
			v ^= ((a << 5) ^ v) & 32
		27:
			v ^= ((a << 7) ^ v) & 128
		_:
			finish()
			return 0
	m.set_u16(10564588, v)
	finish()
	return 0



func f54c2a0() -> int:
	var at: = 10557776 + cmd_player() * PS
	m.set_u32(at, m.u32(at) | 4)
	finish()
	return 0



func f54c2d0() -> int:
	var at: = 10557776 + cmd_player() * PS
	m.set_u32(at, m.u32(at) | 2)
	finish()
	return 0



func f54c300() -> int:
	var at: = 10557776 + cmd_player() * PS
	m.set_u32(at, m.u32(at) | 8)
	finish()
	return 0



func f54c330() -> int:
	var at: = 10557772 + cmd_player() * PS
	var v: = m.u16(at)
	m.set_u16(at, v ^ (((cmd_a() << 6) ^ v) & 64))
	finish()
	return 0



func f54c370() -> int:
	var at: = 10557770 + cmd_player() * PS
	var v: = m.u16(at)
	m.set_u16(at, v ^ (((cmd_a() << 13) ^ v) & 8192))
	finish()
	return 0



func f54c3b0() -> int:
	var at: = 10557770 + cmd_player() * PS
	m.set_u16(at, ((((cmd_b() & 1) << 1) | (cmd_a() & 1)) << 11) | (m.u16(at) & 59391))
	finish()
	return 0



func f54c400() -> int:
	var at: = 10557770 + cmd_player() * PS
	m.set_u16(at, (m.u16(at) & 16383) | (cmd_a() << 14))
	finish()
	return 0



func f54c440() -> int:
	m.set_u8(10564589, m.u8(10564589) | 16)
	finish()
	return 0



func f54c460() -> int:
	var v: = m.u16(10564588)
	m.set_u16(10564588, v ^ (((cmd_a() << 13) ^ v) & 8192))
	finish()
	return 0




func f54c490() -> int:
	var at: = 10557782 + cmd_player() * PS
	var v: = m.u16(at)
	if cmd_a() != 0:
		var lo: = v & 255
		m.set_u16(at, ((((lo & 224) + 32) ^ lo) & 224) ^ v)
	elif ((v >> 5) & 7) != 0:
		m.set_u16(at, (((((v >> 5) - 1) * 32) ^ v) & 224) ^ v)
	finish()
	return 0



func f54c530() -> int:
	var at: = 10557782 + cmd_player() * PS
	var v: = m.u16(at)
	m.set_u16(at, v ^ ((((cmd_a() & 255) << 8) ^ v) & 256))
	finish()
	return 0



func f54c6a0() -> int:
	m.set_u8(10576288, m.u8(10576288) | 1)
	f53f7e0(cmd_player(), cmd_a(), cmd_b())
	finish()
	return 0






func f54c8a0(p1: int, z: int, pl: int, zz: int) -> int:
	var zone: = 10557788 + (p1 & 1) * PS + z * 148
	var i: = 0
	while i < m.u16(zone + 136):
		var link: = m.u16(zone + 8 + i * 2)
		if m.u8(zone + 72 + i * 2) == 2 and (link & 255) == pl and (link >> 8) == zz:
			f54c880(pl, link, ((z & 255) << 8) | (p1 & 255), 2)
		i += 1
	return 0






func f54ca50(p: int, z: int, flag: int) -> int:
	var zone: = DuelMem.zone(p, z)
	var i: = 0
	while i < m.u16(zone + 136):
		var link: = m.u16(zone + 8 + i * 2)
		var lp: = link & 255
		var lz: = (link >> 8) & 255
		var other: = DuelMem.zone(lp & 1, lz)
		var ix: = m.u16(other) & 4095
		var kill: = false
		match m.u8(zone + 72 + i * 2):
			1, 10:
				kill = ix != 0
			2:
				var cid: = f401a70(ix) & 65535
				if cid == 1244:
					kill = (m.u8(other + 143) & 4) == 0
				elif cid == 348 or cid == 1095 or cid == 1417:
					kill = (m.u8(other + 143) & 4) == 0 and flag != 0
			5, 6:
				kill = true
		if kill:
			f54e250(lp, lz, 1)
		i += 1
	if z < 5:
		for a in 2:
			for b in 5:
				f54c8a0(a, b, p, z)
	return 0



func f54cbb0(p: int, card_id: int) -> int:
	for z in 11:
		var zone: = DuelMem.zone(p, z)
		if (m.u16(zone) & 4095) != 0 and (m.u8(zone + 6) & 2) != 0:
			if s16(f401a70(m.u16(zone) & 4095)) == s16(card_id):
				f54e250(p, z, 1)
	return 0
