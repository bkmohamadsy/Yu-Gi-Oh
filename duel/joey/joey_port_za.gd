class_name JoeyPortZA
extends JoeyPortZ


func _jza_ack() -> void :
	m.set_u16(10834026, m.u16(10834026) & 65534)

func _jza_next() -> void :
	m.set_u8(10834027, m.u8(10834027) + 1)

func _jza_ref(value: int) -> int:
	var at: = m.local(4)
	m.set_u16(at, value)
	return at

func _jza_object(ref: int) -> int:
	return f41cee0(ref & 1, (ref >> 1) & 31, (ref >> 6) & 255)

func _jza_pile(ref: int, flags: int) -> void :
	var kind: = (ref >> 1) & 31
	if (kind == 12 and ref & 16320 == 0) or (kind == 13 and ref & 16320 != 0):
		var object: = f41cf60(ref & 1, kind)

		if object != 0:
			m.set_u32(object + 12, flags)

func f40cf20() -> int:
	var flags: = m.u8(10834026)
	if flags & 1:
		match flags >> 1:
			1, 2: f40cfa0()
			3: f40d070()
			4: f40d550()
			5: f40d840()
			6: f40d900()
			_: return 0
		return 1
	return 0

func f40cfa0() -> int:
	if m.u8(10834027) == 0:
		m.set_u16(10834026, m.u8(10834026) | 256)
		f44ef40(6)
		var extra: = m.u16(10834030)
		var at: = m.local(8)
		m.set_u16(at, ((((extra & 1) | ((extra >> 8) * 2)) << 13 | (m.u8(10834029) & 31)) << 1) | (m.u8(10834028) & 1))
		m.set_u32(at + 4, m.u8(10834028))
		f41d580(m.u32(6238220), at)
	elif f41d0c0(m.u32(6238220)) & 255 == 0:
		_jza_ack()
	return 0

func f40d070() -> int:
	var index: = m.u32(10834028)
	var step: = m.u8(10834027)
	var source: = m.u16(10834032)
	var target: = m.u16(10834034)
	if step == 0:
		if source & 62 == 28:
			var different: bool
			if _s32(f44baa0()) < 1001:
				var object: = f41cf60(source & 1, (source >> 1) & 31)
				different = object != 0 and m.u32(object + 16) != index
			else:
				different = m.u8(10837354 + (source & 1) * 3396) != ((source >> 6) & 255)
			if different:
				f44ef40(7)

				var object: = f41cf60(source & 1, (source >> 1) & 31)
				f43c730(object, index)
				_jza_next()
				return 0
		m.set_u8(10834027, 16)
	elif step != 16:
		if step != 17:
			_jza_next()
			return 0
		if f41d0c0(m.u32(6238220)) & 255:
			return 0
		_jza_pile(target, 256)
		_jza_ack()
		return 0
	if f41d0c0(m.u32(6238220)) & 255:
		return 0
	_jza_pile(target, 2064)
	var kind: = (source >> 1) & 31
	if kind < 12 or kind > 15:
		if _jza_object(source) == 0:
			_jza_ack()
			return 0
	else:
		f41d160(m.u32(6238220), index, _jza_ref(source))
	var card: = f4022e0(index) & 65535
	if card > 1919 and card < 1924 and ((target >> 1) & 31) > 11 and ((target >> 1) & 31) < 16:
		f41d3f0(m.u32(6238220), _jza_ref(source))
		return 0
	f44ef40(7)
	f41d6c0(m.u32(6238220), _jza_ref(source), _jza_ref(target))
	_jza_next()
	return 0

func f40d550() -> int:
	if m.u8(10834027) != 0:
		if f41d0c0(m.u32(6238220)) & 255 == 0:
			_jza_ack()
		return 0
	m.set_u16(10834026, m.u8(10834026) | 256)
	var index: = m.u32(10834028)
	var source: = m.u16(10834032)
	var target: = m.u16(10834034)
	var kind: = (source >> 1) & 31
	if kind < 12 or kind > 15:
		if _jza_object(source) == 0:
			_jza_ack()
			return 0
		index = m.u32(_jza_object(source) + 16)
	else:
		f41d160(m.u32(6238220), index, _jza_ref(source))
	var card: = f4022e0(index) & 65535
	if card >= 1920 and card <= 1923 and ((target >> 1) & 31) > 11 and ((target >> 1) & 31) < 16:
		f41d3f0(m.u32(6238220), _jza_ref(source))
		return 0
	f41df00(m.u32(6238220), _jza_ref(source), _jza_ref(target))
	return 0

func f40d840() -> int:
	if m.u8(10834027) == 0:
		m.set_u16(10834026, m.u8(10834026) | 256)
		f41d160(m.u32(6238220), m.u32(10834028), _jza_ref(m.u16(10834034)))
	elif f41d0c0(m.u32(6238220)) & 255 == 0:
		_jza_ack()
	return 0

func f40d900() -> int:
	if m.u8(10834027) == 0:
		m.set_u8(10834027, 1)
		var source: = m.u16(10834032)
		var target: = m.u16(10834034)
		if _jza_object(source) != 0 and _jza_object(target) != 0:
			f41db40(m.u32(6238220), _jza_ref(source), _jza_ref(target))
	elif f41d0c0(m.u32(6238220)) & 255 == 0:
		_jza_ack()
	return 0
