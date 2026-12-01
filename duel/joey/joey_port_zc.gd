class_name JoeyPortZC
extends JoeyPortZB





var lp_projection_enabled: = false
var _lp_projection: Array = []


func _lp_ready() -> void :
	if _lp_projection.size() == 2:
		return
	for p in range(2):
		_lp_projection.append({"player": p, "visual": m.u16(JoeyMem.pl(p) + 4), "pending": 0, 
			"argument": 0, "held": 0, "delay": 0, "phase": 0, "blink": 0})


func lp_projection_state() -> Array:
	_lp_ready()
	return _lp_projection.duplicate(true)


func set_lp_projection_state(state: Array) -> void :
	_lp_projection = state.duplicate(true)


func _lp_side(this_: int) -> int:
	return int(this_ == m.u32(6238848) + 3752)


func f47c4d0(this_: int, value: int) -> int:
	_frontier(4703440, [this_, value], 0)
	if lp_projection_enabled:
		_lp_ready()
		_lp_projection[_lp_side(this_)]["visual"] = maxi(0, _s32(value))
	return 0


func f47c4f0(this_: int, amount: int, argument: int, held: int) -> int:
	_frontier(4703472, [this_, amount, argument, held], 0)
	if not lp_projection_enabled:
		return 0
	_lp_ready()
	var state: Dictionary = _lp_projection[_lp_side(this_)]
	if int(state["held"]) & 255:
		state["held"] = int(state["held"]) & 4294967040
		return 0
	state["argument"] = argument & 4294967295
	state["delay"] = 0
	state["pending"] = amount & 4294967295
	state["held"] = (int(state["held"]) & 4294967040) | (held & 255)
	f5c03d0(268435465 if _s32(amount) < 0 else 268435487, 0)
	return 0


func f47c550(this_: int) -> int:
	_frontier(4703568, [this_], 0)
	if lp_projection_enabled:
		_lp_ready()
		var state: Dictionary = _lp_projection[_lp_side(this_)]
		state["pending"] = 0
		state["held"] = int(state["held"]) & 4294967040
	return 0


func f573fb0(p: int, delta: int) -> int:
	delta = _s32(delta)
	var value: = _s32(m.u16(JoeyMem.pl(p) + 4) + delta)
	m.set_u16(JoeyMem.pl(p) + 4, mini(value, 65535) if delta >= 0 else maxi(value, 0))
	return 0


func _lp_tick(state: Dictionary) -> void :
	var amount: = _s32(int(state["pending"]))
	state["phase"] = (int(state["phase"]) + int(int(state["blink"]) != 0) + 1) & 127
	var remaining: = absi(amount)
	var before: = remaining
	if _s32(int(state["delay"])) < 256:
		state["delay"] = (int(state["delay"]) + 8) & 4294967295
	elif int(state["held"]) & 255 == 0 and remaining > 0:
		var step: = 100 if remaining >= 100 else (10 if remaining >= 10 else 1)
		remaining -= step
		var delta: = - step if amount < 0 else step
		state["visual"] = (int(state["visual"]) + delta) & 4294967295
		f573fb0(int(state["player"]), delta)
	if remaining != before:
		state["blink"] = 31
	state["pending"] = ( - remaining if amount < 0 else remaining) & 4294967295
	state["visual"] = clampi(_s32(int(state["visual"])), 0, 65535)
	state["blink"] = maxi(0, _s32(int(state["blink"])) - 1)


func flush_projection() -> int:
	if not lp_projection_enabled:
		return 0
	_lp_ready()
	var ticks: = 0
	for state: Dictionary in _lp_projection:
		while int(state["pending"]) != 0 and int(state["held"]) & 255 == 0:
			_lp_tick(state)
			ticks += 1
			if ticks > 70000:
				push_error("Proyeccion LP no converge")
				return ticks
	return ticks
