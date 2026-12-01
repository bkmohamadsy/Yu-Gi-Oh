extends Node2D





var texture: Texture2D
var regions: Array[Rect2] = []
var positions: = PackedVector2Array()


func add(region: Rect2, at: Vector2) -> void :
	regions.append(region)
	positions.append(at)


func _draw() -> void :
	if texture == null:
		return
	for i in regions.size():
		draw_texture_rect_region(texture, Rect2(positions[i], regions[i].size), regions[i])
