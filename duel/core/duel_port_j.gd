class_name DuelPortJ
extends DuelPortI




func _j_tribute_location(e: int, second: int = -1) -> int:
	var first: int = (((m.u8(e + 12) | 248) << 4) | m.u8(e + 13)) & 255
	if second >= 0:
		first |= (((((m.u8(e + 2) & 1) | 248) << 4) | second) & 255) << 8
	return first

func _j_tribute_candidate(p: int, index: int) -> bool:
	if ctype(index) >= 21 or f5421c0(index) != 0 or f4457d0(index) < 5:
		return false
	return f543360(p) != -1 if f4457d0(index) < 7 else f544280(p, -1) > 0

func f55f600(e: int, argument: int) -> int:
	var p: int = m.u8(e + 2) & 1
	var block: int = DuelMem.pl(p)
	m.set_u8(block + 16, m.u8(block + 16) | 1)
	m.set_u8(block + 8, m.u8(block + 8) & 191)
	if (m.u8(e + 4) & 4) != 0:
		return 0
	match m.u8(10575840):
		20:
			m.set_u8(block + 8, m.u8(block + 8) | 16)
			for i in range(m.u8(block + 2)):
				var index: int = m.u16(10559416 + p * 3412 + i * 4) & 4095
				if ctype(index) < 21 and f5421c0(index) == 0 and f4457d0(index) > 4:
					if f4457d0(index) < 7:
						if f543360(p) != -1:
							var mode: int = int(f581cd0(index, 0) == 0)

							f57c800(p, i, f543360(p), _j_tribute_location(e), mode)
							return 1
					else:
						var second: int = f57ceb0(-1, 0)
						if second != -1:
							f57c800(p, i, second, _j_tribute_location(e, second), int(f581cd0(index, 0) == 0))
							return 1
			return 1
		98:
			f54eed0(p, m.u16(10576102), (m.u32(10576104) >> 4) & 63)
			var id: int = f401a70(m.u16(10576102)) & 65535
			if id == 261:
				invoke_original(5594720, [10576102, 0])
				return 97
			if id == 88 or id == 511:
				invoke_original(5593968, [10576102, 0])
				return 97
			return 0
		118:
			if f57a060(240) != 0 and f544210(p, m.u32(10576300)) != 0 and f579890() != 0:
				var second: int = m.u32(10576300)
				f57c800(p, m.u16(e + 14), second, _j_tribute_location(e, second), int((m.u32(10564616) & 60) == 0))
				return 110
			return 118
		120:
			f540bb0()
			if f57a060(255) != 0:
				var selected: int = m.u32(10576300)
				if m.u32(10576296) == 11:
					var index: int = m.u16(10559416 + p * 3412 + selected * 4) & 4095
					if (m.u8(block + 8) & 16) == 0 and f544210(m.u8(e + 12), m.u8(e + 13)) != 0 and _j_tribute_candidate(p, index):
						var prior: int = m.u16(10564622)
						if ((prior >> 8) & 1) == m.u32(10576292) and (prior >> 9) == m.u32(10576296) and m.u8(10564624) == selected:
							if (m.u32(10556584) & 1280) != 0:
								var bits: int = 16 if (m.u32(10564616) & 60) == 0 else 0
								m.set_u32(10564616, (m.u32(10564616) & ~ 60) | bits)
						else:
							m.set_u32(10564616, m.u32(10564616) & 4294967235)
						if f579890() != 0:
							m.set_u8(block + 8, m.u8(block + 8) | 16)
							if f4457d0(index) > 6:
								f5417e0(63)
								m.set_u16(e + 14, selected)
								return 118
							f57c800(p, selected, f543360(p), _j_tribute_location(e), int((m.u32(10564616) & 60) == 0))
							return 110
						f540b90((m.u32(10564616) >> 2) & 15)
				else:
					var z: int = selected + m.u32(10576296)
					if z <= 4:
						var card: int = DuelMem.zone(m.u32(10576292) & 1, z)
						var index: int = m.u16(card) & 4095
						if index != 0 and (m.u8(card + 6) & 2) != 0 and (f401a70(index) & 65535) in [88, 261, 511]:
							if f579890() != 0:
								m.copy(10576102, e, 20)
								m.set_u16(10576104, (m.u16(10576104) & ~ 1008) | ((z * 16) & 1008))
								m.set_u16(10576102, index)
								return 98
							f540b90(3)
			m.set_u8(10564624, m.u8(10576300))
			m.set_u8(10564623, (m.u8(10576296) << 1) | (m.u8(10576292) & 1))
			return 120
		127:
			var can_summon: bool = false
			if (m.u8(block + 8) & 16) == 0:
				for i in range(m.u8(block + 2)):
					var index: int = m.u16(10559416 + p * 3412 + i * 4) & 4095
					if _j_tribute_candidate(p, index):
						can_summon = true
			if (m.u8(block + 8) & 16) != 0 or f544210(m.u8(e + 12), m.u8(e + 13)) == 0:
				can_summon = false
			var can_effect: bool = false
			for z in range(5):
				var card: int = DuelMem.zone(p, z)
				var index: int = m.u16(card) & 4095
				if index != 0 and (m.u8(card + 6) & 2) != 0 and (f401a70(index) & 65535) in [88, 261, 511]:
					can_effect = true
			if f543390(m.u8(e + 12), m.u8(e + 13)) == 0:
				can_effect = false
			if can_summon or can_effect:
				f465720(m.u8(e + 12), m.u8(e + 13))
				m.set_u32(10564616, m.u32(10564616) & 4294967235)
				return 120
		128:
			if invoke_original(5587904, [e, argument, 0]) != 0:
				return 20 if p != 0 else 127
	return 0

func f55ebf0(e: int) -> int:
	if (m.u8(e + 4) & 4) != 0:
		return 0
	var p: int = m.u8(e + 2) & 1
	var state: int = m.u8(10575840)
	match state:
		96:
			var entry: int = f4073b0()
			if f54dc60(p, f401a70(m.u16(entry) & 4095)) != 0:
				issue(m.s16(e + 2) << 15 | 96, 0, 0, 0)
			return 10
		97:
			f407580(p, -1, 1202, 0)
			return 96
		98:
			if f56ba50(p, 1202, 0) > 0:
				f5417e0(60)
				return 97
		99:
			return 98
		100:
			for i in range(m.u16(10557732)):
				var kind: int = m.u16(e + 12)
				if (m.u8(10557476 + i * 2) & 31) == kind:
					var entry: int = 10556964 + i * 4
					if kind == 1:
						var slot: int = f544db0(p, entry)
						issue(m.s16(e + 2) << 15 | 194, m.u16(entry), m.u16(entry + 2), 0)
						f57cc50(p, entry, 1, 1, 11, slot)
					elif kind == 2:
						issue(m.s16(e + 2) << 15 | 101, m.u16(entry), m.u16(entry + 2), 0)
						f57cc50(p, entry, 1, 1, 13, 0)
					return 99
		109:
			if f57a060(224) == 0:
				return state
			var target: int = m.u32(10576292)
			var z: int = m.u32(10576300) + m.u32(10576296)
			var id: int = f401a70(m.u16(DuelMem.zone(target & 1, z)) & 4095) & 65535
			if id not in [34, 1210, 2034] or f579890() == 0:
				return state
			f54ea40(target, z)
			return 100
		110:
			_j_named_dialog(19, f401ad0(34))
			return 109
		118:

			var choice: int = m.u16(10576248)
			m.set_u16(e + 12, 1 if choice == 0 else (2 if choice == 1 else m.u16(e + 12)))
			return 110
		119:
			var answer: int = m.u16(10576248)
			if answer == 0 or m.u16(10557732) == 0:
				return 10
			var hand: bool = false
			var grave: bool = false
			for i in range(m.u16(10557732)):
				var kind: int = m.u8(10557476 + i * 2) & 31
				hand = hand or kind == 1
				grave = grave or kind == 2
			if not hand:
				if not grave:
					return 10
				m.set_u16(e + 12, 2)
				return 110
			if grave:
				f5417e0(58)
				f540d60(2, 0)
				return 118
			m.set_u16(e + 12, 1)
			return 110
		120:

			dialog_format(57, [{"card": f401ad0(34)}, {"card": f401ad0(1202)}])
			f540d60(1, 0)
			return 119
		127:
			var result: int = rng.rand() & 1
			issue(m.u16(e + 2) << 15 | 224, m.u16(10576248), result, (m.u16(e + 2) >> 4) & 63)
			if result == m.u16(10576248):
				f54cc10(p, 1 - p, 0, 0, 0)
				if f543330(p) > 0 and f56ba50(p, 15, 0) > 0 and f542f30(0, 1418) == 0 and f542f30(1, 1418) == 0 and (f543010(p, 34) != 0 or f543010(p, 1210) != 0 or f543010(p, 2034) != 0):
					return 120
			else:
				var attack: int = 0
				for z in range(5):
					if (m.u32(DuelMem.zone(p, z)) & 4095) != 0:
						attack += f547c60(p, z)
				f54cc10(p, p, 0, 0, 0)
				f54ef90(m.u8(e + 2) & 1, f53fbf0(attack))
		128:
			return _j_coin_start(e)
		_:
			issue(m.u16(e + 2) << 15 | 148, (m.u16(e + 2) >> 4) & 63, 0, 0)
			return 0
	return 10

func f560150(e: int) -> int:
	if (m.u8(e + 4) & 4) != 0:
		return 0
	var p: int = m.u8(e + 2) & 1
	match m.u8(10575840):
		125:
			if f57a060(14680288) != 0 and f579890() != 0:
				var target_player: int = m.u8(10576292)
				var target_zone: int = (m.u8(10576300) + m.u8(10576296)) & 255
				var slot: int = f543570(p)
				pass
				issue(m.u16(e + 2) << 15 | 8, m.u16(10576292), m.u8(10576300) << 8 | m.u8(10576296), 0)
				f544950(p, m.u16(e), 10576204)
				issue(m.u16(e + 2) << 15 | 211, m.u16(10576204), m.u16(10576206), 0)
				issue(m.u16(e + 2) << 15 | 119, (slot & 255) | 256, m.u16(10576204), m.u16(10576206))
				f54e730(m.u8(e + 2) & 1, (slot & 255) << 8 | (m.u8(e + 2) & 1), target_zone << 8 | target_player)
				return 100
			return 127 if (m.u32(10556584) & 258) != 0 else 125
		126:
			var answer: int = m.u16(10576248)
			if answer != 0:
				_j_named_dialog(67, m.u16(e))
				return 125
		127:
			_j_named_dialog(66, m.u16(e))
			f540d60(1, 0)
			return 126
		128:
			if f544a00(p, 1242) != 0 and f543570(p) != -1:
				for target in range(2):
					for z in range(5):
						var card: int = DuelMem.zone(target, z)
						if (m.u32(card) & 4095) != 0 and (m.u8(card + 6) & 2) != 0:
							return 127
	return 0

func f55df90(e: int) -> int:
	if (m.u8(e + 4) & 4) != 0:
		return 0
	var p: int = m.u8(e + 2) & 1
	match m.u8(10575840):
		122:
			issue((32768 if p != 1 else 0) | 96, 1, 0, 0)
			return 1
		123:
			issue(m.u16(e + 2) << 15 | 96, 1, 0, 0)
			return 122
		124:
			if m.u8(10561179) != 0:
				f407580(1, 13, 0, 0)
			return 123
		125:
			if m.u8(10561179) != 0:
				f5417e0(249)
			return 124
		126:
			f54f750(1 - p, f401a70(m.u16(e + 14)))
			return 125
		127:
			f54f750(p, f401a70(m.u16(e + 14)))
			return 126
		128:
			if (m.u8(e + 10) & 7) == 1:
				var target: int = m.u8(e + 12)
				var z: int = m.u8(e + 13)
				var card: int = DuelMem.zone(target & 1, z)
				if (m.u32(card) & 4095) != 0 and (m.u8(card + 6) & 2) == 0:
					m.set_u16(e + 14, m.u16(card) & 4095)
					f54e640(target, z, 0)
					f54ef30(target, m.u16(e + 14))
					f54e340(target, z, 0)
					var id: int = f401a70(m.u16(e)) & 65535
					if id == 1157 and ctype(m.u16(e + 14)) < 21:
						var selected_id: int = f401a70(m.u16(e + 14))
						if f541d10(selected_id, 1) != 0 or f541d10(selected_id, 0) != 0:
							return 127
					elif id == 1158 and ctype(m.u16(e + 14)) == 21:
						return 127
	return 0

func f560920(e: int) -> int:
	var p: int = m.u8(e + 2) & 1
	match m.u8(10575840):
		125:
			var target: int = m.u8(10576200)
			var slot: int = f543360(1 - target)
			if slot >= 0:
				f54d570(p, m.u16(10576200), ((slot & 255) << 8) | ((1 - target) & 255))
			issue(m.s16(e + 2) << 15 | 96, 1, 0, 0)
			return 124
		126:
			if f57a060(14680288) != 0 and f579890() != 0:
				var slot: int = f543570(p)
				var target: int = m.u8(10576292) | (m.u8(10576300) << 8)
				issue((32768 if p != 0 else 0) | 119, (slot & 255) | 256, m.u16(10576204), m.u16(10576206))
				f54e730(m.u8(e + 2) & 1, ((slot & 255) << 8) | (m.u8(e + 2) & 1), target)
				m.set_u16(10576200, target)
				return 125
			return 126
		127:
			_j_named_dialog(67, f401ad0(1258))
			return 126
		128:
			if f57d250(p, 1258, 999) != -1 and f5435a0(p, f401ad0(1258)) != 0:
				for target in range(2):
					for z in range(5):
						var card: int = DuelMem.zone(target, z)
						if (m.u32(card) & 4095) != 0 and (m.u8(card + 6) & 2) != 0:
							f54dbd0(p, 1258, 10576204)
							return 127
	return 0

func f561680(e: int, argument: int) -> int:
	if (m.u8(e + 4) & 4) != 0:
		return 0
	var p: int = m.u8(e + 2) & 1
	var state: int = m.u8(10575840)
	match state:
		120:
			var which: int = m.u8(10575842)
			if which == 0:
				var hand: int = 10559416 + p * 3412 + m.u16(e + 12) * 4
				f54ef60(p, m.u16(hand) & 4095)
				issue(m.s16(e + 2) << 15 | 194, m.u16(hand), m.u16(hand + 2), 0)
				issue(m.s16(e + 2) << 15 | 202, 0, 0, 0)
				f57cc50(p, hand, 1, 0, 11, m.u16(e + 12))
			else:
				f54e680(p, m.u16(e + 12 + which * 2), 0, 1)
			return 119
		121:
			for i in range(3):
				if i != m.u8(10575842):
					f54e680(p, m.u16(e + 12 + i * 2), 0, 0)
			return 120
		122:
			var which: int = rng.rand() % 3
			while which == m.u8(10575842):
				which = rng.rand() % 3
			m.set_u8(10575842, which)
			issue(m.u16(e + 2) << 15 | 8, p, m.u8(e + 12 + which * 2) << 8 | 11, 0)
			return 121
		124:
			f5417e0(75)
			return 123
		126:
			f5417e0(74)
			return 125
		128:
			if invoke_original(5590640, [e, argument, 0]) != 0:
				f5417e0(73)
				return 127
			return 0
		123, 125, 127:
			if f57a060(1) == 0:
				return state
			var slot: int = m.u32(10576300)
			var index: int = m.u16(10559416 + p * 3412 + slot * 4) & 4095
			if state == 127:
				if ctype(index) > 20 or f5421c0(index) != 0:
					return state
			elif ctype(index) < 21 or (state == 123 and slot == m.u16(e + 14)):
				return state
			if f579890() == 0:
				return state
			issue(m.u16(e + 2) << 15 | 8, p, (slot & 255) << 8 | 11, 0)
			m.set_u16(e + (12 if state == 127 else (14 if state == 125 else 16)), slot)
			if state == 123:
				m.set_u8(10575841, 16)
				m.set_u8(10575842, 0)
			return state - 1
	return 0

func f55d3e0(e: int) -> int:
	if (m.u8(e + 4) & 4) != 0:
		return 0
	var p: int = m.u8(e + 2) & 1
	var state: int = m.u8(10575840)
	var id: int = f401a70(m.u16(e)) & 65535
	match state:
		26, 126:
			var answer: int = m.u16(10576248)
			if answer != 0:
				var buffer: int = m.local(4)
				var index: int = f54dbd0(p, id, buffer)
				f541cb0(10576204, DuelMem.pl(p) + 1972 + index * 4)
				return 125
			return 100 if state < 100 else 0
		100:
			issue(m.u16(e + 2) << 15 | 96, 1, 0, 0)
			return 1
		125:
			if id == 1114:
				f57cb60(p, 10576204, 1, 0, 0, 13, 0)
			elif id == 1115 or id == 1307:
				f57cb60(p, 10576204, 0, 1, 0, 13, 0)
				if id == 1307:
					return 100
			return 27
		128:
			if id == 1114:
				f54ef90(1 - p, 500)
			elif id == 1115:
				f54f0d0(p, 1000)
			return 127
		127:
			if f543330(p) == 0:
				return 0
			if p == 0 and f56ba50(p, id, 0) == 0:
				f5417e0(21)
				return 1
		27:
			pass
		_:
			return 0
	if f543330(p) != 0 and f56ba50(p, id, 0) != 0:
		if p != 0:
			m.set_u16(10576248, 1)
			return 126
		if id not in [1114, 1115, 1307]:
			return _unported(5624800)
		_j_named_dialog(53 if id == 1114 else 52, m.u16(e))
		f540d60(1, 0)
		return m.u8(10575840) - 1
	return 100 if m.u8(10575840) < 100 else 0

func f55d7a0(e: int) -> int:
	if (m.u8(e + 4) & 4) != 0:
		return 0
	var id: int = f401a70(m.u16(e)) & 65535
	if id == 1116 and (m.u8(e + 2) & 14) != 6:
		issue(m.u16(e + 2) << 15 | 148, (m.u16(e + 2) >> 4) & 63, 0, 0)
		return 0
	var p: int = m.u8(10575841)
	match m.u8(10575840):
		125:
			p = 1 - p
			m.set_u8(10575841, p)
			return 100 if p == (m.u8(10564594) & 1) else 127
		126:
			var buffer: int = m.local(4)
			var card: int = m.u32(10564648)
			if (m.u8(10576257) & 1) != 0 and (m.u8(10564594) & 1) != 0:
				card ^= 4096
			m.set_u32(buffer, card)
			var mask: int = 32768 if p != 0 else 0
			issue(mask | 223, f401a70(card & 4095), 0, 0)
			issue(mask | 211, card & 65535, card >> 16, 0)
			if id == 1116:
				f57cc50(p, buffer, int(f5421c0(card & 4095) != 0), 32, 14, p)
			elif id == 1159:
				f57cb60(p, buffer, 0, 1, 32, 14, p)
			return 125
		128:
			m.set_u8(10575840, m.u8(10575840) - 1)
			p = m.u8(10564594) & 1
			m.set_u8(10575841, p)
		127:
			pass
		_:
			return 0
	if f543330(p) > 0 and f56ba50(m.u8(10575841), id, 0) > 0:
		f53e760(m.u8(10575841), 14, m.u16(e), m.u8(e + 2) & 1)
		return 126
	return 125

func f55e3b0(e: int) -> int:
	if (m.u8(e + 4) & 4) != 0:
		return 0
	var p: int = m.u8(10575841)
	match m.u8(10575840):
		124:
			f57cb60(p, 10575848, 0, 1, 0, 11, m.u8(DuelMem.pl(p & 1) + 2) - 1)
			return 127
		125:
			f57cb60(1 - p, 10575848, 0, 1, 0, 11, m.u8(DuelMem.pl(p & 1) + 2) - 1)
			return 127
		127:
			if m.u8(DuelMem.pl(p & 1) + 3) != 0 and m.s16(e + 12 + p * 2) != 0:
				var top: int = DuelMem.pl(p & 1) + 1972
				f541cb0(10575848, top)
				issue((32768 if p != 0 else 0) | 97, 1, 1, 0)
				f54ef60(m.u8(10575841), m.u16(top) & 4095)
				return 126
			p = 1 - p
			m.set_u8(10575841, p)
			return 120 if p == (m.u8(e + 2) & 1) else 127
		128:
			for target in range(2):
				m.set_u16(e + 12 + target * 2, 0)
				for z in range(5):
					var index: int = m.u16(DuelMem.zone(target, z)) & 4095
					if index != 0 and ctype(index) < 21:
						m.set_u16(e + 12 + target * 2, m.u16(e + 12 + target * 2) + 1)
			f54e5d0(m.u8(e + 2) & 1, 1)
			m.set_u8(10575841, m.u8(e + 2) & 1)
			return 127
		126:
			pass
		_:
			return 0
	var card: int = m.u32(10575848)
	if ((card >> 12) & 1) != p and (card & 131072) != 0 and (f401a70(card & 4095) & 65535) == 762:
		if f543330(1 - p) < 1:
			f54e680(p, m.u8(DuelMem.pl(p & 1) + 2) - 1, 0, 1)
			return 127
		issue((32768 if p != 0 else 0) | 194, card & 65535, card >> 16, 0)
		return 125
	var index: int = card & 4095
	if ctype(index) < 21:
		if f4457d0(index) < 5 and f5421c0(index) == 0:
			issue((32768 if p != 0 else 0) | 194, card & 65535, card >> 16, 0)
			m.set_u16(e + 12 + p * 2, m.u16(e + 12 + p * 2) - 1)
			return 124
		m.set_u16(e + 12 + p * 2, m.u16(e + 12 + p * 2) - 1)
	f54e680(p, m.u8(DuelMem.pl(p & 1) + 2) - 1, int(p != (m.u8(e + 2) & 1)), 1)
	return 127


func _j_named_dialog(template: int, index: int) -> void :
	dialog_format(template, [{"card": index}])

func f560060(e: int) -> int:
	var p: int = m.u8(e + 2) & 1
	match m.u8(10575840):
		126:
			f54dc60(p, 746)
			return 125
		127:
			return 126 if m.u16(10576248) != 0 else 0
		128:
			if f56ba50(p, 1240, 0) != 0:
				if p != 0:
					return 126
				_j_named_dialog(65, f401ad0(746))
				f540d60(1, 0)
				return 127
	return 0

func f5612e0(e: int) -> int:
	if (m.u8(e + 4) & 4) == 0:
		var p: int = m.u8(e + 2) & 1
		if m.u8(10575840) == 128:
			if p != 0:
				m.set_u16(10576248, 1)
			else:
				_j_named_dialog(71, f401ad0(762))
				f540d60(1, 0)
			return 127
		if m.u16(10576248) != 0 and f54dbd0(p, 762, 10575848) != -1:
			issue(m.s16(e + 2) << 15 | 96, 1, 0, 0)
			issue(m.s16(e + 2) << 15 | 106, m.u16(10575848), m.u16(10575850), 0)
	return 0

func f5615d0(e: int) -> int:
	if (m.u8(e + 4) & 4) == 0:
		if m.u8(10575840) == 128:
			_j_named_dialog(72, f401ad0(1405))
			f540d60(1, 0)
			return 127

		if m.u16(10576248) != 0:

			issue(m.s16(e + 2) << 15 | 67, 1000, 1, 0)
			issue(m.s16(e + 2) << 15 | 75, 1, 0, 0)
	return 0

func f55e840(e: int) -> int:
	if (m.u8(e + 4) & 4) == 0 and (m.u8(e + 10) & 7) == 2:
		var p: int = m.u8(e + 12)
		var z: int = m.u8(e + 13)
		var first: int = DuelMem.zone(p & 1, z)
		var second: int = DuelMem.zone(m.u8(e + 14) & 1, m.u8(e + 15))
		if (m.u32(first) & 4095) != 0 and (m.u8(first + 6) & 2) != 0 and (m.u32(second) & 4095) != 0 and (m.u8(second + 6) & 2) != 0:
			issue((32768 if p != 0 else 0) | 154, z, 0, 0)

			f54c860(m.u8(e + 2) & 1, f53fbd0(f547c60(p, z)), m.u16(e + 14), 4)
	return 0

func f561420(e: int) -> int:
	if (m.u8(e + 10) & 7) == 1:
		var p: int = m.u8(e + 12)
		var z: int = m.u8(e + 13)
		var card: int = DuelMem.zone(p & 1, z)
		var index: int = m.u16(card) & 4095
		var flags: int = m.u16(card + 6)
		if index != 0 and (flags & 1) != 0 and (flags & 2) == 0:
			f54e640(p, z, 0)
			if f542150(index) != 0:
				m.set_u32(card, m.u32(card) | 16384)
				f555570(p, z)
				f56e3b0(m.u8(e + 2) & 1, p, z)
				m.set_u32(card, m.u32(card) & 4294950911)
				return 0
			f54ef60(p, index)
			f54e640(p, z, 0)
	return 0

func f561c70(e: int) -> int:
	var p: int = m.u8(e + 2) & 1
	match m.u8(10575840):
		126:
			var id: int = f401a70(m.u16(e)) & 65535
			if id not in [1421, 1430, 1433, 1444]:
				return 0
			var entry: int = f4073b0()
			if id == 1421 or id == 1444:
				issue(m.u16(e + 2) << 15 | (219 if id == 1421 else 210), m.u16(entry), m.u16(entry + 2), 0)
			else:
				issue(m.u16(e + 2) << 15 | (208 if id == 1430 else 209), f401a70(m.u16(entry) & 4095), 0, 0)
			return 120
		127:
			f407580(p, -1, 1421, 0)
			return 126
		128:
			if f56ba50(p, 1421, 0) != 0:
				var id: int = f401a70(m.u16(e)) & 65535
				if id == 1421 or id == 1444:
					f5417e0(77)
					return 127
				if id == 1430 or id == 1433:
					f5417e0(76)
					return 127
	return 0

func f561e90(e: int) -> int:
	if (m.u8(e + 4) & 4) != 0 or f542f30(0, 1418) >= 1 or f542f30(1, 1418) >= 1 or (m.u8(e + 10) & 7) != 2:
		return 0
	for i in range(2):
		var location: int = m.u16(e + 12 + i * 2)
		if (location & 255) != (m.u8(e + 2) & 1) or (m.u32(DuelMem.zone(location & 1, location >> 8)) & 4095) == 0:
			return 0
	for i in range(2):
		f54ea40(m.u8(e + 12 + i * 2), m.u8(e + 13 + i * 2))
	var id: int = f401a70(m.u16(e)) & 65535
	if id == 1432:
		f54ef90(1 - (m.u8(e + 2) & 1), 1200)
	elif id == 1442:
		f54f0d0(m.u8(e + 2) & 1, 1000)
	return 0

func _j_coin_start(e: int) -> int:
	if (m.u8(e + 2) & 1) == 0:
		f5417e0(56)
		f540d60(7, 0)
	else:
		m.set_u16(10576248, rng.rand() & 1)
	return 127

func f560bc0(e: int) -> int:
	if (m.u8(e + 4) & 4) == 0:
		if m.u8(10575840) == 128:
			return _j_coin_start(e)
		if m.u8(10575840) == 127:
			var result: int = rng.rand() & 1
			issue(m.u16(e + 2) << 15 | 224, m.u16(10576248), result, (m.u16(e + 2) >> 4) & 63)
			if result == m.u16(10576248):
				var p: int = m.u8(e + 2) & 1
				var hand: int = m.u8(DuelMem.pl(p) + 2)
				if hand < 5:
					f54f470(p, 5 - hand)
			else:
				issue(m.s16(e + 2) << 15 | 70, 1, 0, 0)
			return 10
	return 0

func f561b00(e: int) -> int:
	if (m.u8(e + 4) & 4) == 0:
		if m.u8(10575840) == 128:
			return _j_coin_start(e)
		if m.u8(10575840) == 127:
			var result: int = rng.rand() & 1
			issue(m.u16(e + 2) << 15 | 224, m.u16(10576248), result, (m.u16(e + 2) >> 4) & 63)
			if result == m.u16(10576248):
				issue(m.s16(e + 2) << 15 | 58, 0, 0, 0)
			return 10
	return 0

func f560d60(e: int) -> int:
	for z in range(5):
		var p: int = m.u8(e + 2) & 1
		var card: int = DuelMem.zone(p, z)
		if (m.u32(card) & 4095) != 0 and (m.u8(card + 6) & 2) != 0 and (f545c40(p, z) & 65535) == 7 and f54f9f0(m.u8(e + 2) & 1, z) != 0:
			f54c860(m.u8(e + 2) & 1, m.u16(e), (z << 8) | (m.u8(e + 2) & 1), 3)
	return 0

func f560e00(e: int) -> int:
	if (m.u8(e + 4) & 4) == 0 and (m.u8(e + 10) & 7) == 1:
		var p: int = m.u8(e + 2) & 1
		match m.u8(10575840):
			126:
				f54f470(p, m.u8(10575841))
				return 125
			127:
				issue(m.s16(e + 2) << 15 | 96, 1, 0, 0)
				return 126
			128:
				if (m.u32(DuelMem.zone(m.u8(e + 12) & 1, m.u8(e + 13))) & 4095) != 0:
					f54e510(m.u8(e + 12), m.u8(e + 13))
					var count: int = m.u8(DuelMem.pl(m.u8(e + 2) & 1) + 2)
					m.set_u8(10575841, count)
					for i in range(count):
						f54d900(m.u8(e + 2) & 1, 0, 1)
					return 127
	return 0

func f560f70(e: int) -> int:
	if (m.u8(e + 4) & 4) != 0:
		return 0
	var p: int = m.u8(e + 2) & 1
	match m.u8(10575840):
		124:
			issue(m.s16(e + 2) << 15 | 96, 0, 0, 0)
			return 100
		125:
			f57cc50(p, f4073b0(), 0, 32, 13, 0)
			return 124
		126:
			var entry: int = f4073b0()
			issue(m.s16(e + 2) << 15 | 101, m.u16(entry), m.u16(entry + 2), 0)
			return 125
		127:
			f407580(p, -1, 1318, m.u16(e + 12))
			return 126
		128:
			if (m.u8(e + 10) & 7) == 1 and f56ba50(p, 1318, m.u16(e + 12)) != 0:
				f5417e0(48)
				return 127
	return 0

func f55ea40(e: int) -> int:
	var value: int = rng.rand() % 6 + 1
	if (m.u8(e + 4) & 4) == 0:
		var id: int = f401a70(m.u16(e)) & 65535
		var op: int = e
		var p: int = e
		if id == 1203:
			op = 226
			p = m.u8(e + 2) & 1
		elif id == 1204:
			op = 227
			p = 1 - (m.u8(e + 2) & 1)
		issue(m.u16(e + 2) << 15 | op, value, (m.u16(e + 2) >> 4) & 63, 0)
		for z in range(5):
			var card: int = DuelMem.zone(p & 1, z)
			if (m.u8(card + 6) & 2) != 0 and (m.u32(card) & 4095) != 0:
				f54c860(m.u8(e + 2) & 1, m.u16(e), (z << 8) | (p & 255), value << 8 | 3)
	return 0

func f55fec0(e: int) -> int:
	if (m.u8(e + 4) & 4) != 0:
		return 0
	var p: int = m.u8(e + 2) & 1
	match m.u8(10575840):
		125:
			f56e280(1 - p, m.u16(e + 12 + (1 - p) * 2))
			return 124
		126:
			f56e280(p, m.u16(e + 12 + p * 2))
			return 125
		127:
			for side in range(2):
				var target: int = p if side == 0 else 1 - p
				f54f470(target, m.u16(e + 12 + target * 2))
			return 126
		128:
			for side in range(2):
				var target: int = p if side == 0 else 1 - p
				var count: int = m.u8(DuelMem.pl(target & 1) + 2)
				m.set_u16(e + 12 + target * 2, count)
				for i in range(count - 1, -1, -1):
					f54e680(target, i, side, 1)
			return 127
	return 0

func f560540(e: int, copied: int) -> int:
	if (m.u8(e + 4) & 4) != 0:
		return 0
	if m.u8(10575840) == 128:
		m.copy(10576102, copied, 20)
		m.set_u8(10576104, m.u8(10576104) ^ 1)
		var table_index: int = f56e540(m.u16(10576102))
		m.set_u32(10576124, effect_column(table_index, 4))
	var id: int = f401a70(m.u16(copied)) & 65535
	var allowed: bool = id in [1039, 1070, 1071, 1081, 1025, 1010, 1006, 1007, 968] or (id >= 337 and id <= 345)
	if not allowed:
		return 0
	var state: int = invoke_original(m.u32(10576124), [10576102, 0]) & 255
	m.set_u8(10575840, state)
	if state != 0:
		return state
	issue(m.s16(e + 2) << 15 | 176, 1, 0, 0)
	return 0

func f560690(e: int) -> int:
	var owner: int = m.u8(e + 2) & 1
	m.set_u8(DuelMem.pl(owner) + 16, m.u8(DuelMem.pl(owner) + 16) | 1)
	m.set_u8(DuelMem.pl(owner) + 8, m.u8(DuelMem.pl(owner) + 8) & 191)
	if (m.u8(e + 4) & 4) == 0 and (m.u8(e + 10) & 7) == 1 and f550e00(e, m.u16(e + 12)) != 0:
		var p: int = m.u8(e + 12)
		var attack: int = f547c60(p, m.u8(e + 13))
		for z in range(5):
			var card: int = DuelMem.zone(1 - p, z)
			if (m.u32(card) & 4095) != 0 and (m.u8(card + 6) & 2) != 0 and f547c80(1 - p, z) < attack and f54f9f0(1 - p, z) != 0:
				f555570(1 - p, z)
				f56e3b0(m.u8(e + 2) & 1, 1 - p, z)
	return 0

func f55dd80(e: int) -> int:
	if (m.u8(e + 4) & 4) != 0:
		return 0
	var p: int = m.u8(e + 2) & 1
	match m.u8(10575840):
		126, 127:
			var state: int = m.u8(10575840)
			var target: int = 1 - p if state == 126 else p
			var counter: int = e + 12 + target * 2
			if m.s16(counter) != 0 and f53e970(target) != 0:
				m.set_u16(counter, m.u16(counter) - 1)
				return state
			return state - 1
		128:
			for target in range(2):
				m.set_u16(e + 12 + target * 2, 0)
				for z in range(5):
					if (m.u32(DuelMem.zone(target, z)) & 4095) != 0:
						issue((32768 if target != 0 else 0) | 129, z, 0, 0)
						m.set_u16(e + 12 + target * 2, m.u16(e + 12 + target * 2) + 1)
			m.set_u8(10575841, m.u8(e + 2) & 1)
			return 127
	return 0

func f55deb0(e: int) -> int:
	if (m.u8(e + 4) & 4) == 0:
		for p in range(2):
			for z in range(5):
				var card: int = DuelMem.zone(p, z)
				var flags: int = m.u16(card + 6)
				if (m.u32(card) & 4095) != 0 and (flags & 1) != 0 and (flags & 2) == 0:
					f54e640(p, z, 0)
		var count: int = 0
		for p in range(2):
			for z in range(5):
				var index: int = m.u16(DuelMem.zone(p, z)) & 4095
				if index != 0 and f542150(index) != 0:
					count += 1
		if count > 0:
			f54ef90(1 - (m.u8(e + 2) & 1), count * 500)
	return 0

func f55e1f0(e: int) -> int:
	if (m.u8(e + 4) & 4) != 0:
		return 0
	var descriptor: int = m.u16(e + 2)
	var p: int = descriptor & 1
	if p == (m.u8(10564594) & 1) or (descriptor & 64512) != 2048:
		return 0
	var state: int = m.u8(10575840)
	if state == 120:
		issue(descriptor << 15 | 8, 1 - p, m.u8(10575842) << 8 | 11, 0)
		f54eea0(m.u8(e + 2) & 1, m.u16(10559416 + (1 - (m.u8(e + 2) & 1)) * 3412 + m.u8(10575842) * 4) & 4095)
		return 0
	if state == 128:
		if (m.u32(DuelMem.zone(p, (descriptor >> 4) & 63)) & 4095) == 0:
			return 0
		var count: int = m.u8(DuelMem.pl(1 - p) + 2)
		m.set_u8(10575841, count << 1)
		if count == 1:
			m.set_u8(10575842, 0)
			return 120
		m.set_u8(10575840, state - 1)
	elif state != 127:
		return 0
	var hand_count: int = m.u8(DuelMem.pl(1 - (m.u16(e + 2) & 1)) + 2)
	if hand_count == 0:
		return _unported(5628400)
	m.set_u8(10575842, rng.rand() % hand_count)
	return 120

func f55f250(e: int) -> int:
	if (m.u8(e + 4) & 4) != 0:
		return 0
	var descriptor: int = m.u16(e + 2)
	var p: int = descriptor & 1
	match m.u8(10575840):
		127:

			var result: int = rng.rand() & 1
			issue(descriptor << 15 | 224, m.u16(10576248), result, (descriptor >> 4) & 63)
			f54c860(p, m.u16(e), ((((descriptor >> 4) & 255) << 8) | (descriptor & 255)) & 16129, (256 if result == m.u16(10576248) else 0) | 3)
			return 10
		128:
			if p == 0:
				f5417e0(56)
				f540d60(7, 0)
			else:
				m.set_u16(10576248, rng.rand() & 1)
			return 127
	issue(descriptor << 15 | 148, (descriptor >> 4) & 63, 0, 0)
	return 0

func f55f350(e: int) -> int:
	if (m.u8(e + 4) & 4) == 0:
		var bits: int = 0
		var heads: int = 0
		for i in range(3):
			if (rng.rand() & 1) == 0:
				heads += 1
			else:
				bits |= 1 << i
		issue(m.u16(e + 2) << 15 | 225, 0, bits, (m.u16(e + 2) >> 4) & 63)
		if heads > 1:
			f555570(1 - (m.u8(e + 2) & 1), m.u8(e + 13))
			var p: int = m.u8(e + 2) & 1
			f56e3b0(p, 1 - p, m.u8(e + 13))
		var descriptor: int = m.u16(e + 2)
		if (m.u32(DuelMem.zone(descriptor & 1, (descriptor >> 4) & 63)) & 4095) != 0:
			issue(descriptor << 15 | 148, (descriptor >> 4) & 63, 0, 0)
	return 0

func f55f440(e: int) -> int:
	var flags: int = m.u16(e + 4)
	if (flags & 4) == 0:
		var p: int = m.u8(e + 2) & 1
		if m.u8(10575840) == 127:
			f57cc50(p, 10556964, 1, 0, 13, 0)
			return 126
		if m.u8(10575840) == 128:
			if f56ba50(p, f401a70(m.u16(e)), 0) != 0:
				issue(m.u16(e + 2) << 15 | 101, m.u16(10556964), m.u16(10556966), 0)
				return 127
		else:
			issue(m.u16(e + 2) << 15 | 73, 1, 1, 0)
	elif (flags & 8) == 0:
		issue(m.u16(e + 2) << 15 | 73, 1, 1, 0)
	return 0

func f55f520(e: int) -> int:
	if (m.u8(e + 4) & 4) != 0 or (m.u8(e + 10) & 7) != 2:
		return 0
	var p: int = m.u8(e + 12)
	var z: int = m.u8(e + 13)
	if m.u8(10575840) == 127:
		f54d570(m.u8(e + 2) & 1, m.u16(e + 14), m.u16(e + 12))
	elif m.u8(10575840) == 128 and (m.u32(DuelMem.zone(p & 1, z)) & 4095) != 0 and (m.u32(DuelMem.zone(m.u8(e + 14) & 1, m.u8(e + 15))) & 4095) != 0 and p != (m.u8(e + 2) & 1) and m.u8(e + 14) == (m.u8(e + 2) & 1):
		f555570(p, z)
		f56e3b0(m.u8(e + 2) & 1, p, z)
		return 127
	return 0

func f561170(e: int, entry: int) -> int:
	if (m.u8(e + 4) & 4) != 0:
		return 0
	var state: int = m.u8(10575840)
	if state == 128:
		var enemy: int = 1 - (m.u8(e + 2) & 1)
		if m.u8(DuelMem.pl(enemy) + 2) != 0:
			f53e760(enemy, 17, 0, 0)
			return 127
		return 126
	if state == 127:
		if m.u16(10564648) != 0:
			return 0
		m.set_u8(10575840, state - 1)
	elif state != 126:
		return 0
	if entry == 0:
		return 0
	if ctype(m.u16(entry)) == 22:
		issue(m.s16(e + 2) << 15 | 176, 1, 0, 0)
	return 100

func f561260(e: int) -> int:
	if (m.u8(e + 4) & 4) == 0 and (m.u16(e + 2) & 64512) == 8192:
		var p: int = m.u8(e + 6)
		var z: int = m.u8(e + 7)
		if p != (m.u16(e + 2) & 1):
			var card: int = DuelMem.zone(p & 1, z)
			var flags: int = m.u16(card + 6)
			if (m.u32(card) & 4095) != 0 and (flags & 1) != 0 and (flags & 2) == 0:
				f54e660(p, z, 1, 0)
	return 0

func f561500(e: int) -> int:
	if (m.u8(e + 4) & 4) == 0:
		for z in range(5):
			var p: int = m.u8(e + 2) & 1
			var card: int = DuelMem.zone(1 - p, z)
			var index: int = m.u16(card) & 4095
			if (m.u8(card + 6) & 2) != 0 and index != 0:
				var kind: int = ctype(index)
				if (kind < 21 or (kind > 23 and kind != 24)) and ((f401a20(index) >> 25) & 15) == 4:
					f555570(1 - p, z)
					p = m.u8(e + 2) & 1
					f56e3b0(p, 1 - p, z)
	return 0

func f561a40(e: int) -> int:
	if (m.u8(e + 4) & 4) == 0:
		if (m.u8(e + 10) & 7) == 1:
			var card: int = DuelMem.zone(m.u8(e + 12) & 1, m.u8(e + 13))
			if (m.u16(card) & 4095) != 0 and (m.u8(card + 6) & 2) != 0 and ctype(m.u16(card) & 4095) == 22:
				var descriptor: int = m.u16(e + 2)
				f54c860(descriptor & 1, ((((descriptor >> 4) & 255) << 8) | (descriptor & 255)) & 16129, m.u16(e + 12), 2)
				return 0
		f54e250(m.u16(e + 2) & 1, (m.u16(e + 2) >> 4) & 63, 1)
	return 0

func f561bc0(e: int) -> int:
	if (m.u8(e + 4) & 4) == 0 and (m.u8(e + 10) & 7) == 1:
		var card: int = DuelMem.zone(m.u8(e + 12) & 1, m.u8(e + 13))
		var index: int = m.u16(card) & 4095
		if (m.u8(card + 6) & 2) != 0 and index != 0 and (f401a70(index) & 65535) == 1405:
			issue(m.u16(e + 2) << 15 | 8, m.u8(e + 2) & 1, m.u8(e + 13) << 8, 0)
			issue(m.s16(e + 2) << 15 | 56, m.u16(e + 12), 1, 0)
	return 0

func f562020(e: int) -> int:
	var p: int = m.u8(e + 2) & 1
	match m.u8(10575840):
		126:
			var entry: int = f4073b0()
			issue(m.s16(e + 2) << 15 | 209, f401a70(m.u16(entry) & 4095), 0, 0)
			return 120
		127:
			f407580(p, -1, 1439, 0)
			return 126
		128:
			if f56ba50(p, 1439, 0) != 0:
				f5417e0(78)
				return 127
	return 0

func f5603e0(e: int) -> int:
	if (m.u8(e + 4) & 4) == 0 and f543330(m.u8(e + 2) & 1) > 3:
		var count: int = 0
		for z in range(5):
			if count > 3:
				break
			if f543260(m.u8(e + 2) & 1, z) != 0:
				issue(m.u16(e + 2) << 15 | 165, ((((m.u16(e + 2) >> 4) & 255) << 8) | z) & 16383, 2, 0)
				count += 1
		issue(m.s16(e + 2) << 15 | 73, 1, 1, 0)
	return 0

func f560480(e: int) -> int:
	if m.u8(10575840) == 127:
		if f57a060(14680064) != 0 and f579890() != 0:
			var descriptor: int = m.u16(e + 2)
			var selected: int = DuelMem.zone(m.u32(10576292) & 1, m.u32(10576300))
			f54c860(descriptor & 1, m.u16(selected) & 4095, ((((descriptor >> 4) & 255) << 8) | (descriptor & 255)) & 16129, 8)
			return 120
		return 127
	if m.u8(10575840) == 128 and f5431f0(1 - (m.u8(e + 2) & 1), 1, 0) != 0:
		f5417e0(68)
		return 127
	return 0

func f5607a0(e: int) -> int:
	if (m.u8(e + 4) & 4) == 0 and (m.u8(e + 10) & 7) == 1:
		var p: int = m.u8(e + 12)
		var z: int = m.u8(e + 13)
		var card: int = DuelMem.zone(p & 1, z)
		if p != (m.u8(e + 2) & 1) and (m.u32(card) & 4095) != 0 and (m.u8(card + 6) & 2) != 0 and (f545c40(p, z) & 65535) == 7:
			var kind: int = 14 if (m.u8(e + 2) & 1) != 0 else 3
			var location: int = z << 8 | p
			f54c880(p, m.u16(e), location, kind)
			f54c860(p, m.u16(e), location, ((m.u8(e + 2) << 8) | kind) & 511)
	return 0

func f560880(e: int) -> int:
	if (m.u8(e + 4) & 4) == 0:
		var p: int = m.u8(e + 2) & 1
		if m.u8(10575840) == 127:
			if m.u8(DuelMem.pl(1 - p) + 2) != 0:
				f53e830(1 - p, 1, 0, 1)
			return 126
		if m.u8(10575840) == 128:
			if m.u8(DuelMem.pl(p) + 2) != 0:
				f53e830(p, 1, 0, 0)
			return 127
	return 0

func f5610f0(e: int) -> int:
	if (m.u8(e + 4) & 4) == 0 and (m.u8(e + 10) & 7) == 2:
		for i in range(2):
			var location: int = m.u16(e + 12 + i * 2)
			if (m.u32(DuelMem.zone(location & 1, location >> 8)) & 4095) == 0:
				var descriptor: int = m.u16(e + 2)
				f54c860(descriptor & 1, ((((descriptor >> 4) & 255) << 8) | (descriptor & 255)) & 16129, location, 2)
	return 0

func f55e740(e: int) -> int:
	if (m.u8(e + 4) & 4) == 0:
		var protect: bool = f542f30(0, 328) != 0 or f542f30(1, 328) != 0
		var enemy: int = 1 - (m.u8(e + 2) & 1)
		for z in range(5):
			var card: int = DuelMem.zone(enemy, z)
			var flags: int = m.u16(card + 6)
			if (m.u32(card) & 4095) != 0 and (flags & 2) != 0 and ( not protect or (flags & 1) == 0 or (f545c40(enemy, z) & 65535) != 1):
				f54e660(enemy, z, 0, 0)
	return 0

func f55e910(e: int) -> int:
	if (m.u8(e + 4) & 4) == 0:
		for z in range(11):
			var p: int = m.u8(e + 2) & 1
			var card: int = DuelMem.zone(1 - p, z)
			if (m.u32(card) & 4095) != 0 and (m.u8(card + 6) & 2) == 0:
				issue(m.u16(e + 2) << 15 | 8, 1 - p, z << 8, 0)
				issue((32768 if p != 1 else 0) | 128, z, 0, 0)
				f54eea0(p, m.u16(card) & 4095)
				issue(m.s16(e + 2) << 15 | 241, 15, 0, 0)
				issue((32768 if (m.u8(e + 2) & 1) != 1 else 0) | 128, z, 0, 0)
	return 0

func f55eb40(e: int) -> int:
	if (m.u8(e + 4) & 4) == 0:
		var p: int = m.u8(e + 2) & 1
		match m.u8(10575840):
			126:
				m.set_u16(e + 14, m.u16(10564648))
				issue(m.s16(e + 2) << 15 | 199, m.u16(10564648), m.u16(e + 12), 0)
				return 100
			127:
				m.set_u16(e + 12, m.u16(10564648))
				f53e760(1 - p, 6, 0, 0)
				return 126
			128:
				f53e760(p, 6, 0, 0)
				return 127
	return 0

func f55d1b0(e: int) -> int:
	if (m.u8(e + 4) & 4) != 0:
		return 0
	var p: int = m.u8(e + 2) & 1
	match m.u8(10575840):
		124:
			issue(m.u16(e + 2) << 15 | 96, 1, 0, 0)
			return 1
		125:
			var entry: int = f4073b0()
			if f54dc60(p, f401a70(m.u16(entry) & 4095)) != 0:
				entry = f4073b0()
				f54ef30(p, m.u16(entry) & 4095)
				entry = f4073b0()
				issue(m.u16(e + 2) << 15 | 31, f401a70(m.u16(entry) & 4095), m.u8(DuelMem.pl(p) + 2), 0)
			return 124
		126:
			f407580(p, -1, f401a70(m.u16(e)), 0)
			return 125
		127:
			var answer: int = m.u16(10576248)
			if answer > 0:
				f5417e0(51)
				return 126
		128:
			if f56ba50(p, f401a70(m.u16(e)), 0) != 0:
				if p != 0:
					f57d330(m.u16(e))
					f4073a0(m.u16(10571522))
					return 125
				var id: int = f401a70(m.u16(e)) & 65535
				if id != 1109 and id != 1122:
					return 0
				f5417e0(49 if id == 1109 else 50)
				f540d60(1, 0)
				return 127
			if p == 0:
				f5417e0(21)
				return 1
	return 0

func f55dc20(e: int) -> int:
	if (m.u8(e + 4) & 4) != 0:
		return 0
	var p: int = m.u8(e + 2) & 1
	var state: int = m.u8(10575840)
	match state:
		124:
			var entry: int = f4073b0()
			f54da50(p, f401a70(m.u16(entry) & 4095))
			f54ef30(p, m.u16(f4073b0()) & 4095)
			m.set_u8(10575841, m.u8(10575841) - 1)
			return 127 if m.u8(10575841) != 0 else 100
		125:
			f407580(p, -1, 1147, 0)
			return 124
		126:
			var answer: int = m.u16(10576248)
			if answer > 0:
				f5417e0(55)
				return 125
		128, 127:
			if state == 128:
				m.set_u16(10575840, 895)
			if f56ba50(p, 1147, 0) != 0:
				if p == 0:
					f5417e0(54)
					f540d60(1, 0)
					return 126
				f57d330(m.u16(e))
				f4073a0(m.u16(10571522))
				return 124
	return 0

func f55cb70(e: int) -> int:
	if (m.u8(e + 4) & 4) != 0:
		return 0
	var p: int = m.u8(10575841)
	var mask: int = 32768 if p != 0 else 0
	match m.u8(10575840):
		23:
			issue(mask | 101, m.u16(10576204), m.u16(10576206), 0)
			return 123
		124, 123:
			if m.u8(10575840) == 124:
				issue(mask | 97, 1, 1, 0)
			m.set_u8(10575842, m.u8(10575842) - 1)
			if m.u8(10575842) != 0:
				return 127
			m.set_u8(10575841, 1 - p)
			m.set_u8(10575842, 5)
			return 120 if m.u8(10575841) == (m.u8(10564594) & 1) else 127
		125:
			f57cc50(1 - p, 10576204, 1, 0, 13, 0)
			return 23
		126:
			f57cc50(p, 10576204, 0, 0, 13, 0)
			return 23
		127:
			if m.u8(DuelMem.pl(p & 1) + 3) == 0:
				return 123
			var top: int = DuelMem.pl(p & 1) + 1972
			f54ef30(p, m.u16(top) & 4095)
			issue(mask | 32, f401a70(m.u16(top) & 4095), 13, 0)
			issue(mask | 241, 30, 0, 0)
			var card: int = m.u32(top)
			if ((card >> 12) & 1) == p or (card & 131072) == 0 or (f401a70(card & 4095) & 65535) != 762:
				var index: int = card & 4095
				if ctype(index) < 21 and f4457d0(index) < 5 and f5421c0(index) == 0:
					f541cb0(10576204, top)
					return 126
			else:
				if f543330(1 - p) > 0:
					f541cb0(10576204, top)
					return 125
				f54f4c0(p, 1, 0)
			return 124
		128:
			var descriptor: int = m.u16(e + 2)
			var owner: int = descriptor & 1
			var z: int = (descriptor >> 4) & 63
			f54cc10(owner, m.u8(10564594) & 1, 1, 0, 0)
			if (descriptor & 64512) == 18432 and (m.u32(DuelMem.zone(owner, z)) & 4095) == 0:

				m.set_u8(10556612 + owner * 12, m.u8(10556612 + owner * 12) & 247)
				var zone: int = DuelMem.zone(owner, z)
				m.set_u8(zone + 144, m.u8(zone + 144) | 4)
				issue(descriptor << 15 | 121, z, 1, 0)
				issue(m.s16(e + 2) << 15 | 125, m.u16(10556636 + owner * 148), m.u16(10556638 + owner * 148), 0)
				f56e2e0(owner, 1)
				f54ca50(owner, z, 1)
			m.set_u8(10575841, m.u8(10564594) & 1)
			m.set_u8(10575842, 5)
			issue((32768 if m.u8(10575841) != 0 else 0) | 241, 30, 0, 0)
			return 127
	return 0

func f560cc0(e: int) -> int:
	if (m.u8(e + 4) & 4) == 0:
		for p in range(2):
			if (m.u32(DuelMem.zone(p, 10)) & 4095) != 0:
				f54e250(p, 10, 1)
	return 0

func f560ef0(e: int, out: int) -> int:
	if (m.u8(e + 4) & 4) == 0:
		var descriptor: int = m.u16(e + 2)
		if (descriptor & 64512) != 16384:
			return f55c030(e, out)
		issue(descriptor << 15 | 8, descriptor & 1, m.u8(e + 13) << 8, 0)
		issue(m.s16(e + 2) << 15 | 56, m.u16(e + 12), 1, 0)
	return 0

func f561090(e: int) -> int:
	if (m.u8(e + 4) & 4) == 0 and (m.u8(e + 10) & 7) == 1:
		var p: int = m.u8(e + 12)
		var z: int = m.u8(e + 13)
		if (m.u32(DuelMem.zone(p & 1, z)) & 4095) != 0:
			issue((32768 if p != 0 else 0) | 171, z, 1, 0)
	return 0

func f5613d0(e: int) -> int:
	if (m.u8(e + 10) & 7) == 1:
		var p: int = m.u8(e + 12)
		var z: int = m.u8(e + 13)
		if (m.u32(DuelMem.zone(p & 1, z)) & 4095) != 0:
			f54e660(p, z, 0, 0)
	return 0

func f561fb0(e: int) -> int:
	if (m.u8(e + 4) & 4) == 0:
		f54f490(m.u8(e + 2) & 1, 3)
		f54ef90(1 - (m.u8(e + 2) & 1), 800)
	return 0

func f561ff0(e: int) -> int:
	if (m.u8(e + 4) & 4) == 0:
		f54ef90(1 - (m.u8(e + 2) & 1), 800)
	return 0

func f561230(e: int) -> int:
	if (m.u8(e + 4) & 4) == 0:
		f54ef90(1 - (m.u8(e + 2) & 1), 500)
	return 0

func f560b70(e: int) -> int:
	if (m.u8(e + 4) & 4) == 0:
		f54e510(m.u16(e + 2) & 1, (m.u16(e + 2) >> 4) & 63)
		issue(m.s16(e + 2) << 15 | 96, 1, 0, 0)
	return 0

func f560d00(e: int) -> int:
	if (m.u8(e + 4) & 4) == 0:
		issue(m.s16(e + 2) << 15 | 74, 2, 0, 0)
		issue((32768 if (m.u8(e + 2) & 1) != 1 else 0) | 74, 2, 0, 0)
	return 0

func f560000(e: int) -> int:
	if (m.u8(e + 4) & 4) == 0:
		for z in range(5):
			if f543260(m.u8(e + 2) & 1, z) != 0:
				issue(m.u16(e + 2) << 15 | 165, ((((m.u16(e + 2) >> 4) & 255) << 8) | z) & 16383, 1, 0)
	return 0

func f55d9f0(e: int) -> int:
	if m.u8(10575840) == 128 and (m.u8(e + 4) & 4) == 0:
		var op: int = {1136: 21, 1137: 22, 1138: 24, 1139: 23}.get(f401a70(m.u16(e)) & 65535, 0)
		if op != 0:
			issue(m.u16(e + 2) << 15 | op, 1, 0, 0)
			return 127
	invoke_original(5679584, [0])
	return 0

func f55dae0(e: int) -> int:
	if (m.u8(e + 4) & 4) == 0:
		var id: int = f401a70(m.u16(e)) & 65535
		var p: int = m.u8(e + 2) & 1
		if id == 1140:
			f54f0d0(p, (f544a00(p, id) + 2) * 500)
		elif id == 1304:
			f54ef90(1 - p, f544a00(p, id) * 300 + 700)
	return 0

func f55db90(e: int) -> int:
	if (m.u8(e + 4) & 4) == 0:
		if m.u8(10575840) == 128:
			if (m.u8(e + 10) & 7) == 1 and m.u16(e + 12) != 0:
				issue(m.u16(e + 2) << 15 | 136, (m.u16(e + 2) >> 4) & 63, m.u16(e + 12), 0)
				return 127
		elif (f401a70(m.u16(e)) & 65535) == 1145:
			for p in range(2):
				for z in range(5):
					f545240(p, z)
	return 0

func f55e370(e: int) -> int:

	if (m.u8(e + 4) & 4) == 0:
		issue(m.u16(e + 2) << 15 | 143, (m.u16(e + 2) >> 4) & 63, m.u16(e + 12), 0)
	return 0

func f55e810(e: int) -> int:
	if (m.u8(e + 4) & 4) == 0:
		f54f0d0(m.u8(e + 2) & 1, m.u16(e + 6))
	return 0

func f55c080(e: int) -> int:
	if (m.u8(e + 4) & 4) != 0 or (m.u8(e + 10) & 7) != 2:
		return 0
	var p: int = m.u8(e + 12)
	var z: int = m.u8(e + 13)
	var target: int = m.u16(e + 14)
	if f550b10(e, m.u16(e + 12)) == 0 or f545fb0(p, z, target & 255, target >> 8) == 0 or (f546020(p, z) & 65535) == target:
		return 0
	if (m.u8(DuelMem.zone(p & 1, z) + 144) & 1) == 0:
		f54e850(m.u16(e + 12), target)
	else:
		for i in range(m.u16(10575808) - 1):
			var entry: int = 10575490 + i * 20
			var descriptor: int = m.u16(entry)
			if (descriptor & 1) == p and ((descriptor >> 4) & 63) == z:
				m.set_u16(entry + 10, target)
				break
	return 0

func f55c4e0(e: int) -> int:
	if (m.u8(e + 4) & 4) == 0 and (m.u8(e + 10) & 7) == 2:
		var index: int = m.u16(e + 12) & 4095
		var buffer: int = m.local(4)
		if f544950(1 - (m.u8(e + 2) & 1), index, buffer) != 0:
			issue(m.s16(e + 2) << 15 | 213, f401a70(index), 0, 0)
	return 0

func f55c560(e: int) -> int:
	if (m.u8(e + 4) & 4) == 0:
		var count: int = 0
		for p in range(2):
			for z in range(5):
				var card: int = DuelMem.zone(p, z)
				if (m.u32(card) & 4095) != 0 and (m.u8(card + 6) & 2) != 0:
					count += 1
		if count > 0:
			f54f0d0(m.u8(e + 2) & 1, count * 300)
	return 0

func f55cab0(e: int) -> int:
	if (m.u8(e + 4) & 4) == 0 and (m.u8(e + 10) & 7) == 1:
		var owner: int = m.u8(e + 2) & 1
		for side in range(2):
			var p: int = 1 - owner if side == 0 else owner
			for z in range(5):
				var card: int = DuelMem.zone(p, z)
				if (m.u32(card) & 4095) != 0 and (m.u8(card + 6) & 2) != 0 and (f545e70(p, z) & 65535) == m.u16(e + 12):
					f555570(p, z)
					f56e3b0(owner, p, z)
	return 0

func f55bcb0(e: int) -> int:
	if (m.u8(e + 4) & 4) == 0 and m.u8(10575840) == 128:
		f54f470(m.u8(e + 2) & 1, 1)
		f54f0d0(1 - (m.u8(e + 2) & 1), 1000)
		return 127
	return 0

func f55bd00(e: int) -> int:
	if (m.u8(e + 4) & 4) != 0 or m.u8(10575840) != 128:
		return 0
	var p: int = m.u8(e + 2) & 1
	f54cc10(p, m.u8(10564594) & 1, 1, 0, 1)
	for z in range(5, 11):
		var index: int = m.u32(DuelMem.zone(1 - p, z)) & 4095
		if index != 0 and not ((m.u8(e + 4) & 16) != 0 and ctype(index) == 21):
			f54e250(1 - p, z, 1)
	for z in range(5, 11):
		if (m.u32(DuelMem.zone(p, z)) & 4095) != 0:
			f54e250(p, z, 1)
	return 127

func f55be00(e: int) -> int:
	var descriptor: int = m.u16(e + 2)
	var p: int = descriptor & 1
	var z: int = (descriptor >> 4) & 63
	var result: int = p
	if (m.u8(e + 4) & 8) == 0:
		result = 0
		if (m.u32(DuelMem.zone(p, z)) & 4095) != 0 and (m.u8(DuelMem.zone(p, z) + 6) & 2) != 0:
			result = f401a70(m.u16(DuelMem.zone(p, z)) & 4095)
			if (result & 65535) == 1068 and (m.u8(e + 10) & 7) == 1:
				result = m.u8(e + 12)
				var target: int = DuelMem.zone(result & 1, m.u8(e + 13))
				if result != p and (m.u32(target) & 4095) != 0 and (m.u8(target + 6) & 2) != 0:
					return f54e730(p, (((descriptor >> 4) & 255) << 8 | (descriptor & 255)) & 16129, m.u16(e + 12)) & 4294901760
				m.set_u8(e + 4, m.u8(e + 4) | 8)
	return result & 4294901760

func f55bf00(e: int) -> int:
	if (m.u8(e + 4) & 4) == 0:
		if m.u8(10575840) == 127:
			f54e680(1 - (m.u8(e + 2) & 1), m.u16(10564648), 1, 1)
			return 100
		if m.u8(10575840) == 128:
			f53e760(m.u8(e + 2) & 1, 6, 0, 0)
			return 127
	return 0

func f55bf70(e: int) -> int:
	if (m.u8(e + 4) & 4) == 0:
		if m.u8(10575840) == 127:
			f53e830(1 - (m.u8(e + 2) & 1), 1, 0, 1)
			return 126
		if m.u8(10575840) == 128:
			f53e8b0(1 - (m.u8(e + 2) & 1), 1, 1)
			return 127
	return 0

func f55bfe0(e: int) -> int:
	var result: int = e
	if (m.u8(e + 4) & 4) == 0 and (m.u8(e + 10) & 7) == 1:
		result = m.u8(e + 13)
		if (m.u8(DuelMem.zone(m.u8(e + 12) & 1, result) + 6) & 2) != 0:
			result = f54e640(m.u8(e + 12), result, 0)
	return result & 4294901760

func f55c030(e: int, out: int) -> int:
	var result: int = e
	if (m.u8(e + 4) & 4) == 0 and (m.u8(e + 10) & 7) == 1:
		var location: int = m.u16(e + 12)
		result = 0
		if (m.u32(DuelMem.zone(location & 1, location >> 8)) & 4095) != 0:
			m.set_u16(out + 12, location)
	return result & 4294901760

func f55c180(e: int) -> int:
	if (m.u8(e + 4) & 4) == 0:
		var p: int = m.u8(e + 2) & 1
		if m.u8(10575840) == 127:
			f54d900(1 - p, m.u16(10564648), 1)
			var entry: int = f5419b0(1 - p, 11, m.u16(10564648))
			issue((m.u32(entry) >> 12) << 15 | 96, 1, 0, 0)
			return 100
		if m.u8(10575840) == 128:
			f53e760(p, 6, 0, 0)
			return 127
	return 0

func f55c220(e: int) -> int:
	var result: int = e
	if (m.u8(e + 4) & 4) == 0:
		var p: int = m.u8(e + 2) & 1
		for side in range(2):
			var target: int = 1 - p if side == 0 else p
			result = p if side == 0 else e
			for z in range(5, 11):
				if (m.u32(DuelMem.zone(target, z)) & 4095) != 0:
					result = f54e420(target, z, 9)
	return result & 4294901760

func f55c2a0(e: int, argument: int) -> int:
	if (m.u8(e + 4) & 4) != 0:
		return 0
	var p: int = m.u8(e + 2) & 1
	match m.u8(10575840):
		100:
			issue(m.u16(e + 2) << 15 | 96, 1, 0, 0)
			return 99
		123:
			f54f4c0(p, 4, 0)
			return 100
		124:
			f54dc60(p, f401a70(m.u16(10564648)))
			return 123
		125:
			var buffer: int = m.local(10)
			for i in range(5):
				m.set_u16(buffer + i * 2, m.u16(DuelMem.pl(p) + 1972 + i * 4) & 4095)
			f53e7c0(1 - p, 12, buffer, 5)
			return 124
		126:
			f542a20(p)
			return 125
		127:
			f407580(p, -1, f401a70(m.u16(e)), 0)
			return 126
		128:
			if invoke_original(5585600, [e, argument, 0]) != 0:
				f5417e0(43)
				return 127
	return 0

func f55c4a0(e: int) -> int:
	var result: int = e
	if (m.u8(e + 4) & 4) == 0:
		result = f53aa70((32768 if (m.u8(e + 2) & 1) != 1 else 0) | 68, 0, 0, 0)
	return result & 4294901760

func f55c610(e: int) -> int:
	if (m.u8(e + 4) & 4) != 0:
		return 0
	var p: int = m.u8(e + 2) & 1
	match m.u8(10575840):
		125:
			if f57a060(1) != 0:
				var index: int = m.u16(10559416 + p * 3412 + m.u32(10576300) * 4) & 4095
				if ctype(index) > 20 and f53b880(index) != 2 and f579890() != 0:
					var slot: int = f543570(p)
					issue(m.u16(e + 2) << 15 | 197, f401a70(index), (slot & 15) | (m.u8(10576300) << 4), 0)
					return 100
			return 127 if (m.u32(10556584) & 258) != 0 else 125
		126:
			var answer: int = m.u16(10576248)
			if answer != 0:
				f5417e0(46)
				return 125
		127:
			if m.u8(DuelMem.pl(p) + 2) != 0 and (f544eb0(p) != -1 or f544fb0(p) != -1) and f543570(p) != -1:
				f5417e0(45)
				f540d60(1, 0)
				return 126
		128:
			if (m.u8(e + 10) & 7) == 1 and (m.u32(DuelMem.zone(m.u8(e + 12) & 1, m.u8(e + 13))) & 4095) != 0:
				f54e250(m.u8(e + 12), m.u8(e + 13), 1)
				return 127
	return 0

func f55c800(e: int) -> int:
	if (m.u16(e + 4) & 12) != 0 or (m.u8(e + 10) & 7) != 2:
		m.set_u16(e + 4, m.u16(e + 4) | 8)
		return 0
	var p: int = m.u16(e + 2) & 1
	var location: int = ((m.u16(e + 2) >> 4) & 63) << 8 | p
	if m.u8(10575840) == 127:
		var id: int = f401a70(m.u16(e)) & 65535
		var target: int = ((m.u8(10574816) >> 1) & 31) << 8 | p
		if id == 1095:
			f54c860(p, location, target, 2)
		elif id == 1160:
			f54e730(p, location, target)
		return 100
	if m.u8(10575840) == 128 and (m.u32(DuelMem.zone(p, location >> 8)) & 4095) != 0:
		var buffer: int = m.local(4)
		m.set_u32(buffer, m.u32(e + 12))
		if f5449b0(p, buffer) != 0:
			issue(m.u16(e + 2) << 15 | 211, m.u16(e + 12), m.u16(e + 14), 0)
			f57cb60(p, buffer, 1, 0, 32, 14, p)
			m.set_u16(10575840, m.u8(10575840))
			for z in range(5):
				var card: int = DuelMem.zone(p, z)
				if (m.u16(card) & 4095) == m.u16(e + 12) and (m.u16(card + 6) & 16384) != 0:
					m.set_u8(10575841, m.u8(10575841) + 1)
			return 127
	return 0

func f55ca80(e: int) -> int:
	var result: int = e
	if (m.u8(e + 4) & 4) == 0:
		result = f53aa70(m.s16(e + 2) << 15 | 69, 0, 0, 0)
	return result & 4294901760

func f55d3b0(e: int) -> int:
	if (m.u8(e + 4) & 4) == 0:
		issue(m.u16(e + 2) << 15 | 148, (m.u16(e + 2) >> 4) & 63, 0, 0)
	return 0

func f55cfe0(e: int) -> int:
	if (m.u8(e + 4) & 4) != 0:
		return 0
	var p: int = m.u8(e + 2) & 1
	match m.u8(10575840):
		123:
			issue(m.u16(e + 2) << 15 | 96, 0, 0, 0)
			return 100
		124:
			f57cb60(p, f4073b0(), 1, 0, 0, 13, 0)
			return 123
		125:
			var entry: int = f4073b0()
			issue(m.u16(e + 2) << 15 | 101, m.u16(entry), m.u16(entry + 2), 0)
			return 124
		126:
			f407580(p, -1, f401a70(m.u16(e)), 0)
			return 125
		127:
			var answer: int = m.u16(10576248)
			if answer > 0:
				f5417e0(48)
				return 126
		128:
			if f543330(p) != 0 and f56e660(p) != 0:
				if f56ba50(p, f401a70(m.u16(e)), 0) == 0:
					if p == 0:
						f5417e0(21)
					return 1
				if p == 0:
					f5417e0(47)
					f540d60(1, 0)
					return 127
				if f57d330(m.u16(e)) >= 0:
					f4073a0(m.u16(10571522))
					return 125
	return 0
