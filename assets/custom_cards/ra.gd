extends RefCounted

const CARD_INDEX := 1108
const CARD_CATEGORY := "monster"
const LEVEL := 10
const ATTRIBUTE := 7
const TRIBUTES := 0
const CARD_IMAGE := "D:/yu-gi-oh/my_cards_art/ra.jpg"
const BASE_ATK := 0
const BASE_DEF := 0
const SEND_ALLIES_TO_GRAVE := true
const PHOENIX_COST := 1000

static var _ra_state := {
    0: {"act_turn": 0, "paid_atk": 0, "paid_def": 0, "place": 0, "t_atk": 0, "t_def": 0, "ever": 0},
    1: {"act_turn": 0, "paid_atk": 0, "paid_def": 0, "place": 0, "t_atk": 0, "t_def": 0, "ever": 0}
}

static func _calc_tributed_stats_from_grave(eng: Object, p: int) -> Dictionary:
    var pl_addr: int = JoeyMem.pl(p)
    var g_n: int = eng.m.u8(pl_addr + JoeyMem.P_GRAVE_N)
    var sum_atk: int = 0
    var sum_def: int = 0
    var count: int = 0
    var idx: int = g_n - 1
    while idx >= 0 and count < TRIBUTES:
        var entry: int = eng.m.u32(pl_addr + JoeyMem.P_GRAVE + idx * 4)
        var cid: int = entry & 0xfff
        if cid != 0 and (eng.f4025d0(cid) & 0xffff) < 21:
            sum_atk += eng.f4027b0(cid) & 0xffff
            sum_def += eng.f402800(cid) & 0xffff
            count += 1
        idx -= 1
    return {"atk": sum_atk, "def": sum_def}

static func _find_opp_monster_zone(eng: Object, p: int) -> int:
    var opp := 1 - p
    for oz in range(5):
        if (eng.m.u32(JoeyMem.zone(opp, oz)) & 0xfff) != 0:
            return oz
    return -1

static func _has_ally_monster(eng: Object, p: int, z: int) -> bool:
    for i in range(5):
        if i != z and (eng.m.u32(JoeyMem.zone(p, i)) & 0xfff) != 0:
            return true
    return false

static func can_activate(eng: Object, p: int, z: int, is_hand: bool) -> bool:
    if is_hand or z < 0 or z >= 5:
        return false
    var zo: int = JoeyMem.zone(p, z)
    if (eng.m.u16(zo + 6) & 2) == 0:
        return false
    var cur_lp: int = eng.m.u16(JoeyMem.pl(p) + JoeyMem.P_LP)
    return cur_lp > 100 or _has_ally_monster(eng, p, z)

static func pay_cost(eng: Object, ctx: Dictionary) -> bool:
    var p: int = int(ctx.get("p", 0))
    var z: int = int(ctx.get("z", 0))
    var st: Dictionary = _ra_state[p & 1]
    var cur_place: int = eng.m.u16(JoeyMem.zone(p, z) + 4)
    if cur_place != int(st["place"]):
        var t_stats: Dictionary = _calc_tributed_stats_from_grave(eng, p)
        st["place"] = cur_place
        st["t_atk"] = int(t_stats.get("atk", 0))
        st["t_def"] = int(t_stats.get("def", 0))
    var ever_act: int = int(st["ever"])
    var cur_lp: int = eng.m.u16(JoeyMem.pl(p) + JoeyMem.P_LP)
    var absorbed_atk: int = 0
    var absorbed_def: int = 0
    for i in range(5):
        if i == z:
            continue
        var ally_zo: int = JoeyMem.zone(p, i)
        if (eng.m.u32(ally_zo) & 0xfff) != 0:
            absorbed_atk += eng.f56f690(p, i) if eng.has_method("f56f690") else 0
            absorbed_def += eng.f56f6b0(p, i) if eng.has_method("f56f6b0") else 0
            if SEND_ALLIES_TO_GRAVE:
                JoeyCustomCards.send_zone_to_grave(eng, p, i)
    if ever_act == 0:
        var lp_paid: int = 0
        if cur_lp > 100:
            lp_paid = cur_lp - 100
            eng.m.set_u16(JoeyMem.pl(p) + JoeyMem.P_LP, 100)
        if lp_paid == 0 and absorbed_atk == 0 and absorbed_def == 0:
            return false
        ctx["mode"] = "fusion"
        ctx["cost_paid_atk"] = lp_paid + absorbed_atk
        ctx["cost_paid_def"] = lp_paid + absorbed_def
        return true
    var opp_z: int = _find_opp_monster_zone(eng, p)
    var phoenix_destroyed := false
    if opp_z >= 0 and cur_lp > PHOENIX_COST:
        cur_lp -= PHOENIX_COST
        phoenix_destroyed = true
    var extra_lp_paid: int = 0
    if cur_lp > 100:
        extra_lp_paid = cur_lp - 100
        cur_lp = 100
    eng.m.set_u16(JoeyMem.pl(p) + JoeyMem.P_LP, cur_lp)
    if not phoenix_destroyed and extra_lp_paid == 0 and absorbed_atk == 0 and absorbed_def == 0:
        return false
    ctx["mode"] = "phoenix_merged"
    ctx["opp_target_z"] = opp_z if phoenix_destroyed else -1
    ctx["cost_paid_atk"] = extra_lp_paid + absorbed_atk
    ctx["cost_paid_def"] = extra_lp_paid + absorbed_def
    return true

static func select_targets(_eng: Object, ctx: Dictionary) -> bool:
    ctx["targets"] = Array()
    return true

static func activate(_eng: Object, _ctx: Dictionary) -> bool:
    return true

static func resolve(eng: Object, ctx: Dictionary) -> bool:
    var p: int = int(ctx.get("p", 0))
    if str(ctx.get("mode", "")) == "phoenix_merged":
        var oz: int = int(ctx.get("opp_target_z", -1))
        if oz >= 0:
            JoeyCustomCards.send_zone_to_grave(eng, 1 - p, oz)
    ctx["resolved"] = true
    return true

static func apply_changes(eng: Object, ctx: Dictionary) -> void:
    var p: int = int(ctx.get("p", 0))
    var st: Dictionary = _ra_state[p & 1]
    var paid_atk: int = int(ctx.get("cost_paid_atk", 0))
    var paid_def: int = int(ctx.get("cost_paid_def", 0))
    var t_id: int = JoeyCustomCards.get_real_turn(eng)
    var is_same_turn: bool = int(st["act_turn"]) == t_id
    var new_paid_atk: int = (int(st["paid_atk"]) if is_same_turn else 0) + paid_atk
    var new_paid_def: int = (int(st["paid_def"]) if is_same_turn else 0) + paid_def
    st["act_turn"] = t_id
    st["paid_atk"] = new_paid_atk
    st["paid_def"] = new_paid_def
    st["ever"] = 1
    eng._j_ra_turn[p] = t_id
    eng._j_ra_val[p] = int(st["t_atk"]) + new_paid_atk

static func finish_activation(eng: Object, ctx: Dictionary) -> void:
    var p: int = int(ctx.get("p", 0))
    var st: Dictionary = _ra_state[p & 1]
    st["act_turn"] = JoeyCustomCards.get_real_turn(eng)
    st["ever"] = 1

static func calc_stats(eng: Object, q: int, z: int, out: int, ori_bonus: int) -> void:
    var st: Dictionary = _ra_state[q & 1]
    var cur_place: int = eng.m.u16(JoeyMem.zone(q, z) + 4)
    var base_t_atk: int = 0
    var base_t_def: int = 0
    if cur_place == int(st["place"]):
        base_t_atk = int(st["t_atk"])
        base_t_def = int(st["t_def"])
    elif TRIBUTES > 0:
        var t_stats: Dictionary = _calc_tributed_stats_from_grave(eng, q)
        base_t_atk = int(t_stats.get("atk", 0))
        base_t_def = int(t_stats.get("def", 0))
    var ra_atk: int = BASE_ATK + base_t_atk + ori_bonus
    var ra_def: int = BASE_DEF + base_t_def
    if int(st["act_turn"]) == JoeyCustomCards.get_real_turn(eng):
        ra_atk += int(st["paid_atk"])
        ra_def += int(st["paid_def"])
    # --- إضافة مزامنة الشبكة (LAN): إذا كانت نقاط اللاعب 100 ولم تُسجل محلياً عند الخصم ---
    elif int(st["ever"]) == 0:
        var cur_lp: int = eng.m.u16(JoeyMem.pl(q) + JoeyMem.P_LP)
        if cur_lp == 100:
            ra_atk += 7900
            ra_def += 7900
    eng.m.set_u32(out + 4, ra_atk)
    eng.m.set_u32(out + 8, ra_def)
