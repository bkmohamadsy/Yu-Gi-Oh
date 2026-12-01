class_name DuelPortK
extends DuelPortJ


func _k_player(e: int) -> int:
	return m.u8(e + 2) & 1

func _k_origin(e: int) -> int:
	var v: = m.u16(e + 2)
	return (((v >> 4) & 63) << 8) | (v & 1)

func _k_opcode(e: int, opcode: int) -> int:
	return (m.u16(e + 2) << 15) | opcode

func _k_zone(p: int, z: int) -> int:
	return 10557788 + (p & 1) * 3412 + z * 148

func _k_selected_command(e: int, opcode: int, p: int) -> void :
	var entry: = f4073b0()
	issue((32768 if p != 0 else 0) | opcode, m.u16(entry), m.u16(entry + 2), 0)


func f5620d0(e: int) -> int:
	if not (m.u32(_k_zone(m.u8(e + 12), m.u8(e + 13))) & 4095):
		m.set_u8(e + 4, m.u8(e + 4) | 8)
		return 0
	if (m.u8(e + 10) & 7) == 2:
		issue(_k_opcode(e, 136), (m.u16(e + 2) >> 4) & 63, m.u16(e + 14), 0)
		f54e730(_k_player(e), _k_origin(e), m.u16(e + 16))
	return 0


func f562170(e: int) -> int:
	if m.u8(e + 4) & 4:
		return 0
	var state: = m.u8(10575840)
	if state == 128:
		m.set_u8(10575841, 1 - _k_player(e))
		m.set_u8(10575840, state - 1)
	elif state != 127:
		return _k_finish_49(e)
	var p: = m.u8(10575841)
	for z in range(5):
		if f551100(e, (z << 8) | p):
			f555570(p, z)
			f56e3b0(_k_player(e), p, z)
			return 127
	p = 1 - p
	m.set_u8(10575841, p)
	return 127 if p == _k_player(e) else _k_finish_49(e)

func _k_finish_49(e: int) -> int:
	var p: = _k_player(e)
	issue(_k_opcode(e, 73), (m.u16(10557770 + p * 3412) >> 11) & 1, 1, 0)
	issue((32768 if p == 0 else 0) | 73, (m.u16(10557770 + (1 - p) * 3412) >> 11) & 1, 1, 0)
	return 0


func f5622b0(e: int) -> int:
	if m.u8(e + 4) & 4:
		return 0
	var p: = _k_player(e)
	match m.u8(10575840):
		124:
			_k_selected_command(e, 212, 1 - p)
			m.set_u8(10575841, m.u8(10575841) - 1)
			return 127
		125:
			f407580(p, -1, f401a70(m.u16(e)), 0)
			return 124
		126:

			if m.u16(10576248) == 0:
				return 0
			f5417e0(81)
			return 125
		127:
			if m.u8(10575841) == 0:
				return 0
		128:
			m.set_u16(10575840, 639)
		_:
			return 0
	if f56ba50(p, 1511, 0):
		f5417e0(79 + int(m.u8(10575841) != 2))
		f540d60(1, 0)
		return 126
	return 0


func f562400(e: int) -> int:
	if m.u8(e + 4) & 4:
		return 0
	var p: = _k_player(e)
	match m.u8(10575840):
		122:
			f54c860(p, m.u16(e), (((m.u32(10574816) >> 1) & 31) << 8) | p, 3)
			return 120
		123:
			f57cc50(p, f4073b0(), 1, 0, 12, 0)
			return 122
		124:
			_k_selected_command(e, 220, p)
			return 123
		125:
			f407580(p, -1, f401a70(m.u16(e)), 0)
			return 124
		126:
			f5417e0(26)
			return 125
		127:
			if f57a060(240):
				var z: = m.u32(10576300)
				if z != ((m.u16(e + 2) >> 4) & 63) and f543390(p, z) != 0 and f579890():
					f54ea40(p, z)
					return 126
			return 127
		128:
			if p == 0 and f56ba50(p, 1512, 0) != 0 and f543400(p, (m.u16(e + 2) >> 4) & 63) != 0:
				f5417e0(82)
				return 127
	return 0


func f5625d0(e: int) -> int:
	if m.u8(e + 4) & 4:
		return 0
	var p: = _k_player(e)
	var state: = m.u8(10575840)
	match state:
		120:
			if m.u8(10575842):
				f54c860(p, m.u16(e), _k_origin(e), (m.u8(10575842) << 8) | 11)
			issue(_k_opcode(e, 148), (m.u16(e + 2) >> 4) & 63, 0, 0)
			return 0
		124:
			var entry: = f4073b0()
			issue((m.u32(entry) >> 12 << 15) | 212, m.u16(entry), m.u16(entry + 2), 0)
			m.set_u8(10575841, m.u8(10575841) - 1)
			m.set_u8(10575842, m.u8(10575842) + 1)
			return 127 if m.u8(10575841) != 0 else 120
		125:
			f407580(p, -1, f401a70(m.u16(e)), 0)
			return 124
		126:

			if m.u16(10576248) != 0:

				f5417e0(37)
				return 125
		128:
			m.set_u8(10575840, 127)
			m.set_u8(10575841, 3)
			m.set_u8(10575842, 0)
		127:
			pass
		_:
			issue(_k_opcode(e, 148), (m.u16(e + 2) >> 4) & 63, 0, 0)
			return 0
	if state != 126 and f56ba50(p, f401a70(m.u16(e)), 0) > 0:
		f5417e0(85 if m.u8(10575842) == 0 else 38)
		f540d60(1, 0)
		return 126
	return 120


func f5627b0(e: int) -> int:
	var p: = _k_player(e)
	if f544a00(p, 1514) != 0 and f543570(p) != -1 and f543360(p) != -1 and (m.u8(e + 10) & 7) == 1:
		var q: = m.u8(e + 12)
		var target: = m.u8(e + 13)
		var a: = _k_zone(q, target)
		if q != p and (m.u32(a) & 4095) and (m.u8(a + 6) & 2):
			var z: = f543570(p)
			f544950(p, m.u16(e), 10576204)
			issue(_k_opcode(e, 211), m.u16(10576204), m.u16(10576206), 0)
			issue(_k_opcode(e, 119), (z & 255) | 256, m.u16(10576204), m.u16(10576206))
			f54e730(p, ((z & 255) << 8) | p, m.u16(e + 12))
	return 0


func f562920(e: int) -> int:
	if m.u8(e + 4) & 4:
		return 0
	match m.u8(10575840):
		127:
			if f57a060(14680064) and f579890():
				var z: = m.u32(10576300)
				issue((32768 if _k_player(e) == 0 else 0) | 163, z, 1, 0)
				f54e660(1 - _k_player(e), z, 0, 0)
				return 126
		128:
			f5417e0(87)
		_:
			return 0
	return 127


func f5629d0(e: int) -> int:
	if m.u8(e + 4) & 4:
		return 0
	var p: = 1 - _k_player(e)
	match m.u8(10575840):
		126:
			var entry: = m.u16(10564648) | (m.u16(10564650) << 16)
			var remote: = (m.u8(10576257) & 1) != 0 and (m.u8(10564594) & 1) != 0
			if remote:
				entry ^= 4096
			issue((32768 if p != 0 else 0) | 211, entry, entry >> 16, 0)
			if remote:
				entry ^= 4096
			var tmp: = m.local(4)
			m.set_u32(tmp, entry)
			f57cc50(p, tmp, 1, 32, 12, 0)
			return 125
		127:
			if m.u16(10564648):
				f53e760(p, 14, m.u16(e), 0)
				return 126
		128:
			if f56ba50(p, 1095, 0) != 0 and f543330(p) != 0 and f56e660(p) != 0:
				f53e760(p, 19, 0, 0)
				return 127
	return 0


func f562b80(e: int) -> int:
	if not (m.u8(e + 4) & 4) and (m.u16(e + 10) & 7) == 2:
		for i in range(2):
			var p: = m.u8(e + 12 + i * 2)
			var z: = m.u8(e + 13 + i * 2)
			if m.u32(_k_zone(p, z)) & 4095:
				f54e420(p, z, 1)
	return 0


func f562bf0(e: int) -> int:
	if m.u8(e + 4) & 4:
		return 0
	var p: = _k_player(e)
	match m.u8(10575840):
		125:
			_k_selected_command(e, 210, p)
			m.set_u8(10575841, m.u8(10575841) - 1)
			return 127 if m.u8(10575841) else 10
		126:
			f407580(p, -1, f401a70(m.u16(e)), 0)
			return 125
		128:
			var n: = f56ba50(p, 1524, 0) & 255
			m.set_u8(10575841, n)
			if n <= 1:
				return 0
			m.set_u16(10575840, 639)
		127:
			pass
		_:
			return 0
	f5417e0(88)
	return 126


func f562cf0(e: int, other: int) -> int:
	if f542f30(0, 1418) < 1 and f542f30(1, 1418) < 1:
		f54ea40(_k_player(e), (m.u16(e + 2) >> 4) & 63)
		if other != 0 and ctype(m.u16(other)) == 22:
			issue(_k_opcode(e, 176), 1, 0, 0)
	return 0


func f562d80(e: int) -> int:
	if not (m.u8(e + 4) & 4) and (m.u8(e + 10) & 7) == 1:
		for p in range(2):
			for z in range(5, 10):
				var a: = _k_zone(p, z)
				var idx: = m.u16(a) & 4095
				if idx != 0 and (m.u8(a + 6) & 2) and ctype(idx) > 20 and ctype(idx) < 23 and csub(idx) == 3:
					var loc: = (z << 8) | p
					var valid: = f550b10(e, loc)
					if f545fb0(p, z, m.u8(e + 12), m.u8(e + 13)) == 0 or valid == 0:
						f54e250(p, z, 1)
					else:
						f54e850(loc, m.u16(e + 12))
	return 0


func f562ec0(e: int) -> int:
	var p: = _k_player(e)
	var z: = (m.u16(e + 2) >> 4) & 63
	var free: = f543570(p)
	var a: = _k_zone(p, z)
	var stage: = (m.u8(a + 6) & 60) >> 2
	if not (m.u32(a) & 4095) or (m.u8(e + 4) & 4):
		return 0
	if (m.u16(e + 2) & 64512) != 4096:
		issue(_k_opcode(e, 229), 0, z, 0)
		return 0
	if stage > 3:
		return 0
	var id: = 1541 + stage
	var flag: = 32768 if p else 0
	for i in range(m.u8(10557767 + p * 3412)):
		if s16(f401a70(m.u16(10559736 + p * 3412 + i * 4) & 4095)) == id:
			issue(flag | 139, z, 1, 0)
			f54f7d0(p, id, free)
			issue(flag | 229, stage + 1, free, 0)
			issue(flag | 96, 0, 0, 0)
			return 0
	for i in range(m.u8(10557766 + p * 3412)):
		var idx: = m.u16(10559416 + p * 3412 + i * 4) & 4095
		if s16(f401a70(idx)) == id:
			issue(flag | 139, z, 1, 0)
			issue(flag | 197, f401a70(idx), ((free & 15) | ((i & 15) << 4)) | 256, 1)
			issue(flag | 229, stage + 1, free, 0)
			return 0
	return 0


func f563170(e: int) -> int:
	if not (m.u8(e + 4) & 4) and (m.u8(e + 10) & 7) == 1:
		var p: = m.u8(e + 12)
		var z: = m.u8(e + 13)
		var a: = _k_zone(p, z)
		if (m.u8(a + 6) & 2) and (m.u32(a) & 4095):
			issue((32768 if m.u8(e + 6) != 0 else 0) | 53, m.u8(e + 7), 1, 0)
			issue(_k_opcode(e, 8), p, z << 8, 0)
			if m.u8(a + 6) & 1:
				f54e660(p, z, 0, 0)
			issue(_k_opcode(e, 57), m.u16(e + 12), 1, 0)
	return 0


func f563250(e: int) -> int:
	if not (m.u8(e + 4) & 4) and (m.u8(e + 10) & 7) == 2:
		var p: = m.u8(e + 12)
		var z: = m.u8(e + 13)
		var a: = _k_zone(p, z)
		var idx: = m.u16(a) & 4095
		if (m.u8(a + 6) & 2) and idx != 0 and ((f401a20(idx) >> 25) & 15) == m.u16(e + 14):
			f555570(p, z)
			f56e3b0(_k_player(e), p, z)
	return 0


func f5632e0(e: int) -> int:
	var v: = m.u8(e + 8)
	var p: = v & 15
	var z: = v >> 4
	if not (m.u8(e + 4) & 4) and (m.u32(_k_zone(p, z)) & 4095):
		f555570(p, z)
		f56e3b0(_k_player(e), p, z)
	return 0


func f563340(e: int) -> int:
	if (m.u8(e + 10) & 7) == 1:
		var p: = m.u8(e + 12)
		var z: = m.u8(e + 13)
		if (m.u16(_k_zone(p, z)) & 4095) and p != _k_player(e):
			f54e420(p, z, 1)
	return 0


func f5633a0(e: int) -> int:
	var p: = m.u8(e + 12)
	var z: = m.u8(e + 13)
	var a: = _k_zone(p, z)
	var idx: = m.u16(a) & 4095
	if m.u8(e + 4) & 4:
		f54e250(_k_player(e), (m.u16(e + 2) >> 4) & 63, 1)
		return 0
	if idx != 0 and not (m.u8(a + 6) & 2):
		f54e640(p, z, 0)
		if ctype(idx) != 21:
			f54ef60(p, idx)
			f54e640(p, z, 0)
		else:
			var excluded: = [1073, 990, 1002, 1019, 1021, 1022, 1028, 1029, 1030, 1031, 1038, 1056, 1062, 945, 680, 681, 685, 689, 950, 960, 969, 1317, 1098, 1134, 1135, 1136, 1137, 1138, 1139, 1140, 1141, 1142, 1149, 1214, 1247, 1301, 1304, 1321, 1325, 1424, 1425, 1428, 1529, 1531, 1535]
			var activate: = false
			if not (f401a70(idx) in excluded):
				var tmp: = m.local(20)
				m.clear(tmp, 20)
				m.set_u16(tmp, idx)
				m.set_u32(tmp + 2, ((z & 63) << 4) | (p & 1))
				activate = f551a40(tmp, 0, 0) != 0
			if activate:
				f54eed0(p, idx, z)
				f53baa0((((z & 31) | (p << 15) | 32) << 16) | idx, 0)
			else:
				f54e250(p, z, 1)
	f54e510(_k_player(e), (m.u16(e + 2) >> 4) & 63)
	issue(_k_opcode(e, 96), 1, 0, 0)
	return 0


func f563820(e: int) -> int:
	if m.u8(e + 4) & 4:
		return 0
	var p: = _k_player(e)
	match m.u8(10575840):
		124:
			var at: = 10556964 + m.u8(10575841) * 4
			m.set_u32(at, m.u32(at) & 4293918719)
			f57cc50(p, at, 1, 32, 14, p)
			return 125
		125:
			if m.u8(10575841):
				m.set_u8(10575841, m.u8(10575841) - 1)
				var at: = 10556964 + m.u8(10575841) * 4
				issue(_k_opcode(e, 211), m.u16(at), m.u16(at + 2), 0)
				return 124
		126:

			if m.u16(10576248) != 0:

				m.set_u8(10575841, f56ba50(p, 1546, m.u16(10576200)))
				return 125
		127:
			f5417e0(89)
			f540d60(1, 0)
			return 126
		128:
			if (m.u8(e + 10) & 7) == 1 and f5511a0(e, m.u16(e + 12)) != 0:
				var q: = m.u8(e + 12)
				var z: = m.u16(e + 12) >> 8
				f54e510(q, z)
				m.set_u16(10576200, m.u16(_k_zone(q, z)) & 4095)
				var free: = f543330(p)
				var count: = f56ba50(p, 1546, m.u16(10576200))
				if count != 0 and count <= free:
					return 0 if p else 127
	return 0


func f563a00(e: int, _unused: int) -> int:
	if m.u8(e + 4) & 4:
		return 0
	var p: = _k_player(e)
	match m.u8(10575840):
		125:
			_k_selected_command(e, 222, p)
			m.set_u8(10575841, m.u8(10575841) - 1)
			return 127 if m.u8(10575841) else 10
		126:
			f407580(p, -1, f401a70(m.u16(e)), 0)
			return 125
		128:
			if f555520(e) == 0:
				return 0
			m.set_u16(10575840, 895)
		127:
			pass
		_:
			return 0
	if f56ba50(p, 1549, 0):
		f5417e0(90)
		return 126
	return 0


func f563b10(e: int) -> int:
	var a: = 10557783 + _k_player(e) * 3412
	m.set_u8(a, m.u8(a) | 2)
	return 0

func _k_normal_id(idx: int) -> int:
	var id: = f401a70(idx) & 65535
	return id - 2000 if id > 1999 else id


func f5640f0(idx: int) -> int:
	for i in range(m.u8(10576134) & 3):
		var material: = m.u16(10576136 + i * 2)
		if material and _k_normal_id(material) == _k_normal_id(idx):
			return 1
	return 0


func f564170(idx: int) -> int:
	var n: = m.u8(10576134) & 3
	for i in range(n):
		var material: = m.u16(10576136 + i * 2)
		if material and _k_normal_id(material) == _k_normal_id(idx):
			m.set_u16(10576136 + i * 2, 0)
			return 0
	if f563b40(f401a70(idx)):
		for i in range(n):
			var material: = m.u16(10576136 + i * 2)
			if material and f563b40(f401a70(material)):
				m.set_u16(10576136 + i * 2, 0)
				return 0
	return 0



func f564250(e: int, _unused: int) -> int:
	if m.u8(e + 4) & 4:
		return 0
	var p: = _k_player(e)
	var state: = m.u8(10575840)
	match state:
		98:
			issue(_k_opcode(e, 232), f401a70(m.u16(10550028)), f401a70(m.u16(10550032)), f401a70(m.u16(10550036)) if (m.u8(10576134) & 3) == 3 else f401a70(0))
			issue(_k_opcode(e, 233), f401a70(m.u16(10576132)), 0, 0)
			f57cc50(p, f4073b0(), 1, 1, 12, 0)
			return 97
		99:
			issue(_k_opcode(e, 202), 0, 0, 0)
			_k_selected_command(e, 220, p)
			return 98
		100:
			return _k_fusion_consume(e)
		126:
			m.set_u16(10576132, m.u16(f4073b0()) & 4095)
			if f563e50(p, m.u16(10576132), 10576142) == 0:
				return 0
			var id: = f401a70(m.u16(10576132))
			var three: = [379, 441, 564]
			var two: = [466, 222, 14, 29, 36, 42, 68, 85, 91, 114, 132, 167, 188, 214, 216, 229, 271, 293, 369, 384, 388, 408, 426, 436, 457, 464, 593, 470, 472, 481, 486, 494, 507, 508, 520, 530, 532, 544, 563, 571, 1241, 612, 616, 617, 638, 706, 712, 812, 1526, 1334, 1404, 1445, 2014, 2068]
			var v: = m.u32(10576132)
			if id in three:
				v |= 196608
			elif id in two:
				v = (v & 4294901759) | 131072
			v &= 4279238655
			v ^= ((v * 4) ^ v) & 786432
			m.set_u32(10576132, v)
			if p:
				return 100
			var n: = m.u8(10576134) & 3
			if n == 2 or n == 3:
				f5417e0(92 if n == 2 else 93)
			for i in range(n):
				var loc: = m.u16(10576142 + i * 2)
				var idx: = 0
				if loc & 32768:
					idx = m.u16(10559416 + p * 3412 + (loc & 255) * 4) & 4095
				if loc & 16384:
					idx = m.u16(_k_zone(p, loc & 255)) & 4095
				m.set_u16(10576136 + i * 2, idx)
			_k_fusion_set_cursor(((m.u32(10576132) >> 18) & 3) - 1)
			return 125
		127:
			f407580(p, -1, f401a70(m.u16(e)), 0)
			return 126
		128:
			if f552e00(e) == 0:
				return 0
			if p:
				var choice: = f57d330(m.u16(e))
				if choice < 0:
					return 0
				f4073a0(choice)
				return 126
			f5417e0(91)
			return 127
		125:
			return _k_fusion_pick(e)
	return 0

func _k_fusion_set_cursor(value: int) -> void :
	var v: = m.u32(10576132)
	m.set_u32(10576132, v ^ (((value << 18) ^ v) & 786432))

func _k_fusion_consume(e: int) -> int:
	var p: = _k_player(e)
	var v: = m.u32(10576132)
	var n: = m.u8(10576134) & 3
	var cursor: = (v >> 18) & 3
	if cursor == n:
		for i in range(n - 1, -1, -1):
			var loc: = m.u16(10576142 + i * 2)
			issue(_k_opcode(e, 89), 11 if loc & 32768 else 0, s8(loc & 255), 0)
		v = m.u32(10576132)
		cursor = (v >> 18) & 3
	if cursor == 0:
		return 99
	_k_fusion_set_cursor(cursor - 1)
	cursor = (m.u32(10576132) >> 18) & 3
	var loc: = m.u16(10576142 + cursor * 2)
	var i: = loc & 255
	if loc & 32768:
		for j in range(cursor):
			var prev: = m.u16(10576142 + j * 2)
			if (prev & 32768) and i < (prev & 255):
				m.set_u16(10576142 + j * 2, prev - 1)
		issue(_k_opcode(e, 90), 11, i, 0)
		f56e0b0(p)
		m.set_u32(10550028 + cursor * 4, m.u32(10559416 + p * 3412 + i * 4) & 4095)
		f54d930(p, i, f5419b0(p, 11, i), 0, 1, 1)
	elif loc & 16384:
		issue(_k_opcode(e, 90), 0, i, 0)
		m.set_u32(10550028 + cursor * 4, m.u32(_k_zone(p, i)) & 4095)
		if s16(f401a70(m.u16(e))) == 1547:
			f54e340(p, i, 1)
		else:
			f54ec80(p, i)
	return 100

func _k_fusion_pick(e: int) -> int:
	if m.u32(10556584) & 258:
		f464d20()
		return 126
	var ready: = f57a060(241)
	var p: = _k_player(e)
	var location: = m.u32(10576296)
	var i: = m.u32(10576300)
	var idx: = 0
	if location == 0:
		idx = m.u16(_k_zone(p, i)) & 4095
	elif location == 11:
		idx = m.u16(10559416 + p * 3412 + i * 4) & 4095
	if idx == 0:
		return 125
	var valid: = f5640f0(idx) != 0
	var substitute: = f563b40(f401a70(idx)) != 0
	var v: = m.u32(10576132)
	if substitute:
		valid = (m.u8(10576134) & 240) == 0
	var cursor: = (v >> 18) & 3
	if location == 0 or location == 11:
		m.set_u16(10576142 + cursor * 2, i | (16384 if location == 0 else 32768))
	var n: = m.u8(10576134) & 3
	for j in range(cursor + 1, n):
		if m.u16(10576142 + j * 2) == m.u16(10576142 + cursor * 2):
			valid = false
	var free: = f543360(p)
	if free < 0 and location == 11 and cursor == n - 1:
		valid = false
	if valid and ready != 0 and f579890():
		f564170(idx)
		if f563b40(f401a70(idx)):
			m.set_u8(10576134, (m.u8(10576134) & 15) | ((m.u8(10576134) + 16) & 240))

		f465760(p, m.u32(10576296), m.u32(10576300))
		v = m.u32(10576132)
		if (m.u8(10576134) & 12) == 0:

			_k_fusion_set_cursor(m.u8(10576134) & 3)
			return 100
		_k_fusion_set_cursor(((v >> 18) & 3) - 1)
	return 125



func f564e20() -> int:
	var location: = _s32c(m.u32(10576296))
	if location >= 0 and location < 12:
		f4437a0(9)
	return 0


func f564e40(e: int, loc: int) -> int:
	if e:
		var n: = m.u8(e + 10) & 7
		m.set_u16(e + 12 + n * 2, loc)
		m.set_u16(e + 10, (m.u16(e + 10) & 65528) | ((n + 1) & 7))
	return 0


func f564e70(e: int, p: int, z: int) -> int:
	var location: = 0
	var index: = z
	if z > 4:
		location = 5
		index = z - 5
	if z == 10:
		location = 10
		index = 0
	issue(_k_opcode(e, 8), p, ((index & 255) << 8) | location, 0)
	f564e40(e, ((z & 255) << 8) | (p & 255))
	return 0


func f564ef0(e: int, p: int, z: int) -> int:
	if f54f910(m.u16(e), p, z) == 0:
		return 0
	if _k_player(e) == 0 and f579890() == 0:
		return 0
	f564e70(e, p, z)
	return 1


func f564f30(e: int, p: int, atk: int, defense: int, exclude: int) -> int:
	var row: = f56e540(m.u16(e))
	var selected: = -1
	var best: = -1
	var tmp: = m.local(12)
	for z in range(5):
		if z == exclude or not (m.u32(_k_zone(p, z)) & 4095):
			continue
		if row >= 0:
			var target_fn: = effect_column(row, 8)
			if target_fn and invoke_original(target_fn, [e, (z << 8) | (p & 255)]) == 0:
				continue
		f546470(p, z, tmp)
		var attack_value: = _s32c(m.u32(tmp + 4))
		var defense_value: = _s32c(m.u32(tmp + 8))
		var value: = 0
		if atk == 0:
			if defense != 0:
				value = defense_value
		else:
			value = maxi(attack_value, defense_value) if defense != 0 else attack_value
		if best < 0:
			best = value
			selected = z
		else:
			var better: = (atk > 0 and best < value) or (atk < 0 and value < best) or (defense > 0 and best < value) or (defense < 0 and value < best)
			if better:
				if (atk > 0 and best < value) or (atk < 0 and value < best) or (defense > 0 and best < value) or (defense < 0 and value < best):
					best = value
				selected = z
	return selected


func f5650a0(e: int) -> int:
	var p: = _k_player(e)
	var entry: = 0
	if p == 0:
		var state: = m.u8(10575845)
		if state == 0:
			m.set_u8(e + 10, m.u8(e + 10) & 248)
			if f56ba50(p, f401a70(m.u16(e)), 0):
				f5417e0(94)
				m.set_u8(10575845, 1)
				return 0
		elif state == 1:
			f407580(p, -1, f401a70(m.u16(e)), 0)
			m.set_u8(10575845, 2)
			return 0
		else:
			entry = m.u32(f4073b0())
	else:
		m.set_u8(e + 10, m.u8(e + 10) & 248)
		var choice: = f57d330(m.u16(e))
		if choice >= 0:
			entry = m.u32(10556964 + choice * 4)
	if entry:
		issue(((entry >> 12) << 15) | 223, f401a70(entry & 4095), 0, 0)
		f564e40(e, entry & 65535)
		f564e40(e, entry >> 16)
	return 1

func _k_human_zone(e: int, message: int, mask: int) -> int:
	if m.u8(10575845) == 0:
		f5417e0(message)
		m.set_u8(e + 10, m.u8(e + 10) & 248)
		m.set_u8(10575845, 1)
		return 0
	if m.u32(10556584) & 258:
		m.set_u8(10575845, 0)
		return 0
	f564e20()
	if f57a060(mask):
		return f564ef0(e, m.u32(10576292), m.u32(10576296) + m.u32(10576300))
	return 0


func f565220(e: int) -> int:
	if _k_player(e) == 0:
		return _k_human_zone(e, 95, 655370)
	m.set_u8(e + 10, m.u8(e + 10) & 248)
	for p in range(2):
		for z in range(5, 10):
			var a: = _k_zone(p, z)
			var idx: = m.u16(a) & 4095
			if idx and (m.u8(a + 6) & 2) and ctype(idx) == 21 and f564ef0(e, p, z):
				return 1
		for z in range(5, 10):
			var a: = _k_zone(p, z)
			if (m.u32(a) & 4095) and not (m.u8(a + 6) & 2) and f564ef0(e, p, z):
				return 1
	return 1


func f565380(e: int) -> int:
	if _k_player(e) == 0:
		return _k_human_zone(e, 96, 240)
	var z: = f57d110(-1)
	m.set_u8(e + 10, m.u8(e + 10) & 248)
	if z >= 0:
		f564ef0(e, 1, z)
	return 1


func f565430(e: int) -> int:
	if _k_player(e):
		m.set_u8(e + 10, m.u8(e + 10) & 248)
		if f5431b0(0) > 0:
			var z: = m.u8(e + 7) if m.u8(e + 6) == 0 else m.u8(e + 9)
			if s16(f401a70(m.u16(e))) != 348:
				z = f564f30(e, 0, 1, 0, -1)
			if z >= 0:
				f564ef0(e, 0, z)
		return 1
	if m.u8(10575845):
		return _k_human_zone(e, 0, 15728640)
	m.set_u8(e + 10, m.u8(e + 10) & 248)
	if f5431b0(1 - _k_player(e)) == 0:
		return 1
	var message: = 100
	match f401a70(m.u16(e)):
		730, 1334:
			message = 99
		94:
			message = 97
		119, 742:
			message = 98
	f5417e0(message)
	m.set_u8(10575845, 1)
	return 0


func f565580(e: int) -> int:
	if (m.u16(e + 2) & 14) == 6:
		return 1
	if _k_player(e) == 0:
		if m.u8(10575845) == 0:
			return _k_human_zone(e, 101, 14680288)
		if m.u32(10556584) & 258:
			m.set_u8(10575845, 0)
			return 0
		f564e20()
		if f57a060(14680288):
			var p: = m.u32(10576292)
			var z: = m.u32(10576300) + m.u32(10576296)
			if f54fc80(e, (z << 8) | p):
				return f564ef0(e, p, z)
		return 0
	m.set_u8(e + 10, m.u8(e + 10) & 248)
	var p: = _k_player(e)
	var id: = f401a70(m.u16(e))
	if id == 656:
		if m.u16(10557764 + (1 - p) * 3412) < m.u16(10557764 + p * 3412):
			p = 1 - p
	elif id in [1419, 1046, 1047, 1548]:
		p = 1 - p
	var z: = f57d8b0(e, p, -1)
	if z >= 0 and f564ef0(e, p, z):
		return 1
	var best: = -1
	var chosen_p: = -1
	var chosen_z: = -1
	for pass_index in range(2):
		for target in range(5):
			if f54fc80(e, (target << 8) | p):
				var score: = f547c60(p, target)
				if (m.u16(_k_zone(p, target)) & 4095) == f401ad0(492):
					score += 500
				if best <= score:
					best = score
					chosen_p = p
					chosen_z = target
		if best >= 0 and chosen_p >= 0 and chosen_z >= 0 and f564ef0(e, chosen_p, chosen_z):
			return 1
		p = 1 - p
	return 1


func f565800(e: int) -> int:
	return _k_human_zone(e, 102, 11534336)


func f565880(e: int) -> int:
	if _k_player(e) == 0:
		if m.u8(10575845) == 0:
			m.set_u8(e + 10, m.u8(e + 10) & 248)
			f5417e0(103)
			f540d60(2, 0)
			m.set_u8(10575845, 1)
			return 0
		if m.u8(10575845) == 1:

			f564e40(e, m.u32(10576248))
			m.set_u8(10575845, 2)
			return 0

	else:
		f564e40(e, 0)
	return 1



func f5658e0(e: int) -> int:
	f564e40(e, 0)
	return 1


func f565900(e: int) -> int:
	var state: = m.u8(10575845)
	match state:
		0:
			m.set_u8(e + 10, m.u8(e + 10) & 248)
			m.set_u16(e + 2, (m.u16(e + 2) & 1023) | 2048)
			if f5524b0(e, 0, 0) == 0:
				return 1
		1, 3:
			f5417e0(105 if state == 1 else 106)
		2, 4:
			if m.u32(10556584) & 258:
				m.set_u8(10575845, 0)
				return 0
			f564e20()
			if not f57a060(14680288):
				return 0
			var p: = m.u32(10576292)
			var z: = m.u32(10576300) + m.u32(10576296)
			var loc: = (z << 8) | p
			if state == 4 and s16(m.u16(e + 12)) == s16(loc):
				return 0
			if f550400(e, loc) == 0 or f564ef0(e, p, z) == 0:
				return 0
			if state == 4 or f5431b0(1) + f5431b0(0) == 1:
				return 1
		_:
			return 0
	m.set_u8(10575845, state + 1)
	return 0



func f565aa0(e: int) -> int:
	if _k_player(e):
		m.set_u8(e + 10, m.u8(e + 10) & 248)
		for p in range(2):
			for z in range(5, 11):
				var a: = _k_zone(p, z)
				var idx: = m.u16(a) & 4095
				if idx and (m.u8(a + 6) & 2) and ctype(idx) == 22 and f550490(e, (z << 8) | p) != 0 and f564ef0(e, p, z):
					return 1
			for z in range(5, 11):
				var a: = _k_zone(p, z)
				if (m.u32(a) & 4095) and not (m.u8(a + 6) & 2) and f550490(e, (z << 8) | p) != 0 and f564ef0(e, p, z):
					return 1
		return 1
	if m.u8(10575845) == 0:
		m.set_u8(e + 10, m.u8(e + 10) & 248)
		if f543480(0, 0, 0, 1) == 0 and f543480(1, 0, 0, 1) == 0:
			return 1
		f5417e0(107)
		m.set_u8(10575845, 1)
		return 0
	return _k_filtered_human(e, 393222, 5571728)

func _k_filtered_human(e: int, mask: int, filter_fn: int) -> int:
	if m.u32(10556584) & 258:
		m.set_u8(10575845, 0)
		return 0
	f564e20()
	if f57a060(mask):
		var p: = m.u32(10576292)
		var z: = m.u32(10576300) + m.u32(10576296)
		if filter_fn == 0 or invoke_original(filter_fn, [e, (z << 8) | p]) != 0:
			return f564ef0(e, p, z)
	return 0

func _k_cpu_strength_choice(e: int) -> int:
	var p: = 0
	var z: = f564f30(e, p, 1, 1, -1)
	if z < 0:
		p = 1
		z = f564f30(e, p, -1, -1, -1)
	m.set_u8(e + 10, m.u8(e + 10) & 248)
	if z >= 0:
		f564ef0(e, p, z)
	return 1


func f565c80(e: int) -> int:
	if _k_player(e):
		return _k_cpu_strength_choice(e)
	if m.u8(10575845):
		return _k_filtered_human(e, 14680288, 5571888)
	m.set_u8(e + 10, m.u8(e + 10) & 248)
	for p in range(2):
		for z in range(5):
			if f550530(e, (z << 8) | p):
				dialog_format(108, [{"msg": 501}])
				m.set_u8(10575845, 1)
				return 0
	return 1


func f565df0(e: int, other: int) -> int:
	if _k_player(e):
		return _k_cpu_strength_choice(e)
	if m.u8(10575845):
		if m.u32(10556584) & 258:
			m.set_u8(10575845, 0)
			return 0
		f564e20()
		if f57a060(15728880):
			var p: = m.u32(10576292)
			var z: = m.u32(10576300) + m.u32(10576296)
			if f56e5b0(e, p, z):
				return f564ef0(e, p, z)
		return 0
	m.set_u8(e + 10, m.u8(e + 10) & 248)
	if f551a40(e, other, 0) == 0 and s16(f401a70(m.u16(e))) != 1023:
		return 1
	var message: = 111
	match f401a70(m.u16(e)):
		1023, 500, 1211:
			message = 109
		540:
			message = 110
	f5417e0(message)
	m.set_u8(10575845, 1)
	return 0


func f565f40(e: int) -> int:
	return _k_human_zone(e, 112, 13762560)


func f565fc0(e: int, _unused: int) -> int:
	if _k_player(e):
		m.set_u8(e + 10, m.u8(e + 10) & 248)
		var count: = 0
		for p in range(2):
			for z in range(5, 10):
				var a: = _k_zone(p, z)
				if (m.u32(a) & 4095) and not (m.u8(a + 6) & 2):
					f564ef0(e, p, z)
					count += 1
					if count == 2:
						return 1
		return 1
	var state: = m.u8(10575845)
	match state:
		0:
			m.set_u8(e + 10, m.u8(e + 10) & 248)
			if f552650() == 0:
				return 1
			f5417e0(113)
		2:
			f5417e0(114)
		1, 3:
			if m.u32(10556584) & 258:
				m.set_u8(10575845, 0)
				return 0
			f564e20()
			if not f57a060(131074):
				return 0
			var p: = m.u32(10576292)
			var z: = m.u32(10576300) + m.u32(10576296)
			if state == 3 and s16(m.u16(e + 12)) == s16((z << 8) | p):
				return 0
			if not f564ef0(e, p, z):
				return 0
			if state == 3:
				return 1
		_:
			return 0
	m.set_u8(10575845, state + 1)
	return 0

func f5666a0(e: int) -> int:
	if m.u8(10575845) == 0 and f5431f0(_k_player(e), 1, 0) == 0:
		m.set_u8(e + 10, m.u8(e + 10) & 248)
		return 1
	return _k_human_zone(e, 121, 224)

func f566740(e: int) -> int:
	if _k_player(e):
		return _k_cpu_strength_choice(e)
	return _k_human_zone(e, 122, 9437328)

func f566810(e: int) -> int:
	if _k_player(e):
		var p: = 0
		var z: = f564f30(e, p, 1, 0, -1)
		if z < 0:
			p = 1
			z = f564f30(e, p, 1, 0, -1)
		m.set_u8(e + 10, m.u8(e + 10) & 248)
		if z >= 0:
			f564ef0(e, p, z)
		return 1
	var id: = s16(f401a70(m.u16(e)))
	return _k_human_zone(e, 123 if id == 939 or id == 1451 else 111, 14680288)

func f566900(e: int) -> int:
	var state: = m.u8(10575845)
	if state == 0:
		m.set_u8(e + 10, m.u8(e + 10) & 248)
		var id: = s16(f401a70(m.u16(e)))
		if id in [945, 1316, 1319]:
			f5417e0({945: 124, 1316: 125, 1319: 126}[id])
		m.set_u8(10575845, 1)
		return 0
	if state != 1:
		return 0
	if m.u32(10556584) & 258:
		m.set_u8(10575845, 0)
		return 0
	f564e20()
	if f57a060(240):
		var p: = m.u32(10576292)
		var z: = m.u32(10576300) + m.u32(10576296)
		if f56e5b0(e, p, z):
			return f564ef0(e, p, z)
	return 0

func f566be0(e: int) -> int:
	if _k_player(e):
		m.set_u8(e + 10, m.u8(e + 10) & 248)
		for p in range(2):
			for z in range(5, 11):
				if f564ef0(e, p, z):
					return 1
		return 1
	return _k_human_zone(e, 129, 524296)

func f566cb0(e: int) -> int:
	if _k_player(e):
		m.set_u8(e + 10, m.u8(e + 10) & 248)
		var z: = f564f30(e, 1, -1, -1, -1)
		if z >= 0 and f564ef0(e, 1, z):
			z = f564f30(e, 1, -1, -1, z)
			if z >= 0 and f564ef0(e, 1, z):
				z = f564f30(e, 0, 1, 0, -1)
				if z >= 0:
					f564ef0(e, 0, z)
		return 1
	var state: = m.u8(10575845)
	if state in [0, 2, 4]:
		f5417e0(130 + state / 2)
		if state == 0:
			m.set_u8(e + 10, m.u8(e + 10) & 248)
		m.set_u8(10575845, state + 1)
		return 0
	if state not in [1, 3, 5]:
		return 1
	if m.u32(10556584) & 258:
		m.set_u8(10575845, 0)
		return 0
	f564e20()
	if f57a060(15728640 if state == 5 else 240):
		var p: = m.u32(10576292)
		var z: = m.u32(10576300) + m.u32(10576296)
		if state == 3 and m.u16(e + 12) == ((z << 8) | p):
			return 0
		if f564ef0(e, p, z):
			if state == 5:
				return 1
			m.set_u8(10575845, state + 1)
	return 0

func f567720(e: int) -> int:
	if _k_player(e):
		m.set_u8(e + 10, m.u8(e + 10) & 248)
		for p in range(2):
			for z in range(5, 11):
				var a: = _k_zone(p, z)
				if (m.u32(a) & 4095) and (m.u8(a + 6) & 2) and f550c80(e, (z << 8) | p):
					f564ef0(e, p, z)
					return 1
			for z in range(5, 11):
				if f550c80(e, (z << 8) | p) and f564ef0(e, p, z):
					return 1
		return 1
	if m.u8(10575845) == 0:
		f5417e0(141)
		m.set_u8(e + 10, m.u8(e + 10) & 248)
		m.set_u8(10575845, 1)
		return 0
	return _k_filtered_human(e, 917518, 5573760)

func f5678b0(e: int) -> int:
	return _k_human_zone(e, 142, 917504)

func f567940(e: int) -> int:
	var state: = m.u8(10575845)
	if state == 0:
		m.set_u8(e + 10, m.u8(e + 10) & 248)
		f53e760(_k_player(e), 10, 0, 0)
	elif state == 5:
		f53e760(1 - _k_player(e), 11, m.u16(10564648), m.u16(10564650))
	elif state > 5:
		f564e40(e, m.u32(10564648) + 1)
		return 1
	m.set_u8(10575845, state + 1)
	return 0

func f5679f0(e: int) -> int:
	var state: = m.u8(10575845)
	if state == 0:
		m.set_u8(e + 10, m.u8(e + 10) & 248)
		f53e760(_k_player(e), 8, 0, 0)
	elif state == 1:
		f564e40(e, m.u32(10564648) + 1)
	else:
		return 1
	m.set_u8(10575845, state + 1)
	return 0

func f567a50(e: int) -> int:
	if _k_player(e):
		m.set_u8(e + 10, m.u8(e + 10) & 248)
		for p in range(2):
			for z in range(5):
				var a: = _k_zone(p, z)
				if (m.u32(a) & 4095) and not (m.u8(a + 6) & 2) and f564ef0(e, p, z):
					return 1
		return 0
	return _k_human_zone(e, 143, 13631696)

func f567b30(e: int) -> int:
	if _k_player(e):
		m.set_u8(e + 10, m.u8(e + 10) & 248)
		for p in range(2):
			for z in range(5, 11):
				if (m.u32(_k_zone(p, z)) & 4095) and f56e5b0(e, p, z) and f564ef0(e, p, z):
					return 1
		return 0
	if m.u8(10575845) == 0:
		f5417e0(144)
		m.set_u8(e + 10, m.u8(e + 10) & 248)
		m.set_u8(10575845, 1)
		return 0
	if m.u32(10556584) & 258:
		m.set_u8(10575845, 0)
		return 0
	f564e20()
	if f57a060(131074):
		var p: = m.u32(10576292)
		var z: = m.u32(10576300) + m.u32(10576296)
		if f56e5b0(e, p, z):
			return f564ef0(e, p, z)
	return 0

func f567e20(e: int) -> int:
	var state: = m.u8(10575845)
	if state == 0 or state == 2:
		if state == 0:
			m.set_u8(e + 10, m.u8(e + 10) & 248)
		f5417e0(148 if state == 0 else 149)
		m.set_u8(10575845, state + 1)
		return 0
	if state != 1 and state != 3:
		return 1
	if m.u32(10556584) & 258:
		m.set_u8(10575845, 0)
		return 0
	f564e20()
	if f57a060(15728640 if state == 1 else 240):
		if f564ef0(e, m.u32(10576292), m.u32(10576300) + m.u32(10576296)):
			m.set_u8(10575845, state + 1)
	return 0

func f5669d0(e: int) -> int:
	var state: = m.u8(10575845)
	match state:
		0:
			f5417e0(101)
			m.set_u8(e + 10, m.u8(e + 10) & 248)
		1:
			if m.u32(10556584) & 258:
				m.set_u8(10575845, 0)
				return 0
			f564e20()
			if not f57a060(14680288):
				return 0
			var p: = m.u32(10576292)
			var z: = m.u32(10576300) + m.u32(10576296)
			if not f54fc80(e, (z << 8) | p) or not f564ef0(e, p, z):
				return 0
		2:
			f5417e0(127)
			f540d60(2, 0)
		3:

			f564e40(e, m.u32(10576248) + 1)
			return 1

		_:
			return 0
	m.set_u8(10575845, state + 1)
	return 0

func f566ae0(e: int) -> int:
	var p: = 1 - _k_player(e)
	if m.u8(10575845) == 0:
		m.set_u8(e + 10, m.u8(e + 10) & 248)
		if _k_player(e):
			for z in range(5):
				if f550970(e, (z << 8) | p) and f564ef0(e, p, z):
					return 1
			return 1
		f5417e0(128)
		m.set_u8(10575845, 1)
	else:
		f564e20()
		if f57a060(14680064):
			var z: = m.u32(10576300)
			if f550970(e, (z << 8) | p):
				return f564ef0(e, p, z)
	return 0

func f567210(e: int) -> int:
	if m.u8(10575845) == 0:
		m.set_u8(e + 10, m.u8(e + 10) & 248)
		f5417e0(137)
		m.set_u8(10575845, 1)
	else:
		f564e20()
		if f57a060(14680288):
			var p: = m.u32(10576292)
			var z: = m.u32(10576300) + m.u32(10576296)
			var id: = f401a70(m.u32(_k_zone(p, z)) & 4095)
			if id > 1919 and id < 2000:
				return 0
			return f564ef0(e, p, z)
	return 0

func f567c40(e: int) -> int:
	var state: = m.u8(10575845)
	match state:
		0:
			m.set_u8(e + 10, m.u8(e + 10) & 248)
			f5417e0(145)
		1:
			m.set_u8(10575846, 0)
			m.set_u8(10575847, 0)
		2, 3:
			pass
		4:
			return f567c8c(e)
		_:
			return 1
	m.set_u8(10575845, state + 1)
	return 0

func f567c8c(e: int) -> int:
	m.set_u8(e + 10, m.u8(e + 10) & 248)
	f54ef30(_k_player(e), m.u16(10556594))
	f564e40(e, m.u16(10556594))
	m.set_u8(10575845, m.u8(10575845) + 1)
	return 1

func f567ce0(e: int) -> int:
	var state: = m.u8(10575845)
	if state == 0:
		m.set_u8(e + 10, m.u8(e + 10) & 248)
		if not invoke_original(5587248, [e, 0, 0]):
			return 1
		f5417e0(146)
		m.set_u8(10575845, 1)
		return 0
	if state == 2:
		f5417e0(147)
		m.set_u8(10575845, 3)
		return 0
	if state not in [1, 3]:
		return 1
	if m.u32(10556584) & 258:
		m.set_u8(10575845, 0)
		return 0
	f564e20()
	if f57a060(14680288):
		var p: = m.u32(10576292)
		var z: = m.u32(10576300) + m.u32(10576296)
		if state == 3 and m.u16(e + 12) == ((z << 8) | p):
			return 0
		if f564ef0(e, p, z):
			if state == 3:
				return 1
			m.set_u8(10575845, 2)
	return 0

func f5672e0(e: int, other: int) -> int:
	var id: = s16(f401a70(m.u16(e)))
	var state: = m.u8(10575845)
	if id == 1317 and (m.u16(e + 2) & 64512) == 16384:
		if state:
			f564ef0(e, _k_player(e), m.u16(10564648))
			return 1
		m.set_u8(e + 10, m.u8(e + 10) & 248)
		f53e760(_k_player(e), 20, m.u8(e + 9), 0)
	elif state:
		if id not in [1073, 1317]:
			return _unported(5665504)
		f564e20()
		if not f57a060(15728880 if id == 1073 else 240):
			return 0
		var p: = m.u32(10576292)
		var z: = m.u32(10576300) + m.u32(10576296)
		if f554b30(id, other, p, z):
			return f564ef0(e, p, z)
		return 0
	else:
		dialog_format(138, [{"card": m.u16(other)}])
		m.set_u8(e + 10, m.u8(e + 10) & 248)
	m.set_u8(10575845, state + 1)
	return 0

func f566ef0(e: int) -> int:
	var id: = s16(f401a70(m.u16(e)))
	if _k_player(e):
		m.set_u8(e + 10, m.u8(e + 10) & 248)
		if id in [1015, 1075, 1534]:
			var z: = m.u8(e + 7) if m.u8(e + 6) == 1 else m.u8(e + 9)
			var flags: = m.u8(_k_zone(1, z) + 6)
			if (flags & 2) and not (flags & 1) and f564ef0(e, 1, z):
				return 1
		for p in [1, 0]:
			for z in range(5):
				if (m.u8(_k_zone(p, z) + 6) & 2) and f564ef0(e, p, z):
					return 1
		return 0
	if m.u8(10575845):
		f564e20()
		if f57a060(14680288):
			return f564ef0(e, m.u32(10576292), m.u32(10576300) + m.u32(10576296))
		return 0
	m.set_u8(e + 10, m.u8(e + 10) & 248)
	var message: = 0
	if id in [1015, 1075, 1534]:
		message = 133
	elif id in [1016, 1076]:
		message = 134
	elif id == 1082:
		message = 135
	else:
		return 1
	f5417e0(message)
	m.set_u8(10575845, 1)
	return 0

func f566440(e: int) -> int:
	if _k_player(e):
		var z: = f564f30(e, 0, 1, 1, -1)
		m.set_u8(e + 10, m.u8(e + 10) & 248)
		if z >= 0:
			f564ef0(e, 0, z)
		return 1
	var id: = f401a70(m.u16(e))
	if m.u8(10575845):
		var mask: = e
		if id in [640, 1027]:
			mask = 15728640
		elif id in [1068, 1244, 1514]:
			mask = 14680064
		f564e20()
		if f57a060(mask):
			var p: = m.u32(10576292)
			var z: = m.u32(10576300) + m.u32(10576296)
			if f54f910(m.u16(e), p, z) and (id not in [1068, 1244] or (m.u8(_k_zone(p, z) + 6) & 2)):
				return f564ef0(e, p, z)
		return 0
	m.set_u8(e + 10, m.u8(e + 10) & 248)
	var p: = 1 - _k_player(e)
	var message: = 100
	if id in [1068, 1514]:
		if not f5431f0(p, 1, 0):
			return 1
		message = 120
	else:
		if id == 640:
			var a: = _k_zone(_k_player(e), (m.u16(e + 2) >> 4) & 63)
			if not (m.u32(a) & 4095) or not (m.u8(a + 6) & 2):
				return 1
		if not f5431f0(p, 0, 0):
			return 1
		if id == 640:
			message = 118
		elif id == 1027:
			message = 119
	f5417e0(message)
	m.set_u8(10575845, 1)
	return 0

func f567060(e: int) -> int:
	if not _k_player(e):
		return _k_human_zone(e, 136, 7340032)
	var best: = 0
	for z in range(5):
		var a: = _k_zone(1, z)
		if (m.u32(a) & 4095) and not (m.u8(a + 6) & 1):
			var atk: = f547c60(1, z)
			if best <= atk:
				best = f547c60(1, z)
	if best == 0:
		best = f57d6f0(1, -1, 1, 0)
	m.set_u8(e + 10, m.u8(e + 10) & 248)
	var out: = m.local(12)
	for z in range(5):
		var a: = _k_zone(0, z)
		if not (m.u32(a) & 4095) or (m.u8(a + 6) & 1):
			continue
		f546470(0, z, out)
		if _k_s32(m.u32(out + 4)) >= best and best > _k_s32(m.u32(out + 8)) and f564ef0(e, 0, z):
			return 1
	for z in range(5):
		var a: = _k_zone(0, z)
		if (m.u32(a) & 4095) and not (m.u8(a + 6) & 1) and f564ef0(e, 0, z):
			return 1
	return 1

func f567450(e: int) -> int:
	var state: = m.u8(10575845)
	if state == 0:
		f5417e0(139)
		m.set_u8(e + 10, m.u8(e + 10) & 248)
		m.set_u8(10575845, 1)
		return 0
	if state == 1:
		f564e20()
		if f57a060(16711935):
			var p: = m.u32(10576292)
			var z: = m.u32(10576300) + m.u32(10576296)
			var loc: = ((z & 255) << 8) | (p & 255)
			if f550b10(e, loc) and f579890():
				pass
				issue(_k_opcode(e, 8), p & 65535, ((m.u32(10576300) & 255) << 8) | (m.u32(10576296) & 255), 0)
				f564e40(e, loc)
				m.set_u8(10575845, 2)
		return 0
	if state == 2:
		dialog_format(140, [{"card": m.u32(_k_zone(m.u8(e + 12), m.u8(e + 13))) & 4095}])
		m.set_u8(10575845, 3)
		return 0
	if state != 3:
		return 1
	f564e20()
	if not f57a060(14680288):
		return 0
	var p: = m.u32(10576292)
	var z: = m.u32(10576300) + m.u32(10576296)
	var sp: = m.u8(e + 12)
	var sz: = m.u8(e + 13)
	if not f545fb0(sp, sz, p, z):
		return 0
	var loc: = (z << 8) | p
	if not (m.u8(_k_zone(sp, sz) + 144) & 1):
		if s16(f546020(sp, sz)) == s16(loc) or not f564ef0(e, p, z):
			return 0
	else:
		var found: = false
		for i in range(maxi(0, _k_s32(m.u32(10575808) - 1))):
			var a: = 10575490 + i * 20
			if (m.u16(a) & 1) == sp and ((m.u16(a) >> 4) & 63) == sz and m.u16(a + 10) != loc and f564ef0(e, p, z):
				found = true
				break
		if not found:
			return 0
	m.set_u8(10575845, 4)
	return 0

func f566170(e: int, other: int) -> int:
	if _k_player(e):
		m.set_u8(e + 10, m.u8(e + 10) & 248)
		if not f551a40(e, other, 0) or f5431b0(0) < 1:
			return 1
		for attempt in range(2):
			var loc: = 65535
			if m.u32(10576260) & 512:
				for z in range(5):
					var id: = f401a70(m.u32(_k_zone(1, z)) & 4095)
					if (m.u32(_k_zone(1, attempt)) & 4095) and id >= 16 and id <= 20 and (attempt == 0 or m.u16(e + 12) != ((z << 8) | 1)):
						loc = (z << 8) | 1
						break
			if loc == 65535:
				var z: = f57d7d0(0, -1 if attempt == 0 else 0, 1, 1)
				if z >= 0:
					loc = (z & 255) << 8
			if loc == 65535 or (attempt == 1 and loc == m.u16(e + 12)):
				return 1
			f564ef0(e, loc & 255, loc >> 8)
		return 1
	var state: = m.u8(10575845)
	match state:
		0:
			m.set_u8(e + 10, m.u8(e + 10) & 248)
			if not f551a40(e, other, 0) or f5431b0(1) + f5431b0(0) == 0:
				return 1
			f5417e0(115)
			f540d60(1, 0)
		1, 4:

			if m.u16(10576248) == 0:
				return 1
			f5417e0(116)

		2, 5:
			if m.u32(10556584) & 258:
				m.set_u8(10575845, 0)
				return 0
			f564e20()
			if not f57a060(15728880):
				return 0
			var p: = m.u32(10576292)
			var z: = m.u32(10576300) + m.u32(10576296)
			if state == 5 and m.u16(e + 12) == ((z << 8) | p):
				return 0
			if not f564ef0(e, p, z):
				return 0
			if state == 5 or f5431b0(1) + f5431b0(0) == 1:
				return 1
		3:
			f5417e0(117)
			f540d60(1, 0)
		_:
			return 0
	m.set_u8(10575845, state + 1)
	return 0

func _k_s32(v: int) -> int:
	v &= 4294967295
	return v - 4294967296 if v & 2147483648 else v
