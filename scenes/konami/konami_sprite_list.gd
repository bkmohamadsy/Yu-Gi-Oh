class_name KonamiSpriteList
extends RefCounted








var names: PackedStringArray = []
var loaded: = PackedByteArray()
var priority: = PackedInt32Array()
var age: = PackedInt32Array()
var images: Array = []
var game: = "joey"
var _dir: = ""



static func open(path: String, game_id: = "joey") -> KonamiSpriteList:
	var list: = KonamiSpriteList.new()
	list.game = game_id
	list._dir = path.get_base_dir()
	var names: = PackedStringArray()
	var assets: Node = (Engine.get_main_loop() as SceneTree).root.get_node("Assets")
	for item: Dictionary in assets.layout(path).items:
		names.append(String(item.resource))
	list.set_names(names)
	return list



func set_names(list: PackedStringArray) -> void :
	names = list
	loaded.resize(list.size())
	loaded.fill(0)
	priority.resize(list.size())
	priority.fill(0)
	age.resize(list.size())
	age.fill(0)
	images.resize(list.size())
	images.fill(null)



func select(index: int) -> int:
	return index




func pick(index: int, value: int) -> void :
	if value != -1:
		priority[index] = value
		age[index] = 0
	if loaded[index] != 0:
		return
	loaded[index] = 1
	_load(index)



func release(index: int) -> void :
	if loaded[index] == 0:
		return
	loaded[index] = 0
	age[index] = 0
	_unload(index)



func release_priority(from: int, to: int, p: int) -> void :
	for i in range(from, to):
		if priority[i] <= p:
			release(i)



func release_priority_all(p: int) -> void :
	release_priority(0, names.size(), p)



func release_age(from: int, to: int, a: int) -> void :
	for i in range(from, to):
		if a <= age[i]:
			release(i)



func release_age_all(a: int) -> void :
	release_age(0, names.size(), a)



func tick() -> void :
	for i in names.size():
		age[i] += 1



func image(index: int) -> Variant:
	return images[index]



func _load(index: int) -> void :
	images[index] = {"sprite": names[index].get_basename(), "path": _dir.path_join(names[index])}



func _unload(index: int) -> void :
	images[index] = null
