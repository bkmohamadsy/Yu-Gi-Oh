extends RefCounted

static func alpha(tick: int) -> int:
	return mini(255, DuelVisualMath.cos_fx(((tick * 4) & 255) - 128 & 511) >> 8)
static func channel(dest: int, source: int, amount: int) -> int:
	return dest + (source - dest) * amount / 255
