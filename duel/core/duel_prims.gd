class_name DuelPrims
extends DuelDecl









const H: = DuelMem.PLAYER
const PS: = DuelMem.PLAYER_SIZE




static func s16(v: int) -> int:
	v &= 65535
	return v - 65536 if v >= 32768 else v


static func s8(v: int) -> int:
	v &= 255
	return v - 256 if v >= 128 else v






const EFFECT_TABLE: = 5941816
const EFFECT_ROWS: = 430

func effect_column(row: int, offset: int) -> int:
	if row < 0:
		return 0
	if row >= EFFECT_ROWS:
		return 0
	return m.u32(EFFECT_TABLE + row * 24 + offset)





func f401a70(index: int) -> int:
	return cards.id_of(index)



func f401ad0(card_id: int) -> int:
	return cards.index_of(card_id)



func f401a20(index: int) -> int:
	return cards.prop(index)


func f401b50(index: int) -> int:
	if index < 0 or index >= cards.packs.size():
		return _unported(4201296)
	return cards.packs[index]



func ctype(index: int) -> int:
	return (cards.prop(index) >> 20) & 31



func f541950(index: int) -> int:
	var card_id: = f401a70(index)
	if card_id == 1910:
		return 3
	if card_id > 1910 and card_id < 1913:
		return 1
	var t: = ctype(index)
	if t == 21:
		return 8
	if t == 22:
		return 7
	if t == 23:
		return 9
	return (f401a20(index) >> 18) & 3



func f541c10(a: int, b: int) -> int:
	var u1: = f401a70(a)
	var u2: = f401a70(b)
	if u1 > 1999:
		u1 -= 2000
	if u2 > 1999:
		u2 -= 2000
	if u1 == u2:
		return 1
	if u1 < 1035:
		if u1 != 1034:
			if u1 == 34:
				return 1 if u2 == 34 or u2 == 1210 else 0
			if u1 == 61:
				return 1 if u2 == 61 or u2 == 1249 else 0
			if u1 != 1003:
				return 0
		return 1 if u2 == 1003 or u2 == 1034 else 0
	if u1 == 1210:
		return 1 if u2 == 34 or u2 == 1210 else 0
	if u1 != 1249:
		return 0
	return 1 if u2 == 61 or u2 == 1249 else 0



func f541ce0(card_id: int) -> int:
	card_id &= 65535
	return 1 if card_id > 725 and (card_id < 729 or card_id == 766) else 0





func f5419b0(p: int, loc: int, i: int) -> int:
	var q: = (p & 1) * PS
	match loc:
		11:
			return 10559416 + q + i * 4
		12:
			return 10560376 + q + i * 4
		13:
			return 10559736 + q + i * 4
		14:
			return 10560056 + q + i * 4
		15:
			return 10560696 + q + i * 4
	return 10557788 + (loc + i) * 148 + q



func f541a90(p: int, loc: int, i: int) -> int:
	return m.u32(f5419b0(p, loc, i)) & 4095





func f541cb0(dst: int, src: int) -> int:
	m.set_u32(dst, m.u32(src))
	return 0



func f541cc0(a: int, b: int) -> int:
	var t: = m.u32(a)
	m.set_u32(a, m.u32(b))
	m.set_u32(b, t)
	return 0



func f541b90(base: int, p: int, amount: int) -> int:
	var at: = base + (p & 1) * PS
	if amount < m.u16(at):
		m.set_u16(at, m.u16(at) - amount)
	else:
		m.set_u16(at, 0)
	return 0



func f541bd0(addr: int) -> int:
	m.set_u32(addr, m.u32(addr) & 3997712383)
	return 0



func f541be0(p: int, z: int) -> int:
	f541bd0(DuelMem.zone(p, z))
	return 0



func f53f980(dst: int, size: int) -> int:
	m.clear(dst, size)
	return 0



func f53f9a0(dst: int, src: int, size: int) -> int:
	m.copy(dst, src, size)
	return 0






func f53fcd0() -> int:
	return m.u16(5941072)



func f53fce0(value: int) -> int:
	m.set_u16(5941072, value & 65535)
	return 0



func f53fcf0() -> int:
	return int(m.u16(5941072) == 0)



func f540410() -> int:
	return (1 << (m.u8(5958940) & 31)) & 65535





func f542b50(p: int) -> int:
	var q: = (p & 1) * PS
	var owner: = (p & 1) << 12
	m.clear(10559736 + p * PS, 320)
	var deck: = DuelMem.DECKS + p * DuelMem.DECK_SIZE
	var n: = m.u16(deck + 220)
	m.set_u8(10557767 + q, 0)
	for i in n:
		var at: = 10559736 + q + i * 4
		m.set_u32(at, (m.u16(deck + i * 2) & 4095) | (m.u32(at) & 4294959104) | owner)
		m.set_u8(10557767 + q, m.u8(10557767 + q) + 1)
	n = m.u16(deck + 224)
	m.set_u8(10557769 + q, 0)
	for i in n:
		var at: = 10560376 + q + i * 4
		m.set_u32(at, (m.u16(deck + 190 + i * 2) & 4095) | (m.u32(at) & 4294959104) | owner)
		m.set_u8(10557769 + q, m.u8(10557769 + q) + 1)
	return 0



func f5426d0(p: int, mult: int) -> int:
	var q: = (p & 1) * PS
	var count_at: = 10557767 + q
	if m.u8(count_at) == 0:
		return 0
	var swaps: = m.u8(count_at) * mult
	while swaps > 0:
		var a: = rng.rand()
		var n: = m.u8(count_at)
		var b: = rng.rand()
		var ai: = a % n
		var bi: = b % n
		var aa: = 10559736 + q + ai * 4
		var ba: = 10559736 + q + bi * 4
		f541cc0(aa, ba)
		swaps -= 1
	if p != 0:
		for piece in range(16, 21):
			f542630(1, piece, 20)
	return 0



func f542630(p: int, card_id: int, limit: int) -> int:
	p &= 1
	var q: = p * PS
	var n: = m.u8(10557767 + q)
	if n == 0:
		return 0
	var i: = 0
	while s16(f401a70(m.u16(10559736 + q + i * 4) & 4095)) != s16(card_id):
		i += 1
		if m.u8(10557767 + q) <= i:
			return 0
	var lim: = limit & 65535
	if m.u8(10557767 + q) <= lim:
		lim = m.u8(10557767 + q)
	var r: = rng.rand()
	var index: = r % lim
	f541cc0(10559736 + q + index * 4, 10559736 + q + i * 4)
	return 0



func f542520(p: int, entry_addr: int) -> int:
	p &= 1
	var q: = p * PS
	var n: = m.u8(10557767 + q)
	var at: = 10559736 + q + n * 4
	while n != 0:
		f541cb0(at, at - 4)
		n -= 1
		at -= 4
	m.set_u8(10557767 + q, m.u8(10557767 + q) + 1)
	m.set_u32(entry_addr, m.u32(entry_addr) & 4294705151)
	f541cb0(10559736 + q, entry_addr)
	return 0



func f5425a0(p: int, entry_addr: int) -> int:
	var q: = (p & 1) * PS
	f541cb0(10559736 + q + m.u8(10557767 + q) * 4, entry_addr)
	m.set_u8(10557767 + q, m.u8(10557767 + q) + 1)
	return 0



func f5425e0(p: int, entry_addr: int) -> int:
	var q: = (p & 1) * PS
	f541cb0(10560376 + m.u8(10557769 + q) * 4 + q, entry_addr)
	m.set_u8(10557769 + q, m.u8(10557769 + q) + 1)
	return 0



func f542790(p: int, i: int, out_addr: int) -> int:
	var q: = (p & 1) * PS
	var count_at: = 10557767 + q
	if i >= m.u8(count_at):
		return 0
	var at: = 10559736 + q + i * 4
	f541cb0(out_addr, at)
	var n: = m.u8(count_at)
	m.set_u8(count_at, n - 1)
	if i < ((n - 1) & 255):
		while i < m.u8(count_at):
			f541cb0(at, at + 4)
			i += 1
			at += 4
	return 1



func f542810(p: int, entry_addr: int) -> int:
	p &= 1
	var q: = p * PS
	var n: = m.u8(10557767 + q)
	for i in n:
		if m.u32(entry_addr) == m.u32(10559736 + q + i * 4):
			m.set_u8(10557767 + q, n - 1)
			var j: = i
			var at: = 10559736 + q + j * 4
			while j < m.u8(10557767 + q):
				f541cb0(at, at + 4)
				j += 1
				at += 4
			return 1
	return 0



func f5428a0(p: int, card_id: int, out_addr: int) -> int:
	p &= 1
	var q: = p * PS
	if m.u8(10557767 + q) == 0:
		return 0
	var i: = 0
	while true:
		if s16(f401a70(m.u16(10559736 + q + i * 4) & 4095)) == s16(card_id):
			var at: = 10559736 + q + i * 4
			f541cb0(out_addr, at)
			m.set_u8(10557767 + q, m.u8(10557767 + q) - 1)
			while i < m.u8(10557767 + q):
				f541cb0(at, at + 4)
				i += 1
				at += 4
			return 1
		i += 1
		if i >= m.u8(10557767 + q):
			return 0
	return 0



func f542960(p: int) -> int:
	var tmp: = m.local(4)
	if f542790(p, 0, tmp) != 0:
		f544c50(p, tmp)
	return 0



func f542990(p: int, entry_addr: int) -> int:
	p &= 1
	var q: = p * PS
	var n: = m.u8(10557769 + q)
	for i in n:
		if m.u32(entry_addr) == m.u32(10560376 + q + i * 4):
			m.set_u8(10557769 + q, n - 1)
			var j: = i
			var at: = 10560376 + q + j * 4
			while j < m.u8(10557769 + q):
				f541cb0(at, at + 4)
				j += 1
				at += 4
			return 1
	return 0






func f544c50(p: int, entry_addr: int) -> int:
	var q: = (p & 1) * PS
	var n: = m.u8(10557766 + q)
	var entry: = m.u32(entry_addr)
	if (entry & 4095) == 0:
		return 0
	if f401a70(entry & 4095) >= 1920 and f401a70(entry & 4095) < 2000:
		return 0
	if f541950(entry & 4095) == 2:
		f5425e0((entry >> 12) & 1, entry_addr)
		return 0
	f541cb0(10559416 + n * 4 + q, entry_addr)
	m.set_u8(10557766 + q, m.u8(10557766 + q) + 1)
	return 0



func f544d10(p: int, entry_addr: int) -> int:
	p &= 1
	var q: = p * PS
	var i: = 0
	while i < m.u8(10557766 + q):
		if m.u32(10559416 + q + i * 4) == m.u32(entry_addr):
			m.set_u8(10557766 + q, m.u8(10557766 + q) - 1)
			var at: = 10559416 + q + i * 4
			while i < m.u8(10557766 + q):
				f541cb0(at, at + 4)
				i += 1
				at += 4
			return 1
		i += 1
	return 0



func f544db0(p: int, entry_addr: int) -> int:
	var q: = (p & 1) * PS
	for i in m.u8(10557766 + q):
		if m.u32(10559416 + q + i * 4) == m.u32(entry_addr):
			return i
	return -1



func f544e00(p: int) -> int:
	var q: = (p & 1) * PS
	var count_at: = 10557766 + q
	var i: = 0
	var at: = 10559416 + q
	while i < m.u8(count_at):
		if (m.u32(at) & 4095) == 0:
			m.set_u8(count_at, m.u8(count_at) - 1)
			var j: = i
			var at2: = at
			while j < m.u8(count_at):
				f541cb0(at2, at2 + 4)
				j += 1
				at2 += 4
		else:
			i += 1
			at += 4
	return 0





func f544300(entry_addr: int) -> int:
	var entry: = m.u32(entry_addr)
	var owner: = (entry >> 12) & 1
	var q: = owner * PS
	var n: = m.u8(10557768 + q)
	if (entry & 4095) == 0:
		return 0
	if f401a70(entry & 4095) > 1919 and f401a70(entry & 4095) < 2000:
		return 0
	m.set_u32(entry_addr, m.u32(entry_addr) & 4294705151)
	f541cb0(10560056 + n * 4 + q, entry_addr)
	m.set_u8(10557768 + q, m.u8(10557768 + q) + 1)
	return 0



func f5443a0(entry_addr: int) -> int:
	var entry: = m.u32(entry_addr)
	var owner: = (entry >> 12) & 1
	var count_at: = 10557770 + owner * PS
	var n: = m.u8(count_at)
	if (entry & 4095) == 0:
		return 0
	if f401a70(entry & 4095) > 1919 and f401a70(entry & 4095) < 2000:
		return 0
	m.set_u32(entry_addr, m.u32(entry_addr) & 4294705151)
	f541cb0(10560696 + n * 4 + owner * PS, entry_addr)
	m.set_u16(10561016 + (m.u8(count_at) + owner * 1706) * 2, 0)
	m.set_u8(count_at, m.u8(count_at) + 1)
	return 0



func f5446c0(p: int, i: int) -> int:
	var q: = (p & 1) * PS
	var count_at: = 10557768 + q
	if i >= m.u8(count_at):
		return 0
	m.set_u8(count_at, m.u8(count_at) - 1)
	var at: = 10560056 + q + i * 4
	while i < m.u8(count_at):
		f541cb0(at, at + 4)
		i += 1
		at += 4
	return 1



func f544740(p: int, i: int, out_addr: int) -> int:
	var q: = (p & 1) * PS
	var count_at: = 10557768 + q
	if i >= m.u8(count_at):
		return 0
	var at: = 10560056 + q + i * 4
	f541cb0(out_addr, at)
	var n: = m.u8(count_at)
	m.set_u8(count_at, n - 1)
	if i < ((n - 1) & 255):
		while i < m.u8(count_at):
			f541cb0(at, at + 4)
			i += 1
			at += 4
	return 1



func f5447d0(p: int, entry_addr: int) -> int:
	var q: = (p & 1) * PS
	var i: = m.u8(10557768 + q) - 1
	while i >= 0:
		if m.u32(entry_addr) == m.u32(10560056 + q + i * 4):
			return f5446c0(p, i)
		i -= 1
	return 0



func f544830(p: int, index: int) -> int:
	var q: = (p & 1) * PS
	for i in m.u8(10557768 + q):
		if (m.u32(10560056 + q + i * 4) & 4095) == (index & 65535):
			return f5446c0(p, i)
	return 0





func f542c40(p: int, z: int) -> int:
	m.clear(DuelMem.zone(p, z), 148)
	headless_detached.erase("%d:%d" % [p & 1, z])
	return 0




func f5422b0(p: int, z: int, entry_addr: int, a4: int, a5: int) -> int:
	var zone: = 10557788 + z * 148 + (p & 1) * PS
	m.clear(zone, 148)
	f541cb0(zone, entry_addr)
	m.set_u16(zone + 4, m.u16(DuelMem.PLACE_SEQ))
	m.set_u16(DuelMem.PLACE_SEQ, m.u16(DuelMem.PLACE_SEQ) + 1)
	m.set_u16(zone + 6, ((((a5 & 1) | 2304) << 1) | (a4 & 1) | (m.u16(zone + 6) & 65532)))
	var not_owner: = 1 if (p != ((m.u32(entry_addr) >> 12) & 1)) else 0
	m.set_u16(zone + 144, m.u16(zone + 144) ^ ((((not_owner << 1) ^ m.u8(zone + 144)) & 2)))
	if (a4 == 0 and a5 != 0):
		var flags: = 10557786 + (p & 1) * PS
		m.set_u16(flags, m.u16(flags) & ~ (1 << (z & 31)))
	if f541ce0(f401a70(m.u16(entry_addr) & 4095)) != 0:
		m.set_u8(zone + 142, m.u8(zone + 142) | 8)
	return 0



func csub(index: int) -> int:
	return (cards.prop(index) >> 17) & 7




func f5423a0(p: int, z: int, entry_addr: int, a4: int) -> int:
	var q: = (p & 1) * PS
	var zone: = 10558528 + z * 148 + q
	var index: = m.u16(entry_addr) & 4095
	if ctype(index) == 22:
		var t: = ctype(index)
		if t > 20 and t < 23 and csub(index) == 2:
			zone = 10559268 + q
	f541cb0(zone, entry_addr)
	m.set_u16(zone + 4, m.u16(DuelMem.PLACE_SEQ))
	m.set_u16(DuelMem.PLACE_SEQ, m.u16(DuelMem.PLACE_SEQ) + 1)
	m.set_u8(zone + 144, m.u8(zone + 144) & 254)
	m.set_u16(zone + 6, ((a4 & 1) << 1) | (m.u16(zone + 6) & 65472))
	m.set_u16(zone + 142, (m.u8(zone + 142) & 31) | 480)
	var not_owner: = 1 if p != ((m.u32(entry_addr) >> 12) & 1) else 0
	m.set_u16(zone + 144, (not_owner << 1) | (m.u16(zone + 144) & 65529))
	if a4 == 0 and ctype(index) == 22:
		var t: = ctype(index)
		if t > 20 and t < 23 and csub(index) == 5:
			return 0
		if f542f30(0, 1180) == 0 and f542f30(1, 1180) == 0:
			m.set_u8(zone + 143, m.u8(zone + 143) | 2)
	return 0




func f542e60(p: int, card_id: int, skip: int) -> int:
	var index: = f401ad0(card_id)
	var z0: = 0
	var z1: = 4
	if ctype(index) >= 21:
		z0 = 5
		z1 = 10
	var count: = 0
	var z: = z0
	while z <= z1:
		var zone: = DuelMem.zone(p, z)
		var ix: = m.u16(zone) & 4095
		if ix != 0 and z != skip and (m.u8(zone + 6) & 2) != 0 and (m.u8(zone + 143) & 4) == 0:
			if ctype(ix) < 21 or (m.u8(zone + 144) & 1) == 0:
				if s16(f401a70(ix)) == s16(card_id):

					count += 1
		z += 1
	return count



func f542f30(p: int, card_id: int) -> int:
	return f542e60(p, card_id, -1)



func f542da0(p: int, card_id: int) -> int:
	for z in range(5, 11):
		var zone: = DuelMem.zone(p, z)
		if (m.u16(zone) & 4095) != 0 and (m.u8(zone + 6) & 2) != 0:
			if s16(f401a70(m.u16(zone) & 4095)) == s16(card_id):
				return z
	return -1



func f543a30(p: int, card_id: int) -> int:
	var count: = 0
	for z in 11:
		var zone: = DuelMem.zone(p, z)
		var ix: = m.u16(zone) & 4095
		if ix != 0 and (m.u32(zone) & 4095) != 0 and (m.u8(zone + 6) & 2) != 0\
		and (m.u8(zone + 143) & 4) == 0:
			if s16(f401a70(ix)) == s16(card_id):
				count += 1
	return count



func f545060(p: int, card_id: int) -> int:
	var q: = (p & 1) * PS
	var count: = 0
	for i in m.u8(10557766 + q):
		if s16(f401a70(m.u16(10559416 + q + i * 4) & 4095)) == s16(card_id):
			count += 1
	return count



func f545620(p: int, z: int, card_id: int) -> int:
	p &= 1
	var zone: = DuelMem.zone(p, z)
	var count: = 0
	var n: = m.u16(zone + 136)
	for i in n:
		var link: = m.u16(zone + 8 + i * 2)
		var kind: = m.u8(zone + 72 + i * 2)
		var lz: = (link >> 8) & 255
		var other: = m.u16(DuelMem.zone(link & 1, lz)) & 4095
		if (card_id != 348 and card_id != 1058 and card_id != 1244)\
		or (m.u8(DuelMem.zone(link & 1, lz) + 143) & 4) == 0:
			match kind:
				1, 2, 10:
					pass
				3, 13, 14:
					other = link
				_:
					continue
			if s16(f401a70(other)) == s16(card_id):
				count += 1
	return count



func f53d660(p: int) -> int:
	for piece in range(16, 21):
		if f545060(p, piece) == 0:
			return 0
	return 1



func f53d6c0(p: int) -> int:
	if f542f30(p, 1528) == 0:
		return 0
	for card_id in range(1541, 1545):
		if f542da0(p, card_id) < 0:
			return 0
	return 1




func f53d730(force: int) -> int:
	var state: = m.u8(10576256)
	var checking: = false
	if (m.u32(10556596) & 512) == 0:
		checking = state > 1 and state < 9
	else:
		checking = state == 2
	if not checking and force == 0:
		return 0
	if (m.u32(10576256) & 256) != 0 and (m.u16(10564594) & 1) != 0:
		return 0
	var lp0: = m.u16(10557764)
	var lp1: = m.u16(10561176)
	var turn: = m.u16(10564594)
	if lp0 == 0 or lp1 == 0:
		turn |= 96
		if lp1 < lp0:
			turn = (turn & 65471) | 32
		if lp0 < lp1:
			turn = (turn & 65503) | 64
		m.set_u16(10564594, turn)
		m.set_u8(10564588, m.u8(10564588) | 16)
		return 1
	var f0: = m.u16(10557770)
	var f1: = m.u16(10561182)
	var loser_flag: = 0
	var p0_lost: = false
	if (f0 & 256) == 0 and (f1 & 256) == 0:
		f0 = f0 ^ ((((1 if f53d660(0) != 0 else 0) << 9) ^ f0) & 512)
		m.set_u16(10557770, f0)
		f1 = f1 ^ ((((1 if f53d660(1) != 0 else 0) << 9) ^ f1) & 512)
		m.set_u16(10561182, f1)
		var s: = (f0 & 512) >> 9
		if s == 0 and (f1 & 512) == 0:
			f0 = f0 ^ ((((1 if f53d6c0(0) != 0 else 0) << 10) ^ f0) & 1024)
			m.set_u16(10557770, f0)
			f1 = f1 ^ ((((1 if f53d6c0(1) != 0 else 0) << 10) ^ f1) & 1024)
			m.set_u16(10561182, f1)
			s = (f0 & 1024) >> 10
			if s == 0 and (f1 & 1024) == 0:
				return 0
			loser_flag = f1 & 1024
		else:
			loser_flag = f1 & 512
		turn |= 96
		if loser_flag == 0:
			turn = (turn & 65471) | 32
		p0_lost = s == 0
	else:
		turn |= 96
		if (f0 & 256) == 0:
			turn = (turn & 65471) | 32
		p0_lost = (f1 & 256) == 0
	if p0_lost:
		turn = (turn & 65503) | 64
	m.set_u16(10564594, turn)
	m.set_u8(10564588, m.u8(10564588) | 16)
	return 1




func f54b910(p: int, amount: int) -> int:
	var before: = m.u16(DuelMem.pl(p & 1))
	if amount >= 0:
		var at: = 10557764 + (p & 1) * PS
		m.set_u16(at, m.u16(at) + amount)
	else:
		f541b90(10557764, p, - amount)
	present("lp_total", {"p": p & 1, "from": before, "to": m.u16(DuelMem.pl(p & 1)), "amount": amount})
	return 0
