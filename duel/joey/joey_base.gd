class_name JoeyBase
extends JoeyFrontier







const IMAGE_FILE: = "common/duel/joey_image.bin"

var m: = JoeyMem.new()



var visual_busy_query: Callable
var visual_busy_site: = 0


var visual_object_query: Callable

var visual_phase_hover_query: Callable
const _VISUAL_ARENA: = JoeyMem.STACK + JoeyMem.STACK_SIZE
const _VISUAL_OBJECT_SIZE: = 64
const _VISUAL_OBJECT_MAX: = 512
var _visual_object_slots: Dictionary = {}


func visual_busy(kind: String, player: int = 0, zone: int = 0, native_site: int = 0) -> bool:
	var previous: = visual_busy_site
	visual_busy_site = native_site
	var result: = bool(visual_busy_query.call(kind, player, zone)) if visual_busy_query.is_valid() else false
	visual_busy_site = previous
	return result




func visual_reset_input_ack() -> void :
	m.set_u8(6238176, 0)





func f41b050(index: int) -> int:
	present("41b050", {"args": [index]})
	return 0


func _visual_object_from_renderer(kind: String, player: int, area: int, index: int) -> int:
	if not visual_object_query.is_valid():
		return 0
	var value: Variant = visual_object_query.call(kind, player, area, index)
	if not value is Dictionary or value.is_empty() or not bool(value.get("exists", true)):
		return 0
	var key: = "%s/%d/%d/%d" % [kind, player, area, index]
	if not _visual_object_slots.has(key):
		if _visual_object_slots.size() >= _VISUAL_OBJECT_MAX:
			push_error("Demasiados objetos de presentacion proyectados")
			return 0
		_visual_object_slots[key] = _VISUAL_ARENA + _visual_object_slots.size() * _VISUAL_OBJECT_SIZE
		var size: = _VISUAL_ARENA - JoeyMem.BASE + _VISUAL_OBJECT_MAX * _VISUAL_OBJECT_SIZE
		if m.bytes.size() < size:
			m.bytes.resize(size)
	var pointer: = int(_visual_object_slots[key])
	m.clear(pointer, _VISUAL_OBJECT_SIZE)
	m.set_u32(pointer + 16, int(value.get("index", 0)))
	m.set_u16(pointer + 36, int(value.get("ref", 0)))
	return pointer



func _deferred_bytes(address: int, size: int) -> String:
	if size <= 0 or size >= 4096:
		return ""
	return m.bytes.slice((address & 4294967295) - JoeyMem.BASE, (address & 4294967295) - JoeyMem.BASE + size).hex_encode()
var cards: CardTables

var rng: = MsvcRand.new()

var recorded: Array[PackedInt32Array] = []


func _init(tables: CardTables) -> void :
	cards = tables



func load_data(data_dir: String) -> bool:
	var image: = FileAccess.get_file_as_bytes(data_dir.path_join(IMAGE_FILE))
	if image.is_empty() or not m.load_image(image):
		return false
	init_application()
	return true


static func s16(v: int) -> int:
	v &= 65535
	return v - 65536 if v >= 32768 else v






func f4022e0(index: int) -> int:
	index &= 65535
	if index > 1115 or index >= cards.ids.size():
		return 65535
	return cards.ids[index]




func f402460(card_id: int) -> int:
	card_id &= 65535
	if card_id > 3999:
		return 0
	return cards.int_ids[card_id % 2000] + int(card_id > 1999)



func f4024e0(index: int) -> int:
	index &= 4294967295
	return cards.packs[index] if index < cards.packs.size() else 0



func f4025f0(index: int) -> int:
	return cards.prop(index & 2047)



func f4025d0(index: int) -> int:
	return (f4025f0(index) >> 20) & 31



func f402650(index: int) -> int:
	var kind: = s16(f4025d0(index))
	if kind == 21:
		return 9
	if kind == 22:
		return 8
	return f4025f0(index) >> 29



func f402690(index: int) -> int:
	if s16(f4025d0(index)) != 0 and (f4025d0(index) & 65535) < 21:
		return 1
	return 0



func f4026c0(index: int) -> int:
	var kind: = f4025d0(index) & 65535
	if kind > 20:
		if kind < 24:
			return 0
		if kind == 24:
			return 10
	return (f4025f0(index) >> 25) & 15



func f402700(index: int) -> int:
	var kind: = f4025d0(index) & 65535
	if kind > 20 and kind < 23:
		return (f4025f0(index) >> 17) & 7
	return 0




func f402740(index: int) -> int:
	var card_id: = f4022e0(index) & 65535
	if card_id == 1910:
		return 3
	if card_id > 1910 and card_id < 1913:
		return 1
	var kind: = s16(f4025d0(index))
	if kind == 21:
		return 8
	if kind == 22:
		return 7
	if kind == 23:
		return 9
	return (f4025f0(index) >> 18) & 3



func f4027b0(index: int) -> int:
	var kind: = f4025d0(index) & 65535
	if kind > 20:
		if kind < 24:
			return 0
		if kind == 24:
			return 4000
	return ((f4025f0(index) >> 9) & 511) * 10



func f402800(index: int) -> int:
	var kind: = f4025d0(index) & 65535
	if kind > 20:
		if kind < 24:
			return 0
		if kind == 24:
			return 4000
	return (f4025f0(index) & 511) * 10







func f5b9170(op: int, a: int, b: int, c: int) -> int:
	recorded.append(PackedInt32Array([op & 65535, a & 65535, b & 65535, c & 65535]))
	if (m.u32(JoeyMem.MODE) & 384) == 128:
		return 0
	op &= 65535
	match op & 4095:
		96:
			a = rng.rand()
			b = a >> 16
		100, 101, 102, 103, 104, 106, 107, 125, 126, 194, 203, 210, 211, 212, \
		215, 220, 221, 222:
			a = (f4022e0(a & 4095) & 4095) | (a & 61440)
		113, 119, 165, 166, 170:
			b = (f4022e0(b & 4095) & 4095) | (b & 61440)
	var command: = PackedInt32Array([op, a & 65535, b & 65535, c & 65535])
	var n: = m.u16(JoeyMem.QUEUE_COUNT)
	if n < JoeyMem.QUEUE_MAX:
		var at: = JoeyMem.QUEUE + n * 8
		for i in 4:
			m.set_u16(at + i * 2, command[i])
		m.set_u16(JoeyMem.QUEUE_COUNT, n + 1)
	var copy: = m.local(8)
	for i in 4:
		m.set_u16(copy + i * 2, command[i])
	f449d50(copy)
	return 0






const VERSION: = 6238852

const GAME_KIND: = 6238868


const DECKS: = 10833504
const DECK_SIZE: = 226


func init_application() -> void :
	m.set_u32(VERSION, (m.u32(6206976) + 11) * 100)



func f44baa0() -> int:
	return m.u32(VERSION)



func f44b980() -> int:
	return int(m.u32(GAME_KIND) == 3)



func f5bddf0(address: int, size: int) -> int:
	m.clear(address, size)
	return 0




func is_token(index: int) -> bool:
	if f4022e0(index) & 65535 < 1920:
		return false
	return f4022e0(index) & 65535 <= 1923



func f5bde10(dst: int, src: int, size: int) -> int:
	var i: = 0
	while i + 4 <= size:
		m.set_u32(dst + i, m.u32(src + i))
		i += 4
	while i < size:
		m.set_u8(dst + i, m.u8(src + i))
		i += 1
	return dst



func f5675d0(a: int, b: int) -> int:
	var t: = m.u32(a)
	m.set_u32(a, m.u32(b))
	m.set_u32(b, t)
	return 0



func f5bddb0(n: int) -> int:
	if _s32(f44baa0()) < 1000:
		return _cdiv_rem(rng.rand(), n)
	return _cdiv(rng.rand() * n, 32767)




func f568ed0(p: int, card_id: int, limit: int) -> int:
	p &= 1
	var count: = m.u8(JoeyMem.pl(p) + JoeyMem.P_DECK_N)
	if count == 0:
		return 0
	var deck: = JoeyMem.pl(p) + JoeyMem.P_DECK
	var i: = 0
	while s16(f4022e0(m.u16(deck + i * 4) & 4095)) != s16(card_id):
		i += 1
		if count <= i:
			return 0
	limit &= 65535
	if count <= limit:
		limit = count
	f5675d0(deck + f5bddb0(limit) * 4, deck + i * 4)
	return 0




func f568d80(p: int, n: int) -> int:
	var q: = p & 1
	var count: = m.u8(JoeyMem.pl(q) + JoeyMem.P_DECK_N)
	if count == 0:
		return 0
	var deck: = JoeyMem.pl(q) + JoeyMem.P_DECK
	if _s32(f44baa0()) < 1001:
		var swaps: = count * n
		while swaps > 0:
			var a: = f5bddb0(count)
			var b: = f5bddb0(count)
			f5675d0(deck + a * 4, deck + b * 4)
			swaps -= 1
		if (((m.u16(JoeyMem.MODE) >> 1) & 3) >> (p & 31) & 1) != 0:
			for card_id in range(16, 21):
				f568ed0(1, card_id, 20)
		return 0
	var k: = count
	while k > 0:
		f5675d0(deck + (k - 1) * 4, deck + f5bddb0(k) * 4)
		k -= 1
	return 0





func f569380(p: int) -> int:
	var local: = int(p == (( ~ m.u16(JoeyMem.MODE)) & 1))
	var source: = DECKS + local * DECK_SIZE
	var q: = p & 1
	var pl: = JoeyMem.pl(q)
	var identity: = 1

	f5bddf0(JoeyMem.PLAYER + p * JoeyMem.PLAYER_SIZE + JoeyMem.P_DECK, 320)
	m.set_u8(pl + JoeyMem.P_DECK_N, 0)
	for i in m.u16(source + 220):
		var at: = pl + JoeyMem.P_DECK + i * 4
		m.set_u32(at, (m.u16(source + i * 2) & 4095) | (m.u32(at) & 4294959104) | (q << 12))
		if _s32(f44baa0()) > 1000:
			m.set_u32(at, ((identity & 127) << 24) | (m.u32(at) & 2164260863))
			identity += 1
		m.set_u8(pl + JoeyMem.P_DECK_N, m.u8(pl + JoeyMem.P_DECK_N) + 1)
	m.set_u8(pl + JoeyMem.P_FUSION_N, 0)
	for i in m.u16(source + 224):
		var at: = pl + JoeyMem.P_FUSION + i * 4
		m.set_u32(at, (m.u16(source + 190 + i * 2) & 4095) | (m.u32(at) & 4294959104) | (q << 12))
		if _s32(f44baa0()) > 1000:
			m.set_u32(at, ((identity & 127) << 24) | (m.u32(at) & 2164260863))
			identity += 1
		m.set_u8(pl + JoeyMem.P_FUSION_N, m.u8(pl + JoeyMem.P_FUSION_N) + 1)

	m.set_u16(JoeyMem.PLAYER + p * JoeyMem.PLAYER_SIZE + 6, identity)
	return 0



func f5b9e50() -> int:
	f5bddf0(JoeyMem.PLAYER, 6868)
	f5bddf0(10833984, 52)
	f5bddf0(10846880, 776)
	f5bddf0(10836148, 2)
	f5bddf0(JoeyMem.CMD, 2068)
	f5bddf0(10834048, 20)
	f5bddf0(10836160, 1164)
	f5bddf0(JoeyMem.BATTLE, 332)
	f5bddf0(10844576, 1460)
	if f44b980() == 0:
		f5bddf0(10846048, 828)
	else:
		m.set_u8(JoeyMem.TURN, m.u8(JoeyMem.TURN) | 16)
	f569380(0)
	f569380(1)
	var first: = (m.u16(JoeyMem.MODE) >> 3) & 1
	f568d80(first, 8)
	f568d80(1 - first, 8)
	m.set_u16(JoeyMem.pl(0) + JoeyMem.P_LP, 8000)
	m.set_u16(JoeyMem.pl(1) + JoeyMem.P_LP, 8000)
	return 1




func f5bfeb0(a: int, b: int, seed: int) -> int:
	rng.srand(seed)
	m.set_u32(10833488, 0)
	m.set_u32(10833492, 0)
	m.set_u32(10833496, 0)
	var low: = (((b & 1) << 3) ^ (a & 1)) & 65535
	var players: = (((1 << ((1 - (low & 1)) & 31)) & 255) & 3) << 1
	var mode: = players | low
	if _s32(f44baa0()) < 1000:
		mode = (players & 65533) | low | 4
	m.set_u16(JoeyMem.MODE, mode)
	match m.u32(GAME_KIND):
		3:
			m.set_u16(JoeyMem.MODE, mode & 65145)
		4, 5, 6:
			m.set_u16(JoeyMem.MODE, m.u16(JoeyMem.MODE) | 128)
		7:
			m.set_u16(JoeyMem.MODE, m.u16(JoeyMem.MODE) | 6)
	m.set_u16(JoeyMem.MODE + 2, 0)
	f5b9e50()
	if m.u32(GAME_KIND) == 4 and f479b30() != 0:
		m.set_u16(JoeyMem.MODE, m.u16(JoeyMem.MODE) ^ 1)
	return 0


static func _s32(v: int) -> int:
	v &= 4294967295
	return v - 4294967296 if v >= 2147483648 else v



static func _cdiv(a: int, b: int) -> int:
	var q: = absi(a) / absi(b)
	return q if (a < 0) == (b < 0) else - q


static func _cdiv_rem(a: int, b: int) -> int:
	return a - _cdiv(a, b) * b






func f45e240(index: int) -> int:
	m.set_u32(6209252, index)
	return 0





func f5700f0(p: int, loc: int, i: int) -> int:
	var q: = (p & 1) * JoeyMem.PLAYER_SIZE
	match loc & 4294967295:
		11: return JoeyMem.PLAYER + q + JoeyMem.P_HAND + i * 4
		12: return JoeyMem.PLAYER + q + JoeyMem.P_FUSION + i * 4
		13: return JoeyMem.PLAYER + q + JoeyMem.P_DECK + i * 4
		14: return JoeyMem.PLAYER + q + JoeyMem.P_GRAVE + i * 4
		15: return JoeyMem.PLAYER + q + JoeyMem.P_BANISH + i * 4
	if _s32(loc + i) < 11:
		return JoeyMem.zone(p, 0) + (loc + i) * JoeyMem.ZONE_SIZE
	if (p & 4294967295) == (m.u32(JoeyMem.BATTLE) & 1) and (loc & 4294967295) == ((m.u32(JoeyMem.BATTLE) >> 8) & 7):
		return JoeyMem.DETACHED
	return JoeyMem.DETACHED_EMPTY



func f570230(p: int, loc: int, i: int) -> int:
	return m.u32(f5700f0(p, loc, i)) & 4095



func f5709d0(p: int, card_id: int) -> int:
	return int(_s32(f56da10(p, 11, card_id)) >= 0)




func f5709f0(p: int, card_id: int) -> int:
	return f56da10(p, 11, card_id)



func f570710(p: int, z: int, bit: int, value: int) -> int:
	var at: = JoeyMem.zone(p, 0) + 140 + z * JoeyMem.ZONE_SIZE
	if value != 0:
		m.set_u32(at, m.u32(at) | (1 << (bit & 31)))
	else:
		m.set_u32(at, m.u32(at) & ~ (1 << (bit & 31)))
	return 0



func f5be050(x: int) -> int:
	return _cdiv(_s32(x * 5 + 5), 10)




func f57a4b0(e: int, ref: int) -> int:
	var z: = (ref >> 8) & 255
	if z > 4:
		return 0
	var p: = ref & 1
	var at: = JoeyMem.zone(p, z)
	if (m.u32(at) & 4095) == 0 or (m.u8(at + 6) & 2) == 0:
		return 0
	if (m.u8(e + 2) & 1) != (ref & 255):
		return 0
	var card_id: = s16(f4022e0(m.u16(at) & 4095))
	if card_id != 730 and card_id != 1334:
		return 0
	return int(s16(f56d560(ref & 255, z)) == -1)




func f579ce0(e: int, ref: int) -> int:
	var z: = (ref >> 8) & 255
	var low: = ref & 255
	var p: = ref & 1
	var desc: = m.u16(e + 2)
	var target: = m.u16(JoeyMem.zone(p, 0) + z * JoeyMem.ZONE_SIZE) & 4095
	var seq: = 0
	if (desc & 62) < 21:
		seq = m.u16(JoeyMem.zone(desc & 1, (desc >> 1) & 31) + 4)
	var kind: = s16(f56f6f0(low, z, seq))
	var attr: = s16(f56f9e0(low, z))
	if z >= 5:
		return 0
	var at: = JoeyMem.zone(p, 0) + z * JoeyMem.ZONE_SIZE
	if (m.u32(at) & 4095) == 0 or (m.u8(at + 6) & 2) == 0:
		return 0
	var own: = m.u8(e + 2) & 1
	var card_id: = f4022e0(m.u16(e)) & 65535
	match card_id:
		327: return int(kind == 14)
		312, 313, 303, 310, 320, 656, 657, 1042, 1060, \
		1242, 1257, 1258, 1313, 1419, 1420, 1448, 1449, 1450, 1548:
			return 1
		71:
			if s16(f4022e0(target)) == 277 and own == low:
				return int(f56d660(low, z, 71) == 0)
			return 0
		300, 1182, 1422, 1550: return int(kind == 15)
		301: return int(attr == 2)
		302: return int(kind == 3)
		304, 305: return int(kind == 10)
		306, 667: return int(attr == 1)
		307: return int(kind == 11)
		308: return int(attr == 3)
		309: return int(kind == 13)
		311: return int(kind == 17)
		314: return int(kind == 1)
		315: return int(kind == 19)
		316:
			var other: = f4022e0(target) & 65535
			return int(other == 61 or other == 62 or other == 1249)
		318: return int(kind == 12)
		321: return int(kind == 2)
		322: return int(kind == 18)
		323: return int(attr == 5)
		324, 962: return int(kind == 7)
		325: return int(kind == 9)
		326: return int(kind == 16)
		650, 1058: return int(own == low)
		651: return int(s16(f4022e0(target)) == 365)
		653, 1012: return int(attr == 4)
		1013: return int(attr == 6)
		1046, 1047: return int(kind != 7)
		1068, 1514: return int(own != low)
		1540: return int(s16(f4022e0(target)) == 1339)
	return 0
