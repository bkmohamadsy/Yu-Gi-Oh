extends RefCounted

const CARD_INDEX := 1107
const CARD_CATEGORY := "monster"
const LEVEL := 10
const ATTRIBUTE := 7
const TRIBUTES := 0
const CARD_IMAGE := "D:/yu-gi-oh/my_cards_art/obelisk.jpg"
const BASE_ATK := 4000
const BASE_DEF := 4000
const INFINITE_ATK := 99999

static var _active_turn := {0: 0, 1: 0}

static func can_activate(eng: Object, p: int, z: int, is_hand: bool) -> bool:
    if is_hand or z < 0 or z >= 5:
        return false
    var zo: int = JoeyMem.zone(p, z)
    if (eng.m.u16(zo + 6) & 2) == 0:
        return false
    if int(_active_turn.get(p & 1, 0)) == JoeyCustomCards.get_real_turn(eng):
        return false
    var fodder := 0
    for fz in range(5):
        if fz != z and (eng.m.u32(JoeyMem.zone(p, fz)) & 0xfff) > 0:
            fodder += 1
    return fodder >= 2

static func on_activate(eng: Object, p: int, z: int, is_hand: bool) -> bool:
    if not can_activate(eng, p, z, is_hand):
        return false
    var candidates: Array = Array()
    for fz in range(5):
        if fz != z:
            var ze: int = JoeyMem.zone(p, fz)
            var cid: int = eng.m.u32(ze) & 0xfff
            if cid > 0:
                var atk_v: int = eng.f56f690(p, fz) if eng.has_method("f56f690") else (eng.f4027b0(cid) & 0xffff)
                candidates.append({"z": fz, "atk": atk_v})
    if candidates.size() < 2:
        return false
    candidates.sort_custom(func(a, b): return int(a["atk"]) < int(b["atk"]))
    for i in range(2):
        JoeyCustomCards.send_zone_to_grave(eng, p, int(candidates[i]["z"]))
    var opp := 1 - p
    for oz in range(5):
        var oze: int = JoeyMem.zone(opp, oz)
        if (eng.m.u32(oze) & 0xfff) > 0:
            JoeyCustomCards.send_zone_to_grave(eng, opp, oz)
    var t_id: int = JoeyCustomCards.get_real_turn(eng)
    _active_turn[p & 1] = t_id
    eng._j_obelisk_turn[p] = t_id
    return true

static func calc_stats(eng: Object, q: int, _z: int, out: int, ori_bonus: int) -> void:
    var is_active: bool = int(_active_turn.get(q & 1, 0)) == JoeyCustomCards.get_real_turn(eng)
    # --- مزامنة LAN: إذا لم تُسجل محلياً عند الخصم، نتحقق إذا كانت خانات الخصم خالية بعد التفعيل ---
    if not is_active and int(_active_turn.get(q & 1, 0)) == 0:
        var opp := 1 - (q & 1)
        var opp_count := 0
        for oz in range(5):
            if (eng.m.u32(JoeyMem.zone(opp, oz)) & 0xfff) > 0:
                opp_count += 1
        # إذا كان هناك وحوش في المقبرة والملعب فارغ، نفعل التأثير البصري عند الخصم أيضاً
        if opp_count == 0 and eng.m.u8(JoeyMem.pl(q) + JoeyMem.P_GRAVE_N) >= 2:
            is_active = true
    eng.m.set_u32(out + 4, (INFINITE_ATK + ori_bonus) if is_active else (BASE_ATK + ori_bonus))
    eng.m.set_u32(out + 8, BASE_DEF)
