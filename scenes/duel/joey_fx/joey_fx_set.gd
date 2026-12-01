class_name JoeyFxSet
extends RefCounted





const Math: = preload("res://scenes/duel/duel_visual_math.gd")

var counter: = 0
var center: = Vector2i()
var ref: = 0
var monster: = false
var alive: = true
var points: Array[Vector2i] = []



func place_points(draw: Callable) -> void :
	points.clear()
	for step in range(0, 4096, 512):
		var radius: = (int(draw.call()) & 31) + 16
		var angle: = Math.trunc_div(step, 8)
		points.append(center + Vector2i((Math.cos_fx(angle) * radius) >> 16, (Math.cos_fx(angle - 128) * radius) >> 16))



func f44f370() -> void :
	counter += 12
	alive = counter < 257




func f44f390(s: Object, mode: int) -> void :
	var c: = counter
	var spin: = ( - Math.cos_fx(Math.trunc_div(c, 2) & 511)) >> 8
	var scale: = 65536 if c < 128 else c << 9
	var light: = (Math.cos_fx((c - 128) & 511) * 176) >> 16

	var side: = (( ~ mode) & 1) ^ (( ~ ref) & 1)
	var card: Variant = s.card_image((((ref >> 14) & 1) + side * 2) * 90)
	var card_size: Vector2i = s.image_size(card)
	s.slot_ac(card, center.x - Math.trunc_div(card_size.x, 2), center.y - Math.trunc_div(card_size.y, 2), 
		Math.cos_fx((c - 128) & 511) >> 9, 0, 0, 0)
	var frame: int = s.frame(int( not monster))
	s.pick(frame, -1)
	s.card(s.sprite(frame), center.x, center.y, spin, scale, scale, light)
	frame = s.frame(2)
	s.pick(frame, -1)
	var star_size: Vector2i = s.image_size(s.sprite(frame))
	for k in 8:
		var d: = c - k * 16
		var q: = Math.trunc_div(d, 8)
		if d < 0: continue
		frame = s.frame((q & 1) + 2 + int( not monster) * 2)
		s.pick(frame, -1)
		var at: = points[k]
		s.slot_b0(s.sprite(frame), at.x - Math.trunc_div(star_size.x, 2), 
			at.y - Math.trunc_div(q * q, 16) - Math.trunc_div(star_size.y, 2), light, 0, 0, 0)
