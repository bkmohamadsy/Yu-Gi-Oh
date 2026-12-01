class_name JoeyMem
extends RefCounted











const BASE: = 6135808
const END: = 10870784


const STACK: = 10870784
const STACK_SIZE: = 65536


const STATE: = 10833488
const STATE_END: = 10847656


const MODE: = 10833500


const CMD: = 10834080

const QUEUE: = 10834088
const QUEUE_COUNT: = 10836136
const QUEUE_MAX: = 256

const CMD_STATE: = 10836140
const CMD_RUNNING: = 16384


const PLAYER: = 10837344
const PLAYER_SIZE: = 3396

const P_LP: = 4
const P_HAND_N: = 8
const P_DECK_N: = 9
const P_GRAVE_N: = 10
const P_FUSION_N: = 11
const P_BANISH_N: = 12
const P_ZONES: = 20
const ZONE_SIZE: = 144
const P_HAND: = 1748
const P_DECK: = 2068
const P_FUSION: = 2388
const P_GRAVE: = 2448
const P_BANISH: = 2828




const Z_FLAGS: = 6
const Z_COUNTER: = 8
const Z_LINKS_N: = 10
const Z_LINK_REF: = 12
const Z_LINK_KIND: = 76
const Z_STATUS: = 140


const DETACHED: = 10844260
const DETACHED_EMPTY: = 10844404


const TURN: = 10844154
const PHASE_STEP: = 10844156
const BATTLE: = 10844224

var bytes: = PackedByteArray()
var _stack_top: = 0


func _init() -> void :
	bytes.resize(END - BASE + STACK_SIZE)



func load_image(image: PackedByteArray) -> bool:
	if image.size() > END - BASE:
		return false
	bytes = image.duplicate()
	bytes.resize(END - BASE + STACK_SIZE)
	return true


static func pl(p: int) -> int:
	return PLAYER + (p & 1) * PLAYER_SIZE


static func zone(p: int, z: int) -> int:
	return PLAYER + (p & 1) * PLAYER_SIZE + P_ZONES + z * ZONE_SIZE




static func ident(entry: int) -> int:
	return ((entry >> 12) & 1) + ((entry >> 24) & 127) * 2


func state() -> PackedByteArray:
	return bytes.slice(STATE - BASE, STATE_END - BASE)


func set_state(raw: PackedByteArray) -> void :
	for i in mini(raw.size(), STATE_END - STATE):
		bytes[STATE - BASE + i] = raw[i]



func local(size: int) -> int:
	size = (size + 3) & ~ 3
	if _stack_top + size > STACK_SIZE:
		_stack_top = 0
	var addr: = STACK + _stack_top
	_stack_top += size
	clear(addr, size)
	return addr


func clear(addr: int, size: int) -> void :
	var off: = addr - BASE
	for i in size:
		bytes[off + i] = 0


func copy(dst: int, src: int, size: int) -> void :
	var tmp: = bytes.slice(src - BASE, src - BASE + size)
	for i in size:
		bytes[dst - BASE + i] = tmp[i]




func u8(addr: int) -> int:
	return bytes[(addr & 4294967295) - BASE]


func s8(addr: int) -> int:
	return bytes.decode_s8((addr & 4294967295) - BASE)


func u16(addr: int) -> int:
	return bytes.decode_u16((addr & 4294967295) - BASE)


func s16(addr: int) -> int:
	return bytes.decode_s16((addr & 4294967295) - BASE)


func u32(addr: int) -> int:
	return bytes.decode_u32((addr & 4294967295) - BASE)


func set_u8(addr: int, value: int) -> void :
	bytes[(addr & 4294967295) - BASE] = value & 255


func set_u16(addr: int, value: int) -> void :
	bytes.encode_u16((addr & 4294967295) - BASE, value & 65535)


func set_u32(addr: int, value: int) -> void :
	bytes.encode_u32((addr & 4294967295) - BASE, value & 4294967295)
