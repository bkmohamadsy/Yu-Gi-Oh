class_name DuelPortI
extends DuelPortH











func _i_base_atk(index: int) -> int:
	var prop: = f401a20(index)
	var kind: = (prop >> 20) & 31
	if kind > 20:
		if kind < 24: return 0
		if kind == 24: return 4000
	return ((prop >> 9) & 511) * 10


func f5561d0(a: int) -> int:
	if (m.u8(a + 2) & 14) != 6: return call("f555f40", a)
	f54ef90(1 - (m.u16(a + 2) & 1), 500)
	return 0


func f556210(a: int, _b: int) -> int:
	var flags: = m.u16(a + 2)
	var p: = flags & 1
	if (flags & 14) != 6: return call("f555f40", a)
	match m.u8(10575840):
		128:
			if m.u16(DuelMem.pl(p)) > 500:
				if p != 0: m.set_u16(10576248, 1)
				else:

					dialog_format(24, [{"card": m.u16(a)}])
					f540d60(1, 0)
				return 127
		127:
			if m.u16(10576248) != 0:
				issue((flags << 15) | 67, 500, 1, 0)
				issue((m.u16(a + 2) << 15) | 208, f401a70(m.u16(a)), 0, 0)
			return 100
	return 0


func f556330(a: int, _b: int) -> int:
	if (m.u8(a + 2) & 14) != 6: return call("f555f40", a)
	issue((m.u16(a + 2) << 15) | 208, f401a70(m.u16(a)), 0, 0)
	return 0


func f556680(a: int) -> int:
	if (m.u8(a + 4) & 4) != 0 or (m.u8(a + 10) & 7) != 1: return 0
	var p: = m.u8(a + 12)
	var z: = m.u8(a + 13)
	var zone: = DuelMem.zone(p & 1, z)
	var flags: = m.u16(zone + 6)
	if f401a70(m.u16(zone) & 4095) == 1201 and (flags & 2) == 0 and (flags & 1) != 0:
		issue((32768 if p != 0 else 0) | 128, z, 0, 0)
		f54eed0(p, m.u16(zone) & 4095, z)
		return 0
	if m.u8(10575840) == 128:
		if (flags & 1) != 0: call("f54e660", p, z, 0 if (flags & 2) != 0 else 1, 1)
		return 127
	return 0


func f556770(a: int) -> int:
	var flags: = m.u16(a + 2)
	if (m.u16(a + 4) & 12) != 0 or (m.u32(DuelMem.zone(flags & 1, (flags >> 4) & 63)) & 4095) == 0: return 0
	for p in range(2):
		for z in range(5):
			var zone: = DuelMem.zone(p, z)
			if (m.u16(zone + 6) & 3) == 2 and (m.u32(zone) & 4095) != 0 and f545c40(p, z) == 1:
				call("f54e660", p, z, 0, 0)
	return 0


func f556820(a: int) -> int:
	var p: = m.u8(a + 2) & 1
	var other: = 1 - p
	if (m.u32(DuelMem.zone(p, 10)) & 4095) != 0:
		var zone: = DuelMem.zone(other, 10)
		if (m.u32(zone) & 4095) != 0 and (m.u8(zone + 6) & 2) != 0:
			f54e250(other, 10, 0)
			if f401a70(m.u16(zone) & 4095) == 333 and f401a70(m.u16(a)) != 333:
				f54cbb0(0, 1423)
				f54cbb0(1, 1423)
		issue((m.u16(a + 2) << 15) | 17, f542ce0(f401a70(m.u16(a))), 1, 0)
	return 0


func f556910(a: int) -> int:
	if (m.u8(a + 4) & 4) == 0 and m.u8(10575840) == 128:
		call("f54cc10", m.u8(a + 2) & 1, m.u8(10564594) & 1, 1, 0, 1)
		return 127
	return 0


func f556950(a: int) -> int:
	if (m.u8(a + 4) & 4) == 0 and m.u8(10575840) == 128:
		var p: = m.u8(a + 2) & 1
		call("f54cc10", p, 1 - p, 0, 0, 1)
		return 127
	return 0


func f556990(a: int) -> int:
	if (m.u8(a + 4) & 4) != 0: return 0
	var amount: = 0
	match f401a70(m.u16(a)):
		340: amount = 800
		337: amount = 200
		339: amount = 600
		1006: amount = 400
		_: return 0
	if m.u16(a + 12) <= 1:
		var p: = m.u8(a + 2) & 1
		call("f54f0d0", p if m.u16(a + 12) == 0 else 1 - p, amount)
	return 0


func f556a30(a: int) -> int:
	if (m.u8(a + 4) & 4) != 0: return 0
	var p: = m.u8(a + 2) & 1
	match f401a70(m.u16(a)):
		338: call("f54f0d0", p, 500)
		341: call("f54f0d0", p, 1000)
		1315:
			call("f54f0d0", p, 1000)
			call("f54f0d0", 1 - p, 1000)
	return 0


func f556ad0(a: int) -> int:
	if (m.u8(a + 4) & 4) != 0: return 0
	var p: = m.u8(a + 2) & 1
	var amount: = 0
	match f401a70(m.u16(a)):
		342: amount = 200
		343: amount = 500
		344: amount = 600
		345: amount = 800
		346:
			f54ef90(1 - p, 1000)
			f54ef90(p, 500)
			return 0
		1007: amount = 300
		1039: amount = m.u8(DuelMem.pl(1 - p) + 2) * 200
	if amount != 0: f54ef90(1 - p, amount)
	return 0


func f556c30(a: int) -> int:
	if (m.u8(a + 4) & 4) == 0:
		if m.u8(10575840) == 128: return f556c4c(a)
		call("f56e120")
	return 0


func f556c4c(a: int) -> int:
	var p: = 1 - (m.u8(a + 2) & 1)
	for z in range(5):
		var zone: = DuelMem.zone(p, z)
		if (m.u32(zone) & 4095) != 0 and (m.u8(zone + 6) & 2) == 0:
			call("f54e640", p, z, 1)
			call("f54ef60", p, m.u16(zone) & 4095)
	return 127


func f556cd0(a: int) -> int:
	if (m.u8(a + 10) & 7) == 1:
		var target: = m.u16(a + 12)
		if (m.u32(DuelMem.zone(target & 1, target >> 8)) & 4095) != 0:
			var flags: = m.u16(a + 2)
			call("f54c860", flags & 1, (((flags >> 4) & 63) << 8) | (flags & 1), target, 2)
			return 0
	m.set_u8(a + 4, m.u8(a + 4) | 8)
	return 0


func f556d40(a: int) -> int:
	if (m.u8(a + 4) & 4) == 0:
		var p: = 1 - (m.u8(a + 2) & 1)
		for z in range(5):
			var zone: = DuelMem.zone(p, z)
			if (m.u32(zone) & 4095) != 0 and (m.u8(zone + 6) & 2) == 0: call("f54e640", p, z, 1)
	return 0


func f556db0(a: int) -> int:
	var p: = m.u8(a + 2) & 1
	if f54da50(p, 1003) == 0: f54da50(p, 1034)
	return 0


func f5572c0(a: int) -> int:
	var flags: = m.u16(a + 2)
	if (flags & 14) == 6: f54ef90(flags & 1, 5000)
	elif (m.u8(a + 4) & 4) == 0:
		call("f54f0d0", flags & 1, 3000)
		issue((flags << 15) | 148, (flags >> 4) & 63, 0, 0)
	return 0


func f557330(a: int) -> int:
	call("f54f470", m.u8(a + 2) & 1, 2)
	return 0


func f557440(a: int) -> int:
	issue((m.u16(a + 2) << 15) | 208, f401a70(m.u16(a)), 0, 0)
	return 0


func f5577b0(a: int) -> int:
	f54ef90(1 - (m.u8(a + 2) & 1), 1000)
	return 0


func f5577e0(a: int) -> int:
	if (m.u8(a + 4) & 4) == 0 and (m.u8(a + 10) & 7) == 1:
		var p: = m.u8(a + 12)
		var z: = m.u8(a + 13)
		if (m.u16(DuelMem.zone(p & 1, z)) & 4095) != 0: f54e420(p, z, 0)
	return 0


func f5578c0(a: int) -> int:
	if (m.u8(a + 4) & 4) == 0: f54f4c0(1 - (m.u8(a + 2) & 1), 5, 1)
	return 0


func f557ab0(a: int) -> int:
	if (m.u8(a + 4) & 4) == 0 and (m.u16(a + 10) & 7) == 2:
		for i in range(m.u8(a + 10) & 7):
			var p: = m.u8(a + 12 + i * 2)
			var z: = m.u8(a + 13 + i * 2)
			var zone: = DuelMem.zone(p & 1, z)
			if (m.u32(zone) & 4095) != 0 and (m.u8(zone + 6) & 2) == 0: f54e250(p, z, 1)
	return 0


func f557b30(a: int) -> int:
	if (m.u8(a + 4) & 4) != 0: return 0
	var p: = m.u8(a + 2) & 1
	match m.u8(10575840):
		128:
			if m.u8(DuelMem.pl(p) + 2) == 0: return 127
			f54e680(p, 0, 0, 1)
			return 128
		127:
			if m.u8(DuelMem.pl(1 - p) + 2) == 0: return 126
			f54e680(1 - p, 0, 1, 1)
			return 127
		126:
			call("f54f470", p, 5)
			call("f54f470", 1 - p, 5)
			return 125
	return 0


func f557c10(a: int) -> int:
	if (m.u8(a + 4) & 4) == 0:
		for i in range(mini(2, m.u8(a + 10) & 7)):
			var p: = m.u8(a + 12 + i * 2)
			var z: = m.u8(a + 13 + i * 2)
			if (m.u16(DuelMem.zone(p & 1, z)) & 4095) != 0: f54e420(p, z, 0)
	return 0


func f557c80(a: int) -> int:
	if (m.u8(a + 4) & 4) == 0 and m.u8(10575840) == 128:
		var p: = 1 - (m.u8(a + 2) & 1)
		m.set_u8(10575841, mini(3, m.u8(DuelMem.pl(p) + 3)))
		m.set_u8(10575842, m.u8(DuelMem.pl(p) + 2))
		call("f54f140", p, 3, 1)
		return 127
	return 0


func f558270(a: int) -> int:
	if (m.u8(a + 4) & 4) != 0 or m.u8(10575840) != 128: return 0
	var p: = 1 - (m.u8(a + 2) & 1)
	for z in range(5, 11):
		var index: = m.u32(DuelMem.zone(p, z)) & 4095
		if index == 0: continue
		if (m.u8(a + 4) & 16) != 0 and ctype(index) == 21: continue
		f54e250(p, z, 1)
	return 127


func f558470(a: int) -> int:
	if (m.u8(a + 4) & 4) == 0: issue((m.u16(a + 2) << 15) | 28, 1, 0, 0)
	return 0


func f557350(a: int) -> int:
	if (m.u8(a + 4) & 4) != 0 or (m.u8(a + 10) & 7) != 1: return 0
	var p: = m.u8(a + 12)
	var z: = m.u8(a + 13)
	var zone: = DuelMem.zone(p & 1, z)
	var index: = m.u16(zone) & 4095
	if index == 0: return 0
	if (m.u8(zone + 6) & 2) == 0:
		issue((32768 if p != 0 else 0) | 128, z, 0, 0)
		call("f54ef60", p, index)
		issue((32768 if p != 0 else 0) | 241, 15, 0, 0)
		if ctype(index) == 21: issue((32768 if p != 0 else 0) | 128, z, 0, 0)
	if ctype(index) != 21: f54e250(p, z, 1)
	return 0


func f557480(a: int) -> int:
	var flags: = m.u16(a + 2)
	var p: = flags & 1
	if p == 0:
		if m.u8(10575840) == 128:

			f5417e0(29)
			f540d60(1, 0)
			return 127
		if m.u8(10575840) == 127:
			if m.u16(10576248) != 0:
				issue((flags << 15) | 67, 2000, 1, 0)
				f54ef90(1 - p, 1000)
			return 126
	elif m.u16(10557764) < 1000 and m.u16(10561176) > 2000:
		issue((flags << 15) | 67, 2000, 1, 0)
		f54ef90(1 - p, 1000)
	return 0


func f557550(a: int) -> int:
	if (m.u8(a + 4) & 4) != 0 or (m.u16(a + 2) & 1) != 0: return 0
	match m.u8(10575840):
		128:
			if m.u8(DuelMem.pl(0) + 2) != 0:

				f5417e0(30)
				f540d60(1, 0)
				return 126

		126:
			if m.u16(10576248) != 0:
				if (m.u32(10556584) & 258) != 0: return 128
				if f57a060(1) != 0 and f579890() != 0:
					f54d900(0, m.u32(10576300), 0)
					return 128
				return 126
	return 0


func f557600(a: int) -> int:
	if (m.u8(a + 4) & 4) == 0 and (m.u8(a + 10) & 7) == 1 and call("f550530", a, m.u16(a + 12)) != 0:
		f555570(m.u8(a + 12), m.u8(a + 13))
		call("f56e3b0", m.u8(a + 2) & 1, m.u8(a + 12), m.u8(a + 13))
	return 0


func f557660(a: int, b: int) -> int:
	if (m.u8(a + 4) & 4) != 0 or (m.u8(a + 10) & 7) != 1: return 0
	var p: = m.u8(a + 12)
	var z: = m.u8(a + 13)
	var zone: = DuelMem.zone(p & 1, z)
	var index: = m.u16(zone) & 4095
	if index == 0: return 0
	if f401a70(m.u16(a)) in [1023, 1211] and f401a70(index) == 1201 and (m.u16(zone + 6) & 3) == 1:
		issue((32768 if p != 0 else 0) | 128, z, 0, 0)
		f54eed0(p, index, z)
		return 0
	if ctype(m.u16(a)) == 22 and z < 5 and f54f9f0(p, z) == 0: return 0
	f555570(p, z)
	call("f56e3b0", m.u8(a + 2) & 1, p, z)
	if b != 0 and (m.u16(b + 2) & 1) == p and ((m.u16(b + 2) >> 4) & 63) == z:
		m.set_u8(b + 4, m.u8(b + 4) | 8)
	return 0


func f557830(a: int) -> int:
	var flags: = m.u16(a + 2)
	var p: = flags & 1
	var source: = (((flags >> 4) & 63) << 8) | p
	call("f54c880", p, f401ad0(552), source, 13)
	call("f54c860", p, f401ad0(552), source, ((1 - p) << 8) | 13)
	return 0


func f5578f0(a: int) -> int:
	if (m.u8(a + 4) & 4) != 0 or (m.u8(a + 10) & 7) != 1: return 0
	var p: = m.u8(a + 12)
	var z: = m.u8(a + 13)
	var zone: = DuelMem.zone(p & 1, z)
	var index: = m.u16(zone) & 4095
	if index != 0 and p != (m.u8(a + 2) & 1) and (m.u8(zone + 6) & 2) == 0:
		issue((32768 if p != 0 else 0) | 128, z, 0, 0)
		f54eea0(p, index)
		issue((32768 if p != 0 else 0) | 241, 15, 0, 0)
		issue((m.u16(a + 2) << 15) | 148, (m.u16(a + 2) >> 4) & 63, 0, 0)
		issue((32768 if p != 0 else 0) | 128, z, 0, 0)
	return 0


func f5579e0(a: int) -> int:
	var p: = 1 - (m.u8(a + 2) & 1)
	var found: = false
	for z in range(5, 10):
		var zone: = DuelMem.zone(p, z)
		var index: = m.u16(zone) & 4095
		if index != 0 and (m.u8(zone + 6) & 2) != 0 and f401a70(index) == 347:
			f54e250(p, z, 1)
			found = true
	if found: issue((m.u16(a + 2) << 15) | 71, 1, 0, 0)
	return 0


func f557d10(a: int) -> int:
	if (m.u8(a + 4) & 4) != 0: return 0
	var flags: = m.u16(a + 2)
	var p: = flags & 1
	var z: = (flags >> 4) & 63
	var zone: = DuelMem.zone(p, z)
	if (m.u32(zone) & 4095) != 0 and (m.u8(zone + 6) & 2) != 0 and (m.u8(a + 10) & 7) == 1 and m.u8(10575840) == 128:
		var other: = m.u8(a + 12)
		var target: = m.u8(a + 13)
		if p != other and (m.u32(DuelMem.zone(other & 1, target)) & 4095) != 0:
			var src: = (z << 8) | p
			var dst: = (target << 8) | other
			call("f54c880", p, m.u16(a), src, 13)
			call("f54c880", other, m.u16(a), dst, 13)
			call("f54c860", p, m.u16(a), src, (other << 8) | 13)
			call("f54c860", other, m.u16(a), dst, (p << 8) | 13)
			f54d6c0(p, src, dst)
		return 1
	return 0


func f557e80(a: int) -> int:
	var flags: = m.u16(a + 2)
	if (flags & 64512) == 16384:
		var p: = m.u8(a + 6)
		var z: = m.u8(a + 7)
		var zone: = DuelMem.zone(p & 1, z)
		if (m.u32(zone) & 4095) != 0 and (m.u8(zone + 6) & 1) == 0 and (flags & 1) != p: call("f54e660", p, z, 0, 0)
	if (m.u8(a + 10) & 7) == 1:
		var target: = m.u16(a + 12)
		var zone: = DuelMem.zone(target & 1, target >> 8)
		if (m.u32(zone) & 4095) != 0 and (m.u8(zone + 6) & 2) != 0 and (flags & 1) == m.u8(a + 12):
			f54e730(flags & 1, (((flags >> 4) & 63) << 8) | (flags & 1), target)
			return 0
		m.set_u8(a + 4, m.u8(a + 4) | 8)
	return 0


func f557f60(a: int) -> int:
	if (m.u8(a + 4) & 4) == 0:
		var owner: = m.u8(a + 2) & 1
		for p in [1 - owner, owner]:
			for z in range(5):
				if call("f550660", a, (z << 8) | p) != 0:
					f555570(p, z)
					call("f56e3b0", owner, p, z)
	return 0


func f558750(a: int) -> int:
	if (m.u8(a + 4) & 4) == 0 and (m.u8(a + 10) & 7) == 1:
		var flags: = m.u16(a + 2)
		var target: = m.u16(a + 12)
		if (m.u32(DuelMem.zone(flags & 1, (flags >> 4) & 63)) & 4095) != 0 and (m.u32(DuelMem.zone(target & 1, target >> 8)) & 4095) != 0:
			call("f54c860", flags & 1, (((flags >> 4) & 63) << 8) | (flags & 1), target, 2)
	return 0


func f5589a0(a: int) -> int:
	if (m.u8(a + 4) & 4) != 0: return 0
	var flags: = m.u16(a + 2)
	var p: = flags & 1
	if ((flags ^ m.u8(10564594)) & 1) == 0 and (flags & 64512) == 2048:
		if m.u8(10575840) == 127:
			var amount: = 0
			for z in range(5):
				if (m.u32(DuelMem.zone(p, z)) & 4095) != 0: amount += f547c60(p, z)
			call("f54cc10", p, p, 0, 0, 0)
			f54ef90(1 - p, f53fbd0(amount))
		elif m.u8(10575840) == 128:
			f54ea40(p, (flags >> 4) & 63)
			return 127
	else: issue((flags << 15) | 148, (flags >> 4) & 63, 0, 0)
	return 0


func f558d50(a: int) -> int:
	if (m.u8(a + 4) & 4) == 0:
		var flags: = m.u16(a + 2)
		issue((flags << 15) | 150, (flags >> 4) & 63, 1 - (flags & 1), 0)
		issue(((1 - (flags & 1)) << 15) | 96, 0, 0, 0)
	return 0


func f558f10(a: int) -> int:
	if (m.u8(a + 4) & 4) != 0 or (m.u8(a + 10) & 7) != 1: return 0
	var p: = m.u8(a + 12)
	var z: = m.u8(a + 13)
	var zone: = DuelMem.zone(p & 1, z)
	if (m.u16(zone) & 4095) != 0 and (m.u8(zone + 6) & 2) != 0:
		var amount: = f547c60(p, z)
		f555570(p, z)
		call("f56e3b0", m.u8(a + 2) & 1, p, z)
		match f401a70(m.u16(a)):
			939:
				f54ef90(1 - (m.u8(a + 2) & 1), amount)
				issue((m.u16(a + 2) << 15) | 67, amount, 1, 0)
			1451: issue((m.u16(a + 2) << 15) | 68, 0, 0, 0)
	return 0


func f5595f0(a: int) -> int:
	if (m.u8(a + 4) & 4) == 0:
		issue((32768 if m.u8(a + 6) != 0 else 0) | 53, m.u8(a + 7), 1, 0)
		issue((m.u16(a + 2) << 15) | 55, 0, 0, 0)
	return 0


func f559640(a: int) -> int:
	issue((m.u16(a + 2) << 15) | 55, 1, 0, 0)
	return 0


func f559670(a: int) -> int:
	var p: = 1 - (m.u8(a + 2) & 1)
	if (m.u8(a + 4) & 4) == 0 and m.u8(DuelMem.pl(p) + 2) != 0: f53e930(p)
	return 0


func f5599a0(a: int) -> int:
	if (m.u8(a + 4) & 4) == 0: issue((m.u16(a + 2) << 15) | 29, ( ~ (m.u16(10564588) >> 13)) & 1, 0, 0)
	return 0


func f5599e0(a: int) -> int:
	if (m.u8(a + 4) & 4) != 0: return 0
	var p: = m.u8(a + 2) & 1
	match m.u8(10575840):
		128:
			m.set_u8(10575841, m.u8(DuelMem.pl(p) + 2))
			call("f54f470", p, 3)
			return 127
		127:
			var count: = m.u8(DuelMem.pl(p) + 2) - m.u8(10575841) - 1
			if count > 0: f53e830(p, count, 0, 0)
			return 126
	return 0


func f559be0(a: int) -> int:
	if (m.u8(a + 4) & 4) == 0: issue(((1 - (m.u8(a + 2) & 1)) << 15) | 72, 1, 0, 0)
	return 0


func f559c20(a: int, b: int) -> int:
	if (m.u8(a + 4) & 4) == 0 and call("f553710", a, b, 0) != 0 and (m.u8(a + 10) & 7) == 1 and call("f550970", a, m.u16(a + 12)) != 0:
		var p: = m.u8(a + 2) & 1
		m.set_u16(a + 14, ((f543360(p) & 255) << 8) | p)
		issue((m.u16(a + 2) << 15) | 164, m.u16(a + 12), 1, 0)
		f54d570(p, m.u16(a + 12), m.u16(a + 14))
		issue((m.u16(a + 2) << 15) | 56, m.u16(a + 14), 1, 0)
	return 0


func f559f00(a: int) -> int:
	if (m.u8(a + 4) & 4) != 0 or (m.u16(a + 2) >> 10) not in [5, 6]: return 0
	var p: = m.u8(a + 6)
	var z: = m.u8(a + 7)
	if (m.u32(DuelMem.zone(p & 1, z)) & 4095) == 0 or f54f910(m.u16(a), p, z) == 0: return 0
	match f401a70(m.u16(a)):
		680:
			if f547c80(p, z) >= 501: return 0
		681:
			if f547c60(p, z) >= 501: return 0
		1002:
			if f547c60(p, z) <= 999: return 0
	f555570(p, z)
	call("f56e3b0", m.u8(a + 2) & 1, p, z)
	return 0


func f55a000(a: int) -> int:
	if (m.u8(a + 4) & 4) == 0 and (m.u8(a + 10) & 7) == 1:
		var p: = m.u8(a + 12)
		var z: = m.u8(a + 13)
		var zone: = DuelMem.zone(p & 1, z)
		var index: = m.u16(zone) & 4095
		if index != 0 and ctype(index) == 21 and (m.u8(zone + 6) & 2) != 0: f54e250(p, z, 1)
	return 0


func f55a080(a: int) -> int:
	if (m.u8(a + 4) & 4) != 0 or (m.u16(a + 10) & 7) != 3: return 0
	for i in range(3):
		if (m.u32(DuelMem.zone(m.u8(a + 12 + i * 2) & 1, m.u8(a + 13 + i * 2))) & 4095) == 0: return 0
	for i in range(m.u8(a + 10) & 7):
		var p: = m.u8(a + 12 + i * 2)
		var z: = m.u8(a + 13 + i * 2)
		f555570(p, z)
		call("f56e3b0", m.u8(a + 2) & 1, p, z)
	return 0


func f55a230(a: int) -> int:
	if (m.u8(a + 4) & 4) != 0 or m.u8(10575840) != 128: return 0
	match f401a70(m.u16(a)):
		539, 1447: call("f54f470", m.u8(a + 2) & 1, 1)
		1010: call("f54f470", m.u8(a + 2) & 1, 2)
	return 127


func f55a4e0(a: int) -> int:
	if (m.u8(a + 4) & 4) == 0 and (m.u8(a + 10) & 7) == 1:
		var target: = m.u16(a + 12)
		var zone: = DuelMem.zone(target & 1, target >> 8)
		if (m.u8(zone + 6) & 2) != 0 and (m.u32(zone) & 4095) != 0: call("f54c860", m.u8(a + 2) & 1, m.u16(a), target, 3)
	return 0


func f55afa0(a: int) -> int:
	if (m.u8(a + 4) & 4) == 0:
		var owner: = m.u8(a + 2) & 1
		for p in [1 - owner, owner]:
			for z in range(5):
				if (m.u8(DuelMem.zone(p, z) + 7) & 32) != 0:
					f555570(p, z)
					call("f56e3b0", owner, p, z)
	return 0


func f55b030(a: int) -> int:
	if (m.u8(a + 4) & 4) != 0 or (m.u8(a + 10) & 7) != 1: return 0
	var p: = m.u8(a + 12)
	var z: = m.u8(a + 13)
	if p == (m.u8(a + 2) & 1): return 0
	var zone: = DuelMem.zone(p & 1, z)
	var index: = m.u32(zone) & 4095
	if index != 0:
		if f401a70(index) == 1201 and (m.u16(zone + 6) & 3) == 1:
			issue((32768 if p != 0 else 0) | 128, z, 0, 0)
			f54eed0(p, index, z)
			return 0
		call("f54c880", p, m.u16(a), (z << 8) | p, 3)
		call("f54c860", p, m.u16(a), (z << 8) | p, ((m.u8(a + 2) & 1) << 8) | 3)
	return 0


func f55b290(a: int) -> int:
	if (m.u8(a + 4) & 4) == 0:
		var p: = m.u8(a + 6)
		var z: = m.u8(a + 7)
		if m.u8(10575840) == 128:
			issue((32768 if p != 0 else 0) | 147, z, 7, 0)
			return 127
		if m.u8(10575840) == 127:
			issue((32768 if p != 0 else 0) | 177, z, 1, 0)
			f54e250(p, z, 1)
			return 1
	return 0


func f55b320(a: int) -> int:
	var p: = 1 - (m.u8(a + 2) & 1)
	var count: = f5431b0(p)
	if (m.u8(a + 4) & 4) == 0 and count > 0: f54ef90(p, count * 500)
	return 0


func f55b370(a: int) -> int:
	var flags: = m.u16(a + 2)
	if m.u8(10575840) == 100:
		issue((flags << 15) | 96, 0, 0, 0)
		return 1
	if m.u8(10575840) != 128: return 0
	if call("f54dc60", flags & 1, 1003) == 0 and call("f54dc60", flags & 1, 1034) == 0 and (flags & 1) == 0: f5417e0(21)
	return 100


func f55b400(a: int) -> int:
	if (m.u8(a + 4) & 4) == 0 and (m.u8(a + 10) & 7) == 1:
		var p: = m.u8(a + 12)
		var z: = m.u8(a + 13)
		if (m.u8(DuelMem.zone(p & 1, z) + 6) & 1) == 0: call("f54e660", p, z, 0, 0)
	return 0


func f55b5f0(a: int) -> int:
	f54e420(m.u8(a + 6), m.u8(a + 7), 0)
	return 0


func f55b710(a: int) -> int:
	issue((m.u16(a + 2) << 15) | 54, 1, 1, 0)
	return 0


func f55bac0(a: int) -> int:
	var p: = 1 - (m.u8(a + 2) & 1)
	if (m.u8(a + 4) & 4) == 0 and f543400(p, -1) != 0: f53e950(p)
	return 0


func f55bb10(a: int) -> int:
	if (m.u8(a + 4) & 4) != 0 or m.u8(10575840) != 128: return 0
	var result: = f558270(a)
	var p: = m.u8(a + 2) & 1
	for z in range(5, 11):
		if (m.u32(DuelMem.zone(p, z)) & 4095) != 0: f54e250(p, z, 1)
	return result


func f55bbf0(a: int) -> int:
	if (m.u8(a + 4) & 4) == 0:
		var owner: = m.u8(a + 2) & 1
		for p in [owner, 1 - owner]:
			for z in range(5):
				var zone: = DuelMem.zone(p, z)
				if (m.u32(zone) & 4095) != 0: call("f54e660", p, z, 1 if (m.u16(zone + 6) & 3) == 1 else 0, 1)
		issue((m.u16(a + 2) << 15) | 72, 1, 0, 0)
	return 0


func f556df0(a: int) -> int:
	if (m.u8(a + 4) & 4) == 0:
		var flags: = m.u16(a + 2)
		f54ea40(flags & 1, (flags >> 4) & 63)
		for i in range(mini(2, m.u8(a + 10) & 7)):
			var target: = m.u16(a + 12 + i * 2)
			var p: = target & 255
			var z: = target >> 8
			if (m.u16(DuelMem.zone(p & 1, z)) & 4095) != 0 and call("f550400", a, target) != 0:
				f555570(p, z)
				call("f56e3b0", flags & 1, p, z)
	return 0


func f558310(a: int) -> int:
	if (m.u8(a + 4) & 4) != 0 or (m.u8(a + 10) & 7) != 1: return 0
	var p: = m.u8(a + 12)
	var z: = m.u8(a + 13)
	var zone: = DuelMem.zone(p & 1, z)
	var index: = m.u16(zone) & 4095
	match m.u8(10575840):
		128:
			if index != 0 and (m.u16(zone + 6) & 3) == 1:
				call("f54e640", p, z, 1)
				return 127
		127:
			call("f54ef30", p, index)
			issue((32768 if p != 0 else 0) | 241, 15, 0, 0)
			if f401a70(index) in [461, 1116]: issue((32768 if p != 0 else 0) | 148, z, 0, 0)
			f56dc40(-1)
			return 126
		126:
			if f547c80(p, z) > 2000: call("f54e640", p, z, 0)
			else:
				f555570(p, z)
				call("f56e3b0", m.u8(a + 2) & 1, p, z)
			return 1
	return 0


func f5584a0(a: int, b: int) -> int:
	if (m.u16(a + 4) & 4) != 0 or b == 0 or ((m.u8(b + 2) ^ m.u8(a + 2)) & 1) == 0 or (m.u16(a + 4) & 8) != 0: return 0
	var id: = f401a70(m.u16(b))
	var owner: = m.u8(a + 2) & 1
	if id in [671, 1061, 1062, 1067]:
		for z in range(5, 11):
			var zone: = DuelMem.zone(owner, z)
			var index: = m.u16(zone) & 4095
			if index != 0 and ctype(index) == 21 and (m.u8(zone + 6) & 2) == 0:
				call("f54e640", owner, z, 0)
				call("f54ef30", owner, index)
				issue((m.u16(a + 2) << 15) | 241, 15, 0, 0)
				call("f54e640", owner, z, 0)
		m.set_u8(b + 4, m.u8(b + 4) | 16)
	elif id in [83, 223, 1004, 1079, 1134, 1135]:
		var p: = m.u8(b + 12)
		var z: = m.u8(b + 13)
		var zone: = DuelMem.zone(p & 1, z)
		var index: = m.u16(zone) & 4095
		if index != 0 and (p != owner or z != ((m.u16(a + 2) >> 4) & 63)) and ctype(index) == 21:
			if (m.u8(zone + 6) & 2) == 0:
				call("f54e640", p, z, 0)
				call("f54ef30", owner, index)
				issue((m.u16(a + 2) << 15) | 241, 15, 0, 0)
				call("f54e640", p, z, 0)
			issue((m.u16(a + 2) << 15) | 176, 1, 0, 0)
	return 0


func f5587f0(a: int) -> int:
	var owner: = m.u8(a + 2) & 1
	var slot: = f543570(owner)
	if (m.u8(a + 4) & 4) != 0: return 0
	issue((m.u16(a + 2) << 15) | 148, (m.u16(a + 2) >> 4) & 63, 0, 0)
	if (m.u8(a + 10) & 7) != 1 or slot < 0: return 0
	var flags: = m.u16(a + 2)
	var z: = (flags >> 4) & 63
	var zone: = DuelMem.zone(owner, z)
	var target: = m.u16(a + 12)
	if (m.u32(zone) & 4095) != 0 and f401a70(m.u32(zone) & 4095) in [730, 1334] and (m.u8(zone + 6) & 2) != 0 and (m.u16(DuelMem.zone(target & 1, target >> 8)) & 4095) != 0:
		f54ca50(target & 255, target >> 8, 0)
		issue((flags << 15) | 141, slot, 1, 0)
		call("f54c860", owner, (slot << 8) | owner, (z << 8) | owner, 5)
		f54d570(owner, target, (slot << 8) | owner)
	return 0


func f558dc0(a: int) -> int:
	if (m.u8(a + 4) & 4) != 0: return 0
	var p: = m.u8(a + 2) & 1
	var state: = m.u8(10575840)
	if state == 128:
		if f543330(p) <= 1 or f544a00(p, 737) == 0 or f544a00(p, 756) == 0 or f544a00(p, 800) == 0: return 0
		m.set_u32(10575840, (m.u32(10575840) & 4294901760) | 127)
	elif state != 127: return 0
	var ids: = [737, 756, 800]
	var i: = m.u8(10575841)
	var tmp: = m.local(8)
	if i < 3 and f544950(p, f401ad0(ids[i]), tmp) != 0:
		issue((m.u16(a + 2) << 15) | 211, m.u16(tmp), m.u16(tmp + 2), 0)
		call("f57cc50", p, tmp, 1, 32, 14, p)
	m.set_u8(10575841, i + 1)
	return 127 if m.u8(10575841) < 3 else 126


func f5593f0(a: int) -> int:
	var state: = m.u8(10575840)
	if (m.u8(a + 4) & 4) != 0 or state < 127 or state > 128: return 0
	var owner: = m.u8(a + 2) & 1
	var p: = owner if state == 128 else 1 - owner
	var index: = m.u16(10556614 + p * 12)
	var allowed: = f541ce0(f401a70(index)) == 0 or f542fb0(p) != 0
	var flags: = m.u8(10556612 + p * 12)
	if (flags & 32) != 0 and allowed and f543360(p) >= 0:
		var tmp: = m.local(8)
		for source in [p, 1 - p]:
			if f544950(source, index, tmp) != 0 and f5449b0(source, tmp) != 0:
				issue(((owner if source == p else 1 - owner) << 15) | 211, m.u16(tmp), m.u16(tmp + 2), 0)
				m.set_u32(tmp, m.u32(tmp) & 4292870143)
				call("f57cb60", p, tmp, 1, (flags & 16) >> 4, 32, 14, source)
	m.set_u8(10556612 + p * 12, flags & 223)
	return m.u8(10575840) - 1


func f559a70(a: int) -> int:
	if (m.u8(a + 4) & 4) != 0: return 0
	var p: = m.u8(a + 6)
	var index: = m.u16(DuelMem.zone(p & 1, m.u8(a + 7))) & 4095
	match m.u8(10575840):
		128:
			if index == 0: return 0
			m.set_u32(10575840, (m.u32(10575840) & 4294901760) | 127)
		127: pass
		126:
			call("f54f5f0", p, f401a70(index), 1)
			return 125
		125:
			issue((32768 if p != 0 else 0) | 96, 0, 0, 0)
			return 120
		_: return 0
	while m.u8(10575841) < m.u8(DuelMem.pl(p & 1) + 2):
		var i: = m.u8(10575841)
		if f541c10(m.u16(10559416 + (p & 1) * PS + i * 4) & 4095, index) != 0:
			f54e680(p, i, 1, 1)
			return 127
		m.set_u8(10575841, i + 1)
	return 126


func f559cf0(a: int) -> int:
	if (m.u8(a + 4) & 4) != 0: return 0
	var owner: = m.u8(a + 2) & 1
	var p: = 1 - owner
	var lowest: = 99999
	var targets: Array[int] = []
	for z in range(5):
		var zone: = DuelMem.zone(p, z)
		if (m.u32(zone) & 4095) != 0 and (m.u8(zone + 6) & 2) != 0:
			var atk: = f547c60(p, z)
			if atk < lowest:
				lowest = atk
				targets.clear()
			if atk == lowest: targets.append(z)
	if targets.is_empty(): return 0
	var z: = targets[0]
	if targets.size() > 1:
		if m.u8(10575840) == 127:
			call("f564e20")
			if f57a060(14680064) == 0: return 127
			z = m.u32(10576300) + m.u32(10576296)
			if f547c60(m.u32(10576292), z) != lowest or f579890() == 0: return 127
			issue((m.u16(a + 2) << 15) | 8, m.u32(10576292) & 65535, ((m.u32(10576300) & 255) << 8) | (m.u32(10576296) & 255), 0)
		elif m.u8(10575840) == 128 and owner == 0:
			f5417e0(100)
			return 127
	if f54f9f0(p, z) != 0:
		f555570(p, z)
		call("f56e3b0", owner, p, z)
	elif (m.u32(DuelMem.zone(p, z)) & 4095) != 0:
		f54eed0(p, m.u32(DuelMem.zone(p, z)) & 4095, z)
	return 0


func f55a120(a: int) -> int:
	if (m.u8(a + 4) & 4) != 0 or m.u8(10575840) != 128: return 0
	if f401a70(m.u16(a)) == 1008 and (f543a30(0, 1026) > 0 or f543a30(1, 1026) > 0): return 0
	var p: = m.u8(a + 2) & 1
	if (m.u8(a + 10) & 7) == 2 and f543330(p) > 0:
		var card: = m.u32(a + 12)
		var owner: = (card >> 12) & 1
		var tmp: = m.local(4)
		if f544950(owner, card & 4095, tmp) != 0:
			issue((m.u16(a + 2) << 15) | 211, m.u16(a + 12), m.u16(a + 14), 0)
			m.set_u32(tmp, card)
			call("f57cc50", p, tmp, 1, 48, 14, owner)
		return 127
	return 0


func f55a420(a: int) -> int:
	if (m.u8(a + 4) & 4) == 0 and m.u8(DuelMem.pl(m.u8(a + 2) & 1) + 2) != 0:
		if f57a060(65536) != 0 and f579890() != 0:
			issue((m.u16(a + 2) << 15) | 8, m.u32(10576292), ((m.u32(10576300) & 255) << 8) | (m.u32(10576296) & 255), 0)
			var p: = m.u8(a + 2) & 1
			f54eea0(p, m.u16(10559416 + (1 - p) * PS + m.u32(10576300) * 4) & 4095)
		else: return 128
	return 0


func f55aa80(a: int, b: int) -> int:
	if (m.u8(a + 4) & 4) != 0 or b == 0 or m.u8(10575840) != 128: return 0
	var id: = f401a70(m.u16(a))
	var other: = f401a70(m.u16(b))
	var enemy: = ((m.u8(b + 2) ^ m.u8(a + 2)) & 1) != 0
	var kind: = ctype(m.u16(b))
	var p: = m.u8(a + 2) & 1
	if id == 1062:
		if other == 671 and enemy:
			issue((m.u16(a + 2) << 15) | 176, 1, 0, 0)
			issue((m.u16(b + 2) << 15) | 177, (m.u16(b + 2) >> 4) & 63, 1, 0)
			for z in range(5, 11):
				var index: = m.u32(DuelMem.zone(1 - p, z)) & 4095
				if index != 0 and ((m.u8(a + 4) & 16) == 0 or ctype(index) != 21): f54e250(1 - p, z, 1)
		return 1
	if id == 1530:
		if kind > 20 or (call("f541d10", other, 1) == 0 and call("f541d10", other, 0) == 0): return 0
		issue((m.u16(a + 2) << 15) | 176, 1, 0, 0)
		return 1
	if id == 1531:
		if kind != 22 or call("f554910", m.u16(b)) == 0: return 0
	elif id == 1030:
		if kind != 21: return 0
	elif id == 1029:
		if kind != 22: return 0
	elif id == 1021:
		if other != 1008 or not enemy: return 0
	elif id == 1019 or id == 1022:
		if other != (335 if id == 1019 else 336) or not enemy: return 0
	else: return 0
	issue((m.u16(a + 2) << 15) | 176, 1, 0, 0)
	issue((m.u16(b + 2) << 15) | 177, (m.u16(b + 2) >> 4) & 63, 1, 0)
	if id == 1019 or id == 1022: call("f54cc10", p, 1 - p, 0, 0, 0)
	return 1


func f55b150(a: int, b: int) -> int:
	if (m.u8(a + 4) & 4) != 0: return 0
	if b != 0 and ctype(m.u16(b)) > 20 and ctype(m.u16(b)) < 23:
		issue((m.u16(b + 2) << 15) | 177, (m.u16(b + 2) >> 4) & 63, 1, 0)
		issue((m.u16(a + 2) << 15) | 176, 1, 0, 0)
		return 0
	var context: = m.u16(a + 2) >> 10
	var p: = m.u8(a + 6)
	var z: = m.u8(a + 7)
	if context > 30 and context < 34 and (m.u32(DuelMem.zone(p & 1, z)) & 4095) != 0:
		if m.u8(10575840) != 128:
			issue((32768 if p != 0 else 0) | 177, z, 1, 0)
			f54e250(p, z, 1)
		elif call("f5533d0", a, 0, 0) != 0:
			issue((32768 if p != 0 else 0) | 147, z, 7, 0)
			return 127
	return 0


func f55b450(a: int) -> int:
	if (m.u8(a + 4) & 4) != 0: return 0
	var owner: = m.u8(a + 2) & 1
	var marked: Array[int] = []
	marked.resize(22)
	for p in [1 - owner, owner]:
		for z in range(11):
			var zone: = DuelMem.zone(p, z)
			if (m.u32(zone) & 4095) == 0 or (m.u8(zone + 6) & 2) != 0: continue
			marked[p * 11 + z] = 1
			issue((m.u16(a + 2) << 15) | 8, p, z << 8, 0)
			issue((p << 15) | 128, z, 0, 0)
			issue((p << 15) | 241, 15, 0, 0)
	issue((m.u16(a + 2) << 15) | 241, 30, 0, 0)
	for p in [owner, 1 - owner]:
		for z in range(10, -1, -1):
			if marked[p * 11 + z] != 0: issue((p << 15) | 128, z, 0, 0)
	return 0


func f55b740(a: int) -> int:
	if (m.u8(a + 4) & 4) != 0 or m.u8(10575840) == 1: return 0
	var p: = m.u8(a + 6)
	var z: = m.u8(a + 7)
	var owner: = m.u8(a + 2) & 1
	var id: = f401a70(m.u16(a))
	if id == 685:
		if m.u8(10575840) == 120:
			if f57a060(240 << ((p & 1) << 4)) != 0 and f547c60(p, m.u32(10576300)) == m.u16(10576200) and f579890() != 0:
				f555570(p, m.u32(10576300))
				call("f56e3b0", owner, p, m.u32(10576300))
				return 1
			return 120
		if m.u8(10575840) == 128:
			var highest: = -1
			var targets: Array[int] = []
			for slot in range(5):
				var zone: = DuelMem.zone(p & 1, slot)
				if (m.u32(zone) & 4095) == 0 or (m.u16(zone + 6) & 3) != 2: continue
				var atk: = f547c60(p, slot)
				if atk > highest:
					highest = atk
					targets.clear()
				if atk == highest: targets.append(slot)
			if not targets.is_empty():
				if targets.size() > 1 and owner == 0:
					dialog_format(42, [{"d": highest}])
					m.set_u8(10575840, 120)
					m.set_u16(10576200, highest)
					return 120
				f555570(p, targets[0])
				call("f56e3b0", owner, p, targets[0])
		return 0
	if id == 1056:
		for slot in range(5):
			var zone: = DuelMem.zone(p & 1, slot)
			if (m.u32(zone) & 4095) != 0 and (m.u8(zone + 6) & 1) == 0:
				f555570(p, slot)
				call("f56e3b0", owner, p, slot)
		return 1
	var zone: = DuelMem.zone(p & 1, z)
	if id == 1098:
		if (m.u32(zone) & 4095) != 0 and (m.u8(zone + 6) & 2) != 0:
			call("f54f0d0", owner, f547c60(p, z))
			return 1
		return 0
	if id == 1214:
		if (m.u32(zone) & 4095) != 0 and (m.u8(zone + 6) & 2) != 0:
			issue((32768 if p != 0 else 0) | 59, z, 0, 0)
			f54ef90(p, f547c60(p, z))
	elif id == 1415:
		if (m.u32(zone) & 4095) != 0 and (m.u8(zone + 6) & 2) != 0:
			call("f54c860", owner, m.u16(a), m.u16(a + 6), 3)
			return 1
	else: return 0
	return 1


func f556380(a: int) -> int:
	if (m.u8(a + 4) & 4) != 0: return 0
	var p: = m.u8(a + 2) & 1
	match m.u8(10575840):
		124:
			if f4073c0() == 2: issue((m.u16(a + 2) << 15) | 96, 0, 0, 0)
			return 100
		126:
			var selected: = f4073b0()
			var kind: = f4073c0()
			if kind == 1:
				var index: = f544db0(p, selected)
				issue((m.u16(a + 2) << 15) | 194, m.u16(selected), m.u16(selected + 2), 0)
				call("f57cc50", p, selected, 1, 1, 11, index)
			elif kind == 2:
				issue((m.u16(a + 2) << 15) | 101, m.u16(selected), m.u16(selected + 2), 0)
				call("f57cc50", p, selected, 1, 1, 13, 0)
			return 124
		127:
			f407580(p, -1, f401a70(m.u16(a)), 0)
			return 126
		128:
			if f542f30(0, 61) != 0 or f542f30(1, 61) != 0 or f542f30(0, 1249) != 0 or f542f30(1, 1249) != 0:
				var count: int = call("f56ba50", p, 317, 0)
				if count == 0:
					if p == 0:
						f5417e0(21)
						return 1
				elif f543330(p) != 0:
					if p == 0:
						f5417e0(25)
						return 127
					count = call("f56ba50", 1, 317, 0)
					for id in [62, 1249, 61]:
						for i in range(count):
							if f401a70(m.u16(10556964 + i * 4) & 4095) == id:
								m.set_u16(10556962, i)
								return 126
					call("f57d330", m.u16(a))
					m.set_u16(10556962, m.u16(10571522))
					return 126
	return 0


func f556eb0(a: int) -> int:
	if (m.u8(a + 4) & 4) != 0: return 0
	var p: = m.u8(a + 2) & 1
	var id: = f401a70(m.u16(a))
	match m.u8(10575840):
		125:
			var selected: = 10556964 + m.u16(10556962) * 4
			if id == 419:
				call("f57cb60", p, selected, 1, 0, 0, 12, 0)
				return 100
			if id == 505:
				issue((m.u16(a + 2) << 15) | 125, m.u16(selected), m.u16(selected + 2), 0)
				call("f56e2e0", p, 1)
		126:
			var selected: = f4073b0()
			issue((m.u16(a + 2) << 15) | 220, m.u16(selected), m.u16(selected + 2), 0)
			return 125
		127:
			f407580(p, -1, id, 0)
			return 126
		128:
			if m.u8(DuelMem.pl(p) + 5) != 0 and (id == 505 or (id == 419 and f543330(p) != 0)):
				if p == 0:
					f5417e0(26 if id == 419 else 27)
					return 127
				call("f57d330", m.u16(a))
				m.set_u16(10556962, m.u16(10571522))
				return 126
	return 0


func f557070(a: int) -> int:
	if (m.u8(a + 4) & 4) != 0: return 0
	var p: = m.u16(a + 2) & 1
	match m.u8(10575840):
		100:
			issue((m.u16(a + 2) << 15) | 96, 0, 0, 0)
			return 10
		110:
			if p != 0 and m.u8(DuelMem.pl(p) + 3) != 0: f407580(p, 13, 0, 0)
			return 100
		111:
			if p != 0 and m.u8(DuelMem.pl(p) + 3) != 0: f5417e0(249)
			return 110
		125:

			return 127 if m.u16(10576248) != 0 else 100
		126:
			if call("f56ba50", p, f401a70(m.u16(a)), 0) > 0:
				if p != 0:
					m.set_u16(10576248, 1)
					return 125

				dialog_format(28, [{"card": f401ad0(424)}])
				f540d60(1, 0)
				return 125
		127:
			if call("f54dc60", p, 424) != 0:
				issue((m.u16(a + 2) << 15) | 31, 424, m.u8(DuelMem.pl(p) + 2), 0)
				m.set_u8(10575841, m.u8(10575841) - 1)
				return 126 if m.u8(10575841) != 0 else 100
			return 111
		128:
			m.set_u8(10575841, 2)
			return 127
		_:


			return 0
	return 100


func f557ff0(a: int) -> int:
	if (m.u8(a + 4) & 4) != 0: return 0
	var owner: = m.u8(a + 2) & 1
	var p: = 1 - owner
	match m.u8(10575840):
		128:
			for z in range(5):
				var zone: = DuelMem.zone(p, z)
				var index: = m.u16(zone) & 4095
				if index == 0: continue
				var hidden: = (m.u8(zone + 6) & 2) == 0
				issue((m.u16(a + 2) << 15) | 8, p, z << 8, 0)
				if hidden:
					issue((p << 15) | 128, z, 0, 0)
					call("f54ef30", p, index)
					issue((p << 15) | 241, 30, 0, 0)
				var atk: = _i_base_atk(index) if hidden else f547c60(p, z)
				if atk >= 1500:
					f555570(p, z)
					call("f56e3b0", owner, p, z)
				elif hidden: issue((p << 15) | 128, z, 0, 0)
			m.set_u16(10575840, m.u8(10575840))
			return 127
		127:
			var i: = m.u8(10575841)
			if m.u8(DuelMem.pl(p) + 2) <= i: return 126
			var index: = m.u16(10559416 + p * PS + i * 4) & 4095
			call("f54ef30", p, index)
			issue((p << 15) | 31, f401a70(index), i, 0)
			if ctype(index) < 21 and _i_base_atk(index) >= 1500:
				f54e680(p, i, 1, 1)
				return 127
			m.set_u8(10575841, i + 1)
			return 127
		_:
			issue((p << 15) | 105, 3, 0, 0)
	return 0


func f558ac0(a: int) -> int:
	if (m.u8(a + 4) & 4) != 0: return 0
	var flags: = m.u16(a + 2)
	var owner: = flags & 1
	var source: = (flags >> 4) & 63
	if (m.u32(DuelMem.zone(owner, source)) & 4095) == 0: return 0
	var id: = f401a70(m.u16(a))
	match m.u8(10575840):
		128:
			m.set_u8(10576148, 0)
			return 127
		127:
			m.set_u8(10576149, 5)
			return 126
		125:
			m.set_u8(10576149, m.u8(10576149) + 1)
			if m.u8(10576149) > 10:
				m.set_u8(10576148, m.u8(10576148) + 1)
				return 127 if m.u8(10576148) < 2 else 120
			return 126
		126:
			var p: = 1 - owner if m.u8(10576148) == 0 else owner
			var z: = m.u8(10576149)
			var zone: = DuelMem.zone(p & 1, z)
			var index: = m.u16(zone) & 4095
			if index == 0 or (p == owner and z == source) or (m.u8(zone + 6) & 2) == 0: return 125
			var kind: = ctype(index)
			if id == 1154:
				if kind == 21: return 125
			elif id == 751 or id == 1033:
				if kind != 21: return 125
			elif id == 1537:
				if kind == 22:
					if call("f53b880") != 3: return 125
				elif kind == 21: return 125
			else: return 125
			issue((32768 if p != 0 else 0) | 177, z, 1, 0)
			return 125
		120:
			if id == 1154: issue((flags << 15) | 26, 1, 0, 0)
			elif id == 751 or id == 1033: issue((flags << 15) | 25, 1, 0, 0)
			elif id == 1537: issue((flags << 15) | 27, 1, 0, 0)
	return 0


func f55a2a0(a: int) -> int:
	if (m.u8(a + 4) & 4) != 0: return 0
	var p: = m.u8(a + 2) & 1
	var id: = f401a70(m.u16(a))
	match m.u8(10575840):
		123:

			return 127 if m.u16(10576248) != 0 else 0
		124:
			if call("f56ba50", p, id, 0) != 0:

				f5417e0(38)
				f540d60(1, 0)
				return 123
		125:
			var selected: = f4073b0()
			issue(((m.u32(selected) >> 12) << 15) | 212, m.u16(selected), m.u16(selected + 2), 0)
			m.set_u8(10575841, m.u8(10575841) - 1)
			return 124 if m.u8(10575841) != 0 else 0
		126:
			f407580(p, -1, id, 0)
			return 125
		128:
			if id == 1011: m.set_u8(10575841, 2)
			elif id == 1024: m.set_u8(10575841, 5)
			m.set_u8(10575840, m.u8(10575840) - 1)
			if call("f56ba50", p, id, 0) > 0:
				f5417e0(37)
				return 126
		127:
			if call("f56ba50", p, id, 0) > 0:
				f5417e0(37)
				return 126

	return 0


func f55aa20(a: int) -> int:
	if (m.u8(a + 4) & 4) == 0:
		call("f56ba50", m.u8(a + 2) & 1, f401a70(m.u16(a)), 0)
		f407580(m.u8(a + 2) & 1, -1, f401a70(m.u16(a)), 0)
	return 0


func f55ae30(a: int, b: int) -> int:
	if (m.u8(a + 4) & 4) != 0: return 0
	var p: = m.u8(a + 2) & 1
	match m.u8(10575840):
		128:
			m.set_u8(10575841, 3)
			f5417e0(41)
			return 125
		125:
			if f57a060(1) != 0 and ctype(m.u16(10559416 + p * PS + m.u32(10576300) * 4) & 4095) < 21 and f579890() != 0:
				issue((m.u16(a + 2) << 15) | 8, m.u32(10576292), ((m.u32(10576300) & 255) << 8) | (m.u32(10576296) & 255), 0)
				f54e680(p, m.u32(10576300), 1, 1)
				m.set_u8(10575841, m.u8(10575841) - 1)
				return 127
			return 125
		127:
			if m.u8(10575841) != 0 and call("f553300", a, b, 0) != 0:

				f5417e0(40)
				f540d60(1, 0)
				return 126
		126:
			return 125 if m.u16(10576248) != 0 else 0
	return 0


func f55b610(a: int, b: int) -> int:
	if (m.u8(a + 4) & 4) != 0: return 0
	var p: = m.u8(a + 2) & 1
	match m.u8(10575840):
		128:
			if call("f5536a0", a, b, 0) != 0:
				f407580(p, -1, f401a70(m.u16(a)), 0)
				return 127
		127:
			var selected: = f4073b0()
			issue((m.u16(a + 2) << 15) | 101, m.u16(selected), m.u16(selected + 2), 0)
			return 126
		126:
			call("f57cc50", p, 10556964 + m.u16(10556962) * 4, 1, 0, 13, 0)
			return 125
		125:
			issue((m.u16(a + 2) << 15) | 96, 0, 0, 0)
			return 100
	return 0


func f559010(a: int) -> int:
	if (m.u8(a + 4) & 4) != 0: return 0
	var p: = m.u8(a + 2) & 1
	var target_player: = m.u8(a + 12)
	var target_zone: = m.u8(a + 13)
	match m.u8(10575840):
		128:
			if (m.u8(a + 10) & 7) == 1 and call("f56ba50", p, f401a70(m.u16(a)), 0) > 1 and (m.u32(DuelMem.zone(target_player & 1, target_zone)) & 4095) != 0 and p == target_player and call("f553710", a, 0, 0) != 0:
				f5417e0(32)
				return 127
		127:
			f407580(p, -1, f401a70(m.u16(a)), 0)
			return 126
		126:
			var selected: = f4073b0()
			f541cb0(10576204, selected)
			issue((m.u16(a + 2) << 15) | 101, m.u16(selected), m.u16(selected + 2), 0)
			f5417e0(33)
			return 125
		125:
			f407580(p, -1, f401a70(m.u16(a)), 0)
			return 124
		124:
			var selected: = f4073b0()
			f541cb0(10576208, selected)
			issue((m.u16(a + 2) << 15) | 101, m.u16(selected), m.u16(selected + 2), 0)
			var zone: = DuelMem.zone(target_player & 1, target_zone)
			f541cb0(10576212, zone)
			m.copy(10575852, zone, 148)
			issue((32768 if target_player != 0 else 0) | 120, target_zone, 8, 0)
			issue((32768 if target_player != 0 else 0) | 142, target_zone, 10, 0)
			return 123
		123:
			for i in range(16):
				var left: = rng.rand() % 3
				var right: = rng.rand() % 3
				while left == right:
					left = rng.rand() % 3
					right = rng.rand() % 3
				f541cb0(10575848, 10576204 + left * 4)
				f541cb0(10576204 + left * 4, 10576204 + right * 4)
				f541cb0(10576204 + right * 4, 10575848)
			m.set_u16(10575840, m.u8(10575840))
			return 122
		122:
			var slot: = f543360(p)
			var i: = m.u8(10575841)
			var extra: = 1 if f542f30(0, 1151) != 0 or f542f30(1, 1151) != 0 else 0
			issue((m.u16(a + 2) << 15) | 170, (slot & 255) | (extra << 8) | 512, m.u16(10576204 + i * 4), m.u16(10576206 + i * 4))
			if ctype(m.u16(10576204 + i * 4) & 4095) < 21: issue((32768 if target_player != 0 else 0) | 142, 10, slot, 0)
			m.set_u8(10575841, i + 1)
			return 122 if m.u8(10575841) < 3 else 121
		121:
			issue((m.u16(a + 2) << 15) | 96, 0, 0, 0)
			return 120
	return 0


func f5596c0(a: int) -> int:
	if (m.u8(a + 4) & 4) != 0: return 0
	var p: = m.u8(a + 2) & 1
	var state: = m.u8(10575840)
	match state:
		128, 127:
			if state == 128: m.set_u16(10575840, 127)
			if f543330(p) != 0 and call("f552bb0", a, 0, 0) != 0:

				dialog_format(34, [{"msg": 501}])
				f540d60(1, 0)
				return 124
		124:
			if m.u16(10576248) != 0:

				dialog_format(36, [{"msg": 501}])
				return 126
		126:
			if (m.u32(10556584) & 258) != 0:

				dialog_format(34, [{"msg": 501}])
				f540d60(1, 0)
				return 124
			if f57a060(1) == 0: return 126
			var index: = m.u32(10576300)
			var src: = 10559416 + p * PS + index * 4
			var card: = m.u16(src) & 4095
			if ctype(card) != 1 or (f541ce0(f401a70(card)) != 0 and f542fb0(p) == 0) or f579890() == 0: return 126
			issue((m.u16(a + 2) << 15) | 194, m.u16(src), m.u16(src + 2), 0)
			call("f57cc50", p, src, 1, 0, 11, index)
			return 125
		125:
			m.set_u8(10575841, m.u8(10575841) + 1)
			if m.u8(10575841) != 2 and f543330(p) != 0:
				for i in range(m.u8(DuelMem.pl(p) + 2)):
					if ctype(m.u16(10559416 + p * PS + i * 4) & 4095) == 1:

						f5417e0(35)
						f540d60(1, 0)
						return 124

	return 0


func f55a550(a: int, b: int) -> int:
	if (m.u8(a + 4) & 4) != 0: return 0
	var flags: = m.u16(a + 2)
	var p: = flags & 1
	if (m.u32(DuelMem.zone(p, (flags >> 4) & 63)) & 4095) == 0: return 0
	var state: = m.u8(10575840)
	match state:
		100:
			call("f57c9a0", p, m.u16(a + 12), m.u16(a + 14), m.u16(a + 16))
			if b != 0 and m.u16(a + 16) != 0:
				for tribute in [m.u8(a + 16), m.u8(a + 17)]:
					if (tribute & 128) == 0: continue
					var target: int = ((tribute >> 4) & 1) | ((tribute & 7) << 8)
					for i in range(m.u8(b + 10) & 7):
						if target == m.u16(b + 12 + i * 2): m.set_u8(b + 4, m.u8(b + 4) | 4)
					if target == m.u16(b + 6) or target == m.u16(b + 8): m.set_u8(b + 4, m.u8(b + 4) | 4)
			return 10
		110, 120:

			f5417e0(m.u32(5952136 if state == 110 else 5952140))
			f540d60(1, 0)
			return 109 if state == 110 else 119

		109, 119:
			if m.u16(10576248) == 0: return 128
			return _i_tribute_select(a, 108 if state == 109 else 118)
		108, 116, 117, 118:
			return _i_tribute_select(a, state)
		127:
			if f57a060(1) != 0:
				var i: = m.u32(10576300)
				var card: = m.u16(10559416 + p * PS + i * 4) & 4095
				if call("f57a490", p, card) != 0 and f5421c0(card) == 0 and f579890() != 0:
					m.set_u16(a + 12, i)
					var prop: = f401a20(card)
					var kind: = (prop >> 20) & 31
					var level: = 10 if kind == 24 else (0 if kind > 20 and kind < 24 else ((prop >> 25) & 15))
					if level in [1, 2, 3, 4]:
						m.set_u16(a + 14, f543360(p))
						m.set_u16(a + 16, 0)
						return 100
					if level == 5 or level == 6: return 110
					return 120
			return 127
		128:
			for i in range(m.u8(DuelMem.pl(p) + 2)):
				var card: = m.u16(10559416 + p * PS + i * 4) & 4095
				if call("f57a490", p, card) != 0 and f5421c0(card) == 0:
					f5417e0(39)
					return 127
	return 0


func _i_tribute_select(a: int, state: int) -> int:
	if f57a060(240) != 0 and f544210(m.u32(10576292), m.u32(10576300)) != 0 and f579890() != 0:
		var z: = m.u32(10576300)
		if state in [116, 117] and z == m.u16(a + 14): return 116

		f465720(m.u32(10576292), m.u32(10576296) + z)
		if state in [116, 117]:
			m.set_u16(a + 16, m.u16(a + 16) | ((z & 255) | 128))
			return 100
		m.set_u16(a + 14, z)
		m.set_u16(a + 16, ((z & 255) << 8) | 32768 if state == 118 else ((z & 255) | 128))
		return 117 if state == 118 else 100
	return 116 if state in [116, 117] else state
