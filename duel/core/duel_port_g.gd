class_name DuelPortG
extends DuelPortF







func f5438c0(p: int) -> int:
	for z in range(5):
		var zone: = DuelMem.zone(p & 1, z)
		var index: = m.u16(zone) & 4095
		if index != 0 and (m.u8(zone + 6) & 2) != 0 and f541ce0(f401a70(index)) != 0:
			return 1
	return 0


func f543930(p: int) -> int:
	for z in range(5):
		var zone: = DuelMem.zone(p & 1, z)
		if (m.u32(zone) & 4095) != 0 and (m.u8(zone + 6) & 2) != 0:
			var attribute: = f545e70(p, z)
			if attribute != 0 and (attribute < 3 or attribute == 6):
				return 0
	return 1


func f543a50(p: int, kind: int) -> int:
	var count: = 0
	for z in range(5, 10):
		var zone: = DuelMem.zone(p & 1, z)
		var index: = m.u32(zone) & 4095
		if index != 0 and (m.u8(zone + 6) & 2) != 0 and ctype(index) == (kind & 65535):
			count += 1
	return count


func f543ab0(p: int, kind: int) -> int:
	var base: = DuelMem.pl(p & 1)
	var count: = 0
	for i in range(m.u8(base + 4)):
		if ctype(m.u16(base + 2292 + i * 4) & 4095) == (kind & 65535):
			count += 1
	return count


func f543b40(p: int) -> int:
	var count: = 0
	for z in range(5, 10):
		count += int((m.u32(DuelMem.zone(p & 1, z)) & 4095) != 0)
	return count


func f543b90(base: int, p: int, id: int) -> int:
	var count: = 0
	for z in range(11):
		var info: = base + (p & 1) * 3412 + 166 + z * 148
		var index: = m.u16(info - 142) & 4095
		if index != 0 and (m.u32(DuelMem.zone(p & 1, z)) & 4095) != 0 and (m.u16(info - 136) & 2) == 0 and (m.u16(info) & 1024) == 0 and (m.u16(info) & 512) != 0:
			if id == 0 or f401a70(index) == s16(id):
				count += 1
	return count


func f543c60(p: int, id: int) -> int:
	for z in range(5, 11):
		var zone: = DuelMem.zone(p & 1, z)
		if (m.u16(zone) & 4095) == f401ad0(id) and (m.u16(zone + 6) & 2) == 0 and (m.u16(zone + 142) & 1024) == 0 and (m.u16(zone + 142) & 512) != 0:
			return z
	return -1


func f543cd0(p: int, id: int) -> int:
	return f543b90(10557764, p, id)


func f543dd0(location: int, reference: int) -> int:
	var zone: = DuelMem.zone(location & 1, (location & 65535) >> 8)
	for i in range(m.u16(zone + 136)):
		if m.s16(zone + 8 + i * 2) == s16(reference):
			return 1
	return 0


func f544100(p: int, z: int) -> int:
	var zone: = DuelMem.zone(p & 1, z)
	if (m.u8(DuelMem.pl(p & 1) + 7) & 32) != 0:
		return 0
	if (m.u32(zone) & 4095) == 0 or (m.u16(zone + 6) & 1536) != 0 or f545620(p, z, 348) != 0 or f545620(p, z, 1244) != 0:
		return 0
	var id: = f401a70(m.u16(zone) & 4095)
	if f542f30(0, 1334) - int(id == 1334) + f542f30(1, 1334) >= 1:
		return 0
	if f542f30(1, 328) + f542f30(0, 328) > 0 and (m.u8(zone + 6) & 2) != 0 and f545c40(p, z) == 1:
		return 0
	return 1


func f544210(p: int, z: int) -> int:
	var index: = m.u16(DuelMem.zone(p & 1, z)) & 4095
	if index == 0:
		return 0
	var id: = f401a70(index)
	if id > 1919 and id < 2000:
		return 0
	return f543390(p, z)


func f544280(p: int, skip: int) -> int:
	if f542f30(0, 1418) >= 1 or f542f30(1, 1418) >= 1:
		return 0
	var count: = 0
	for z in range(5):
		if (m.u16(DuelMem.zone(p & 1, z)) & 4095) != 0 and z != skip and f544210(p, z) != 0:
			count += 1
	return count


func f5449b0(p: int, entry: int) -> int:
	var base: = DuelMem.pl(p & 1)
	for i in range(m.u8(base + 4)):
		if m.u32(entry) == m.u32(base + 2292 + i * 4):
			return 1
	return 0


func f544b70(p: int) -> int:
	var base: = DuelMem.pl(p & 1)
	var count: = 0
	for i in range(m.u8(base + 4)):
		count += int(ctype(m.u16(base + 2292 + i * 4) & 4095) < 21)
	return count


func f544be0(p: int) -> int:
	var base: = DuelMem.pl(p & 1)
	var count: = 0
	for i in range(m.u8(base + 2)):
		count += int(ctype(m.u16(base + 1652 + i * 4) & 4095) < 21)
	return count


func f544eb0(p: int) -> int:
	return _g_hand_kind(p, 21, false)


func f544f30(p: int) -> int:
	return _g_hand_kind(p, 22, false)


func f544fb0(p: int) -> int:
	return _g_hand_kind(p, 22, true)

func _g_hand_kind(p: int, kind: int, exclude_field: bool) -> int:
	var base: = DuelMem.pl(p & 1)
	for i in range(m.u8(base + 2)):
		var index: = m.u16(base + 1652 + i * 4) & 4095
		if index != 0 and ctype(index) == kind and ( not exclude_field or csub(index) != 2):
			return i
	return -1


func f5451f0(p: int, z: int) -> int:
	var offset: = (p & 1) * 3412 + z * 148
	var result: = offset
	for i in range(m.u16(10557924 + offset)):
		result = (result & 4294901760) | m.u16(10557796 + offset + i * 2)
		if m.u8(10557860 + offset + i * 2) == 5:
			return result
	return (result & 4294901760) | 65535


func f545510(p: int, z: int, only_spell: int, only_equip: int) -> int:
	var zone: = DuelMem.zone(p & 1, z)
	var count: = 0
	for i in range(m.u16(zone + 136)):
		var tag: = m.u8(zone + 72 + i * 2)
		if tag == 5:
			count += 1
		elif tag == 1:
			var reference: = m.u16(zone + 8 + i * 2)
			var index: = m.u16(DuelMem.zone(reference & 1, reference >> 8)) & 4095
			if index == 0:
				continue
			var accepted: = only_spell == 0 or ctype(index) == 22
			if only_equip != 0 and (ctype(index) < 21 or ctype(index) > 22 or csub(index) != 3) and not accepted:
				continue
			count += 1
	return count


func f545810(p: int, z: int, id: int) -> int:
	var zone: = DuelMem.zone(p & 1, z)
	for i in range(m.u16(zone + 136)):
		if m.s16(zone + 72 + i * 2) == 3 and f401a70(m.u16(zone + 8 + i * 2)) == s16(id):
			return 1
	return 0


func f545890(p: int, z: int, id: int) -> int:
	var zone: = DuelMem.zone(p & 1, z)
	for i in range(m.u16(zone + 136)):
		var tag: = m.u8(zone + 72 + i * 2)
		var reference: = m.u16(zone + 8 + i * 2)
		if tag == 0 or tag > 3:
			continue
		var index: = reference if tag == 3 else (m.u16(DuelMem.zone(reference & 1, reference >> 8)) & 4095)
		if f401a70(index) == s16(id):
			return i
	return -1


func f545930(p: int, z: int, target_p: int, target_z: int) -> int:
	var zone: = DuelMem.zone(p & 1, z)
	if (m.u32(zone) & 4095) == 0:
		return -1
	for i in range(m.u16(zone + 136)):
		var tag: = m.u8(zone + 72 + i * 2)
		var reference: = m.u16(zone + 8 + i * 2)
		if tag > 0 and tag < 3 and (reference & 255) == target_p and (reference >> 8) == target_z:
			return i
	return -1


func f5459b0(p: int, id: int) -> int:
	var count: = 0
	for z in range(5):
		var zone: = DuelMem.zone(p & 1, z)
		if (m.u32(zone) & 4095) != 0 and (m.u8(zone + 6) & 2) != 0 and f545620(p, z, id) != 0:
			count += 1
	return count


func f545a10(p: int, id: int) -> int:
	for z in range(5):
		var zone: = DuelMem.zone(p & 1, z)
		if (m.u32(zone) & 4095) != 0 and (m.u8(zone + 6) & 2) != 0 and f545620(p, z, id) != 0:
			return z
	return -1


func f545a70(p: int, z: int) -> int:
	var zone: = DuelMem.zone(p & 1, z)
	var index: = m.u32(zone) & 4095
	if index == 0 or z >= 5 or (m.u8(zone + 6) & 2) == 0:
		return -1
	var prop: = f401a20(index)
	var id: = f401a70(index)
	if id in [1326, 1329] and f543fc0() == 333:
		return -1
	for owner in range(2):
		var field: = DuelMem.zone(owner, 10)
		var field_index: = m.u16(field) & 4095
		if field_index == 0 or (m.u8(field + 143) & 4) != 0 or (m.u8(field + 6) & 2) == 0:
			continue
		var field_id: = f401a70(field_index) & 65535
		if field_id == 1069:
			if (m.u8(zone + 6) & 1) != 0:
				return owner
		elif field_id >= 329 and field_id <= 334:
			if m.s16(5890664 + (((prop >> 20) & 31) + (field_id - 329) * 24) * 2) != 0:
				return owner
		elif field_id >= 1125 and field_id <= 1130:
			if m.s16(5890952 + ((prop >> 29) - 9000 + field_id * 8) * 2) != 0:
				return owner
	return -1


func f545e70(p: int, z: int) -> int:
	var zone: = DuelMem.zone(p & 1, z)
	var index: = m.u16(zone) & 4095
	if index == 0:
		return 0
	var attribute: = f401a20(index) >> 29
	if z < 5 and (m.u8(zone + 6) & 2) != 0:
		for i in range(m.u16(zone + 136)):
			var reference: = m.u16(zone + 8 + i * 2)
			var equip: = DuelMem.zone(reference & 1, reference >> 8)
			var equip_index: = m.u16(equip) & 4095
			if m.u8(zone + 72 + i * 2) == 1 and equip_index != 0 and (m.u8(equip + 143) & 4) == 0 and f542f30(0, 1537) == 0 and f542f30(1, 1537) == 0 and (m.u16(10564588) & 256) == 0 and m.s8(10564588) >= 0 and f401a70(equip_index) == 1448:
				attribute = m.u16(equip + 142) >> 11
	return attribute


func f545240(p: int, z: int) -> int:
	var zone: = DuelMem.zone(p & 1, z)
	if (m.u8(zone + 6) & 2) == 0:
		f54c930(p, z)
		f54ca50(p, z, 0)
		return 0
	var effect: = m.local(20)
	var valid_ids: = [300, 301, 302, 304, 305, 306, 307, 308, 309, 311, 314, 315, 316, 318, 321, 322, 323, 324, 325, 326, 327, 651, 653, 667, 962, 1012, 1013, 1046, 1047, 1058, 1182, 1314, 1422, 1540, 1550]
	var i: = 0
	while i < m.u16(zone + 136):
		var reference: = m.u16(zone + 8 + i * 2)
		m.clear(effect, 20)
		if m.u8(zone + 72 + i * 2) == 1:
			var equip: = DuelMem.zone(reference & 1, reference >> 8)
			var index: = m.u16(equip) & 4095
			if f401a70(index) in valid_ids:
				m.set_u16(effect, index)
				m.set_u16(effect + 2, (((reference >> 8) & 63) << 4) | (reference & 1))
				if f54fc80(effect, ((z & 255) << 8) | (p & 255)) == 0:
					f54e250(reference & 255, reference >> 8, 1)
		i += 1
	return 0


func f545fb0(p: int, z: int, target_p: int, target_z: int) -> int:
	var effect: = m.local(20)
	m.clear(effect, 20)
	m.set_u16(effect, m.u16(DuelMem.zone(p & 1, z)) & 4095)
	m.set_u32(effect + 2, p & 1)
	return f54fc80(effect, ((target_z & 255) << 8) | (target_p & 255))


func f546020(p: int, z: int) -> int:
	if (m.u32(DuelMem.zone(p & 1, z)) & 4095) == 0:
		return 65535
	for owner in range(2):
		for slot in range(5):
			if f545930(owner, slot, p, z) >= 0:
				return (slot << 8) | owner
	return 65535


func f547ba0(p: int, z: int, target_p: int, target_z: int) -> int:
	var target: = DuelMem.zone(target_p & 1, target_z)
	var zone: = DuelMem.zone(p & 1, z)
	for row in range(6):
		if target_z < 5 and (m.u8(target + 6) & 2) != 0 and (f401a70(m.u16(target) & 4095) & 65535) == m.s16(5891048 + row * 16) and z < 5 and (m.u8(zone + 6) & 2) != 0:
			if m.u16(5891048 + (f545e70(p, z) + row * 8) * 2) != 0:
				return 1
	return 0


func f54c6e0(p: int, z: int, temporary: int) -> int:
	var zone: = DuelMem.zone(p & 1, z)
	var entry: = f5419b0(p, 0, z)
	var owner: = ((m.u8(zone + 144) >> 1) ^ (m.u32(entry) >> 12)) & 1
	for i in range(m.u16(zone + 136)):
		var reference: = m.u16(zone + 8 + i * 2)
		var tag: = m.u8(zone + 72 + i * 2)
		var extra: = m.u8(zone + 73 + i * 2)
		if tag == 1:
			var equip: = DuelMem.zone(reference & 1, reference >> 8)
			var index: = m.u16(equip) & 4095
			if index != 0 and (m.u8(equip + 6) & 2) != 0 and f401a70(index) in [1068, 1514] and (m.u8(equip + 143) & 4) == 0:
				owner = reference & 255
		elif tag in [3, 13, 14]:
			var id: = f401a70(reference) & 65535
			if id in [1068, 552, 640, 1514] or (id in [1027, 1255] and temporary == 0):
				owner = extra & 1
	return owner


func f54c860(p: int, a: int, b: int, c: int) -> int:
	issue((32768 if p != 0 else 0) | 134, a, b, c)
	return 0


func f54c930(p: int, z: int) -> int:
	var zone: = DuelMem.zone(p & 1, z)
	for i in range(m.u16(zone + 136) - 1, -1, -1):
		if m.u8(zone + 72 + i * 2) != 1:
			continue
		var reference: = m.u16(zone + 8 + i * 2)
		var equip: = DuelMem.zone(reference & 1, reference >> 8)
		var index: = m.u16(equip) & 4095
		if index != 0 and (m.u8(equip + 6) & 2) != 0 and (m.u8(equip + 143) & 4) == 0 and f401a70(index) in [1068, 1514]:
			issue((32768 if p != 0 else 0) | 77, ((i & 255) << 8) | (z & 255), index, ((reference & 255) << 8) | 13)
			break
	return 0


func f54cc10(source: int, p: int, both: int, include_spells: int, eligible_only: int) -> int:
	var saved: Array[int] = []
	saved.resize(10)
	for turn in range(both + 1):
		var player: = p if turn == 0 else 1 - p
		for z in range(5):
			var zone: = DuelMem.zone(player & 1, z)
			saved[player * 5 + z] = m.u16(zone) & 4095
			m.set_u32(zone, m.u32(zone) & 4294963200)
	for turn in range(both + 1):
		var player: = p if turn == 0 else 1 - p
		for z in range(11 if include_spells != 0 else 5):
			var zone: = DuelMem.zone(player & 1, z)
			if z < 5:
				m.set_u32(zone, m.u32(zone) ^ ((saved[player * 5 + z] ^ m.u32(zone)) & 4095))
			if eligible_only == 0 or f54f9f0(player, z) != 0:
				f555570(player, z)
				f56e3b0(source, player, z)
			if z < 5:
				m.set_u32(zone, m.u32(zone) & 4294963200)
	for turn in range(both + 1):
		var player: = p if turn == 0 else 1 - p
		for z in range(5):
			var zone: = DuelMem.zone(player & 1, z)
			m.set_u32(zone, m.u32(zone) ^ ((saved[player * 5 + z] ^ m.u32(zone)) & 4095))
	return 0


func f54cec0(p: int, z: int, entry: int) -> int:
	var id: = f401a70(m.u16(entry) & 4095)
	if id > 1919 and id < 2000:
		f54cf50(1 - p, p, z, entry)
	else:
		issue((32768 if p != 0 else 0) | 126, m.u16(entry), m.u16(entry + 2), z)
		f54ca50(p, z, 1)
	return 0


func f54cf50(source_p: int, p: int, z: int, entry: int) -> int:
	if z > 4:
		return 0
	var id: = f401a70(m.u16(entry) & 4095)
	var mask: = 32768 if p != 0 else 0
	if id > 1919 and id < 2000:
		m.set_u32(entry, m.u32(entry) | 2097152)
		issue(mask | 122, z, 0, 0)
		f54ca50(p, z, 1)
		return 0
	if f543010(0, 1107) - int(id == 1107) + f543010(1, 1107) > 0:
		return f54cec0(p, z, entry)
	m.set_u16(10576010, 19)
	m.set_u32(entry, m.u32(entry) | 2097152)
	issue(mask | 122, z, 0, 0)
	issue(mask | 125, m.u16(entry), m.u16(entry + 2), 0)
	if ctype(m.u16(entry) & 4095) < 21:
		var flag: = DuelMem.pl(p & 1) + 17
		m.set_u8(flag, m.u8(flag) | 128)
	var effect_ids: = [1108, 310, 47, 303, 312, 313, 320, 1042, 478, 573, 1044, 1123, 1110, 1114, 1115, 1117, 1119, 1120, 1405, 1241, 1242, 1257]
	var trigger: = id in effect_ids or (id in [461, 1116] and (m.u8(DuelMem.zone(p & 1, z) + 7) & 16) == 0)
	if id == 1514 and source_p != p:
		f54eed0(p, m.u16(entry) & 4095, 14)
		issue(mask | 76, 1, 0, 0)
	if trigger:
		var current: = m.u16(10564594) & 1
		var own_location: = (((m.u32(10556608) >> 8) & 7) << 8) | current if p == current else 65535
		var other_location: = ((((m.u32(10556608) >> 11) & 255) << 8) | (1 - current)) & 2047 if p == 1 - current else 65535
		var descriptor: = ((((m.u16(10576010) & 63) << 6) | (m.u32(entry) & 4294963213)) << 19) | (m.u32(entry) & 4095) | 7208960
		f53baa0(descriptor & 4294967295, (other_location << 16) | own_location)
	f56e2e0(p, 1)
	f54ca50(p, z, 1)
	return 0


func f54d2d0(p: int, z: int, trigger_effect: int, visual_effect: int) -> int:
	var zone: = DuelMem.zone(p & 1, z)
	var index: = m.u16(zone) & 4095
	if index == 0:
		return 0
	var flip: = z < 5 and f541d10(f401a70(index), 0) != 0 and f551c40(p, index, z) != 0 and f542f30(0, 1530) == 0 and f542f30(1, 1530) == 0
	var mask: = 32768 if p != 0 else 0
	issue(mask | 128, z, ~ (m.u8(zone + 6) >> 1) & 1, int(visual_effect != 0 and flip))
	if z < 5 and (m.u8(zone + 6) & 2) == 0:
		issue(mask | 146, z, 2, 0)
		if trigger_effect != 0 and flip:
			f53baa0(((((z & 31) | (p << 15) | 5696) << 16) | index) & 4294967295, 0)
	return 0


func f54d420(p: int, z: int, position: int, flip_effect: int, mode: int) -> int:
	var zone: = DuelMem.zone(p & 1, z)
	var index: = m.u16(zone) & 4095
	if z > 4 or index == 0:
		return 0
	issue((32768 if p != 0 else 0) | 127, z, position, mode)
	var id: = f401a70(index)
	var trigger: = id in [119, 161, 496] if (m.u8(zone + 6) & 1) == 0 else id == 94
	var descriptor: = ((((z & 31) | (p << 15) | 5184) << 16) | index) & 4294967295
	if trigger and f551c40(p, index, z) != 0:
		f53baa0(descriptor, 0)
	if flip_effect != 0 and position != 0 and (m.u8(zone + 6) & 2) == 0 and f541d10(id, 0) != 0 and f542f30(0, 1530) == 0 and f542f30(1, 1530) == 0:
		f53baa0(descriptor, 0)
	return 0


func f54d570(_source: int, origin: int, target: int) -> int:
	var p: = origin & 255
	var z: = (origin >> 8) & 255
	var target_p: = target & 255
	var target_z: = (target >> 8) & 255
	var zone: = DuelMem.zone(origin & 1, z)
	if (m.u32(zone) & 4095) == 0 or (m.u32(DuelMem.zone(target & 1, target_z)) & 4095) != 0:
		return 0
	issue((32768 if p != 0 else 0) | 131, origin, target, 0)
	if p != target_p and (m.u8(zone + 6) & 2) != 0 and target_z < 5 and (m.u8(zone + 7) & 16) != 0:
		var id: = f401a70(m.u16(zone) & 4095)
		if id in [483, 546]:
			f54eed0(target_p, m.u16(zone) & 4095, target_z)
			if id == 483:
				f54ef90(target_p, 2000)
			else:
				f54f0d0(p, 3000)
			issue((32768 if target_p != 0 else 0) | 148, target_z, 0, 0)
	return 0


func f54d6c0(source: int, origin: int, target: int) -> int:
	var p: = origin & 255
	var z: = (origin >> 8) & 255
	var target_p: = target & 255
	var target_z: = (target >> 8) & 255
	var zone: = DuelMem.zone(origin & 1, z)
	var other: = DuelMem.zone(target & 1, target_z)
	var index: = m.u16(zone) & 4095
	var other_index: = m.u16(other) & 4095
	if index == 0 or other_index == 0:
		return 0
	issue((32768 if source != 0 else 0) | 133, origin, target, 0)
	for direction in range(2):
		var src_zone: = zone if direction == 0 else other
		var dst_z: = target_z if direction == 0 else z
		var dst_p: = target_p if direction == 0 else p
		var src_p: = p if direction == 0 else target_p
		var src_index: = index if direction == 0 else other_index
		var id: = f401a70(src_index)
		if (m.u8(src_zone + 6) & 2) != 0 and id in [483, 546] and dst_z < 5 and (m.u8(src_zone + 7) & 16) != 0:

			f54eed0(dst_p, src_index, dst_p if direction == 0 and id == 483 else dst_z)
			if id == 483:
				f54ef90(dst_p, 2000)
			else:
				f54f0d0(src_p, 3000)
			issue((32768 if dst_p != 0 else 0) | 148, dst_z, 0, 0)
	return 0


func f54d900(p: int, a: int, b: int) -> int:
	issue((32768 if p != 0 else 0) | 195, a, b, 0)
	return 0


func f54d930(p: int, hand: int, entry: int, trigger: int, a: int, b: int) -> int:
	var mask: = 32768 if p != 0 else 0
	if f543010(0, 1107) > 0 or f543010(1, 1107) > 0:
		issue(mask | 193, hand, a, b)
		return 0
	issue(mask | 192, hand, a, b)
	var id: = f401a70(m.u16(entry) & 4095)
	var activate: = id in [478, 1042, 1242] or (id in [533, 462] and trigger != 0 and ((m.u32(entry) >> 12) & 1) == p)
	if activate:
		f53baa0((((m.u32(entry) & 4294965069) << 19) | (m.u32(entry) & 4095) | 980287488) & 4294967295, 0)
	f56e050(1 - p, 1)
	f56e2e0(p, 1)
	return 0


func f54da50(p: int, id: int) -> int:
	return int(_g_find_list_command(p, id, 4, 2292, 210, 0) >= 0)


func f54daf0(p: int, id: int, out: int) -> int:
	return int(_g_find_list_command(p, id, 4, 2292, 211, out) >= 0)


func f54dba0(p: int, entry: int) -> int:
	issue((32768 if p != 0 else 0) | 212, m.u16(entry), m.u16(entry + 2), 0)
	return 0


func f54dbd0(p: int, id: int, out: int) -> int:
	return _g_find_list_command(p, id, 3, 1972, 101, out)


func f54dc60(p: int, id: int) -> int:
	return int(_g_find_list_command(p, id, 3, 1972, 100, 0) >= 0)

func _g_find_list_command(p: int, id: int, count_offset: int, list_offset: int, op: int, out: int) -> int:
	var base: = DuelMem.pl(p & 1)
	for i in range(m.u8(base + count_offset)):
		var entry: = base + list_offset + i * 4
		if f401a70(m.u16(entry) & 4095) == s16(id):
			if out != 0:
				f541cb0(out, entry)
			issue((32768 if p != 0 else 0) | op, m.u16(entry), m.u16(entry + 2), 0)
			return i
	return -1


func f54e340(p: int, z: int, mode: int) -> int:
	var zone: = DuelMem.zone(p & 1, z)
	var index: = m.u16(zone) & 4095
	if index == 0 or (m.u16(zone + 144) & 4) != 0:
		return 0
	m.set_u16(zone + 144, m.u16(zone + 144) | 4)
	var id: = f401a70(index)
	var op: = (123 if mode == 0 else 124) if id < 1920 or id > 1999 else 121
	issue((32768 if p != 0 else 0) | op, z, 1, 0)
	if z < 5:
		f54ca50(p, z, 1)
	f54dcf0(p, z)
	return 0


func f54e420(p: int, z: int, argument: int) -> int:
	var zone: = DuelMem.zone(p & 1, z)
	var index: = m.u16(zone) & 4095
	if index == 0 or (m.u16(zone + 144) & 4) != 0:
		return 0
	m.set_u16(zone + 144, m.u16(zone + 144) | 4)
	var id: = f401a70(index)
	if id < 1920 or id > 1999:
		issue((32768 if p != 0 else 0) | 129, z, argument, 0)
	else:
		f54e250(p, z, 1)
	if z < 5:
		f54ca50(p, z, 0)
		f56a380(1 - (m.u8(10564594) & 1), 27, ((z & 255) << 8) | (p & 255))
	f54dcf0(p, z)
	return 0


func f54e510(p: int, z: int) -> int:
	var zone: = DuelMem.zone(p & 1, z)
	var index: = m.u16(zone) & 4095
	if index == 0 or (m.u16(zone + 144) & 4) != 0:
		return 0
	m.set_u16(zone + 144, m.u16(zone + 144) | 4)
	var id: = f401a70(index)
	if id < 1920 or id > 1999:
		issue((32768 if p != 0 else 0) | 130, z, 0, 0)
	else:
		f54e250(p, z, 1)
	if z < 5:
		f54ca50(p, z, 0)
	f54dcf0(p, z)
	return 0


func f54e5d0(p: int, shuffle: int) -> int:
	for owner in [1 - p, p]:
		for z in range(5):
			f54e510(owner, z)
		if shuffle != 0 and f5431b0(owner) > 0:
			issue((32768 if owner != 0 else 0) | 96, 1, 0, 0)
	return 0


func f54e640(p: int, z: int, effect: int) -> int:
	return f54d2d0(p, z, effect, 0)


func f54e660(p: int, z: int, position: int, flip_effect: int) -> int:
	return f54d420(p, z, position, flip_effect, 0)


func f54e680(p: int, hand: int, trigger: int, argument: int) -> int:
	return f54d930(p, hand, f5419b0(p, 11, hand), trigger, argument, 0)


func f54e6b0(p: int, z: int) -> int:
	if (m.u32(DuelMem.zone(p & 1, z)) & 4095) == 0:
		return 0
	var owner: = f54c6e0(p, z, 0)
	if owner != p:
		var target: = f543360(owner)
		if target == -1:
			f54e250(p, z, 1)
		else:
			f54d570(p, ((z & 255) << 8) | (p & 255), ((target & 255) << 8) | (owner & 255))


		return int(rules_game != "yugi")
	return 0


func f54e730(p: int, origin: int, target: int) -> int:
	var origin_z: = (origin >> 8) & 255
	var target_z: = (target >> 8) & 255
	var target_zone: = DuelMem.zone(target & 1, target_z)
	var index: = m.u16(target_zone) & 4095
	issue((32768 if p != 0 else 0) | 132, origin, target, f401a70(m.u16(DuelMem.zone(origin & 1, origin_z)) & 4095))
	if f401a70(index) == 1351:
		f54eed0(target & 255, index, target_z)
		f54e250(origin & 255, origin_z, 1)
		if f401a70(m.u16(DuelMem.zone(origin & 1, origin_z)) & 4095) == 1160:
			f54e250(target & 255, target_z, 1)
	else:
		f56a380(1 - p, 25, ((target << 16) | (origin & 65535)) & 4294967295)
	return 0


func f54e850(origin: int, target: int) -> int:
	var p: = origin & 255
	var z: = (origin >> 8) & 255
	var former: = f546020(p, z)
	issue((32768 if p != 0 else 0) | 138, z, 0, 0)
	f54c880(p, origin, former, 1)
	f54e730(p, origin, target)
	return 0


func f54e8a0(p: int, z: int) -> int:
	var zone: = DuelMem.zone(p & 1, z)
	var i: = 0
	while i < m.u16(zone + 136):
		var reference: = m.u16(zone + 8 + i * 2)
		var owner: = reference & 255
		var slot: = reference >> 8
		var linked: = DuelMem.zone(reference & 1, slot)
		var tag: = m.u8(zone + 72 + i * 2)
		var destroy: = tag in [5, 6]
		if tag in [1, 10]:
			destroy = (m.u16(linked) & 4095) != 0
		elif tag == 2:
			destroy = f401a70(m.u16(linked) & 4095) in [1095, 1244, 1417] and (m.u8(linked + 143) & 4) == 0
		if destroy:
			f54e250(owner, slot, 1)
		i += 1
	if z < 5:
		for owner in range(2):
			for slot in range(5):
				f54c8a0(owner, slot, p, z)
	return 0


func f54e9e0(p: int, z: int) -> int:
	var zone: = DuelMem.zone(p & 1, z)
	var i: = 0
	while i < m.u16(zone + 136):
		if m.u8(zone + 72 + i * 2) == 5:
			var reference: = m.u16(zone + 8 + i * 2)
			f54e250(reference & 255, reference >> 8, 1)
		i += 1
	return 0


func f54ea40(p: int, z: int) -> int:
	return _g_tribute(p, z, false)


func f54ec80(p: int, z: int) -> int:
	return _g_tribute(p, z, true)

func _g_tribute(p: int, z: int, alternate: bool) -> int:
	var zone: = DuelMem.zone(p & 1, z)
	var index: = m.u16(zone) & 4095
	if z > 4 or index == 0 or (m.u16(zone + 144) & 4) != 0 or ( not alternate and f543390(p, z) == 0):
		return 0
	m.set_u16(zone + 144, m.u16(zone + 144) | 4)
	var id: = f401a70(index)
	var mask: = 32768 if p != 0 else 0
	var op: = 167 if alternate else 149
	if id > 1919 and id < 2000:
		issue(mask | op, z, 0, 0)
		f54e8a0(p, z)
		return 1
	if f543010(0, 1107) - int(id == 1107) + f543010(1, 1107) > 0:
		issue(mask | (123 if alternate else 149), z, 1, 0)
		f54e8a0(p, z)
		return 1
	issue(mask | op, z, 0, 0)
	if ctype(index) < 21:
		var flag: = DuelMem.pl(p & 1) + 17
		m.set_u8(flag, m.u8(flag) | 128)
	f56e2e0(p, 1)
	if id in [310, 47, 303, 312, 313, 320, 478, 573, 1242, 1257] or (id in [461, 1116] and (m.u8(zone + 7) & 16) == 0):
		f53baa0((((m.u32(zone) & 4294965133) << 19) | index | 1013841920) & 4294967295, 0)
	f54e8a0(p, z)
	if not alternate:
		f56a380(1 - p, 30, ((z & 255) << 8) | (p & 255))
	return 1


func f54eea0(p: int, index: int) -> int:
	issue((32768 if p != 0 else 0) | 110, f401a70(index), 1, 0)
	return 0


func f54ef00(p: int, index: int) -> int:
	issue((32768 if p != 0 else 0) | 115, f401a70(index), 1, 0)
	return 0


func f54ef30(p: int, index: int) -> int:
	issue((32768 if p != 0 else 0) | 117, f401a70(index), 1, 0)
	return 0


func f54ef60(p: int, index: int) -> int:
	issue((32768 if p != 0 else 0) | 118, f401a70(index), 1, 0)
	return 0


func f54efe0(p: int, amount: int, origin: int, target: int) -> int:
	var responders: = f542f30(1 - p, 1045)
	if amount == 0:
		return 0
	issue((32768 if p != 0 else 0) | 67, amount, 0, 1)
	if responders > 0:
		issue((32768 if 1 - p != 0 else 0) | 30, 1045, 0, 0)
		f53e8b0(p, 1, responders)
	var first: = origin if (target & 255) == p else target
	var second: = target if (target & 255) == p else origin
	var high: = (((((first >> 8) << 4) | (first & 15)) & 255) << 8) | ((((second >> 8) << 4) & 255) | (second & 15))
	f56a380(p, 13 if (target & 255) == p else 14, ((high << 16) | (amount & 65535)) & 4294967295)
	return 0


func f54f0d0(p: int, amount: int) -> int:
	var reflect: = f543010(p, 1434)
	if amount != 0:
		var mask: = 32768 if p != 0 else 0
		issue(mask | 66, amount, 0, 1)
		if reflect > 0:
			issue(mask | 30, 1434, 0, 0)
			f54ef90(1 - p, reflect * 500)
	return 0


func f54f140(p: int, count: int, discard_spells: int) -> int:
	var base: = DuelMem.pl(p & 1)
	var hand: = m.u8(base + 2)
	if count == 0:
		return 0
	if (m.u8(base + 17) & 112) != 0:
		f54ef00(1 - p, f401ad0(660))
	var mask: = 32768 if p != 0 else 0
	for i in range(maxi(0, count)):
		var entry: = base + 1972 + i * 4
		var index: = m.u16(entry) & 4095
		issue(mask | 97, 1, 1, 0)
		if ((m.u32(entry) >> 12) & 1) != p and (m.u32(entry) & 131072) != 0 and f401a70(index) == 762:
			var slot: = f543360(p)
			f54eed0(p, index, hand)
			if slot < 0:
				f54e680(p, hand, 1, 1)
			else:
				issue(mask | 196, f401a70(index), (((slot & 15) | (hand << 4)) & 255) | 768, 0)
				issue(mask | 146, slot, 13, 0)
				f54ef90(p, 1000)
		else:
			var discard: = false
			if discard_spells != 0 or (m.u8(base + 17) & 112) != 0:
				f54ef30(p, index)
				issue(mask | 31, f401a70(index), hand, 0)
				discard = ((m.u8(base + 17) & 112) != 0 and ctype(index) < 21 and f445810(index) > 1499) or (discard_spells != 0 and ctype(index) == 22)
			if discard:
				f54d930(p, hand, entry, 1, 1, 0)
			else:
				hand += 1
	var damage: = f542f30(p, 1305)
	if damage > 0:
		issue(mask | 30, 1305, 0, 0)
		f54f0d0(p, damage * 500)
	if (m.u8(10564594) & 14) != 0:
		f56e230(1 - p)

		f56a380(1 - (m.u8(10564594) & 1), 26, (((1 - p) & 255) << 16) | (p & 255))
	return 0


func f54f470(p: int, count: int) -> int:
	return f54f140(p, count, 0)


func f54f490(p: int, count: int) -> int:
	issue((32768 if p != 0 else 0) | 99, count, 0, 0)
	return 0


func f54f4c0(p: int, count: int, trigger: int) -> int:
	if f543010(0, 1107) >= 1 or f543010(1, 1107) >= 1:
		return f54f490(p, count)
	issue((32768 if p != 0 else 0) | 98, count, 0, 0)
	var base: = DuelMem.pl(p & 1)
	for i in range(mini(maxi(0, count), m.u8(base + 3))):
		var index: = m.u16(base + 1972 + i * 4) & 4095
		var id: = f401a70(index)
		if id in [1042, 478, 1242] or (id == 198 and trigger != 0):
			f53baa0((index | (p << 31) | 946733056) & 4294967295, 0)
	return 0


func f54f5f0(p: int, id: int, trigger: int) -> int:
	var base: = DuelMem.pl(p & 1)
	var count: = 0
	for pair in [[3, 1972, 103], [5, 2612, 221]]:
		for i in range(m.u8(base + int(pair[0]))):
			var entry: = base + int(pair[1]) + i * 4
			if f541c10(m.u16(entry) & 4095, f401ad0(id)) != 0:
				issue((32768 if p != 0 else 0) | int(pair[2]), m.u16(entry), m.u16(entry + 2), 0)
				count += 1
	if (id & 65535) in [1042, 478, 1242] or ((id & 65535) == 198 and trigger != 0):
		for i in range(count):
			f53baa0(((f401ad0(id) & 65535) | (p << 31) | 946733056) & 4294967295, 0)
	return 0


func f54f750(p: int, id: int) -> int:
	var base: = DuelMem.pl(p & 1)
	for i in range(m.u8(base + 3)):
		var entry: = base + 1972 + i * 4
		if f401a70(m.u16(entry) & 4095) == s16(id):
			issue((32768 if p != 0 else 0) | 104, m.u16(entry), m.u16(entry + 2), 0)
	return 0


func f54f7d0(p: int, id: int, argument: int) -> int:
	var base: = DuelMem.pl(p & 1)
	for i in range(m.u8(base + 3)):
		var entry: = base + 1972 + i * 4
		if f401a70(m.u16(entry) & 4095) == s16(id):
			issue((32768 if p != 0 else 0) | 102, m.u16(entry), m.u16(entry + 2), argument)
			return 1
	return 0


func f54f880(p: int, id: int) -> int:
	var base: = DuelMem.pl(p & 1)
	for i in range(m.u8(base + 2)):
		if f401a70(m.u16(base + 1652 + i * 4) & 4095) == s16(id):
			f54e680(p, i, 0, 1)
			return 1
	return 0


func f54f910(source_index: int, p: int, z: int) -> int:
	var zone: = DuelMem.zone(p & 1, z)
	var index: = m.u16(zone) & 4095
	if index == 0:
		return 0
	if (m.u8(zone + 6) & 2) == 0:
		return 1
	var valid: = true
	if f545c40(p, z) == 1:
		valid = f543010(0, 740) < 1 and f543010(1, 740) <= 0
	if f401a70(index) in [1326, 1329] and f543fc0() == 333 and ctype(source_index) == 22 and csub(source_index) != 3:
		valid = false
	return int(valid)


func f54f9f0(p: int, z: int) -> int:
	var zone: = DuelMem.zone(p & 1, z)
	var index: = m.u16(zone) & 4095
	if index == 0:
		return 0
	if f401a70(index) in [1326, 1329] and f543fc0() == 333 and (m.u8(zone + 6) & 2) != 0:
		return 0
	return 1


func f54fa60(effect: int, location: int) -> int:
	var p: = location & 255
	var z: = (location >> 8) & 255
	var zone: = DuelMem.zone(location & 1, z)
	var index: = m.u16(zone) & 4095
	if index == 0 or z >= 5 or p != (m.u8(effect + 2) & 1):
		return 0
	var id: = f401a70(m.u16(effect))
	var limits: = {55: 1, 56: 3, 66: 5}
	if not limits.has(id) or f401a70(index) != 277 or f542f30(0, 1418) >= 1 or f542f30(1, 1418) >= 1:
		return 0
	for i in range(m.u16(zone + 136)):
		if m.u8(zone + 72 + i * 2) == 1:
			var reference: = m.u16(zone + 8 + i * 2)
			var equip: = DuelMem.zone(reference & 1, reference >> 8)
			if f401a70(m.u16(equip) & 4095) == 71 and int(limits[id]) < ((m.u8(equip + 6) & 60) >> 2):
				return 1
	return 0


func f54fbb0(_effect: int, location: int) -> int:
	var z: = (location & 65535) >> 8
	var zone: = DuelMem.zone(location & 1, z)
	var index: = m.u16(zone) & 4095
	return int(index != 0 and z > 4 and z < 10 and ((m.u8(zone + 6) & 2) == 0 or ctype(index) == 21))


func f54fc20(effect: int, location: int) -> int:
	return f550d90(effect, location)


func f54fc80(effect: int, location: int) -> int:
	var p: = location & 255
	var z: = (location >> 8) & 255
	var zone: = DuelMem.zone(location & 1, z)
	var index: = m.u16(zone) & 4095
	var monster_kind: = f545c40(p, z)
	var attribute: = f545e70(p, z)
	if z >= 5 or (m.u32(zone) & 4095) == 0 or (m.u8(zone + 6) & 2) == 0 or f54f910(m.u16(effect), p, z) == 0:
		return 0
	var id: = f401a70(m.u16(effect)) & 65535
	if id in [312, 313, 303, 310, 320, 656, 657, 1042, 1060, 1242, 1258, 1313, 1419, 1420, 1448, 1449, 1450, 1548]:
		return 1
	var kinds: = {300: 15, 314: 1, 315: 19, 318: 12, 321: 2, 322: 18, 324: 7, 325: 9, 326: 16, 327: 14, 302: 3, 304: 10, 305: 10, 307: 11, 309: 13, 311: 17, 1182: 15, 962: 7, 1314: 7, 1422: 15, 1550: 15}
	if kinds.has(id):
		return int(monster_kind == int(kinds[id]))
	var attributes: = {301: 2, 323: 5, 306: 1, 308: 3, 1013: 6, 667: 1, 653: 4, 1012: 4}
	if attributes.has(id):
		return int(attribute == int(attributes[id]))
	match id:
		650, 1058:
			return int((m.u8(effect + 2) & 1) == p)
		1068, 1514:
			return int((m.u8(effect + 2) & 1) != p)
		316:
			return int(f401a70(index) in [61, 62, 1249])
		71:
			return int(f401a70(index) == 277 and (m.u8(effect + 2) & 1) == p and f545620(p, z, 71) == 0)
		651:
			return int(f401a70(index) == 365)
		1046, 1047:
			return int(monster_kind != 7)
		1540:
			return int(f401a70(index) == 1339)
	return 0


func f550390(effect: int, location: int) -> int:
	var z: = (location & 65535) >> 8
	var p: = location & 255
	var zone: = DuelMem.zone(location & 1, z)
	if z < 5 and p != (m.u8(effect + 2) & 1) and (m.u32(zone) & 4095) != 0 and f54f910(m.u16(effect), p, z) != 0:
		return m.u8(zone + 6) & 1
	return 0


func f550400(effect: int, location: int) -> int:
	var z: = (location & 65535) >> 8
	var p: = location & 255
	var zone: = DuelMem.zone(location & 1, z)
	if (m.u32(zone) & 4095) != 0 and (m.u8(zone + 6) & 2) != 0 and f547c60(p, z) < 1001 and f54f910(m.u16(effect), p, z) != 0:
		return int(p != (m.u16(effect + 2) & 1) or z != ((m.u16(effect + 2) >> 4) & 63))
	return 0


func f550490(effect: int, location: int) -> int:
	var z: = (location & 65535) >> 8
	var zone: = DuelMem.zone(location & 1, z)
	var index: = m.u16(zone) & 4095
	if index == 0 or z <= 4 or z >= 11 or ((m.u8(zone + 6) & 2) != 0 and ctype(index) == 21):
		return 0
	return int(f401a70(m.u16(effect)) != 1009 or (location & 255) != (m.u16(effect + 2) & 1) or z != ((m.u16(effect + 2) >> 4) & 63))


func f550530(effect: int, location: int) -> int:
	var z: = (location & 65535) >> 8
	var p: = location & 255
	var kind: = f545c40(p, z)
	var zone: = DuelMem.zone(location & 1, z)
	return int(z < 5 and (m.u32(zone) & 4095) != 0 and (m.u8(zone + 6) & 2) != 0 and f54f910(m.u16(effect), p, z) != 0 and kind == 1)


func f5505b0(effect: int, location: int) -> int:
	var z: = (location & 65535) >> 8
	return int(z < 5 and f54f910(m.u16(effect), location & 255, z) != 0 and (m.u32(DuelMem.zone(location & 1, z)) & 4095) != 0)


func f550610(effect: int, location: int) -> int:
	var z: = (location & 65535) >> 8
	var zone: = DuelMem.zone(location & 1, z)
	if (location & 255) != (m.u8(effect + 2) & 1) and (m.u32(zone) & 4095) != 0:
		return ( ~ m.u8(zone + 6) >> 1) & 1
	return 0


func f550660(effect: int, location: int) -> int:
	var p: = location & 255
	var z: = (location >> 8) & 255
	var zone: = DuelMem.zone(location & 1, z)
	var index: = m.s16(effect)
	var kind: = f545c40(p, z)
	if z >= 5 or (m.u32(zone) & 4095) == 0 or f54f910(index, p, z) == 0 or f54f9f0(p, z) == 0 or (m.u8(zone + 6) & 2) == 0 or index == 0:
		return 0
	var id: = f401a70(index)
	if id == 655:
		return int(f545510(p, z, 0, 0) > 0)
	var kinds: = {662: 6, 652: 15, 659: 7, 661: 10, 663: 8, 1036: 18, 1037: 3}
	return int(kinds.has(id) and kind == int(kinds.get(id, -1)))


func f550830(_effect: int, location: int) -> int:
	var z: = (location & 65535) >> 8
	var zone: = DuelMem.zone(location & 1, z)
	if z < 5 and f543390(location & 255, z) != 0 and (m.u16(zone + 6) & 2) == 0:
		return m.u8(zone + 6) & 1
	return 0


func f550880(effect: int, location: int) -> int:
	var z: = (location & 65535) >> 8
	var zone: = DuelMem.zone(location & 1, z)
	if z < 5 and (m.u32(zone) & 4095) != 0 and f54f910(m.u16(effect), location & 255, z) != 0:
		return (m.u8(zone + 6) >> 1) & 1
	return 0


func f5508e0(effect: int, location: int) -> int:
	var z: = (location & 65535) >> 8
	var zone: = DuelMem.zone(location & 1, z)
	var index: = m.u16(zone) & 4095
	if z < 5 and index != 0:
		var id: = f401a70(index)
		if id > 1919 and id < 2000:
			return 0
		if f54f910(m.u16(effect), location & 255, z) != 0:
			return (m.u8(zone + 6) >> 1) & 1
	return 0


func f550970(effect: int, location: int) -> int:
	if (location & 65535) == m.u16(effect + 6):
		return 0
	return f550d90(effect, location) & f550880(effect, location)


func f5509f0(effect: int, location: int) -> int:
	var z: = (location & 65535) >> 8
	var zone: = DuelMem.zone(location & 1, z)
	if z < 5 and (m.u8(effect + 2) & 1) != (location & 255) and (m.u32(zone) & 4095) != 0:
		return (m.u8(zone + 6) >> 1) & 1
	return 0


func f550a40(_effect: int, location: int) -> int:
	var z: = (location & 65535) >> 8
	var zone: = DuelMem.zone(location & 1, z)
	var index: = m.u16(zone) & 4095
	return int(index != 0 and z > 4 and z < 11 and (m.u8(zone + 6) & 2) != 0 and ctype(index) == 21)


func f550aa0(effect: int, location: int) -> int:
	var z: = (location & 65535) >> 8
	var zone: = DuelMem.zone(location & 1, z)
	if z < 5 and (location & 255) != (m.u8(effect + 2) & 1) and (m.u32(zone) & 4095) != 0 and f54f910(m.u16(effect), location & 255, z) != 0:
		return ~ m.u8(zone + 6) & 1
	return 0


func f550b10(_effect: int, location: int) -> int:
	var z: = (location & 65535) >> 8
	var p: = location & 255
	var zone: = DuelMem.zone(location & 1, z)
	var index: = m.u32(zone) & 4095
	if z <= 4 or z >= 11 or index == 0 or (m.u8(zone + 6) & 2) == 0 or (f5547b0(index) == 0 and f401a70(index) != 71):
		return 0
	var original: = f546020(p, z)
	var count: = 0
	for owner in range(2):
		for slot in range(5):
			if (m.u8(zone + 144) & 1) != 0:
				count += int(f545fb0(p, z, owner, slot) != 0)
			elif s16(original) != -1 and (owner != (original & 255) or slot != ((original >> 8) & 255)) and f545fb0(p, z, owner, slot) != 0:
				return 1
	return int((m.u8(zone + 144) & 1) != 0 and count > 1)


func f550c30(effect: int, location: int) -> int:
	var z: = (location & 65535) >> 8
	return int((m.u8(effect + 2) & 1) != (location & 255) and z > 4 and z < 11 and (m.u32(DuelMem.zone(location & 1, z)) & 4095) != 0)


func f550c80(effect: int, location: int) -> int:
	var z: = (location & 65535) >> 8
	return int(z > 4 and z < 11 and (m.u32(DuelMem.zone(location & 1, z)) & 4095) != 0 and ((location & 255) != (m.u16(effect + 2) & 1) or z != ((m.u16(effect + 2) >> 4) & 63)))


func f550ce0(_effect: int, location: int) -> int:
	var z: = (location & 65535) >> 8
	var zone: = DuelMem.zone(location & 1, z)
	if z < 5 and (m.u32(zone) & 4095) != 0:
		return ~ (m.u8(zone + 6) >> 1) & 1
	return 0


func f550d20(effect: int, location: int) -> int:
	if f550c80(effect, location) == 0:
		return 0
	return ~ (m.u8(DuelMem.zone(location & 1, (location & 65535) >> 8) + 6) >> 1) & 1


func f550d90(effect: int, location: int) -> int:
	var z: = (location & 65535) >> 8
	var p: = location & 255
	return int(z < 5 and p != (m.u8(effect + 2) & 1) and f54f910(m.u16(effect), p, z) != 0 and (m.u32(DuelMem.zone(location & 1, z)) & 4095) != 0)


func f550e00(effect: int, location: int) -> int:
	var p: = location & 255
	var z: = (location & 65535) >> 8
	var zone: = DuelMem.zone(location & 1, z)
	var index: = m.u16(zone) & 4095
	return int(p == (m.u8(effect + 2) & 1) and z < 5 and (m.u8(zone + 6) & 2) != 0 and index != 0 and f54f910(m.u16(effect), p, z) != 0 and (f401a70(index) == 21 or f545c40(p, z) == 19))


func f550ea0(effect: int, location: int) -> int:
	var p: = location & 255
	var z: = (location & 65535) >> 8
	var index: = m.u16(DuelMem.zone(location & 1, z)) & 4095
	if p == (m.u8(effect + 2) & 1) and z < 5 and index != 0 and f542f30(0, 1418) < 1 and f542f30(1, 1418) < 1:
		var level: = f4457d0(index)
		if level != 0 and f56ba50(m.u8(effect + 2) & 1, 1318, level + 1) > 0:
			return 1
	return 0


func f550f50(effect: int, location: int) -> int:
	var p: = location & 255
	var z: = (location & 65535) >> 8
	var entry: = m.u32(DuelMem.zone(location & 1, z))
	return int(f54f910(m.u16(effect), p, z) != 0 and p == (m.u8(effect + 2) & 1) and z < 5 and (entry & 4095) != 0 and ((entry >> 12) & 1) == (m.u8(effect + 2) & 1))


func f550fe0(effect: int, location: int) -> int:
	var p: = location & 255
	var z: = (location & 65535) >> 8
	return int(f54f910(m.u16(effect), p, z) != 0 and p == (m.u8(effect + 2) & 1) and z < 5 and (m.u16(DuelMem.zone(location & 1, z)) & 4095) != 0)
