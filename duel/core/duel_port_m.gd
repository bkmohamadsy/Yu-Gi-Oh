class_name DuelPortM
extends DuelPortL



func f575ed0() -> int:
	var p: = m.u16(10564594) & 1
	var flags: = 10557776 + p * PS
	if (m.u32(flags) & 4) != 0:
		m.set_u32(flags, m.u32(flags) & 4294967291)
		return 1
	match m.u8(10564604):
		0: issue((m.u16(10564594) << 15) | 80, 0, 0, 0)
		1: call("f54f470", p, 1)
		2: f56a380(1 - p, 1, 0)
		_: return 1
	m.set_u8(10564604, m.u8(10564604) + 1)
	return 0


func f576ba0(p: int) -> int:
	for z in range(5):
		var a: = DuelMem.zone(p & 1, z)
		if (m.u32(a) & 4095) != 0 and (m.u8(a + 6) & 2) != 0 and (m.u16(a + 142) & 8) != 0:
			m.set_u16(a + 142, m.u16(a + 142) & 65527)
	return 0


func f576c90() -> int:
	var p: = m.u8(10564594) & 1
	var a: = DuelMem.pl(p)
	match m.u8(10564604):
		0: pass
		1:
			if (m.u32(a + 12) & 8) != 0:
				m.set_u32(a + 12, m.u32(a + 12) & 4294967287)
				if ((m.u8(10576257) & 1) == 0 and p == 0) or (m.u32(10556596) & 512) != 0:
					m.set_u8(10564664, 0)
					m.set_u8(10564665, 0)
				if (m.u8(10576257) & 1) != 0:
					f53ed60(61442, 0, 0, 0)
				m.set_u8(10576256, m.u8(10576256) + 5)
				return 1
			issue((m.u16(10564594) << 15) | 1, 0, 0, 0)
		2:
			f576ba0(p)
			f576ba0(1 - p)
		_:
			m.set_u8(a + 16, m.u8(a + 16) & 252)
			m.set_u8(a + 8, m.u8(a + 8) & 207)
			m.set_u8(a + 17, m.u8(a + 17) & 127)
			m.set_u8(a + 19, m.u8(a + 19) & 253)
			return 1
	m.set_u8(10564604, m.u8(10564604) + 1)
	return 0


func f575e50(p: int) -> int:
	var phase: = m.u16(10564594)
	var target: = m.u32(5952156 + ((phase & 32640) >> 7) * 4)
	if target != 0:
		if invoke_original(target, [p]) != 0:
			m.set_u8(10564596, 0)
			m.set_u16(10564594, phase ^ (((phase & 65408) + 128 ^ phase) & 32640))
		return 0
	issue((phase << 15) | 84, 0, 0, 0)
	return 1


func f572070(p: int) -> int:
	if m.u8(10564596) != 0:
		issue((m.u16(10564594) << 15) | 83, 0, 0, 0)
		return 1
	issue((32768 if p != 0 else 0) | 50, 1, 0, 0)
	m.set_u8(10564596, m.u8(10564596) + 1)
	return 0


func f5720d0(p: int) -> int:
	var flags: = m.u32(10556596)
	return 0 if ((flags >> 10) & 3) != 2 and ((flags & 512) != 0 or p != 0) else 1




func f572100(p: int) -> int:
	m.set_u16(10556608, m.u16(10556608) ^ ((m.u8(10556608) ^ p) & 1))
	var st: = m.u8(10564596)
	if st == 0:
		f571c30(H, p, 0, 0)
		m.set_u32(10556608, m.u32(10556608) & 4294967219)
		if p == 0:
			call("f53f7e0", 0, 0, 0)
		issue(86, m.u16(10557784 + (p & 1) * PS), 0, 0)
		m.set_u8(10564596, st + 1)
		return 0
	if st == 1:
		if p != 0:
			if call("f57eb90", 0) != 0:
				m.set_u16(10556608, ((m.u8(10564684) & 112) << 4) | (m.u16(10556608) & 63695))
				return 1
			m.set_u8(10564596, 0)
			m.set_u16(10564594, (m.u16(10564594) & 34431) | 1536)
			return 0
		if f571530() == 0:
			if (m.u32(10556584) & 258) != 0:
				f5417e0(220 if (m.u8(10557772) & 64) != 0 else 221)
				f540d60(3, 2)
				m.set_u8(10564596, 10)
				return 0
			var button: = f4613d0()
			if button == 4:
				m.set_u8(10564610, m.u8(10564610) & 254)
				m.set_u8(10564596, 0)
				m.set_u16(10564594, (m.u16(10564594) & 34431) | 1536)
				return 0
			if button == 5:
				m.set_u8(10564610, m.u8(10564610) | 1)
				m.set_u8(10564596, 0)
				m.set_u16(10564594, (m.u16(10564594) & 34431) | 1536)
				return 0
		return 0
	if st != 10:
		var flags: = m.u32(10556608)
		m.set_u32(10556608, flags & 4294967119)
		present("battle_cursor", {"zone": (flags >> 8) & 7})
		return 1
	var answer: = m.u16(10576248)
	if answer == 0:
		m.set_u8(10564610, m.u8(10564610) & 254)
		m.set_u16(10564596, m.u8(10564597) << 8)
		m.set_u16(10564594, (m.u16(10564594) & 34431) | 1536)
	elif answer == 1:
		m.set_u8(10564610, m.u8(10564610) | 1)
		m.set_u8(10564596, 0)
		m.set_u16(10564594, (m.u16(10564594) & 34431) | 1536)
	elif answer == 2:
		m.set_u8(10564596, 1)
	return 0


func f571d90(p: int) -> int:
	var flags: = m.u32(10556608)
	var attacker: = flags & 1
	var source: = (flags >> 8) & 7
	var defender: = (flags >> 1) & 1
	var target: = (flags >> 11) & 7
	if f571810(attacker, source, 0) != 0:
		var replay: = f5431b0(1 - p) != m.u16(10556934 - p * 2)
		if (flags & 4) == 0:
			var a: = DuelMem.zone(defender, target)
			replay = (m.u32(a) & 4095) == 0 or replay
			if (m.u32(a) & 4095) != 0 and m.s16(10556938 - p * 2) != m.s16(a + 4): replay = true
		elif f5431b0(defender) > 0 and f571600(attacker, source) == 0:
			replay = true
		if (flags & 4) == 0 and f545730(defender, target, 1058) == 0:
			for z in range(5):
				if z != target and (m.u32(DuelMem.zone(defender, z)) & 4095) != 0 and f545730(defender, z, 1058) != 0:
					replay = true
		if not replay: return 0
		m.set_u8(10564596, 0)
		m.set_u16(10564594, (m.u16(10564594) & 33023) | 128)
		m.set_u16(10556608, (m.u16(10556608) & 65531) | 176)
		var a: = DuelMem.zone(attacker, source)
		m.set_u8(a + 7, m.u8(a + 7) | 2)
		return 1
	var a: = DuelMem.zone(attacker, source)
	if f401a70(m.u16(a) & 4095) == 1336 and (m.u16(a + 6) & 4096) != 0:
		m.set_u16(a + 6, m.u16(a + 6) & 61439)
	else:
		f5715c0(attacker, source)
	m.set_u32(10556608, m.u32(10556608) & 4294967291)
	m.set_u8(10564596, 0)
	m.set_u16(10564594, (m.u16(10564594) & 33023) | 128)
	return 1


func f571600(p: int, z: int) -> int:
	var id: = f401a70(m.u16(DuelMem.zone(p & 1, z)) & 4095)
	match id:
		634, 386, 396, 397, 421, 487: return 1
		726, 727, 728, 766: return 1 if f5438c0(1 - p) == 0 else 0
		812: return f543930(1 - p)
	return 0


func f571d30(p: int) -> int:
	if m.u16(10564592) == 0:
		return 0
	var a: = DuelMem.pl(p & 1)
	if (m.u8(a + 16) & 1) != 0 and (m.u8(a + 8) & 64) == 0:
		return 0
	f571c30(H, p, 0, 1)
	return 1 if m.s16(a + 20) != 0 else 0


func f577040(p: int, z: int) -> int:
	var a: = DuelMem.zone(p & 1, z)
	if (m.u16(a) & 4095) == 0:
		return 0
	var id: = f401a70(m.u16(a) & 4095)
	if id == 416 or id == 579:
		if z > 4 or (m.u8(a + 6) & 2) == 0:
			return 0
	elif id == 1064:
		if z < 5 or (m.u8(a + 6) & 2) != 0:
			return 0
	else:
		return 0
	return 1 if f551cb0(p, z, 2) != 0 else 0


func f5770d0(p: int) -> int:
	var owner: = p & 1
	for z in range(5):
		if ((1 << z) & m.u8(DuelMem.pl(owner) + 18) & 31) != 0 and (m.u32(DuelMem.zone(owner, z)) & 4095) == 0:
			f54ef00(p, f401ad0(1319))
			issue((32768 if p != 0 else 0) | 172, z, 1, 0)
	for z in range(5):
		var a: = DuelMem.zone(owner, z)
		var index: = m.u16(a) & 4095
		if index == 0 or (m.u16(a + 6) & 2) == 0: continue
		var id: = f401a70(index)
		if (id == 1437 and (m.u16(a + 6) & 1) == 0) or (id == 1438 and (m.u16(a + 6) & 1) != 0):
			f54eed0(p, index, z)
			call("f54f0d0", p, 1000)
		elif id == 552:
			f54eed0(p, index, z)
			f54ef90(p, 300)
		elif id == 1113 and f5431b0(p) == 1:
			f54eed0(p, index, z)
			if (m.u16(a + 6) & 1) == 0: call("f54e660", p, z, 0, 0)
			m.set_u8(a + 7, m.u8(a + 7) | 2)
		elif id == 1441:
			f54eed0(p, index, z)
			call("f54f0d0", p, 800)
		var count: = f545730(p, z, 1419)
		if count != 0:
			f54eed0(p, f401ad0(1419), z)
			f54ef90(p, f545730(p, z, 1419) * 500)
		if f545620(p, z, 735) != 0:
			var damage: = f547c60(p, z)
			f54eed0(p, f401ad0(735), z)
			f54e250(p, z, 1)
			f54ef90(p, damage)
		if f545620(p, z, 1170) != 0:
			var damage: = f547c60(p, z)
			f54eed0(p, f401ad0(1170), z)
			call("f54f0d0", 1 - p, f545620(p, z, 1170) * f53fbd0(damage))
	call("f56e460", p)
	for z in range(5, 11):
		var a: = DuelMem.zone(owner, z)
		var index: = m.u16(a) & 4095
		if index == 0 or (m.u8(a + 6) & 2) == 0 or (m.u8(a + 143) & 4) != 0: continue
		var count: = f545730(p, z, 1417)
		if count > 0:
			f54ef00(p, f401ad0(1417))
			f54ef90(p, count * 500)
		var id: = f401a70(index)
		if id == 1131:

			if p > 99 and m.u16(DuelMem.pl(owner)) != 0:
				f54eed0(p, index, z)
				issue((32768 if p != 0 else 0) | 67, 100, 1, 0)
		elif id == 1311:
			f54eed0(p, index, z)
			f54ef90(p, 500)
	for z in range(5, 10):
		var a: = DuelMem.zone(( - p - 1) & 1, z)
		var index: = m.u16(a) & 4095
		if index == 0 or (m.u8(a + 6) & 2) == 0 or (m.u8(a + 143) & 4) != 0: continue
		var id: = f401a70(index)
		if id == 1068 or (id == 1093 and f544f30(p) != -1):
			f54eed0(1 - p, index, z)
			call("f54f0d0", p, 1000)
		elif id == 1302 or id == 1311:
			f54eed0(1 - p, index, z)
			f54ef90(p, 500)
	var grave_count: = f544a00(p, 1446)
	if grave_count > 0:
		f54eed0(p, f401ad0(1446), 14)
		call("f54f0d0", p, f544a00(p, 1446) * 200)
	return 0


func f577000(id: int) -> int:
	match id & 65535:
		1420: return 1000
		1099: return 2000
		1154: return 700
		1424: return 500
	return 0


func f577670() -> int:
	var p: = m.u8(10564594) & 1
	var other: = 1 - p
	var flags: = DuelMem.pl(p) + 12
	if (m.u32(flags) & 2) != 0:
		m.set_u32(flags, m.u32(flags) & 4294967293)
		return 1
	var st: = m.u8(10564604)
	match st:
		0, 21:
			if st == 0: issue((p << 15) | 81, 0, 0, 0)
			m.set_u8(10564604, 20)
			return 0
		1:
			f5770d0(p)
			m.set_u32(10564604, m.u32(10564604) & 255)
		2:
			if f56def0(p) == 0: return 0
			m.set_u32(10564604, m.u32(10564604) & 255)
		3:
			if (m.u8(DuelMem.pl(p) + 18) & 224) != 0:
				issue((p << 15) | 75, 0, 0, 0)
				var tmp: = m.local(4)
				m.set_u32(tmp, 0)
				if f543330(p) > 0 and f54daf0(p, 1405, tmp) != 0:
					f54eed0(p, f401ad0(1405), 14)
					call("f57cb60", p, tmp, 1, 1, 32, 14, p)
					return 0
			m.set_u32(10564604, m.u32(10564604) & 16777215)
		4:
			while m.u8(10564606) < m.u8(DuelMem.pl(p) + 6):
				var i: = m.u8(10564606)
				if m.s16(10561016 + p * PS + i * 4) == 1026:
					f54ef00(p, f401ad0(964))
					issue((p << 15) | 207, i, 1, 0)
					return 0
				m.set_u32(10564604, (m.u32(10564604) & 65535) | ((i + 1) << 16))
			m.set_u32(10564604, m.u32(10564604) & 255)
		5:
			if f542f30(other, 1161) == 0 or m.u16(DuelMem.pl(other)) < 500 or m.u8(DuelMem.pl(p) + 2) == 0:
				m.set_u8(10564604, 7)
				return 0
			f53e760(other, 15, 1161, f542da0(other, 1161))
		6:
			if m.u8(10564648) != 0:
				issue((other << 15) | 67, 500, 1, 0)
				f53baa0(((f542da0(other, 1161) & 31 | other << 15 | 1152) << 16) | f401ad0(1161), 0)
				m.set_u8(10564604, 5)
				return 0
			m.set_u8(10564604, 7)
			return 0
		7:
			if f543010(other, 1517) == 0 or f5431f0(p, 1, 0) < 1:
				m.set_u16(10564604, 1289)
				return 0
			f53e760(other, 15, 1517, f543070(other, 1517))
		8:
			if m.u8(10564648) != 0: f53baa0(((f542e00(other, 1517) & 31 | other << 15 | 1088) << 16) | f401ad0(1517), 0)
			m.set_u16(10564604, 1289)
			return 0
		9:
			while m.u8(10564605) < 10:
				var z: = m.u8(10564605)
				var a: = DuelMem.zone(p, z)
				if (m.u32(a) & 4095) != 0 and (m.u8(a + 6) & 2) != 0 and (m.u16(a + 142) & 1024) == 0 and f401a70(m.u16(a) & 4095) == 1426 and f543330(p) > 0:
					f54eed0(p, m.u16(a) & 4095, z)
					issue((p << 15) | 165, f543360(p), 3, 0)
					m.set_u16(10564604, ((z + 1) << 8) | st)
					return 0
				m.set_u16(10564604, ((z + 1) << 8) | st)
		10:
			for z in range(5):
				var a: = DuelMem.zone(p, z)
				if (m.u16(a) & 4095) != 0 and (m.u8(a + 6) & 2) != 0 and f401a70(m.u16(a) & 4095) == 731 and f551cb0(p, z, 2) != 0:
					f53baa0(((z & 31 | p << 15 | 1088) << 16) | f401ad0(731), 0)
			m.set_u32(10564604, m.u8(10564604))
		11:
			if p == 0:
				while m.u8(10564605) < 11:
					var z: = m.u8(10564605)
					if f577040(0, z) != 0:

						dialog_format(250, [{"card": m.u32(DuelMem.zone(0, z)) & 4095}])
						f540d60(1, 0)
						m.set_u8(10564604, 12)
						return 0
					m.set_u16(10564604, ((z + 1) << 8) | st)
			m.set_u8(10564604, 100)
			return 0
		12:
			var z: = m.u8(10564605)
			var a: = DuelMem.zone(p, z)
			if m.u16(10576248) != 0:
				if (m.u8(a + 6) & 2) == 0: issue((p << 15) | 145, z, 0, 0)
				f53baa0(((z & 31 | p << 15 | 1088) << 16) | (m.u32(a) & 4095), 0)
			m.set_u8(10564605, z + 1)
			m.set_u8(10564604, 11)
			return 0
		20:
			for z in range(11):
				var a: = DuelMem.zone(p, z)
				if (m.u16(a) & 4095) == 0 or (m.u8(a + 6) & 2) == 0 or (m.u8(a + 143) & 4) != 0 or f401a70(m.u16(a) & 4095) != 1536: continue
				var die: = rng.rand() % 6 + 1
				f54eed0(p, f401ad0(1536), z)
				issue((p << 15) | 228, die, z, 0)
				for owner in range(2):
					for monster in range(5):
						var target: = DuelMem.zone(owner, monster)
						if (m.u32(target) & 4095) == 0 or (m.u8(target + 6) & 2) == 0: continue
						var prop: = f401a20(m.u16(target) & 4095)
						var kind: = (prop >> 20) & 31
						var level: = 10 if kind == 24 else (0 if kind > 20 and kind < 24 else ((prop >> 25) & 15))
						if level == die or (level > 5 and die == 6): f54e250(owner, monster, 1)
			m.set_u8(10564604, 1)
			return 0
		100, 101:
			if st == 100:
				m.set_u8(10564604, 101)
				m.set_u8(10564605, 0)
			while m.u8(10564605) < 10:
				var z: = m.u8(10564605)
				var a: = DuelMem.zone(p, z)
				if (m.u32(a) & 4095) != 0 and (m.u8(a + 6) & 2) != 0:
					var id: = f401a70(m.u16(a) & 4095)
					if id in [1420, 1099, 1154, 1424]:
						if f577000(id) <= m.u16(DuelMem.pl(p)):
							m.set_u8(10564604, 110)
							return 0
						f54e250(p, z, 1)
					elif id == 1146 or id == 1431:
						if f543400(p, -1 if id == 1146 else z) > 0:
							m.set_u8(10564604, 120)
							return 0
						if id == 1146: f54e250(p, z, 1)
				m.set_u16(10564604, ((z + 1) << 8) | 101)
		102:
			for z in range(5):
				var a: = DuelMem.zone(p, z)
				if (m.u32(a) & 4095) != 0 and (m.u8(a + 6) & 2) != 0 and f401a70(m.u16(a) & 4095) == 82: f56db20(p, z)
			f56dc40(p)
			for z in range(5, 10):
				var a: = DuelMem.zone(p, z)
				if (m.u32(a) & 4095) != 0 and (m.u8(a + 6) & 2) != 0 and f401a70(m.u16(a) & 4095) in [1046, 1060]: issue((p << 15) | 139, z, 1, 0)
		110:
			var z: = m.u8(10564605)
			var index: = m.u16(DuelMem.zone(p, z)) & 4095
			var id: = f401a70(index)
			var cost: int = f577000(id)
			if p == 0:

				dialog_format(232, [{"card": index}, {"d": cost}])
				f540d60(1, 0)
			else:
				m.set_u16(10576248, 1 if (7000 < m.u16(10561176) if id == 1099 else cost + 1000 < m.u16(10561176)) else 0)
			f54eed0(p, index, z)
		111:
			var z: = m.u8(10564605)
			if m.u16(10576248) == 0: f54e250(p, z, 1)
			else: issue((p << 15) | 67, f577000(f401a70(m.u16(DuelMem.zone(p, z)) & 4095)), 1, 0)
			m.set_u8(10564605, z + 1)
			m.set_u8(10564604, 101)
			return 0
		120:

			var z: = m.u8(10564605)
			dialog_format(233, [{"card": m.u32(DuelMem.zone(p, z)) & 4095}])
			f540d60(1, 0)
		121:
			if m.u16(10576248) == 0:
				f54e250(p, m.u8(10564605), 1)
				m.set_u8(10564605, m.u8(10564605) + 1)
				m.set_u8(10564604, 101)
				return 0
			f5417e0(236)
		122:

			if f57a060(240) == 0 or f579890() == 0: return 0
			f54ea40(m.u32(10576292), m.u32(10576300))
			m.set_u8(10564605, m.u8(10564605) + 1)
			m.set_u8(10564604, 101)
			return 0
		_: return 1
	m.set_u8(10564604, m.u8(10564604) + 1)
	return 0



func f575f80(p: int) -> int:
	for z in range(5):
		var a: = DuelMem.zone(p & 1, z)
		var index: = m.u16(a) & 4095
		if index != 0 and (m.u8(a + 6) & 2) != 0 and f401a70(index) == 22:
			f54eed0(p, index, z)
			f54e420(p, z, 0)
	return 0


func f5761c0(p: int) -> int:
	var vulnerable: = false
	for z in range(5):
		var a: = DuelMem.zone(p & 1, z)
		var index: = m.u16(a) & 4095
		if index == 0 or (m.u8(a + 6) & 2) == 0: continue
		var prop: = f401a20(index)
		var kind: = (prop >> 20) & 31
		if kind == 24: continue
		if (kind < 21 or kind > 24) and ((prop >> 25) & 15) > 3: continue
		if (m.u8(a + 7) & 128) == 0: vulnerable = true
	if f542f30(0, 1322) == 0 and f542f30(1, 1322) == 0:
		vulnerable = false
	elif vulnerable:
		issue((32768 if p != 0 else 0) | 30, 1322, 1, 0)
	for z in range(5):
		var a: = DuelMem.zone(p & 1, z)
		var index: = m.u16(a) & 4095
		if index == 0 or (m.u8(a + 6) & 2) == 0: continue
		var prop: = f401a20(index)
		var kind: = (prop >> 20) & 31
		var eligible: = kind != 24 and ((kind >= 21 and kind < 24) or ((prop >> 25) & 15) < 4)
		if eligible and (m.u8(a + 7) & 128) == 0 and vulnerable:
			f54e250(p, z, 1)
		else:
			issue((32768 if p != 0 else 0) | 168, z, 1, 0)
	return 0


func f575ff0(p: int) -> int:
	match m.u8(10564606):
		0:
			if m.u16(DuelMem.pl(p & 1)) > 499 and f543330(1 - p) != 0:
				while m.u8(10564607) < 5:
					var a: = DuelMem.zone(p & 1, m.u8(10564607))
					if (m.u16(a) & 4095) != 0 and (m.u8(a + 6) & 2) != 0 and f401a70(m.u16(a) & 4095) == 552:
						m.set_u8(10564606, 1 if p == 0 else 2)
						if p != 0: m.set_u16(10576248, 1)
						return 0
					m.set_u8(10564607, m.u8(10564607) + 1)
			return 1
		1:

			dialog_format(228, [{"card": f401ad0(552)}])
			f540d60(1, 0)
		2:

			if m.u16(10576248) != 0:
				issue((32768 if p != 0 else 0) | 67, 500, 1, 0)
				f53baa0(f401ad0(552) | ((m.u8(10564607) & 31 | p << 15 | 2112) << 16), 0)
			m.set_u8(10564607, m.u8(10564607) + 1)
			if m.u8(10564607) < 5:
				m.set_u8(10564606, 0)
				return 0
		_: return 1
	m.set_u8(10564606, m.u8(10564606) + 1)
	return 0


func f572fc0(p: int) -> int:
	var flags: = m.u32(10556608)
	if (flags & 32) == 0:
		m.set_u32(10556608, flags | 32)
		var attacker: = (flags >> 1) & 1
		var count: = f542f30(attacker, 1063)
		if count > 0:
			issue((32768 if attacker != 0 else 0) | 30, 1063, 0, 0)
			f54f4c0(p, count, 1)
		count = f542f30(1, 1066) + f542f30(0, 1066)
		if count > 0:
			issue((32768 if p != 0 else 0) | 30, 1066, 1, 0)
			issue((32768 if p != 0 else 0) | 67, count * 500, 1, 0)
	return 1


func f573090(p: int) -> int:
	var flags: = m.u32(10556608)
	var defender: = (flags >> 1) & 1
	match m.u8(10564596):
		0:
			for owner in range(2):
				var target: = (flags >> (8 if owner == p else 11)) & 7
				var player: = (flags >> (0 if owner == p else 1)) & 1
				m.set_u16(10556932 + owner * 2, f5431b0(owner))
				m.set_u16(10556936 + owner * 2, m.u16(DuelMem.zone(player, target) + 4))
		1:
			if f542f30(defender, 1424) != 0:
				f53baa0(((f542da0(defender, 1424) & 31 | defender << 15 | 8224) << 16) | f401ad0(1424), 0)
				m.set_u8(10564596, 4)
				return 0
		2, 4:
			if f571d90(p) != 0:
				m.set_u8(10564596, 0)
				if f571810(p, (m.u32(10556608) >> 8) & 7, 0) == 0:
					m.set_u16(10564594, (m.u16(10564594) & 33023) | 128)
				else:
					present("battle_cursor", {"zone": (m.u32(10556608) >> 8) & 7})
					m.set_u16(10564594, (m.u16(10564594) & 33151) | 256)
				return 0
			if m.u8(10564596) == 4: return 1
		3:
			f56a380(defender, 16, ((((flags >> 11) & 7) << 8 | defender) << 16) | (((flags >> 8) & 7) << 8) | (p & 255))
		_: return 1
	m.set_u8(10564596, m.u8(10564596) + 1)
	return 0


func f572b00(p: int) -> int:
	var flags: = m.u32(10556608)
	var z: = (flags >> 8) & 7
	match m.u8(10564596):
		0:
			if (flags & 16) != 0: return 1
			if f571810(p, z, 1) == 0:
				issue((32768 if p != 0 else 0) | 53, z, 1, 0)
				m.set_u16(10564594, (m.u16(10564594) & 33023) | 128)
				return 0
			for owner in range(2):
				var player: = (flags >> (0 if owner == p else 1)) & 1
				var target: = (flags >> (8 if owner == p else 11)) & 7
				m.set_u16(10556932 + owner * 2, f5431b0(owner))
				m.set_u16(10556936 + owner * 2, m.u16(DuelMem.zone(player, target) + 4))
			m.set_u8(10556608, m.u8(10556608) | 16)
			var id: = f401a70(m.u16(DuelMem.zone(p & 1, z)) & 4095)
			if id == 744 or id == 761:
				if p == 0:
					f5417e0(224)
					m.set_u8(10564596, 100)
					return 0
				var tribute: int = call("f57ceb0", z, 0)
				if tribute < 0:
					f5715c0(p, z)
					m.set_u8(10564596, 0)
					var phase: = m.u16(10564594)
					m.set_u16(10564594, phase ^ (((phase & 65408) + 1024 ^ phase) & 32640))
					return 0
				f54ea40(p, tribute)
			elif id == 366:
				if p == 0:

					f5417e0(56)
					f540d60(7, 0)
				else:
					m.set_u16(10576248, 0)
				m.set_u8(10564596, 200)
				return 0
			elif id == 550:
				issue((32768 if p != 0 else 0) | 67, 1000, 1, 0)
			elif id in [726, 727, 728, 766]:
				issue((32768 if p != 0 else 0) | 67, 500, 1, 0)
		100:
			if f57a060(240) != 0 and z != m.u32(10576300) and f579890() != 0:
				f54ea40(p, m.u32(10576300))
				m.set_u8(10564596, 101)
			return 0
		101:
			if f571d90(p) == 0: return 1
			m.set_u8(10564596, 0)
			if f571810(p, (m.u32(10556608) >> 8) & 7, 0) != 0:
				present("battle_cursor", {"zone": (m.u32(10556608) >> 8) & 7})
				m.set_u16(10564594, (m.u16(10564594) & 33151) | 256)
			else:
				m.set_u16(10564594, (m.u16(10564594) & 33023) | 128)
			return 0
		200:

			var coin: = rng.rand() & 1
			issue((32768 if p != 0 else 0) | 224, m.u16(10576248), coin, z)
			if coin != m.u16(10576248): issue((32768 if p != 0 else 0) | 67, (m.u16(DuelMem.pl(p & 1)) * 5 + 4) / 10, 1, 0)
	return 1




func f576e40() -> int:
	var st: = m.u8(10564604)
	if st == 0:
		issue(82, 0, 0, 0)
		m.set_u8(10564616, m.u8(10564616) & 252)
		m.set_u8(10564604, st + 1)
		return 0
	if st == 10:
		if f571d30(m.u8(10564594) & 1) == 0:
			f5417e0(230)
			f540d60(1, 0)
			m.set_u8(10564604, st + 1)
			return 0
		f5417e0(229)
		f540d60(3, 2)
		m.set_u8(10564604, 20)
		return 0
	if st == 11:
		if m.u16(10576248) != 0:
			return 1
		m.set_u8(10564604, 1)
		return 0
	if st == 20:
		if m.u16(10576248) == 0:
			m.set_u8(10564610, m.u8(10564610) & 254)
			m.set_u16(10564594, m.u16(10564594) & 32895)
			m.set_u8(10564604, st + 1)
			return 0
		if m.u16(10576248) == 1:
			return 1
		m.set_u8(10564604, 1)
		return 0
	if st == 21:
		if f575e50(m.u8(10564594) & 1) != 0:
			if (m.u8(10564610) & 1) != 0:
				return 1
			m.set_u8(10564604, 1)
		return 0
	if f571530() == 0:
		if (m.u32(10556584) & 258) != 0:
			m.set_u8(10564604, 10)
		var button: = f4613d0()
		if button == 3:
			m.set_u8(10564610, m.u8(10564610) & 254)
			m.set_u16(10564594, m.u16(10564594) & 32895)
			m.set_u8(10564604, 21)
			return 0
		if button == 5:
			return 1
	return 0


func f576350() -> int:
	var p: = m.u8(10564594) & 1
	var other: = 1 - p
	var st: = m.u8(10564604)
	match st:
		0:
			issue((p << 15) | 85, 0, 0, 0)
			m.set_u32(10564604, m.u32(10564604) & 65535)
			f56a380(other, 3, 0)
		1:
			if f575ff0(p) == 0: return 0
			if (m.u8(DuelMem.pl(p) + 8) & 64) != 0: issue((p << 15) | 71, 0, 0, 0)
			f575f80(p)
		2:
			f5761c0(p)
			m.set_u16(10564604, 1283)
			return 0
		3:
			while m.u8(10564605) < 10:
				var z: = m.u8(10564605)
				var a: = DuelMem.zone(p, z)
				if (m.u32(a) & 4095) != 0 and (m.u8(a + 6) & 2) != 0 and f401a70(m.u16(a) & 4095) == 71:
					if (m.u8(a + 143) & 4) == 0 and f542f30(0, 1537) == 0 and f542f30(1, 1537) == 0 and (m.u8(10564589) & 1) == 0 and m.s8(10564588) >= 0:
						issue((p << 15) | 139, z, 1, 0)
						m.set_u16(10564604, ((z + 1) << 8) | st)
						return 0
				m.set_u16(10564604, ((z + 1) << 8) | st)
			m.set_u16(10564604, 1284)
			return 0
		4:
			while m.u8(10564605) <= 9:
				var z: = m.u8(10564605)
				var a: = DuelMem.zone(other, z)
				if (m.u32(a) & 4095) != 0 and (m.u8(a + 6) & 2) != 0:
					var id: = f401a70(m.u16(a) & 4095)
					if id == 347 or id == 1230:
						issue((other << 15) | 139, z, 1, 0)
						if (m.u8(a + 6) & 60) > (7 if id == 347 else 3): f54e250(other, z, 1)
						m.set_u8(10564605, z + 1)
						return 0
					if id == 1528 and f543570(other) >= 0 and (m.u8(a + 143) & 4) == 0:
						f53baa0(((z & 31 | other << 15 | 2176) << 16) | f401ad0(1528), 0)
						m.set_u8(10564605, z + 1)
						return 0
				m.set_u16(10564604, ((z + 1) << 8) | st)
		5:
			if f543010(other, 1519) != 0 and f5431f0(p, 1, 0) > 0:
				f53e760(other, 15, 1519, f543070(other, 1519))
			else:
				m.set_u8(10564604, 10)
				return 0
		6:
			if m.u8(10564648) != 0: f53baa0(((f542e00(other, 1519) & 31 | other << 15 | 1088) << 16) | f401ad0(1519), 0)
			m.set_u8(10564604, 10)
			return 0
		10:


			m.set_u8(10564605, 0)
			while m.u8(10564605) < 5:
				var z: = m.u8(10564605)
				var a: = DuelMem.zone(p, z)
				if (m.u32(a) & 4095) != 0 and (m.u8(a + 6) & 2) != 0:
					var link: = f545890(p, z, 1548)
					if link >= 0:
						var ref: = m.u16(a + 8 + link * 2)
						var owner: = ref & 1
						var target: = ref >> 8
						var equipped: = DuelMem.zone(owner, target)
						if (m.u8(equipped + 143) & 4) == 0:
							issue((32768 if (ref & 255) != 0 else 0) | 139, target, 1, 0)
							if (m.u8(equipped + 6) & 60) > 3:
								f54eed0(ref & 255, f401ad0(1548), target)
								f54e420(ref & 255, target, 0)
								m.set_u8(10564604, 11)
								return 0
				m.set_u16(10564604, ((z + 1) << 8) | st)
			m.set_u8(10564604, 20)
			return 0
		11:
			f54e250(p, m.u8(10564605), 1)
			m.set_u8(10564604, 10)
			return 0
		20:

			for i in range(m.u8(DuelMem.pl(p) + 4)):
				var card: = m.u32(10560056 + p * PS + i * 4)
				if (card & 8388608) != 0: issue((p << 15) | 210, card & 65535, card >> 16, 0)
		21:
			if (m.u8(DuelMem.pl(p) + 19) & 1) != 0:
				issue((p << 15) | 76, 0, 0, 0)
				if f5431f0(other, 1, 0) > 0:
					f53baa0(f401ad0(1514) | (p << 31) | 644743168, 0)
		22:
			if (m.u8(DuelMem.pl(other) + 19) & 1) != 0:
				issue((other << 15) | 76, 0, 0, 0)
				if f5431f0(p, 1, 0) > 0: f53baa0(f401ad0(1514) | (other << 31) | 644743168, 0)
		_:
			if f542f30(0, 1427) < 1 and f542f30(1, 1427) < 1 and m.u8(DuelMem.pl(p) + 2) > 6:
				f53e830(p, m.u8(DuelMem.pl(p) + 2) - 6, 0, 0)
			return 1
	m.set_u8(10564604, m.u8(10564604) + 1)
	return 0


func f574c50(p: int) -> int:
	var flags: = m.u32(10556608)
	var owner: = (flags >> 1) & 1
	if (flags & 8) != 0:
		var index: = flags >> 16
		var allowed: int = call("f551c40", owner, index, (flags >> 11) & 7)
		if (f401a70(index) != 762 or (m.u8(10556624 - p * 6) & 8) == 0) and allowed != 0:
			issue((32768 if owner != 0 else 0) | 173, f401a70(index), 1, 0)
			f53baa0((((flags & 14336) | owner << 26 | 19005440) << 5 | index) & 4294967295, 0)
	return 1


func f575750(p: int) -> int:
	var flags: = m.u32(10556608)
	var owner: = (flags >> 1) & 1
	if f53d730(1) != 0: return 1
	f56e1c0(owner, (flags >> 11) & 7)
	var active: = f542f30(p, 1538) != 0 or f542f30(owner, 1538) != 0
	var target: = (flags >> 8) & 7
	if f571810(p, target, 0) == 0:
		if active:
			issue((32768 if p != 0 else 0) | 30, 1538, 1, 0)
			return 1
	elif active:
		for z in range(5):
			if z != target and f571810(p, z, 0) != 0:
				issue((32768 if p != 0 else 0) | 53, z, 1, 0)
	m.set_u8(10564596, 0)
	m.set_u16(10564594, (m.u16(10564594) & 33023) | 128)
	return 0



func f575880(p: int) -> int:
	match m.u8(10564596):
		0:
			for z in range(5):
				var a: = DuelMem.zone(p & 1, z)
				var index: = m.u16(a) & 4095
				var flags: = m.u16(a + 6)
				if index != 0 and f401a70(index) == 1344 and (flags & 4096) == 0 and (flags & 1) == 0 and (flags & 2) != 0:
					f54eed0(p, index, z)
					call("f54e660", p, z, 0, 0)
				for owner in range(2):
					if f545810(owner, z, 1182) != 0:
						f54ef00(owner, f401ad0(1182))
						f54e250(owner, z, 1)
			m.set_u8(10564596, 1)
			return 0
		1:
			for owner in range(2):
				for i in range(m.u8(DuelMem.pl(owner) + 4)):
					var card: = m.u32(10560056 + owner * PS + i * 4)
					if (card & 16777216) != 0:
						var z: = (card >> 25) & 7
						var target: = DuelMem.zone(1 - owner, z)
						var enabled: = (m.u8(target + 6) & 2) != 0 and (m.u16(target) & 4095) != 0 and f543570(1 - owner) >= 0 and f401a70(m.u16(target) & 4095) == 1327
						f56e350(owner, i, 1 if enabled else 0)
						return 0
			m.set_u8(10564596, 2)
			return 0
		2, 3:
			if m.u8(10564596) == 2:
				m.set_u8(10564596, 3)
				m.set_u8(10564597, 0)
				m.set_u8(10564598, 0)
			var owner: = m.u8(10564597)
			var i: = m.u8(10564598)
			while owner < 2:
				while i < m.u8(DuelMem.pl(owner & 1) + 4):
					var card: = m.u32(10560056 + (owner & 1) * PS + i * 4)
					if (card & 268435456) != 0 and (card & 4095) != 0:
						m.set_u8(10564597, owner)
						m.set_u8(10564598, i)
						m.set_u8(10564596, 5)
						return 0
					i += 1
				owner += 1

				i = m.u8(10564598)
			m.set_u8(10564596, 4)
			return 0
		5:
			if f543360(1 - m.u8(10564597)) != -1:
				f54ef00(p, f401ad0(1340))
				m.set_u8(10564596, 6)
				return 0
			issue((32768 if m.u8(10564597) != 0 else 0) | 218, m.u8(10564598), 1, 0)
		6:
			var owner: = 1 - m.u8(10564597)
			if owner != 0 and (m.u8(10576257) & 1) == 0:
				m.set_u8(10564648, 1)
				m.set_u8(10564596, 8)
				return 0
			var card: = m.u16(10560056 + (m.u8(10564597) & 1) * PS + m.u8(10564598) * 4)
			f53e760(owner, 18, card & 4095, 0)
			m.set_u8(10564596, 7)
			return 0
		7:
			var owner: = m.u8(10564597)
			var i: = m.u8(10564598)
			if m.u8(10564648) != 0:
				var a: = 10560056 + (owner & 1) * PS + i * 4
				issue((32768 if owner != 0 else 0) | 211, m.u16(a), m.u16(a + 2), 0)
				f541cb0(10564600, a)
				m.set_u8(10564596, 8)
				return 0
			issue((32768 if owner != 0 else 0) | 218, i, 1, 0)
		8:
			m.set_u32(10564600, m.u32(10564600) & 4026531839)
			call("f57cc50", 1 - m.u8(10564597), 10564600, 1, 32, 14, m.u8(10564597))
		_:
			var a: = DuelMem.pl(p & 1)
			if (m.u8(a + 8) & 64) != 0:
				issue((32768 if p != 0 else 0) | 71, 0, 0, 0)
				m.set_u16(10564594, m.u16(10564594) & 32895)
				m.set_u8(10564596, 0)
				return 0
			m.set_u8(a + 16, m.u8(a + 16) | 1)
			return 1
	m.set_u8(10564598, m.u8(10564598) + 1)
	m.set_u8(10564596, 3)
	return 0


func f575d50(p: int) -> int:
	for owner in range(2):
		for z in range(5):
			var a: = DuelMem.zone(owner, z)
			if (m.u32(a) & 4095) == 0: continue
			if (m.u16(a + 142) & 1) != 0:
				f54e250(owner, z, 1)
				return 0
			if (m.u16(a + 142) & 2) != 0:
				var slot: = f543360(1 - owner)
				var source: = (z << 8) | owner
				issue((32768 if p != 0 else 0) | 164, source, 0, 0)
				if slot >= 0: f54d570(p, source, (slot << 8) | (1 - owner))
				else: f54e250(owner, z, 1)
				return 0
	return 1


func _m_hover_index() -> int:
	var p: = m.u32(10576292) & 1
	var loc: = m.u32(10576296)
	var n: = m.u32(10576300)
	if loc in [0, 5, 10]: return m.u16(DuelMem.zone(p, loc + n)) & 4095
	var bases: = {11: 10559416, 12: 10560376, 13: 10559736, 14: 10560056, 15: 10560696}
	if bases.has(loc): return m.u16(int(bases[loc]) + p * 3412 + n * 4) & 4095
	return 0

func f5712b0() -> int:
	var index: = _m_hover_index()
	if f583e00(index) != 0: return 0
	if ((m.u32(10556596) >> 10) & 3) != 2:
		if (m.u8(10564594) & 1) != 0: return f571080(0, index)
		return f5710d0(0, 0, index)
	var mask: = f5710d0(1, 0, index)
	return mask | f571080(mask, index)

func f571330(p: int, loc: int) -> int:
	var index: = _m_hover_index()
	if loc == 13 and f583e00(index) == 0: return 0
	if loc not in [12, 13, 14, 15]: return 0
	if loc in [12, 13] and p != 0 and f583e00(index) == 0: return 0
	m.set_u8(10564616, m.u8(10564616) & ~ 1)
	m.set_u8(10564620, 0)
	m.set_u16(10564618, 0)
	if f579890() != 0:

		f407580(p, loc, 0, 0)
	return 0

func f5713b0() -> int:
	var p: = m.u32(10576292)
	var loc: = m.u32(10576296)
	var index: = _m_hover_index()
	var eligible: = false
	if loc in [0, 5, 10]:
		eligible = index != 0 and (p == 0 or (m.u8(DuelMem.zone(p & 1, loc + m.u32(10576300)) + 6) & 2) != 0)
	elif loc == 11: eligible = (p == 0 or f5450e0(p) != 0) and index != 0
	if eligible:
		m.set_u8(10564620, 0)
		var mask: = f5712b0()
		m.set_u16(10564618, mask)
		m.set_u8(10564616, (m.u8(10564616) & ~ 1) | int(mask != 0))
		return 1
	if loc == 13 and f583e00(index) == 0 and p == 0 and f579890() != 0:
		m.set_u8(10564616, m.u8(10564616) | 1)
		m.set_u8(10564620, 0)
		m.set_u16(10564618, 256)
		present("card_actions", {"mask": 256})
		return 1
	if loc in [12, 13, 14, 15]: f571330(p, loc)
	return 0

func f571510() -> int:
	if f5713b0() == 0:
		m.set_u8(10564616, m.u8(10564616) & ~ 1)
		m.set_u8(10564620, 0)
		m.set_u16(10564618, 0)
	return 0



func f571530() -> int:
	if (m.u8(10564616) & 2) == 0:
		f583e00(0)
		if f5407e0() == 0 or (m.u8(10556584) & 2) != 0:
			m.set_u8(10564616, m.u8(10564616) & 254)
			m.set_u8(10564620, 0)
			f540bb0()
			return 0
		if f53a160() != 0 or (m.u8(10564616) & 1) == 0:
			m.set_u8(10564620, 0)
			f540bb0()
			f571510()
		f53a130()
		if (m.u8(10564616) & 1) == 0:
			m.set_u8(10564620, 0)
			f540bb0()
		else:
			f53a1a0()
		if (m.u8(10564616) & 2) == 0:
			return 1
	invoke_original(5481472)
	return 1

func f570850(index: int, z: int, p: int = -1) -> int:
	if p < 0: p = m.u32(10576292)
	var id: = f401a70(index)
	var allowed: = (m.u16(DuelMem.zone(p & 1, z) + 6) >> 12) & 1
	if id in [88, 261, 511]: allowed = int(f543400(p, z if id == 261 else -1) > 0)
	elif id in [81, 390, 365]:
		allowed = 0
		if f545620(p, z, 651 if id == 365 else 657) != 0:
			var wanted: = 741 if id == 81 else (391 if id == 390 else 368)
			for n in range(m.u8(DuelMem.pl(p) + 3)):
				if f401a70(m.u16(10559736 + p * 3412 + n * 4) & 4095) == wanted and f542f30(0, 1418) < 1 and f542f30(1, 1418) < 1: return 1
	elif id == 416 or id == 579:
		allowed = f551cb0(p, z, 2) if (m.u8(10564594) & 14) == 2 else 0
	elif id == 1513:
		if allowed != 0:
			for n in range(m.u8(DuelMem.pl(p) + 4)):
				if ((f401a20(m.u16(10560056 + p * 3412 + n * 4) & 4095) >> 20) & 31) < 21: return 1
		allowed = 0
	elif id == 730 or id == 1334:
		var enabled: = allowed
		allowed = 0
		if f5451f0(p, z) == -1 and f543570(p) != -1:
			for target in range(5):
				if f54f910(index, 1 - p, target) != 0:
					allowed = enabled
					break
	elif id in [15, 401, 419, 428, 505, 742, 845, 1112, 1430, 1432, 1433, 1439, 1442, 1444, 1510]: allowed = f551cb0(p, z, 0)
	else: return 0
	if allowed != 0:
		return allowed

	if (f541950(index) & 65535) != 0:
		f4437a0(4)
	return 0

func f570cb0(index: int, p: int) -> int:
	var z: = m.u32(10576300)
	if ((m.u32(10556596) >> 10) & 3) != 2 and p != 0: return 0
	var phase: = (m.u8(10564594) >> 1) & 7
	var face: = m.u16(DuelMem.zone(p & 1, z) + 6)
	if phase == 1:
		if (face & 2) != 0 and f401a70(m.u16(DuelMem.zone(p & 1, z)) & 4095) in [416, 579] and f551cb0(p, z, 2) != 0: return 8
		return 0
	if phase == 2 or phase == 4:
		var mask: = 0
		if f544100(p, z) == 0:

			if (m.u8(DuelMem.zone(p & 1, z) + 7) & 2) != 0:
				f4437a0(3)
		else:
			if (face & 2) == 0:
				if (face & 1) == 0: mask = 32
				if f56e600(0) != 0: mask |= 2
			else: mask = 32 if (face & 1) == 0 else 64
		if (face & 2) != 0 and f570850(index, z, p) != 0: mask |= 8
		return mask
	if phase == 3:
		if (m.u16(10557786 + (p & 1) * 3412) & (1 << (z & 31))) == 0:
			if f571810(p, z, 1) == 0:
				f4437a0(7)
				return 0
			return 4

		f4437a0(8)
	return 0

func f570e50(p: int = -1, z: int = -1, index: int = -1) -> int:
	if p < 0: p = m.u32(10576292)
	if z < 0: z = m.u32(10576300)
	if index < 0: index = m.u16(DuelMem.zone(p & 1, z + 5)) & 4095
	if p != 0: return 0
	var a: = DuelMem.zone(0, z + 5)
	var type: = (f401a20(index) >> 20) & 31
	var phase: = (m.u8(10564594) >> 1) & 7
	var mask: = 0
	if type == 22:


		if (m.u8(a + 6) & 2) == 0:
			f4437a0(4)
			if (m.u8(a + 143) & 2) != 0:
				var speed: = f53b880(index)
				if ((phase == 2 or phase == 4) and (m.u8(10564594) & 1) == 0) or speed == 5:
					if f53b880(index) == 3:
						f4437a0(10)
					if f551c40(0, index, z + 5) != 0: mask = 8
				elif phase == 3:
					f4437a0(5)
		if phase == 1:
			var id: = f401a70(index)
			if (m.u8(10564594) & 1) == 0:
				if id == 1064 and (m.u8(a + 6) & 2) == 0 and f551cb0(0, z + 5, 2) != 0: mask = 8
			elif id == 1161 and f551cb0(1, z + 5, 2) != 0: mask = 8
	elif type == 21:
		if f401a70(index) in [1428, 1017, 1324, 1532] or (m.u8(a + 6) & 2) == 0:

			f4437a0(4)
			if (m.u8(a + 143) & 2) == 0:
				f4437a0(1)
			elif f551cb0(0, z + 5, 0) != 0:
				mask = 8
	if type > 20 and type < 23 and (m.u16(10557770) & 49152) != 0: mask = 0
	return mask

func f571080(mask: int, index: int) -> int:
	if m.u32(10576296) == 5 and f551990(index) > 1 and m.u32(10576292) == 0: return mask | f570e50(0, m.u32(10576300), index)
	return mask

func f5710d0(opponent: int, mask: int, index: int) -> int:
	var loc: = m.u32(10576296)
	var owner: = m.u32(10576292)
	if loc in [0, 5, 10, 11]:
		if (index & 65535) == 0: return 0
		if owner == 0 or opponent != 0:
			if loc == 0: return mask | f570cb0(index, owner)
			if loc == 11: return mask | int(invoke_original(5702736, [owner, m.u32(10576300), index]))
			return mask | f570e50(owner, 5 if loc == 10 else m.u32(10576300), index)
	elif loc == 12:
		var phase: = (m.u8(10564594) >> 1) & 7
		if f543fc0() == 1547 and (phase == 2 or phase == 4):
			var e: = m.local(20)
			m.clear(e, 20)
			m.set_u16(e, f401ad0(1547))
			if f552e00(e) != 0: return mask | 512
	elif loc == 13: return 128 if (m.u8(10564594) & 14) == 0 else 0
	return mask

func f574d20(p: int) -> int:
	var flags: = m.u32(10556608)
	if flags & 4: return 1
	var defender: = (flags >> 1) & 1
	var source: = (flags >> 8) & 7
	var target: = (flags >> 11) & 7
	var own_index: = m.u16(10556614 + p * 12)
	var other_index: = m.u16(10556626 - p * 12)
	var own_id: = f401a70(own_index)
	var other_id: = f401a70(other_index)
	var own_snapshot: = 10556636 + p * 148
	var other_snapshot: = 10556784 - p * 148
	var own_destroyed: = (m.u8(10556612 + p * 12) & 8) != 0
	var other_destroyed: = (m.u8(10556624 - p * 12) & 8) != 0
	var refs: = (((target << 8) | defender) << 16) | (source << 8) | p
	var state: = m.u8(10564596)
	if state == 1:
		if own_id == 255 or other_id == 255:
			if m.u16(10556940) != 65535: f54cec0(p, source, own_snapshot)
			if m.u16(10556942) != 65535: f54cec0(defender, target, other_snapshot)
			m.set_u16(10556940, 65535)
			m.set_u16(10556942, 65535)
		else:
			if m.u16(10556940) != 65535: f54cf50(defender, p, source, own_snapshot)
			if m.u16(10556942) != 65535: f54cf50(p, defender, target, other_snapshot)
		m.set_u8(10564596, 2)
		return 0
	if state == 2:
		if m.u16(10556940) != 65535 or m.u16(10556942) != 65535: f56a380(defender, 19, m.u16(10556940) | (m.u16(10556942) << 16))
		return 1
	if own_id == 398 or own_id == 392:
		if f583e00(p) == 0:
			f54eed0(p, own_index, source)
			issue((defender << 15) | 151, target, 5, 0)
	elif own_id == 255: f53baa0(((flags & 1792 | p << 23 | 2375680) << 8) | own_index, refs)
	elif own_id == 409:
		if f583e00(p) == 0: f54eed0(p, own_index, source)
	elif own_id == 1523 and other_destroyed and (m.u32(DuelMem.zone(p, source)) & 4095) != 0:
		f54eed0(p, own_index, source)
		f54c860(p, (source << 8) | p, (source << 8) | p, 268)
	m.set_u16(10556940, 65535)
	if own_destroyed:
		_m_battle_destroy(p, source, own_id, own_index, defender, target, other_id, own_snapshot, 10556940, (flags << 14) & 234881024)
	if other_id == 1049:
		if f583e00(p) == 0 and not own_destroyed: f53baa0(((flags & 14336 | defender << 26 | 19005440) << 5) | other_index, refs)
	elif other_id == 255: f53baa0(((flags & 1792 | defender << 23 | 2375680) << 8) | other_index, refs)
	elif other_id == 393:
		if f583e00(p) == 0 and f545c40(p, source) != 7:
			f54eed0(defender, other_index, target)
			issue((p << 15) | 151, source, 3, 0)
	elif other_id == 609:
		if f583e00(p) == 0 and f545c40(p, source) != 2:
			f54eed0(defender, other_index, target)
			issue((p << 15) | 153, source, 1, 0)
	elif other_id == 1201:
		if not other_destroyed and (m.u8(DuelMem.zone(defender, target) + 6) & 1) != 0:
			f54eed0(defender, other_index, target)
			issue((defender << 15) | 127, target, 0, 0)
	elif other_id == 1523 and own_destroyed and (m.u32(DuelMem.zone(defender, target)) & 4095) != 0:
		f54eed0(defender, other_index, target)
		f54c860(defender, (target << 8) | defender, (target << 8) | defender, 268)
	m.set_u16(10556942, 65535)
	if other_destroyed:
		_m_battle_destroy(defender, target, other_id, other_index, p, source, own_id, other_snapshot, 10556942, (flags << 17) & 234881024)
	m.set_u8(10564596, state + 1)
	return 0

func _m_battle_destroy(owner: int, z: int, id: int, index: int, opponent: int, other_z: int, other_id: int, snapshot: int, dest: int, owner_bits: int) -> void :
	if other_id == 761: m.set_u8(DuelMem.pl(opponent) + 8, m.u8(DuelMem.pl(opponent) + 8) | 8)
	if (id == 730 or id == 1334) and f5451f0(owner, z) != -1:
		f54e9e0(owner, z)
		issue((owner << 15) | 166, z, m.u16(snapshot), m.u16(snapshot + 2))
		return
	if other_id != 255 and id != 255:
		if id > 1253 and id < 1257:
			f54eed0(owner, index, z)
			f54c860(owner, index, (other_z << 8) | opponent, 9)
		if other_id == 1327:
			m.set_u32(snapshot, (m.u32(snapshot) | 16777216) & ~ 234881024 | owner_bits)
		elif other_id == 1340: m.set_u32(snapshot, m.u32(snapshot) | 268435456)
	m.set_u16(dest, (z << 8) | owner)

func _m_damage_trigger(p: int, defender: int, source: int, target: int, recipient: int, damage: int, first: bool) -> void :
	var owner: = defender if first else p
	var z: = target if first else source
	var index: = m.u16(10556626 - p * 12) if first else m.u16(10556614 + p * 12)
	var id: = f401a70(index)
	if id in [522, 113, 219]:
		f54eed0(owner, index, z)
		if id == 522: f54f470(recipient, 2)
		elif id == 113: f53e8b0(recipient, 1, 1)
		else: f54f470(owner, 1)
	elif id == 1328 or id == 1511:
		var code: = ((((m.u32(10556608) & 14336) | (defender << 26) | 14811136) << 5) | index) if first else ((((m.u32(10556608) & 1792) | (p << 23) | 1720320) << 8) | index)
		var refs: = (((target << 4) | defender) << 8) | (source << 4) | p
		if not first: refs = (((source << 4) | p) << 8) | (target << 4) | defender
		f53baa0(code, (refs << 16) | damage)

func f574420(p: int) -> int:
	var flags: = m.u32(10556608)
	var defender: = (flags >> 1) & 1
	var source: = (flags >> 8) & 7
	var target: = (flags >> 11) & 7
	var own_damage: = m.u16(10556622 + p * 12)
	var other_damage: = m.u16(10556634 - p * 12)

	var own_prevent: = m.u16(DuelMem.pl(p) + 8) & 3
	var other_prevent: = m.u16(DuelMem.pl(defender) + 8) & 3
	var state: = m.u8(10564596)
	match state:
		0:
			if own_damage != 0 and own_prevent == 0:
				f54efe0(p, own_damage, (source << 8) | p, (target << 8) | defender)
				if p != defender: _m_damage_trigger(p, defender, source, target, p, own_damage, true)
				if f401a70(m.u16(10556614 + p * 12)) == 730 and f5451f0(p, source) != -1 and other_prevent == 0: f54ef90(1 - p, own_damage)
			m.set_u8(10564596, 1)
			return 0
		1:
			if other_damage != 0 and other_prevent == 0 and f545060(defender, 1901) + f545060(defender, 57) != 0:
				m.set_u8(10564596, 10)
			else: m.set_u8(10564596, 2)
			return 0
		2:
			if other_damage != 0 and other_prevent == 0:
				f54efe0(defender, other_damage, (source << 8) | p, (target << 8) | defender)
				if p != defender: _m_damage_trigger(p, defender, source, target, defender, other_damage, false)
				if f401a70(m.u16(10556626 - p * 12)) == 730 and f5451f0(defender, target) != -1 and own_prevent == 0: f54ef90(1 - defender, other_damage)
			m.set_u8(10564596, 3)
			return 0
		10:
			if defender == 0:

				dialog_format(227, [{"card": f401ad0(57)}])
				f540d60(1, 0)
				m.set_u8(10564596, 12)

			elif (m.u8(10576257) & 1) == 0:
				m.set_u16(10576248, 1)
				m.set_u8(10564596, 12)
			else:
				f53ed60(61527, f401ad0(57), 0, 0)
				m.set_u32(10574732, m.u32(10574732) & ~ 2)
				m.set_u8(10564596, 11)
			return 0
		11:
			if (m.u32(10574732) & 2) == 0: return 0
			m.set_u16(10576248, m.u16(10574744))
			m.set_u8(10564596, 12)
			return 0
		12:
			if m.u16(10576248) != 0:
				for n in range(m.u8(DuelMem.pl(defender) + 2)):
					var id: = f401a70(m.u16(10559416 + defender * 3412 + n * 4) & 4095)
					if id == 57 or id == 1901:
						issue((defender << 15) | 114, id, 11, n)
						if f54f880(defender, id) != 0:
							m.set_u16(10556634 - p * 12, 0)
							issue((defender << 15) | 234, 0, 0, 0)
							f56e0b0(defender)
						break
			m.set_u8(10564596, 2)
			return 0
		_:
			for owner in range(2): m.set_u16(DuelMem.pl(owner) + 8, m.u16(DuelMem.pl(owner) + 8) & ~ 1)
			if f401a70(m.u16(10556626 - p * 12)) == 1201 and (m.u8(10556624 - p * 12) & 8) == 0 and (m.u8(DuelMem.zone(defender, target) + 6) & 1) != 0:
				f54eed0(defender, m.u16(10556626 - p * 12), target)
				f54e660(defender, target, 0, 0)
			for owner in range(2):
				var record: = m.u16(10556612 + owner * 12)
				if (record & 64) != 0 and (record & 8) == 0:
					var ref: = ((source << 8) | p) if owner == p else ((target << 8) | defender)
					f54c860(p, f401ad0(1182), ref, 3)
			return 1

func f5736f0(p: int) -> int:
	var flags: = m.u32(10556608)
	var attacker: = flags & 1
	var defender: = (flags >> 1) & 1
	var source: = (flags >> 8) & 7
	var target: = (flags >> 11) & 7
	var source_a: = DuelMem.zone(attacker, source)
	var target_a: = DuelMem.zone(defender, target)
	var state: = m.u8(10564596)
	match state:
		0:
			var id: = f401a70(m.u16(source_a) & 4095)
			if id == 1336 and (m.u8(source_a + 7) & 16) != 0:
				issue((attacker << 15) | 148, source, 0, 0)
			else:
				if id == 1344: issue((attacker << 15) | 148, source, 0, 0)
				issue((attacker << 15) | 53, source, 1, 0)
			for z in range(5, 10):
				var a: = DuelMem.zone(defender, z)
				if (m.u32(a) & 4095) != 0 and (m.u8(a + 6) & 2) != 0 and (m.u16(a + 142) & 1024) == 0 and f401a70(m.u16(a) & 4095) == 1099:
					f54c860(defender, (z << 8) | defender, flags & 1793, 2)
			if (flags & 4) == 0:
				for n in range(m.u16(source_a + 136)):
					var ref: = m.u16(source_a + 8 + n * 2)
					var a: = DuelMem.zone(ref & 1, (ref >> 8) & 255)
					if (m.u8(a + 143) & 4) == 0 and f401a70(m.u16(a) & 4095) == 657:
						f54eed0(ref & 255, m.u16(a) & 4095, ref >> 8)
			m.set_u8(10564596, 1)
			return 0
		1:
			f539ac0(attacker, 0)
			if (flags & 4) == 0 and attacker != defender and (m.u8(target_a + 6) & 2) != 0:
				var id: = f401a70(m.u16(target_a) & 4095)
				if id == 1243 and f401a70(flags >> 16) == 1243 and (m.u8(target_a + 6) & 1) != 0 and f5431b0(attacker) > 1:
					m.set_u8(10564596, 30)
					return 0
				if id > 369 and id < 373 and (m.u8(target_a + 7) & 16) != 0:
					m.set_u8(10564596, 10)
					return 0
				if id == 1522 and f5431b0(defender) > 1:
					m.set_u8(10564596, 20)
					return 0
			m.set_u8(10564596, 2)
			issue((attacker << 15) | 48, m.u16(10556614), m.u16(10556626), 0)
			m.set_u8(10564596, 3)
			return 0
		2:
			issue((attacker << 15) | 48, m.u16(10556614), m.u16(10556626), 0)
			m.set_u8(10564596, 3)
			return 0
		3:
			var a: = (int(m.u16(10556622) != 0) << 2) | ((m.u8(10556612) >> 3 & 1) << 1) | (m.u8(10556612) >> 4 & 1)
			var b: = (int(m.u16(10556634) != 0) << 2) | ((m.u8(10556624) >> 3 & 1) << 1) | (m.u8(10556624) >> 4 & 1)
			issue((attacker << 15) | 49, m.u16(10556622), m.u16(10556634), a | (b << 8))
			m.set_u8(10564596, 4)
			return 0
		4:
			for owner in range(2):
				var record: = m.u16(10556612 + owner * 12)
				if record & 8: issue(((attacker if owner == attacker else defender) << 15) | 120, record & 7, 0, 0)
			return 1
		10, 30:
			if defender == 0:

				dialog_format(225 if state == 10 else 226, [{"card": m.u16(target_a) & 4095}])
				f540d60(1, 0)
				m.set_u8(10564596, state + 2)

			elif (m.u8(10576257) & 1) != 0:
				f53ed60(61527, m.u16(target_a) & 4095, 0, 0)
				m.set_u32(10574732, m.u32(10574732) & ~ 2)
				m.set_u8(10564596, state + 1)
			else:
				m.set_u16(10576248, 1)
				m.set_u8(10564596, state + 2)
			return 0
		11, 31:
			if (m.u32(10574732) & 2) != 0:
				m.set_u16(10576248, m.u16(10574744))
				m.set_u8(10564596, state + 1)
			return 0
		12:
			if m.u16(10576248) != 0:
				f54eed0(defender, m.u16(target_a) & 4095, target)
				issue((defender << 15) | 148, target, 0, 0)
				issue((attacker << 15) | 58, 0, 0, 0)
				f539ac0(attacker, 1)
			m.set_u8(10564596, 2)
			return 0
		20:
			f54eed0(defender, m.u16(target_a) & 4095, target)
			f53e760(defender, 20, target, 0)
			m.set_u8(10564596, 21)
			return 0
		21:
			issue((defender << 15) | 8, defender, m.u8(10564648) << 8, 0)
			issue((attacker << 15) | 51, source, target, defender + 1)
			issue((defender << 15) | 56, defender, 0, 0)
			m.set_u8(10564596, 0)
			var phase: = m.u16(10564594)
			m.set_u16(10564594, (phase & ~ 32640) | ((((phase >> 7) - 1) * 128) & 32640))
			return 0
		32:
			if m.u16(10576248) == 0:
				m.set_u8(10564596, 2)
			else:
				f54eed0(defender, m.u16(target_a) & 4095, target)
				f53e760(defender, 16, source, 0)
				m.set_u8(10564596, 33)
			return 0
		33:
			issue(((1 - defender) << 15) | 8, 1 - defender, m.u8(10564648) << 8, 0)
			flags = (flags & ~ 14338) | ((1 - defender) << 1) | ((m.u8(10564648) & 7) << 11)
			m.set_u32(10556608, flags)
			m.set_u16(10556938 - p * 2, m.u16(DuelMem.zone((flags >> 1) & 1, (flags >> 11) & 7) + 4))
			issue((attacker << 15) | 51, source, (flags >> 11) & 7, ((flags >> 1) & 1) + 1)
			m.set_u8(10564596, 34)
			return 0
		34:
			flags = ((m.u16(target_a) << 16) | (flags & 65535)) & 268435455
			if (m.u8(target_a + 6) & 2) == 0:
				f54d2d0(defender, target, 0, 1)
				f54ef60(defender, m.u16(target_a) & 4095)
				f56dd40(defender)
				flags = (flags & ~ 8) | ((f541d10(f401a70(flags >> 16), 1) & 1) << 3)
				if f542f30(0, 1530) != 0 or f542f30(1, 1530) != 0: flags &= ~ 8
			else: flags &= ~ 8
			m.set_u32(10556608, flags)
			m.set_u8(10564596, 35)
			return 0
		35:
			f539ac0(attacker, 0)
			m.set_u8(10564596, 2)
			return 0
		_:
			if f53d730(1) != 0:
				m.set_u16(10564594, (m.u16(10564594) & 34559) | 1664)
				m.set_u8(10564610, m.u8(10564610) | 1)
			return 1

func _m_battle_direct(p: int, source: int) -> int:
	issue((p << 15) | 52, source, 1, 0)
	m.set_u32(10556608, (m.u32(10556608) & 4294963199) | 10244)
	return 1

func _m_battle_cancel(p: int, source: int, reset: bool) -> void :
	m.set_u8(10564596, 0)
	var phase: = m.u16(10564594)
	if reset:
		m.set_u16(10564594, (phase & 33023) | 128)
	else:
		m.set_u16(10564594, (phase & ~ 32640) | ((((phase >> 7) - 1) * 128) & 32640))
	if reset or (m.u8(10556608) & 128) != 0: f5715c0(p, source)

func f572340(p: int) -> int:
	var flags: = m.u32(10556608)
	var other: = 1 - p
	var source: = (flags >> 8) & 7
	flags = (flags & ~ 2) | (other << 1)
	if f5431b0(other) == 0: flags |= 4
	m.set_u32(10556608, flags)
	if flags & 4: return _m_battle_direct(p, source)
	var state: = m.u8(10564596)
	if state == 0:
		var forced: = f5459b0(other, 1058)
		if forced > 0:
			issue((other << 15) | 30, 1058, 0, 0)
			if p != 0:
				var target: = f545a10(other, 1058)
				var strength: = f547c80(other, target) if (m.u8(DuelMem.zone(other, target) + 6) & 1) != 0 else f547c60(other, target)
				if strength >= f547c60(p, source):
					_m_battle_cancel(p, source, true)
					return 0
			if p != 0 or forced == 1:
				m.set_u32(10556608, (flags & ~ 14336) | ((f545a10(other, 1058) << 11) & 14336))
				m.set_u8(10564596, 4)
			else: m.set_u8(10564596, 20)
			return 0
		state = 1
		m.set_u8(10564596, state)
	if state == 1:
		if f541ce0(f401a70(m.u16(DuelMem.zone(p, source)) & 4095)) != 0 and f5438c0(other) != 0:
			m.set_u8(10564596, 30)
			return 0
		if f571600(p, source) != 0:
			m.set_u8(10564596, 10)
			return 0
		state = 2
		m.set_u8(10564596, state)
	if state == 2:
		if p != 0:
			if f57eb90(0) == 0:
				issue(32821, source, 1, 0)
				m.set_u8(10564596, 0)
				m.set_u16(10564594, (m.u16(10564594) & 33023) | 128)
				return 0
			if m.u32(10564684) & 2: return _m_battle_direct(p, source)
			flags = (flags & ~ 14336) | ((m.u32(10564684) << 4) & 14336)
			m.set_u32(10556608, flags)
			issue(32819, source, (flags >> 11) & 7, other + 1)
			return 1

		present("battle_aim", {})
		f53f7e0(1, 0, 0)
		m.set_u8(10564596, 3)
		return 0
	if state == 4:
		issue((p << 15) | 51, source, (flags >> 11) & 7, ((flags >> 1) & 1) + 1)
		return 1
	if state == 10:

		if p != 0: return _m_battle_direct(p, source)
		f5417e0(223)
		f540d60(1, 0)
		m.set_u8(10564596, state + 1)
		return 0
	if state == 11:
		if m.u16(10576248) != 0: return _m_battle_direct(p, source)
		m.set_u8(10564596, 2)
		return 0
	if state == 3:

		if f57a060(240 << ((( ~ m.u16(10564594)) & 1) << 4)) != 0:
			var z: = m.u32(10576300)
			var at: = DuelMem.zone(1, z)
			if (m.u8(at + 6) & 2) != 0 and (m.u32(at) & 4095) != 0 and f401a70(m.u16(at) & 4095) == 1326 and f543fc0() == 333:
				return 0
			if f579890() != 0:
				m.set_u16(10556608, m.u16(10556608) ^ (((z << 11) ^ m.u16(10556608)) & 14336))
				m.set_u8(10564596, state + 1)
		if (m.u32(10556584) & 258) != 0:
			f53f7e0(p, 0, (m.u32(10556608) >> 8) & 7)
			_m_battle_back(p)
		return 0
	if state == 20:
		if f57a060(14680064) != 0 and f545620(other, m.u32(10576300), 1058) != 0 and f579890() != 0:
			m.set_u16(10556608, m.u16(10556608) ^ (((m.u32(10576300) << 11) ^ m.u16(10556608)) & 14336))
			m.set_u8(10564596, 4)
		if (m.u32(10556584) & 258) != 0:
			m.set_u8(10564596, 0)
			var ph: = m.u32(10564594)
			m.set_u32(10564594, ph ^ ((((ph >> 7) - 1) * 128 ^ ph) & 32640))
		return 0
	if state == 30:
		if (m.u16(10556596) & 512) == 0 and p == 0:
			if f57a060(15728640) != 0:
				var id: = f401a70(m.u16(DuelMem.zone(1, m.u32(10576300))) & 4095)
				if f541ce0(id) != 0 and f579890() != 0:
					m.set_u16(10556608, m.u16(10556608) ^ (((m.u32(10576300) << 11) ^ m.u16(10556608)) & 14336))
					m.set_u8(10564596, 3)
			if (m.u32(10556584) & 258) != 0:
				m.set_u8(10564596, 0)
				var ph: = m.u32(10564594)
				m.set_u32(10564594, ph ^ ((((ph >> 7) - 1) * 128 ^ ph) & 32640))
		return 0
	return 1



func _m_battle_back(p: int) -> void :
	m.set_u8(10564596, 0)
	var ph: = m.u32(10564594)
	m.set_u32(10564594, ph ^ ((((ph >> 7) - 1) * 128 ^ ph) & 32640))
	if (m.u8(10556608) & 128) != 0:
		f5715c0(p, (m.u32(10556608) >> 8) & 7)

func f5732e0() -> int:
	var flags: = m.u32(10556608)
	if flags & 4: return 1
	var owner: = (flags >> 1) & 1
	var target: = (flags >> 11) & 7
	var source: = (flags >> 8) & 7
	var p: = flags & 1
	var state: = m.u8(10564596)
	if state == 0:
		if (m.u8(DuelMem.zone(owner, target) + 6) & 2) == 0:
			f54d2d0(owner, target, 0, 1)
			f54ef60(owner, m.u32(DuelMem.zone(owner, target)) & 4095)
			f56dd40(owner)
			m.set_u8(10564596, 1)
			return 0
		m.set_u32(10556608, flags & 65535)
		m.set_u8(10564596, 2)
		return 0
	if state == 1:
		flags = ((m.u16(DuelMem.zone(owner, target)) << 16) | (flags & 65535)) & 268435455
		var id: = f401a70(flags >> 16)
		flags = (flags & ~ 8) | ((f541d10(id, 1) & 1) << 3)
		if f542f30(0, 1530) != 0 or f542f30(1, 1530) != 0: flags &= ~ 8
		m.set_u32(10556608, flags)
		if id == 735 or id == 1170:
			if (m.u8(DuelMem.zone(owner, target) + 6) & 1) != 0 and f542f30(0, 1530) == 0 and f542f30(1, 1530) == 0 and f5435a0(owner, m.u32(DuelMem.zone(owner, target)) & 4095) != 0:
				var slot: = f543570(owner)
				f54eed0(owner, flags >> 16, target)
				f54d570(owner, (target << 8) | owner, (slot << 8) | owner)
				f54e730(owner, (slot << 8) | owner, (source << 8) | p)
				issue((p << 15) | 53, source, 1, 0)
				f539ac0(p, 0)
				m.set_u16(10556612, m.u16(10556612) & ~ 8)
				m.set_u16(10556624, m.u16(10556624) & ~ 8)
				m.set_u16(10556622, 0)
				m.set_u16(10556634, 0)
				m.set_u32(10556608, flags & ~ 8)
				m.set_u8(10564596, 0)
				var phase: = m.u16(10564594)
				m.set_u16(10564594, (phase & ~ 32640) | (((phase & 65408) + 512) & 32640))
				return 0
			m.set_u32(10556608, flags & ~ 8)
		m.set_u8(10564596, 2)
		return 0
	if state == 2:
		f56a380(1 - p, 17, (((target << 8) | owner) << 16) | (source << 8) | p)
		m.set_u8(10564596, 3)
		return 0
	return 1
