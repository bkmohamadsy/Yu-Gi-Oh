class_name JoeyPortZE
extends JoeyPortZD




func _je_p(at: int) -> int:
	return m.u8(at + 2) & 1


func _je_local(index: int, p: int, z: int, entry: int) -> int:
	var at: = m.local(20)
	m.set_u16(at, index)
	m.set_u16(at + 2, (p & 1) | ((z & 31) << 1))
	m.set_u16(at + 4, JoeyMem.ident(entry) << 5)
	return at


func _je_chosen(p: int, z: int, index: int, entry: int, hand: bool = false) -> void :
	m.set_u16(10844168, m.u16(10844168) & 255)
	m.set_u16(10844162, index)
	m.set_u8(10844174, JoeyMem.ident(entry))
	var high: = 5632 if hand else (z / 5) * 2560
	m.set_u16(10844170, (m.u16(10844170) & 255 | ((p & 1) << 8)) ^ high)
	m.set_u8(10844172, z if hand else z % 5)
	m.set_u32(10844164, (m.u32(10844164) & 4294967199) | 26)


func f5b1610(p: int, index: int, count: int, refs: int) -> int:
	for i in range(maxi(0, count)):
		m.clear(JoeyMem.zone(m.u8(refs + i * 2), m.u8(refs + i * 2 + 1)), 144)
	var z: = _s32(f56a030(p))
	var at: = JoeyMem.zone(p, z)
	m.set_u32(at, m.u32(at) ^ ((m.u32(at) ^ index) & 4095))
	m.set_u16(at + 6, (m.u16(at + 6) & 65534) | 2)
	return z


func f5b16c0(p: int) -> int:
	var best_field: = _s32(f5ae9c0(p, 4294967295, 1))
	if best_field == -1 and f56a000(p):
		var q: = 1 - p
		if _s32(f569d50(q)) > 0:
			for id in [500, 540]:
				var hand: = f56d340(p, id)
				if _s32(hand) >= 0:
					return hand
		for pair in [[22, 427], [21, 101]]:
			if _s32(f56a8e0(p, pair[0])) > 0:
				var hand: = f56d340(p, pair[1])
				if _s32(hand) >= 0:
					return hand
		var own_hand: = m.u8(JoeyMem.pl(p) + 8)
		if own_hand < 3 or own_hand + 2 < m.u8(JoeyMem.pl(q) + 8):
			for id in [539, 590]:
				var hand: = f56d340(p, id)
				if _s32(hand) >= 0:
					return hand
		for pair in [[347, 582], [328, 39]]:
			if _s32(f5699a0(q, pair[0])) > 0:
				var hand: = f56d340(p, pair[1])
				if _s32(hand) >= 0:
					return hand
		if _s32(f56a320(q, 0, 0, 1)) > 1:
			var hand: = f56d340(p, 265)
			if _s32(hand) >= 0:
				return hand
		if _s32(f56aa50(q, 0)) > 1:
			var hand: = f56d340(p, 585)
			if _s32(hand) >= 0:
				return hand
		if _s32(f56aa50(q, 0)) > 0:
			var hand: = f56d340(p, 223)
			if _s32(hand) >= 0:
				return hand
		if _s32(f5afe90(p)) < 0:
			for id in [1163, 1106]:
				var hand: = f56d340(p, id)
				if _s32(hand) >= 0:
					return hand
	var opponent: = 0
	for z in range(5):
		opponent = maxi(opponent, _s32(f56f690(1 - p, z)))
	var best: = _s32(f5affd0(p, p, 4294967295, 1, 0))
	var chosen: = -1
	for i in range(m.u8(JoeyMem.pl(p) + 8)):
		var index: = m.u16(JoeyMem.pl(p) + 1748 + i * 4) & 4095
		var value: = maxi(f402800(index) & 65535, f4027b0(index) & 65535)
		if f5aab90(p, index) and f5ae3e0(p, 2, f4022e0(index)) == 0:
			if (best < value and opponent <= value) or (best_field != -1 and (f4026c0(index) & 65535) > 4):
				if ((f4026c0(index) & 65535) > 4 or f56a000(p)) and f5aee70(p, index, 0):
					chosen = i
					best = value
	if chosen >= 0:
		return chosen
	if f56a000(p):
		var danger: = f5b3d30(p)
		for i in range(m.u8(JoeyMem.pl(p) + 8)):
			var index: = m.u16(JoeyMem.pl(p) + 1748 + i * 4) & 4095
			if (f4026c0(index) & 65535) < 5 and f5aab90(p, index):
				if f5ae3e0(p, 2 - int(danger != 0), f4022e0(index)) == 0:
					return i
	return 4294967295


func f5b1b50(at: int) -> int:
	return (m.u16(at + 2) ^ m.u16(JoeyMem.TURN)) & 1


func f5b1b70(at: int) -> int:
	return int(m.u16(JoeyMem.pl(1 - _je_p(at)) + 4) <= m.u16(at + 18) or m.u16(at + 18) <= m.u16(at + 16))


func f5b1bb0(at: int) -> int:
	var q: = 1 - _je_p(at)
	for z in range(5, 10):
		var card: = m.u32(JoeyMem.zone(q, z)) & 4095
		if card and m.u8(JoeyMem.zone(q, z) + 6) & 2 and f598b50(q, z, card):
			return 1
	return 0


func f5b1c30(at: int) -> int:
	for i in range((m.u32(10837140) >> 8) & 127):
		var event: = m.u32(10837160 + i * 4)
		if m.u8(10837142 + i) == 21:
			var ref: = f5687d0(event & 255)
			if ref != 4096:
				var card: = m.u32(f5700f0(ref & 255, (ref >> 8) & 255, ref >> 16))
				if (event >> 8) & 1 == _je_p(at) and (f4026c0(card & 4095) & 65535) > 4:
					return 1
				if s16(f4022e0(card & 4095)) in [47, 573] and (card >> 12) & 1 == _je_p(at):
					return 1
	return 0


func f5b1d30(at: int) -> int:
	return int(_s32(f569d50(1 - _je_p(at))) > 0)


func f5b1d60(at: int) -> int:
	var attribute: = 0
	var q: = 1 - _je_p(at)
	for z in range(5):
		var card: = m.u32(JoeyMem.zone(q, z)) & 4095
		if card and m.u8(JoeyMem.zone(q, z) + 6) & 2:
			var value: = f402650(card) & 65535
			if value != attribute and value < 7:
				if attribute != 0:
					return 1
				attribute = value
	return 0


func f5b1e00(at: int) -> int:
	var p: = _je_p(at)
	return int( not (_s32(f5aef10(p)) < 2 and m.u16(JoeyMem.pl(p) + 4) > 1000 and m.u16(at + 16) < 1500))


func f5b1e50(at: int) -> int:
	var p: = _je_p(at)
	if m.u8(JoeyMem.TURN) & 1 == 1 - p and m.u8(JoeyMem.TURN) & 14 == 0:
		if _s32(f5afe90(p)) < 1 and f569d90(1 - p, 1, 1):
			return 1
	return 0


func f5b1eb0(at: int) -> int:
	return int(_s32(f569d50(_je_p(at))) < _s32(f569d50(1 - _je_p(at))))


func f5b1ef0(at: int) -> int:
	return f56ce40(1 - _je_p(at), 1)


func f5b1f10(at: int) -> int:
	if m.u8(JoeyMem.TURN) & 14 == 10:
		for z in range(5, 11):
			var zone: = JoeyMem.zone(1 - _je_p(at), z)
			if m.u32(zone) & 4095 and m.u8(zone + 7) & 4 == 0:
				return 1
	return 0


func f5b1f70(at: int) -> int:
	var p: = _je_p(at)
	var out: = m.local(8)
	f5aff10(1 - p, out, out + 4, 1)
	var score: = _s32(m.u32(out))
	var life: = m.u16(JoeyMem.pl(p) + 4)
	var enemy: = m.u16(JoeyMem.pl(1 - p) + 4)
	if score >= 0 and score < life:
		if enemy <= score or (score > 1499 and enemy - score < life):
			return 1
	f5aff10(p, out, out + 4, 1)
	score = _s32(m.u32(out))
	return int(score >= 0 and score < life and enemy <= score)


func f5b2090(at: int) -> int:
	var p: = _je_p(at)
	if m.u16(JoeyMem.pl(1 - p) + 4) <= _s32(f569d50(1 - p)) * 500:
		return 1
	return int(_s32(f569d50(1 - p)) > 1)


func f5b2110(at: int) -> int:
	var p: = _je_p(at)
	if _s32(f569d90(1 - p, 0, 0)) + _s32(f569d90(p, 0, 0)) > 2:
		return f5aef10(p)
	return 0


func f5b2160(at: int) -> int:
	var count: = 0
	for p in range(2):
		for z in range(5):
			var card: = m.u32(JoeyMem.zone(p, z)) & 4095
			if card and f567990(card):
				count += 1
	var p: = _je_p(at)
	if m.u16(JoeyMem.pl(1 - p) + 4) <= count * 500:
		return 1
	count = 0
	for z in range(5):
		var enemy: = JoeyMem.zone(1 - p, z)
		if m.u32(enemy) & 4095 and m.u8(enemy + 6) & 2 == 0:
			count += 1
		var own: = JoeyMem.zone(p, z)
		if m.u32(own) & 4095 and m.u8(own + 6) & 2 == 0 and f567620(m.u16(own) & 4095, 4294967295):
			return 0
	return int(count > 0)


func f5b22a0(at: int) -> int:
	var p: = _je_p(at)
	for z in range(5):
		var zone: = JoeyMem.zone(p, z)
		if m.u32(zone) & 4095 and m.u8(zone + 6) & 2 and _s32(f56aa70(p, z)) > 0:
			return 1
	return 0


func f5b2310(at: int) -> int:
	for i in range((m.u32(10837140) >> 8) & 127):
		var kind: = m.u8(10837142 + i)
		var ref: = m.u16(10837160 + i * 4)
		var p: = (ref >> 8) & 1
		var z: = (ref >> 9) & 15
		if kind > 4 and kind < 8 and p != _je_p(at):
			if m.u8(JoeyMem.zone(p, z) + 6) & 2 and f56c510(p, z):
				if _s32(f56f690(p, z)) < 2001 and f569300(p, f4022e0(m.u16(JoeyMem.zone(p, z)) & 4095)):
					return 1
	return 0


func f5b2450(at: int) -> int:
	for i in range((m.u32(10837140) >> 8) & 127):
		var kind: = m.u8(10837142 + i)
		if kind > 4 and kind < 8 and _je_p(at) == m.u8(10837161 + i * 4) & 1:
			return 0
	return int(_s32(f5afe90(_je_p(at))) < 0)


func f5b24c0(at: int) -> int:
	var p: = _je_p(at)
	var maximum: = 0
	for z in range(5):
		maximum = maxi(maximum, _s32(f56f690(p, z)))
		maximum = maxi(maximum, _s32(f56f6b0(p, z)))
	for z in range(5):
		if m.u8(JoeyMem.zone(1 - p, z) + 6) & 2 and maximum < _s32(f56f690(1 - p, z)):
			return 1
	return 0


func f5b2580(at: int) -> int:
	var p: = _je_p(at)
	var count: = _s32(f56cdc0(p))
	if count:
		for z in range(5):
			var zone: = JoeyMem.zone(1 - p, z)
			var card: = m.u16(zone) & 4095
			if card and m.u8(zone + 6) & 2:
				var level: = f4026c0(card) & 65535
				if level != 0 and level <= count:
					return 1
	return 0


func f5b2620(at: int) -> int:
	return (( ~ m.u16(at + 2)) & 1) ^ (m.u8(JoeyMem.TURN) & 1)


func f5b2640(at: int) -> int:
	if m.u16(at + 2) & 4032 != 1152:
		return 0
	var p: = _je_p(at)
	var battle: = m.u16(JoeyMem.BATTLE)
	var attacker: = battle & 1
	var defender: = (battle >> 1) & 1
	var az: = (battle >> 8) & 7
	var dz: = (battle >> 11) & 7
	var direct: = dz > 4
	var attack: = _s32(f56f690(attacker, az))
	var defense: = 0
	if not direct:
		defense = _s32(f56f6b0(defender, dz) if m.u8(JoeyMem.zone(defender, dz) + 6) & 1 else f56f690(defender, dz))
	var id: = f4022e0(m.u16(at)) & 65535
	var enemy_attacking: = attacker == 1 - p
	match id:
		685, 990:
			return int(enemy_attacking)
		960:
			if not enemy_attacking:
				return 0
			return int((m.u16(JoeyMem.pl(p) + 4) <= attack if direct else defense <= attack) or attack >= 1500)
		945:
			if not enemy_attacking or direct:
				return 0
			if f567620(m.u32(JoeyMem.zone(defender, dz)) & 4095, 4294967295) == 0:
				return int(attack >= defense and defense >= 1800)
			return (m.u8(JoeyMem.zone(defender, dz) + 6) >> 1) & 1
		650:
			return int(enemy_attacking and not direct and attack >= defense and f569d90(p, 1, 0) != 0)
		348, 1098:
			if id == 1098 and f5aef10(p) == 0:
				return 0
			if not enemy_attacking:
				return 0
			if f5699a0(p, 348):
				return 1
			if direct:
				return int(attack >= m.u16(JoeyMem.pl(p) + 4))
			var local: = m.local(8)
			f5aff10(1 - p, local, local + 4, 1)
			return int(attack == _s32(m.u32(local)))
		1323:
			return int(enemy_attacking and (f4026c0(m.u16(JoeyMem.zone(attacker, az)) & 4095) & 65535) > 3)
		1214:
			if enemy_attacking:
				if m.u16(JoeyMem.pl(1 - p) + 4) <= attack or attack > 1499:
					return 1
				return int(m.u16(JoeyMem.pl(p) + 4) <= attack if direct else defense <= attack)
		1095, 1245, 1902:
			return int(enemy_attacking and direct and f569d50(p) == 0)
		1317:
			if enemy_attacking and not direct and defense <= attack:
				for z in range(5):
					var zone: = JoeyMem.zone(p, z)
					if z != dz and m.u32(zone) & 4095 and m.u8(zone + 6) & 1 == 0 and attack < _s32(f56f690(p, z)):
						return 1
		1529:
			if not enemy_attacking or direct or attack < defense:
				return 0
			for z in range(5):
				var zone: = JoeyMem.zone(1 - p, z)
				if z != az and m.u32(zone) & 4095 and m.u8(zone + 6) & 2 and _s32(f56f690(1 - p, z)) < defense:
					return 1
		1055, 1056, 1099, 1424:
			if enemy_attacking:
				if direct:
					if m.u16(JoeyMem.pl(p) + 4) <= attack:
						return 1
					if attack < 1500:
						f569d90(1 - p, 1, 1)
					return 1
				if defense <= attack or f5b3d30(p):
					return 1
	return 0


func f5b2e60(at: int) -> int:
	if m.u16(at + 2) & 4032 != 1216:
		return 0
	var p: = _je_p(at)
	var battle: = m.u16(JoeyMem.BATTLE)
	var ap: = battle & 1
	var dp: = (battle >> 1) & 1
	var az: = (battle >> 8) & 7
	var dz: = (battle >> 11) & 7
	f56f690(ap, az)
	if dz < 5:
		if m.u8(JoeyMem.zone(dp, dz) + 6) & 1:
			f56f6b0(dp, dz)
		else:
			f56f690(dp, dz)
	var attack_bonus: = 0
	var defense_bonus: = 0
	match f4022e0(m.u16(at)) & 65535:
		1015: attack_bonus = 500
		1016: defense_bonus = 500
		1075: attack_bonus = 700
		1076: defense_bonus = 700
		1082: defense_bonus = -500
		1415: attack_bonus = -700
		1203:
			attack_bonus = 400
			defense_bonus = 400
		1204:
			attack_bonus = -400
			defense_bonus = -400
		1534: attack_bonus = _s32(f56cdc0(p))
	if dz < 5:
		if ap != dp and (attack_bonus != 0 or defense_bonus != 0):
			if p == dp:
				var position: = m.u8(JoeyMem.zone(p, dz) + 6) & 1
				var other: = _s32(f56f690(1 - p, az))
				var own: = _s32(f56f6b0(p, dz) if position else f56f690(p, dz))
				var reduction: = maxi(0, - attack_bonus)
				var increase: = maxi(0, defense_bonus if position else attack_bonus)
				return int(own < other and other <= _s32(reduction + increase + own))
			var position: = m.u8(JoeyMem.zone(1 - p, dz) + 6) & 1
			var own: = _s32(f56f690(p, az))
			var other: = _s32(f56f6b0(1 - p, dz) if position else f56f690(1 - p, dz))
			if position == 0:
				defense_bonus = attack_bonus
			return int(own <= other and _s32(maxi(0, - defense_bonus) + maxi(0, attack_bonus) + other) < own)
	else:
		var count: = 0
		for z in range(5):
			count = _s32(count + f56b730(ap, z, 1))
		if count > 1:
			var id: = s16(f4022e0(m.u16(at)))
			if id == 1203:
				return int(p == ap)
			if id == 1204:
				return int(p == dp)
	return 0


func f5b3210(at: int, target: int) -> int:
	if target and (_je_p(at) ^ _je_p(target)):
		var kind: = f402700(m.u16(target)) & 65535
		return int(kind > 1 and kind < 5)
	return 0


func f5b3250(at: int, target: int) -> int:
	if target and (_je_p(at) ^ _je_p(target)) and s16(f4022e0(m.u16(target))) == 427:
		m.set_u16(10844580, m.u16(target + 6) & 4095)
		return 1
	return 0


func f5b32a0(at: int, target: int) -> int:
	if target == 0 or _je_p(at) == _je_p(target):
		return 0
	var id: = f4022e0(m.u16(target)) & 65535
	if id in [1004, 1009, 1079, 1094, 1134, 1135, 1158, 1545]:
		var ref: = f583440(target, 0)
		var card: = s16(f4022e0(m.u16(JoeyMem.zone(ref & 1, (ref >> 8) & 255)) & 4095))
		return int(card not in [310, 1029])
	if id in [337, 338, 339, 340, 341, 1006]:
		return 0
	if id in [342, 343, 344, 345, 346, 1007, 1039]:
		return int(m.u16(JoeyMem.pl(_je_p(at)) + 4) <= 1000)
	return 1


func f5b3400(at: int, target: int) -> int:
	return f5b32a0(at, target) if target and s16(f4025d0(m.u16(target))) == 22 else 0


func f5b3440(at: int, target: int) -> int:
	return f5b32a0(at, target) if target and s16(f4025d0(m.u16(target))) == 21 else 0


func f5b3480(at: int, target: int) -> int:
	if target == 0:
		return 0
	var id: = f4022e0(m.u16(target)) & 65535
	if id in [1061, 1062, 671, 1067]:
		return 1
	if id == 585:
		for i in range(2):
			var ref: = f583440(target, i)
			if ref & 255 == _je_p(at) and (ref >> 8) & 255 == (m.u16(at + 2) >> 1) & 31:
				return 1
		return 0
	if id in [83, 223, 468, 1004, 1009, 1079, 1094, 1134, 1135, 1158, 1545]:
		var ref: = f583440(target, 0)
		return int(ref & 255 == _je_p(at) and (ref >> 8) & 255 == (m.u16(at + 2) >> 1) & 31)
	return 0


func f5b35a0(at: int, target: int) -> int:
	return f5b3480(at, target) if target and f59dd20(at, _je_p(at)) else 0


func f5b35e0(at: int, target: int) -> int:
	return f5b3480(at, target) if target and f59dd20(at, 1 - _je_p(at)) else 0


func f5b3620(p: int, row: int, target: int) -> int:
	var index: = f402460(m.u16(row)) & 65535
	if f598c40(p, 5, index):
		return 0
	for i in range(m.u16(10837120)):
		if m.u8(10836802 + i * 20) & 1 == p and m.u16(10836800 + i * 20) == index:
			return 0
	var predicate: = m.u32(row + 4)
	if f402690(index) == 0:
		for z in range(5, 11):
			var zone: = JoeyMem.zone(p, z)
			var entry: = m.u32(zone)
			if entry & 4095 == index:
				var local: = _je_local(index, p, z, entry)
				var allowed: = f57e490(local, target) if m.u8(zone + 6) & 2 else f57e650(local, target)
				if allowed and _jy_effect(predicate, [local, target]):
					_je_chosen(p, z, index, m.u32(zone))
					return 1
		var hand: = _s32(f56d340(p, m.u16(row)))
		if hand >= 0:
			var zone: = JoeyMem.pl(p) + 1748 + hand * 4
			var local: = _je_local(index, p, 11, m.u32(zone))
			if f57e650(local, target) and _jy_effect(predicate, [local, target]):
				_je_chosen(p, hand, index, m.u32(zone), true)
				return 1
	else:
		for z in range(5):
			var zone: = JoeyMem.zone(p, z)
			var entry: = m.u32(zone)
			if entry & 4095 == index and m.u8(zone + 6) & 2:
				var local: = _je_local(index, p, z, entry)
				if f57e490(local, target) and _jy_effect(predicate, [local, target]):
					_je_chosen(p, z, index, m.u32(zone))
					return 1
	return 0


func f5b3b50(p: int) -> int:
	for row in range(6148264, 6148872, 8):
		if f5b3620(p, row, 0):
			return 1
	return 0


func f5b3b90(p: int, target: int) -> int:
	var bits: = m.u16(target + 2)
	if (((bits >> 14) & 1) ^ (bits & 1)) == p and f402690(m.u16(target)) == 0 and s16(f4022e0(m.u16(target))) != 1424:
		return 0
	for row in range(6148872, 6149064, 8):
		if f5b3620(p, row, target):
			return 1
	for row in range(6148264, 6148872, 8):
		if f5b3620(p, row, target):
			return 1
	return 0


func f5b3c30(p: int, id: int) -> int:
	for z in range(5, 10):
		var entry: = m.u32(JoeyMem.zone(p, z))
		if entry & 4095:
			var local: = _je_local(entry & 4095, p, 0, entry)
			if s16(f4022e0(entry & 4095)) == s16(id) and f57e160(local, p, p, z):
				return 1
	return 0


func f5b3d30(p: int) -> int:
	var own: = _s32(f5b0330(p, p))
	var other: = _s32(f5b0330(p, 1 - p))
	return int(m.u16(JoeyMem.pl(p) + 4) <= _s32(other - own))


func f5b3d80(at: int, p: int, attack: int, defense: int, exclude: int) -> int:
	attack = _s32(attack)
	defense = _s32(defense)
	exclude = _s32(exclude)
	var row: = _s32(f59dbe0(m.u16(at)))
	var value: = -1
	var chosen: = -1
	var out: = m.local(12)
	for z in range(5):
		if z == exclude or m.u32(JoeyMem.zone(p, z)) & 4095 == 0:
			continue
		if row >= 0:
			var callback: = m.u32(6213808 + row * 24)
			if callback and _jy_effect(callback, [at, ((z & 255) << 8) | (p & 255)]) == 0:
				continue
		f56dd30(p, z, out)
		var score: = _s32(m.u32(out + 8)) if defense != 0 else 0
		if attack != 0:
			score = _s32(m.u32(out + 4)) if defense == 0 else maxi(_s32(m.u32(out + 4)), _s32(m.u32(out + 8)))
		if value < 0:
			value = score
			chosen = z
		else:
			if (attack > 0 and value < score) or (attack < 0 and score < value) or (defense > 0 and value < score) or (defense < 0 and score < value):
				if (attack > 0 and value < score) or (attack < 0 and score < value) or (defense > 0 and value < score):
					value = score
				chosen = z
				if defense < 0 and score < value:
					value = score
	return chosen


func f5b3ef0(at: int, p: int) -> int:
	var zones: Array[int] = []
	for z in range(11):
		zones.append(z)
	for i in range(10, 0, -1):
		var j: = f5bddb0(i + 1)
		var temp: = zones[i]
		zones[i] = zones[j]
		zones[j] = temp
	for side in range(2):
		for z in zones:
			if f59dc50(at, p, z):
				f592a90(at, p, z)
				return 1
		p ^= 1
	return 0


func _je_target(at: int, p: int, z: int) -> int:
	f592a90(at, p, z)
	return 1


func f5b3fa0(at: int, _target: int, mode: int) -> int:
	m.set_u16(at + 4, m.u16(at + 4) & 8191)
	if f59dca0(at) == 0:
		return 1
	mode = _s32(mode)
	var p: = _je_p(at)
	var q: = 1 - p
	if mode == 1246:
		var value: = -1
		var chosen: = -1
		for z in range(5):
			var index: = m.u32(JoeyMem.zone(q, z)) & 4095
			if index and f59dc50(at, q, z):
				var stat: = f4027b0(index) & 65535
				if value < stat:
					value = stat
					chosen = z
		if chosen >= 0:
			return _je_target(at, q, chosen)
	elif mode == 1043:
		var maximum: = 0
		for z in range(5):
			var zone: = JoeyMem.zone(p, z)
			if m.u32(zone) & 4095 and m.u8(zone + 6) & 1 == 0:
				var stat: = _s32(f56f690(p, z))
				if maximum <= stat:
					maximum = _s32(f56f690(p, z))
		if maximum == 0:
			maximum = _s32(f5affd0(p, p, 4294967295, 1, 0))
		m.set_u16(at + 4, m.u16(at + 4) & 8191)
		var out: = m.local(12)
		for z in range(5):
			if f59dc50(at, q, z):
				f56dd30(q, z, out)
				if maximum <= _s32(m.u32(out + 4)) and _s32(m.u32(out + 8)) < maximum:
					return _je_target(at, q, z)
	elif mode == 1072:
		return f5b3ef0(at, p)
	elif mode == 1529:
		var chosen: = _s32(f5b3d80(at, q, 4294967295, 1, 4294967295))
		if chosen >= 0:
			return _je_target(at, q, chosen)
	elif mode == 1015:
		var id: = f4022e0(m.u16(at)) & 65535
		if id in [1015, 1075, 1534, 1016, 1076]:
			var chosen: = m.u8(at + 17) if m.u8(at + 16) == p else m.u8(at + 19)
			var defense: = m.u8(JoeyMem.zone(p, chosen) + 6) & 1 != 0
			if defense == (id in [1016, 1076]) and f59dc50(at, p, chosen):
				return _je_target(at, p, chosen)
			return f5b3ef0(at, p)
		if id == 1082:
			var chosen: = m.u8(at + 17) if m.u8(at + 16) == q else m.u8(at + 19)
			if m.u8(JoeyMem.zone(q, chosen) + 6) & 1 and f59dc50(at, q, chosen):
				return _je_target(at, q, chosen)
	elif mode == 500:
		var side: = q
		var chosen: = _s32(f5b3d80(at, side, 1, 1, 4294967295))
		if chosen < 0:
			side = 1 - side
			chosen = _s32(f5b3d80(at, side, 4294967295, 4294967295, 4294967295))
		if chosen >= 0:
			return _je_target(at, side, chosen)
	elif mode == 939:
		var side: = q
		var chosen: = _s32(f5b3d80(at, side, 1, 0, 4294967295))
		if chosen < 0:
			side = 1 - side
			chosen = _s32(f5b3d80(at, side, 1, 0, 4294967295))
		if chosen >= 0:
			return _je_target(at, side, chosen)
	elif mode == 468:
		for priority in range(3):
			for z in range(5, 11):
				var zone: = JoeyMem.zone(q, z)
				var index: = m.u32(zone) & 4095
				if index == 0:
					continue
				var flags: = m.u16(zone + 6)
				var status: = m.u8(zone + 140)
				var eligible: = false
				if priority == 0 and status & 2:
					var kind: = f402700(index) & 65535
					eligible = kind > 1 and kind < 5
				elif priority == 1:
					eligible = flags & 2 != 0 and status & 2 == 0
				elif priority == 2 and flags & 2 == 0:
					eligible = flags & 1024 == 0 or _s32(f57e0c0(index)) < 2
				if eligible and f59dc50(at, q, z):
					return _je_target(at, q, z)
	elif mode == 94:
		var chosen: = -1
		if s16(f4022e0(m.u16(at))) == 348:
			chosen = m.u8(at + 19) if p == m.u8(at + 16) else m.u8(at + 17)
		else:
			chosen = _s32(f5b3d80(at, q, 1, 0, 4294967295))
		if chosen >= 0:
			return _je_target(at, q, chosen)
	elif mode == 300:
		var side: = p
		var id: = f4022e0(m.u16(at)) & 65535
		if id in [1257, 1258, 1046, 1047, 1419, 1548]:
			side = q
		elif id == 656 and m.u16(JoeyMem.pl(p) + 4) > m.u16(JoeyMem.pl(q) + 4):
			side = q
		var chosen: = _s32(f5b0150(at, side, 4294967295, 1))
		if chosen >= 0:
			return _je_target(at, side, chosen)
		chosen = _s32(f5b0150(at, 1 - side, 4294967295, 1))
		if chosen >= 0:
			return _je_target(at, 1 - side, chosen)
	return f5b3ef0(at, q)
