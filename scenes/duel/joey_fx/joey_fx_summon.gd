class_name JoeyFxSummon
extends RefCounted





const Math: = preload("res://scenes/duel/duel_visual_math.gd")

var counter: = 0
var center: = Vector2i()
var ref: = 0
var index: = 0
var card_size: = Vector2i(50, 72)
var alive: = true



func f44f9f0() -> void :
	counter += 8
	alive = counter < 257




func f44fa10(s: Object, mode: int) -> void :
	var c: = counter
	var scale: = (c + 64) << 8

	var side: = (( ~ mode) & 1) ^ (( ~ ref) & 1)
	var angle: = (((ref >> 14) & 1) + side * 2) << 7
	if scale <= 32768:
		var alpha: = Math.cos_fx((c + 56) & 511) >> 8
		var card: int = s.list_select("cards", index)
		s.list_pick("cards", card, -1)
		s.card(s.list_image("cards", card), center.x, center.y, angle, scale, scale, alpha)
		return
	var level: = mini((Math.cos_fx((c - 160) & 511) * 3) >> 10, 255)
	var entry: int = s.frame(0)
	s.pick(entry, -1)
	var rainbow_height: int = s.image_size(s.sprite(entry)).y
	var offset: = Math.trunc_div(c * 5, 8) % rainbow_height
	var w: = card_size.x
	var h: = card_size.y
	if ref & 16384:
		w = card_size.y
		h = card_size.x
	var end: = (offset + h) % rainbow_height
	var top: = [0, offset, w, end]
	var left: = center.x - Math.trunc_div(w, 2)
	var y: = center.y - Math.trunc_div(h, 2)
	if end < offset:

		entry = s.frame(0)
		s.pick(entry, -1)
		s.slot_18(s.sprite(entry), left, y - offset + rainbow_height, level, [0, 0, w, end], null, null)
		top[3] = rainbow_height
	entry = s.frame(0)
	s.pick(entry, -1)
	s.slot_18(s.sprite(entry), left, y, level, top, null, null)
