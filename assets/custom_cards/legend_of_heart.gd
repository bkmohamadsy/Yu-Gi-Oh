extends RefCounted
const CARD_INDEX := 1115
const CARD_CATEGORY := "spell"
const LEVEL := 0
const ATTRIBUTE := 0
const TRIBUTES := 0
const CARD_IMAGE := "D:/yu-gi-oh/my_cards_art/legend_heart.jpg"

static func _is_knight(cid: int) -> bool:
    return cid == 1110 or cid == 1111 or cid == 1112

static func _find_available_knights(eng: Object, p: int) -> Array:
    var found: Array = Array()
    var pl_addr: int = JoeyMem.pl(p)
    var h_n: int = eng.m.u8(pl_addr + JoeyMem.P_HAND_N)
    for hi in range(h_n):
        var cid: int = eng.m.u32(pl_addr + JoeyMem.P_HAND + hi * 4) & 0xfff
        if _is_knight(cid) and not found.has(cid):
            found.append(cid)
    var g_n: int = eng.m.u8(pl_addr + JoeyMem.P_GRAVE_N)
    for gi in range(g_n):
        var cid: int = eng.m.u32(pl_addr + JoeyMem.P_GRAVE + gi * 4) & 0xfff
        if _is_knight(cid) and not found.has(cid):
            found.append(cid)
    return found

static func _is_orichalcos_on_field(eng: Object) -> bool:
    for side in range(2):
        if (eng.m.u32(JoeyMem.zone(side, 10)) & 0xfff) == 1109:
            return true
    return false

static func _has_all_three_knights_on_field(eng: Object, p: int) -> bool:
    var on_field: Array = Array()
    for z in range(5):
        var cid: int = eng.m.u32(JoeyMem.zone(p, z)) & 0xfff
        if _is_knight(cid) and not on_field.has(cid):
            on_field.append(cid)
    return on_field.size() == 3

static func can_activate(eng: Object, p: int, _z: int, _is_hand: bool) -> bool:
    if eng.m.u16(JoeyMem.pl(p) + JoeyMem.P_LP) <= 2000:
        return false
    var has_empty := false
    for z in range(5):
        if (eng.m.u32(JoeyMem.zone(p, z)) & 0xfff) == 0:
            has_empty = true
            break
    if not has_empty:
        return false
    return _find_available_knights(eng, p).size() > 0

static func pay_cost(eng: Object, ctx: Dictionary) -> bool:
    var p: int = int(ctx.get("p", 0))
    var pl_addr: int = JoeyMem.pl(p)
    var lp: int = eng.m.u16(pl_addr + JoeyMem.P_LP)
    if lp <= 2000:
        return false
    eng.m.set_u16(pl_addr + JoeyMem.P_LP, lp - 2000)
    var moved_to_grave := false
    var h_n: int = eng.m.u8(pl_addr + JoeyMem.P_HAND_N)
    for hi in range(h_n):
        var ent: int = eng.m.u32(pl_addr + JoeyMem.P_HAND + hi * 4)
        if (ent & 0xfff) == CARD_INDEX:
            var g_n: int = eng.m.u8(pl_addr + JoeyMem.P_GRAVE_N)
            eng.m.set_u32(pl_addr + JoeyMem.P_GRAVE + g_n * 4, ent)
            eng.m.set_u8(pl_addr + JoeyMem.P_GRAVE_N, g_n + 1)
            for k in range(hi, h_n - 1):
                eng.m.set_u32(pl_addr + JoeyMem.P_HAND + k * 4, eng.m.u32(pl_addr + JoeyMem.P_HAND + (k + 1) * 4))
            eng.m.set_u32(pl_addr + JoeyMem.P_HAND + (h_n - 1) * 4, 0)
            eng.m.set_u8(pl_addr + JoeyMem.P_HAND_N, h_n - 1)
            moved_to_grave = true
            break
    if not moved_to_grave:
        for sz in range(5, 10):
            var sze: int = JoeyMem.zone(p, sz)
            var ent: int = eng.m.u32(sze)
            if (ent & 0xfff) == CARD_INDEX:
                JoeyCustomCards.send_zone_to_grave(eng, p, sz)
                break
    return true

static func select_targets(eng: Object, ctx: Dictionary) -> bool:
    var avail: Array = _find_available_knights(eng, int(ctx.get("p", 0)))
    if avail.is_empty():
        return false
    ctx["targets"] = avail
    return true

static func activate(_eng: Object, _ctx: Dictionary) -> bool:
    return true

static func resolve(_eng: Object, ctx: Dictionary) -> bool:
    ctx["resolved"] = true
    return true

static func apply_changes(eng: Object, ctx: Dictionary) -> void:
    var p: int = int(ctx.get("p", 0))
    var pl_addr: int = JoeyMem.pl(p)
    var targets: Array = ctx.get("targets", Array())
    for kid in targets:
        var target_id: int = int(kid)
        var pulled_ent := 0
        var h_n: int = eng.m.u8(pl_addr + JoeyMem.P_HAND_N)
        for hi in range(h_n):
            var ent: int = eng.m.u32(pl_addr + JoeyMem.P_HAND + hi * 4)
            if (ent & 0xfff) == target_id:
                pulled_ent = ent
                for k in range(hi, h_n - 1):
                    eng.m.set_u32(pl_addr + JoeyMem.P_HAND + k * 4, eng.m.u32(pl_addr + JoeyMem.P_HAND + (k + 1) * 4))
                eng.m.set_u32(pl_addr + JoeyMem.P_HAND + (h_n - 1) * 4, 0)
                eng.m.set_u8(pl_addr + JoeyMem.P_HAND_N, h_n - 1)
                break
        if pulled_ent == 0:
            var g_n: int = eng.m.u8(pl_addr + JoeyMem.P_GRAVE_N)
            for gi in range(g_n - 1, -1, -1):
                var ent: int = eng.m.u32(pl_addr + JoeyMem.P_GRAVE + gi * 4)
                if (ent & 0xfff) == target_id:
                    pulled_ent = ent
                    for k in range(gi, g_n - 1):
                        eng.m.set_u32(pl_addr + JoeyMem.P_GRAVE + k * 4, eng.m.u32(pl_addr + JoeyMem.P_GRAVE + (k + 1) * 4))
                    eng.m.set_u32(pl_addr + JoeyMem.P_GRAVE + (g_n - 1) * 4, 0)
                    eng.m.set_u8(pl_addr + JoeyMem.P_GRAVE_N, g_n - 1)
                    break
        if pulled_ent != 0:
            for z in range(5):
                var ze: int = JoeyMem.zone(p, z)
                if (eng.m.u32(ze) & 0xfff) == 0:
                    var place_no: int = eng.m.u16(0xa57800) + 1
                    eng.m.set_u16(0xa57800, place_no)
                    var full_ent: int = (pulled_ent & 0x00ffffff) | ((place_no & 0x7f) << 24)
                    eng.m.set_u32(ze, full_ent)
                    eng.m.set_u16(ze + 4, place_no)
                    eng.m.set_u16(ze + 6, 2)
                    eng.m.set_u32(ze + 0x8c, 0)
                    eng.f5b9170((p << 15) | 0x7c, z, 0, 0)
                    if eng.has_method("f5b9610"):
                        eng.f5b9610(p, z, 2)
                    break

static func finish_activation(eng: Object, ctx: Dictionary) -> void:
    var p: int = int(ctx.get("p", 0))
    if _has_all_three_knights_on_field(eng, p) and not _is_orichalcos_on_field(eng):
        var opp := 1 - p
        eng.m.set_u16(JoeyMem.pl(opp) + JoeyMem.P_LP, 0)
        if eng.has_method("f5bf6b0"):
            eng.f5bf6b0(p, 4)
