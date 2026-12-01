class_name JoeyPortZD
extends JoeyPortZC



func _jzd_stats(p: int, z: int, mode: int = 0) -> int:
	var out: = m.local(12)
	if mode == 1:
		f5add60(p, z, out)
	elif mode == 2:
		f5addc0(p, z, out)
	else:
		f56dd30(p, z, out)
	return out


func _jzd_hand(base: int, p: int, i: int) -> int:
	return base + (p & 1) * 3396 + 1744 + i * 4


func f40caa0(index: int) -> int:
	m.set_u16(10846882, index)
	return 0


func f40cc60(index: int, value: int) -> int:
	if _s32(index) < 128:
		var a: = 10847396 + _s32(index) * 2
		m.set_u16(a, (m.u8(a) & 31) + (value & 65535) * 256)
	return 0


func f5be190(index: int) -> int:
	var id: = f4022e0(index) & 65535
	for a in range(6224844, 6224996, 4):
		if m.u16(a) == id:
			var value: = m.u16(a + 2)
			return 1 if m.u8(10833326) == 0 and value == 0 else value
	return 3


func f57f130(p: int, count: int, exclude: int, monster_only: int, trap_only: int) -> int:
	var block: = _s32(f5699c0(1180))
	for i in range(m.u8(JoeyMem.pl(p) + 8)):
		var a: = _jzd_hand(10837348, p, i)
		var index: = m.u32(a) & 4095
		var valid: = exclude != index
		if not valid:
			exclude = 0
		valid = valid and index != 0
		if monster_only != 0 and f402690(index) == 0:
			valid = false
		if trap_only != 0 and (f4025d0(index) & 65535) != 22:
			valid = false
		if block > 0 and (f4025d0(index) & 65535) == 22:
			valid = false
		if f570be0(p, a) == 0 and valid:
			count -= 1
	return int(_s32(count) < 1)


func f5ae0a0(p: int, attack: int, defense: int) -> int:
	attack = _s32(attack)
	defense = _s32(defense)
	var other: = 1 - p
	var enemy: = _s32(f5ade40(other, -1))
	var own_atk: = _s32(f5affd0(p, p, -1, 1, 0))
	var own_def: = _s32(f5affd0(p, p, -1, 0, 1))
	if f569d50(other) == 0 and m.u16(JoeyMem.pl(other) + 4) <= _s32(f5b0330(p, p)):
		return int(attack == 0)
	if attack == 0:
		return 1
	if f5699a0(p, 1424) != 0:
		return 0
	if enemy - attack > 999:
		return 1
	if attack < defense:
		if enemy <= attack and attack > 1699:
			return 0
		if maxi(own_atk, own_def) <= defense and defense > 1500:
			return 1
		if f569d90(other, 1, 0) != 0 and enemy <= attack:
			return 0
	else:
		if enemy <= attack:
			return 0
		if enemy - attack < 301 and m.u16(JoeyMem.pl(p) + 4) > 300:
			return 0
	return ((int(enemy <= attack + 300) - 1) & 2) - 1


func f5ae220(index: int) -> int:
	if f567620(index, -1) != 0:
		return 1
	return int((f4022e0(index) & 65535) in [1243, 735, 1170, 1413])


func f5ae270(p: int, index: int, condition: int, fallback: int) -> int:
	if _s32(f5699c0(1151)) > 0:
		condition = 1
	var id: = f4022e0(index) & 65535
	var special: = id in [1246, 730, 499, 15, 119, 511, 1109, 1122, 
		1240, 1332, 1254, 1334, 1434, 1525]
	if id in [1326, 1329] and condition == 0 and f56b220(333) != 0:
		return 0
	if condition == 0:
		if special:
			return 0
		if f5ae220(index) != 0:
			return 1
	var defense: = f402800(index) & 65535
	var attack: = f4027b0(index) & 65535
	var result: = _s32(f5ae0a0(p, attack, defense))
	return fallback if result == -1 else result


func f5ae390(p: int) -> int:
	return int(_s32(f5699c0(1078) * 500) < m.u16(JoeyMem.pl(p) + 4))


func f5ae3e0(p: int, mode: int, card: int) -> int:
	card &= 65535
	if card > 15 and card < 21:
		return 1
	if _s32(mode) > 0:
		if card in [1010, 1027, 1029, 1030, 1056, 1061, 1068, 
				1008, 671, 730, 954, 347, 335, 336]:
			return 1
		if card == 1106 and _s32(f5afe90(p)) > 0:
			return 1
		if card in [573, 47] and mode == 1:
			return 1
	if _s32(mode) < 2:
		return 0
	match card:
		427: return int(f56a8e0(p, 22) == 0)
		223, 265, 585: return int(f56aa50(1 - p, 0) == 0)
		386, 396, 397, 421, 487, 634: return int(f5699c0(1323) == 0)
		15: return int(_s32(f5afe90(p)) > 0)
		57, 1901: return 1
		101: return int(f56a8e0(p, 21) == 0)
		1326, 1329:
			if f56b220(333) != 0:
				return 0
			return int(_s32(f56d2c0(p, 333) + f56cbd0(p, 333)) > 0)
		1246: return int(f569d90(1 - p, 1, 0) == 0)
		39, 582:
			var other: = 1 - p
			var id: = 328 if card == 39 else 347
			if f5699a0(other, id) != 0:
				return 0
			return int(_s32(f56d2c0(other, id) + f56cbd0(other, id)) > 0)
	return 0


func f5ae8f0(index: int) -> int:
	return int((f4022e0(index) & 65535) in [1044, 320, 310, 47, 
		303, 312, 313, 573, 461, 478, 1042, 1123, 
		1108, 1110, 1114, 1115, 1116, 1117, 1119, 1120, 
		1242, 1257, 1405])


func f5aecb0(p: int, q: int, z: int, non_token: int) -> int:
	return f56a0d0(p, q, z) if non_token != 0 else f56a140(p, q, z)


func f5ae9c0(p: int, exclude: int, non_token: int) -> int:
	for z in range(5):
		var ref: = z << 8 | (1 - p) & 255
		if f5aecb0(p, 1 - p, z, non_token) != 0 and exclude != ref:
			return ref
	for z in range(5):
		var entry: = m.u32(JoeyMem.zone(p, z))
		if (entry & 4095) != 0 and (z << 8 | p & 255) != exclude and f56db30(p, z, 1027) != 0 and f5aecb0(p, p, z, non_token) != 0:
			return z << 8 | p & 255
	for z in range(5):
		var entry: = m.u32(JoeyMem.zone(p, z))
		if (entry & 4095) != 0 and (z << 8 | p & 255) != exclude and (entry >> 12 & 1) == p:
			var id: = f4022e0(entry & 4095) & 65535
			if id in [47, 573] and f5aecb0(p, p, z, non_token) != 0:
				return z << 8 | p & 255
	for z in range(5):
		if (m.u32(JoeyMem.zone(p, z)) & 4095) == 0 or (z << 8 | p & 255) == exclude:
			continue
		if f56d790(p, z, 1548) != 0 or f56d790(p, z, 735) != 0 or f56d790(p, z, 1419) != 0 or f56d790(p, z, 1244) != 0 or f56d790(p, z, 348) != 0:
			return z << 8 | p & 255
	if non_token != 0:
		return -1
	var limit: = 1300
	var result: = -1
	for z in range(5):
		var index: = m.u16(JoeyMem.zone(p, z)) & 4095
		var ref: = z << 8 | p & 255
		if index != 0 and ref != exclude and f5aecb0(p, p, z, 0) != 0 and (f402740(index) & 65535) == 0:
			var stats: = _jzd_stats(p, z)
			var maximum: = maxi(_s32(m.u32(stats + 4)), _s32(m.u32(stats + 8)))
			if (maximum & 4294967295) <= limit:
				result = ref
				limit = maximum & 4294967295
	return result


func f5aece0(p: int, exclude: int, index: int, normal: int) -> int:
	var ref: = f5ae9c0(p, exclude, int(normal == 0))
	if _s32(ref) == -1:
		ref = f5aed60(p, exclude, int(normal == 0))
		if _s32(ref) != -1 and _s32(f56f690(ref & 255, ref >> 8 & 255)) < (f4027b0(index) & 65535):
			return ref
		return -1
	return ref


func f5aed60(p: int, exclude: int, non_token: int) -> int:
	var ref: = f5ae9c0(p, exclude, non_token)
	if _s32(ref) != -1:
		return ref
	var best: = 4294967295
	for z in range(5):
		var index: = m.u16(JoeyMem.zone(p, z)) & 4095
		var candidate: = z << 8 | p & 255
		if index != 0 and candidate != exclude and f5aecb0(p, p, z, non_token) != 0:
			var stats: = _jzd_stats(p, z)
			var score: = (m.u32(stats + 8) + m.u32(stats + 4) * 2) & 4294967295
			if (f4022e0(index) & 65535) in [730, 1334]:
				score = 4294967294
			if score < best:
				best = score
				ref = candidate
	return ref


func f5aee70(p: int, index: int, mode: int) -> int:
	var level: = f4026c0(index) & 65535
	var count: = 0 if level <= 4 else (1 if level <= 6 else 2)
	var ref: = -1
	for i in range(count):
		ref = f5aece0(p, ref, index & 65535, int(mode == 0))
		if _s32(ref) == -1:
			return 0
	return 1


func f5aef10(p: int) -> int:
	if f5699a0(p, 1434) != 0:
		return 2
	return int(_s32(f56d2c0(p, 1434) + f56cbd0(p, 1434)) < 1)


func f5aef60(base: int, p: int) -> int:
	var result: = -1
	for pass_index in range(3):
		var best: = 9999
		for i in range(m.u8(JoeyMem.pl(p) + 8)):
			var at: = _jzd_hand(10837348 if pass_index == 0 else base, p, i)
			var index: = m.u16(at) & 4095
			if pass_index < 2 and (index == 0 or (f4025d0(index) & 65535) >= 21):
				continue
			if pass_index == 0 and (f402740(index) & 65535) != 0:
				continue
			if f5ae3e0(p, 1, f4022e0(index)) == 0:
				var defense: = f402800(index) & 65535
				var value: = defense + (f4027b0(index) & 65535)
				if value < best:
					best = value
					result = i
		if result >= 0:
			return result
	return result


func f5af1d0(base: int, p: int) -> int:
	var result: = -1
	var best: = -1
	for pass_index in range(2):
		for i in range(m.u8(JoeyMem.pl(p) + 8)):
			var index: = m.u16(_jzd_hand(base, p, i)) & 4095
			if index == 0 or (f4025d0(index) & 65535) >= 21 or f567a00(index) != 0:
				continue
			if f5ae3e0(p, 1, f4022e0(index)) == 0:
				var attack: = f4027b0(index) & 65535
				if best < attack and (pass_index != 0 or (f4026c0(index) & 65535) > 4):
					best = attack
					result = i
		if result >= 0:
			return result
	return result


func f5af370(p: int) -> int:
	if (_s32(f56d340(p, 1008)) >= 0 or _s32(f56d340(p, 1160)) >= 0 or f5b3c30(p, 1095) != 0) and _s32(f56a000(p)) > 0:
		var target: = _s32(f5af1d0(10837348, p))
		if target >= 0:
			return target
	for i in range(m.u8(JoeyMem.pl(p) + 8)):
		if (f4022e0(m.u16(_jzd_hand(10837348, p, i)) & 4095) & 65535) == 474:
			return i
	return f5aef60(10837348, p)


func f5af450(p: int, monster_only: int, no_traps: int, trap_only: int) -> int:
	if f57f130(p, 1, 0, monster_only, trap_only) == 0:
		return -1
	var target: = _s32(f5af370(p))
	if target < 0:
		target = f5bddb0(m.u8(JoeyMem.pl(p) + 8))
	while true:
		var at: = _jzd_hand(10837348, p, target)
		var index: = m.u32(at) & 4095
		var valid: = true
		if monster_only != 0 and f402690(index) == 0:
			valid = false
		if trap_only != 0 and (f4025d0(index) & 65535) != 22:
			valid = false
		if no_traps != 0 and (f4025d0(index) & 65535) == 22:
			valid = false
		if f570be0(p, at) == 0 and valid:
			return target
		target = f5bddb0(m.u8(JoeyMem.pl(p) + 8))
	return target


func f5af5a0(p: int, index: int, context: int) -> int:
	if f599e30(p, f4022e0(index), context & 65535) == 0:
		return -1
	var target: = _s32(f5af600(p, index))
	if target < 0:
		return -1
	f40caa0(target)
	return target


func f5afc10(i: int) -> int:
	return int(_s32(f40cc90(i)) > 0)


func f5afc30(card: int) -> int:
	var index: = f402460(card) & 65535
	for i in range(m.u16(10847652)):
		if f5afc10(i) == 0 and (m.u32(10846884 + i * 4) & 4095) == index:
			return i
	return -1


func f5afca0(card: int) -> int:
	var index: = f402460(card) & 65535
	var count: = 0
	for i in range(m.u16(10847652)):
		if f5afc10(i) == 0 and (m.u32(10846884 + i * 4) & 4095) != index:
			count += 1
	if count != 0:
		var selected: = f5bddb0(count)
		for i in range(m.u16(10847652)):
			if f5afc10(i) == 0 and (m.u32(10846884 + i * 4) & 4095) != index:
				if selected == 0:
					return i
				selected -= 1
		return -1
	for i in range(m.u16(10847652)):
		if f5afc10(i) == 0:
			return i
	return -1


func f5afd90(p: int, card: int) -> int:
	var index: = f402460(card) & 65535
	for i in range(m.u16(10847652)):
		var entry: = m.u32(10846884 + i * 4)
		if f5afc10(i) == 0 and (entry & 4095) == index and (entry >> 12 & 1) == p:
			return i
	return -1


func f5af600(p: int, index: int) -> int:
	var count: = m.u16(10847652)
	if count == 0:
		return -1
	var card: = f4022e0(index) & 65535
	if f5b0540(p, 20) != 0:
		if card in [1095, 1008, 1116, 1159, 1160, 1054, 1123]:
			for preferred in [47, 573]:
				var target: = _s32(f5afd90(p, preferred))
				if target >= 0:
					return target
			if card in [1054, 1123]:
				return f5afca0(20)
		elif card == 1081:
			for preferred in [17, 18, 19]:
				var target: = _s32(f5afc30(preferred))
				if target >= 0:
					return target
			return f5afca0(20)
		elif card in [47, 573, 1147]:
			for preferred in range(16, 21):
				var target: = _s32(f5afc30(preferred))
				if target >= 0:
					return target
	if card == 1091:
		for i in range(count - 1, -1, -1):
			if f5afc10(i) == 0 and (m.u32(10846884 + i * 4) & 4095) == m.u16(10844580):
				return i
	if card == 1024:
		var first: = 0
		while first < count:
			if f5afc10(first) == 0 and (m.u32(10846884 + first * 4) >> 12 & 1) != 1 - p:
				break
			first += 1
		count = first
		if count == 0:
			return -1
	if card in [1091, 101, 427]:
		for a in range(6224628, 6224668, 2):
			for i in range(count):
				if f5afc10(i) == 0 and (f4022e0(m.u16(10846884 + i * 4) & 4095) & 65535) == m.u16(a):
					return i
	if card in [1514, 1515, 1516, 1517, 1518, 1519, 1532]:
		var result: = -1
		var best: = -1
		for i in range(count):
			if f5afc10(i) == 0:
				var candidate: = m.u16(10846884 + i * 4) & 4095
				var defense: = f402800(candidate) & 65535
				var attack: = f4027b0(candidate) & 65535
				var maximum: = maxi(defense, attack)
				if best < 0 or maximum < best:
					best = maximum
					result = i
		return result
	if card == 1116 and f5699c0(1151) == 0:
		for i in range(count):
			if f5afc10(i) == 0 and (m.u16(10846884 + i * 4) & 4095) == (index & 65535):
				return i
	if count < 1:
		return -1
	if card not in [1095, 1160]:
		var enemy_atk: = 0
		var enemy_def: = 0
		for z in range(5):
			var stats: = _jzd_stats(1 - p, z)
			enemy_atk = maxi(enemy_atk, _s32(m.u32(stats + 4)))
			enemy_def = maxi(enemy_def, _s32(m.u32(stats + 8)))
		var result: = -1
		var best: = 0
		for i in range(count):
			if f5afc10(i) != 0:
				continue
			var candidate: = m.u16(10846884 + i * 4) & 4095
			var defense: = f402800(candidate) & 65535
			var attack: = f4027b0(candidate) & 65535
			var maximum: = maxi(defense, attack)
			if best < maximum and (enemy_atk <= (f4027b0(candidate) & 65535) or enemy_def < (f4027b0(candidate) & 65535) or enemy_atk <= (f402800(candidate) & 65535)):
				best = maximum
				result = i
		if result >= 0:
			return result
	var best: = 0
	var result: = -1
	var available: = 0
	for i in range(count):
		if f5afc10(i) == 0:
			var candidate: = m.u16(10846884 + i * 4) & 4095
			if best < f4027b0(candidate):
				best = f4027b0(candidate) & 65535
				result = i
			available += 1
	if result >= 0:
		return result
	var selected: = _s32(f5bddb0(available))
	for i in range(count):
		if f5afc10(i) == 0:
			if selected == 0:
				return i
			selected -= 1
	return count


func f5afe10(p: int, index: int, context: int, limit: int) -> int:
	var candidates: = _s32(f599e30(p, f4022e0(index), context & 65535))
	var count: = 0
	while count < _s32(limit) and count < candidates:
		var selected: = _s32(f5af600(p, index))
		if selected < 0:
			break
		f40caa0(selected)
		count += 1
		f40cc60(selected, count)
	m.set_u16(10836148, count)
	return count


func f5aff10(p: int, attack_out: int, defense_out: int, face_up_only: int) -> int:
	m.set_u32(attack_out, 0)
	m.set_u32(defense_out, 0)
	for z in range(5):
		var a: = JoeyMem.zone(p, z)
		if (m.u32(a) & 4095) == 0:
			continue
		var hidden: = (m.u16(a + 6) & 2) == 0
		if hidden and face_up_only != 0:
			continue
		if hidden:
			m.set_u16(a + 6, m.u16(a + 6) | 2)
		var stats: = _jzd_stats(p, z)
		if hidden:
			m.set_u16(a + 6, m.u16(a + 6) & 65533)
		m.set_u32(attack_out, maxi(_s32(m.u32(attack_out)), _s32(m.u32(stats + 4))))
		m.set_u32(defense_out, maxi(_s32(m.u32(defense_out)), _s32(m.u32(stats + 8))))
	return 0


func f5afe90(p: int) -> int:
	var out: = m.local(16)
	f5aff10(1 - p, out, out + 4, 1)
	f5aff10(p, out + 8, out + 12, 0)
	var enemy_atk: = _s32(m.u32(out))
	var enemy_def: = _s32(m.u32(out + 4))
	var own_atk: = _s32(m.u32(out + 8))
	var own_def: = _s32(m.u32(out + 12))
	if maxi(enemy_atk, enemy_def) < own_atk:
		return 2
	return (int(enemy_atk <= maxi(own_atk, own_def)) - 1) & 4294967294


func _jzd_best(p: int, q: int, excluded: int, attack: int, defense: int, return_zone: bool) -> int:
	var best: = -1
	var result: = -1
	for z in range(5):
		if z == _s32(excluded) or (m.u32(JoeyMem.zone(q, z)) & 4095) == 0:
			continue
		var stats: = _jzd_stats(q, z, 1 if p == q else 2)
		var value: = 0
		var atk: = _s32(m.u32(stats + 4))
		var defe: = _s32(m.u32(stats + 8))
		if attack != 0 and atk >= 0:
			value = atk
		if defense != 0 and value <= defe:
			value = defe
		if best < value:
			best = value
			result = z
	return result if return_zone else best


func f5affd0(p: int, q: int, excluded: int, attack: int, defense: int) -> int:
	return _jzd_best(p, q, excluded, attack, defense, false)


func f5b0090(p: int, q: int, excluded: int, attack: int, defense: int) -> int:
	return _jzd_best(p, q, excluded, attack, defense, true)


func f5b0150(effect: int, p: int, exclude: int, fallback: int) -> int:
	var best: = -1
	var result: = -1
	for z in range(5):
		var a: = JoeyMem.zone(p, z)
		if z == _s32(exclude) or (m.u32(a) & 4095) == 0 or (m.u8(a + 6) & 2) == 0 or f57a470(effect, z << 8 | p & 255) == 0:
			continue
		var attack: = _s32(f56f690(p, z))
		if f56db30(p, z, 1027) == 0 and f56b7d0(p, z, 1) != 0:
			var card: = f4022e0(m.u16(a) & 4095) & 65535
			if card == 492:
				attack += 500
			elif card in [81, 390] and (f4022e0(m.u16(effect)) & 65535) == 657:
				return z
			elif card == 1351:
				attack = -1
			if best < attack:
				best = attack
				result = z
	if fallback != 0 and result == -1:
		for z in range(5):
			var a: = JoeyMem.zone(p, z)
			if z != _s32(exclude) and (m.u32(a) & 4095) != 0 and (m.u8(a + 6) & 2) != 0 and f57a470(effect, z << 8 | p & 255) != 0:
				return z
	return result


func f5b0330(p: int, q: int) -> int:
	var total: = 0
	for z in range(5):
		var stats: = _jzd_stats(q, z, 1 if p == q else 2)
		total = _s32(total + m.u32(stats + 4))
	return total


func f5b0380(p: int, index: int) -> int:
	if (f402700(index) & 65535) == 2:
		return int((m.u16(JoeyMem.zone(p, 10)) & 4095) != (index & 65535))
	var empty: = 0
	for z in range(5, 10):
		var current: = m.u32(JoeyMem.zone(p, z)) & 4095
		if current == (index & 65535):
			return 0
		if current == 0:
			empty += 1
	return int(empty > 1)


func f5b0420(p: int) -> int:
	p &= 1
	for i in range(m.u8(JoeyMem.pl(p) + 8)):
		if _s32(f5be190(m.u16(_jzd_hand(10837348, p, i)) & 4095)) < 3:
			return i
	for a in range(6224668, 6224718, 2):
		for i in range(m.u8(JoeyMem.pl(p) + 8)):
			if (f4022e0(m.u16(_jzd_hand(10837348, p, i)) & 4095) & 65535) == m.u16(a):
				return i
	return -1


func f5b04f0(p: int) -> int:
	var result: = _s32(f5b0420(1 - p))
	return f5bddb0(m.u8(JoeyMem.pl(1 - p) + 8)) if result == -1 else result


func f5b0540(p: int, card: int) -> int:
	if f569300(p, card) != 0 or f56d2c0(p, card) != 0 or f56cbd0(p, card) != 0:
		return 1
	return int(f569300(p, card) != 0)


func f5b05a0(p: int, attacker: int, target: int, caution: int) -> int:
	var other: = 1 - p
	var card: = f4022e0(m.u16(JoeyMem.zone(p, attacker)) & 4095) & 65535
	if card in [761, 744]:
		if caution != 0:
			var attack: = _s32(f56f690(p, attacker))
			var found: = false
			for z in range(5):
				if (m.u32(JoeyMem.zone(p, z)) & 4095) != 0 and _s32(f56f690(p, z)) < attack:
					found = true
			if not found:
				return 0
	elif card == 366:
		if (f56bf20(p, attacker) == 0 or _s32(f56f690(p, attacker)) < m.u16(JoeyMem.pl(other) + 4)) and caution != 0 and m.u16(JoeyMem.pl(p) + 4) > 4000:
			return 0
	var attack: = 0
	if _s32(target) > 4:
		attack = _s32(f56f690(p, attacker))
		if m.u16(JoeyMem.pl(other) + 4) <= attack or f56b5a0(p, attacker) == 0:
			return 1
		attack = _s32(f56f690(p, attacker))
		if attack < 300:
			return 0
		attack = _s32(f56f690(p, attacker))
		target = -1
	else:
		var a: = JoeyMem.zone(other, target)
		if card == 1344:
			if (m.u8(a + 6) & 2) == 0:
				return 0
			var value: = _s32(f56f690(other, target)) if (m.u8(a + 6) & 1) == 0 else _s32(f56f6b0(other, target))
			if value < (1900 if (m.u8(a + 6) & 1) == 0 else 2000):
				return 0
		if (f4022e0(m.u16(a) & 4095) & 65535) == 1522 and (m.u8(a + 6) & 2) != 0:
			for z in range(5):
				var zone: = JoeyMem.zone(other, z)
				if (m.u32(zone) & 4095) != 0 and ((m.u8(zone + 6) & 2) == 0 or (f4022e0(m.u16(zone) & 4095) & 65535) != 1522):
					return 0
		if f56b5a0(p, attacker) == 0:
			return 1
		attack = _s32(f56f690(p, attacker))
	return int(_s32(f5ade40(other, target)) < attack + 1000)


func f5b08e0(p: int) -> int:
	m.set_u16(10844590, m.u16(JoeyMem.pl(p) + 14))
	m.set_u16(10844592, m.u16(JoeyMem.pl(p) + 16))
	m.copy(10844596, 10837364, 720)
	m.copy(10845316, 10840760, 720)
	return 0


func f5b0950(p: int) -> int:
	m.set_u16(10844588, m.u16(JoeyMem.pl(p) + 16))
	m.set_u16(JoeyMem.pl(p) + 14, m.u16(10844590))
	m.set_u16(JoeyMem.pl(p) + 16, m.u16(10844592))
	m.copy(10837364, 10844596, 720)
	m.copy(10840760, 10845316, 720)
	return 0


func f5b09c0(p: int) -> int:
	for z in range(5):
		var a: = JoeyMem.zone(p, z)
		var entry: = m.u16(a)
		if (entry & 4095) == 0:
			continue
		if (m.u16(a + 6) & 2) == 0:
			if f570a70(p) == 0:
				continue
			if (m.u16(a + 6) & 2) == 0 and f567620(entry & 4095, 0) != 0:
				continue
		if (m.u16(a + 6) & 1) != 0 and f56b5a0(p, z) != 0:
			m.set_u16(a + 6, m.u16(a + 6) & 65534 | 2)
	return 0


func f5b0b90(p: int) -> int:
	m.set_u16(10844582, m.u16(10844582) & 62457)
	m.set_u16(10844584, 0)
	var attackers: Array[int] = []
	for z in range(5):
		if f56b730(p, z, 1) != 0:
			attackers.append(z)
	for i in range(attackers.size() - 1):
		var best: = 4294967295
		var chosen: = i
		for j in range(i, attackers.size()):
			var z: = attackers[j]
			var attack: = f56f690(p, z)
			var id: = f4022e0(m.u16(JoeyMem.zone(p, z)) & 4095) & 65535
			var priority: = 3 if id in [761, 550, 744] else (1 if id == 1523 else 2)
			var score: = priority << 16 | attack & 65535
			if score < best:
				best = score
				chosen = j
		var swap: = attackers[i]
		attackers[i] = attackers[chosen]
		attackers[chosen] = swap
	var out: = m.local(4)
	m.set_u32(out, p)
	for z in attackers:
		f56f690(p, z)
		if f5b0d90(p, z, 1, out) != 0:
			m.copy(10844582, out, 4)
			m.set_u16(10844582, m.u16(10844582) | 4)
			return 1
	return 0


func f5b0a50(p: int) -> int:
	m.set_u16(10844586, m.u16(10844586) & 65472)
	m.set_u16(JoeyMem.pl(p) + 16, 0)
	var total: = 0
	if f5a0dd0(p) != 0:
		while f5b0b90(p) != 0:
			var flags: = m.u16(10844582)
			var z: = flags >> 4 & 7
			m.set_u16(JoeyMem.pl(p) + 16, m.u16(JoeyMem.pl(p) + 16) | (1 << z))
			if flags & 1024:
				var a: = JoeyMem.zone(p, z)
				m.set_u32(a, m.u32(a) & 4294963200)
				m.set_u8(10844586, m.u8(10844586) ^ ((m.u8(10844586) + 1 ^ m.u8(10844586)) & 7))
			if flags & 2048:
				var a: = JoeyMem.zone(1 - p, flags >> 7 & 7)
				m.set_u32(a, m.u32(a) & 4294963200)
				var old: = m.u8(10844586)
				m.set_u8(10844586, old ^ (((old & 248) + 8 ^ old) & 56))
			total = _s32(total + m.s16(10844584))
	return total


func f5b08b0(p: int) -> int:
	f5b08e0(p)
	f5b09c0(p)
	var value: = f5b0a50(p)
	f5b0950(p)
	return value


func f5b0f40(p: int, attacker: int, target: int, out: int) -> int:
	var other: = 1 - p
	var mode: = m.u8(JoeyMem.zone(other, target) + 6)
	var own: = _jzd_stats(p, attacker, 1)
	var enemy: = _jzd_stats(other, target, 2)
	var attack: = _s32(m.u32(own + 4))
	var own_defense: = _s32(m.u32(own + 8))
	var enemy_attack: = _s32(m.u32(enemy + 4))
	var enemy_defense: = _s32(m.u32(enemy + 8))
	var card: = f4022e0(m.u32(own)) & 65535
	if card == 477 and m.u8(enemy + 2) == 6:
		attack = _s32(attack + 1000)
	elif card == 1253 and m.u8(enemy + 2) == 15:
		attack = _s32(attack + 2000)
		own_defense = _s32(own_defense + 2000)
	var enemy_card: = f4022e0(m.u32(enemy)) & 65535
	if enemy_card == 287 and m.u8(own + 2) == 1:
		enemy_defense = _s32(f5be050(enemy_defense))
	elif enemy_card == 1253 and m.u8(own + 2) == 15:
		enemy_attack = _s32(enemy_attack + 2000)
		enemy_defense = _s32(enemy_defense + 2000)
	var links: = f56d790(p, attacker, 657)
	attack = _s32(attack + links * f5be050(enemy_attack))
	var flags: = (((target & 7) << 3 | attacker & 7) << 4) | m.u16(out) & 61445
	m.set_u16(out, flags)
	m.set_u16(out + 2, 0)
	var enemy_value: = enemy_attack if (mode & 1) == 0 else enemy_defense
	var to_enemy: = 0
	var to_self: = 0
	if attack == enemy_value:
		if (mode & 1) == 0 and attack > 0:
			m.set_u16(out, flags | 3072)
	elif enemy_value < attack:
		var difference: = _s32(attack - enemy_value)
		if (mode & 1) == 0:
			m.set_u8(out + 1, m.u8(out + 1) | 8)
			to_enemy = difference
		else:
			if (f4022e0(m.u32(own)) & 65535) == 1341 or f56d8d0(p, attacker, 1313, p) != 0 or f56d8d0(p, attacker, 1540, p) != 0:
				to_enemy = difference
			if f56d8d0(p, attacker, 1313, other) != 0 or f56d8d0(p, attacker, 1540, other) != 0:
				to_self = difference
			m.set_u8(out + 1, m.u8(out + 1) | 8)
	else:
		to_self = _s32(enemy_value - attack)
		if (mode & 1) == 0:
			m.set_u16(out, flags | 1024)
	if m.u32(JoeyMem.pl(other) + 1744) & 4194304:
		m.set_u16(out, m.u16(out) & 63487)
		to_enemy = 0
	if m.u32(JoeyMem.pl(p) + 1744) & 4194304:
		m.set_u16(out, m.u16(out) & 64511)
		to_self = 0
	if to_enemy > 0 and _s32(f5699a0(other, 1423)) > 0 and f56b220(333) != 0:
		to_enemy = 0
	if to_self > 0 and _s32(f5699a0(p, 1423)) > 0 and f56b220(333) != 0:
		to_self = 0
	card = f4022e0(m.u32(own)) & 65535
	if card == 409 and m.u8(enemy + 3) == 2:
		m.set_u8(out + 1, m.u8(out + 1) | 8)
	elif card == 1231:
		m.set_u16(out, m.u16(out) & 64511)
		to_self = 0
		to_enemy = 0 if (mode & 1) != 0 else 500
	elif card == 1251 and enemy_attack > 1899:
		m.set_u16(out, m.u16(out) & 64511)
	var score: = s16(to_enemy - to_self)
	m.set_u16(out + 2, score)
	var useful: = score > 0 or (m.u16(out) >> 1 & 1024) > (m.u16(out) & 1024)
	m.set_u16(out, int(useful) << 3 | m.u16(out) & 65527)
	return 0


func f5b0d90(p: int, attacker: int, caution: int, out: int) -> int:
	if f56bf20(p, attacker) != 0 or f56bfd0(p, attacker) != 0:
		if f5b05a0(p, attacker, 5, caution) == 0:
			return 0
		m.set_u8(out, m.u8(out) | 2)
		var attack: = f56f690(p, attacker) & 65535
		m.set_u16(out, (attacker & 7) << 4 | m.u16(out) & 62351)
		m.set_u16(out + 2, attack)
		return int(s16(attack) > 0)
	m.set_u16(out, m.u16(out) & 65525)
	m.set_u16(out + 2, 0)
	var other: = 1 - p
	var local: = m.local(4)
	m.set_u32(local, p)
	for target in range(5):
		if f56bd80(p, attacker, other, target) == 0 or f5b05a0(p, attacker, target, caution) == 0:
			continue
		f5b0f40(p, attacker, target, local)
		if (m.u32(local) & 8) == 0:
			continue
		var old: = m.u16(out)
		var copy: = (old & 8) == 0 or m.s16(out + 2) < m.s16(local + 2)
		if not copy and m.u16(local + 2) == m.u16(out + 2):
			var new_target: = m.u32(local) >> 7 & 7
			copy = true
			if m.u8(JoeyMem.zone(other, new_target) + 6) & 2:
				copy = _s32(f56f6b0(other, new_target)) > _s32(f56f6b0(other, old >> 7 & 7))
		if copy:
			m.copy(out, local, 4)
	return m.u8(out) >> 3 & 1


func f5b1310(p: int) -> int:
	return f5b0b90(p)


func f5b1320(p: int, attacker: int) -> int:
	var result: = f5b0d90(p, attacker, 0, 10844582) & 1
	m.set_u16(10844582, result << 2 | m.u16(10844582) & 65531)
	return result


func f5b1360(p: int, mode: int) -> int:
	var result: = -1
	var best: = _s32(f5b08b0(p))
	var killed: = m.u8(10844586) >> 3 & 7
	var tribute_refs: = m.local(4)
	m.set_u32(tribute_refs, p)
	for i in range(m.u8(JoeyMem.pl(p) + 8)):
		var index: = m.u16(_jzd_hand(10837348, p, i)) & 4095
		if f5aab90(p, index) == 0 or f5ae3e0(p, 2, f4022e0(index)) != 0 or f5ae220(index) != 0:
			continue
		var level: = f4026c0(index) & 65535
		var tributes: = 0
		if level in [1, 2, 3, 4]:
			if mode == 1:
				continue
		elif level in [5, 6]:
			if mode == 0:
				continue
			var ref: = f5aece0(p, -1, index, 0) & 65535
			m.set_u16(tribute_refs, ref)
			if ref == 65535:
				continue
			tributes = 1
		else:
			if mode == 0:
				continue
			var ref: = f5aece0(p, -1, index, 0) & 65535
			m.set_u16(tribute_refs, ref)
			ref = f5aece0(p, ref, index, 0) & 65535
			m.set_u16(tribute_refs + 2, ref)
			if ref == 65535:
				continue
			tributes = 2
		f5b08e0(p)
		f5b09c0(p)
		var placed: = f5b1610(p, index, tributes, tribute_refs)
		var stats: = _jzd_stats(p, placed)
		var attack: = _s32(m.u32(stats + 4))
		var score: = _s32(f5b0a50(p))
		var count: = f569d50(p)
		m.set_u16(10844586, (count & 7) << 6 | m.u16(10844586) & 65087)
		count = f569d50(1 - p)
		m.set_u16(10844586, (count & 7) << 9 | m.u16(10844586) & 61951)
		f5b0950(p)
		var new_killed: = m.u8(10844586) >> 3 & 7
		if attack > 899 and (m.u16(10844588) & (1 << (placed & 31))) != 0 and ((score == best and killed < new_killed and (m.u16(10844586) & 448) != 0) or best < score):
			killed = new_killed
			result = i
			best = score
	return result
