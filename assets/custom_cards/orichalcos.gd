extends RefCounted
const CARD_INDEX := 1109
const CARD_CATEGORY := "field"
const LEVEL := 0
const ATTRIBUTE := 0
const TRIBUTES := 0
const CARD_IMAGE := "D:/yu-gi-oh/my_cards_art/if-the-seal-of-orichalcos-were-to-be-printed-today-what-v0-sndofsh3zmac1.jpg"
const ATK_BONUS := 500

static func can_activate(_eng: Object, _p: int, _z: int, _is_hand: bool) -> bool:
    return true

static func on_activate(eng: Object, p: int, _z: int, _is_hand: bool) -> bool:
    var pl_addr: int = JoeyMem.pl(p)
    var seal_ent: int = CARD_INDEX | ((p & 1) << 12) | 0x2000
    var h_n: int = eng.m.u8(pl_addr + JoeyMem.P_HAND_N)
    for hi in range(h_n):
        var ent: int = eng.m.u32(pl_addr + JoeyMem.P_HAND + hi * 4)
        if (ent & 0xfff) == CARD_INDEX:
            seal_ent = ent
            for k in range(hi, h_n - 1):
                eng.m.set_u32(pl_addr + JoeyMem.P_HAND + k * 4, eng.m.u32(pl_addr + JoeyMem.P_HAND + (k + 1) * 4))
            eng.m.set_u32(pl_addr + JoeyMem.P_HAND + (h_n - 1) * 4, 0)
            eng.m.set_u8(pl_addr + JoeyMem.P_HAND_N, h_n - 1)
            break
    for sz in range(5, 10):
        var sze: int = JoeyMem.zone(p, sz)
        var ent: int = eng.m.u32(sze)
        if (ent & 0xfff) == CARD_INDEX:
            seal_ent = ent
            eng.m.set_u32(sze, 0)
            eng.m.set_u16(sze + 6, 0)
            eng.f5b9170((p << 15) | 0x7c, sz, 0, 0)
    var g_n: int = eng.m.u8(pl_addr + JoeyMem.P_GRAVE_N)
    for gi in range(g_n - 1, -1, -1):
        var ent: int = eng.m.u32(pl_addr + JoeyMem.P_GRAVE + gi * 4)
        if (ent & 0xfff) == CARD_INDEX:
            seal_ent = ent
            for k in range(gi, g_n - 1):
                eng.m.set_u32(pl_addr + JoeyMem.P_GRAVE + k * 4, eng.m.u32(pl_addr + JoeyMem.P_GRAVE + (k + 1) * 4))
            eng.m.set_u32(pl_addr + JoeyMem.P_GRAVE + (g_n - 1) * 4, 0)
            eng.m.set_u8(pl_addr + JoeyMem.P_GRAVE_N, g_n - 1)
            break
    if (eng.m.u32(JoeyMem.zone(p, 10)) & 0xfff) > 0: JoeyCustomCards.send_zone_to_grave(eng, p, 10)
    var fz: int = JoeyMem.zone(p, 10)
    var place_no: int = eng.m.u16(0xa57800) + 1
    eng.m.set_u16(0xa57800, place_no)
    var full_ent: int = (seal_ent & 0x00ffffff) | ((place_no & 0x7f) << 24)
    eng.m.set_u32(fz, full_ent)
    eng.m.set_u16(fz + 4, place_no)
    eng.m.set_u16(fz + 6, 2)
    eng.m.set_u32(fz + 0x8c, 0)
    eng.m.set_u16(0xa133ec, 15)
    eng.f5b9170((p << 15) | 0x7c, 10, 0, 0)
    if eng.has_method("f5b9610"):
        eng.f5b9610(p, 10, 2)
    return true

static func get_atk_bonus(eng: Object, p: int) -> int:
    if eng == null:
        return 0
    var e: Object = eng.engine if (("engine" in eng) and eng.engine != null) else eng
    if not ("m" in e):
        return 0
    if (e.m.u32(JoeyMem.zone(p, 10)) & 0xfff) == CARD_INDEX:
        return ATK_BONUS
    return 0

static func is_arena_active(duel_or_eng: Object) -> bool:
    if duel_or_eng == null:
        return false
    var e: Object = duel_or_eng.engine if (("engine" in duel_or_eng) and duel_or_eng.engine != null) else duel_or_eng
    if not ("m" in e):
        return false
    for side in range(2):
        if (e.m.u32(JoeyMem.zone(side, 10)) & 0xfff) == CARD_INDEX:
            return true
        if (e.m.u32(DuelMem.zone(side, 10)) & 0xfff) == CARD_INDEX:
            return true
    return false
static func is_protected(eng: Object, p: int, _z: int = -1) -> bool:
    if eng == null:
        return false
    var e: Object = eng.engine if (("engine" in eng) and eng.engine != null) else eng
    if not ("m" in e):
        return false
    return (e.m.u32(JoeyMem.zone(p, 10)) & 0xfff) == CARD_INDEX
