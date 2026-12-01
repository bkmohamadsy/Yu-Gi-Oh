class_name JoeyPortZJ
extends JoeyPortZI


var ui_enabled: = false
var ui_cursor_ready: = false
var ui_busy: = false

func ui_set_cursor(player: int, area: int, index: int) -> void :
	m.set_u32(10833988, player & 1)
	m.set_u32(10833992, area)
	m.set_u32(10833996, index)
	ui_cursor_ready = true

func ui_press(mask: int) -> void :
	m.set_u32(10833492, mask)

func ui_set_choice(value: int) -> void :
	phase_choice = value

func ui_answer(value: int) -> void :
	m.set_u16(10836148, value)



func f5bfcc0(value: int) -> int:
	m.set_u16(10836148, value)
	f5bdbd0(m.u32(10833988), m.u32(10833992), m.u32(10833996))
	return 0

func f5beeb0() -> int:
	if not ui_enabled:
		return super.f5beeb0()
	if not ui_cursor_ready:
		return _frontier(6024880, [], 0)
	return _frontier(6024880, [], f570230(m.u32(10833988), m.u32(10833992), m.u32(10833996)) & 65535)

func f5beed0() -> int:
	return _frontier(6024912, [], int(ui_cursor_ready)) if ui_enabled else super.f5beed0()

func f5bee70() -> int:
	return _frontier(6024816, [], int(ui_busy)) if ui_enabled else super.f5bee70()

func f5bf180() -> int:
	return _frontier(6025600, [], int((m.u32(10833492) & 513) != 0)) if ui_enabled else super.f5bf180()

func f5bf1a0() -> int:
	return _frontier(6025632, [], int((m.u32(10833492) & 1282) != 0)) if ui_enabled else super.f5bf1a0()

func f4182d0() -> int:
	m.set_u8(6238176, 1)
	return 0

func _zj_action(index: int) -> void :
	var n: = m.u8(6150528 + index * 4) & 15
	m.set_u16(10844164, (m.u16(10844164) & 65415) | (n << 3))

func _zj_hint() -> void :
	if (m.u8(10844164) & 120) == 96:
		f5bf4b0()
	else:
		f5bf490((m.u32(10844164) >> 3) & 15)

func f5b8910() -> int:
	var available: = m.u16(10844166)
	if available == 0:
		m.set_u32(10844164, m.u32(10844164) & 4294967294)
		m.set_u32(10844168, m.u32(10844168) & 4294967040)
		f5bf4b0()
		return 0
	var state: = m.u8(10844168)
	if state == 0:
		m.set_u16(10833984, m.u16(10833984) & 65534)
		m.set_u32(10844164, (m.u32(10844164) & 4294967175) | 16)
		for i in range(13):
			if available & (1 << (m.u8(6150528 + i * 4) & 31)):
				_zj_action(i)
				break
		f5b88a0()
		_zj_hint()
		m.set_u8(10844168, m.u8(10844168) + 1)
		return 0
	if state != 1:
		m.set_u32(10844164, m.u32(10844164) & 4294967294)
		m.set_u32(10844168, m.u32(10844168) & 4294967040)
		return 0
	if s16(f5beeb0()) != 0 and (m.u32(10833492) & 256):
		m.set_u32(10833492, (m.u32(10833492) & 4294967039) | 1024)
	if m.u32(10833492) & 1024:
		var current: = (m.u32(10844164) >> 3) & 15
		var i: = 0
		while i < 13 and current != m.u32(6150528 + i * 4):
			i += 1
		i += 1
		while i < 26:
			if m.u16(10844166) & (1 << (m.u8(6150528 + (i % 13) * 4) & 31)):
				_zj_action(i % 13)
				break
			i += 1
		_zj_hint()
		f44ef40(0)
	if f5aa480() == 0:
		return 0
	m.set_u32(10844164, m.u32(10844164) | 2)
	m.set_u32(10844168, m.u32(10844168) & 4294902015)
	m.set_u16(10844162, f5beeb0())
	var a: = f5700f0(m.u32(10833988), m.u32(10833992), m.u32(10833996))
	var b: = f5700f0(m.u32(10833988), m.u32(10833992), m.u32(10833996))
	m.set_u8(10844174, ((m.u32(b) >> 12) & 1) + ((m.u32(a) >> 24) & 255) * 2)
	m.set_u8(10844172, m.u32(10833996))
	m.set_u8(10844168, m.u8(10844168) + 1)
	m.set_u8(10844171, (m.u32(10833992) << 1) | (m.u32(10833988) & 1))
	f44ef40(1)
	f5bf4b0()
	return 1
