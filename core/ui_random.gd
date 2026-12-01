class_name UiRandom
extends RefCounted










const UNSEEDED: = 625

var _mt: = PackedInt64Array()
var _index: = UNSEEDED

static var _shared: UiRandom

static var shared_seed: = -1
static var shared_draws: = 0


static var log_draws: = false


func _init(seed_value: = -1) -> void :
	_mt.resize(624)
	if seed_value >= 0:
		reseed(seed_value)



func reseed(seed_value: int) -> void :
	var value: = seed_value & 4294967295
	for i in 624:
		var upper: = value & 4294901760
		value = (value * 69069 + 1) & 4294967295
		_mt[i] = upper | (value >> 16)
		value = (value * 69069 + 1) & 4294967295
	_index = 624



func next() -> int:
	if _index >= 624:
		if _index == UNSEEDED:
			reseed(4357)
		for i in 624:
			var y: = (_mt[i] & 2147483648) | (_mt[(i + 1) % 624] & 2147483647)
			_mt[i] = (_mt[(i + 397) % 624] ^ (y >> 1) ^ (2567483615 if y & 1 else 0)) & 4294967295
		_index = 0
	var value: int = _mt[_index]
	_index += 1
	value ^= value >> 11
	value ^= (value & 4282013869) << 7
	value &= 4294967295
	value ^= (value & 4294958988) << 15
	value &= 4294967295
	return (value ^ (value >> 18)) & 4294967295




static func clock_seed() -> int:
	return int(Time.get_unix_time_from_system() * 1000.0) & 4294967295


static func seed_shared(seed_value: int) -> void :
	if _shared == null:
		_shared = UiRandom.new()
	_shared.reseed(seed_value)
	shared_seed = seed_value & 4294967295
	shared_draws = 0



static func draw() -> int:
	if _shared == null:
		seed_shared(clock_seed())
	shared_draws += 1
	var value: = _shared.next()
	if log_draws:
		var stack: = get_stack()
		var caller: = ""
		for frame in stack.slice(1):
			if not String(frame["source"]).ends_with("duel_portrait_effects.gd") or frame["function"] != "visual_rand":
				caller = "%s:%s:%d" % [String(frame["source"]).get_file(), frame["function"], frame["line"]]
				break
		print("ui-rand: %d %d %s" % [shared_draws, value, caller])
	return value



static func draw_mod(n: int) -> int:
	return 0 if n == 0 else draw() % n
