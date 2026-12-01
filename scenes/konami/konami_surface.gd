class_name KonamiSurface
extends RefCounted












var width: = 0
var height: = 0
var field_4c: = 0
var field_64: = 0
var flag_78: = false

var _warned: = {}



func slot_04() -> int:
	return 3



func slot_08(src: Variant, x: int, y: int, a4: Variant, a5: Variant, a6: Variant) -> int:
	return _leaf(8, [src, x, y, a4, a5, a6])



func slot_0c(src: Variant, x: int, y: int, a4: Variant, a5: Variant, a6: Variant) -> int:
	return _leaf(12, [src, x, y, a4, a5, a6])



func slot_10(src: Variant, x: int, y: int, alpha: int, a5: Variant, a6: Variant, a7: Variant) -> int:
	return slot_78(src, x, y, alpha, a5, a6, a7)



func slot_14(_a1: Variant = null, _a2: = 0, _a3: = 0, _a4: = 0, _a5: = 0, _a6: = 0, _a7: = 0, _a8: = 0) -> int:
	return 1



func slot_18(src: Variant, x: int, y: int, alpha: int, a5: Variant, a6: Variant, a7: Variant) -> int:
	return slot_7c(src, x, y, alpha, a5, a6, a7)



func slot_1c(_a1: Variant = null, _a2: = 0, _a3: = 0, _a4: = 0, _a5: = 0, _a6: = 0, _a7: = 0, _a8: = 0) -> int:
	return 1



func slot_20(src: Variant, x: int, y: int, alpha: int, a5: Variant, a6: Variant, a7: Variant) -> int:
	return slot_90(src, x, y, alpha, a5, a6, a7)



func slot_24(_a1: Variant = null, _a2: = 0, _a3: = 0, _a4: = 0, _a5: = 0, _a6: = 0, _a7: = 0, _a8: = 0) -> int:
	return 0



func slot_28(src: Variant, x: int, y: int, a4: Variant, a5: Variant, a6: Variant) -> int:
	return slot_8c(src, x, y, a4, a5, a6)



func slot_2c(src: Variant, x: int, y: int, alpha: int) -> int:
	return slot_90(src, x, y, alpha, null, null, null)



func slot_38() -> Vector2i:
	return Vector2i(width, height)



func slot_3c() -> bool:
	return field_4c != 0



func slot_40() -> bool:
	return flag_78




func slot_48(src: Variant, x: int, y: int, alpha: int, a5: Variant, a6: Variant, a7: Variant) -> int:
	if alpha >= 255:
		return slot_4c(src, x, y, a5, a6, a7)
	elif _src_flag(src):
		return slot_20(src, x, y, alpha, a5, a6, a7)
	else:
		return slot_10(src, x, y, alpha, a5, a6, a7)



func slot_4c(src: Variant, x: int, y: int, a4: Variant, a5: Variant, a6: Variant) -> int:
	if _src_flag(src):
		return slot_28(src, x, y, a4, a5, a6)
	else:
		return slot_08(src, x, y, a4, a5, a6)



func slot_60(r: int, g: int, b: int) -> int:
	return slot_70((r & 255) | (g & 255) << 8 | (b & 255) << 16)



func slot_70(color: int) -> int:
	return _leaf(112, [color])



func slot_74() -> int:
	return field_64



func slot_78(src: Variant, x: int, y: int, alpha: int, a5: Variant, a6: Variant, a7: Variant) -> int:
	return _leaf(120, [src, x, y, alpha, a5, a6, a7])



func slot_7c(src: Variant, x: int, y: int, alpha: int, a5: Variant, a6: Variant, a7: Variant) -> int:
	return _leaf(124, [src, x, y, alpha, a5, a6, a7])



func slot_88(src: Variant, x: int, y: int, alpha: int, a5: Variant, a6: Variant, a7: Variant) -> int:
	return slot_90(src, x, y, alpha, a5, a6, a7)



func slot_8c(src: Variant, x: int, y: int, a4: Variant, a5: Variant, a6: Variant) -> int:
	return _leaf(140, [src, x, y, a4, a5, a6])



func slot_90(src: Variant, x: int, y: int, alpha: int, a5: Variant, a6: Variant, a7: Variant) -> int:
	return _leaf(144, [src, x, y, alpha, a5, a6, a7])




func slot_94(src: Variant, x: int, y: int, a4: int, a5: int, rect: Variant) -> int:
	if rect == null:
		return slot_98(src, x, y, a4, a5, 0, 0, null, 0, 0)
	else:
		return slot_98(src, x, y, a4, a5, rect[0], rect[1], rect, 0, 0)



func slot_98(src: Variant, x: int, y: int, a4: int, a5: int, a6: int, a7: int, rect: Variant, a9: int, a10: int) -> int:
	return _leaf(152, [src, x, y, a4, a5, a6, a7, rect, a9, a10])



func slot_9c(src: Variant, x: int, y: int, a4: Variant, a5: Variant, a6: Variant) -> int:
	return _leaf(156, [src, x, y, a4, a5, a6])



func slot_a0(src: Variant, x: int, y: int, a4: Variant, a5: Variant, a6: Variant) -> int:
	return _leaf(160, [src, x, y, a4, a5, a6])



func slot_a4(src: Variant, x: int, y: int, a4: Variant, a5: Variant, a6: Variant) -> int:
	return _leaf(164, [src, x, y, a4, a5, a6])



func slot_a8(src: Variant, x: int, y: int, a4: Variant, a5: Variant, a6: Variant) -> int:
	return _leaf(168, [src, x, y, a4, a5, a6])




func slot_ac(src: Variant, x: int, y: int, a: int, b: Variant, c: Variant, d: Variant) -> int:
	return _leaf(172, [src, x, y, a, b, c, d])




func slot_b0(src: Variant, x: int, y: int, a: int, b: Variant, c: Variant, d: Variant) -> int:
	return _leaf(176, [src, x, y, a, b, c, d])


func slot_b4(src: Variant, x: int, y: int, a: int, b: Variant, c: Variant, d: Variant) -> int:
	return _leaf(180, [src, x, y, a, b, c, d])



func slot_b8(src: Variant, x: int, y: int, a: int, b: Variant, c: Variant, d: Variant) -> int:
	return _leaf(184, [src, x, y, a, b, c, d])































func _src_flag(src: Variant) -> bool:
	if src is KonamiSurface:
		return src.slot_40()
	return src is Dictionary and src.get("flag_78", false)



func _leaf(slot: int, _args: Array) -> int:
	if not _warned.has(slot):
		_warned[slot] = true
		push_error("KonamiSurface: +0x%02x sin implementar en %s" % [slot, get_script().resource_path])
	return 1
