class_name DuelPortH
extends DuelPortG


func _h_zone(loc: int) -> int:
	return 10557788 + (loc & 1) * 3412 + (loc >> 8) * 148


func f551050(_effect: int, loc: int) -> int:
	var z: = loc >> 8
	var a: = _h_zone(loc)
	return int(z > 4 and z < 11 and (m.u32(a) & 4095) != 0 and (m.u8(a + 6) & 2) != 0 and ctype(m.u32(a) & 4095) == 22)


func f5510b0(effect: int, loc: int) -> int:
	return int((loc >> 8) > 4 and (m.u32(_h_zone(loc)) & 4095) != 0 and (m.u8(effect + 2) & 1) != (loc & 255))


func f551100(_effect: int, loc: int) -> int:
	var a: = _h_zone(loc)
	if (loc >> 8) < 5 and (m.u32(a) & 4095) and (m.u8(a + 6) & 2):
		return m.u8(a + 2) & 1
	return 0


func f551150(_effect: int, loc: int) -> int:
	var z: = loc >> 8
	var a: = _h_zone(loc)
	if z > 4 and z < 10 and (m.u32(a) & 4095):
		return (m.u8(a + 6) >> 1 & 1) ^ 1
	return 0


func f5511a0(effect: int, loc: int) -> int:
	var z: = loc >> 8
	var a: = _h_zone(loc)
	var idx: = m.u16(a) & 4095
	if z < 5 and idx != 0 and (m.u8(a + 6) & 2):
		if f54f910(m.u16(effect), loc & 255, z) != 0 and ctype(idx) < 21:
			return int(f541950(idx) == 2)
	return 0


func f551230(p: int, idx: int) -> int:
	match f401a70(idx):
		1030, 1070, 1071, 1183, 954, 401:
			return 1000
		1160:
			return 800
		1161, 1017:
			return 500
		419:
			return 5000
		505:
			return 3000
		1028, 1212:
			return f53fbf0(m.u16(10557764 + (p & 1) * 3412))
	return 0


func f551390(effect: int) -> int:
	var cost: = f551230(m.u8(effect + 2) & 1, m.u16(effect))
	if cost > 0:
		issue((m.u16(effect + 2) << 15) | 67, cost, 1, 0)
	return 1


func f5513d0(effect: int) -> int:
	var v: = m.u16(effect + 2)
	f54ea40(v & 1, (v >> 4) & 63)
	return 1


func f551400(effect: int) -> int:
	var v: = m.u16(effect + 2)
	if ((v ^ m.u8(10564594)) & 1) == 0 and (v & 64512) == 2048:
		f54ea40(v & 1, (v >> 4) & 63)
	return 1


func f5515a0(effect: int) -> int:
	var mode: = 0
	match f401a70(m.u16(effect)):
		1023, 1029:
			mode = 1
		1067:
			mode = 5
		1072:
			mode = 2
		_:
			return 1
	var count: = f542f30(1, 1180) + f542f30(0, 1180)
	f53e870(m.u8(effect + 2) & 1, mode, 0, count)
	return 1


func f5518e0(e: int) -> int:
	f53e870(m.u8(e + 2) & 1, 1, 1, 0)
	return 1


func f551910(e: int) -> int:
	if m.u8(10575844):
		return 1
	f53e8f0(m.u8(e + 2) & 1, 2)
	m.set_u8(10575844, 1)
	return 0


func f551950(e: int) -> int:
	if m.u8(10575844):
		return 1
	f53e8b0(m.u8(e + 2) & 1, 0, 1)
	m.set_u8(10575844, 1)
	return 0


func f551c40(p: int, idx: int, location: int) -> int:
	var e: = m.local(20)
	m.clear(e, 20)
	m.set_u16(e, idx)
	m.set_u32(e + 2, ((location & 63) << 4) | (p & 1))
	return f551a40(e, 0, int(location == 11))


func f551cb0(p: int, z: int, reason: int) -> int:
	var e: = m.local(20)
	m.clear(e, 20)
	var idx: = m.u16(10557788 + (p & 1) * 3412 + z * 148) & 4095
	m.set_u16(e, idx)
	m.set_u32(e + 2, (((z & 63) | (reason << 6)) << 4) | (p & 1))
	if idx == 0:
		return 0
	return f551a40(e, 0, 0)


func f551d40(p: int, z: int) -> int:
	for pair in [[10575808, 10575490], [10575810, 10574850]]:
		for i in range(m.u16(pair[0])):
			var v: = m.u16(pair[1] + i * 20)
			if (v & 1) == p and ((v >> 4) & 63) == z:
				return 1
	return 0


func f552260(e: int, _unused: int, from_hand: int) -> int:
	var v: = m.u16(e + 2)
	if from_hand == 0 and (m.u8(10557795 + (v & 1) * 3412 + ((v >> 4) & 63) * 148) & 16):
		return _h_monsters(1 - (v & 1))
	return 0


func f5522d0(e: int, _unused: int, from_hand: int) -> int:
	var p: = m.u8(e + 2) & 1
	return int(from_hand != 0 and not (m.u8(10557772 + p * 3412) & 16) and f543330(p) != 0)


func f552310(e: int) -> int:
	var p: = m.u8(e + 2) & 1
	if f56e660(p) == 0 or f543330(p) == 0:
		return 0
	return int(f542f30(1, 1249) + f542f30(0, 1249) + f542f30(1, 61) + f542f30(0, 61) != 0)

func _h_monsters(p: int) -> int:
	for z in range(5):
		if m.u32(10557788 + (p & 1) * 3412 + z * 148) & 4095:
			return 1
	return 0


func f552390() -> int:
	return int(_h_monsters(0) != 0 or _h_monsters(1) != 0)


func f5523d0(e: int) -> int:
	return _h_monsters(1 - (m.u16(e + 2) & 1))


func f552410(e: int) -> int:
	var p: = 1 - (m.u16(e + 2) & 1)
	for z in range(5):
		var a: = 10557788 + p * 3412 + z * 148
		if (m.u32(a) & 4095) and not (m.u8(a + 6) & 2):
			return 1
	return 0


func f552460(e: int) -> int:
	var p: = m.u8(e + 2) & 1
	if m.u16(10557764 + p * 3412) < 1000:
		return 0
	return int(f56ba50(p, f401a70(m.u16(e)), 0) > 0)


func f552560(e: int) -> int:
	var p: = m.u8(e + 2) & 1
	var id: = s16(f401a70(m.u16(e)))
	var lp: = m.u16(10557764 + p * 3412)
	var fusion: = m.u8(10557769 + p * 3412)
	if id == 419:
		return int(lp > 4999 and fusion != 0 and f56e660(p) != 0 and f543330(p) != 0)
	if id == 505:
		return int(lp > 2999 and fusion != 0)
	return 0


func f552610(e: int, _unused: int, from_hand: int) -> int:
	if from_hand:
		return 0
	var v: = m.u16(e + 2)
	return (m.u16(10557794 + (v & 1) * 3412 + ((v >> 4) & 63) * 148) >> 12) & 1


func f552650() -> int:
	return int(f543480(1, 0, 1, 1) + f543480(0, 0, 1, 1) > 1)


func f552680(e: int, _unused: int, from_hand: int) -> int:
	if from_hand:
		return 0
	var v: = m.u16(e + 2)
	if (v & 64512) == 16384:
		var p: = m.u8(e + 6) & 1
		var a: = 10557788 + p * 3412 + m.u8(e + 7) * 148
		if (m.u32(a) & 4095) and not (m.u8(a + 6) & 1) and (v & 1) != m.u8(e + 6):
			return 1
	return int(f5431f0(v & 1, 1, 0) > 0)


func f5527d0(e: int) -> int:
	return int(f543480(1 - (m.u8(e + 2) & 1), 0, 0, 1) > 0)


func f5529b0(e: int, _unused: int, hand: int) -> int:
	var v: = m.u16(e + 2)
	var p: = v & 1
	var z: = (v >> 4) & 63
	if hand == 0 and s16(f5451f0(p, z)) == -1 and f543570(p) != -1:
		return (m.u16(10557794 + p * 3412 + z * 148) >> 12) & 1
	return 0


func f552a20(e: int, _unused: int, hand: int) -> int:
	if hand:
		return 0
	var v: = m.u16(e + 2)
	if ((v ^ m.u8(10564594)) & 1) != 0 or (v & 64512) != 2048:
		return 1
	return int( not (m.u8(10557795 + (v & 1) * 3412 + ((v >> 4) & 63) * 148) & 16) and f542f30(0, 1418) < 1 and f542f30(1, 1418) < 1)


func f552ab0(e: int, _unused: int, hand: int) -> int:
	var p: = m.u8(e + 2) & 1
	if hand or f543330(p) <= 1 or f542f30(0, 1418) >= 1 or f542f30(1, 1418) >= 1:
		return 0
	return int(f544a00(p, 737) != 0 and f544a00(p, 756) != 0 and f544a00(p, 800) != 0)


func f552b90(e: int) -> int:
	return int(m.u16(10557764 + (m.u8(e + 2) & 1) * 3412) > 999)


func f552cc0(e: int) -> int:
	var reason: = m.u16(e + 2) >> 10
	var p: = m.u8(e + 6)
	var z: = m.u8(e + 7)
	var a: = 10557788 + (p & 1) * 3412 + z * 148
	return int(reason > 4 and reason < 8 and (m.u32(a) & 4095) != 0 and (m.u8(a + 6) & 2) != 0 and f547c60(p, z) < 2001)


func f552eb0(e: int) -> int:
	var p: = m.u8(e + 2) & 1
	return int(f5431b0(p) >= 2 and f5431b0(1 - p) > 0)


func f552f00(e: int) -> int:
	var p: = m.u8(e + 2) & 1
	if f543330(p) == 0 or f56e660(p) == 0 or f543a30(0, 1026) >= 1 or f543a30(1, 1026) >= 1:
		return 0
	return int(f56ba50(p, f401a70(m.u16(e)), 0) > 0)


func f552f90(e: int) -> int:
	var p: = m.u8(e + 2) & 1
	if f542f30(1 - p, 1511) > 0:
		return 0
	return int(f56ba50(p, f401a70(m.u16(e)), 0) > 0)


func f553280(e: int, _unused: int, hand: int) -> int:
	return int(f5521a0(m.u8(e + 2) & 1, hand + 1) != 0)


func f5532b0(e: int) -> int:
	if f542f30(1 - (m.u8(e + 2) & 1), 1511) > 0:
		return 0
	return int(m.u8(10557768) != 0 or m.u8(10561180) != 0)


func f553300(e: int) -> int:
	var p: = m.u8(e + 2) & 1
	for i in range(m.u8(10557766 + p * 3412)):
		if ctype(m.u16(10559416 + p * 3412 + i * 4) & 4095) < 21:
			return 1
	return 0


func f553390(e: int) -> int:
	var p: = m.u8(e + 2) & 1
	return int(f5431b0(1 - p) != 0 and f543330(p) != 0)

func _h_chain_card_valid(other: int) -> bool:
	if other == 0:
		return false
	var v: = m.u16(other + 2)
	var speed: = (v >> 1) & 7
	return (v & 1008) <= 160 and speed != 3 and speed != 4


func f5533d0(e: int, other: int, hand: int) -> int:
	if hand:
		return 0
	var reason: = m.u16(e + 2) >> 10
	var a: = 10557788 + (m.u8(e + 6) & 1) * 3412 + m.u8(e + 7) * 148
	if reason > 30 and reason < 34 and (m.u32(a) & 4095):
		return 1
	return int(_h_chain_card_valid(other) and ctype(m.u16(other)) >= 21 and s16(f401a70(m.u16(other))) != 1539)


func f553490(e: int, other: int, hand: int) -> int:
	return int(hand == 0 and _h_chain_card_valid(other) and ctype(m.u16(other)) == 22 and f5521a0(m.u8(e + 2) & 1, 1) != 0 and s16(f401a70(m.u16(other))) != 1539)


func f553520(e: int, other: int, hand: int) -> int:
	return int(hand == 0 and _h_chain_card_valid(other) and ctype(m.u16(other)) == 21 and m.u16(10557764 + (m.u8(e + 2) & 1) * 3412) > 1000)


func f5535a0(e: int, _unused: int, hand: int) -> int:
	var p: = m.u8(e + 6)
	var z: = m.u8(e + 7)
	var reason: = m.u16(e + 2) >> 10
	if hand or reason <= 30 or reason >= 34 or z >= 11 or not (m.u32(10557788 + (p & 1) * 3412 + z * 148) & 4095):
		return 0
	var own: = m.u16(e + 2) & 1
	if p == own and f543400(own, z) == 0:
		return 0
	own = m.u8(e + 2) & 1
	if p != own and f543400(own, 4294967295) == 0:
		return 0
	return 1


func f553630(e: int) -> int:
	return int(m.u8(10557766 + (1 - (m.u16(e + 2) & 1)) * 3412) != 0)


func f553660(e: int) -> int:
	return int(f56ba50(m.u8(e + 2) & 1, f401a70(m.u16(e)), 0) > 0)


func f5536a0(e: int) -> int:
	var p: = m.u8(e + 2) & 1
	return int(f56e660(p) != 0 and (m.u8(10557781 + p * 3412) & 128) != 0 and f543330(p) != 0 and f56ba50(p, 1054, 0) != 0)


func f5538e0(e: int) -> int:
	var p: = m.u8(e + 2) & 1
	return int(f543400(p, 4294967295) != 0 and f543400(1 - p, 4294967295) != 0)


func f553920(e: int) -> int:
	if (m.u8(10564594) & 14) != 2:
		return 0
	var p: = m.u8(e + 2) & 1
	return int(f5431b0(p) >= 1 or f5431b0(1 - p) > 0)


func f553970(e: int, _unused: int, hand: int) -> int:
	if f5521a0(m.u8(e + 2) & 1, hand + 5) == 0:
		return 0
	for p in range(2):
		for z in range(11):
			if m.u32(10557788 + p * 3412 + z * 148) & 4095:
				return 1
	return 0


func f5539d0(e: int, _unused: int, hand: int) -> int:
	return int(f5521a0(m.u8(e + 2) & 1, hand + 2) != 0)


func f553a00(e: int) -> int:
	var p: = m.u8(e + 2) & 1
	return int(m.u16(10557764 + p * 3412) > f551230(p, m.u16(e)) and m.u8(10557766 + (1 - p) * 3412) != 0)


func f553a60(e: int, other: int, hand: int) -> int:
	if hand or other == 0:
		return 0
	var z: = (m.u16(other + 2) >> 4) & 63
	if z > 4 and z < 11 and ((m.u16(e + 2) ^ m.u16(other + 2)) & 1):
		return int(f554bc0(1073, m.u16(e + 2) & 1, other) > 0)
	return 0


func f553ac0(e: int) -> int:
	return int(m.u8(10557767 + (m.u8(e + 2) & 1) * 3412) > 4)


func f553ae0(e: int) -> int:
	var p: = 1 - (m.u8(e + 2) & 1)
	for i in range(m.u8(10557768 + p * 3412)):
		if ctype(m.u16(10560056 + p * 3412 + i * 4) & 4095) == 22:
			return 1
	return 0


func f553b80(e: int) -> int:
	var p: = m.u8(e + 2) & 1
	return int(f56e660(p) != 0 and f543330(p) != 0 and f56ba50(p, f401a70(m.u16(e)), 0) > 0)


func f553be0(e: int) -> int:
	var p: = 1 - (m.u16(e + 2) & 1)
	for z in range(5):
		var a: = 10557788 + p * 3412 + z * 148
		if (m.u32(a) & 4095) and (m.u8(a + 6) & 2):
			return 1
	return 0


func f553f80(e: int) -> int:
	var p: = m.u8(e + 2) & 1
	var count: = 0
	for i in range(m.u8(10557768 + p * 3412)):
		if ctype(m.u16(10560056 + p * 3412 + i * 4) & 4095) < 21:
			count += 1
		if count > 4:
			return 1
	return 0


func f554010() -> int:
	for z in range(5):
		for p in range(2):
			var a: = 10557788 + p * 3412 + z * 148
			if (m.u32(a) & 4095) and not (m.u8(a + 6) & 2):
				return 1
	return 0


func f554070(e: int) -> int:
	if f56e660(m.u8(e + 2) & 1) == 0:
		return 0
	for p in range(2):
		if f543330(p) == 0 or f56ba50(p, f401a70(m.u16(e)), 0) == 0:
			return 0
	return 1


func f5540d0(e: int) -> int:
	return f553b80(e) if m.u16(10557764 + (m.u8(e + 2) & 1) * 3412) >= 801 else 0


func f554130() -> int:
	return int(f5431f0(1, 1, 0) + f5431f0(0, 1, 0) > 1)


func f554160(e: int) -> int:
	var p: = m.u8(e + 2) & 1
	if m.u16(10557764 + p * 3412) < 1000:
		return 0
	for z in range(11):
		var a: = 10557788 + (1 - p) * 3412 + z * 148
		if (m.u32(a) & 4095) and not (m.u8(a + 6) & 2):
			return 1
	return 0


func f5541c0(e: int) -> int:
	return int(f5431f0(m.u8(e + 2) & 1, 1, 0) > 0)


func f5541f0(e: int) -> int:
	return int(f5431f0(1 - (m.u8(e + 2) & 1), 1, 0) > 0)


func f554220(e: int, _unused: int, cost: int) -> int:
	var p: = m.u8(e + 2) & 1
	return int(m.u8(10557766 + (1 - p) * 3412) != 0 and m.u8(10557766 + p * 3412) > (cost & 4294967295))


func f554270(e: int) -> int:
	var p: = m.u8(e + 2) & 1
	if f5431f0(1 - p, 0, 0) == 0:
		return 0
	return int(f542f30(p, 34) >= 1 or f542f30(p, 1210) >= 1 or f542f30(p, 2034) > 0)


func f5542f0(e: int) -> int:
	var p: = m.u8(e + 2) & 1
	return int(f543330(p) != 0 and f56e660(p) != 0 and not (m.u8(10557772 + p * 3412) & 16) and f56ba50(p, f401a70(m.u16(e)), 0) > 0)


func f554370(e: int) -> int:
	var p: = m.u8(e + 2) & 1
	return int(f5431f0(1 - p, 0, 0) != 0 and f5431f0(p, 0, 0) != 0)


func f5545b0(e: int) -> int:
	return int(f542f30(0, 1418) < 1 and f542f30(1, 1418) < 1 and f543010(m.u8(e + 2) & 1, 57) > 0)


func f554600(e: int) -> int:
	var p: = m.u8(e + 2) & 1
	return int( not (m.u8(10557772 + p * 3412) & 32) and f543330(p) > 3)


func f554640() -> int:
	return int((m.u8(10564594) & 14) == 4)


func f554650(e: int) -> int:
	return int(m.u16(10557764 + (1 - (m.u16(e + 2) & 1)) * 3412) < 3001)


func f554680(e: int, _unused: int, hand: int) -> int:
	var p: = m.u8(e + 2) & 1
	return int(hand == 0 and m.u8(10557766 + (1 - p) * 3412) > 5 and m.u8(10557766 + p * 3412) < 3)


func f5546e0(e: int) -> int:
	var base: = (m.u8(e + 2) & 1) * 3412
	if (m.u8(10564594) & 14) == 4 and not (m.u8(10557780 + base) & 2):
		return (m.u8(10557772 + base) >> 4 & 1) ^ 1
	return 0


func f554720(e: int) -> int:
	var p: = m.u8(e + 2) & 1
	if f5431b0(p) == 0:
		return 0
	for i in range(m.u8(10557766 + p * 3412)):
		if ((m.u32(f5419b0(p, 11, i)) >> 12) & 1) != p:
			return 0
	return 1


func f554b30(id: int, other: int, p: int, z: int) -> int:
	if other == 0 or (s16(id) == 1073 and ctype(m.u16(other)) != 22):
		return 0
	if f554910(m.u16(other)) != 0 and (m.u32(10557788 + (p & 1) * 3412 + z * 148) & 4095) and (p != m.u8(other + 12) or z != m.u8(other + 13)):
		return f56e5b0(other, p, z)
	return 0


func f554bc0(id: int, p: int, other: int) -> int:
	var count: = 0
	if (id & 65535) == 1073:
		for q in range(2):
			for z in range(5):
				if f554b30(id, other, q, z):
					count += 1
	elif (id & 65535) == 1317:
		for z in range(5):
			if f554b30(id, other, p, z):
				count += 1
	return count


func f554c60(e: int, other: int) -> int:
	var v: = m.u16(e + 2)
	if (v & 64512) == 16384 and m.u8(e + 6) != (v & 1):
		return int(f5431b0(v & 1) > 1)
	if other:
		var z: = (m.u16(other + 2) >> 4) & 63
		if z > 4 and z < 11 and ((m.u16(other + 2) ^ v) & 1):
			return int(f554bc0(1317, v & 1, other) > 0)
	return 0


func f554cf0() -> int:
	return int(f543330(1) + f543330(0) > 1)


func f554d60(e: int, _unused: int, hand: int) -> int:
	if hand:
		return 0
	var p: = m.u8(e + 2) & 1
	for i in range(m.u8(10557766 + p * 3412)):
		if ctype(m.u16(10559416 + p * 3412 + i * 4) & 4095) == 22:
			return 1
	return 0


func f554e00(e: int, _unused: int, hand: int) -> int:
	if hand or (m.u16(e + 2) & 64512) != 8192 or m.u8(e + 6) == (m.u16(e + 2) & 1):
		return 0
	var a: = 10557788 + (m.u8(e + 6) & 1) * 3412 + m.u8(e + 7) * 148
	if (m.u32(a) & 4095) and (m.u16(a + 6) & 1):
		return (m.u8(a + 6) >> 1 & 1) ^ 1
	return 0


func f554e70(e: int, _unused: int, hand: int) -> int:
	var p: = m.u8(e + 2) & 1
	if f543330(p) == 0:
		return 0
	var monsters: = 0
	var others: = 0
	for i in range(m.u8(10557766 + p * 3412)):
		var idx: = m.u16(10559416 + p * 3412 + i * 4) & 4095
		if ctype(idx) < 21:
			if f5421c0(idx) == 0:
				monsters += 1
		else:
			others += 1
	if hand != 0 and others != 0:
		others -= 1
	return int(monsters != 0 and others > 1)


func f554f50(e: int) -> int:
	var p: = m.u8(e + 2) & 1
	return int(f544be0(p) != 0 and f56ba50(p, 1421, 0) > 0)


func f554f90() -> int:
	return int(s16(f543fc0()) == 333)


func f554fa0(e: int, _unused: int, hand: int) -> int:
	var reason: = m.u16(e + 2) >> 10
	return f552390() if hand == 0 and reason > 4 and reason < 8 else 0


func f554fe0(e: int, other: int, hand: int) -> int:
	if hand or other or (m.u16(e + 2) & 64512) != 16384:
		return 0
	var p: = m.u8(e + 8)
	var a: = 10557788 + (p & 1) * 3412 + m.u8(e + 9) * 148
	return int((m.u32(a) & 4095) != 0 and p == (m.u16(e + 2) & 1) and f543010(p, 1405) > 0)

func _h_no_58a_candidate(e: int, id: int) -> int:
	return int(f542f30(0, 1418) < 1 and f542f30(1, 1418) < 1 and f56ba50(m.u8(e + 2) & 1, id, 0) > 0)


func f555060(e: int) -> int:
	return _h_no_58a_candidate(e, 1421)


func f5550b0(e: int) -> int:
	return int(f543400(m.u8(e + 2) & 1, 4294967295) > 1)


func f5550e0(e: int) -> int:
	return _h_no_58a_candidate(e, 1439)


func f555130(e: int) -> int:
	return int(m.u8(10557766 + (m.u8(e + 2) & 1) * 3412) > 1)


func f555160(e: int, _unused: int, hand: int) -> int:
	return int(hand == 0 and m.u8(10557766 + (m.u8(e + 2) & 1) * 3412) != 0)


func f5551a0() -> int:
	return int(f543480(1, 0, 0, 1) + f543480(0, 0, 0, 1) > 1)


func f5551d0(_e: int, other: int, hand: int) -> int:
	return int(hand == 0 and other != 0 and ctype(m.u16(other)) == 22 and f542f30(0, 1418) < 1 and f542f30(1, 1418) < 1 and s16(f401a70(m.u16(other))) != 1539)


func f555380(e: int) -> int:
	var v: = m.u16(e + 2)
	return int((v & 64512) == 16384 and m.u8(e + 6) != (v & 1) and f5431f0(1 - (v & 1), 1, 0) > 1)


func f5554c0(e: int, _unused: int, hand: int) -> int:
	if hand == 0 and (m.u16(e + 2) & 64512) == 14336 and (m.u8(e + 8) & 15) != (m.u16(e + 2) & 1):
		var v: = m.u8(e + 9)
		return m.u8(10557794 + (v & 1) * 3412 + (v >> 4) * 148) & 1
	return 0


func f555520(e: int) -> int:
	return int(f543010(0, 1107) < 1 and f543010(1, 1107) < 1 and f56ba50(m.u8(e + 2) & 1, 1549, 0) > 4)


func f555570(p: int, z: int) -> int:
	var a: = 10557788 + (p & 1) * 3412 + z * 148
	var idx: = m.u16(a) & 4095
	if idx == 0:
		return 0
	var id: = f401a70(idx)
	if id in [1241, 47, 573, 1257]:
		issue((32768 if p != 0 else 0) | 146, z, 1, 0)
		m.set_u32(a, m.u32(a) | 16384)
	f54e250(p, z, 1)
	return 0


func f555d30(e: int) -> int:
	var p: = m.u8(e + 2) & 1
	match m.u32(10575840) & 255:
		126:
			f542a20(p)
		127:
			f407580(p, -1, 170, 0)
			return 126
		128:
			if p == 0:
				f5417e0(245)
				f540d60(0, 0)
				return 127
	return 0


func f555db0(e: int) -> int:
	match m.u32(10575840) & 255:
		126:
			issue((m.u16(e + 2) << 15) | 96, 1, 0, 0)
		127:
			issue((m.u16(e + 2) << 15) | 214, 1, 0, 0)
			return 126
		128:
			return 127
	return 0



func f554e45(player_offset: int, entry: int, zone_offset: int) -> int:
	var v: = m.u16(10557794 + player_offset + zone_offset)
	return int((entry & 4095) != 0 and (v & 1) != 0 and (v & 2) == 0)


func f555c20(e: int) -> int:
	if not (m.u8(e + 4) & 4) and (m.u8(e + 10) & 7) == 2:
		var entry: = m.u32(e + 12)
		var idx: = entry & 4095
		var p: = m.u8(e + 2) & 1
		if f544a00(p, f401a70(idx)) > 0:
			issue(((entry >> 12) << 15) | 223, f401a70(idx), 0, 0)
			issue((m.u16(e + 2) << 15) | 210, m.u16(e + 12), 0, 0)
			issue((m.u16(e + 2) << 15) | 31, f401a70(idx), m.u8(10557766 + p * 3412), 0)
	return 0


func f555d00(e: int) -> int:
	if not (m.u8(e + 4) & 4):
		issue((m.u16(e + 2) << 15) | 96, 0, 0, 0)
	return 0


func f555e20(e: int) -> int:
	var p: = m.u8(e + 8)
	var z: = m.u8(e + 9)
	f54e340(m.u8(e + 6), m.u8(e + 7), 0)
	f54e340(p, z, 0)
	return 0


func f555e60(e: int) -> int:
	if (m.u8(e + 10) & 7) == 1:
		var p: = m.u8(e + 12)
		var z: = m.u8(e + 13)
		if (m.u16(10557788 + (p & 1) * 3412 + z * 148) & 4095) and f54ea40(p, z) != 0:
			var v: = m.u16(e + 2)
			f54c860(v & 1, m.u16(e), (((v >> 4) & 63) << 8) | (v & 1), 3)
	return 0


func f555ee0(e: int) -> int:
	var p: = 1 - (m.u8(e + 2) & 1)
	var count: = f543480(p, 0, 0, 1)
	if not (m.u8(e + 4) & 4) and count > 0:
		f54ef90(p, count * 500)
	return 0


func f551a40(e: int, other: int, hand: int) -> int:
	var idx: = m.u16(e)
	var row: = f56e540(idx)
	if f583e00(idx) != 0:
		return 0
	if other:
		var speed: = f551990(idx)
		if speed < f551990(m.u16(other)) or speed == 1:
			return 0
	if (m.u16(e + 2) & 64512) == 17408:
		var id: = f401a70(idx)
		if not (id in [1099, 650, 657, 688, 1015, 1016, 1075, 1076, 1082, 1314, 1178, 1203, 1204, 1415, 1534]):
			return 0
	var p: = m.u8(e + 2) & 1
	var cost: = f551230(p, idx)
	if hand:
		cost += (f542f30(1, 1078) + f542f30(0, 1078)) * 500
	if m.u16(10557764 + p * 3412) <= cost or row < 0:
		return 0
	var target_fn: = effect_column(row, 8)
	var condition_fn: = effect_column(row, 12)
	if condition_fn and invoke_original(condition_fn, [e, other, hand]) == 0:
		return 0
	if target_fn == 0:
		return 1
	for q in range(2):
		for z in range(11):
			if invoke_original(target_fn, [e, (z << 8) | q]):
				return 1
	return 0


func f551dc0(other: int, p: int, z: int) -> int:
	var a: = 10557788 + (p & 1) * 3412 + z * 148
	var flags: = m.u8(a + 6)
	var idx: = m.u16(a) & 4095
	var e: = m.local(20)
	m.copy(e, other, 20)
	var v: = m.u16(e + 2)
	v = (v & 64526) | (p & 1) | ((z << 4) & 1008)
	m.set_u16(e + 2, v)
	if idx == 0:
		return 0
	m.set_u16(e, idx)
	if ctype(idx) < 21 or f551990(idx) < f551990(m.u16(other)) or f551d40(p, z):
		return 0
	var id: = f401a70(idx)
	if not (id in [1428, 1017, 1324, 1532]) and (flags & 2):
		return 0
	if p == 0:
		f4437a0(4)
	var marks: = m.u16(a + 142)
	if (marks & 512) and not (marks & 1024) and (ctype(idx) != 21 or (f542f30(0, 751) == 0 and f542f30(1, 751) == 0)):
		return f551a40(e, other, 0)
	return 0


func f551f50(other: int, p: int, i: int) -> int:
	var idx: = m.u16(10559416 + (p & 1) * 3412 + i * 4) & 4095
	var e: = m.local(20)
	m.copy(e, other, 20)
	m.set_u32(e + 2, (m.u32(e + 2) & 4294966462) | (p & 1) | 176)
	m.set_u16(e, idx)
	if ctype(idx) == 22 and csub(idx) == 5 and f551990(m.u16(other)) <= f551990(idx):
		if f5435a0(p, idx) != 0 and (m.u8(10564594) & 1) == p and f542f30(0, 1180) == 0 and f542f30(1, 1180) == 0:
			return f551a40(e, other, 1)
	return 0


func f552090(other: int, p: int) -> int:
	for z in range(5, 10):
		if f551dc0(other, p, z):
			return 1
	if p == (m.u8(10564594) & 1):
		for i in range(m.u8(10557766 + (p & 1) * 3412)):
			if f551f50(other, p, i):
				return 1
	elif ctype(m.u16(other)) == 22:
		for z in range(5):
			var a: = 10557788 + (p & 1) * 3412 + z * 148
			var idx: = m.u16(a) & 4095
			if (m.u8(a + 6) & 2) and idx != 0 and f551d40(p, z) == 0 and s16(f401a70(idx)) == 1525:
				return 1
	return 0


func f5521a0(p: int, count: int) -> int:
	var n: = m.u8(10557766 + (p & 1) * 3412)
	if f542f30(1, 1180) + f542f30(0, 1180) == 0:
		return int(count <= n)
	for i in range(n):
		if ctype(m.u16(10559416 + (p & 1) * 3412 + i * 4) & 4095) != 22:
			count -= 1
	return int(count < 1)


func f5524b0(e: int, _unused: int, hand: int) -> int:
	var v: = m.u16(e + 2)
	if hand or ((v ^ m.u8(10564594)) & 1) != 0 or (v & 64512) != 2048 or not (m.u8(10557794 + (v & 1) * 3412 + ((v >> 4) & 63) * 148) & 2):
		return 0
	var count: = 0
	for p in range(2):
		for z in range(5):
			if f550400(e, (z << 8) | p):
				count += 1
				if count > 1:
					return 1
	return 0

func _h_small_monster(e: int) -> int:
	var p: = m.u8(e + 2) & 1
	var tmp: = m.local(12)
	for z in range(5):
		var idx: = m.u16(10557788 + p * 3412 + z * 148) & 4095
		if idx and ctype(idx) < 21:
			f546470(p, z, tmp)
			if _s32c(m.u32(tmp + 4)) < 1001 and (m.u8(tmp + 2) & 224) == 64:
				return 1
	return 0


func f552700(e: int) -> int:
	return _h_small_monster(e) if f542f30(0, 1418) < 1 and f542f30(1, 1418) < 1 else 0


func f55272f(e: int) -> int:
	return _h_small_monster(e)


func f552800(e: int, other: int, hand: int) -> int:
	if hand or other == 0 or ((m.u8(other + 2) ^ m.u8(e + 2)) & 1) == 0:
		return 0
	var id: = f401a70(m.u16(other))
	var p: = m.u16(e + 2) & 1
	var own_z: = (m.u16(e + 2) >> 4) & 63
	if id in [1061, 1062, 1067, 671]:
		for z in range(5, 10):
			var idx: = m.u16(10557788 + p * 3412 + z * 148) & 4095
			if idx != 0 and z != own_z and ctype(idx) == 21:
				return 1
	elif id in [1079, 1134, 1135, 83, 223, 1004]:
		var q: = m.u8(other + 12)
		var z: = m.u8(other + 13)
		var idx: = m.u16(10557788 + (q & 1) * 3412 + z * 148) & 4095
		return int(idx != 0 and (q != p or z != own_z) and ctype(idx) == 21)
	return 0


func f552bb0(e: int) -> int:
	var p: = m.u8(e + 2) & 1
	if f543330(p) == 0 or f56e660(p) == 0 or (f543010(0, 740) < 1 and f543010(1, 740) < 1):
		return 0
	for i in range(m.u8(10557766 + p * 3412)):
		var idx: = m.u16(10559416 + p * 3412 + i * 4) & 4095
		if ctype(idx) == 1 and (f541ce0(f401a70(idx)) == 0 or f542fb0(p) != 0):
			return 1
	return 0


func f552d30(e: int) -> int:
	var reason: = m.u16(e + 2) >> 10
	if reason != 5 and reason != 6:
		return 0
	var p: = m.u8(e + 6)
	var z: = m.u8(e + 7)
	var a: = 10557788 + (p & 1) * 3412 + z * 148
	if not (m.u32(a) & 4095) or not (m.u8(a + 6) & 2) or p == (m.u16(e + 2) & 1):
		return 0
	match s16(f401a70(m.u16(e))):
		680:
			return int(f547c80(p, z) < 501)
		681:
			return int(f547c60(p, z) < 501)
		1002:
			return int(f547c60(p, z) > 999)
	return 0


func f552e00(e: int) -> int:
	var p: = m.u8(e + 2) & 1
	if p == 0:
		f4437a0(14)
	if f56e660(p) == 0:
		return 0
	var tmp: = m.local(8)
	for i in range(m.u8(10557769 + p * 3412)):
		if f563e50(p, m.u16(10560376 + p * 3412 + i * 4) & 4095, tmp):
			return 1
	return 0


func f552ff0(e: int, _unused: int, hand: int) -> int:
	var p: = m.u16(e + 2) & 1
	if hand or m.u16(10557764 + p * 3412) <= 499:
		return 0
	var turn: = m.u8(10564594)
	if ((p ^ turn) & 1) == 0:
		var phase: = (turn >> 1) & 7
		if phase != 2 and phase != 4:
			return 0
	elif (turn & 14) != 6:
		return 0
	if f56e600(p) == 0:
		return 0
	for i in range(m.u8(10557766 + p * 3412)):
		var idx: = m.u16(10559416 + p * 3412 + i * 4) & 4095
		if f57a490(p, idx) != 0 and f5421c0(idx) == 0:
			return 1
	return 0


func f551450(e: int) -> int:
	var p: = m.u8(e + 2) & 1
	var tmp: = m.local(12)
	if p:
		for z in range(5):
			var idx: = m.u16(f5419b0(p, z, 0)) & 4095
			if idx != 0 and ctype(idx) < 21:
				f546470(p, z, tmp)
				if _s32c(m.u32(tmp + 4)) < 1001 and (m.u8(tmp + 2) & 224) == 64:
					f54ea40(p, z)
					return 1
		return 0
	if m.u8(10575844) == 0:
		f5417e0(17)
		m.set_u8(10575844, 1)
	elif m.u8(10575844) == 1:
		if f57a060(240):
			var z: = m.u32(10576300)
			f546470(p, z, tmp)
			if _s32c(m.u32(tmp + 4)) < 1001 and (m.u8(tmp + 2) & 224) == 64 and f579890():
				f54ea40(p, z)
				return 1
		if m.u32(10556584) & 258:
			m.set_u8(10575844, 0)
	return 0


func f551670(e: int) -> int:
	var id: = s16(f401a70(m.u16(e)))
	if (m.u8(e + 2) & 1) and id != 1031:
		f53e950(1)
		return 1
	if m.u8(10575844) == 0:
		f5417e0(18)
		m.set_u8(10575844, 1)
	elif m.u8(10575844) == 1 and f57a060(240):
		var p: = m.u32(10576292)
		var z: = m.u32(10576300)
		if (id != 1031 or m.u8(e + 6) != p or m.u8(e + 7) != z) and f579890():
			f54ea40(p, z)
			return 1
	return 0


func f551740() -> int:
	if m.u8(10575844) == 0:
		dialog_format(19, [{"card": f401ad0(57)}])
		m.set_u8(10575844, 1)
	elif m.u8(10575844) == 1 and f57a060(224):
		var p: = m.u32(10576292)
		var z: = m.u32(10576300)
		var a: = 10557788 + (p & 1) * 3412 + z * 148
		var idx: = m.u16(a) & 4095
		if idx != 0 and (m.u8(a + 6) & 2) and s16(f401a70(idx)) in [57, 1901] and f579890():
			f54ea40(p, z)
			return 1
	return 0


func f551840() -> int:
	if m.u8(10575844) == 0:
		f5417e0(20)
		m.set_u8(10575844, 1)
	elif m.u8(10575844) == 1 and f57a060(1):
		var p: = m.u32(10576292)
		var i: = m.u32(10576300)
		var idx: = m.u16(10559416 + (p & 1) * 3412 + i * 4) & 4095
		if ctype(idx) == 22 and f579890():
			f54e680(p, i, 0, 1)
			return 1
	return 0



func f553710(e: int, _unused: int, hand: int) -> int:
	var p: = m.u8(e + 2) & 1
	f5431b0(p)
	f5431b0(1 - p)
	if hand or m.u8(e + 6) == p or (m.u16(e + 2) & 64512) != 16384:
		return 0
	var id: = f401a70(m.u16(e))
	match id:
		960, 1415, 1098, 1214, 1424:
			return 1
		990:
			return int(m.u8(e + 9) <= 4 and f5431b0(p) != 0 and f543330(p) != 0 and f5431f0(1 - p, 1, 0) > 1)
		945:
			return int(m.u8(e + 9) <= 4 and f5431b0(p) != 0 and f543330(p) >= 2 and f56ba50(p, 945, 0) > 1)
		1056, 685:
			for z in range(10):
				var a: = 10557788 + (1 - p) * 3412 + z * 148
				if (m.u32(a) & 4095) and not (m.u8(a + 6) & 1):
					return 1
	return 0


func f553c30(e: int, other: int, hand: int) -> int:
	if hand:
		return 0
	var p: = m.u16(e + 2) & 1
	var q: = m.u8(e + 6)
	var r: = m.u16(e + 2) & 64512
	match f401a70(m.u16(e)):
		1134:
			return int(q == p and r == 20480)
		1135:
			return int(q == p and r == 21504)
		1136:
			return int(r == 25600)
		1137:
			return int(other != 0 and ctype(m.u16(other)) == 22 and s16(f53b880(m.u16(other))) == 2)
		1138:
			return int(other != 0 and ctype(m.u16(other)) == 22 and s16(f53b880(m.u16(other))) == 4)
		1139:
			return int(other != 0 and ctype(m.u16(other)) == 21 and s16(f53b880(m.u16(other))) == 4)
		1140, 1304:
			var reason: = m.u16(e + 2) >> 10
			if reason < 13 or reason > 15:
				return 0
			return int(m.u8(e + 8) == p) if reason == 15 else int((m.u8(e + 8) & 15) == p)
		1141:
			return int(q != p and f542e60(1 - p, 1141, 4294967295) <= 0 and r == 26624)
		1142:
			return int(q == p and f542e60(1 - p, 1142, 4294967295) <= 0 and r == 29696)
		1149:
			return int(q == p and r == 27648)
		1301:
			var reason: = m.u16(e + 2) >> 10
			if reason == 30:
				return int(q == p)
			if reason == 19:
				return int(q == p or m.u8(e + 8) == p)
	return 0


func f5543c0(e: int) -> int:
	var p: = m.u8(e + 2) & 1
	if (m.u8(10564594) & 14) != 4 or f5431b0(1 - p) == 0 or f542f30(0, 1418) >= 1 or f542f30(1, 1418) >= 1:
		return 0
	if p == 0:
		for z in range(5):
			var a: = 10557788 + z * 148
			var idx: = m.u16(a) & 4095
			if idx and (m.u8(a + 6) & 2) and s16(f401a70(idx)) in [88, 261, 511]:
				return 1
	if (m.u8(10557772 + p * 3412) & 16) or f544280(1 - p, 4294967295) == 0:
		return 0
	for i in range(m.u8(10557766 + p * 3412)):
		var idx: = m.u16(10559416 + p * 3412 + i * 4) & 4095
		var level: = (f401a20(idx) >> 25) & 15
		if ctype(idx) < 21 and f5421c0(idx) == 0 and level > 4:
			if level < 7:
				if f543360(p) != -1:
					return 1
			elif f544280(p, 4294967295) > 0:
				return 1
	return 0


func f555240(e: int, _unused: int, hand: int) -> int:
	if hand:
		return 0
	for target_p in range(2):
		for target_z in range(5):
			var a: = 10557788 + target_p * 3412 + target_z * 148
			if not (m.u32(a) & 4095) or not (m.u8(a + 6) & 2):
				continue
			for p in range(2):
				for z in range(5, 10):
					var valid: = f550b10(e, (z << 8) | p)
					var accepts: = f545fb0(p, z, target_p, target_z)
					var old: = s16(f546020(p, z))
					if old != ((target_z << 8) | target_p) and accepts != 0 and valid != 0:
						return 1
	return 0


func f5553d0(e: int, other: int, hand: int) -> int:
	if hand or other:
		return 0
	return f5553e3(e)


func f5553e3(e: int) -> int:
	var p: = m.u8(e + 2) & 1
	if f542f30(1 - p, 1511) >= 1:
		return 0
	var amount: = f544b70(p)
	if amount == 0:
		return 0
	for q in range(2):
		for z in range(5):
			var a: = 10557788 + q * 3412 + z * 148
			var idx: = m.u16(a) & 4095
			if idx and (m.u8(a + 6) & 2):
				var prop: = f401a20(idx)
				var typ: = (prop >> 20) & 31
				var level: = (prop >> 25) & 15
				if typ > 20 and typ < 24:
					level = 0
				elif typ == 24:
					level = 10
				if level <= amount:
					return 1
	return 0


func f555620(e: int) -> int:
	if m.u8(e + 4) & 4:
		return 0
	var state: = m.u32(10575840) & 255
	if state != 127:
		if state != 128:
			return 0
		var found: = false
		for p in range(2):
			for z in range(5, 10):
				var a: = 10557788 + p * 3412 + z * 148
				var idx: = m.u16(a) & 4095
				if idx and (m.u8(a + 6) & 2) and s16(f401a70(idx)) == 328:
					f54e250(p, z, 1)
					found = true
		return 127 if found else 1
	for p in range(2):
		for z in range(5):
			var a: = 10557788 + p * 3412 + z * 148
			if (m.u32(a) & 4095) and (m.u16(a + 6) & 3) == 3 and s16(f545c40(p, z)) == 1:
				f54e660(p, z, 0, 0)
	return 1


func f555730(e: int) -> int:
	if m.u8(e + 4) & 4:
		return 0
	var p: = m.u16(e + 2) & 1
	var state: = m.u32(10575840) & 255
	match state:
		100:
			issue((m.u16(e + 2) << 15) | 96, 0, 0, 0)
			return 1
		119:
			if p != 0 and m.u8(10557767 + p * 3412) != 0:
				f407580(p, 13, 0, 0)
		120:
			if p != 0 and m.u8(10557767 + p * 3412) != 0:
				f5417e0(249)
			return 119
		126:
			var entry: = f4073b0()
			var idx: = m.u16(entry) & 4095
			if f54dc60(p, f401a70(idx)) != 0:
				f54ef30(p, idx)
				issue((m.u16(e + 2) << 15) | 31, f401a70(idx), m.u8(10557766 + p * 3412), 0)
		127:
			f407580(p, -1, f401a70(m.u16(e)), 0)
			return 126
		128:
			var n: = f56ba50(p, f401a70(m.u16(e)), 0)
			if n == 0:
				f5417e0(21)
				return 120 if p != 0 else 100
			if p:
				f57d330(m.u16(e))
				f4073a0(m.u16(10571522))
				return 126
			f5417e0(22)
			return 127
		_:
			return 0
	return 100


func f555980(e: int) -> int:
	if m.u8(e + 4) & 4:
		return 0
	var v: = m.u16(e + 2)
	var p: = v & 1
	var z: = (v >> 4) & 63
	var a: = 10557788 + p * 3412 + z * 148
	if (m.u32(a) & 4095) and (m.u8(a + 6) & 2):
		issue((v << 15) | 148, z, 0, 0)
		for q in range(2):
			for target in range(5):
				var b: = 10557788 + q * 3412 + target * 148
				if (m.u32(b) & 4095) and (m.u8(b + 6) & 2) and s16(f545c40(q, target)) == 2:
					f54c860(p, (z << 8) | p, (target << 8) | q, 2)
	return 0


func f555a80(e: int) -> int:
	if not (m.u8(e + 4) & 4) and (m.u8(e + 10) & 7) == 1:
		var p: = m.u8(e + 12)
		var z: = m.u8(e + 13)
		var a: = 10557788 + (p & 1) * 3412 + z * 148
		var idx: = m.u16(a) & 4095
		if idx:
			if not (m.u8(a + 6) & 2):
				var flag: = 32768 if p != 0 else 0
				issue(flag | 128, z, 0, 0)
				f54ef30(p, idx)
				issue(flag | 241, 15, 0, 0)
				if ctype(idx) == 21:
					f54e250(p, z, 1)
				else:
					issue(flag | 128, z, 0, 0)
			elif ctype(idx) == 21:
				f54e250(p, z, 1)
	return 0


func f555b70(e: int) -> int:
	if (m.u8(e + 10) & 7) == 1:
		var p: = m.u8(e + 12)
		var z: = m.u8(e + 13)
		if m.u16(10557788 + (p & 1) * 3412 + z * 148) & 4095:
			var damage: = 0
			var id: = s16(f401a70(m.u16(e)))
			if id == 88:
				damage = f53fbd0(f547c60(p, z))
			elif id == 511:
				damage = 500
			if f54ea40(p, z):
				f54ef90(1 - (m.u8(e + 2) & 1), damage)
	return 0


func f555f40(e: int) -> int:
	var v: = m.u16(e + 2)
	var p: = v & 1
	var z: = (v >> 4) & 63
	if not (m.u32(10557788 + p * 3412 + z * 148) & 4095):
		return 0
	if f54fc80(e, m.u16(e + 12)) == 0:
		m.set_u8(e + 4, m.u8(e + 4) | 8)
		return 0
	if ctype(m.u16(e)) == 21 and (m.u16(e + 4) & 4):
		m.set_u16(e + 4, m.u16(e + 4) | 8)
		return 0
	var origin: = (z << 8) | p
	if (m.u8(e + 10) & 7) == 1:
		f54e730(p, origin, m.u16(e + 12))
	elif s16(f401a70(m.u16(e))) == 962 and (m.u8(e + 10) & 7) == 2:
		f54e730(p, origin, m.u16(e + 12))
		issue((v << 15) | 136, z, m.u16(e + 14), 0)
	return 0


func f556070(e: int, _unused: int) -> int:
	var v: = m.u16(e + 2)
	if (v & 14) != 6:
		return f555f40(e)
	match m.u32(10575840) & 255:
		125:
			if f54ea40(m.u8(e + 12), m.u8(e + 13)):
				issue((v << 15) | 208, f401a70(m.u16(e)), 0, 0)
		126:
			return 126 - int(invoke_original(5657472, [e, 0]) != 0)
		127:

			if m.u16(10576248) != 0:
				m.set_u8(10575845, 0)
				return 126
		128:
			if v & 1:
				return 0
			if f543400(v & 1, 4294967295):

				dialog_format(23, [{"card": f401ad0(303)}])
				f540d60(1, 0)
				return 127

		_:
			return 0
	return 100




func f53fbf0(value: int) -> int:
	return int((value * 5 + 4) / 10)



func f5547b0(index: int) -> int:
	var id: = f401a70(index) & 65535
	if id in [1058, 656, 657, 318, 650, 651, 653, 1042, 1046, 1047, 1012, 1013, 
			667, 962, 1448, 1449, 1450, 1540, 1548, 1550, 1422, 1313, 1419, 1420, 
			1182, 1060, 1068]:
		return 1
	if (id >= 320 and id < 328) or (id >= 300 and id < 317):
		return 1
	return 0



func f552600(_e: int, _unused: int, hand: int) -> int:
	return int(hand != 0)



func f552b60(e: int, _unused: int, hand: int) -> int:
	if hand:
		return 0
	return int((m.u16(e + 2) & 64512) == 19456)




func f5530f0(e: int, other: int, hand: int) -> int:
	if hand or other == 0 or ((m.u8(e + 2) ^ m.u8(other + 2)) & 1) == 0:
		return 0
	var target: = f401a70(m.u16(other)) & 65535
	match f401a70(m.u16(e)) & 65535:
		1062:
			return int(target == 671)
		1019:
			return int(target == 335)
		1021:
			return int(target == 1008)
		1022:
			return int(target == 336)
		1247:
			return int(target in [968, 1006, 1007, 1010, 1025, 1039, 1070, 1071, 1081]
				or (target >= 337 and target < 346))
		1531:
			return int(ctype(m.u16(other)) == 22 and f554910(m.u16(other)) != 0)
	return 0




func f554100(e: int) -> int:
	if (m.u16(e + 2) & 64512) != 13312:
		return 0
	return int((m.u8(e + 8) & 15) != (m.u16(e + 2) & 1))




func f554d10(_e: int, other: int, hand: int) -> int:
	if hand or other == 0 or ctype(m.u16(other)) != 22:
		return 0
	return int((f401a70(m.u16(other)) & 65535) != 1539)



func f554910(index: int) -> int:
	if f5547b0(index) != 0:
		return 1
	var id: = f401a70(index) & 65535
	if id in [1211, 1027, 1043, 1072, 1075, 1076, 1082, 1157, 1023, 939, 319, 348, 
			684, 990, 1015, 1016, 1451, 1527, 1529, 1532, 1534, 1546, 1415, 1220, 
			1244, 1248, 1301, 1316, 1319]:
		return 1
	return 0




func f56e5b0(e: int, p: int, z: int) -> int:
	if e == 0:
		return 0
	var row: = f56e540(m.u16(e))
	if row < 0 or effect_column(row, 8) == 0:
		return 1
	return invoke_original(effect_column(row, 8), [e, ((z & 255) << 8) | (p & 255)])
