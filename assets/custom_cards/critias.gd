extends RefCounted

const CARD_INDEX := 1111
const CARD_CATEGORY := "monster"
const LEVEL := 8
const ATTRIBUTE := 1
const TRIBUTES := 2
const CARD_IMAGE := "D:/yu-gi-oh/my_cards_art/critias.jpg"
const BASE_ATK := 2800
const BASE_DEF := 1800
const BOOST_ATK := 1000

static func _turn_id(eng: Object) -> int:
    return JoeyCustomCards.get_real_turn(eng)

static func _mem(p: int) -> int:
    return JoeyMem.zone(p, 11) + 0x44

static func _set_link(eng: Object, p: int, z: int, atk_val: int, active: bool) -> void:
    var zo: int = JoeyMem.zone(p, z)
    var links_n: int = eng.m.u16(zo + JoeyMem.Z_LINKS_N)
    for i in range(links_n):
        var kind: int = eng.m.u16(zo + JoeyMem.Z_LINK_KIND + i * 2)
        var ref: int = eng.m.u16(zo + JoeyMem.Z_LINK_REF + i * 2)
        if kind == 3 and (ref & 0x8000) != 0:
            if active:
                eng.m.set_u16(zo + JoeyMem.Z_LINK_REF + i * 2, (int(atk_val / 10) & 0x1fff) | 0x8000)
            else:
                eng.m.set_u16(zo + JoeyMem.Z_LINK_KIND + i * 2, 0)
                eng.m.set_u16(zo + JoeyMem.Z_LINK_REF + i * 2, 0)
            return
    if active and links_n < 32:
        eng.m.set_u16(zo + JoeyMem.Z_LINK_KIND + links_n * 2, 3)
        eng.m.set_u16(zo + JoeyMem.Z_LINK_REF + links_n * 2, (int(atk_val / 10) & 0x1fff) | 0x8000)
        eng.m.set_u16(zo + JoeyMem.Z_LINKS_N, links_n + 1)

static func can_activate(eng: Object, p: int, z: int, is_hand: bool) -> bool:
    if is_hand or z < 0 or z >= 5:
        return false
    var zo: int = JoeyMem.zone(p, z)
    if (eng.m.u16(zo + 6) & 2) == 0:
        return false
    return eng.m.u16(_mem(p)) != _turn_id(eng)

static func on_activate(eng: Object, p: int, z: int, is_hand: bool) -> bool:
    if not can_activate(eng, p, z, is_hand):
        return false
    var opp := 1 - p
    var destroyed_seal := false
    var ofz: int = JoeyMem.zone(opp, 10)
    var ofent: int = eng.m.u32(ofz)
    if (ofent & 0xfff) == 1109:
        eng.m.set_u16(0xa133ec, 0); JoeyCustomCards.send_zone_to_grave(eng, opp, 10)
        destroyed_seal = true
    if not destroyed_seal:
        for sz in range(5, 10):
            var sze: int = JoeyMem.zone(opp, sz)
            var sent: int = eng.m.u32(sze)
            if (sent & 0xfff) > 0:
                JoeyCustomCards.send_zone_to_grave(eng, opp, sz)
                break
    var t_id: int = _turn_id(eng)
    eng.m.set_u16(_mem(p), t_id)
    eng._j_knight_turn[p] = t_id
    return true

static func calc_stats(eng: Object, q: int, z: int, out: int, ori_bonus: int) -> void:
    var active: bool = eng.m.u16(_mem(q)) == _turn_id(eng)
    var total_atk: int = BASE_ATK + (BOOST_ATK if active else 0) + ori_bonus
    eng.m.set_u32(out + 4, total_atk)
    eng.m.set_u32(out + 8, BASE_DEF)