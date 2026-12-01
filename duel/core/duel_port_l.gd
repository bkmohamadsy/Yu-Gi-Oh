class_name DuelPortL
extends DuelPortK


var _response_text: = {}




func f569940(e: int, text_buffer: int) -> int:
	m.set_u8(text_buffer, 0)
	var context: = m.u16(e + 2) >> 10
	var dialog: = -1
	var fixed: = {1: 258, 3: 251, 10: 178, 11: 179, 12: 180, 18: 181, 19: 184, 20: 191, 21: 192, 22: 193, 23: 194, 24: 195, 25: 196, 27: 199, 28: 200, 30: 203}
	if fixed.has(context):
		dialog = fixed[context]
	elif context in [5, 6, 7, 8, 16]:
		var option: = m.u8(e + 6)
		if option <= 1:
			dialog = int({5: 252, 6: 254, 7: 256, 8: 175, 16: 182}[context]) + option
	elif context in [13, 14]:
		var option: = m.u8(e + 8) & 15
		if option <= 1:
			dialog = (185 if context == 13 else 187) + option
	elif context in [15, 26]:
		var option: = m.u16(e + 8)
		if option <= 1:
			dialog = (189 if context == 15 else 197) + option
	elif context == 29:
		if m.u16(e + 6) <= 1:
			dialog = 201 + m.u16(e + 6)
	elif context == 17:
		m.set_u16(text_buffer, 0)
		var a: = DuelMem.zone(m.u8(e + 8) & 1, m.u8(e + 9))
		if (m.u16(a) & 4095) != 0 and (m.u8(a + 6) & 2) != 0:
			dialog = 177
			_response_text = {"msg": dialog, "subs": [{"card": m.u16(a) & 4095}, {"append": 204}]}
			present("dialog_text", {"msg": dialog, "card_id": f401a70(m.u16(a) & 4095), "suffix": 204})
			return 0

	_response_text = {"msg": dialog, "subs": [{"append": 204}]} if dialog >= 0 else {"msg": 204, "subs": [{"prefix_break": true}]}
	present("dialog_text", {"msg": dialog, "suffix": 204})
	return 0


func f56b290() -> int:
	var e: = 10575468 + m.u16(10575808) * 20
	var p: = m.u8(e + 2) & 1
	f56ac20(m.u16(e))
	var mask: = 241 if f543360(p) >= 0 else 240
	if f57a060(mask) != 0:
		var loc: = m.u32(10576296)
		var index: = m.u32(10576300)
		if loc == 0 or loc == 11:
			if f56af00(p, loc, index) != 0 and f579890() != 0:
				var card: = m.u16(f5419b0(p, loc, index)) & 4095
				_l_ritual_level(f4457d0(card))
				if loc == 0:
					f54ea40(p, index)
				else:
					f54e680(p, index, 0, 1)
	return int(m.u8(10575841) == 0)

func _l_ritual_level(level: int) -> void :
	m.set_u8(10575841, maxi(0, m.u8(10575841) - level))
	m.set_u8(10575842, mini(m.u8(10575842), level))


func f56b5f0(e: int) -> int:
	if (m.u8(e + 4) & 4) != 0:
		return 0
	var p: = m.u8(e + 2) & 1
	var state: = m.u8(10575840)
	match state:
		99:
			f57cc50(p, 10575848, 1, 1, 11, m.u32(10550040))
			return 98
		100:
			var row: = f56ac20(m.u16(e))
			for hand in m.u8(DuelMem.pl(p) + 2):
				var a: = DuelMem.pl(p) + 1652 + hand * 4
				if f401a70(m.u16(a) & 4095) == (m.u32(5941744 + row * 4) & 8191):
					f541cb0(10575848, a)
					issue(m.u16(e + 2) << 15 | 194, m.u16(a), m.u16(a + 2), 0)
					m.set_u32(10550040, hand)
					return 99
			return 0
		120:
			if m.u8(10575841) == 0:
				return 100
			for hand in m.u8(DuelMem.pl(p) + 2):
				var card: = m.u16(DuelMem.pl(p) + 1652 + hand * 4) & 4095
				if card != 0 and f56af00(p, 11, hand) != 0:
					_l_ritual_level(f4457d0(card))
					f54e680(p, hand, 0, 1)
					return 120
			var card: = m.u16(DuelMem.zone(p, 0)) & 4095
			if card != 0 and f56af00(p, 0, 0) != 0:
				_l_ritual_level(f4457d0(card))
				f54ea40(p, 0)
			return 120
		128:
			m.set_u8(10575841, 0)
			if f542f30(0, 1418) > 0 or f542f30(1, 1418) > 0:
				issue(m.u16(e + 2) << 15 | 30, 1418, 1, 0)
				return 0
			if f56b490(e) != 0:
				var row: = f56ac20(m.u16(e))
				if row >= 0 and f56ac80(p, row) != 0:
					m.set_u8(10575842, 255)
					m.set_u8(10575841, m.u32(5941744 + row * 4) >> 26)
					m.set_u8(10576148, m.u8(10575841))
					if p != 0:
						return 120
					f5417e0(207)
					f540d60(9, m.u8(10575841))
					return 100
		_:
			m.set_u8(10575840, 0)
	return 0


func f5703c0() -> int:
	var step: = m.u8(10564621)
	if step == 0:
		m.set_u8(10564621, 1)
		m.set_u8(10575840, 128)
	elif step != 1:
		m.set_u8(10564616, m.u8(10564616) & 253)
		return 0
	var e: = m.local(20)
	m.set_u16(e, f401ad0(1547))
	m.set_u8(10575840, f564250(e, 0))
	if m.u8(10575840) == 0:
		m.set_u8(10564621, m.u8(10564621) + 1)
	return 0


func f568d80(e: int) -> int:
	var p: = m.u8(e + 2) & 1
	match m.u8(10575845):
		0:
			_l_target_begin(e, 109)
		1:
			if _l_target_cancel():
				return 0
			f564e20()
			if f57a060(14680288) != 0:
				var a: = DuelMem.zone(m.u32(10576292) & 1, m.u32(10576296) + m.u32(10576300))
				var level: = f4457d0(m.u16(a) & 4095)
				if level <= f544b70(p) and _l_target_accept(e) != 0:
					invoke_original(5656128, [e, _l_target_location()])
					m.set_u8(10575846, level)
					m.set_u8(10575845, 2)
		2:

			dialog_format(164, [{"d": m.u8(10575846)}])
			m.set_u8(10575845, 3)
		3:

			f407580(p, -1, 1532, 0)
			m.set_u8(10575845, 4)
		4:
			var selected: = f4073b0()
			issue(m.u16(e + 2) << 15 | 212, m.u16(selected), m.u16(selected + 2), 0)
			m.set_u8(10575845, 5)
			m.set_u8(10575846, m.u8(10575846) - 1)
		5:
			if m.u8(10575846) == 0:
				return 1
			dialog_format(165, [{"d": m.u8(10575846)}])
			m.set_u8(10575845, 3)
		_:
			return 1
	return 0


func f567f30(e: int) -> int:
	var p: = m.u8(e + 2) & 1
	if m.u8(10575845) == 0:
		m.set_u8(e + 10, m.u8(e + 10) & 248)
		if p != 0:
			var z: = f57d7d0(1 - p, -1, 1, 1)
			if f544210(1 - p, z) == 0:
				z = 4
				while z >= 0 and f544210(1 - p, z) == 0:
					z -= 1
			if z >= 0:
				invoke_original(5656304, [e, 1 - p, z])
			return 1
		_l_target_begin(e, 150)
		return 0
	if _l_target_cancel():
		return 0
	f564e20()
	if f57a060(15728640) == 0:
		return 0
	var owner: = m.u32(10576292)
	var z: = m.u32(10576300) + m.u32(10576296)
	var valid: = 0
	for zone in 5:
		var a: = DuelMem.zone(p, zone)
		if (m.u16(a) & 4095) != 0 and (m.u8(a + 6) & 2) != 0 and f401a70(m.u16(a) & 4095) in [88, 261, 511]:
			valid |= f543390(owner, z)
	var a: = DuelMem.pl(p)
	if (m.u8(a + 8) & 16) == 0:
		for hand in m.u8(a + 2):
			var index: = m.u16(a + 1652 + hand * 4) & 4095
			if ctype(index) < 21 and f5421c0(index) == 0 and ((f401a20(index) >> 25) & 15) > 4:
				valid |= f544210(owner, z)
	if valid != 0:
		return _l_target_accept(e)
	return 0


func f570450(p: int, hand: int, index: int) -> int:
	var phase: = (m.u8(10564594) >> 1) & 7
	var kind: = (f401a20(index) >> 20) & 31
	var id: = f401a70(index)
	var mask: = 0
	if phase == 2 or phase == 4:
		if kind == 21:
			if f5435a0(p, index) != 0:
				mask = 16
			else:

				f4437a0(12)
		elif kind == 22:
			if f5435a0(p, index) == 0:
				f4437a0(12)
			else:
				mask = 16 | (8 if f551c40(p, index, 11) != 0 else 0)
				if id == 1312 and ((m.u8(DuelMem.pl(p & 1) + 16) & 2) != 0 or (m.u8(DuelMem.pl(p & 1) + 8) & 16) != 0):
					mask = 16
				elif id > 1540 and id < 1545:
					mask &= ~ 16
		else:
			if f57a490(p, index) == 0:


				if f5421c0(index) != 0:
					f4437a0(13)
			else:
				if f5421c0(index) == 0:
					if (m.u8(DuelMem.pl(p & 1) + 8) & 16) == 0:
						mask = 17
					else:

						f4437a0(2)
					if id == 378 and f543010(1 - p, 1243) + f543010(p, 1243) > 0:
						mask |= 3072
					elif id == 1350:
						if f5431b0(0) + 1 < f5431b0(1) and f543330(0) > 0:
							mask |= 3072
						if f544280(p, -1) == 0:
							mask &= 65518
					elif id == 1520:
						mask |= 3072
				elif f56e660(0) == 0:
					f4437a0(13)
				else:
					mask = 3072
				if f56e660(0) == 0:
					mask &= 62463
				if f56e600(0) == 0:
					mask &= 65534
			if id == 71:
				if f5435a0(p, index) != 0 and f551c40(p, index, 11) != 0 and f543330(p) > 0 and (m.u8(DuelMem.pl(p & 1) + 8) & 16) == 0:
					mask |= 8
			elif id == 424 and f551c40(p, index, 11) != 0:
				mask |= 8
	elif phase == 3:

		if kind == 21:
			f4437a0(15)
		elif kind == 22:
			if f53b880(index) != 5:
				f4437a0(5)
		else:
			f4437a0(6)
	if (m.u8(10564594) & 1) == 0 and kind == 22 and ((f401a20(index) >> 17) & 7) == 5 and f5435a0(p, index) != 0 and f551c40(p, index, 11) != 0:
		mask |= 8
	if kind == 22 and (mask & 8) != 0 and (f542f30(0, 1180) > 0 or f542f30(1, 1180) > 0):
		mask &= 65527
	if m.u16(DuelMem.pl(p & 1)) <= (f542f30(1, 1078) + f542f30(0, 1078)) * 500:
		mask = 0
	if kind > 20 and kind < 23 and (m.u8(DuelMem.pl(p & 1) + 7) & 192) != 0:
		mask &= 65511
	return mask


func _l_target_begin(e: int, dialog: int) -> bool:
	if m.u8(10575845) != 0:
		return false
	m.set_u8(e + 10, m.u8(e + 10) & 248)
	f5417e0(dialog)
	m.set_u8(10575845, 1)
	return true

func _l_target_cancel() -> bool:
	if (m.u32(10556584) & 258) == 0:
		return false
	m.set_u8(10575845, 0)
	return true

func _l_target_location() -> int:
	return ((m.u32(10576296) + m.u32(10576300)) & 255) << 8 | (m.u32(10576292) & 255)

func _l_target_accept(e: int) -> int:
	return invoke_original(5656304, [e, m.u32(10576292), m.u32(10576296) + m.u32(10576300)])


func f5681f0(e: int) -> int:
	if _l_target_begin(e, 151) or _l_target_cancel():
		return 0
	f564e20()
	if f57a060(224) != 0 and f550e00(e, _l_target_location()) != 0:
		return _l_target_accept(e)
	return 0


func f568470(e: int) -> int:
	if _l_target_begin(e, 153):
		return 0
	if f57a060(224) != 0:
		var a: = DuelMem.zone(m.u32(10576292) & 1, m.u32(10576296) + m.u32(10576300))
		if (m.u8(a + 6) & 2) != 0 and (m.u16(a) & 4095) != 0 and f401a70(m.u16(a) & 4095) == 1405:
			return _l_target_accept(e)
	return 0


func f568560(e: int) -> int:
	if _l_target_begin(e, 154):
		return 0
	if m.u8(10575845) == 1:
		if _l_target_cancel():
			return 0
		f564e20()
		if f57a060(240) != 0 and f550ea0(e, _l_target_location()) != 0 and f579890() != 0:
			f54ea40(m.u32(10576292), _l_target_location())
			invoke_original(5656128, [e, _l_target_location()])
			return 1
	return 0


func f5687a0(e: int) -> int:
	if m.u8(10575845) == 0:
		var other: = ( - m.u16(e + 2) - 1) & 1
		var found: = false
		m.set_u8(e + 10, m.u8(e + 10) & 248)
		for z in 5:
			var a: = DuelMem.zone(other, z)
			if (m.u16(a) & 4095) != 0 and (m.u16(a + 6) & 3) == 1:
				found = true
		if not found:
			return 1
		_l_target_begin(e, 157)
		return 0
	if m.u8(10575845) == 1:
		if _l_target_cancel():
			return 0
		f564e20()
		if f57a060(9437184) != 0:
			return _l_target_accept(e)
	return 0


func f5688f0(e: int) -> int:
	if _l_target_begin(e, 158) or _l_target_cancel():
		return 0
	f564e20()
	if f57a060(262148) != 0:
		if m.u32(10576292) != (m.u16(e + 2) & 1) or m.u32(10576296) + m.u32(10576300) != ((m.u16(e + 2) >> 4) & 63):
			return _l_target_accept(e)
	return 0


func f568cf0(e: int) -> int:
	if _l_target_begin(e, 163):
		return 0
	if f57a060(14680064) != 0:
		var z: = m.u32(10576296) + m.u32(10576300)
		if (m.u32(DuelMem.zone(m.u32(10576292) & 1, z)) & 4095) != 0 and m.u8(e + 7) != z:
			return _l_target_accept(e)
	return 0


func f568fe0(e: int) -> int:
	if _l_target_begin(e, 166) or _l_target_cancel():
		return 0
	f564e20()
	if f57a060(917504) != 0:
		return _l_target_accept(e)
	return 0


func f569070(e: int) -> int:
	if _l_target_begin(e, 167) or _l_target_cancel():
		return 0
	f564e20()
	if f57a060(131074) != 0:
		return _l_target_accept(e)
	return 0


func f569100(e: int) -> int:
	if _l_target_begin(e, 168) or _l_target_cancel():
		return 0
	f564e20()
	if f57a060(15728880) != 0 and f5511a0(e, _l_target_location()) != 0:
		return _l_target_accept(e)
	return 0


func f568300(e: int) -> int:
	if (m.u8(e + 2) & 1) != 0:
		var z: = f564f30(e, 0, 1, 1, -1)
		m.set_u8(e + 10, m.u8(e + 10) & 248)
		if z >= 0:
			invoke_original(5656304, [e, 0, z])
		return 1
	if m.u8(10575845) == 0:
		m.set_u8(e + 10, m.u8(e + 10) & 248)
		var found: = false
		for z in 5:
			var other: = 1 - (m.u8(e + 2) & 1)
			var a: = DuelMem.zone(other, z)
			if (m.u8(a + 6) & 2) != 0 and (m.u32(a) & 4095) != 0 and f545c40(other, z) == 7:
				found = true
		if not found:
			return 1
		_l_target_begin(e, 152)
		return 0
	if _l_target_cancel():
		return 0
	f564e20()
	if f57a060(14680064) != 0 and f545c40(m.u32(10576292), m.u32(10576300) + m.u32(10576296)) == 7:
		return _l_target_accept(e)
	return 0


func f568660(e: int) -> int:
	var step: = m.u8(10575845)
	if step == 0 or step == 2:
		if step == 0:
			m.set_u8(e + 10, m.u8(e + 10) & 248)
		f5417e0(155 if step == 0 else 156)
		m.set_u8(10575845, step + 1)
		return 0
	if step != 1 and step != 3:
		return 1
	if _l_target_cancel():
		return 0
	f564e20()
	if f583e00(m.u16(e)) == 0 or m.u32(10576296) != 0:
		return 0
	var p: = m.u32(10576292)
	var z: = m.u32(10576300)
	if step == 1:
		if f543260(p, z) == 0:
			return 0
	elif (m.u32(DuelMem.zone(p & 1, z)) & 4095) != 0 or _l_target_location() == m.u16(e + 12):
		return 0
	invoke_original(5656176, [e, p, z])
	m.set_u8(10575845, step + 1)
	return 0


func f568990(e: int) -> int:
	return _l_two_targets(e, 240, 159, 160, false)


func f568bc0(e: int, option: int) -> int:
	if m.u8(10575845) == 0:
		m.set_u8(e + 10, m.u8(e + 10) & 248)
		if invoke_original(5591456, [e, option, 0]) == 0:
			return 1
	return _l_two_targets(e, 917518, 161, 162, true)

func _l_two_targets(e: int, mask: int, first: int, second: int, _checked: bool) -> int:
	var step: = m.u8(10575845)
	if step == 0 or step == 2:
		if step == 0:
			m.set_u8(e + 10, m.u8(e + 10) & 248)
		f5417e0(first if step == 0 else second)
		m.set_u8(10575845, step + 1)
		return 0
	if step == 1 or step == 3:
		if _l_target_cancel():
			return 0
		f564e20()
		if f57a060(mask) != 0 and (step == 1 or _l_target_location() != m.u16(e + 12)) and _l_target_accept(e) != 0:
			if step == 3:
				return 1
			m.set_u8(10575845, step + 1)
	return 0


func f568ac0(e: int) -> int:
	var step: = m.u8(10575845)
	if step == 0:
		f53e760(m.u8(e + 2) & 1, 9, 0, 0)
		m.set_u8(e + 10, m.u8(e + 10) & 248)
		m.set_u8(10575845, 1)
		return 0
	if step == 1:
		f5417e0(101)
		m.set_u8(10575845, 2)
		return 0
	if _l_target_cancel():
		return 0
	f564e20()
	if f57a060(14680288) != 0 and f54fc80(e, _l_target_location()) != 0 and _l_target_accept(e) != 0:
		invoke_original(5656128, [e, _l_target_location()])
		return 1
	return 0


func f570040(activate: int, chained: int, effect: int) -> int:
	var p: = m.u8(10564623) & 1
	var index: = m.u32(10564612) & 65535
	var step: = m.u8(10564621)
	if step == 0:
		m.set_u8(10564625, f543570(p))
		var prop: = f401a20(index)
		if ((prop >> 20) & 31) == 22 and ((prop >> 17) & 7) == 2:
			var old: = m.u16(DuelMem.zone(p, 10)) & 4095
			if old != 0:
				f54e250(p, 10, int(activate == 0))
				if f401a70(old) == 333 and (f401a70(index) != 333 or activate == 0):
					f54cbb0(0, 1423)
					f54cbb0(1, 1423)
			m.set_u8(10564625, 10)
		f56e0b0(p)
		var packed: = (((activate & 255) << 8) | (m.u8(10564624) << 4) | (m.u8(10564625) & 15)) & 511
		issue((m.u16(10564622) & 65281) << 7 | 197, f401a70(index), packed, 0)
	elif step != 1:
		var result: = 0
		if activate != 0:
			var z: = m.u8(10564625)
			var owner: = (m.u16(10564622) >> 8) & 1
			var entry: = m.u32(DuelMem.zone(owner, z))
			if (entry & 262144) != 0 and ((entry >> 12) & 1) != owner:
				f54ef00(p, f401ad0(1091))
				f54ef90(p, 2000)
			var code: int
			var extra: = 0
			if effect == 0:
				code = (((m.u16(10564622) & 65280) << 7) | (z & 31)) << 16 | index
			else:
				code = ((((m.u16(10564622) & 4294967043) << 8 | m.u16(effect + 2)) & 4294966272) | ((z & 31) << 1)) << 15 | index
				extra = m.u32(effect + 6)
			result = f53bac0(code, extra) if chained != 0 else f53baa0(code, extra)
		result = (result & 4294967040) | (m.u8(10564594) & 14)
		if (result & 255) > 2:
			var a: = DuelMem.pl(p) + 16
			m.set_u8(a, m.u8(a) | 2)
			result = a
		m.set_u8(10564616, m.u8(10564616) & 253)
		return result
	m.set_u8(10564621, step + 1)
	return 0


func _l_level(index: int) -> int:
	var kind: = (f401a20(index) >> 20) & 31
	if kind >= 21 and kind < 24:
		return 0
	if kind == 24:
		return 10
	return (f401a20(index) >> 25) & 15


func f56ac80(p: int, row: int) -> int:
	var a: = DuelMem.pl(p & 1)
	for i in m.u8(a + 2):
		if f401a70(m.u16(a + 1652 + i * 4) & 4095) == (m.u32(5941744 + row * 4) & 8191):
			return 1
	return 0


func f56ad10(p: int, excluded: int) -> int:
	var a: = DuelMem.pl(p & 1)
	var skipped: = false
	var total: = 0
	for i in m.u8(a + 2):
		var index: = m.u16(a + 1652 + i * 4) & 4095
		if skipped or index != (excluded & 65535):
			total += _l_level(index)
		if index == (excluded & 65535):
			skipped = true
	return total


func f56adf0(p: int) -> int:
	var total: = 0
	for z in 5:
		if f543390(p, z) != 0:
			total += _l_level(m.u16(DuelMem.zone(p & 1, z)) & 4095)
	return total


func f56aef0() -> int:
	return m.u8(10575841)


func f56ac20(index: int) -> int:
	var row: = 0
	var id: = f401a70(index)
	while (m.u32(5941744 + row * 4) & 67100672) != 0:
		if ((m.u32(5941744 + row * 4) >> 13) & 8191) == id:
			return row
		row += 1
	return -1


func f56ae90(list: int, last: int, required: int, limit: int) -> int:
	while last >= 0:
		var level: = _s32c(m.u32(list + last * 4))
		if level < required:
			if last != 0 and f56ae90(list, last - 1, required - level, mini(limit, level)) != 0:
				return 1
		elif level < required + limit:
			return 1
		last -= 1
	return 0


func f56af00(p: int, location: int, chosen: int) -> int:
	var required: = m.u8(10575841)
	var limit: = m.u8(10575842)
	var current: = 10575468 + m.u16(10575808) * 20
	var row: = f56ac20(m.u16(current))
	var ritual: = m.u32(5941744 + row * 4) & 8191
	var index: = 0
	if location == 0:
		index = m.u16(DuelMem.zone(p & 1, chosen)) & 4095
	elif location == 11:
		index = m.u16(DuelMem.pl(p & 1) + 1652 + chosen * 4) & 4095
		if f543360(m.u8(current + 2) & 1) < 0:
			return 0
		if f401a70(index) == ritual and f545060(p, ritual) < 2:
			return 0
	if ((f401a20(index) >> 20) & 31) > 20:
		return 0
	var level: = _l_level(index)
	if required <= level and level < limit + required:
		return 1
	limit = mini(limit, level)
	var levels: Array[int] = []
	var a: = DuelMem.pl(p & 1)
	for i in m.u8(a + 2):
		if location == 11 and chosen == i:
			continue
		var candidate: = m.u16(a + 1652 + i * 4) & 4095
		if f401a70(candidate) == ritual:
			ritual = -1
		else:
			levels.append(_l_level(candidate))
	for z in 5:
		if (location != 0 or chosen != z) and f543390(p, z) != 0:
			levels.append(_l_level(m.u16(DuelMem.zone(p & 1, z)) & 4095))
	var list: = m.local(maxi(4, levels.size() * 4))
	for i in levels.size():
		m.set_u32(list + i * 4, levels[i])
	return f56ae90(list, levels.size() - 1, required - level, limit)


func f56b490(e: int) -> int:
	var p: = m.u8(e + 2) & 1
	if f56e660(p) == 0:
		return 0
	var row: = 0
	while (m.u32(5941744 + row * 4) & 8191) != 0:
		var rule: = m.u32(5941744 + row * 4)
		if ((rule >> 13) & 8191) == f401a70(m.u16(e)):
			if f56ac80(p, row) == 0:
				return 0
			if f543360(p) < 0:
				for z in 5:
					if (m.u32(DuelMem.zone(p, z)) & 4095) != 0:
						m.set_u8(10575842, 255)
						m.set_u8(10575841, rule >> 26)
						if f56af00(p, 0, z) != 0:
							return 1
				return 0
			return int((rule >> 26) <= f56ad10(p, f401ad0(rule & 8191)) + f56adf0(p))
		row += 1
	return 0


func f56db20(p: int, z: int) -> int:
	var a: = DuelMem.zone(p & 1, z)
	if (m.u16(a + 6) & 4096) == 0 and (m.u8(a + 6) & 60) < 16:
		f54eed0(p, m.u16(a) & 4095, z)
		issue((32768 if p != 0 else 0) | 139, z, 1, 0)
		var target: = ((z & 255) << 8) | (p & 255)
		for owner in 2:
			for zone in 5:
				var other: = DuelMem.zone(owner, zone)
				if (m.u32(other) & 4095) != 0 and (m.u8(other + 6) & 2) != 0 and f545c40(owner, zone) == 2:
					var source: = (zone << 8) | owner
					if f543dd0(source, target) != 0:
						f54c860(p, target, source, 2)
	return 0




func f56a430() -> int:
	if (m.u8(10576018) & 64) == 0:
		return 0
	if f569c30() != 0:
		m.set_u8(10576018, m.u8(10576018) & 191)
	return 1



func f56a950() -> int:
	return int(f542f30(0, 751) != 0 or f542f30(1, 751) != 0 or f542f30(0, 1033) != 0 or f542f30(1, 1033) != 0)



func f56a9b0() -> int:
	return int(f542f30(0, 1154) != 0 or f542f30(1, 1154) != 0)




func f56a9e0() -> int:
	var changed: = 0
	m.set_u16(10564588, (m.u16(10564588) & ~ 64) | (f56a950() << 6))
	m.set_u16(10564588, (m.u16(10564588) & 65375) | ((f56a9b0() & 1) << 5))
	if f542f30(0, 1537) != 0 or f542f30(1, 1537) != 0:
		m.set_u32(10564588, m.u32(10564588) | 128)
	for p in 2:
		for z in range(5, 11):
			var a: = DuelMem.zone(p, z)
			var index: = m.u16(a) & 4095
			if index == 0 or (m.u8(a + 6) & 2) == 0:
				continue
			var prop: = f401a20(index)
			var kind: = (prop >> 20) & 31
			var flags: = m.u32(10564588)
			var suppressed: = (flags & (64 if kind == 21 else 32)) != 0
			var subtype: = ((prop >> 17) & 7) if kind >= 21 and kind <= 22 else 0
			match subtype:
				2: suppressed = suppressed or (flags & 512) != 0
				3: suppressed = suppressed or (flags & 384) != 0
				4:
					if kind == 21:
						suppressed = suppressed or (flags & 2048) != 0
					elif kind == 22:
						suppressed = suppressed or (flags & 1024) != 0
			var id: = f401a70(index)
			if id == 1539:
				suppressed = false
			if id == 1033 and f542f30(0, 751) == 0 and f542f30(1, 751) == 0:
				suppressed = false
			if (m.u16(10576256) & 256) == 0 or (m.u16(10564594) & 1) == 0:
				if suppressed != ((m.u8(a + 143) & 4) != 0):
					var value: = int(suppressed)
					issue((p << 15) | 177, z, value, value)
					changed = 1
	return changed




func f56e530() -> int:
	return 0


func f56e540(index: int) -> int:
	var id: = f401a70(index) & 65535
	var low: = 0
	var high: = 429
	var at: = 214
	var current: = m.u16(5946952)
	while true:
		if id == current:
			return at
		if low == high:
			return -1
		if current < id:
			low = at
		if id < current:
			high = at
		if (high + low) / 2 == at:
			low = high
		at = (high + low) / 2
		current = m.u16(5941816 + at * 24)
	return -1




func f56dde0(p: int) -> int:
	if f542f30(0, 328) <= 0 and f542f30(1, 328) <= 0:
		return 0
	var targets: Array[Vector2i] = []
	for owner in 2:
		for z in 5:
			var a: = DuelMem.zone(owner, z)
			if (m.u32(a) & 4095) != 0 and (m.u16(a + 6) & 3) == 2 and f545c40(owner, z) == 1:
				targets.append(Vector2i(owner, z))
	if not targets.is_empty():
		issue((32768 if p != 0 else 0) | 30, 328, 1, 0)
		for target in targets:
			f54e660(target.x, target.y, 0, 0)
	return int( not targets.is_empty())



func f56dc40(p: int) -> int:
	if f543a30(1, 82) + f543a30(0, 82) <= 0:
		return 0
	for owner in 2:
		for z in 5:
			var a: = DuelMem.zone(owner, z)
			var index: = m.u16(a) & 4095
			var flags: = m.u16(a + 6)
			if index != f401ad0(98) or (flags & 2) == 0:
				continue
			if (flags & 4096) != 0:
				f54eed0(owner, index, z)
				issue((owner << 15) | 148, z, 0, 0)
			if owner == p and (flags & 60) < 16:
				f54eed0(owner, index, z)
				issue((owner << 15) | 139, z, 1, 0)
	return 0



func f56e0b0(p: int) -> int:
	var count: = f542f30(1 - p, 1078) + f542f30(p, 1078)
	if count > 0:
		issue((32768 if p != 0 else 0) | 30, 1078, 1, 0)
		issue((32768 if p != 0 else 0) | 67, count * 500, 1, 0)
	return 0



func f56e1c0(p: int, z: int) -> int:
	if (f543010(0, 1124) > 0 or f543010(1, 1124) > 0) and f543cf0(p, z) > 0:
		issue((32768 if p != 0 else 0) | 30, 1124, 1, 0)
		f54e250(p, z, 1)
	return 0



func f56e280(p: int, amount: int) -> int:
	var count: = f542f30(p, 1142)
	if count * amount > 0:
		issue((32768 if p != 0 else 0) | 30, 1142, 0, 0)
		f53e830(1 - p, count * amount, 0, 1)
	return 0



func f56e460(p: int) -> int:
	var copies: = f542f30(p, 1533)
	if copies <= 0:
		return 0
	var other: = ( ~ p) & 1
	var count: = 0

	for i in m.u8(10557770 + other * 3412):
		if ctype(m.u16(10560696 + other * 3412 + i * 4) & 4095) < 21:
			count += 1
	if count > 0:
		issue((32768 if p != 0 else 0) | 30, 1533, 0, 0)
		f54ef90(1 - p, count * copies * 100)
	return 0



func f56e600(p: int) -> int:
	if (m.u8(10557771 + (p & 1) * 3412) & 8) != 0:
		return 0
	return int(f542f30(p, 1426) == 0 and f542f30(0, 1526) == 0 and f542f30(1, 1526) == 0)



func f569500(p: int, index: int, kind: int) -> int:
	if p != 0:
		return 1
	var id: = f401a70(index)
	match kind:
		1: return int((m.u8(10564594) & 1) != 0 and ctype(index) == 21)
		3: return m.u8(10564594) & 1
		5, 6: return int(id in [969, 680, 681, 1002, 1425])
		7: return int(id in [969, 1002, 1425])
		8: return int(id == 1325)
		13: return int(id in [1140, 1179, 1304])
		14: return int(id in [1140, 1304, 1535])
		15: return int(id in [1140, 1304])
		16, 17: return 1
		19: return int(id in [950, 1301])
		20: return int(id == 1134)
		21: return int(id == 1135)
		25: return int(id == 1136)
		26: return int(id == 1141)
		27: return int(id == 1149)
		29: return int(id == 1142)
		30: return int(id == 1301)
	return 0



func f5691b0(entry: int, p: int, z: int) -> int:
	var a: = DuelMem.zone(p & 1, z)
	var flags: = m.u8(a + 6)
	var index: = m.u16(a) & 4095
	if index == 0 or ctype(index) < 21:
		return 0
	if f401a70(index) not in [1428, 1017, 1324, 1532] and (flags & 2) != 0:
		return 0
	if p == 0:
		f4437a0(4)
	var flags2: = m.u16(a + 142)
	if (flags2 & 512) == 0 or (flags2 & 1024) != 0:
		return 0
	if ctype(index) == 21 and (f542f30(0, 751) != 0 or f542f30(1, 751) != 0):
		return 0
	if (m.u16(10564594) & 1) != p and f551990(index) <= 1:
		return 0
	if f551990(index) < 2:
		var phase: = (m.u16(10564594) >> 1) & 7
		if phase not in [2, 4] or (m.u16(10564594) & 1) != p:
			return 0
	m.set_u16(entry, index)
	m.set_u16(entry + 2, ((z & 63) << 4) | (m.u16(entry + 2) & 64526) | (p & 1))
	var kind: = ctype(index)
	if kind >= 21 and kind <= 22 and (m.u8(10557771 + (p & 1) * 3412) & 192) != 0:
		return 0
	return f551a40(entry, 0, 0)



func f569370(entry: int, p: int, hand: int) -> int:
	var index: = m.u16(10559416 + (p & 1) * 3412 + hand * 4) & 4095
	if f5435a0(p, index) == 0 or ctype(index) != 22 or (m.u16(10564594) & 1) != p:
		return 0
	m.set_u16(entry, index)
	m.set_u16(entry + 2, (m.u16(entry + 2) & 64702) | (p & 1) | 176)
	if (m.u8(10557771 + (p & 1) * 3412) & 192) != 0:
		return 0
	return f551a40(entry, 0, 1)



func f5697e0(p: int) -> int:
	for z in range(5, 10):
		var index: = m.u16(DuelMem.zone(p & 1, z)) & 4095
		if index != 0:
			var speed: = f551990(index)
			var valid: = f5691b0(10576042, p, z)
			if speed > 1 and valid != 0 and f569500(p, index, m.u16(10576044) >> 10) != 0:
				return 1
	if (m.u16(10564594) & 1) == p:
		for hand in m.u8(10557766 + (p & 1) * 3412):
			var index: = m.u16(10559416 + (p & 1) * 3412 + hand * 4) & 4095
			if index != 0:
				var speed: = f551990(index)
				var valid: = f569370(10576042, p, hand)
				if speed > 1 and valid != 0 and f569500(p, index, m.u16(10576044) >> 10) != 0:
					return 1
	return 0



func f569440(entry: int, p: int, loc: int, index: int) -> int:
	if loc == 5:
		return 8 if f5691b0(entry, p, index + 5) != 0 else 0
	if loc == 11:
		var card: = m.u16(10559416 + (p & 1) * 3412 + index * 4) & 4095
		var speed: = f551990(card)
		if speed > 0:
			f4437a0(4)
			if speed > 1:
				return 8 if f569370(entry, p, index) != 0 else 0
		return speed & 4294901760
	return loc & 4294901760



func f569c30() -> int:
	var state: = m.u8(10576017)
	if state == 0:
		m.set_u16(10576018, m.u16(10576018) & 65407)
		m.set_u16(10576042, 0)
		var p: = (m.u8(10576018) >> 4) & 1
		m.set_u16(10576044, (m.u16(10576044) & 1022) | p | (m.u16(10576010) << 10))
		m.set_u32(10576048, m.u32(10576012))
		if f5697e0(p) == 0:
			m.set_u8(10576017, 240)
			return 0
		m.set_u8(10576017, 1)
		state = 1
	if state == 1:
		if (m.u16(10576018) & 16) != 0:
			m.set_u8(10576017, 100 if (m.u16(10576256) & 256) != 0 else 200)
			return 0

		f569940(10576042, m.local(256))
		present("response_question", {"effect": 10576042, "context": m.u16(10576044) >> 10})
		dialog_format(int(_response_text["msg"]), _response_text["subs"])
		f540d60(1, 0)
		m.set_u8(10576017, 2)
		return 0
	if state == 2:
		if m.u16(10576248) == 0:
			m.set_u8(10576017, 240)
		else:


			m.set_u8(10564616, m.u8(10564616) & 252)
			m.set_u8(10576017, 10)
		return 0
	if state == 10:



		f57a060(14 if (m.u16(10564594) & 1) != 0 else 15)
		if f5407e0() != 0 and (m.u32(10556584) & 2) == 0:
			var p: = m.u32(10576292)
			var loc: = m.u32(10576296)
			var index: = m.u32(10576300)
			if f53a160() != 0 or (m.u32(10564616) & 1) == 0:
				var hovered: = f5407b0()
				m.set_u8(10564620, 0)
				f540bb0()
				if loc in [0, 5, 10, 11]:
					if hovered != 0:
						var mask: = f569440(10576042, p, loc, index)
						m.set_u16(10564618, mask)
						m.set_u8(10564616, (m.u8(10564616) & ~ 1) | int(mask != 0))
				elif loc in [12, 13, 14, 15]:
					f571330(p, loc)
			f53a130()
			if (m.u32(10564616) & 1) == 0:
				m.set_u8(10564620, 0)
				f540bb0()
			else:
				f53a1a0()
			if (m.u32(10564616) & 2) != 0:
				m.set_u8(10576017, 11)
			return 0
		m.set_u8(10564616, m.u8(10564616) & 254)
		m.set_u8(10564620, 0)
		f540bb0()
		if (m.u32(10556584) & 258) != 0:
			m.set_u8(10576017, 1)
		return 0
	if state == 11:
		var selected: = m.u16(10564622)
		var loc: = selected >> 9
		if loc == 5:
			m.set_u32(10564616, m.u32(10564616) & 4294967293)
			var p: = (selected >> 8) & 1
			var z: = m.u8(10564624) + loc
			if (m.u8(DuelMem.zone(p, z) + 6) & 2) == 0:
				issue(((selected & 65281) << 7) | 145, z, 0, 0)
			var code: = ((z & 31) << 16) | (((((selected & 4294967043) << 8) | m.u16(10576044)) & 4294966336 | 64) << 15) | m.u16(10564612)
			f53baa0(code & 4294967295, m.u32(10576048))
		elif loc == 11:
			f570040(1, 0, 10576042)
			if (m.u32(10564616) & 2) != 0:
				return 0
		m.set_u16(10576018, (m.u16(10576018) & 65471) | 128)
		return 1
	if state == 100:
		f53ea40(61521, 10576042, 20)
		m.set_u16(10576018, m.u16(10576018) & 65407)
		m.set_u8(10576017, 101)
		m.set_u32(10574404, m.u32(10574404) & 4294901759)
		return 0
	if state == 101:
		if ((m.u32(10574404) >> 16) & 1) == 0:
			return 0
		if m.s8(10576018) >= 0:
			m.set_u8(10576017, 240)
			return 0
		m.set_u16(10576018, m.u16(10576018) & 65471)
		return 1
	if state == 200:
		var p: = (m.u8(10576018) >> 4) & 1
		for z in range(5, 10):
			var index: = m.u16(DuelMem.zone(p, z)) & 4095
			if index != 0:
				var speed: = f551990(index)
				var valid: = f5691b0(10576042, p, z)
				if speed > 1 and valid != 0 and f57f090(10576042) != 0:
					m.set_u16(10576018, (m.u16(10576018) & ~ 15) | (z & 15))
					m.set_u8(10576017, 201)
					return 0
		m.set_u8(10576017, 240)
		return 0
	if state == 201:
		var flags: = m.u16(10576018)
		var p: = (flags >> 4) & 1
		var z: = flags & 15
		if (m.u8(DuelMem.zone(p, z) + 6) & 2) == 0:
			issue(((flags & 65520) << 11) | 145, z, 0, 0)
			flags = m.u16(10576018)
		var code: = ((((flags & 4294967280) << 12) | (m.u16(10576044) & 64576) | (((flags & 15) | 32) << 1)) << 15) | (m.u32(DuelMem.zone((flags >> 4) & 1, flags & 15)) & 4095)
		f53baa0(code & 4294967295, m.u32(10576048))
		m.set_u16(10576018, (m.u16(10576018) & 65471) | 128)
		return 1
	if state == 240:
		var flags: = m.u8(10576018)
		flags ^= (((((flags >> 4) & 1) * -16) - 1) ^ flags) & 16
		m.set_u8(10576018, flags)
		if (((flags >> 1) ^ flags) & 16) == 0:
			return 1
		m.set_u8(10576017, 0)
		return 0
	m.set_u16(10576018, m.u16(10576018) & 65471)
	return 1



func f56dd40(p: int) -> int:
	var own: = f543a30(p, 165)
	var other: = f543a30(1 - p, 165)
	if own > 0:
		issue((32768 if p != 0 else 0) | 30, 165, 0, 0)
		f54f0d0(p, own * 500)
	if other > 0:
		issue((32768 if p == 0 else 0) | 30, 165, 0, 0)
		f54f0d0(1 - p, other * 500)
	return 0



func f56dfd0() -> int:
	for p in 2:
		for z in range(5, 10):
			var a: = DuelMem.zone(p, z)
			var index: = m.u16(a) & 4095
			if index != 0 and (m.u8(a + 6) & 2) != 0 and ctype(index) == 21:
				issue((p << 15) | 177, z, 1, 0)
	return 0



func f56e050(p: int, amount: int) -> int:
	var count: = f542f30(p, 1038)
	if count * amount > 0:
		issue((32768 if p != 0 else 0) | 30, 1038, 0, 0)
		f54ef90(1 - p, count * amount * 500)
	return 0



func f56e120() -> int:
	if f543010(0, 1124) <= 0 and f543010(1, 1124) <= 0:
		return 0
	var found: = false
	for p in 2:
		for z in 5:
			if f543cf0(p, z) != 0:
				found = true
	if found:
		issue(30, 1124, 1, 0)
		for p in 2:
			for z in 5:
				if f543cf0(p, z) != 0:
					f54e250(p, z, 1)
	return 0



func f56e230(p: int) -> int:
	var count: = f542f30(p, 1141)
	if count > 0:
		issue((32768 if p != 0 else 0) | 30, 1141, 0, 0)
		f54f470(p, count * 2)
	return 0



func f56e350(p: int, index: int, mode: int) -> int:
	issue((32768 if p != 0 else 0) | (217 if mode != 0 else 216), index, int(mode != 0), 0)
	return 0



func f56e3b0(p: int, owner: int, z: int) -> int:
	var index: = m.u16(DuelMem.zone(owner & 1, z)) & 4095
	if f401a70(index) == 1514 and p != owner and f543010(0, 1107) < 1 and f543010(1, 1107) < 1 and z < 5:
		f54eed0(owner, index, z)
		issue((32768 if owner != 0 else 0) | 76, 1, 0, 0)
	return 0



func f56e660(p: int) -> int:
	if (m.u8(DuelMem.pl(p & 1) + 7) & 16) != 0:
		return 0
	if f542f30(p, 1426) != 0:
		return 0
	for card in [1510, 1526]:
		if f542f30(0, card) != 0 or f542f30(1, card) != 0:
			return 0
	return 1



func f56def0(p: int) -> int:
	match m.u8(10564606):
		0:
			if f544a00(p, 474) == 0:
				return 1
			if p == 0:

				dialog_format(208, [{"card": f401ad0(474)}])
				f540d60(1, 0)
			else:
				m.set_u16(10576248, 1)
			m.set_u8(10564606, 1)
			return 0
		1:
			if m.u16(10576248) != 0:
				f54eed0(p, f401ad0(474), 14)
				f54da50(p, 474)
			m.set_u8(10564606, 2)
			return 0
	return 1



func f56ffe0() -> int:
	var p: = m.u8(10564623) & 1
	var z: = m.u32(10564624) & 255
	f57cad0(p, z)
	m.set_u8(DuelMem.zone(p, z) + 7, m.u8(DuelMem.zone(p, z) + 7) | 2)
	m.set_u8(10564616, m.u8(10564616) & 253)
	return DuelMem.zone(p, z) + 6



func _l_summon_done(mode: int, special: bool, zone: int, tributes: int) -> void :
	var p: = m.u8(10564623) & 1
	var hand: = m.u32(10564624) & 255
	if special: f57cd30(p, hand, zone, tributes, mode)
	else: f57c800(p, hand, zone, tributes, mode)
	_l_action_end()


func _l_action_end() -> void :
	m.set_u32(10564616, m.u32(10564616) & 4294967293)



func _l_summon_step(delta: = 1) -> void :
	m.set_u8(10564621, m.u8(10564621) + delta)



func _l_tribute_pick() -> bool:
	return f57a060(240) != 0 and f544210(m.u32(10576292), m.u32(10576300)) != 0 and f579890() != 0



func _l_tribute_question(msg_addr: int, state: int) -> void :
	f5417e0(m.u32(msg_addr))
	f540d60(1, 0)
	m.set_u16(10564614, 0)
	m.set_u8(10564621, state)




func _l_field_material() -> bool:
	return (m.u8(DuelMem.pl(m.u32(10576292) & 1) + 19) & 2) != 0







func f56e6e0(mode: int, alternate: int) -> int:
	var p: = m.u8(10564623) & 1
	var hand: = m.u32(10564624) & 255
	var index: = m.u16(10564612)
	var cancel: = (m.u32(10556584) & 258) != 0
	var cur_p: = m.u32(10576292)
	var cur_loc: = m.u32(10576296)
	var cur_i: = m.u32(10576300)
	var state: = m.u8(10564621)
	match state:
		0:
			var id: = f401a70(index)
			var special: = {1257: 80, 373: 30, 845: 40, 1514: 50, 1515: 60, 
				1516: 70, 1517: 70, 1518: 70, 1519: 70}
			if special.has(id):
				m.set_u16(10564614, 0)
				m.set_u8(10564622, 0)
				m.set_u8(10564621, int(special[id]))
				return 0
			if id in [55, 56, 66]:

				dialog_format(209, [{"card": index}, {"card": f401ad0(277)}])
				m.set_u8(10564621, 20)
				return 0
			if id == 1250:
				var owner: = (m.u16(10564622) & 256) >> 8
				if m.u8(10557766 + owner * PS) == 1:

					f57c800(p, hand, f543360(owner), 0, 1)
					_l_action_end()
					return 0
				_l_tribute_question(5952140, 1)
				return 0
			if id == 1350 and ((m.u32(10564616) >> 2) & 15) in [10, 11]:
				_l_summon_done(mode, true, f543360(p), 0)
				return 0

			var level: = f4457d0(m.u32(10564612))
			if level <= 4:
				_l_summon_done(mode, alternate != 0, f543360(p), 0)
				if f401a70(index) == 1520 and ((m.u32(10564616) >> 2) & 15) in [10, 11]:
					var other: = 1 - p
					if f56ba50(other, 1095, 0) != 0 and f543330(other) > 0 and f56e660(other) != 0:
						f53baa0(((((m.u32(10564622) & 4294967068) << 7) | ((m.u32(10564624) >> 8) & 31) | 3648) << 16) | index, 0)
						_l_action_end()
				return 0
			if level <= 6:
				_l_tribute_question(5952136, 10)
				return 0
			_l_tribute_question(5952140, 1)
			return 0
		1, 2, 3:
			if state == 1:
				if m.u16(10576248) == 0:
					_l_action_end()
					return 0
				state = 2
			if state == 2:
				state = 3
			m.set_u8(10564621, state)
			if cancel:
				f464d20()
				_l_tribute_question(5952140, 1)
				return 0
			if _l_tribute_pick():
				m.set_u16(10564614, ((cur_p & 255) << 8) | (cur_i & 255))
				f465720(cur_p, cur_loc + cur_i)
				_l_summon_step()
			return 0
		4, 5:
			m.set_u8(10564621, 5)
			if cancel:
				f464d20()
				_l_tribute_question(5952140, 1)
				return 0
			if f57a060(240) == 0:
				return 0
			var first: = m.u16(10564614)
			if first == (((cur_p & 255) << 8) | (cur_i & 255)):
				return 0
			if f544210(cur_p, cur_i) == 0 or f579890() == 0:
				return 0
			f465720(cur_p, cur_loc + cur_i)
			_l_summon_step()

			var hi: = (((cur_p << 4) & 255) | (cur_i & 15)) & 255
			var lo: = ((((first >> 8) << 4) & 255) | (first & 15)) & 255
			m.set_u16(10564614, (hi << 8) | lo)
			return 0
		6:
			var tributes: = m.u16(10564614)
			_l_summon_done(mode, alternate != 0, tributes & 7, tributes | 32896)
			return 0
		10, 11:
			if state == 10:
				if m.u16(10576248) == 0:
					_l_action_end()
					return 0
				m.set_u8(10564621, 11)
			if cancel:
				_l_tribute_question(5952136, 10)
				return 0
			if _l_tribute_pick():
				f465720(cur_p, cur_loc + cur_i)
				m.set_u16(10564614, (((cur_p << 4) & 255) | (cur_i & 15)) & 255)
				_l_summon_step()
			return 0
		12:

			var tribute: = m.u16(10564614)
			_l_summon_done(mode, false, tribute & 7, tribute | 128)
			return 0
		20:
			if cancel:
				_l_action_end()
				return 0
			if f57a060(240) == 0:
				return 0
			var effect: = m.local(20)
			m.clear(effect, 20)
			m.set_u16(effect, index)
			m.set_u32(effect + 2, (m.u32(10564622) >> 8) & 4294901761)
			if f54fa60(effect, ((cur_i & 255) << 8) | (cur_p & 255)) != 0 and f579890() != 0:
				f57cd30(p, hand, cur_i, cur_i | 128, mode)
				_l_action_end()
			return 0
		30:
			dialog_format(210, [{"card": f401ad0((m.u8(10564622) & 15) + 370)}])
			_l_summon_step()
			return 0
		31:
			if f57a060(224) == 0:
				return 0
			var owner: = cur_p & 1
			var a: = DuelMem.zone(owner, cur_i)
			var required: = (m.u8(10564622) & 15) + 370
			if (m.u16(a) & 4095) == 0 or (m.u8(a + 6) & 2) == 0 or f401a70(m.u16(a) & 4095) != required or f579890() == 0:
				return 0
			f465720(cur_p, cur_i)
			var old_e: = m.u16(10564622)
			var n: = old_e & 15
			var desc: = m.u32(10574816)
			if n == 0: desc = ((((owner << 12) | (cur_i & 7) | 512) << 16) | (desc & 4026073087)) & 4294967295
			elif n == 1: desc = ((((owner << 10) | (cur_i & 7) | 128) << 19) | (desc & 3754426367)) & 4294967295
			elif n == 2: desc = ((((owner << 8) | (cur_i & 7) | 32) << 22) | (desc & 3191865343)) & 4294967295
			m.set_u32(10574816, desc)
			m.set_u8(10564622, (m.u8(10564622) & 240) | ((n + 1) & 15))
			if ((n + 1) & 15) > 2:
				var b: = (desc >> 24) & 255
				var hi: = ((((b >> 5) & 1) + 8) * 16 + ((desc >> 19) & 7)) & 255
				var lo: = ((((b >> 4) & 1) + 8) * 16 + ((desc >> 16) & 7)) & 255
				var packed: = ((hi << 8) | lo) | (((desc >> 10) & 1048576) + 8388608 + ((desc >> 6) & 458752))
				f57cd30((old_e >> 8) & 1, hand, cur_i, packed, mode)
				_l_action_end()
				return 0
			_l_summon_step(-1)
			return 0
		40:
			var required: int = [737, 756, 800][m.u8(10564622) & 15]
			var e: = m.u16(10564622) & 65295
			if f542f30(0, 1418) == 0 and f542f30(1, 1418) == 0 and f543010(0, required) > 0:
				e |= 32
			if f545060(0, required) != 0 and ((e & 15) < 2 or f543330(0) > 0):
				e |= 16
			m.set_u16(10564622, e)
			if (e & 240) == 0:
				_l_action_end()
				return 0
			var msg: = 211 if (e & 48) == 48 else (212 if (e & 16) != 0 else 213)
			dialog_format(msg, [{"card": f401ad0(required)}])
			_l_summon_step()
			return 0
		41:
			var required: int = [737, 756, 800][m.u8(10564622) & 15]
			var mask: = 1 if (m.u8(10564622) & 16) != 0 else 0
			if (m.u8(10564622) & 32) != 0:
				mask |= 224
			if f57a060(mask) == 0:
				return 0
			var card: = f5407b0()
			if (card & 65535) == 0 or f401a70(card) != required or f579890() == 0:
				return 0
			if cur_loc == 0:
				f54ea40(cur_p, cur_i)
			elif cur_loc == 11:
				if cur_i < hand:
					m.set_u8(10564624, hand - 1)
				f54e680(cur_p, cur_i, 0, 1)
			var n: = ((m.u8(10564622) & 15) + 1) & 15
			m.set_u8(10564622, (m.u8(10564622) & 240) | n)
			_l_summon_step(-1 if n < 3 else 1)
			return 0
		42, 73:
			_l_summon_done(mode, true, f543360(p), 0)
			return 0
		50:
			dialog_format(214 if _l_field_material() else 215, [{"msg": 503}, {"d": 3}])
			_l_summon_step()
			return 0
		60:
			dialog_format(214 if _l_field_material() else 215, [{"msg": 531}, {"d": 2}])
			_l_summon_step()
			return 0
		53:
			dialog_format(44, [{"d": 2}])
			_l_summon_step()
			return 0
		56, 63:
			dialog_format(44, [{"d": 1}])
			_l_summon_step()
			return 0
		70:
			var kind: int = {1516: 534, 1517: 533, 1518: 535, 1519: 536}.get(f401a70(index), -1)
			if kind >= 0:
				dialog_format(216 if _l_field_material() else 217, [{"msg": kind}])
			else:

				f5417e0(0)
			_l_summon_step()
			return 0
		51, 54, 57, 61, 64, 71:
			if not _l_field_material():
				f407580(cur_p, -1, f401a70(index), 0)
				_l_summon_step()
				return 0
			if f57a060(240) == 0:
				return 0
			var ok: = false
			if state in [51, 54, 57]:
				ok = f545c40(cur_p, cur_i) == 3
			elif state in [61, 64]:
				ok = f545e70(cur_p, cur_i) == 1
			else:
				ok = f545e70(cur_p, cur_i) == int({1516: 4, 1517: 3, 1518: 5, 1519: 6}.get(f401a70(index), 0))
			if ok and f579890() != 0:
				f54e340(cur_p, cur_i, 0)
				_l_summon_step()
			return 0
		52, 55, 72, 62:

			if not _l_field_material():
				f54dba0(cur_p, f4073b0())
			_l_summon_step()
			return 0
		58, 65:
			if not _l_field_material():
				f54dba0(cur_p, f4073b0())
			m.set_u8(10564621, 73)
			return 0
		80:
			var first: = f5430d0(p, 1410)
			var second: = f5430d0(p, 1412)
			if first != 0:
				if second == 0:
					dialog_format(219, [{"card": f401ad0(1410)}])
				else:
					dialog_format(218, [{"card": f401ad0(1410)}, {"card": f401ad0(1412)}])
				_l_summon_step()
				return 0
			if second != 0:
				dialog_format(219, [{"card": f401ad0(1412)}])
				_l_summon_step()
				return 0
			_l_action_end()
			return 0
		81:
			if cancel:
				m.set_u8(10564621, 80)
				f464d20()
				return 0
			if f57a060(240) == 0 or f544210(cur_p, cur_i) == 0:
				return 0

			var entry: = m.u16(DuelMem.zone(cur_loc & 1, cur_i)) & 4095
			if f401a70(entry) not in [1410, 1412] or f579890() == 0:
				return 0
			m.set_u16(10564614, cur_i & 65535)
			f465720(cur_p, cur_loc + cur_i)
			_l_summon_step()
			return 0
		82:
			f5417e0(m.u32(5952148))
			_l_summon_step()
			return 0
		83:
			if cancel:
				m.set_u8(10564621, 80)
				f464d20()
				return 0
			if f57a060(240) == 0 or m.u8(10564614) == (cur_i & 255) or f544210(cur_p, cur_i) == 0 or f579890() == 0:
				return 0
			f465720(cur_p, cur_loc + cur_i)
			m.set_u16(10564614, ((cur_i & 255) << 8) | m.u8(10564614))
			_l_summon_step()
			return 0
		84:
			f54ea40(p, m.u8(10564614))
			f54ea40(p, m.u8(10564615))
			_l_summon_done(mode, true, m.u8(10564614) & 7, 0)
			return 0
	_l_action_end()
	return 0

func _l_remote_advance() -> void :
	var flags: = m.u16(10576018)
	m.set_u16(10576018, (((flags & 65024) + 512) ^ (flags & 511)) & 65535)





func f56a460() -> int:
	var responding: = (m.u8(10576020) & 1) != 0
	match m.u16(10576018) >> 9:
		0:
			if not responding:
				f569940(10576062, m.local(256))
				dialog_format(int(_response_text["msg"]), _response_text["subs"])
			else:
				var template: = 7 if ((f401a20(m.u16(10576082)) >> 20) & 31) < 21 else 8
				dialog_format(template, [{"card": m.u16(10576082)}])
			f540d60(1, 0)
		1:
			if m.u16(10576248) != 0:
				m.set_u8(10564616, m.u8(10564616) & 252)
				_l_remote_advance()
				return 0
			f53ed60(61525, 0, 0, 0)
			return 1
		2:
			f57a060(238)
			if f5407e0() == 0:
				m.set_u32(10564616, m.u32(10564616) & 65534)
				m.set_u8(10564620, 0)
				f540bb0()

				if (m.u32(10556584) & 258) != 0:
					m.set_u16(10576018, m.u16(10576018) & 511)
				return 0
			var p: = m.u32(10576292)
			var loc: = m.u32(10576296)
			var n: = m.u32(10576300)
			if f53a160() != 0 or (m.u32(10564616) & 1) == 0:
				var hovered: = f5407b0()
				m.set_u8(10564620, 0)
				f540bb0()
				match loc:
					0, 5:
						if p == 0 and hovered != 0:
							m.set_u8(10564620, 0)
							var mask: = f53bc40(10576082, 0, loc, n) if responding else f569440(10576062, 0, loc, n)
							m.set_u16(10564618, mask)
							m.set_u8(10564616, (m.u8(10564616) & ~ 1) | int(mask != 0))
					12, 13, 14, 15:
						f571330(p, loc)
				if (m.u32(10564616) & 1) == 0:
					m.set_u8(10564620, 0)
					f540bb0()
					if (m.u32(10564616) & 2) != 0:
						_l_remote_advance()
					return 0
			f53a1a0()
			if (m.u32(10564616) & 2) != 0:
				_l_remote_advance()
			return 0
		3:
			m.set_u32(10564616, m.u32(10564616) & 65533)
			if responding: issue(7, 0, 0, 0)
			var packed: = m.u16(10564622)
			var owner: = (packed >> 8) & 1
			var z: = m.u8(10564624) + (packed >> 9)
			if (m.u8(DuelMem.zone(owner, z) + 6) & 2) == 0: issue((((packed & 65281) << 7) | 145) & 65535, z, 0, 0)
			var desc: = m.u16(10576064)
			desc ^= (((m.u8(10564624) << 4) + (packed >> 5)) ^ desc) & 1008
			m.set_u16(10576064, desc & 65534)
			m.set_u16(10576062, m.u16(DuelMem.zone(m.u8(10564623) & 1, (desc & 1008) >> 4)) & 4095)
			var entry: = f56e540(m.u16(10576062))
			m.set_u32(10576000, 0 if entry == -1 else effect_column(entry, 16))
			m.set_u32(10576004, 0 if entry == -1 else effect_column(entry, 20))
			m.set_u8(10575844, 0)
			m.set_u8(10575845, 0)
		4, 5:
			var handler: = m.u32(10576000 if (m.u16(10576018) >> 9) == 4 else 10576004)
			if handler != 0:
				if invoke_original(handler, [10576062, 10576082]) == 0:
					return 0
				_l_remote_advance()
				return 0
		_:
			f53ea40(61526 if responding else 61523, 10576062, 20)
			return 1
	_l_remote_advance()
	return 0



func f570350(action: int) -> int:
	var p: = m.u8(10564623) & 1
	var z: = m.u32(10564624) & 255
	if action > 4 and action < 7:
		f54d420(p, z, 0, 0, 1)
	m.set_u8(DuelMem.zone(p, z) + 7, m.u8(DuelMem.zone(p, z) + 7) | 2)
	m.set_u8(10564616, m.u8(10564616) & 253)
	return DuelMem.zone(p, z) + 6
