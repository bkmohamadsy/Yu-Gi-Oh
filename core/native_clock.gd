class_name NativeClock





const HZ: = 30.0


static var interpolate: = DisplayServer.get_name() != "headless"




static func ticks(delta: float) -> float:
	var t: = delta * HZ
	var whole: = roundf(t)
	return whole if absf(t - whole) < 1e-06 else t
