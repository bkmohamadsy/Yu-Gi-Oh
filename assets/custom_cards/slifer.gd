extends RefCounted
# سلايفر تنين السماء - Slifer the Sky Dragon
const CARD_INDEX := 1106
const CARD_CATEGORY := "monster"
const LEVEL := 10
const ATTRIBUTE := 7
const TRIBUTES := 0
const CARD_IMAGE := "D:/yu-gi-oh/my_cards_art/slifer.jpg"
const BASE_ATK := 0
const BASE_DEF := 0
const MOUTH_PENALTY := 2000

static var _penalized_monsters := {}
static var _hooked_tree := false
static var _saved_eng: Object = null
static var _frame_skip := 0

static func can_activate(_eng: Object, _p: int, _z: int, _is_hand: bool) -> bool:
	return false

static func on_activate(_eng: Object, _p: int, _z: int, _is_hand: bool) -> bool:
	return false

static func calc_stats(eng: Object, q: int, z: int, out: int, ori_bonus: int) -> void:
	var h_cnt: int = eng.m.u8(JoeyMem.pl(q) + 8)
	var stat: int = h_cnt * 1000
	eng.m.set_u32(out + 4, stat + ori_bonus)
	eng.m.set_u32(out + 8, stat)
	if z >= 0 and z < 5:
		_ensure_frame_hook(eng)
		_apply_second_mouth_bullet(eng, q)

# ربط الفحص المستمر بإطارات اللعبة ليعمل فور نزول وحش الخصم وقبل أن يهاجم
static func _ensure_frame_hook(eng: Object) -> void:
	_saved_eng = eng
	if _hooked_tree:
		return
	var tree := Engine.get_main_loop() as SceneTree
	if tree != null:
		tree.process_frame.connect(_on_every_frame)
		_hooked_tree = true

static func _on_every_frame() -> void:
	_frame_skip += 1
	if _frame_skip < 4:
		return
	_frame_skip = 0
	if _saved_eng != null and is_instance_valid(_saved_eng) and ("m" in _saved_eng):
		auto_mouth_check(_saved_eng)

static func auto_mouth_check(eng: Object) -> void:
	_ensure_frame_hook(eng)
	for side in range(2):
		for z in range(5):
			var zo: int = JoeyMem.zone(side, z)
			var cid: int = eng.m.u32(zo) & 0xfff
			var flags: int = eng.m.u16(zo + 6)
			if (cid == 1106 or cid == 1924) and (flags & 2) != 0:
				_apply_second_mouth_bullet(eng, side)
				return
	_penalized_monsters.clear()

static func _apply_second_mouth_bullet(eng: Object, owner_p: int) -> void:
	var opp := 1 - owner_p
	var active_keys := {}
	for oz in range(5):
		var oze: int = JoeyMem.zone(opp, oz)
		var ocid: int = eng.m.u32(oze) & 0xfff
		var ostate: int = eng.m.u16(oze + 6)
		# إذا كان لدى الخصم وحش مكشوف في وضع الهجوم (bit 1 = 2)
		if ocid > 0 and (ostate & 2) != 0:
			var m_key := "%d_%d_%d" % [opp, oz, ocid]
			active_keys[m_key] = true
			var base_a: int = ((eng.cards.prop(ocid) >> 9) & 0x1ff) * 10
			var live_a: int = eng.f56f690(opp, oz) if eng.has_method("f56f690") else base_a
			
			if base_a > 0 and base_a <= MOUTH_PENALTY:
				# تدمير الوحش وإرساله إلى مقبرة الخصم فوراً كما في كودك الأصلي
				var ent: int = eng.m.u32(oze)
				var og_n: int = eng.m.u8(JoeyMem.pl(opp) + 0x0a)
				eng.m.set_u32(JoeyMem.pl(opp) + 0x990 + og_n * 4, ent)
				eng.m.set_u8(JoeyMem.pl(opp) + 0x0a, og_n + 1)
				eng.m.set_u32(oze, 0)
				eng.m.set_u16(oze + 6, 0)
				eng.f5b9170((opp << 15) | 0x7c, oz, 0, 0)
				active_keys.erase(m_key)
				_penalized_monsters.erase(m_key)
			elif base_a > MOUTH_PENALTY or live_a > MOUTH_PENALTY:
				# تسجيل الوحش القوي لخصم 2000 نقطة من هجومه
				_penalized_monsters[m_key] = true

	for k in _penalized_monsters.keys():
		if not active_keys.has(k):
			_penalized_monsters.erase(k)

static func apply_penalty_to_stats(eng: Object, q: int, z: int, cid: int, out: int) -> void:
	var m_key := "%d_%d_%d" % [q, z, cid & 0xfff]
	if _penalized_monsters.has(m_key):
		var cur_atk: int = eng.m.u32(out + 4)
		eng.m.set_u32(out + 4, max(0, cur_atk - MOUTH_PENALTY))

static func on_sent_to_grave(_eng: Object, _p: int) -> void:
	_penalized_monsters.clear()
