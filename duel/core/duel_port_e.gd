class_name DuelPortE
extends DuelPortD






const E_LIST: = 10556964
const E_KIND: = 10557476
const E_COUNT: = 10557732





func f54dcf0(p: int, z: int) -> int:
	var q: = (p & 1) * PS
	var zone: = 10557788 + z * 148 + q
	var cid: = f401a70(m.u16(zone) & 4095) & 65535
	if cid == 333:
		if (m.u8(zone + 6) & 2) != 0:
			if z != 10:
				return 0
			f54cbb0(p, 1423)
			f54cbb0(1 - p, 1423)
			if (m.u8(10559274 + q) & 2) != 0:
				issue((32768 if p != 0 else 0) | 17, 0, 0, 0)
			return 0
	elif cid == 1095:
		var r: = f544000(p, z)
		if (r & 65535) != 65535 and (m.u8(zone + 143) & 4) == 0:
			f54e250(r & 255, (r >> 8) & 255, 1)
	elif cid == 1162:
		issue((32768 if p != 0 else 0) | 144, z, 0, 0)
	if z != 10:
		return 0
	if (m.u8(10559274 + q) & 2) != 0:
		issue((32768 if p != 0 else 0) | 17, 0, 0, 0)
	return 0





func f54de00(p: int, z: int, a3: int, a4: int) -> int:
	var q: = (p & 1) * PS
	var zone: = 10557788 + z * 148 + q
	var ix: = m.u16(zone) & 4095
	if ix == 0:
		return 0
	var fl: = m.u16(zone + 144)
	if (fl & 4) != 0:
		return 0
	m.set_u16(zone + 144, fl | 4)
	f54dcf0(p, z)
	var pbit: = 32768 if p != 0 else 0
	if (f401a70(ix) & 65535) >= 1920 and (f401a70(ix) & 65535) < 2000:
		issue(pbit | 121, z, a3, 0)
		f54ca50(p, z, 1)
		return 0
	var is453: = 1 if (f401a70(ix) & 65535) == 1107 else 0
	var n: = f543010(0, 1107) - is453
	n += f543010(1, 1107)
	var other: = n > 0
	if ctype(ix) < 21:
		m.set_u8(10557781 + q, m.u8(10557781 + q) | 128)
	issue(pbit | (123 if other else 121), z, a3, 0)
	var t: = ctype(ix)
	var code: = 30
	if t == 21:
		code = 21
	elif t == 22:
		code = 20
	f56a380(1 - p, code, ((z & 255) << 8) | (p & 255))
	if (f401a70(ix) & 65535) == 1160 and (m.u8(zone + 143) & 4) == 0:
		var r: = f544000(p, z)
		if (r & 65535) != 65535:
			var rp: = r & 255
			var rz: = (r >> 8) & 255
			var rzone: = 10557788 + rz * 148 + (rp & 1) * PS
			if (m.u32(rzone) & 4095) != 0 and (m.u8(rzone + 6) & 2) != 0:
				f54de00(rp, rz, 1, 1)
	if other:
		return 0
	f56e2e0(p, 1)
	if a4 == 0:
		return 0

	var reg: = false
	match f401a70(ix) & 65535:
		303, 310, 312, 313, 320, 478, 1042, 1242:
			reg = true
		461, 1116:
			reg = (m.u8(zone + 7) & 16) == 0
		47, 573, 1241, 1257:
			reg = (m.u32(zone) & 114688) != 0 or z >= 5
		1162:
			issue(pbit | 144, z, 0, 0)
		954:
			if (m.u8(zone + 6) & 2) != 0 and (m.u8(zone + 143) & 4) == 0:
				f54eed0(p, ix, z)
				if f542e60(p, 954, z) == 0:
					for i in 5:
						var e: = m.u16(10557788 + q + i * 148) & 4095
						if e != 0 and f541ce0(f401a70(e)) != 0:
							f54de00(p, i, 1, 1)
					var oq: = ((-1 - p) & 1) * PS
					for i in 5:
						var e: = m.u16(10557788 + oq + i * 148) & 4095
						if e != 0 and f541ce0(f401a70(e)) != 0:
							f54de00(1 - p, i, 1, 1)
	if reg:
		var entry: = m.u32(zone)
		f53baa0((((entry & 4294965133) << 19) | ix | 1013841920) & 4294967295, 0)
	f54ca50(p, z, 1)
	return 0




func f54e250(p: int, z: int, a3: int) -> int:
	var q: = (p & 1) * PS
	var ix: = m.u16(10557788 + z * 148 + q) & 4095
	f54de00(p, z, 1, 1 if (a3 & 65535) != 0 else 0)
	if ix == 0:
		return 0
	if f542f30(p, 1528) == 0:
		return 0
	var cid: = f401a70(ix) & 65535
	if cid != 1528 and (cid <= 1540 or cid > 1544):
		return 0
	for i in range(5, 10):
		if i == z:
			continue
		var e: = m.u32(10557788 + i * 148 + q)
		if (e & 4095) == 0:
			continue
		var c: = f401a70(e & 4095) & 65535
		if c == 1528 or (c > 1540 and c <= 1544):
			f54de00(p, i, 1, 0)
	return 0



func f54ef90(p: int, amount: int) -> int:
	if amount == 0:
		return 0
	issue((32768 if p != 0 else 0) | 67, amount, 0, 1)
	f56a380(p, 15, ((p & 65535) << 16) | (amount & 65535))
	return 0







func f563c20(p: int, card_id: int, ex1: int, ex2: int) -> int:
	var q: = (p & 1) * PS
	var cid: = card_id & 65535
	var e1: = ex1 & 65535
	var e2: = ex2 & 65535
	for z in 5:
		var ix: = m.u16(10557788 + q + z * 148) & 4095
		if ix != 0:
			if (f401a70(ix) & 65535) == cid or (f401a70(ix) & 65535) == cid + 2000:
				var r: = z + 16384
				if e1 != r and e2 != r:
					return r
	var i: = 0
	while i < m.u8(10557766 + q):
		var ix: = m.u16(10559416 + q + i * 4) & 4095
		if (f401a70(ix) & 65535) == cid or (f401a70(ix) & 65535) == cid + 2000:
			var r: = i + 32768
			if e1 != r and e2 != r:
				return r
		i += 1
	for z in 5:
		var ix: = m.u16(10557788 + q + z * 148) & 4095
		if ix != 0 and f563b40(f401a70(ix)) != 0:
			var r: = z + 16384
			if e1 != r and e2 != r:
				return r
	i = 0
	while i < m.u8(10557766 + q):
		var ix: = m.u16(10559416 + q + i * 4) & 4095
		if ix != 0 and f563b40(f401a70(ix)) != 0:
			var r: = i + 32768
			if e1 != r and e2 != r:
				return r
		i += 1

	return 65535




func f563df0(p: int, code: int) -> int:
	if (code & 32768) != 0:
		return m.u32(10559416 + ((code & 4095) + (p & 1) * 853) * 4) & 4095
	if (code & 16384) != 0:
		return m.u32(10557788 + (code & 4095) * 148 + (p & 1) * PS) & 4095
	return code & 4294901760





func f563e50(p: int, index: int, out_addr: int) -> int:
	if ctype(index) >= 21 or (f541950(index) & 65535) != 2:
		return 0
	var cid: = f401a70(index) & 65535
	if cid >= 2000:
		cid = (cid + 63536) & 65535
	var off: = 0
	while off < 318:
		if cid == m.u16(5941392 + off):
			var m2: = m.u16(5941396 + off)
			var r1: = f563c20(p, m.u16(5941394 + off), 65535, 65535)
			m.set_u16(out_addr + 2, r1)
			var r0: = f563c20(p, m2, r1, 65535)
			m.set_u16(out_addr, r0)
			if (r0 & 65535) == 65535 or m.u16(out_addr + 2) == 65535:
				return 0
			if f563b40(f401a70(f563df0(p, r0))) != 0\
			and f563b40(f401a70(f563df0(p, m.u16(out_addr + 2)))) != 0:
				return 0
			if (m.u16(out_addr) & 32768) == 0 or (m.u16(out_addr + 2) & 32768) == 0:
				return 1
			return 0 if f543360(p) < 0 else 1
		off += 6
	for k in 4:
		if cid != m.u16(5941712 + k * 8):
			continue
		var m2: = m.u16(5941716 + k * 8)
		var m3: = m.u16(5941718 + k * 8)
		var r2: = f563c20(p, m.u16(5941714 + k * 8), 65535, 65535)
		m.set_u16(out_addr + 4, r2)
		var r1: = f563c20(p, m2, r2, 65535)
		m.set_u16(out_addr + 2, r1)
		var r0: = f563c20(p, m3, m.u16(out_addr + 4), r1)
		m.set_u16(out_addr, r0)
		if (r0 & 65535) == 65535 or m.u16(out_addr + 2) == 65535\
		or m.u16(out_addr + 4) == 65535:
			return 0
		if f563b40(f401a70(f563df0(p, r0))) != 0\
		and f563b40(f401a70(f563df0(p, m.u16(out_addr + 2)))) != 0:
			return 0
		if f563b40(f401a70(f563df0(p, m.u16(out_addr)))) != 0\
		and f563b40(f401a70(f563df0(p, m.u16(out_addr + 4)))) != 0:
			return 0
		if f563b40(f401a70(f563df0(p, m.u16(out_addr + 2)))) != 0\
		and f563b40(f401a70(f563df0(p, m.u16(out_addr + 4)))) != 0:
			return 0
		if (m.u16(out_addr) & 32768) == 0 or (m.u16(out_addr + 2) & 32768) == 0\
		or (m.u16(out_addr + 4) & 32768) == 0:
			return 1
		return 0 if f543360(p) < 0 else 1
	return 0






func f56a380(p: int, kind: int, data: int) -> int:
	if (m.u8(10576257) & 1) != 0 and (m.u8(10564594) & 1) != 0:
		var packet: = m.local(10)
		m.set_u16(packet, (1 - p) & 65535)
		m.set_u16(packet + 2, kind)
		m.set_u16(packet + 4, data & 65535)
		m.set_u16(packet + 6, (data >> 16) & 65535)
		f53ea40(61529, packet, 10)
		return 0
	m.set_u16(10576010, kind)
	m.set_u32(10576012, data)
	m.set_u8(10576017, 0)
	var b: = p & 1
	var v: = (((b * 2) | b) << 4) | (m.u16(10576018) & 65487)
	m.set_u16(10576018, (v & 65392) | 64)
	return 0



func f56e2e0(p: int, a2: int) -> int:
	var n: = f542f30(1 - p, 1306)
	n += f542f30(p, 1306)
	if n > 0:
		issue((32768 if p != 0 else 0) | 30, 1306, 1, 0)
		f54ef90(p, n * a2 * 300)
	return 0






func f56b9e0(p: int, i: int) -> int:
	var at: = 10560056 + ((p & 1) * 853 + i) * 4
	var cls: = f541950(m.u16(at) & 4095) & 65535
	if cls == 0:
		return 1
	if cls < 2 or cls > 3:
		if f5421c0(m.u16(at) & 4095) == 0:
			return 1
	return (m.u32(at) >> 14) & 1



func _e_add(entry_addr: int, kind: int) -> void :
	m.set_u32(E_LIST + m.u16(E_COUNT) * 4, m.u32(entry_addr))
	m.set_u16(E_KIND + m.u16(E_COUNT) * 2, kind)
	m.set_u16(E_COUNT, m.u16(E_COUNT) + 1)




func _e_scan(cnt_at: int, list_at: int, kind: int, pred: Callable) -> void :
	var i: = 0
	while i < m.u8(cnt_at):
		var at: = list_at + i * 4
		if pred.call(at, i):
			_e_add(at, kind)
		i += 1



func _e_remove(i: int) -> void :
	var c: = i
	while c < m.u16(E_COUNT):
		m.set_u32(E_LIST + c * 4, m.u32(E_LIST + c * 4 + 4))
		m.set_u16(E_KIND + c * 2, m.u16(E_KIND + c * 2 + 2))
		c += 1
	m.set_u16(E_COUNT, m.u16(E_COUNT) - 1)



func _e_attr(index: int) -> int:
	return (f401a20(index) >> 29) & 7






func f56ba50(p: int, card_id: int, a3: int) -> int:
	var cid: = card_id & 65535
	var force: = false
	var no_filter: = false
	m.set_u16(E_COUNT, 0)
	var q: = (p & 1) * PS
	var oq: = (( - p - 1) & 1) * PS
	var hand_n: = 10557766 + q
	var hand: = 10559416 + q
	var deck_n: = 10557767 + q
	var deck: = 10559736 + q
	var grave_n: = 10557768 + q
	var grave: = 10560056 + q
	var fus_n: = 10557769 + q
	var fus: = 10560376 + q
	var all: = func(_at: int, _i: int) -> bool: return true
	var is_mon: = func(at: int, _i: int) -> bool: return ctype(m.u16(at) & 4095) < 21
	var is_spell: = func(at: int, _i: int) -> bool: return ctype(m.u16(at) & 4095) == 22
	match cid:
		1003, 1034, 1547:
			var out: = m.local(8)
			_e_scan(fus_n, fus, 8, func(at: int, _i: int) -> bool:
				return f563e50(p, m.u16(at) & 4095, out) != 0)
		419, 505, 1512:
			_e_scan(fus_n, fus, 8, all)
		170, 1018:
			var dq: = q if cid == 170 else oq
			no_filter = true
			var n: = m.u8(10557767 + dq)
			var j: = 0
			while j < n and j <= 4:
				_e_add(10559736 + dq + j * 4, 2)
				j += 1
		15:
			var f: = func(at: int, _i: int) -> bool:
				return s16(f401a70(m.u16(at) & 4095)) == 1202
			_e_scan(hand_n, hand, 1, f)
			_e_scan(deck_n, deck, 2, f)
		47, 573:
			_e_scan(deck_n, deck, 2, func(at: int, _i: int) -> bool:
				var ix: = m.u16(at) & 4095
				if ctype(ix) >= 21:
					return false
				var v: = f445810(ix) if cid == 47 else f445850(ix)
				return (v & 65535) < 1501)
		101:
			_e_scan(grave_n, grave, 4, func(at: int, _i: int) -> bool:
				return ctype(m.u16(at) & 4095) == 21)
		317:
			var f: = func(at: int, _i: int) -> bool:
				var c: = f401a70(m.u16(at) & 4095) & 65535
				return c > 60 and (c < 63 or c == 1249)
			_e_scan(hand_n, hand, 1, f)
			_e_scan(deck_n, deck, 2, f)
		401:
			_e_scan(grave_n, grave, 4, func(at: int, _i: int) -> bool:
				var c: = s16(f401a70(m.u16(at) & 4095))
				return c == 1003 or c == 1034)
		424:
			_e_scan(deck_n, deck, 2, func(at: int, _i: int) -> bool:
				return s16(f401a70(m.u16(at) & 4095)) == 424)
		427:
			_e_scan(grave_n, grave, 4, is_spell)
		945:
			_e_scan(deck_n, deck, 2, func(at: int, _i: int) -> bool:
				return ctype(m.u16(at) & 4095) > 20)
		966:


			var j: = 0
			while j < m.u8(hand_n):
				var hx: = m.u16(hand + j * 4) & 4095
				if hx != 0 and ctype(hx) == 1:
					_e_add(deck + j * 4, 1)
				j += 1
		1008:
			for pl in 2:
				var pq: = (pl & 1) * PS
				_e_scan(10557768 + pq, 10560056 + pq, 4, func(at: int, i: int) -> bool:
					return ctype(m.u16(at) & 4095) < 21 and f56b9e0(pl, i) != 0)
		1011, 1511:
			if cid == 1011:
				no_filter = true
			_e_scan(10557768 + oq, 10560056 + oq, 4, is_mon)
		1024:
			no_filter = true
			_e_scan(grave_n, grave, 4, all)
			_e_scan(10557768 + oq, 10560056 + oq, 4, all)
		1040:
			_e_scan(deck_n, deck, 2, func(at: int, _i: int) -> bool:
				var c: = s16(f401a70(m.u16(at) & 4095))
				return c == 1003 or c == 1034)
		1054:
			_e_scan(deck_n, deck, 2, func(at: int, _i: int) -> bool:
				var ix: = m.u16(at) & 4095
				return ctype(ix) < 21 and (f445810(ix) & 65535) < 1501 and f5421c0(ix) == 0)
			force = true
		1081:
			no_filter = true
			_e_scan(deck_n, deck, 2, all)
		1091:
			_e_scan(10557768 + oq, 10560056 + oq, 4, is_spell)
		1095, 1159, 1160, 1520, 1116:
			_e_scan(grave_n, grave, 4, func(at: int, i: int) -> bool:
				return ctype(m.u16(at) & 4095) < 21 and f56b9e0(p, i) != 0)
			if cid == 1116 and p == a3:

				var j: = 0
				if m.u16(E_COUNT) != 0:
					while true:
						if s16(f401a70(m.u16(E_LIST + j * 4) & 4095)) == 1116:
							m.set_u16(E_COUNT, m.u16(E_COUNT) - 1)
							var c: = j
							while c < m.u16(E_COUNT):
								m.set_u32(E_LIST + c * 4, m.u32(E_LIST + c * 4 + 4))
								m.set_u16(E_KIND + c * 2, m.u16(E_KIND + c * 2 + 2))
								c += 1
							break
						j += 1
						if j >= m.u16(E_COUNT):
							break
		1108, 1110, 1117, 1119, 1120, 1123:
			var want: int = {1108: 5, 1110: 4, 1117: 1, 1119: 3, 1120: 6, 1123: 2}[cid]
			_e_scan(deck_n, deck, 2, func(at: int, _i: int) -> bool:
				var ix: = m.u16(at) & 4095
				if ctype(ix) >= 21 or (f445810(ix) & 65535) >= 1501:
					return false
				var ok: = _e_attr(ix) == want
				if (f541950(ix) & 65535) == 3 or (f541950(ix) & 65535) == 2:
					ok = false
				var c: = f401a70(ix) & 65535
				if c in [55, 56, 62, 66, 368, 373, 391, 741, 845]:
					return false
				return ok)
		1109:
			_e_scan(deck_n, deck, 2, func(at: int, _i: int) -> bool:
				var ix: = m.u16(at) & 4095
				return ctype(ix) < 21 and (f541950(ix) & 65535) == 3)
		1114, 1115, 1307:
			_e_scan(deck_n, deck, 2, func(at: int, _i: int) -> bool:
				return (f401a70(m.u16(at) & 4095) & 65535) == cid)
		1147:
			_e_scan(grave_n, grave, 4, func(at: int, _i: int) -> bool:
				var ix: = m.u16(at) & 4095
				return ctype(ix) < 21 and (f445810(ix) & 65535) < 1501 and f542150(ix) == 0)
		1122:
			_e_scan(deck_n, deck, 2, func(at: int, _i: int) -> bool:
				var ix: = m.u16(at) & 4095
				return ctype(ix) == 22 and (f53b880(ix) & 65535) == 6)
		1202:
			_e_scan(deck_n, deck, 2, is_spell)
		1212:
			_e_scan(deck_n, deck, 2, func(at: int, _i: int) -> bool:
				var c: = s16(f401a70(m.u16(at) & 4095))
				return c == 34 or c == 1210 or c == 2034)
		1240:
			_e_scan(deck_n, deck, 2, func(at: int, _i: int) -> bool:
				return s16(f401a70(m.u16(at) & 4095)) == 746)
		1241:
			_e_scan(grave_n, grave, 4, func(at: int, _i: int) -> bool:
				var c: = s16(f401a70(m.u16(at) & 4095))
				return c == 746 or c == 1240)
		1318:
			_e_scan(deck_n, deck, 2, func(at: int, _i: int) -> bool:
				var ix: = m.u16(at) & 4095
				return ctype(ix) == 10 and (f4457d0(ix) & 65535) == a3 and f5421c0(ix) == 0)
		1421:
			_e_scan(grave_n, grave, 4, func(at: int, _i: int) -> bool:
				return ctype(m.u16(at) & 4095) < 21 and (m.u32(at) & 2097152) != 0)
		1439:
			_e_scan(grave_n, grave, 4, func(at: int, _i: int) -> bool:
				return ctype(m.u16(at) & 4095) == 22 and (m.u32(at) & 4194304) != 0)
		1513:
			no_filter = true
			_e_scan(grave_n, grave, 4, is_mon)
		1514:
			_e_scan(grave_n, grave, 4, func(at: int, _i: int) -> bool:
				return ctype(m.u16(at) & 4095) == 3)
		1515, 1516, 1517, 1518, 1519:
			var want: int = [1, 4, 3, 5, 6][cid - 1515]
			_e_scan(grave_n, grave, 4, func(at: int, _i: int) -> bool:
				var ix: = m.u16(at) & 4095
				return ctype(ix) < 21 and _e_attr(ix) == want)
		1524:
			_e_scan(grave_n, grave, 4, func(at: int, _i: int) -> bool:
				return (m.u32(at) & 1048576) != 0)
		1532:
			_e_scan(grave_n, grave, 4, is_mon)
		1546:
			_e_scan(grave_n, grave, 4, func(at: int, _i: int) -> bool:
				return f563b70(a3, m.u16(at) & 4095) != 0 and (m.u32(at) & 1048576) != 0)
		1549:
			_e_scan(10557770 + q, 10560696 + q, 16, func(at: int, i: int) -> bool:
				return ctype(m.u16(at) & 4095) < 21 and m.u8(10561016 + q + i * 2) != 2)
		_:
			return 0
	if m.u16(E_COUNT) == 0:
		return 0
	var r: = f542fb0(p)
	if (force or r == 0) and not no_filter:
		var k: = 0
		while k < m.u16(E_COUNT):
			if f541ce0(f401a70(m.u16(E_LIST + k * 4) & 4095)) != 0:
				_e_remove(k)
			else:
				k += 1
	var i: = 0
	while i < m.u16(E_COUNT):
		if (m.u32(E_LIST + i * 4) & 131072) != 0:
			_e_remove(i)
		else:
			i += 1
	i = 0
	while i < m.u16(E_COUNT):
		if f583e00(m.u16(E_LIST + i * 4) & 4095) != 0:
			_e_remove(i)
		else:
			i += 1
	return m.u16(E_COUNT)






func f5715c0(p: int, z: int) -> int:
	var q: = (p & 1) * PS
	var at: = 10557795 + z * 148 + q
	m.set_u8(at, m.u8(at) | 2)
	m.set_u16(10557786 + q, m.u16(10557786 + q) | (1 << (z & 31)))
	return 0




func f571780(race: int) -> int:
	var r: = race & 65535
	for pl in 2:
		var q: = (pl & 1) * PS
		for z in range(5, 10):
			var zone: = 10557788 + z * 148 + q
			if (m.u32(zone) & 4095) == 0 or (m.u8(zone + 6) & 2) == 0\
			or (m.u8(zone + 143) & 4) != 0:
				continue
			if (f401a70(m.u16(zone) & 4095) & 65535) == 1146\
			and (m.u16(zone + 142) >> 11) == r:
				return 1
	return 0




func f571810(p: int, z: int, a3: int) -> int:
	var q: = (p & 1) * PS
	var zone: = 10557788 + z * 148 + q
	var flags: = m.u16(zone + 6)
	var ix: = m.u16(zone) & 4095
	if ix == 0 or (flags & 2) == 0:
		return 0
	if ((1 << (z & 31)) & m.u16(10557786 + q)) != 0:
		return 0

	var buf: = m.local(16)
	f546470(p, z, buf)
	var atk: = m.u16(buf + 4)
	var race: = m.u8(buf + 2) & 31
	if f545620(p, z, 348) != 0:
		return 0
	if f545620(p, z, 1244) != 0:
		return 0
	if f545730(p, z, 1548) != 0:
		return 0
	if f545730(p, z, 1047) != 0 and race != 7:
		return 0
	if f571780(race) != 0:
		return 0
	if f545620(p, z, 729) != 0:
		return 0
	if f545620(p, z, 1332) != 0:
		return 0
	if (f542f30(0, 1131) > 0 or f542f30(1, 1131) > 0) and atk >= 1500:
		return 0
	if (f542f30(0, 1323) > 0 or f542f30(1, 1323) > 0) and (f4457d0(ix) & 65535) > 3:
		return 0
	var other: = 1 - p
	if f542f30(other, 1352) > 0 and race == 10:
		return 0
	if f545620(p, z, 1419) != 0:
		return 0
	if (f401a70(ix) & 65535) == 1523 and f5431b0(other) == 0:
		return 0
	var is536: = 1 if (f401a70(ix) & 65535) == 1334 else 0
	var n: = f542f30(0, 1334) - is536
	n += f542f30(1, 1334)
	if n > 0:
		return 0
	if a3 != 0:
		var lp: = m.u16(10557764 + q)
		match f401a70(ix) & 65535:
			550:
				if lp < 1000:
					return 0
			726, 727, 728, 766:
				if lp < 500:
					return 0
			744, 761:
				if f543400(p, z) == 0:
					return 0
		if m.u8(10557767 + q) < f542f30(other, 1063):
			return 0
		var k: = f542f30(1, 1066)
		k += f542f30(0, 1066)
		if k != 0 and m.u16(10557764 + q) <= k * 500:
			return 0
	if ((f401a70(ix) & 65535) == 796 or (flags & 1) == 0)\
	and (m.u8(zone + 7) & 8) == 0 and (m.u8(zone + 142) & 12) == 0:
		return 1
	return 0





func f571c30(base: int, p: int, _a3: int, a4: int) -> int:
	var q: = (p & 1) * PS
	var mask_at: = base + q + 20
	m.set_u16(mask_at, 0)
	if f542f30(1 - p, 347) != 0:
		return 0
	if f542f30(0, 1230) != 0 or f542f30(1, 1230) != 0:
		return 0
	var k: = f542f30(1, 1066)
	k += f542f30(0, 1066)
	if m.u16(10557764 + q) < k * 500:
		return 0
	if a4 != 0:
		m.set_u16(base + q + 22, 0)
	for i in 5:
		if f571810(p, i, 1) != 0:
			if a4 != 0 or ((1 << (i & 31)) & m.u16(10557786 + q)) == 0:
				m.set_u16(mask_at, m.u16(mask_at) | (1 << (i & 31)))
	return 0





func f4457d0(index: int) -> int:
	var t: = (f401a20(index) >> 20) & 31
	if t >= 21:
		if t <= 23:
			return 0
		if t == 24:
			return 10
	return (f401a20(index) >> 25) & 15



func f445810(index: int) -> int:
	var t: = (f401a20(index) >> 20) & 31
	if t >= 21:
		if t <= 23:
			return 0
		if t == 24:
			return 4000
	return ((f401a20(index) >> 9) & 511) * 10



func f445850(index: int) -> int:
	var t: = (f401a20(index) >> 20) & 31
	if t >= 21:
		if t <= 23:
			return 0
		if t == 24:
			return 4000
	return (f401a20(index) & 511) * 10



func f53b880(index: int) -> int:
	var t: = (f401a20(index) >> 20) & 31
	if t >= 21 and t <= 22:
		return (f401a20(index) >> 17) & 7
	return 0



func f542150(index: int) -> int:
	if ((f401a20(index) >> 20) & 31) >= 21:
		return 0
	var r: = 1 if (f541950(index) & 65535) == 1 else 0
	var c: = f401a70(index) & 65535
	if c in [730, 812, 1241, 1334, 1526]:
		r = 1
	return r




func f5421c0(index: int) -> int:
	if ((f401a20(index) >> 20) & 31) >= 21:
		return 0
	var cls: = f541950(index) & 65535
	if cls == 0:
		return 0
	if cls > 1 and cls <= 3:
		return 1
	var c: = f401a70(index) & 65535
	if c >= 726 and c <= 728:
		return 1
	if c >= 1514 and c <= 1519:
		return 1
	if c in [55, 56, 62, 66, 368, 373, 391, 741, 766, 845, 1202, 1257]:
		return 1
	return 0



func f563b40(card_id: int) -> int:
	var c: = card_id & 65535
	return 1 if c == 108 or c == 257 or c == 268 or c == 641 else 0




func f563b70(a: int, b: int) -> int:
	var u1: = f401a70(a) & 65535
	var u2: = f401a70(b) & 65535
	if u1 >= 2000:
		u1 = (u1 + 63536) & 65535
	if u2 >= 2000:
		u2 = (u2 + 63536) & 65535
	var off: = 0
	while off < 318:
		if u1 == m.u16(5941392 + off):
			if m.u16(5941394 + off) == u2 or m.u16(5941396 + off) == u2:
				return 1
		off += 6
	off = 0
	while off < 32:
		if u1 == m.u16(5941712 + off):
			if m.u16(5941714 + off) == u2 or m.u16(5941716 + off) == u2\
			or m.u16(5941718 + off) == u2:
				return 1
		off += 8
	return 1 if f563b40(u2) != 0 else 0



func f583e00(_index: int) -> int:
	return 0
