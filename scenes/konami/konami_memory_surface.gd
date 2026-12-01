class_name KonamiMemorySurface
extends KonamiSurface










const FORMAT_XRGB: = 7
const FORMAT_ALPHA: = 12

var format: = FORMAT_XRGB
var pixels: = PackedByteArray()


static func create(w: int, h: int, fmt: int, data: = PackedByteArray()) -> KonamiMemorySurface:
	var s: = KonamiMemorySurface.new()
	s.width = w
	s.height = h
	s.format = fmt
	s.flag_78 = fmt > 9
	s.pixels = data if not data.is_empty() else PackedByteArray()
	if s.pixels.is_empty():
		s.pixels.resize(w * h * 4)
	return s



func slot_08(src: Variant, x: int, y: int, a4: Variant, a5: Variant, a6: Variant) -> int:
	return _blit(src, x, y, a4, a5, a6, &"copy", 255)



func slot_0c(src: Variant, x: int, y: int, a4: Variant, a5: Variant, a6: Variant) -> int:
	return _blit(src, x, y, a4, a5, a6, &"copy", 255)



func slot_78(src: Variant, x: int, y: int, alpha: int, a5: Variant, a6: Variant, a7: Variant) -> int:
	return _blit(src, x, y, a5, a6, a7, &"mix", alpha)



func slot_7c(src: Variant, x: int, y: int, alpha: int, a5: Variant, a6: Variant, a7: Variant) -> int:
	return _blit(src, x, y, a5, a6, a7, &"mix", alpha)



func slot_8c(src: Variant, x: int, y: int, a4: Variant, a5: Variant, a6: Variant) -> int:
	if not (src as KonamiMemorySurface).flag_78:
		return 2
	return _blit(src, x, y, a4, a5, a6, &"mix", 255)



func slot_90(src: Variant, x: int, y: int, alpha: int, a5: Variant, a6: Variant, a7: Variant) -> int:
	if not (src as KonamiMemorySurface).flag_78:
		return 2
	return _blit(src, x, y, a5, a6, a7, &"mix", alpha)



func slot_9c(src: Variant, x: int, y: int, a4: Variant, a5: Variant, a6: Variant) -> int:
	return _blit(src, x, y, a4, a5, a6, &"add", 255)



func slot_a0(src: Variant, x: int, y: int, a4: Variant, a5: Variant, a6: Variant) -> int:
	return _blit(src, x, y, a4, a5, a6, &"add", 255)



func slot_a4(src: Variant, x: int, y: int, a4: Variant, a5: Variant, a6: Variant) -> int:
	return _blit(src, x, y, a4, a5, a6, &"sub", 255)



func slot_a8(src: Variant, x: int, y: int, a4: Variant, a5: Variant, a6: Variant) -> int:
	return _blit(src, x, y, a4, a5, a6, &"sub", 255)




func slot_ac(src: Variant, x: int, y: int, a: int, b: Variant, c: Variant, d: Variant) -> int:
	if a & 255 == 255:
		return slot_a0(src, x, y, b, c, d)
	return _blit(src, x, y, b, c, d, &"add_level", a & 255)



func slot_b0(src: Variant, x: int, y: int, a: int, b: Variant, c: Variant, d: Variant) -> int:
	if a & 255 == 255:
		return slot_9c(src, x, y, b, c, d)
	return _blit(src, x, y, b, c, d, &"add_level", a & 255)



func slot_b4(src: Variant, x: int, y: int, a: int, b: Variant, c: Variant, d: Variant) -> int:
	if a & 255 == 255:
		return slot_a8(src, x, y, b, c, d)
	return _blit(src, x, y, b, c, d, &"sub_level", a & 255)



func slot_b8(src: Variant, x: int, y: int, a: int, b: Variant, c: Variant, d: Variant) -> int:
	if a & 255 == 255:
		return slot_a4(src, x, y, b, c, d)
	return _blit(src, x, y, b, c, d, &"sub_level", a & 255)



func _blit(src_value: Variant, x: int, y: int, src_rect: Variant, scale: Variant, clip: Variant, 
		op: StringName, level: int) -> int:
	var src: = src_value as KonamiMemorySurface
	var sr: Array = src_rect if src_rect is Array else [0, 0, src.width, src.height]
	var size: Array = scale if scale is Array else [int(sr[2]) - int(sr[0]), int(sr[3]) - int(sr[1])]
	var box: Array = clip if clip is Array else [0, 0, width, height]
	var lo: = Vector2i(maxi(int(box[0]), 0), maxi(int(box[1]), 0))
	var hi: = Vector2i(mini(int(box[2]), width), mini(int(box[3]), height))
	var rows: = _axis(y, int(sr[1]), int(sr[3]) - int(sr[1]), int(size[1]), lo.y, hi.y)
	var cols: = _axis(x, int(sr[0]), int(sr[2]) - int(sr[0]), int(size[0]), lo.x, hi.x)
	var with_alpha: = src.flag_78
	var s: = src.pixels
	for row in rows:
		var d_row: = row.x * width * 4
		var s_row: = row.y * src.width * 4
		for col in cols:
			var di: = d_row + col.x * 4
			var si: = s_row + col.y * 4
			var a: = s[si + 3] if with_alpha else 255
			match op:
				&"copy":
					for c in 3:
						pixels[di + c] = s[si + c]
					pixels[di + 3] = 0
				&"mix":
					var e: = (level * a) / 255 if with_alpha else level
					for c in 3:
						var dst: = pixels[di + c]
						var diff: = s[si + c] - dst
						var m: = (absi(diff) * e) / 255
						pixels[di + c] = dst + (m if diff >= 0 else - m)
				&"add":
					for c in 3:
						var v: = (s[si + c] * a) / 255 if with_alpha else s[si + c]
						pixels[di + c] = mini(pixels[di + c] + v, 255)
				&"sub":
					for c in 3:
						var v: = (s[si + c] * a) / 255 if with_alpha else s[si + c]
						pixels[di + c] = maxi(pixels[di + c] - v, 0)
				&"add_level":
					for c in 3:
						pixels[di + c] = mini(pixels[di + c] + (s[si + c] * level) / 255, 255)
				&"sub_level":
					for c in 3:
						pixels[di + c] = maxi(pixels[di + c] - (s[si + c] * level) / 255, 0)
	return 0






static func _axis(pos: int, src0: int, src_size: int, dest_size: int, lo: int, hi: int) -> Array[Vector2i]:
	var out: Array[Vector2i] = []
	if dest_size == src_size:
		for at in range(maxi(pos, lo), mini(pos + src_size, hi)):
			out.append(Vector2i(at, src0 + at - pos))
		return out
	var left: = pos
	var err: = - dest_size
	var s: = src0
	if lo - left > 0:
		err += (lo - left) * src_size
		if err > 0:
			var k: = err / dest_size + 1
			s += k
			err -= k * dest_size
		left = lo
	var right: = mini(pos + dest_size, hi)
	err -= 1
	for at in range(left, right):
		err += src_size % dest_size
		if err >= 0:
			s += 1
			err -= dest_size
		out.append(Vector2i(at, s))
		s += src_size / dest_size
	return out
