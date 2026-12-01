class_name DuelPortO
extends DuelPortN



func f57dbb0(priority: int, id: int) -> int:
	id &= 65535
	if id > 15 and id < 21:
		return 1
	if priority > 0:
		if id in [1010, 671, 335, 336, 347, 730, 954, 1008, 1027, 1029, 1030, 1056, 1061, 1068, 1179]:
			return 1
		if id == 582 and f545060(0, 347) + f544a00(0, 347) != 0:
			return 1
		if id == 1106 and f57d6f0(0, -1, 1, 0) <= f57d6f0(1, -1, 1, 0):
			return 1
	return int(priority >= 2 and id in [57, 419, 1901])


func f57de50(base: int, player: int) -> int:
	var offset: = (player & 1) * 3412
	for stage in range(3):
		var best: = -1
		var score: = 9999
		for slot in range(m.u8(10557766 + offset)):
			var address: = (10559416 if stage == 0 else base + 1652) + offset + slot * 4
			var index: = m.u16(address) & 4095
			if stage < 2 and (index == 0 or ctype(index) >= 21):
				continue
			if stage == 0 and f541950(index) != 0:
				continue
			if f57dbb0(1, f401a70(index)) != 0:
				continue
			var value: = f445850(index) + f445810(index)
			if value < score:
				score = value
				best = slot
		if best >= 0:
			return best
	return -1


func f57e1c0(base: int, player: int) -> int:
	var offset: = (player & 1) * 3412
	for stage in range(2):
		var best: = -1
		var score: = -1
		for slot in range(m.u8(10557766 + offset)):
			var index: = m.u16(base + offset + 1652 + slot * 4) & 4095
			if index == 0 or ctype(index) >= 21 or f5421c0(index) != 0:
				continue
			if f57dbb0(1, f401a70(index)) != 0:
				continue
			var value: = f445810(index)
			if value > score and (stage != 0 or f4457d0(index) > 4):
				score = value
				best = slot
		if best >= 0:
			return best
	return -1


func f57e380() -> int:
	if (f57d2c0(1, 1008) >= 0 or f57d2c0(1, 1160) >= 0 or f5802d0(1095) != 0) and f543330(1) > 0:
		var best: = f57e1c0(10557764, 1)
		if best >= 0:
			return best
	for slot in range(m.u8(10561178)):
		if f401a70(m.u16(10562828 + slot * 4) & 4095) == 474:
			return slot
	return f57de50(10557764, 1)


func f57e440(attacker: int, target: int, out: int) -> int:
	var attack: = f547c60(1, attacker)
	m.set_u16(out, ((((target & 7) << 3) | (attacker & 7)) << 4) | (m.u16(out) & 61445))
	m.set_u16(out + 2, 0)
	m.set_u16(out + 4, 0)
	var flags: = m.u8(10557794 + target * 148)
	if (flags & 1) == 0:
		var opponent: = f547c60(0, target)
		if opponent < attack:
			m.set_u16(out, m.u16(out) | 2056)
			m.set_u16(out + 4, attack - opponent)
		elif attack < opponent:
			m.set_u8(out + 1, m.u8(out + 1) | 4)
			m.set_u16(out + 4, attack - opponent)
		else:
			m.set_u8(out + 1, m.u8(out + 1) | 12)
	else:
		var defense: = f547c80(0, target)
		if (flags & 2) == 0:
			defense = 1
			for slot in range(5):
				if f571810(1, slot, 1) != 0:
					defense = maxi(defense, f547c60(1, slot))
			defense -= 1
		if defense < attack:
			m.set_u16(out, m.u16(out) | 2056)
		elif attack < defense:
			m.set_u16(out + 4, attack - defense)
	return 0


func f57e540(attacker: int, out: int) -> int:
	if (f571600(1, attacker) != 0 or f5431b0(0) == 0) and f401a70(m.u16(10561200 + attacker * 148) & 4095) != 1523:
		m.set_u8(out, m.u8(out) | 6)
		m.set_u16(out + 4, f547c60(1, attacker))
		m.set_u16(out, ((attacker & 7) << 4) | (m.u16(out) & 62351))
		return 1
	m.set_u8(out, m.u8(out) & 245)
	var scratch: = m.local(6)
	for target in range(5):
		if (m.u32(10557788 + target * 148) & 4095) == 0:
			continue
		f57e440(attacker, target, scratch)
		if (m.u32(scratch) & 8) == 0:
			continue
		if (m.u16(out) & 8) != 0 and m.s16(scratch + 4) <= m.s16(out + 4):
			if f547c80(0, (m.u32(scratch) >> 7) & 7) <= f547c80(0, (m.u16(out) & 896) >> 7):
				continue
		m.copy(out, scratch, 6)
	return (m.u8(out) & 8) >> 3


func f57e690(attack: int, target: int) -> int:
	var flags: = m.u8(10557794 + target * 148)
	var value: = f547c60(0, target) if (flags & 1) == 0 else f547c80(0, target)
	if (flags & 1) != 0 and (flags & 2) == 0:
		return 1
	return int( not (attack <= value and (value != attack or (flags & 1) != 0)))


func f57e6e0(attack: int) -> int:
	if f5431b0(0) == 0:
		return 1
	for target in range(5):
		if (m.u32(10557788 + target * 148) & 4095) != 0 and f57e690(attack, target) != 0:
			return 1
	return 0


func f57e740() -> int:
	m.set_u16(10564684, m.u16(10564684) & 62457)
	m.set_u16(10564688, 0)
	var attackers: Array[int] = []
	for slot in range(5):
		if f571810(1, slot, 1) != 0:
			attackers.append(slot)
	if attackers.is_empty():
		return 0



	var local14: = 0
	var swapped: = true
	while swapped:
		swapped = false
		for i in range(attackers.size() - 1):
			var first: = attackers[i]
			var second: = attackers[i + 1]
			var id: = f401a70(m.u16(10561200 + second * 148) & 4095)
			local14 = f547c60(1, first) & 4294967295
			if f547c60(1, second) < local14 and id not in [550, 744, 761]:
				attackers[i] = second
				attackers[i + 1] = first
				swapped = true
	var out: = m.local(8)
	m.set_u32(out, local14)
	for attacker in attackers:
		f547c60(1, attacker)
		if f57e540(attacker, out) != 0:
			m.copy(10564684, out, 6)
			m.set_u16(10564684, m.u16(10564684) | 4)
			return 1
	return 0


func f57e8d0() -> int:
	m.copy(10564692, 10557764, 6828)
	return 0


func f57e8f0() -> int:
	m.copy(10557764, 10564692, 6828)
	return 0


func f57e910() -> int:
	for slot in range(5):
		var flags: = 10561206 + slot * 148
		var index: = m.u16(flags - 6) & 4095
		if index != 0 and f541d10(f401a70(index), 0) == 0:
			m.set_u16(flags, (m.u16(flags) & 65022) | 2)
			m.set_u16(10561198, m.u16(10561198) & ~ (1 << slot))
	return 0


func f57e980(hand: int, tributes: int) -> int:
	for shift in [0, 4, 8, 12]:
		if ((tributes >> shift) & 15) != 0:
			var zone: int = 10561200 + ((tributes >> shift) & 7) * 148
			m.set_u32(zone, m.u32(zone) & 4294963200)
	var slot: = f543360(1)
	var address: = 10561200 + slot * 148
	m.set_u32(address, m.u32(address) ^ ((m.u32(10562828 + hand * 4) ^ m.u32(address)) & 4095))
	m.set_u16(address + 6, (m.u16(address + 6) & 65534) | 2)
	return 0


func f57ea80() -> int:
	m.set_u32(10571520, m.u32(10571520) & 4294967232)
	var damage: = 0
	if f571d30(1) != 0:
		f571c30(10557764, 1, 0, 0)
		while f57e740() != 0:
			var outcome: = m.u32(10564684)
			m.set_u16(10561198, m.u16(10561198) | (1 << ((outcome >> 4) & 7)))
			if (outcome & 1024) != 0:
				var address: = 10561200 + ((outcome >> 10) & 1) * 148
				m.set_u32(address, m.u32(address) & 4294963200)
				var old: = m.u16(10571520)
				m.set_u16(10571520, old ^ (((old + 1) ^ old) & 7))
			if (outcome & 2048) != 0:
				var address: = 10557788 + ((outcome >> 11) & 1) * 148
				m.set_u32(address, m.u32(address) & 4294963200)
				var old: = m.u16(10571520)
				m.set_u16(10571520, old ^ ((((old & 248) + 8) ^ old) & 56))
			damage += m.s16(10564688)
	return damage


func f57eb90(flip: int) -> int:
	f57e8d0()
	if flip != 0:
		f57e910()
	var result: = f57e740()
	f57e8f0()
	return result


func f5802d0(id: int) -> int:
	var effect: = m.local(20)
	for slot in range(5, 10):
		var index: = m.u32(10561200 + slot * 148) & 4095
		if index == 0:
			continue
		m.clear(effect, 20)
		m.set_u16(effect, index)
		m.set_u32(effect + 2, 1)
		if f401a70(index) == s16(id) and f5691b0(effect, 1, slot) != 0:
			return 1
	return 0


func f5808c0() -> int:
	var enemy: = f547c60(0, f57d7d0(0, -1, 1, 0))
	var own: = f547c60(1, f57d7d0(1, -1, 1, 0))
	var lp: = m.u16(10561176)
	if enemy < lp and enemy - own < lp and enemy <= own:
		var total: = 0
		for slot in range(5):
			total += f547c60(0, slot)
		return int(lp < total)
	return 1


func f581bf0(attack: int, defense: int) -> int:
	var enemy: = f57d6f0(0, -1, 1, 0)
	var own: = f57d6f0(1, -1, 1, 0)
	var own_def: = f57d6f0(1, -1, 0, 1)
	if f5431b0(0) == 0 and m.u16(10557764) <= f57da00(1) and attack != 0:
		return 0
	if enemy - attack > 999:
		return 1
	if attack < defense:
		if attack == 0:
			return 1
		if attack < enemy or attack < 1900:
			if maxi(own, own_def) <= defense and defense > 1500:
				return 1
			if f5431b0(0) == 0 or attack < enemy:
				return -1
	elif attack < enemy and (enemy - attack > 300 or m.u16(10561176) < 301):
		return -1
	return 0


func f581cd0(index: int, fallback: int) -> int:
	var id: = f401a70(index) & 65535
	if id in [1240, 730, 15, 499, 511, 1109, 1122, 1246, 1254, 1332, 1334]:
		return 0
	if id == 1243:
		return 1
	if f541d10(id, 1) != 0 or f541d10(id, 0) != 0:
		return 1
	var choice: = f581bf0(f445810(index), f445850(index))
	return fallback if choice == -1 else choice


func f581e00() -> int:
	m.clear(10564672, 6856)
	issue((m.u16(10564594) << 15) | 82, 0, 0, 0)
	return 1


func f583c80() -> int:
	if m.u8(10564669) == 0:
		if f571d30(m.u8(10564594) & 1) == 0 or f57eb90(0) == 0:
			return 1
		m.set_u8(10564669, m.u8(10564669) + 1)
		m.set_u16(10564594, m.u16(10564594) & 32895)
		m.set_u8(10564596, 0)
	return f575e50(m.u8(10564594) & 1)


func f583cf0() -> int:
	var target: = m.u32(5952424 + m.u8(10564665) * 4)
	if target == 0:
		return 1
	if invoke_original(target) != 0:
		m.set_u8(10564665, m.u8(10564665) + 1)
		m.set_u8(10564669, 0)
		m.set_u8(10564666, 0)
	return 0


func f57ebc0(out_damage: int) -> int:
	var blocked: = false
	for slot in range(5):
		if (m.u32(10561200 + slot * 148) & 4095) != 0 and f545620(1, slot, 1027) != 0:
			blocked = true
			break
	f57e8d0()
	f57e910()
	var best_damage: = f57ea80()
	var best_kills: = (m.u32(10571520) >> 3) & 7
	f57e8f0()
	var best: = -1
	for hand in range(m.u8(10561178)):
		var index: = m.u16(10562828 + hand * 4) & 4095
		if f57a490(1, index) == 0 or f57dbb0(2, f401a70(index)) != 0 or f5421c0(index) != 0:
			continue
		var level: = f4457d0(index)
		var tributes: = 0
		var cost: = 0
		if level in [1, 2, 3, 4]:
			if blocked:
				continue
		elif level in [5, 6]:
			tributes = f57ceb0(-1, 0)
			if tributes == -1:
				continue
			cost = f547c60(1, tributes)
			tributes |= 8
		else:
			var first: = f57ceb0(-1, 0)
			var second: = f57ceb0(first, 0)
			if first == -1 or second == -1:
				continue
			cost = maxi(f547c60(1, first), f547c60(1, second))
			tributes = (second & 7) | (first << 4) | 8
		if cost >= f445810(index):
			continue
		f57e8d0()
		f57e980(hand, tributes)
		f57e910()
		var damage: = f57ea80()
		_o_simulation_counts()
		f57e8f0()
		var result: = m.u32(10571520)
		if (damage == best_damage and best_kills < ((result >> 3) & 7) and (result & 448) != 0) or best_damage < damage:
			if damage > 0:
				best_damage = damage
			best_kills = (result >> 3) & 7
			best = hand
	m.set_u32(out_damage, best_damage)
	return best


func _o_simulation_counts() -> void :
	var flags: = m.u16(10571520)
	flags ^= ((f5431b0(1) << 6) ^ flags) & 448
	flags ^= ((f5431b0(0) << 9) ^ flags) & 3584
	m.set_u16(10571520, flags)


func f57eef0() -> int:
	f57e8d0()
	f57e910()
	var best_damage: = f57ea80()
	f57e8f0()
	var best: = -1
	var best_kills: = 0
	for hand in range(m.u8(10561178)):
		var index: = m.u16(10562828 + hand * 4) & 4095
		if f57a490(1, index) == 0 or f57dbb0(2, f401a70(index)) != 0 or f5421c0(index) != 0 or f4457d0(index) > 4:
			continue
		f57e8d0()
		f57e980(hand, 0)
		f57e910()
		var damage: = f57ea80()
		_o_simulation_counts()
		f57e8f0()
		var result: = m.u32(10571520)
		if (damage == best_damage and best_kills < ((result >> 3) & 7) and (result & 448) != 0) or best_damage < damage:
			if damage > 0:
				best_damage = damage
			best_kills = (result >> 3) & 7
			best = hand
	return best


func f57f9c0(effect: int, id: int) -> int:
	var index: = f401ad0(id)
	if m.u16(10561176) <= f551230(1, index):
		return 0
	if ((m.u8(10564588) & 32) != 0 and ctype(index) == 22) or ((m.u8(10564588) & 64) != 0 and ctype(index) == 21):
		return 0
	for slot in range(5, 10):
		var zone: = 10561200 + slot * 148
		if (m.u32(zone) & 4095) == 0 or (m.u8(zone + 6) & 2) != 0 or (m.u8(zone + 143) & 2) == 0:
			continue
		if (f401a70(m.u16(zone) & 4095) & 65535) != id or f551dc0(effect, 1, slot) == 0:
			continue
		issue(32775, 0, 0, 0)
		f54e640(1, slot, 0)
		var descriptor: = (((m.u16(effect + 2) & 4294966336) | ((slot & 31) | 4294934560) << 1) << 15) | (m.u32(zone) & 4095)
		f53bac0(descriptor & 4294967295, m.u32(effect + 6))
		return 1
	return 0


func f580370(id: int) -> int:
	var hand: = f57d2c0(1, id)
	var index: = f401ad0(id)
	var kind: = ctype(index)
	if kind > 20 and kind < 23 and csub(index) == 2:
		if (m.u32(10562680) & 4095) != 0 or f543fc0() == s16(id):
			return 0
	var effect: = m.local(20)
	var equip_ids: = [300, 301, 302, 303, 304, 305, 306, 307, 308, 309, 310, 311, 312, 313, 314, 315, 316, 318, 320, 321, 322, 323, 324, 325, 326, 327, 651, 653, 657, 667, 1012, 1013, 1042, 1182, 1203, 1420]
	if (id & 65535) in equip_ids:
		var valid: = false
		for slot in range(5):
			m.clear(effect, 20)
			m.set_u16(effect, index)
			m.set_u8(effect + 2, 1)
			if f54fc80(effect, ((slot & 255) << 8) | 1) != 0:
				valid = true
		if not valid:
			return 0
	if f551230(1, index) >= m.u16(10561176):
		return 0
	if ((m.u8(10564588) & 32) != 0 and kind == 22) or ((m.u8(10564588) & 64) != 0 and kind == 21):
		return 0
	for slot in range(5, 10):
		var zone: = 10561200 + slot * 148
		m.clear(effect, 20)
		m.set_u16(effect, m.u16(zone) & 4095)
		m.set_u16(effect + 2, ((slot & 63) << 4) | 1)
		if m.u16(effect) != 0 and (m.u8(zone + 143) & 2) != 0 and (m.u8(zone + 6) & 2) == 0:
			if f401a70(m.u16(effect)) == s16(id) and f551a40(effect, 0, 0) != 0:
				issue(32913, slot, 0, 0)
				f53baa0(((m.u32(zone) & 4095) | (((slot & 31) | 4294934560) << 16)) & 4294967295, 0)
				return 1
	if kind != 21 and f5435a0(1, index) != 0 and hand >= 0:
		m.clear(effect, 20)
		m.set_u16(effect, m.u16(10562828 + hand * 4) & 4095)
		m.set_u8(effect + 2, 177)
		if f551a40(effect, 0, 1) != 0:
			m.set_u8(10564670, hand)
			m.set_u8(10564666, 200)
			return 1
	return 0


func f5806d0() -> int:
	var effect: = m.local(20)
	m.set_u8(10564667, 0)
	while m.u8(10564667) < 5:
		m.set_u8(10564668, 0)
		while m.u8(10564668) < 5:
			var slot: = m.u8(10564668)
			var zone: = 10561200 + slot * 148
			var id: = m.s16(5952412 + m.u8(10564667) * 2)
			m.clear(effect, 20)
			m.set_u16(effect, m.u16(zone) & 4095)
			m.set_u16(effect + 2, (slot << 4) | 1)
			if m.u16(effect) != 0 and f401a70(m.u16(effect)) == id and (m.u8(zone + 6) & 2) != 0 and f551a40(effect, 0, 0) != 0:
				if id == 511 and f580370(1902) != 0:
					_o_prepare_hand_effect()
					return 0
				if id != 511 or f5431b0(1) > 1:
					f53baa0(((m.u32(zone) & 4095) | (((slot & 31) | 4294934592) << 16)) & 4294967295, 0)
					return 1
			m.set_u8(10564668, slot + 1)
		m.set_u8(10564667, m.u8(10564667) + 1)
	return 0


func _o_s32(value: int) -> int:
	return value - 4294967296 if value >= 2147483648 else value

func _o_prepare_hand_effect() -> void :
	m.set_u8(10564621, 0)
	m.set_u8(10564623, m.u8(10564623) | 1)
	m.set_u8(10564616, m.u8(10564616) | 2)
	m.set_u8(10564624, m.u8(10564670))
	m.set_u16(10564612, m.u16(10562828 + m.u8(10564670) * 4) & 4095)


func f581430() -> int:
	var state: = m.u8(10564666)
	if state == 0:
		if (m.u16(10557770) & 8192) == 0:
			var own: = f57d6f0(1, -1, 1, 0)
			var stats: = m.local(12)
			for slot in range(5):
				var zone: = 10557788 + slot * 148
				if (m.u32(zone) & 4095) != 0 and (m.u8(zone + 6) & 1) == 0:
					f546470(0, slot, stats)
					if _o_s32(m.u32(stats + 4)) < own and f580370(970) != 0:
						return 0
		return 1
	if state == 200:
		_o_prepare_hand_effect()
		m.set_u8(10564666, 201)
	elif state != 201:
		return 1
	var allowed: = int(f542f30(0, 1180) == 0 and f542f30(1, 1180) == 0)
	f570040(allowed, 0, 0)
	if (m.u8(10564616) & 2) == 0:
		m.set_u8(10564666, 0)
	return 0


func f582190(slot: int) -> int:
	var player: = m.u8(10564594) & 1
	var enemy: = 1 - player
	if f544100(player, slot) == 0 or f56e600(player) == 0:
		return 0
	var zone: = 10557788 + player * 3412 + slot * 148
	if (m.u8(zone + 6) & 2) != 0:
		return 0
	var id: = f401a70(m.u32(zone) & 4095) & 65535
	if f541d10(id, 0) == 0:
		return 0
	if id == 590:
		return int(m.u8(10557766 + player * 3412) < 6)
	if id in [83, 223]:
		return int(f543a50(enemy, 21) + f543cd0(enemy, 0) != 0)
	if id == 585:
		return int(f543b40(enemy) > 1)
	if id in [500, 540, 601, 640]:
		return int(f5431b0(enemy) != 0)
	if id in [1106, 1163]:
		return int(f5431b0(enemy) >= f5431b0(player))
	return 1


func f581e40() -> int:
	var player: = m.u16(10564594) & 1
	var enemy: = 1 - player
	if f57ce60(player) == 0:
		return 1
	if m.u8(10564669) == 0:
		if f581430() == 0:
			return 0
		m.set_u8(10564666, 0)
	elif m.u8(10564669) == 1:
		while m.u8(10564666) < m.u8(10557766 + player * 3412):
			var hand: = m.u8(10564666)
			var index: = m.u16(10559416 + player * 3412 + hand * 4) & 4095
			var slot: = f543570(player)
			if slot < 0:
				return 1
			var id: = f401a70(index) & 65535
			var place: = false
			if id == 310:
				place = true
			elif id in [1030, 1033, 1029, 1154]:
				var kind: = 21 if id in [1030, 1033] else 22
				for target in range(5, 10):
					var zone: = 10557788 + target * 148 + enemy * 3412
					var entry: = m.u16(zone) & 4095
					if entry != 0 and ctype(entry) == kind and (m.u8(zone + 6) & 2) == 0:
						place = true
				if kind == 22:
					for h in range(m.u8(10557766 + enemy * 3412)):
						if ctype(m.u16(10559416 + enemy * 3412 + h * 4) & 4095) == 22:
							place = true
			elif id not in [1245, 1314]:
				place = ctype(index) == 21 or (ctype(index) == 22 and csub(index) == 5)
			if place:
				f56e0b0(player)
				issue((m.u16(10564594) << 15) | 197, f401a70(index), (hand << 4) | (slot & 15), 0)
				return 0
			m.set_u8(10564666, hand + 1)
	else:
		return 1
	m.set_u8(10564669, m.u8(10564669) + 1)
	return 0


func f583840() -> int:
	var stage: = m.u8(10564669)
	if stage == 0:
		f5806d0()
		m.set_u8(10564666, 0)
	elif stage == 1:
		var player: = m.u8(10564594) & 1
		if (m.u8(10557771 + player * 3412) & 32) != 0:
			return 1
		var stats: = m.local(12)
		while m.u8(10564666) < 5:
			var slot: = m.u8(10564666)
			if f544100(player, slot) == 0:
				m.set_u8(10564666, slot + 1)
				continue
			var flip_allowed: = f56e600(player)
			var zone: = 10557788 + player * 3412 + slot * 148
			var flags: = m.u16(zone + 6)
			var attack: = f547c60(player, slot)
			if (flags & 2) == 0:
				m.set_u16(zone + 6, flags | 2)
				attack = f547c60(player, slot)
				m.set_u8(zone + 6, m.u8(zone + 6) & 253)
			var id: = f401a70(m.u16(zone) & 4095)
			var flip: = false
			if (flags & 2) == 0 and flip_allowed != 0:
				flip = (id == 500 and f5431b0(1 - player) > 0) or id == 762 or (id == 1106 and f57d6f0(1, -1, 1, 1) < f57d6f0(0, -1, 1, 0))
			if flip:
				f57cad0(player, slot)
				m.set_u8(10564666, slot + 1)
				return 0
			f546470(1, slot, stats)
			var atk: = _o_s32(m.u32(stats + 4))
			var def: = _o_s32(m.u32(stats + 8))
			var prefer_def: = f57e6e0(attack) == 0 or attack < 1 or f581bf0(atk, def) == 1
			if prefer_def:
				if f581bf0(atk, def) != 0 and (flags & 3) == 2:
					f54d420(player, slot, 0, 0, 1)
					m.set_u8(10564666, slot + 1)
					return 0
			else:
				if (flags & 3) == 1 and f541d10(id, 1) == 0 and flip_allowed != 0:
					f57cad0(player, slot)
					m.set_u8(10564666, slot + 1)
					return 0
				if (flags & 3) == 3:
					f54d420(player, slot, 0, 0, 1)
					m.set_u8(10564666, slot + 1)
					return 0
			m.set_u8(10564666, slot + 1)
	else:
		return 1
	m.set_u8(10564669, m.u8(10564669) + 1)
	return 0


func f57f090(effect: int) -> int:
	if effect == 0:
		return 0
	var index: = m.u16(effect)
	var kind: = ctype(index)
	var lp: = m.u16(10561176)
	var enemy_lp: = m.u16(10557764)
	if lp <= f551230(1, index) or ((m.u8(10564588) & 32) != 0 and kind == 22) or ((m.u8(10564588) & 64) != 0 and kind == 21):
		return 0
	var id: = f401a70(index) & 65535
	if id in [1098, 1099, 685, 680, 681, 990, 1002, 1045, 1095, 1323, 1140, 1141, 1147, 1151, 1203, 1204, 1303, 1304, 1325, 1415, 1423, 1424, 1447, 1528, 1536]:
		return 1
	var p: = m.u8(effect + 6)
	var z: = m.u8(effect + 7)
	var target_p: = m.u8(effect + 8)
	var target_z: = m.u8(effect + 9)
	match id:
		1015:
			if (m.u16(effect + 2) & 1) != 0 and (m.u16(effect + 2) & 64512) == 17408:
				var enemy: = z if p == 0 else target_z
				var own: = z if target_p == 0 else target_z
				var flags: = m.u16(10561206 + own * 148)
				if (flags & 3) == 2:
					var stats: = m.local(12)
					f546470(0, enemy, stats)
					var enemy_attack: = _o_s32(m.u32(stats + 4))

					if (m.u8(10557794 + enemy * 148) & 1) != 0:
						enemy_attack = _o_s32(m.u32(stats + 8))
					f546470(1, own, stats)
					var own_attack: = _o_s32(m.u32(stats + 4))
					return int(own_attack <= enemy_attack and enemy_attack - own_attack < 500)
		960:
			var attack: = f547c60(p, z)
			if target_z < 5:
				var flags: = m.u8(10557794 + (target_p & 1) * 3412 + target_z * 148)
				var defense: = f547c80(target_p, target_z) if (flags & 1) != 0 else f547c60(target_p, target_z)
				return int(defense <= attack)
			return int(lp <= attack or attack > 1499)
		348:
			if (m.u8(10564594) & 1) == 0 and (m.u16(effect + 2) & 64512) == 16384:
				return int(f547c60(0, z) == f57d6f0(0, -1, 1, 0) or f542f30(1, 348) != 0)
		939:
			var own: = f57d6f0(1, -1, 1, 0)
			if own >= 0 and own < lp and enemy_lp < own:
				return 1
			var enemy: = f57d6f0(0, -1, 1, 0)
			if enemy >= 0 and enemy < lp:
				return int(enemy_lp < enemy or (enemy > 1499 and _o_s32((enemy_lp - enemy) & 4294967295) < lp))
		1005:
			var strongest: = 0
			for slot in range(5):
				strongest = maxi(strongest, maxi(f547c60(1, slot), f547c80(1, slot)))
			for slot in range(5):
				if (m.u8(10557794 + slot * 148) & 2) != 0 and f547c60(0, slot) > strongest:
					return 1
		1032:
			if f5431b0(0) * 500 < enemy_lp:
				return int(rng.rand() % 3 + 1 < f5431b0(0))
			return 1
		1038:
			return int(f57d2c0(1, 1221) != 0 or f57d2c0(1, 1071) != 0)
		1055, 1056:
			if id == 1055 and ((m.u16(effect + 2) & 1) == 0 or (m.u16(effect + 2) & 64512) != 16384):
				return 0
			var attack: = f547c60(p, z)
			var flags: = m.u8(10557794 + (target_p & 1) * 3412 + target_z * 148)
			var target_value: = f547c60(target_p, target_z) if (flags & 1) == 0 else f547c80(target_p, target_z)
			if target_value <= attack:
				if lp <= f547c60(p, z) or (f5431b0(1) == 0 and f5431b0(0) > 1):
					return 1
				var damage: = f57da00(p)
				return int(damage >= lp or f57da00(1 - p) <= damage)
		1092:
			return int(f5431f0(1, 1, 0) + f5431f0(0, 1, 0) > 2)
		1150:
			var count: = 0
			for player in range(2):
				for slot in range(5):
					var entry: = m.u32(10557788 + player * 3412 + slot * 148) & 4095
					if entry != 0 and f542150(entry) != 0:
						count += 1
			if count * 500 > enemy_lp:
				return 1
			var advantage: = 0
			for slot in range(5):
				var enemy: = m.u32(10557788 + slot * 148) & 4095
				var own: = m.u32(10561200 + slot * 148) & 4095
				if enemy != 0 and f542150(enemy) != 0:
					advantage += 1
				if own != 0 and f542150(own) != 0:
					advantage -= 1
			return int(advantage > 1)
		1178:
			for slot in range(5):
				var zone: = 10561200 + slot * 148
				if (m.u32(zone) & 4095) != 0 and (m.u8(zone + 6) & 2) != 0 and f543cf0(1, slot) >= 1:
					return 1
		1214:
			var attack: = f547c60(p, z)
			if (enemy_lp >> 1) <= attack or attack >= lp:
				return 1
			if _o_s32((enemy_lp - attack) & 4294967295) <= lp:
				return int(f5431b0(0) == 1)
			return 1
		1425:
			return int(f5431b0(0) != 0)
	return 0


func f57fb00(effect: int) -> int:
	var index: = m.u16(effect)
	var id: = f401a70(index) & 65535
	var lp: = m.u16(10561176)
	var in_chain: = (m.u8(effect + 2) & 1) != 0
	var counter: = 0
	if id == 1006 or (id > 328 and id < 335) or id in [337, 338, 339, 340, 341, 1069, 1125, 1126, 1127, 1128, 1129, 1130]:
		return 0
	var burn_costs: = {200: 200, 227: 500, 228: 600, 229: 800, 230: 1000, 1007: 300}
	if burn_costs.has(id) and lp > int(burn_costs[id]):
		return 0
	if id == 1039 and ((m.u8(10561178) * 200) & 65535) < lp:
		return 0
	if id in [83, 223, 1004, 1061, 1062, 1067, 1134, 1135]:
		counter = 689
	elif id in [335, 336]:
		if in_chain:
			return 0
		if f57f9c0(effect, 1019 if id == 335 else 1022) != 0:
			return 1
		counter = 660
	elif id == 347:
		var count: = 0
		for player in range(2):
			for slot in range(5):
				var entry: = m.u32(10557788 + player * 3412 + slot * 148) & 4095
				if entry != 0 and f542150(entry) != 0:
					count += 1
		if m.u16(10557764) < count * 500 and f57f9c0(effect, 1150) != 0:
			return 1
		if rng.rand() % 3 + 1 < count:
			counter = 1150
	elif id == 671:
		if in_chain or f543480(1, 0, 0, 0) == 0:
			return 0
		if f57f9c0(effect, 1062) != 0 or f57f9c0(effect, 689) != 0:
			return 1
		if f543480(1, 0, 0, 0) > 1 and m.u8(10561178) != 0 and f57f9c0(effect, 1029) != 0:
			return 1
		for slot in range(5, 11):
			var zone: = 10561200 + slot * 148
			if (m.u8(zone + 6) & 2) == 0:
				var card_id: = f401a70(m.u16(zone) & 4095) & 65535
				if card_id in [1082, 1015, 1016, 1075, 1076, 1203, 1204, 1447] and f57f9c0(effect, card_id) != 0:
					return 1
		return 0
	elif id in [1009, 1079]:
		if in_chain:
			return 0
		if f57f9c0(effect, 689) != 0:
			return 1
		var zone: = 10557788 + (m.u8(effect + 12) & 1) * 3412 + m.u8(effect + 13) * 148
		if (m.u32(zone) & 4095) != 0 and f401a70(m.u16(zone) & 4095) in [310, 1029]:
			return 0
	elif id == 1008:
		if in_chain:
			return 0
		if f57f9c0(effect, 1021) != 0:
			return 1
		counter = 1026
	elif id in [499, 1109, 1122, 1240, 1246, 1332]:
		counter = 1002
	if counter != 0 and f57f9c0(effect, counter) != 0:
		return 1
	if f541d10(f401a70(index), 0) != 0 and f57f9c0(effect, 1002) != 0:
		return 1
	var kind: = ctype(index)
	if kind == 21 and not in_chain:
		if f57f9c0(effect, 1033) != 0:
			return 1
		if lp >= 1001 and f57f9c0(effect, 1030) != 0:
			return 1
	elif kind == 22 and not in_chain:
		if f57f9c0(effect, 1154) != 0:
			return 1
		if m.u8(10561178) != 0 and f57f9c0(effect, 1029) != 0:
			return 1
	return int(f57f9c0(effect, 1447) != 0)


func f580940() -> int:
	var state: = m.u8(10564666)
	var activate: = 0
	match state:
		0:
			if (m.u32(10576260) & 512) != 0:
				m.set_u8(10564666, 100)
				return 0
		1:
			if f580370(1010) != 0 or f580370(1040) != 0:
				return 0
			if f5431b0(0) > 0 and f5431b0(1) == 0 and f580370(335) != 0:
				return 0
			if f5808c0() != 0 and f580370(335) != 0:
				return 0
			if f57d7d0(1, -1, 1, 1) < f57d7d0(0, -1, 1, 0) and f580370(335) != 0:
				return 0
			if f5431b0(0) > 0 and f5431b0(1) == 0 and f580370(336) != 0:
				return 0
			if f5431b0(0) > 0 and f580370(336) != 0:
				return 0
			if f5431f0(0, 0, 0) > 0 and f544be0(1) > 0 and f580370(1023) != 0:
				return 0
			if f5431b0(0) < f5431b0(1) and f580370(1059) != 0:
				return 0
			if f5431f0(0, 1, 0) >= 1:
				activate = 1001
		2:
			if f544280(0, -1) > 0 and (m.u8(10561184) & 16) == 0 and f542f30(0, 347) == 0:
				for hand in range(m.u8(10561178)):
					var index: = m.u16(10562828 + hand * 4) & 4095
					if ctype(index) != 0 and ctype(index) < 21 and f5421c0(index) == 0 and f4457d0(index) > 4 and (f4457d0(index) < 7 or f5431b0(1) != 0):
						if f580370(1027) != 0 or f580370(1068) != 0:
							return 0
			for slot in range(5):
				var zone: = 10557788 + slot * 148
				if (m.u32(zone) & 4095) != 0 and (m.u8(zone + 6) & 2) != 0 and f547c60(0, slot) > 1799 and f580370(1068) != 0:
					return 0
			if f580370(1008) != 0:
				return 0
			var target: = f57d330(f401ad0(1160))
			if target >= 0:
				var index: = m.u32(10556964 + target * 4) & 4095
				if f445810(index) >= 1001 or (f541950(index) == 1 and f541d10(f401a70(index), 0) == 0):
					activate = 1160
		3:
			if (m.u32(10576260) & 1) != 0:
				if f57d2c0(1, 1008) != -1 and f580370(968) != 0:
					return 0
				if f57d2c0(1, 1160) != -1 and f580370(968) != 0:
					return 0
				for i in range(mini(3, m.u8(10561179))):
					var id: = f401a70(m.u16(10563148 + i * 4) & 4095)
					if id in [1008, 335, 336, 968, 1160] and f580370(968) != 0:
						return 0
			else:
				activate = 968
		4:
			var valuable: = f542e60(1, 1038, -1) > 0
			for id in [16, 17, 18, 19, 20, 335, 336, 656, 1008, 1027, 1056, 1068, 1160]:

				if f57d2c0(0, id) != 0:
					valuable = true
			if valuable and f580370(1221) != 0:
				return 0
			m.set_u8(10564666, (state + 1) & 255)
			m.set_u8(10564667, 0)
			m.set_u8(10564668, 0)
			return 0
		5:
			m.set_u8(10564667, 0)
			while m.u8(10564667) < 55:
				var i: = m.u8(10564667)
				if f580370(m.s16(5891144 + i * 2)) != 0:
					return 0
				m.set_u8(10564667, i + 1)
			var effect: = m.local(20)
			if f5431f0(1, 1, 0) > 0:
				m.set_u8(10564667, 0)
				while m.u8(10564667) < 37:
					var i: = m.u8(10564667)
					var id: = m.s16(5891256 + i * 2)
					m.clear(effect, 20)
					m.set_u16(effect, f401ad0(id))
					m.set_u16(effect + 2, 1)
					var target: = f57d8b0(effect, 1, -1)
					if target >= 0 and f547c60(1, target) > 1299 and f580370(id) != 0:
						return 0
					m.set_u8(10564667, i + 1)
			if f5431f0(1, 1, 0) > 0 and m.u16(10561176) < m.u16(10557764) and f57d6f0(1, -1, 1, 0) > 1499:
				m.clear(effect, 20)
				m.set_u16(effect, f401ad0(656))
				m.set_u16(effect + 2, 1)
				var target: = f57d8b0(effect, 1, -1)
				if f545620(1, target, 656) != 0:
					target = f57d8b0(effect, 1, target)
				if target >= 0 and f547c60(1, target) > 1499 and f580370(656) != 0:
					return 0
			if f5431b0(0) > 0:
				var strongest: = 0
				for slot in range(5):
					var zone: = 10561200 + slot * 148
					if (m.u32(zone) & 4095) != 0 and (m.u8(zone + 6) & 1) == 0:
						strongest = maxi(strongest, f547c60(1, slot))
				for slot in range(5):
					var zone: = 10557788 + slot * 148
					if (m.u32(zone) & 4095) != 0 and (m.u8(zone + 6) & 1) == 0:
						f546470(0, slot, effect)
						if strongest <= _o_s32(m.u32(effect + 4)) and _o_s32(m.u32(effect + 8)) < strongest and f580370(1043) != 0:
							return 0
			return 1
		100:
			if f57dad0() == 0 and (f5430d0(1, 47) >= 1 or f5430d0(1, 573) >= 1):
				activate = 335
		101:
			if f580370(968) != 0 or f580370(1010) != 0:
				return 0
		102:
			if f57dad0() == 0 and (f5431f0(0, 1, 0) < 1 or f5431b0(1) != 0):
				return 1
			if f542e60(1, 347, -1) != 0:
				return 1
			return 0 if f580370(347) != 0 else 1
		200, 201:
			if state == 200:
				_o_prepare_hand_effect()
				m.set_u8(10564666, 201)
			f570040(int(f542f30(0, 1180) == 0 and f542f30(1, 1180) == 0), 0, 0)
			if (m.u8(10564616) & 2) == 0:
				m.set_u32(10564666, m.u32(10564666) & 16777215)
			return 0
		_:
			return 1
	if activate != 0 and f580370(activate) != 0:
		return 0
	m.set_u8(10564666, m.u8(10564666) + 1)
	return 0


func f581580() -> int:
	var blocked: = false
	for slot in range(5):
		if (m.u32(10561200 + slot * 148) & 4095) != 0 and f545620(1, slot, 1027) != 0:
			blocked = true
			break
	if not blocked and f543330(1) != 0:
		if f5431b0(0) >= 2:
			var hand: = f57d2c0(1, 601)
			if hand >= 0:
				return hand
		if f5431b0(0) >= 1:
			for id in [500, 540, 601, 255, 1049]:
				var hand: = f57d2c0(1, id)
				if hand >= 0:
					return hand
		if f543ab0(1, 22) >= 1:
			var hand: = f57d2c0(1, 427)
			if hand >= 0:
				return hand
		if f543ab0(1, 21) >= 1:
			var hand: = f57d2c0(1, 101)
			if hand >= 0:
				return hand
		if not (m.u8(10561178) > 2 and m.u8(10557766) <= m.u8(10561178) + 2):
			for id in [539, 590]:
				var hand: = f57d2c0(1, id)
				if hand >= 0:
					return hand
		if m.u8(10557767) <= 4:
			var hand: = f57d2c0(1, 561)
			if hand >= 0:
				return hand
		for pair in [[582, f543a30(0, 347)], [39, f543a30(0, 328)], [265, f543b40(0) - 1], [585, f543cd0(0, 0) - 1], [223, f543cd0(0, 0)]]:
			if int(pair[1]) >= 1:
				var hand: = f57d2c0(1, int(pair[0]))
				if hand >= 0:
					return hand
		if f5431b0(0) >= 1 and f5431b0(1) == 0:
			for id in [1163, 1106, 1114, 1115, 1307]:
				var hand: = f57d2c0(1, id)
				if hand >= 0:
					return hand
	var strongest_enemy: = 0
	for slot in range(5):
		strongest_enemy = maxi(strongest_enemy, f547c60(0, slot))
	var strongest_own: = f57d6f0(1, -1, 1, 0)
	var best: = -1
	for hand in range(m.u8(10561178)):
		var index: = m.u16(10562828 + hand * 4) & 4095
		var value: = maxi(f445810(index), f445850(index))
		if f57a490(1, index) == 0 or f57dbb0(2, f401a70(index)) != 0 or f5421c0(index) != 0:
			continue
		if not ((strongest_own < value and strongest_enemy <= value) or (blocked and f4457d0(index) > 4)):
			continue
		if f4457d0(index) < 5 and f543330(1) == 0:
			continue
		if f57d060(index) != 0:
			strongest_own = value
			best = hand
	if best >= 0:
		return best
	if f543330(1) != 0:
		for hand in range(m.u8(10561178)):
			var index: = m.u16(10562828 + hand * 4) & 4095
			if f4457d0(index) < 5 and f57a490(1, index) != 0 and f57dbb0(2, f401a70(index)) == 0 and f5421c0(index) == 0:
				return hand
	return -1


func f583250() -> int:
	var player: = m.u16(10564594) & 1
	var stage: = m.u8(10564669)
	match stage:
		0:
			if (m.u8(10557772 + player * 3412) & 16) != 0 or f56e600(player) == 0 or f57ce60(player) == 0:
				if m.u8(10564665) > 3:
					return 1
				if m.u16(10564592) != 0:
					m.set_u8(10564669, 1)
					return 0
				return 1
			if f542e60(1 - player, 347, -1) > 0:
				m.set_u8(10564669, 1)
				return 0
			if m.u16(10564592) == 0:
				m.set_u8(10564669, 10)
				return 0
			var blocked: = false
			for slot in range(5):
				if (m.u32(10561200 + slot * 148) & 4095) != 0 and f545620(1, slot, 1027) != 0:
					blocked = true
					break
			var hand: = -1
			if not blocked and f57eb90(1) != 0:
				hand = f57eef0()
			var immediate: = hand >= 0
			if hand < 0:
				hand = f57ebc0(m.local(4))
			if hand >= 0:
				var acted: = _o_summon_from_hand(player, hand, 0, immediate, false)
				if acted == 1:
					return 1
				if acted == 2:
					return 0
		1:
			m.set_u8(10564666, 0)
			m.set_u8(10564667, 0)
			m.set_u8(10564668, 0)
		2:
			if f5806d0() != 0:
				m.set_u8(10564669, 0)
				return 0
		3:
			if f5808b0() == 0:
				return 0
			m.set_u8(10564666, 0)
			m.set_u8(10564667, 0)
			m.set_u8(10564668, 0)
		4:
			if f580940() != 0:
				m.set_u8(10564668, 0)
				m.set_u8(10564667, 0)
				m.set_u8(10564666, 0)
				m.set_u8(10564669, 10)
			return 0
		10:
			if f57ce60(player) == 0 or (m.u8(10557772 + player * 3412) & 16) != 0:
				return 1
			var hand: = f581580()
			if hand < 0:
				return 1
			var acted: = _o_summon_from_hand(player, hand, 1, false, true)
			if acted == 2:
				return 0
			if acted == 0 and f4457d0(m.u16(10559416 + player * 3412 + hand * 4) & 4095) == 0:
				return 1
			m.set_u8(10564669, 1)
			return 0
		_:
			return 1
	m.set_u8(10564669, m.u8(10564669) + 1)
	return 0


func _o_summon_from_hand(player: int, hand: int, fallback: int, immediate: bool, defensive: bool) -> int:
	var index: = m.u16(10559416 + player * 3412 + hand * 4) & 4095
	var position: = int(f581cd0(index, fallback) == 0)
	var level: = f4457d0(index)
	var slot: = f543360(player)
	var tributes: = 0
	var issuer: = player
	if immediate:
		f57c800(issuer, hand, slot, tributes, position)
		return 1
	if level == 0:
		return 0
	if level < 5:
		if defensive and slot < 0:
			return 0
	elif level < 7:
		slot = f57ceb0(-1, 0)
		if slot == -1:
			return 0
		if f582190(slot) != 0:
			f57cad0(player, slot)
			return 2
		tributes = slot | 144
	else:
		slot = f57ceb0(-1, 0)
		var second: = f57ceb0(slot, 0)
		if slot == -1 or second == -1:
			return 0
		for tribute in [slot, second]:
			if f582190(tribute) != 0:
				f57cad0(player, tribute)
				return 2
		tributes = ((second & 255) << 8) | (slot & 255) | 37008
		issuer = 1
	f57c800(issuer, hand, slot, tributes, position)
	return 1


func f582360() -> int:
	var player: = m.u16(10564594) & 1
	var stage: = m.u8(10564669)
	var effect: = m.local(20)
	if stage == 0:
		m.set_u8(10564666, 0)
		while m.u8(10564666) < 25:
			var i: = m.u8(10564666)
			var id: = m.s16(5891332 + i * 2)
			if f543cd0(player, id) != 0:
				var index: = f401ad0(id)
				if _o_priority_spell(id, player, false) and _o_can_pay_spell(player, index):
					m.clear(effect, 20)
					m.set_u16(effect, index)
					for slot in range(5, 10):
						var offset: = slot * 148
						var entry: = m.u32(10557788 + offset + player * 3412) & 4095

						if entry != 0 and entry == index and (m.u8(10561343 + offset) & 2) != 0 and f5691b0(effect, 1, slot) != 0:
							issue((m.u16(10564594) << 15) | 145, slot, 0, 0)
							f53baa0((((slot & 31) | 4294934560) << 16 | (index & 65535)) & 4294967295, 0)
							return 0
			m.set_u8(10564666, i + 1)
		m.set_u8(10564669, 1)
		stage = 1
	if stage == 1:
		m.set_u8(10564666, 0)
		while m.u8(10564666) < 25:
			var i: = m.u8(10564666)
			var id: = m.s16(5891332 + i * 2)
			if f57d2c0(player, id) >= 0:
				var index: = f401ad0(id)
				if _o_priority_spell(id, player, true) and _o_can_pay_spell(player, index):
					m.clear(effect, 20)
					m.set_u16(effect, index)
					m.set_u32(effect + 2, 177)
					if f551a40(effect, 0, 1) != 0 and f5435a0(player, index) != 0:
						m.set_u8(10564669, 2)
						return 0
			m.set_u8(10564666, i + 1)
		m.set_u8(10564669, 3)
		return 0
	if stage == 2:
		var id: = m.u16(5891332 + m.u8(10564666) * 2)
		var hand: = f57d2c0(player, id)
		var slot: = f543570(player)
		var immediate: = f542f30(1 - player, 1180) == 0 and f542f30(player, 1180) == 0
		var argument: = ((hand << 4) | (slot & 15)) & 255
		issue((m.u16(10564594) << 15) | 197, id, argument | (256 if immediate else 0), 0)
		if immediate:
			f53baa0(((((f543570(player) & 31) | 4294934560) << 16) | (f401ad0(id) & 65535)) & 4294967295, 0)
		m.set_u8(10564669, 0)
		return 0
	if stage == 3:
		if f57ce60(player) != 0 and f57d2c0(player, 424) >= 0 and f56ba50(player, 424, 0) > 0:
			f56e0b0(player)
			f54e680(player, f57d2c0(player, 424), 0, 1)
			f53baa0(((f401ad0(424) & 65535) | (m.u16(10564594) << 31) | 7208960) & 4294967295, 0)
			m.set_u8(10564669, 0)
			return 0
		m.set_u8(10564669, 4)
		stage = 4
	if stage >= 4 and stage <= 6:
		while stage <= 6:
			var id: = 1350 if stage == 4 else (378 if stage == 5 else 1520)
			var can_summon: = f57ce60(player) != 0 and f57d2c0(player, id) >= 0 and f543330(player) != 0
			if can_summon and stage == 4:
				can_summon = f5431b0(1 - player) - f5431b0(player) > 1
			if can_summon and stage == 5:
				can_summon = f543010(1 - player, 1243) + f543010(player, 1243) > 0
			if can_summon:
				var position: = int(f581cd0(f401ad0(id), 0) == 0)
				f57cd30(player, f57d2c0(player, id), f543360(player), 0, position)
				m.set_u8(10564669, 0)
				return 0
			stage += 1
			m.set_u8(10564669, stage)
	return 1


func _o_can_pay_spell(player: int, index: int) -> bool:
	if m.u16(10557764 + player * 3412) <= f551230(player, index):
		return false
	var kind: = ctype(index)
	return not (((m.u8(10564588) & 32) != 0 and kind == 22) or ((m.u8(10564588) & 64) != 0 and kind == 21))


func _o_priority_spell(id: int, player: int, from_hand: bool) -> bool:
	var enemy: = 1 - player
	if id > 336 and id < 346:
		return true
	if id in [1006, 1007, 1063, 1070, 1077]:
		return true
	match id:
		346:
			if from_hand:
				return m.u16(10557764 + enemy * 3412) < 2000 and m.u16(10557764 + player * 3412) > 1500
			return m.u16(10557764 + enemy * 3412) < m.u16(10557764 + player * 3412) + 500
		660:
			return not from_hand and f57d6f0(0, -1, 1, 0) > 1499
		671, 1079:
			return f543b40(enemy) > 0
		1080:
			return f543b40(enemy) > 0 and ( not from_hand or f543b40(player) == 0)
		1061:
			return f543b40(enemy) > 0 and f543b40(player) == 0
		1004:
			return f543a50(enemy, 21) > 0
		1009:
			return f543a50(enemy, 22) > 0
		1039:
			if from_hand:
				return false
			var hand: = m.u8(10557766 + enemy * 3412)
			return hand > 2 or hand * 200 > m.u16(10557764 + enemy * 3412)
		1071:
			return m.u8(10557766 + enemy * 3412) != 0
		1157, 1158:
			for slot in range(0 if id == 1157 else 5, 5 if id == 1157 else 10):
				var zone: = 10557788 + enemy * 3412 + slot * 148
				if (m.u32(zone) & 4095) != 0 and (m.u8(zone + 6) & 2) == 0:
					return true
	return false
