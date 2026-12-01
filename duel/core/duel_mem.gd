class_name DuelMem
extends RefCounted












const BASE: = 5873664
const END: = 10584064


const STACK: = 10584064
const STACK_SIZE: = 65536



const DECKS: = 10556096
const DECK_SIZE: = 226


const PLAYER: = 10557764
const PLAYER_SIZE: = 3412

const P_LP: = 0
const P_HAND_N: = 2
const P_DECK_N: = 3
const P_GRAVE_N: = 4
const P_FUSION_N: = 5
const P_BANISH_N: = 6
const P_ZONES: = 24
const ZONE_SIZE: = 148
const P_HAND: = 1652
const P_DECK: = 1972
const P_GRAVE: = 2292
const P_FUSION: = 2612
const P_BANISH: = 2932


const LOC_HAND: = 11
const LOC_FUSION: = 12
const LOC_DECK: = 13
const LOC_GRAVE: = 14
const LOC_BANISH: = 15


const PLACE_SEQ: = 10557760


const CMD: = 10571552

const QUEUE: = 10571560
const QUEUE_COUNT: = 10573608
const QUEUE_MAX: = 256

const CMD_STATE: = 10573612
const CMD_RUNNING: = 268435456

const MOVING_CARD: = 10573616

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
	return bytes[addr - BASE]


func s8(addr: int) -> int:
	return bytes.decode_s8(addr - BASE)


func u16(addr: int) -> int:
	return bytes.decode_u16(addr - BASE)


func s16(addr: int) -> int:
	return bytes.decode_s16(addr - BASE)


func u32(addr: int) -> int:
	return bytes.decode_u32(addr - BASE)


func set_u8(addr: int, value: int) -> void :
	bytes[addr - BASE] = value & 255


func set_u16(addr: int, value: int) -> void :
	bytes.encode_u16(addr - BASE, value & 65535)


func set_u32(addr: int, value: int) -> void :
	bytes.encode_u32(addr - BASE, value & 4294967295)



static func pl(p: int) -> int:
	return PLAYER + (p & 1) * PLAYER_SIZE



static func zone(p: int, z: int) -> int:
	return PLAYER + (p & 1) * PLAYER_SIZE + P_ZONES + z * ZONE_SIZE
