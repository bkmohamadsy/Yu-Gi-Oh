extends RefCounted

const FLAGS: = 10576330
const PHASE: = FLAGS + 1
const PAYLOAD: = 10576332
const SOURCE: = 10576336
const DESTINATION: = 10576338
const HANDLERS: = {1: 4225472, 2: 4225472, 3: 4225632, 4: 4226224, 5: 4226544, 6: 4226624}
var m: DuelMem
func _init(memory: DuelMem) -> void : m = memory


func f4077f0(kind: int, payload: int) -> void :
	m.set_u32(PAYLOAD, payload)
	m.set_u16(FLAGS, ((kind << 1) & 254) | 1)


func f407830(card_index: int, source_pointer: int, destination_pointer: int) -> void :
	_post_card(7, card_index, source_pointer, destination_pointer)
func f407880(card_index: int, source_pointer: int, destination_pointer: int) -> void :
	_post_card(9, card_index, source_pointer, destination_pointer)
func _post_card(flags: int, card_index: int, source_pointer: int, destination_pointer: int) -> void :
	m.set_u32(PAYLOAD, card_index & 65535)
	_post_locations(flags, source_pointer, destination_pointer)

func f4078d0(card_index: int, location_pointer: int) -> void :
	_post_card(11, card_index, location_pointer, location_pointer)


func f407920(source_pointer: int, destination_pointer: int) -> void :
	_post_locations(13, source_pointer, destination_pointer)

func _post_locations(flags: int, source_pointer: int, destination_pointer: int) -> void :

	m.set_u16(FLAGS, (m.u16(FLAGS) & (65280 | flags)) | (flags & 254))
	m.set_u16(SOURCE, m.u16(source_pointer))
	var destination: = m.u16(destination_pointer)
	m.set_u8(FLAGS, m.u8(FLAGS) | 1)
	m.set_u16(DESTINATION, destination)
	m.set_u8(PHASE, 0)

func pending() -> bool: return (m.u8(FLAGS) & 1) != 0
func kind() -> int: return m.u8(FLAGS) >> 1
func acknowledge() -> void : m.set_u8(FLAGS, m.u8(FLAGS) & 254)



func dispatch(handlers: Dictionary) -> bool:
	if not pending(): return false
	var operation: = kind()
	if operation == 7: return true
	if not HANDLERS.has(operation): return false
	var handler: Callable = handlers.get(HANDLERS[operation], Callable())
	if handler.is_valid(): handler.call(self)
	return true
