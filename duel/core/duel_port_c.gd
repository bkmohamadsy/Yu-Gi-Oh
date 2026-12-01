class_name DuelPortC
extends DuelPortB








func f5439a0(base: int, p: int, card_id: int) -> int:
	var q: = (p & 1) * PS
	var count: = 0
	for z in 11:
		var zb: = base + q + 24 + z * 148
		var ix: = m.u16(zb) & 4095
		if ix != 0 and (m.u32(10557788 + q + z * 148) & 4095) != 0\
		and (m.u8(zb + 6) & 2) != 0 and (m.u8(zb + 143) & 4) == 0:
			if (f401a70(ix) & 65535) == (card_id & 65535):
				count += 1
	return count





func f543cf0(p: int, z: int) -> int:
	var zone: = 10557788 + (p & 1) * PS + z * 148
	var ix: = m.u16(zone) & 4095
	if (m.u8(zone + 6) & 2) == 0:
		return 0
	if ix == 0:
		return 0
	var count: = 0
	for i in 2:
		for j in 5:
			var side: = p
			if i == 0:
				side = 1 - p
			elif z == j:
				continue
			var at: = 10557788 + (side & 1) * PS + j * 148
			var other: = m.u16(at) & 4095
			if other != 0 and (m.u8(at + 6) & 2) != 0 and f541c10(other, ix) != 0:
				count += 1
	return count




func f543e20(where: int, link: int, kind: int) -> int:
	var z: = (where >> 8) & 255
	var zone: = 10557788 + (where & 1) * PS + z * 148
	var n: = m.u16(zone + 136)
	if (kind & 65535) != 10:
		for i in n:
			if m.u16(zone + 8 + i * 2) == (link & 65535)\
			and m.u8(zone + 72 + i * 2) == (kind & 255):
				m.set_u8(zone + 73 + i * 2, m.u8(zone + 73 + i * 2) + 1)
				return 0
	m.set_u16(zone + 8 + n * 2, link)
	m.set_u16(zone + 72 + n * 2, kind)
	m.set_u16(zone + 136, m.u16(zone + 136) + 1)
	return 0




func f543ee0(where: int, link: int, kind: int) -> int:
	var z: = (where >> 8) & 255
	var zone: = 10557788 + (where & 1) * PS + z * 148
	var n: = m.u16(zone + 136)
	for i in n:
		if m.u8(zone + 72 + i * 2) != (kind & 65535):
			continue
		match kind & 65535:
			4, 5, 6, 7, 9, 10, 11, 12:
				pass
			_:
				if m.u16(zone + 8 + i * 2) != (link & 65535):
					continue
		f542c70(where & 255, z, i)
		return 0
	return 0



func f543f80(where: int, i: int, link: int, kind: int) -> int:
	var at: = 10557788 + (where & 1) * PS + ((where >> 8) & 255) * 148 + i * 2
	m.set_u16(at + 8, link)
	m.set_u16(at + 72, kind)
	return 0



func f543fc0() -> int:
	for p in 2:
		var zone: = 10559268 + p * PS
		var ix: = m.u16(zone) & 4095
		if (m.u8(zone + 6) & 2) != 0 and ix != 0:
			return f401a70(ix)
	return 0





func f544000(p: int, z: int) -> int:
	if (m.u32(10557788 + (p & 1) * PS + z * 148) & 4095) == 0:
		return 65535
	var target: = ((z & 255) << 8) | (p & 255)
	for pl in 2:
		for j in 5:
			var zone: = 10557788 + pl * PS + j * 148
			if (m.u32(zone) & 4095) == 0 or (m.u8(zone + 6) & 2) == 0:
				continue
			for i in m.u16(zone + 136):
				match m.u8(zone + 72 + i * 2):
					1, 2, 5, 7, 10:
						if m.u16(zone + 8 + i * 2) == target:
							return (j << 8) | pl
	return 65535






func f544450(entry_addr: int, zone_i: int) -> int:
	var entry: = m.u32(entry_addr)
	var owner: = (entry >> 12) & 1
	var q: = owner * PS
	var dst: = 10560696 + q + m.u8(10557770 + q) * 4
	if (entry & 4095) == 0:
		return 0
	if f401a70(m.u16(entry_addr) & 4095) >= 1920\
	and f401a70(m.u16(entry_addr) & 4095) < 2000:
		return 0
	f541cb0(dst, entry_addr)
	m.set_u16(10561016 + q + m.u8(10557770 + q) * 2, ((zone_i & 255) << 8) | 1)
	m.set_u8(10557770 + q, m.u8(10557770 + q) + 1)
	var bit: = ((1 << (zone_i & 31)) & 255) & 31
	m.set_u16(10557782 + q, m.u16(10557782 + q) | bit)
	return 0




func f544520(p: int, z: int) -> int:
	var q: = (p & 1) * PS
	var n: = m.u8(10557770 + q)
	for i in n:
		var v: = m.u16(10561016 + q + i * 2)
		if (v & 255) != 1 or (v >> 8) != z:
			continue
		var at: = 10560696 + q + i * 4
		f541cb0(10557788 + z * 148 + q, at)
		m.set_u8(10557770 + q, m.u8(10557770 + q) - 1)
		var j: = i
		while j < m.u8(10557770 + q):
			f541cb0(at, at + 4)
			j += 1
			at += 4
		m.set_u16(10557782 + q, m.u16(10557782 + q) & ( ~ (1 << (z & 31)) | 65504))
		return 0
	return 0



func f544610(entry_addr: int) -> int:
	var entry: = m.u32(entry_addr)
	var owner: = (entry >> 12) & 1
	var q: = owner * PS
	var count_at: = 10557770 + q
	var n: = m.u8(count_at)
	if (entry & 4095) == 0:
		return 0
	if f401a70(entry & 4095) >= 1920 and f401a70(m.u16(entry_addr) & 4095) < 2000:
		return 0
	f541cb0(10560696 + q + n * 4, entry_addr)
	m.set_u16(10561016 + q + m.u8(count_at) * 2, 2)
	m.set_u8(count_at, m.u8(count_at) + 1)
	return 0




func f544890(p: int, index: int) -> int:
	var q: = (p & 1) * PS
	var n: = m.u8(10557768 + q)
	var i: = n - 1
	while i >= 0:
		if (m.u32(10560056 + q + i * 4) & 4095) == (index & 65535):
			break
		i -= 1
	if i < 0:
		return 0
	var at: = 10560056 + q + i * 4
	f541cc0(at, 10560056 + q + n * 4)
	while i < m.u8(10557768 + q):
		f541cb0(at, at + 4)
		i += 1
		at += 4
	return 0



func f544950(p: int, index: int, out_addr: int) -> int:
	var q: = (p & 1) * PS
	for i in m.u8(10557768 + q):
		var at: = 10560056 + q + i * 4
		if (m.u32(at) & 4095) == (index & 65535):
			f541cb0(out_addr, at)
			return 1
	return 0



func f544a00(p: int, card_id: int) -> int:
	var q: = (p & 1) * PS
	var count: = 0
	var i: = 0
	while i < m.u8(10557768 + q):
		if (f401a70(m.u16(10560056 + q + i * 4) & 4095) & 65535) == (card_id & 65535):
			count += 1
		i += 1
	return count



func f544a80(p: int, i: int) -> int:
	var q: = (p & 1) * PS
	var count_at: = 10557770 + q
	if i >= m.u8(count_at):
		return 0
	m.set_u8(count_at, m.u8(count_at) - 1)
	var at: = 10560696 + q + i * 4
	var info: = 10561016 + q + i * 2
	while i < m.u8(count_at):
		f541cb0(at, at + 4)
		m.set_u16(info, m.u16(info + 2))
		i += 1
		at += 4
		info += 2
	return 1



func f544b20(p: int, entry_addr: int) -> int:
	var q: = (p & 1) * PS
	for i in m.u8(10557770 + q):
		if m.u32(entry_addr) == m.u32(10560696 + q + i * 4):
			return f544a80(p, i)
	return 0







func f5450e0(p: int) -> int:
	if (m.u32(10556596) & 3072) == 2048:
		return 1
	if p == 0 or (m.u8(10557776 + (p & 1) * PS) & 1) != 0:
		return 1
	var other: = 1 - p
	if f543a30(other, 1093) > 0 or f543a30(p, 1121) > 0 or f543a30(other, 1121) > 0:
		return 1
	if p != (m.u8(10564594) & 1):
		return 0
	if f543a30(p, 1152) > 0 or f543a30(other, 1152) > 0:
		return 1
	return 0




func f5451a0(p: int, z: int) -> int:
	var c1: = f542f30(1, 1178)
	var c0: = f542f30(0, 1178)
	if c1 + c0 > 0 and f543cf0(p, z) > 0:
		return c1 + c0
	return 0





func f545730(p: int, z: int, card_id: int) -> int:
	var zone: = 10557788 + (p & 1) * PS + z * 148
	var count: = 0
	var i: = 0
	while i < m.u16(zone + 136):
		var link: = m.u16(zone + 8 + i * 2)
		var kind: = m.u8(zone + 72 + i * 2)
		var lzone: = 10557788 + (link & 1) * PS + ((link >> 8) & 255) * 148
		if (m.u8(lzone + 143) & 4) == 0:
			var ix: = -1
			match kind:
				1, 2, 10:
					ix = m.u16(lzone) & 4095
				3:
					ix = link
			if ix >= 0 and (f401a70(ix) & 65535) == (card_id & 65535):
				count += 1
		i += 1
	return count








func f545c40(p: int, z: int) -> int:
	var q: = (p & 1) * PS
	var zone: = 10557788 + q + z * 148
	var ix: = m.u16(zone) & 4095
	if ix == 0:
		return 0
	var result: = (f401a20(ix) >> 20) & 31
	if z >= 5 or (m.u8(zone + 6) & 2) == 0:
		return result
	var best: = 0
	for j in 5:
		var mz: = 10557788 + q + j * 148
		if (m.u32(mz) & 4095) != 0:
			if (f401a70(m.u16(mz) & 4095) & 65535) == 762 and (m.u32(mz) & 131072) != 0\
			and (m.u8(mz + 6) & 2) != 0 and m.u16(mz + 4) > best:
				best = m.u16(mz + 4)
				result = 10
		for pl in 2:
			var sz: = 10558528 + pl * PS + j * 148
			if (m.u32(sz) & 4095) == 0:
				continue
			if (f401a70(m.u16(sz) & 4095) & 65535) != 1145 or (m.u8(sz + 6) & 2) == 0:
				continue
			var fl: = m.u16(sz + 142)
			if (fl & 1024) == 0 and m.u16(sz + 4) > best:
				best = m.u16(sz + 4)
				result = fl >> 11
	var i: = 0
	while i < m.u16(zone + 136):
		var link: = m.u16(zone + 8 + i * 2)
		var lzone: = 10557788 + (link & 1) * PS + ((link >> 8) & 255) * 148
		var lix: = m.u16(lzone) & 4095
		if m.u8(zone + 72 + i * 2) == 1 and lix != 0 and (m.u8(lzone + 143) & 4) == 0:
			if f542f30(0, 1537) == 0 and f542f30(1, 1537) == 0\
			and (m.u16(10564588) & 256) == 0 and (m.u8(10564588) & 128) == 0:
				if (f401a70(lix) & 65535) == 1550 and m.u16(lzone + 4) > best:
					result = 1
		i += 1
	return result & 65535





static func _s32c(v: int) -> int:
	v &= 4294967295
	return v - 4294967296 if v >= 2147483648 else v



func f53fbd0(x: int) -> int:
	return _s32c(_s32c(x * 5 + 5) / 10)





func f542ce0(card_id: int) -> int:
	var v: = card_id & 65535
	if v <= 1069:
		if v == 1069:
			return 7
		v = (v - 329) & 4294967295
		if v <= 5:
			return v + 1
	else:
		if v > 1547:
			return v & 4294901760
		if v == 1547:
			return 14
		v = (v - 1125) & 4294967295
		if v <= 5:
			return v + 8
	return v & 4294901760




func f5460a0(out: int, index: int, atk_addr: int, def_addr: int) -> int:
	var da: = 0
	var dd: = 0
	var t: = m.u8(out + 2) & 31
	var at: = m.u8(out + 2) & 224
	var hit300: = false
	var hit400: = false
	match f401a70(index) & 65535:
		300:
			hit300 = t == 15
		301:
			hit400 = at == 64
		302:
			hit300 = t == 3
		303:
			da = 1000
		304:
			hit300 = t == 10
		305:
			if t == 10:
				da = 700
		306:
			hit400 = at == 32
		307:
			hit300 = t == 11
		308:
			hit400 = at == 96
		309:
			hit300 = t == 13
		310, 650:
			da = 500
		311:
			hit300 = t == 17
		312:
			dd = 800
		313:
			da = 700
			dd = 700
		314:
			hit300 = t == 1
		315:
			hit300 = t == 19
		316:
			var own: = f401a70(m.u16(out)) & 65535
			if own == 61 or own == 62 or own == 1249:
				da = 500
		318:
			hit300 = t == 12
		320:
			da = 700
		321:
			hit300 = t == 2
		322:
			hit300 = t == 18
		323:
			hit400 = at == 160
		324:
			hit300 = t == 7
		325:
			hit300 = t == 9
		326:
			hit300 = t == 16
		327:
			hit300 = t == 14
		653:
			if at == 128:
				da = 700
		657:
			hit300 = true
		667:
			if at == 32:
				da = 700
		1012:
			hit400 = at == 128
		1013:
			hit400 = at == 192
		1042:
			da = 500
			dd = 500
		1058:
			da = -500
			dd = -500
		1182:
			if t == 15:
				da = 700
		1242:
			da = -500
		1420:
			da = 1000
			dd = -1000
		1422:
			if t == 15:
				da = 800
		1540:
			if (f401a70(m.u16(out)) & 65535) == 1339:
				da = 300
	if hit300:
		da = 300
		dd = 300
	if hit400:
		da = 400
		dd = -200
	m.set_u32(atk_addr, m.u32(atk_addr) + da)
	m.set_u32(def_addr, m.u32(def_addr) + dd)
	return 0






func f546470(p: int, z: int, out: int) -> int:
	var q: = (p & 1) * PS
	var zoff: = z * 148 + q
	var zone: = 10557788 + zoff
	m.set_u8(out + 2, 0)
	var acc: = m.local(8)
	var l24: = 0
	var l20: = 0
	var l8: = 0
	var lc: = 0
	var l10: = 0
	var l48: = 0
	var l40: = 0
	var l50: = 0
	var l4c: = 0
	var field_flag: = 0
	m.set_u32(out + 4, 0)
	m.set_u32(out + 8, 0)
	var ix: = m.u16(zone) & 4095
	m.set_u16(out, ix)
	if ix == 0:
		return 0
	m.set_u8(out + 2, (m.u8(out + 2) & 224) | ((f401a20(ix) >> 20) & 31))
	m.set_u8(out + 2, (m.u8(out + 2) & 31) | (((f401a20(m.u16(out)) >> 29) << 5) & 224))
	m.set_u32(out + 4, f445810(m.u16(out)))
	m.set_u32(out + 8, f445850(m.u16(out)))
	if z >= 5:
		return 0
	if (m.u8(zone + 6) & 2) == 0:
		return 0
	match f401a70(m.u16(out)) & 65535:
		1112:
			if (m.u16(zone + 6) & 4096) == 0:
				m.set_u32(out + 4, m.u32(out + 4) << 1)
		1254:
			if (m.u16(zone + 6) & 4096) == 0:
				l50 = 500
				l4c = 500
		1326, 1329:
			if (f543fc0() & 65535) == 333:
				field_flag = 1

	var best: = 0
	for j in 5:
		var mz: = 10557788 + q + j * 148
		if (m.u32(mz) & 4095) != 0:
			if (f401a70(m.u16(mz) & 4095) & 65535) == 762 and (m.u32(mz) & 131072) != 0\
			and (m.u8(mz + 6) & 2) != 0 and m.u16(mz + 4) > best:
				best = m.u16(mz + 4)
				m.set_u16(out + 2, (m.u16(out + 2) & 65514) | 10)
		for pl in 2:
			var sz: = 10558528 + pl * PS + j * 148
			if (m.u32(sz) & 4095) == 0:
				continue
			if (f401a70(m.u16(sz) & 4095) & 65535) != 1145 or (m.u8(sz + 6) & 2) == 0:
				continue
			var fl: = m.u16(sz + 142)
			if (fl & 1024) == 0 and m.u16(sz + 4) > best:
				best = m.u16(sz + 4)
				m.set_u16(out + 2, (fl >> 11) | (m.u16(out + 2) & 65504))

	var i: = 0
	while i < m.u16(zone + 136):
		var link: = m.u16(zone + 8 + i * 2)
		var cnt: = m.u8(zone + 73 + i * 2)
		var kind: = m.u8(zone + 72 + i * 2)
		var lp: = link & 255
		var lzone: = 10557788 + ((link >> 8) & 255) * 148 + (link & 1) * PS
		var lix: = m.u16(lzone) & 4095
		match kind:
			1:
				if lix != 0 and (m.u8(lzone + 143) & 4) == 0 and f542f30(0, 1537) == 0\
				and f542f30(1, 1537) == 0 and (m.u32(10564588) & 256) == 0\
				and (m.u8(10564588) & 128) == 0\
				and (field_flag == 0 or ((f401a20(lix) >> 20) & 31) != 22):
					var lid: = f401a70(lix) & 65535
					if (lid >= 300 and lid <= 316) or lid == 318\
					or (lid >= 320 and lid <= 327)\
					or lid in [650, 653, 657, 667, 1012, 1013, 1042, 1058, 
							1182, 1242, 1420, 1422, 1540]:
						f5460a0(out, lix & 65535, acc, acc + 4)
					else:
						match lid:
							656:
								var other: = ( ~ lp) & 1
								var lp_own: = m.u16(10557764 + (link & 1) * PS)
								var lp_other: = m.u16(10557764 + other * PS)
								if lp_own < lp_other:
									m.set_u32(out + 4, f445810(m.u16(out)) << 1)
								if lp_own > lp_other:
									m.set_u32(out + 4, f53fbd0(f445810(m.u16(out))))
								l50 = 0
								l48 = 0
							962:
								if (m.u8(out + 2) & 31) == 7:
									match m.u16(lzone + 142) >> 11:
										1:
											m.set_u32(acc, m.u32(acc) + 700)
										2:
											m.set_u32(acc + 4, m.u32(acc + 4) + 700)
							1046:
								if (m.u8(out + 2) & 31) != 7:
									m.set_u32(acc, m.u32(acc) + ((m.u8(lzone + 6) >> 2) & 15) * -300)
							1060:
								m.set_u32(acc, m.u32(acc) + 700 - ((m.u8(lzone + 6) >> 2) & 15) * 200)
							1448:
								m.set_u8(out + 2, (m.u8(out + 2) & 31) | ((m.u16(lzone + 142) >> 6) & 224))
							1449:
								m.set_u32(acc, m.u32(acc) + f5431f0(lp, 1, 0) * 800)
								m.set_u32(acc + 4, m.u32(acc + 4) + f5431f0(lp, 1, 0) * 800)
							1450:
								m.set_u32(acc, m.u32(acc) + f543480(lp, 0, 0, 1) * 500)
								m.set_u32(acc + 4, m.u32(acc + 4) + f543480(lp, 0, 0, 1) * 500)
							1550:
								if (m.u8(out + 2) & 31) == 15:
									m.set_u16(out + 2, (m.u16(out + 2) & 65505) | 1)
									m.set_u32(acc, m.u32(acc) + 500)
									m.set_u32(acc + 4, m.u32(acc + 4) + 500)
								if m.u16(lzone + 4) > best:
									m.set_u16(out + 2, (m.u16(out + 2) & 65505) | 1)
				if (f401a70(m.u16(out)) & 65535) == 277 and (f401a70(lix) & 65535) == 71:
					m.set_u32(out + 4, 0)
					m.set_u32(out + 8, 2000)
				if lix != 0:
					l10 += 1
			2:
				if lix != 0 and (m.u8(lzone + 143) & 4) == 0:
					match f401a70(lix) & 65535:
						82:
							if (m.u8(out + 2) & 31) == 2:
								var n: = mini(cnt + 1, 5)
								l50 += n * 200
								l4c += n * 200
						1099:
							if lp != p:
								l24 += 1
						1244:
							l50 -= 700
			3:
				if field_flag == 0 or ((f401a20(link) >> 20) & 31) != 22:
					match f401a70(link) & 65535:
						261, 1075:
							l48 += 700 + cnt * 700
						428:
							if cnt == 0:
								l24 += 1
							else:
								l20 += 1
						1015:
							l48 += 500 + cnt * 500
						1016:
							l40 += 500 + cnt * 500
						1076:
							l40 += 700 + cnt * 700
						1082:
							l40 += -500 - cnt * 500
						1203:
							l48 += cnt * 100
							l40 += cnt * 100
						1204:
							l48 -= cnt * 100
							l40 -= cnt * 100
						1231:
							l48 += -500 - cnt * 500
						1314:
							l20 += 1
						1415:
							l48 += -700 - cnt * 700
						1534:


							i = 0
							while i < m.u8(10557768 + q):
								if ((f401a20(m.u16(10560056 + q + i * 4) & 4095) >> 20) & 31) < 21:
									l48 += 100
								i += 1
			4:
				if field_flag == 0:
					m.set_u32(out + 4, m.u32(out + 4) + link)
			5:
				var own: = f401a70(m.u16(out)) & 65535
				if own == 730 or own == 1334:
					m.set_u32(out + 4, 0)
					m.set_u32(out + 8, 0)
					if (m.u8(lzone + 6) & 2) != 0:
						m.set_u32(out + 4, f445810(lix))
						m.set_u32(out + 8, f445850(lix))
			8:
				l50 += f445810(link)
				l4c += f445850(link)
			9:
				l50 += -500 - cnt * 500
				l4c += -500 - cnt * 500
			10:
				m.set_u32(acc, m.u32(acc) + 200)
			11:
				m.set_u32(acc, m.u32(acc) + cnt * 300)
			12:
				l50 += cnt * -200
		i += 1

	match f401a70(m.u16(out)) & 65535:
		11:
			l50 += f542f30(p, 553) * 500
		98:
			var fl: = m.u16(zone + 6)
			var n: = (fl >> 2) & 15
			if n > 4:
				n = 4
			var up: = ( ~ (fl >> 12)) & 1
			l50 += (n + up) * 100
			l4c += (n + up) * 100
		234:
			l50 += f542f50(0, 13) * 100
			l50 += f542f50(1, 13) * 100
		367:
			var j: = 0
			while j < m.u8(10557768 + q):
				if ((f401a20(m.u16(10560056 + q + j * 4) & 4095) >> 20) & 31) < 21:
					l50 += 100
				j += 1
		385:
			var n: = (f542f30(1, 1249) + f542f30(0, 1249) + f542f30(1, 61)\
			+ f542f30(0, 61)) * 300
			l50 += n
			l4c += n
		406:
			l50 += f542f50(0, 7) * 100
			l50 += f542f50(1, 7) * 100
		492:
			l50 += l10 * 500
		515:
			l50 += m.u8(10557766 + q) * 300
			l4c += m.u8(10557766 + q) * 300
		553:
			l50 += f542f30(p, 11) * 500
		615:
			if (m.u8(zone + 6) & 60) < 8:
				l24 += 1
				l8 = 1
			else:
				l20 += 1
				lc = 1
		759:
			for pl in 2:
				var pq: = pl * PS
				var j: = 0
				while j < m.u8(10557768 + pq):
					var gid: = f401a70(m.u16(10560056 + pq + j * 4) & 4095) & 65535
					if gid == 1210 or gid == 34 or gid == 721 or gid == 2034:
						l50 += 300
					j += 1
		761:
			l50 += f542f50(0, 10) * 200
			l50 += f542f50(1, 10) * 200
		808:
			var oq: = (( ~ p) & 1) * PS
			var j: = 0
			while j < m.u8(10557768 + oq):
				if ((f401a20(m.u16(10560056 + oq + j * 4) & 4095) >> 20) & 31) == 1:
					l50 += 500
				j += 1
			l50 += f542f50(1 - p, 1) * 500
		1111:
			l50 -= m.u8(10557766 + q) * 400
			l4c -= m.u8(10557766 + q) * 400
		1118:
			if f5431b0(1 - p) > 0:
				l50 -= 1000
		1413:
			l50 += f5431b0(1 - p) * -200
		1516:
			if p == (m.u8(10564594) & 1) and (m.u8(10564594) & 14) == 6:
				l50 += 300
		1518:
			if p != (m.u8(10564594) & 1) and (m.u8(10564594) & 14) == 6:
				l50 += 300
	if (m.u8(out + 2) & 31) == 13:
		l50 += f543130(p, 1252, 1) * 500
		l4c += f543130(p, 1252, 1) * 500

	for r in 6:
		var row: = 5891048 + r * 16
		var cid: = m.s16(row)
		var n: = f543010(1, cid) + f543010(0, cid)
		l50 += m.s16(row + ((m.u8(out + 2) >> 5) & 7) * 2) * n
	if (m.u8(out + 2) & 224) == 96:
		l50 += (f542f30(1, 1422) + f542f30(0, 1422)) * -500

	if (m.u32(10564588) & 512) == 0 and field_flag == 0:
		for pl in 2:
			var fz: = 10559268 + pl * PS
			var fix: = m.u16(fz) & 4095
			if fix == 0 or (m.u8(fz + 143) & 4) != 0 or (m.u8(fz + 6) & 2) == 0:
				continue
			if (m.u8(10564588) & 15) != (f542ce0(f401a70(fix)) & 65535):
				continue
			var fid: = f401a70(fix) & 65535
			if fid == 1069:
				if (m.u8(zone + 6) & 1) != 0:
					l4c += 500
			elif fid >= 329 and fid <= 334:
				var v: = m.s16(5890664 + ((m.u8(out + 2) & 31) + (fid - 329) * 24) * 2)
				l50 += v
				l4c += v
			elif fid >= 1125 and fid <= 1130:
				var v: = m.s16(5890952 + (((m.u8(out + 2) >> 5) & 7) + fid * 8 - 9000) * 2)
				l50 += v * 500
				l4c += v * -400
			break
	if p == (m.u8(10564594) & 1) and (m.u8(10564594) & 14) == 6\
	and f543010(1 - p, 1515) != 0:
		l50 -= 300
	l50 += f5451a0(p, z) * 500
	l4c += f5451a0(p, z) * 500
	var a44: = _s32c(m.u32(acc))
	var a38: = _s32c(m.u32(acc + 4))
	var atk: = 0
	var def: = 0
	var g: = m.u32(10564588)
	var reverse_modifiers: = ((g & 4096) != 0 and (g & 64) == 0)
	if not reverse_modifiers:
		atk = _s32c(m.u32(out + 4)) + l50 + l48 + a44
		def = _s32c(m.u32(out + 8)) + l4c + l40 + a38
	else:
		atk = _s32c(m.u32(out + 4)) - (l50 + l48 + a44)
		def = _s32c(m.u32(out + 8)) - (l4c + l40 + a38)
	m.set_u32(out + 4, atk)
	m.set_u32(out + 8, def)
	if _s32c(atk) < 0:
		m.set_u32(out + 4, 0)
	if _s32c(m.u32(out + 8)) < 0:
		m.set_u32(out + 8, 0)

	var halves: = l24
	if (m.u8(zone + 142) & 16) != 0:
		halves += 1
	if halves < l20:
		var v: = _s32c(m.u32(out + 4))
		for k in l20 - halves:
			v = _s32c(v * 2)
		m.set_u32(out + 4, v)
	if l20 < halves:
		for k in halves - l20:
			m.set_u32(out + 4, f53fbd0(_s32c(m.u32(out + 4))))
	if l8 < lc:
		var v: = _s32c(m.u32(out + 8))
		for k in lc - l8:
			v = _s32c(v * 2)
		m.set_u32(out + 8, v)
	if lc < l8:
		for k in l8 - lc:
			m.set_u32(out + 8, f53fbd0(_s32c(m.u32(out + 8))))
	if (g & 8192) != 0 and (g & 32) == 0 and field_flag == 0:
		var t: = m.u32(out + 4)
		m.set_u32(out + 4, m.u32(out + 8))
		m.set_u32(out + 8, t)
	return 0






func f548690(old: int, new: int) -> int:
	var lo: = old & 255
	var hi: = (old >> 8) & 255
	for pl in 2:
		for z in 11:
			var zone: = 10557788 + pl * PS + z * 148
			if (m.u32(zone) & 4095) == 0:
				continue
			var i: = 0
			while i < m.u16(zone + 136):
				var at: = zone + 8 + i * 2
				var link: = m.u16(at)
				if m.u8(zone + 72 + i * 2) == 2 and (link & 255) == lo and (link >> 8) == hi:
					m.set_u16(at, new)
				i += 1
	return 0






func f547ca0() -> int:
	var p: = cmd_player()


	present("cmd32", {"p": p})
	for z in 5:
		var zone: = 10557788 + (p & 1) * PS + z * 148
		var fl: = m.u16(zone + 142)
		if (fl & 4) != 0:
			m.set_u16(zone + 142, (fl & 65531) | 8)
		m.set_u8(zone + 142, m.u8(zone + 142) & 254)
		if (f401a70(m.u16(zone) & 4095) & 65535) == 1336:
			m.set_u8(zone + 7, m.u8(zone + 7) | 16)
	f571c30(10557764, p, 0, 1)
	finish()
	return 0



func f547d40() -> int:
	f5715c0(cmd_player(), cmd_a())
	finish()
	return 0



func f547d70() -> int:
	var p: = cmd_player()
	if cmd_a() != 0:
		m.set_u8(10557772 + (p & 1) * PS, m.u8(10557772 + (p & 1) * PS) | 1)
	if cmd_b() != 0:
		m.set_u8(10557772 + (p & 1) * PS, m.u8(10557772 + (p & 1) * PS) | 2)
	finish()
	return 0





func f547dd0() -> int:
	var p: = cmd_player()
	if (m.u8(10576257) & 1) == 0 or (m.u8(10564594) & 1) == 0:
		m.set_u16(10557784, 0)
		m.set_u16(10561196, 0)
		if cmd_a() != 0:
			var at: = 10557772 + (( - p - 1) & 1) * PS
			m.set_u8(at, m.u8(at) & 191)
		m.set_u16(10564594, (m.u16(10564594) & 34431) | 1536)
	finish()
	return 0




func f547e50() -> int:
	if (m.u8(10576257) & 1) == 0 or (m.u8(10564594) & 1) == 0:
		m.set_u16(10556608, ((m.u8(10571555) & 7) << 11) | (m.u32(10556608) & 51199))
		if cmd_b() != 0:
			m.set_u8(10564596, 0)
			m.set_u16(10564594, (m.u16(10564594) & 33663) | 768)
	finish()
	return 0



func f547ec0() -> int:
	if (m.u8(10576257) & 1) == 0 or (m.u8(10564594) & 1) == 0:
		m.set_u16(10556608, ((m.u8(10571555) & 7) << 8) | (m.u32(10556608) & 63743))
		if cmd_b() != 0:
			m.set_u8(10564596, 0)
			m.set_u16(10564594, (m.u16(10564594) & 33663) | 768)
	finish()
	return 0



func f547f30() -> int:
	m.set_u8(10556608, m.u8(10556608) | 64)
	finish()
	return 0




func f547f50() -> int:
	var p: = cmd_player()
	var a: = cmd_a()
	if (m.u8(10576257) & 1) == 0 or (m.u8(10564594) & 1) == 0:
		m.set_u8(10564596, 0)
		m.set_u16(10564594, (m.u16(10564594) & 34303) | 1408)
	f5715c0(p, a)
	finish()
	return 0



func f547fc0() -> int:
	var at: = 10557788 + (cmd_player() & 1) * PS + cmd_a() * 148
	if cmd_a() < 10 and (m.u16(at) & 4095) != 0:



		present("field_detach", {"p": cmd_player(), "zone": cmd_a(), 
			"card": f401a70(m.u16(at) & 4095), "flags": m.u8(at + 6), 
			"owner": (m.u16(at) >> 12) & 1, "hold": cmd_a() >= 5})
		headless_detached["%d:%d" % [cmd_player() & 1, cmd_a()]] = m.u16(at) & 4095
	m.set_u32(at, m.u32(at) & 4294963200)
	finish()
	return 0



func f548000() -> int:
	var tmp: = m.local(4)
	var v: = (cmd_b() << 16) | cmd_a()
	v = v ^ ((f401ad0(cmd_a() & 4095) ^ v) & 4095)
	m.set_u32(tmp, v)
	if (v & 4095) != 0:
		f544300(tmp)
	finish()
	return 0



func f548060() -> int:
	var p: = cmd_player()
	var z: = cmd_a()
	match step():
		0:
			var zone: = 10557788 + (p & 1) * PS + z * 148
			if (m.u32(zone) & 4095) == 0:
				finish()
				return 0
			f541cb0(DuelMem.MOVING_CARD, zone)
			f543780(p, z)
			present("field_to_banish", {"p": p, "zone": z, 
				"card": f401a70(m.u32(DuelMem.MOVING_CARD) & 4095), "flags": m.u8(DuelMem.MOVING_CARD + 6)})
			next_step()
		1:
			if not anim_busy():
				finish()
	return 0



func f548140() -> int:
	var p: = cmd_player()
	var z: = cmd_a()
	var zone: = 10557788 + (p & 1) * PS + z * 148
	match step():
		0:
			if (m.u32(zone) & 4095) != 0:
				next_step()
				return 0
		1:
			next_step()
			return 0
		2:
			m.set_u32(zone, m.u32(zone) | 1048576)
			f541cb0(DuelMem.MOVING_CARD, zone)
			f543780(p, z)
			present("field_to_banish", {"p": p, "zone": z, 
				"card": f401a70(m.u32(DuelMem.MOVING_CARD) & 4095), "flags": m.u8(DuelMem.MOVING_CARD + 6)})
			next_step()
			return 0
	finish()
	return 0



func f548280() -> int:
	var p: = cmd_player()
	var z: = cmd_a()
	var zone: = 10557788 + (p & 1) * PS + z * 148
	match step():
		0:
			if (m.u32(zone) & 4095) == 0:
				finish()
				return 0
			next_step()
		1:
			f541cb0(DuelMem.MOVING_CARD, zone)
			f541be0(p, z)
			var cid: = f401a70(m.u32(DuelMem.MOVING_CARD) & 4095)
			if not (cid > 1919 and cid < 2000):
				present("field_to_hand", {"p": p, "zone": z, "card": cid})
			next_step()
		_:
			f5437c0(p, z)
			finish()
	return 0



func f5484b0() -> int:
	var p: = cmd_player()
	var z: = cmd_a()
	var zone: = 10557788 + (p & 1) * PS + z * 148
	match step():
		0:
			if (m.u32(zone) & 4095) == 0:
				finish()
				return 0
			next_step()
		1:
			f541cb0(DuelMem.MOVING_CARD, zone)
			m.set_u32(zone, m.u32(zone) & 4294705151)
			var cid: = f401a70(m.u32(DuelMem.MOVING_CARD) & 4095)
			if not (cid > 1919 and cid < 2000):
				present("field_to_deck", {"p": p, "zone": z, "card": cid})
			next_step()
		_:
			f541be0(p, z)
			f543840(p, z)
			finish()
	return 0



func f548730() -> int:
	var sp: = cmd_a() & 255
	var sz: = cmd_a() >> 8
	var dp: = cmd_b() & 255
	var dz: = cmd_b() >> 8
	match step():
		0:
			if sz < 11 and dz < 11:
				next_step()
			else:
				finish()
		1:
			f541cb0(DuelMem.MOVING_CARD, f5419b0(sp, sz, 0))
			present("zone_move", {"from": cmd_a(), "to": cmd_b(), 
				"card": f401a70(m.u32(DuelMem.MOVING_CARD) & 4095)})
			next_step()
		_:
			var dst: = 10557788 + (dp & 1) * PS + dz * 148
			var src: = 10557788 + (sp & 1) * PS + sz * 148
			m.copy(dst, src, 148)
			f541cb0(dst, DuelMem.MOVING_CARD)
			m.clear(src, 148)
			m.set_u8(dst + 7, m.u8(dst + 7) & 253)
			if dz >= 5:
				m.set_u16(dst + 6, m.u16(dst + 6) & 65534)
			f548690((sz << 8) | sp, (dz << 8) | dp)
			finish()
	return 0



func f548910() -> int:
	var ap: = cmd_a() & 255
	var az: = cmd_a() >> 8
	var bp: = cmd_b() & 255
	var bz: = cmd_b() >> 8
	var za: = 10557788 + (ap & 1) * PS + az * 148
	var zb: = 10557788 + (bp & 1) * PS + bz * 148
	match step():
		0:
			if (m.u32(za) & 4095) != 0 and (m.u32(zb) & 4095) != 0:
				next_step()
			else:
				finish()
		1:
			f541cb0(DuelMem.MOVING_CARD, za)
			present("zone_swap", {"a": cmd_a(), "b": cmd_b()})
			next_step()
		_:
			var tmp: = m.local(148)
			m.copy(tmp, zb, 148)
			m.copy(zb, za, 148)
			m.copy(za, tmp, 148)
			m.set_u16(za + 6, m.u16(za + 6) & 65023)
			m.set_u16(zb + 6, m.u16(zb + 6) & 65023)
			var a: = (az << 8) | ap
			var b: = (bz << 8) | bp
			var t: = (bz << 8) | ((bp + 2) & 255)
			f548690(a, t)
			f548690(b, a)
			f548690(t, b)
			finish()
	return 0



func f548b70() -> int:
	f543e20(cmd_b(), cmd_a(), cmd_c())
	finish()
	return 0



func f548bb0() -> int:
	f543f80(((cmd_a() & 255) << 8) | cmd_player(), cmd_a() >> 8, cmd_b(), cmd_c())
	finish()
	return 0
