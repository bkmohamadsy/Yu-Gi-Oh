extends RefCounted

const RegionBatch = preload("res://scenes/duel/duel_region_batch.gd")
static var _voice_ms: Dictionary = {}
static var _fade_shader: Shader
static var _joey_flip_turns: Dictionary = {}


static func reset_duel_state(duel: Duel) -> void :
	_joey_flip_turns[duel.get_instance_id()] = -8



static func visual_rand(_duel: Duel = null) -> int:
	return UiRandom.draw()

static func native_cos(angle: int) -> int:

	return int(cos((angle & 511) * PI / 256.0) * 65536.0)





static func voice_ms(path: String) -> int:
	if not _voice_ms.has(path):
		var resolved: String = Assets.resolve(path)
		var stream: AudioStream = Audio._load(resolved) if resolved != "" else null
		_voice_ms[path] = int(stream.get_length() * 1000) if stream != null else 0
	return int(_voice_ms[path] * maxf(1.0, Engine.time_scale))

static func animation_index(code: int, group: int, frame: int, voice_duration_ms: int, tick: int) -> int:
	var mode: = code % 1000
	var voice_ticks: = voice_duration_ms / 33
	if voice_ticks < 1: voice_ticks = 32
	match mode:
		1, 2:
			if mode == 2 and tick & 24: return -1
			var shape: = (tick >> 1) & 3
			if shape == 0: return -1
			return group + 1 + (1 if shape == 2 else 0)
		3, 8:
			var elapsed: = frame - voice_ticks / 2
			if elapsed < 0: return -1
			return group + 1 + mini(maxi(code / 1000, 2) - 1, elapsed / (2 if mode == 3 else 1))
		4:
			return group + 1 if frame >= voice_ticks / 2 else -1
		7:
			var step: = int((frame - 8) / 3)
			return group + 1 + step if step >= 0 else -1
	return -1

static func normalize(event: Dictionary, duel: Duel) -> Dictionary:
	var d: Dictionary = event.duplicate(true)
	var kind: String = d.get("kind", "")
	var p: int = int(d.get("p", 0)) & 1
	if LauncherSettings.fast_play and kind in ["reaction_destroy", "reaction_flip", "reaction_lp", "reaction_card", "reaction_activation", "cmd"]:
		return {}
	if str(d.get("game", "yugi")) == "kaiba" and kind in ["reaction_destroy", "reaction_flip", "reaction_card", "reaction_lp", "cmd"]:
		return _kaiba(d, duel)
	if str(d.get("game", "yugi")) == "joey" and kind in ["reaction_activation", "reaction_destroy", "reaction_flip", "reaction_card", "reaction_lp", "cmd"]:
		return _joey(d, duel)
	var layout: = ""
	var voice: = ""
	match kind:
		"reaction_destroy":
			var index: = duel.cards.index_of(int(d.get("card", 0)))
			var type: = duel.cards.type_of(index)
			if type in [21, 22, 23] or (type != 24 and duel.f445810(index) < 2000): return {}
			if p == 0: return _voice(d, 47, false)
			layout = "reaction_o3"
			voice = "yugi_52"
		"reaction_flip":
			var card: = int(d.get("card", 0))
			var index: = duel.cards.index_of(card)
			var type: = duel.cards.type_of(index)

			if p != 0:


				var voices: = {1008: 54, 945: 97, 336: 52, 348: 99, 969: 100, 1002: 55, 
					1027: 53, 1056: 56, 1214: 98, 1221: 101, 1232: 95}
				if card == 347: return {}
				if voices.has(card): return _voice(d, voices[card])
				return _voice(d, 50) if type == 21 else {}
			if type != 21: return {}
			layout = "reaction_o2"
			voice = "yugi_%02d" % (46 + (visual_rand(duel) & 1))
		"reaction_card":

			var card: = int(d.get("card", 0))
			var index: = duel.cards.index_of(card)
			var type: = duel.cards.type_of(index)
			if p == 1:
				if card == 347: return _gofu(d, duel)
				if card == 1008: return _voice(d, 60 + (visual_rand(duel) & 1))
				if type == 21:

					var r: = visual_rand(duel)
					return _voice(d, 47 + (r % 3 if (duel.m.u16(10564594) & 1) == 0 else (r & 1) * 2))
				if type == 22: return _voice(d, 74 if duel.f53b880(index) == 2 else 51)
				return {}
			if type != 22: return {}
			layout = "reaction_o1"
			voice = "yugi_51"
		"cmd":
			var args: Array = d.get("args", [])
			if args.size() < 3: return {}
			match int(d.get("op", 0)):
				7:
					return {} if duel.game_mode == 6 else _voice(d, 57, false)
				173:
					if duel.game_mode == 6: return {}
					if p != 0: return _voice(d, 73 - int(int(args[1]) != 0))
					layout = "reaction_o2"
					voice = "yugi_%02d" % (46 + (visual_rand(duel) & 1))
					return _portrait(d, layout, voice)
				233: return {}

			if int(d.get("op", 0)) != 230: return {}
			var card: = int(args[0])
			var c: = int(args[2])
			if p == 1:
				if card in [21, 34, 38, 1210, 2034] and c < 3: return _summon(d, duel)

				var id: int = {759: 90, 36: 43, 721: 91, 808: 92, 845: 93, 21: 39, 38: 40, 34: 38, 1210: 38, 2034: 38}.get(card, 70 if c == 3 else 0)
				return _voice(d, id)
			if c == 4: return _voice(d, 75, false)
			if c not in [1, 2]: return {}
			var index: = duel.cards.index_of(card)

			if duel.f445810(index) < 2000: return _voice(d, 77)
			layout = "reaction_o4"
			voice = "yugi_48"
		"reaction_lp":
			var delta: int = int(d.get("delta", 0))
			if p != 1 or delta >= 0: return {}
			var life: = duel.m.u16(DuelMem.pl(1))
			if - delta <= 2000 and life > 4000:
				layout = "reaction_d1" if - delta <= 1500 else "reaction_d3"
				voice = "yugi_%02d" % (33 + (2 if (visual_rand(duel) & 1) == 0 else 0)) if - delta <= 1500 else "yugi_34"
			else:
				var choice: = visual_rand(duel) % (3 if - delta < life else 2)
				layout = "reaction_d3" if choice == 0 else "reaction_d2"
				voice = "yugi_%02d" % (36 + choice)
		"phase":
			d["mode"] = "phase_native"
			d["frames"] = 40 if int(d.get("phase", 0)) == 3 else 32
			d["center"] = Vector2(525, 300)
			return d
		"next_turn":
			d["mode"] = "next_turn"
			d["frames"] = 48
			d["center"] = Vector2(525, 300)
			return d
		_: return {}
	return _portrait(d, layout, voice)



static func voice_frames(game: String, sound_file: String) -> int:
	return maxi(1, int(ceil(NativeClock.ticks(voice_ms("%s/voice/internal/%s.wav" % [game, sound_file]) / 1000.0))))




static func _voice(d: Dictionary, n: int, wait: = true) -> Dictionary:
	if n < 30: return {}
	d["mode"] = "voice"
	d["sound_file"] = "yugi_%02d" % (n - 29)
	d["wait_voice"] = wait
	d["frames"] = voice_frames("yugi", d["sound_file"]) if wait else 1
	return d


static func _ka_voice(d: Dictionary, n: int, wait: = true) -> Dictionary:
	if n < 33: return {}
	d["mode"] = "voice"
	d["sound_file"] = "ka%02d" % (n - 32)
	d["wait_voice"] = wait
	d["frames"] = voice_frames("kaiba", d["sound_file"]) if wait else 1
	return d

static func _portrait(d: Dictionary, layout: String, voice: String) -> Dictionary:
	d["mode"] = "portrait_native"
	d["wait_voice"] = true
	d["layout"] = layout
	d["center"] = Vector2(525, 300)
	var portrait_game: String = str(d.get("game", "yugi"))
	if not Assets.exists("%s/bust_up/%s.layout.json" % [portrait_game, layout]): return {}
	d["portrait_game"] = portrait_game
	d["sound"] = "%s/voice/internal/%s.wav" % [portrait_game, voice]
	d["voice_duration_ms"] = voice_ms(d["sound"])
	var sound_path: String = Assets.resolve(d["sound"])
	var frames: = 33
	if sound_path != "":
		var stream: AudioStream = Audio._load(sound_path)
		if stream != null: frames = maxi(frames, int(ceil(NativeClock.ticks(stream.get_length()))))
	if d.has("sound_after"):
		d["sound_after_frame"] = maxi(1, int(ceil(NativeClock.ticks(d["voice_duration_ms"] / 1000.0))))
		var after_path: String = Assets.resolve(d["sound_after"])
		if after_path != "":
			var stream: AudioStream = Audio._load(after_path)
			if stream != null: frames = maxi(33, d["sound_after_frame"] + int(ceil(NativeClock.ticks(stream.get_length()))))
	d["frames"] = frames
	return d



static func _jo_reaction(d: Dictionary, portrait: int, id: int, wait: = true) -> Dictionary:
	if id < 37: return {}

	var file: = "joey_%02d" % (74 if id == 109 else id - 36)
	if portrait != 0: return _portrait(d, "reaction%02d" % portrait, file)
	d.merge({"mode": "voice", "sound_file": file, "wait_voice": wait, "frames": voice_frames("joey", file) if wait else 1}, true)
	return d



static func _joey(d: Dictionary, duel: Duel) -> Dictionary:
	if duel.game_mode in [3, 6] or duel.tutorial_interactive: return {}
	var p: = int(d.get("p", 0)) & 1
	var kind: = String(d.get("kind", ""))
	var card: = int(d.get("card", -1))
	var index: = duel.cards.index_of(card)
	match kind:
		"reaction_activation":
			if p != 1 or card < 0: return {}
			if card in [1008, 1095, 1159]: return _jo_reaction(d, 0, 67 + (visual_rand(duel) & 1))
			if card in [650, 967, 990, 1080, 1091, 1203, 1204, 1246, 1902]: return {}
			if card == 1056: return _jo_reaction(d, 5, 55)
			var type: = duel.cards.type_of(index)
			if type == 21:
				var flags: = duel.m.u8(10564594)
				var count: = 6 if (flags & 1) != p and (flags & 14) == 6 else 3
				var choice: = visual_rand(duel) % count
				return _jo_reaction(d, [2, 0, 2, 1, 5, 10][choice], [51, 54, 56, 52, 55, 57][choice])
			if type == 22: return _jo_reaction(d, 7, 81 if duel.csub(index) == 2 else 58)
			return {}
		"reaction_destroy":
			if p == 0:
				return _jo_reaction(d, 0, 54) if duel.f445810(index) >= 2400 else {}
			return _jo_reaction(d, 4, 88) if duel.f445810(index) >= 2000 and duel.f4457d0(index) > 4 else {}
		"reaction_flip":
			if p != 1: return {}
			var turn: = duel.m.u16(10564592)
			var old: = int(_joey_flip_turns.get(duel.get_instance_id(), -8))
			if turn >= old and turn < old + 8: return {}
			_joey_flip_turns[duel.get_instance_id()] = turn
			return _jo_reaction(d, 5, 65)
		"reaction_card":
			if p == 1:
				var choices: = {1056: [0, 63], 990: [7, 108], 335: [0, 59], 650: [2, 53], 967: [7, 104], 1002: [0, 62], 1008: [0, 61], 1027: [0, 60], 1204: [7, 106], 1080: [2, 105], 1091: [2, 107], 1203: [7, 102], 1246: [5, 109], 1902: [7, 103]}
				if not choices.has(card): return {}
				return _jo_reaction(d, choices[card][0], choices[card][1])
			var type: = duel.cards.type_of(index)
			if type == 21: return _jo_reaction(d, 4, 82 + (visual_rand(duel) & 1))
			if type == 22: return _jo_reaction(d, 4, 87)
		"reaction_lp":
			var delta: = int(d.get("delta", 0))
			var life: = int(d.get("native_life_before", duel.m.u16(DuelMem.pl(p))))
			if p != 1 or delta >= 0 or life == 0: return {}
			var choice: = 0
			if life + delta < 1: choice = 5
			elif life <= 4000: choice = (3 if - delta <= 1000 else 2) if - delta <= 2000 else 4
			else: choice = clampi(int((-1 - delta) / 500) - 1, 0, 3)
			return _jo_reaction(d, [10, 10, 6, 6, 12, 12][choice], 69 + choice)
		"cmd":
			var args: Array = d.get("args", [])
			if args.size() < 3: return {}
			match int(d.get("op", 0)):
				7: return _jo_reaction(d, 2, 64) if p == 1 else {}
				173: return _jo_reaction(d, 4, 88) if p == 0 else _jo_reaction(d, 5, 80 - int(int(args[1]) != 0))
				233: return _jo_reaction(d, 8, 48) if p == 1 else {}
			if int(d.get("op", 0)) != 230: return {}
			card = int(args[0])
			index = duel.cards.index_of(card)
			var c: = int(args[2])
			if p == 0:
				if c in [1, 2]: return _jo_reaction(d, 1 if duel.f445810(index) >= 2000 else 0, 84)
				if c == 4: return _jo_reaction(d, 0, 88, false)
				if c == 5: return _jo_reaction(d, 1, 85)
				return {}

			if card in [81, 744]:
				d.merge({"mode": "joey_summon", "layout": "summon" if card == 81 else "summon2", "counter": 4, 
					"sound": "joey/voice/internal/gofuken.wav", "summon_voice": "joey/voice/internal/joey_%02d.wav" % (9 if card == 81 else 64), 
					"music_once": "joey/voice/stream/m_red.wav"}, true)
				return d
			var id: int = {15: 97, 68: 50, 1231: 98, 760: 99, 761: 46, 751: 101 if c in [1, 2] else 47}.get(card, 77 if c == 3 else 0)
			if c in [1, 2] and duel.f445810(index) >= 1850:
				var r: = visual_rand(duel)
				var special: = card in [751, 761, 1326]
				var voice: = 41 if special else 40 + (r & 1) * 2
				if id == 0: id = 44 - int(c != 1)
				if id == 101:
					voice = 101
					id = 0
				if id != 0: d["sound_after"] = "joey/voice/internal/joey_%02d.wav" % (id - 36)
				d["music_once"] = "joey/voice/stream/m_sum.wav"
				return _jo_reaction(d, 8 if special else 13, voice)
			return _jo_reaction(d, 2 if card == 68 else 0, id)
	return {}

static func _kaiba(d: Dictionary, duel: Duel) -> Dictionary:
	var p: int = int(d.get("p", 0)) & 1
	var kind: String = str(d.get("kind", ""))
	var card: int = int(d.get("card", 0))
	var index: = duel.cards.index_of(card)
	var type: = duel.cards.type_of(index)
	match kind:
		"reaction_destroy":
			if type in [21, 22, 23]: return {}
			if p == 0:
				return {} if type != 24 and duel.f445810(index) < 2400 else _ka_voice(d, 36)
			if type != 24 and duel.f445810(index) < 2000: return {}
			return _portrait(d, "reaction03", "ka52")
		"reaction_flip":
			if p == 0:
				if type == 21: return _portrait(d, "reaction11", "ka46")
				if type == 22: return _portrait(d, "reaction03" if card == 1008 else "reaction11", "ka48" if card == 1008 else "ka51")
			elif card == 960: return _portrait(d, "reaction12", "ka68")
			elif card not in [656, 970]:


				var voices: = {336: "ka23", 660: "ka17", 939: "ka27", 1002: "ka24", 1008: "ka25", 1027: "ka24", 1056: "ka26", 1214: "ka66", 1243: "ka64"}
				if voices.has(card): return _portrait(d, "reaction09", voices[card])
				if type == 21: return _portrait(d, "reaction09", "ka21")
		"reaction_card":
			if p == 0 or card == 960: return {}
			if card in [656, 660, 970, 1008] and type != 22: return {}
			if type == 21:
				var variant: = (visual_rand(duel) & 1) * 2 if duel.m.u8(10564594) & 1 else visual_rand(duel) % 3
				return _portrait(d, "reaction05", "ka%02d" % (18 + variant))
			if type == 22:


				var voice: = "ka%02d" % (31 + (visual_rand(duel) & 1)) if card == 1008 else "ka%02d" % (15 + (visual_rand(duel) & 1)) if card == 660 else "ka65" if card == 656 else "ka67" if card == 970 else "ka45" if duel.f53b880(index) == 2 else "ka22"
				return _portrait(d, "reaction09", voice)
		"reaction_lp":
			var delta: int = int(d.get("delta", 0))
			var life: = duel.m.u16(DuelMem.pl(1))
			if p != 1 or delta >= 0 or life == 0: return {}
			var damage: = - delta
			var selection: int
			if life + delta <= 0: selection = 5
			elif life <= 4000: selection = 4 if damage > 2000 else 3 if damage <= 1000 else 2

			else: selection = clampi((damage - 1) / 500 - 1, 0, 3)
			return _portrait(d, "reaction%02d" % [2, 6, 10, 10, 3, 7][selection], "ka%02d" % (33 + selection))
		"cmd":
			var args: Array = d.get("args", [])
			if args.size() < 3 or duel.game_mode == 6: return {}
			card = int(args[0])
			match int(d.get("op", 0)):
				7: return _portrait(d, "reaction01", "ka28")
				173:
					if p == 0: return _portrait(d, "reaction11", "ka46")
					return _ka_voice(d, 76 - int(int(args[1]) != 0))
				233:
					return _portrait(d, "reaction12", "ka12") if p != 0 and card == 379 else {}
			if int(d.get("op", 0)) != 230: return {}
			var c: = int(args[2])
			index = duel.cards.index_of(card)
			if p == 0:
				if c == 4: return _ka_voice(d, 78, false)
				if c not in [1, 2]: return {}
				if duel.f445810(index) < 2000: return _ka_voice(d, 79)
				return _portrait(d, "reaction03", "ka47")
			if card in [0, 2000]: return _blueeyes(d, duel)
			var id: int = {379: 46, 377: 43, 32: 42, 378: 95, 837: 93, 1409: 94}.get(card, 0)
			if id == 0 and c == 3: return _ka_voice(d, 73)
			if c in [1, 2] and duel.f445810(index) >= 2000:


				if id == 0: id = 40 - int(c != 1)
				d["sound_after"] = "kaiba/voice/internal/ka%02d.wav" % (id - 32)


				d["music_once"] = "kaiba/voice/stream/m_summon.wav"
				return _portrait(d, "reaction08", "ka%02d" % (4 + visual_rand(duel) % 3))
			return _ka_voice(d, id)
	return {}

static func render(owner: Node2D, event: Dictionary, frame: int) -> void :
	var mode: String = str(event.get("mode", ""))
	if mode in ["joey_summon", "joey_summon_exit"]:
		_render_joey_summon(owner, event, frame)
		return
	if mode == "summon_portrait":
		_render_summon(owner, event, frame)
		return
	if mode == "blueeyes_portrait":
		_render_blueeyes(owner, event, frame)
		return
	if mode == "gofu_portrait":
		_render_gofu(owner, event, frame)
		return
	if mode == "next_turn":
		var counter: = frame * 8
		var color: = "b" if int(event.get("p", 0)) == 0 else "r"
		var name: = "nex_?_" + color
		var offset: = 0.0
		if counter < 64: offset = (64 - counter) * 2.0
		elif counter <= 320: name += str(clampi((counter - 64) / 16 + 1, 1, 8))
		else:
			name = "nex_?_" + ("r" if color == "b" else "b")
			offset = (320 - counter) * 2.0
		_turn_banner(owner, name, int(offset))
		return
	if mode == "phase_native":


		if int(event.get("phase", 0)) < 0: return
		var phase: int = clampi(int(event.get("phase", 0)), 0, 5)
		var counter: = frame * 8
		if phase == 3 and frame > 8: counter = 64 + (frame - 8) * 4 if frame <= 24 else 128 + (frame - 24) * 8
		var name: String = "?_%s_%s" % [["dr", "st", "m1", "ba", "m2", "en"][phase], "b" if int(event.get("p", 0)) == 0 else "r"]
		if counter < 64:
			var offset: = native_cos(counter * 2) >> 10
			for sign_value in [-1, 1]: owner._asset(name, Vector2(525 + sign_value * offset, 300), 1, counter * 3 / 255.0, 0, "phase_name")
		elif counter <= 128:
			if phase == 3: name += str(clampi((counter - 64) / 8 + 1, 1, 7))
			owner._asset(name, Vector2(525, 300), 1, 1, 0, "phase_name")
		else: owner._asset(name, Vector2(525, 300), 1, (native_cos(counter - 128) >> 8) / 256.0, 0, "phase_name")
		return
	if mode != "portrait_native": return
	if event.has("sound_after") and Audio.sfx_finished(event["sound"]) and not event.get("sound_after_played", false):
		Audio.play_sfx(event["sound_after"])
		event["sound_after_played"] = true
	var portrait_game: String = str(event.get("portrait_game", "yugi"))
	var path: = "%s/bust_up/%s.txt" % [portrait_game, event.get("layout", "")]
	if not Assets.exists(path.trim_suffix(".txt") + ".layout.json"): return
	var layout: = Assets.layout(path)
	if layout.items.is_empty(): return
	var origin: = Vector2(layout.position(0))


	var canvas: Node2D = owner
	if layout.items.size() >= 5:
		var mask: = Polygon2D.new()
		mask.polygon = PackedVector2Array([Vector2(layout.position(1)), Vector2(layout.position(2)), Vector2(layout.position(4)), Vector2(layout.position(3))])
		mask.position = origin
		mask.clip_children = CanvasItem.CLIP_CHILDREN_ONLY
		owner.add_child(mask)
		canvas = mask
		origin = Vector2.ZERO
	_sprite(canvas, portrait_game, layout.resource(0), origin)
	var visual_tick: Variant = owner.get("visual_tick")
	var tick: = int(visual_tick) if visual_tick != null else int(event.get("visual_tick_origin", 0)) + frame
	var duration_ms: int = int(event.get("voice_duration_ms", voice_ms(event.get("sound", ""))))
	if event.get("sound_after_played", false): duration_ms = voice_ms(event["sound_after"])
	for group in range(5, mini(layout.items.size(), 14), 3):
		if group + 2 >= layout.items.size(): continue
		var full_code: = int(layout.value(group))
		var code: = full_code % 1000
		var index: = animation_index(full_code, group, frame, duration_ms, tick)
		match code:
			5:
				var a: = origin + Vector2(layout.position(group + 1))
				var b: = origin + Vector2(layout.position(group + 2))
				for offset in [0, 64]:
					var phase: int = frame * 4 + int(offset)
					var weight: = native_cos((phase & 127) - 128) >> 8
					var alpha: = native_cos((phase * 2 & 255) - 128) >> 8
					var sprite: = _sprite(canvas, portrait_game, layout.resource(group + 1), Vector2.ZERO)
					if sprite != null:
						var size: = sprite.texture.get_size()
						var width: int = int(size.x) * ((phase & 127) + 128) >> 8
						var height: int = int(size.y) * ((phase & 127) + 128) >> 8
						var x: = (int(a.x) * weight + int(b.x) * (256 - weight)) >> 8
						var y: = (int(a.y) * weight + int(b.y) * (256 - weight)) >> 8
						sprite.position = Vector2(x - width / 2, y - height / 2)
						sprite.scale = Vector2(width, height) / size
						sprite.modulate.a = clampf(alpha / 256.0, 0, 1)
			6:
				var copy: = BackBufferCopy.new()
				copy.copy_mode = BackBufferCopy.COPY_MODE_VIEWPORT
				canvas.add_child(copy)
				var sprite: = _sprite(canvas, portrait_game, layout.resource(group + 1), origin)
				if sprite != null:


					if _fade_shader == null:
						_fade_shader = Shader.new()
						_fade_shader.code = "shader_type canvas_item;\nrender_mode unshaded;\nuniform sampler2D back : hint_screen_texture, repeat_disable, filter_nearest;\nuniform float level = 0.0;\nvoid fragment() {\n vec4 source = texture(TEXTURE, UV);\n vec3 target = texture(back, SCREEN_UV).rgb;\n vec3 bits = vec3(31.0, 63.0, 31.0);\n vec3 src565 = floor(source.rgb * bits + vec3(0.5));\n vec3 dst565 = floor(target * bits + vec3(0.5));\n vec3 blended = floor(src565 * level / 15.0) + floor(dst565 * (15.0 - level) / 15.0);\n COLOR = vec4(blended / bits, source.a);\n}"












					var material: = ShaderMaterial.new()
					material.shader = _fade_shader
					material.set_shader_parameter("level", mini(15, (frame * 4) >> 4))
					sprite.material = material
			7:
				if index >= 0: index = mini(layout.items.size() - 1, index)
		if index >= 0: _sprite(canvas, portrait_game, layout.resource(index), origin + Vector2(layout.position(index)))

static func _turn_banner(owner: Node2D, name: String, angle: int) -> void :
	var source: Sprite2D = owner._asset(name, Vector2(525, 300), 1, 1, 0, "phase_name")
	if source == null: return
	var texture: = source.texture
	source.free()
	var size: = texture.get_size()
	var width: = int(native_cos(angle) * int(size.x) / 65536)
	if width == 0: return
	var sine: = native_cos(angle - 128)
	var right_height: = int(round(size.y * 65536 / (65536 + sine / 2)))
	var left_height: = int(round(size.y * 65536 / (65536 - sine / 2)))
	var polygon: = Polygon2D.new()
	polygon.texture = texture
	polygon.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	polygon.uv = PackedVector2Array([Vector2.ZERO, Vector2(size.x - 1, 0), size - Vector2.ONE, Vector2(0, size.y - 1)])
	polygon.polygon = PackedVector2Array([Vector2( - width / 2, - left_height / 2), Vector2(width - width / 2 - 1, - right_height / 2), Vector2(width - width / 2 - 1, right_height - right_height / 2 - 1), Vector2( - width / 2, left_height - left_height / 2 - 1)])
	polygon.position = Vector2(525, 300)
	owner.add_child(polygon)

static func _sprite(owner: Node2D, game: String, name: String, position: Vector2) -> Sprite2D:
	if name.to_lower() == "null.bmp": return null
	var path: = "%s/bust_up/%s" % [game, name]
	if not Assets.exists(path): return null
	var sprite: = Sprite2D.new()
	sprite.centered = false
	sprite.texture = Assets.texture(path)
	sprite.position = position
	owner.add_child(sprite)
	return sprite

static func _summon(d: Dictionary, duel: Duel) -> Dictionary:

	var random: = visual_rand(duel)
	var args: Array = d["args"]
	var intro: = "yugi/voice/internal/yugi_%02d.wav" % (4 + random % 3)
	var second: = "yugi/voice/internal/yugi_%02d.wav" % (8 if int(args[2]) == 1 else 7)
	var final_voice: = "yugi/voice/internal/yugi_%02d.wav" % (11 if int(args[0]) == 38 else 10 if int(args[0]) == 21 else 9)
	var second_frame: = maxi(65, 32 + int(ceil(NativeClock.ticks(voice_ms(intro) / 1000.0))))
	var final_frame: = second_frame + maxi(33, int(ceil(NativeClock.ticks(voice_ms(second) / 1000.0))))
	d.merge({"mode": "summon_portrait", "random": random, "second_frame": second_frame, "final_frame": final_frame, "frames": final_frame + 33, "sound": "yugi/voice/stream/j_bm.wav", "sounds": [[32, intro], [second_frame, second], [final_frame, final_voice]]}, true)
	return d

static func _blueeyes(d: Dictionary, duel: Duel) -> Dictionary:

	var random: = visual_rand(duel) & 1
	var voice: = "kaiba/voice/internal/ka09.wav"
	var exit_frame: = maxi(177, 16 + int(ceil(NativeClock.ticks(voice_ms(voice) / 1000.0))))
	d.merge({"mode": "blueeyes_portrait", "random": random, "exit_frame": exit_frame, "frames": exit_frame + 9, "sound": "kaiba/voice/stream/m_blue.wav", "sounds": [[0, "kaiba/voice/internal/gofuken.wav"], [16, voice]]}, true)
	return d








static func _gofu(d: Dictionary, duel: Duel) -> Dictionary:
	var random: = visual_rand(duel) & 1
	var first: = "yugi/voice/internal/yugi_%02d.wav" % (15 + random)
	var second: = "yugi/voice/internal/yugi_17.wav"
	var second_frame: = maxi(80, 15 + int(ceil(NativeClock.ticks(voice_ms(first) / 1000.0))))
	var final_frame: = second_frame + maxi(33, int(ceil(NativeClock.ticks(voice_ms(second) / 1000.0))))
	d.merge({"mode": "gofu_portrait", "random": random, "second_frame": second_frame, 
		"final_frame": final_frame, "frames": final_frame + 9, 
		"sound": "yugi/voice/stream/j_hg.wav", 
		"sounds": [[0, "yugi/voice/internal/gofuken.wav"], [15, first], [second_frame, second]]}, true)
	return d


static func gofu_counter(event: Dictionary, frame: int) -> int:
	if frame >= int(event["final_frame"]): return 131072 + (frame - int(event["final_frame"])) * 4
	if frame >= int(event["second_frame"]): return 65536 + (frame - int(event["second_frame"])) * 4
	return (frame + 1) * 4

static func _render_gofu(owner: Node2D, event: Dictionary, frame: int) -> void :
	_timed_sounds(event, frame)
	var layout: = Assets.layout("yugi/bust_up/activate.txt")
	var c: = gofu_counter(event, frame)
	var texture: = Assets.texture("yugi/bust_up/" + layout.resource(0))
	if c < 64:


		var extent: = c * 16
		var first: = maxi(0, extent - 424)
		var strips: = _strips(owner, texture)
		for y in mini(600, first): strips.add(Rect2(0, y, 800, 1), Vector2(0, y))
		for y in range(first, mini(600, extent)):
			var angle: = ((y - extent + 424) * 128) / 424
			strips.add(Rect2(0, y, 800, 1), Vector2(0, y + ((65536 - native_cos(angle)) * 600 >> 16)))
		return
	_sprite(owner, "yugi", layout.resource(0), Vector2.ZERO)
	var speech: = 9 + int(event["random"])
	_sprite(owner, "yugi", layout.resource(speech), Vector2(layout.position(speech)))
	var open: = int(c != 64)
	for index in [1 + open, 3 + open]:
		if layout.value(index) != null and int(layout.value(index)) != 0:
			_sprite(owner, "yugi", layout.resource(index), Vector2(layout.position(index)))
	var mouth: int = [0, 5, 6, 5][(c >> 3) & 3]
	if mouth != 0 and c < 131072:
		_sprite(owner, "yugi", layout.resource(mouth), Vector2(layout.position(mouth)))
	if c >= 65536:

		var t: = mini(c - 65536, 64)
		var off: = 800 - (native_cos((2 * t - 128) & 511) * 800 >> 16)
		_sprite(owner, "yugi", layout.resource(7), Vector2(layout.position(7)) + Vector2(off, 0))
		_sprite(owner, "yugi", layout.resource(8), Vector2(layout.position(8)) - Vector2(off, 0))

static func _timed_sounds(event: Dictionary, frame: int) -> void :
	if event.get("mute", false): return
	var played: Dictionary = event.get("played_sounds", {})
	var sounds: Array = event.get("sounds", [])

	for k in sounds.size():
		var entry: Array = sounds[k]
		if frame >= int(entry[0]) and not played.has(k):
			Audio.play_sfx(str(entry[1]))
			played[k] = true
	event["played_sounds"] = played

static func summon_counter(event: Dictionary, frame: int) -> int:
	if frame >= int(event["final_frame"]): return 131072 + (frame - int(event["final_frame"])) * 4
	if frame >= int(event["second_frame"]): return 65536 + (frame - int(event["second_frame"])) * 4
	return frame * 4

static func _render_summon(owner: Node2D, event: Dictionary, frame: int) -> void :
	_timed_sounds(event, frame)
	var layout: = Assets.layout("yugi/bust_up/summon.txt")
	var counter: = summon_counter(event, frame)
	var random: int = event["random"]
	_sprite(owner, "yugi", layout.resource(0), Vector2(layout.position(0)))
	if counter >= 128:

		var speech: = 8 + random % 3
		_sprite(owner, "yugi", layout.resource(speech), Vector2(layout.position(speech)))
		if counter >= 65536:
			var second: = 12 if int(event["args"][2]) == 1 else 11
			_sprite(owner, "yugi", layout.resource(second), Vector2(layout.position(second)))
	for row in 5:
		var beam: = _sprite(owner, "yugi", layout.resource(2), Vector2.ZERO)
		if beam != null:
			var offset: = (((random >> (row * 4)) & 3) + row * 8) * 100
			beam.position = Vector2(800 - (offset + frame * 96) % (int(beam.texture.get_width()) + 800), layout.position(0).y + 20 + row * 70)
	if counter > 63:
		var origin: = Vector2(layout.position(3)) + Vector2(mini((counter - 96) * 16, 0), 0)
		_sprite(owner, "yugi", layout.resource(3), origin)
		if counter > 127:
			var eyes: = 4 if counter == 128 else 5
			_sprite(owner, "yugi", layout.resource(eyes), origin + Vector2(layout.position(eyes)))
			var mouth: = (counter >> 3) & 3
			if mouth != 0 and counter < 196608:
				var index: int = [0, 6, 7, 6][mouth]
				_sprite(owner, "yugi", layout.resource(index), origin + Vector2(layout.position(index)))
	if counter > 127:
		var speech: = 8 + random % 3
		_sprite(owner, "yugi", layout.resource(speech), Vector2(layout.position(speech)))
	if counter >= 131072 and counter < 131200:
		var label: = _sprite(owner, "yugi", layout.resource(1), Vector2.ZERO)
		if label != null:
			var scale_fixed: = maxi(65536, (counter - 131008) * 512)
			var width: = scale_fixed * label.texture.get_width() >> 16


			var height: = scale_fixed * label.texture.get_height() >> 16
			label.position = Vector2(layout.position(1)) - Vector2((width - label.texture.get_width()) / 2, (height - label.texture.get_height()) / 2)
			label.scale = Vector2(width, height) / label.texture.get_size()
			label.modulate.a = mini(255, native_cos(counter - 131072) >> 8) / 255.0

static var _column_reveal_shader: Shader
static var _eye_shine_shader: Shader
static var _summon_background_shader: Shader


static func tick_joey_summon(event: Dictionary) -> void :
	var counter: = int(event["counter"]) + 4
	if counter == 96: Audio.play_sfx(event["summon_voice"])
	if counter > 352 and counter < 65536 and Audio.sfx_finished(event["summon_voice"]): counter = 65536
	event["counter"] = counter

static func _render_joey_summon(owner: Node2D, event: Dictionary, frame: int) -> void :
	var counter: = int(event["counter"])
	if counter == 4: return
	var layout: = Assets.layout("joey/bust_up/%s.txt" % event["layout"])
	var background: = _sprite(owner, "joey", layout.resource(0), Vector2.ZERO)
	var exiting: bool = event.get("mode", "") == "joey_summon_exit"
	var progress: = (256 if frame == 0 else maxi(0, 272 - frame * 32)) if exiting else mini(256, 16 + (frame - 1) * 32)
	if background != null and progress < 256:
		if _summon_background_shader == null:
			_summon_background_shader = Shader.new()
			_summon_background_shader.code = "shader_type canvas_item;\nrender_mode unshaded;\nuniform sampler2D snapshot : filter_nearest, repeat_disable;\nuniform float progress;\nvoid fragment() {\n vec4 source = texture(TEXTURE, UV);\n vec3 target = texture(snapshot, UV).rgb;\n float y = floor(UV.y * 600.0);\n float distance = y < 300.0 ? 300.0 - y : y - 299.0;\n float extent = floor(300.0 * progress / 256.0);\n float level = clamp(floor((extent + 32.0 - distance) / 2.0), 0.0, 15.0);\n vec3 bits = vec3(31.0, 63.0, 31.0);\n vec3 a = floor(mix(target, source.rgb, source.a) * bits + vec3(0.5));\n vec3 b = floor(target * bits + vec3(0.5));\n COLOR = vec4((floor(a * level / 15.0) + floor(b * (15.0 - level) / 15.0)) / bits, 1.0);\n}"















		if event.has("snapshot"):
			var material: = ShaderMaterial.new()
			material.shader = _summon_background_shader
			material.set_shader_parameter("snapshot", event["snapshot"])
			material.set_shader_parameter("progress", progress)
			background.material = material
	if exiting: return
	if counter > 31:
		var origin: = Vector2(layout.position(2))
		_sprite(owner, "joey", layout.resource(2), origin)
		var mouth: = (counter / 8) & 3
		if mouth != 0 and counter < 65536:
			var index: int = [0, 5, 6, 5][mouth]
			_sprite(owner, "joey", layout.resource(index), origin + Vector2(layout.position(index)))
		if counter < 96:
			var mask: = _sprite(owner, "joey", layout.resource(1), Vector2(layout.position(1)))
			if mask != null: mask.modulate.a = clampf((native_cos(counter * 2 - 64) >> 8) / 255.0, 0, 1)
	if counter > 255:
		var label: = _sprite(owner, "joey", layout.resource(7), Vector2.ZERO)
		if label != null:
			var size: = label.texture.get_size()
			label.position = Vector2(400 - int(size.x) / 2, 592 - int(size.y))
			_column_reveal(label, counter * 4 - 1024)

static func _column_reveal(sprite: Sprite2D, progress: int) -> void :
	if _column_reveal_shader == null:
		_column_reveal_shader = Shader.new()
		_column_reveal_shader.code = "shader_type canvas_item;\nrender_mode unshaded;\nuniform float progress;\nuniform float width;\nvoid fragment() {\n vec4 source = texture(TEXTURE, UV);\n float quarter = floor(width / 4.0);\n float extent = floor((width + quarter) * progress / 256.0);\n float alpha = clamp(floor((extent - floor(UV.x * width)) * 255.0 / quarter), 0.0, 255.0) / 255.0;\n COLOR = vec4(source.rgb, source.a * alpha);\n}"










	var material: = ShaderMaterial.new()
	material.shader = _column_reveal_shader
	material.set_shader_parameter("progress", progress)
	material.set_shader_parameter("width", sprite.texture.get_width())
	sprite.material = material

static func _render_blueeyes(owner: Node2D, event: Dictionary, frame: int) -> void :
	_timed_sounds(event, frame)
	var layout: = Assets.layout("kaiba/bust_up/activate.txt")
	var counter: = frame * 4 if frame < int(event["exit_frame"]) else 65536 + (frame - int(event["exit_frame"])) * 4

	var base: = _sprite(owner, "kaiba", layout.resource(0), Vector2.ZERO)
	if base != null and counter < 64:
		base.free()
		var texture: = Assets.texture("kaiba/bust_up/" + layout.resource(0))
		var extent: = counter * 16
		var first: = maxi(0, extent - 424)
		var strips: = _strips(owner, texture)
		for y in mini(600, first): strips.add(Rect2(0, y, 800, 1), Vector2(0, y))
		for y in range(first, mini(600, extent)):
			var angle: = ((y - extent + 424) * 128) / 424
			var destination: = y + ((65536 - native_cos(angle)) * 600 >> 16)
			strips.add(Rect2(0, y, 800, 1), Vector2(0, destination))
	if counter >= 64:
		for pair in [[1, 2], [3, 4]]:
			var index: int = pair[0] if counter == 64 else pair[1]
			if layout.value(index) != null and int(layout.value(index)) != 0: _sprite(owner, "kaiba", layout.resource(index), Vector2(layout.position(index)))
		var mouth: = (counter >> 3) & 3
		if mouth != 0 and counter < 131072:
			var index: int = [0, 5, 6, 5][mouth]
			_sprite(owner, "kaiba", layout.resource(index), Vector2(layout.position(index)))
	if counter >= 96 and counter < 160:
		var mask_texture: = Assets.texture("kaiba/bust_up/" + layout.resource(11))
		var shine_texture: = Assets.texture("kaiba/bust_up/" + layout.resource(12))
		var shine: = _sprite(owner, "kaiba", layout.resource(11), Vector2(layout.position(11)))
		if shine != null:
			if _eye_shine_shader == null:
				_eye_shine_shader = Shader.new()
				_eye_shine_shader.code = "shader_type canvas_item;\nrender_mode unshaded;\nuniform sampler2D shine : filter_nearest, repeat_disable;\nuniform vec2 mask_size;\nuniform vec2 shine_size;\nuniform float shift_x;\nvoid fragment() {\n vec4 mask = texture(TEXTURE, UV);\n vec2 p = UV * mask_size - vec2(shift_x, 0.0);\n vec4 light = texture(shine, p / shine_size);\n if (p.x < 0.0 || p.x >= shine_size.x) light = vec4(0.0);\n COLOR = vec4(light.rgb, light.a * mask.b);\n}"












			var material: = ShaderMaterial.new()
			material.shader = _eye_shine_shader
			material.set_shader_parameter("shine", shine_texture)
			material.set_shader_parameter("mask_size", mask_texture.get_size())
			material.set_shader_parameter("shine_size", shine_texture.get_size())
			material.set_shader_parameter("shift_x", mask_texture.get_width() - (mask_texture.get_width() + shine_texture.get_width()) * (counter * 4 - 384) / 256)
			shine.material = material
	elif counter >= 160 and counter < 192:
		var star: = _sprite(owner, "kaiba", layout.resource(14), Vector2.ZERO)
		if star != null:
			var scale_fixed: = native_cos(counter * 8 + 128) >> 8
			var size: = star.texture.get_size()
			var scaled: = Vector2(int(size.x) * scale_fixed >> 8, int(size.y) * scale_fixed >> 8)
			star.position = Vector2(layout.position(14)) - scaled / 2
			star.scale = scaled / size
	elif counter >= 192:
		var label: = _sprite(owner, "kaiba", layout.resource(7), Vector2.ZERO)
		if label != null:
			var size: = label.texture.get_size()
			label.position = Vector2(400 - int(size.x) / 2, 592 - int(size.y))
			if _column_reveal_shader == null:
				_column_reveal_shader = Shader.new()
				_column_reveal_shader.code = "shader_type canvas_item;\nrender_mode unshaded;\nuniform float progress;\nuniform float width;\nvoid fragment() {\n vec4 source = texture(TEXTURE, UV);\n float quarter = floor(width / 4.0);\n float extent = floor((width + quarter) * progress / 256.0);\n float alpha = clamp(floor((extent - floor(UV.x * width)) * 255.0 / quarter), 0.0, 255.0) / 255.0;\n COLOR = vec4(source.rgb, source.a * alpha);\n}"










			var material: = ShaderMaterial.new()
			material.shader = _column_reveal_shader
			material.set_shader_parameter("progress", counter * 4 - 1792)
			material.set_shader_parameter("width", size.x)
			label.material = material


static func _strips(owner: Node2D, texture: Texture2D) -> RegionBatch:
	var batch: = RegionBatch.new()
	batch.texture = texture
	owner.add_child(batch)
	return batch
