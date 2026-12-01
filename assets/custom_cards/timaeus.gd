extends RefCounted
const CARD_INDEX := 1110
const CARD_CATEGORY := "monster"
const LEVEL := 8
const ATTRIBUTE := 1
const TRIBUTES := 0
const CARD_IMAGE := "D:/yu-gi-oh/my_cards_art/timaeus.jpg"
const BASE_ATK := 2800
const BASE_DEF := 1800

static func _turn_id(eng: Object) -> int:
    return JoeyCustomCards.get_real_turn(eng)

static func can_activate(eng: Object, p: int, _z: int, is_hand: bool) -> bool:
    if is_hand: return false
    return int(eng._j_knight_turn[p]) != _turn_id(eng)

static func on_activate(eng: Object, p: int, _z: int, is_hand: bool) -> bool:
    if not can_activate(eng, p, _z, is_hand): return false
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
    eng._j_knight_turn[p] = _turn_id(eng)
    return true

static func calc_stats(eng: Object, q: int, _z: int, out: int, ori_bonus: int) -> void:
    var boosted: int = 1000 if int(eng._j_knight_turn[q]) == _turn_id(eng) else 0
    eng.m.set_u32(out + 4, BASE_ATK + boosted + ori_bonus)
    eng.m.set_u32(out + 8, BASE_DEF)
