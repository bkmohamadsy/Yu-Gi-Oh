class_name JoeyPortF
extends JoeyPortE






const _DISPATCH_CASE: = [0, 1, 2, 3, 4, 5, 6, 7, 172, 8, 9, 10, 11, 12, 172, 172, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 172, 172, 24, 25, 26, 27, 172, 172, 172, 172, 172, 172, 172, 172, 172, 172, 172, 172, 172, 172, 28, 29, 30, 31, 32, 33, 172, 34, 35, 36, 37, 38, 39, 172, 172, 172, 40, 41, 42, 43, 172, 172, 172, 172, 172, 172, 172, 172, 172, 44, 172, 172, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 172, 172, 172, 172, 172, 56, 57, 58, 59, 60, 61, 62, 63, 64, 172, 65, 66, 67, 172, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 172, 95, 96, 172, 97, 98, 99, 100, 101, 102, 172, 103, 104, 172, 105, 172, 172, 172, 172, 172, 172, 172, 172, 172, 106, 107, 172, 172, 108, 109, 110, 172, 172, 172, 172, 172, 111, 112, 172, 113, 114, 115, 172, 172, 116, 172, 172, 172, 172, 172, 172, 172, 172, 172, 172, 117, 118, 119, 120, 121, 122, 123, 124, 172, 172, 172, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 172, 135, 136, 137, 172, 172, 172, 138, 139, 140, 141, 142, 143, 144, 145, 146, 147, 148, 172, 149, 150, 151, 152, 153, 154, 155, 156, 157, 158, 159, 160, 161, 162, 163, 164, 165, 166, 167, 168, 169, 172, 172, 170, 171]



func f5b9470() -> int:
	var op: = m.u32(JoeyMem.CMD)
	m.set_u16(10833984, m.u16(10833984) & 65534)
	var index: = ((op & 4095) - 1) & 4294967295
	if index > 255:
		return _c5b9470_default()
	match _DISPATCH_CASE[index]:
		0: _c5b9470_00()
		1: _c5b9470_01()
		2: f4048c0()
		3: f404770()
		4: f409d00()
		5: f409ab0()
		6: f4089c0()
		7: f404460()
		8: f408a40()
		9: f408ab0()
		10: f40b470()
		11: f40b4d0()
		12: f40b560()
		13: f4086c0()
		14: f40c050()
		15: f40c050()
		16: f404580()
		17: _c5b9470_11()
		18: _c5b9470_12()
		19: _c5b9470_13()
		20: _c5b9470_14()
		21: _c5b9470_15()
		22: _c5b9470_16()
		23: _c5b9470_17()
		24: f40aa40()
		25: f40ad90()
		26: f40ae80()
		27: f40af10()
		28: _c5b9470_1c()
		29: f407a20()
		30: _c5b9470_1e()
		31: f407880()
		32: f407960()
		33: _c5b9470_21()
		34: _c5b9470_22()
		35: _c5b9470_23()
		36: _c5b9470_24()
		37: _c5b9470_25()
		38: _c5b9470_26()
		39: f405020()
		40: f408410()
		41: f40c050()
		42: _c5b9470_2a()
		43: _c5b9470_2b()
		44: _c5b9470_2c()
		45: _c5b9470_2d()
		46: _c5b9470_2e()
		47: _c5b9470_2f()
		48: _c5b9470_30()
		49: _c5b9470_31()
		50: _c5b9470_32()
		51: f407860()
		52: f407a90()
		53: f407ac0()
		54: f407b30()
		55: f407b70()
		56: f408b90()
		57: _c5b9470_39()
		58: _c5b9470_3a()
		59: _c5b9470_3b()
		60: _c5b9470_3c()
		61: _c5b9470_3d()
		62: _c5b9470_3e()
		63: _c5b9470_3f()
		64: _c5b9470_40()
		65: _c5b9470_41()
		66: _c5b9470_42()
		67: _c5b9470_43()
		68: f407120()
		69: f4061b0()
		70: f4063e0()
		71: f4067d0()
		72: f406b20()
		73: f406f70()
		74: f40c050()
		75: f407120()
		76: f407120()
		77: f4049c0()
		78: _c5b9470_4e()
		79: f404b40()
		80: f405620()
		81: _c5b9470_51()
		82: f405190()
		83: _c5b9470_53()
		84: _c5b9470_54()
		85: f407c70()
		86: f407e60()
		87: _c5b9470_57()
		88: _c5b9470_58()
		89: _c5b9470_59()
		90: f40a0d0()
		91: _c5b9470_5b()
		92: _c5b9470_5c()
		93: _c5b9470_5d()
		94: _c5b9470_5e()
		95: _c5b9470_5f()
		96: f40b270()
		97: _c5b9470_61()
		98: f408ee0()
		99: f409240()
		100: f409700()
		101: f408030()
		102: _c5b9470_66()
		103: _c5b9470_67()
		104: f4074f0()
		105: f40b370()
		106: f40c050()
		107: _c5b9470_6b()
		108: f40a3c0()
		109: _c5b9470_6d()
		110: _c5b9470_6e()
		111: f407440()
		112: f40afc0()
		113: _c5b9470_71()
		114: f408730()
		115: f40a230()
		116: f408d30()
		117: _c5b9470_75()
		118: _c5b9470_76()
		119: _c5b9470_77()
		120: _c5b9470_78()
		121: f405960()
		122: f405c60()
		123: f406060()
		124: _c5b9470_7c()
		125: _c5b9470_7d()
		126: _c5b9470_7e()
		127: _c5b9470_7f()
		128: f4059c0()
		129: f405cb0()
		130: _c5b9470_82()
		131: _c5b9470_83()
		132: _c5b9470_84()
		133: _c5b9470_85()
		134: _c5b9470_86()
		135: _c5b9470_87()
		136: _c5b9470_88()
		137: f4072b0()
		138: _c5b9470_8a()
		139: _c5b9470_8b()
		140: _c5b9470_8c()
		141: f407160()
		142: f40a7c0()
		143: f40a900()
		144: f40a690()
		145: f40a690()
		146: f40a6a0()
		147: f409940()
		148: f407be0()
		149: f408210()
		150: f408270()
		151: f408670()
		152: f40b610()
		153: f40b670()
		154: f40b6c0()
		155: f40b800()
		156: f40b850()
		157: f40b9c0()
		158: f40ba20()
		159: f40ba60()
		160: f40bad0()
		161: f40bbb0()
		162: f40be00()
		163: f40bf30()
		164: f40bf60()
		165: f40bfc0()
		166: f40bff0()
		167: f40c050()
		168: f40c090()
		169: f40c140()
		170: f40c1b0()
		171: f40c060()
		172: _c5b9470_default()
	return 0



func cmd_p() -> int:
	return m.u16(JoeyMem.CMD) >> 15


func cmd_a() -> int:
	return m.u16(JoeyMem.CMD + 2)


func cmd_b() -> int:
	return m.u16(JoeyMem.CMD + 4)


func cmd_c() -> int:
	return m.u16(JoeyMem.CMD + 6)



func cmd_step() -> int:
	return m.u32(JoeyMem.CMD_STATE) & 127



func cmd_advance(mask: int = 4294967295) -> void :
	var s: = m.u32(JoeyMem.CMD_STATE) & mask
	m.set_u32(JoeyMem.CMD_STATE, s ^ (((s + 1) ^ s) & 127))



func cmd_finish() -> void :
	m.set_u32(JoeyMem.CMD_STATE, m.u32(JoeyMem.CMD_STATE) & 4294950911)



func cmd_tick() -> int:
	var s: = m.u32(JoeyMem.CMD_STATE)
	s ^= (((s & 4294967168) + 128) ^ s) & 16256
	m.set_u32(JoeyMem.CMD_STATE, s)
	return s




func obj_u32(obj: int, offset: int) -> int:
	if obj == 0:
		return 0
	return m.u32(obj + offset)



func _c5b9470_default() -> int:
	m.set_u32(JoeyMem.CMD_STATE, m.u32(JoeyMem.CMD_STATE) & 4294950911)
	return 0



func _c5b9470_00() -> int:
	return _unported(5718240)



func _c5b9470_01() -> int:
	return _unported(5718576)



func _c5b9470_11() -> int:
	return _unported(5718048)



func _c5b9470_12() -> int:
	return _unported(5718048)



func _c5b9470_13() -> int:
	return _unported(5718048)



func _c5b9470_14() -> int:
	return _unported(5718048)



func _c5b9470_15() -> int:
	return _unported(5718048)



func _c5b9470_16() -> int:
	return _unported(5718048)



func _c5b9470_17() -> int:
	return _unported(5718048)



func _c5b9470_1c() -> int:
	return _unported(5705168)



func _c5b9470_1e() -> int:
	return _unported(5704944)



func _c5b9470_21() -> int:
	return _unported(5705120)



func _c5b9470_22() -> int:
	return _unported(5705200)



func _c5b9470_23() -> int:
	return _unported(5705360)



func _c5b9470_24() -> int:
	return _unported(5705440)



func _c5b9470_25() -> int:
	return _unported(5705504)



func _c5b9470_26() -> int:
	return _unported(5705536)



func _c5b9470_2a() -> int:
	return _unported(6002032)



func _c5b9470_2b() -> int:
	return _unported(6002043)



func _c5b9470_2c() -> int:
	return _unported(5708784)



func _c5b9470_2d() -> int:
	return _unported(6002059)



func _c5b9470_2e() -> int:
	return _unported(6002070)



func _c5b9470_2f() -> int:
	return _unported(6002081)



func _c5b9470_30() -> int:
	return _unported(6002092)



func _c5b9470_31() -> int:
	return _unported(6002103)



func _c5b9470_32() -> int:
	return _unported(6002114)



func _c5b9470_39() -> int:
	return _unported(5709360)



func _c5b9470_3a() -> int:
	return _unported(5709760)



func _c5b9470_3b() -> int:
	return _unported(5710144)



func _c5b9470_3c() -> int:
	return _unported(5710448)



func _c5b9470_3d() -> int:
	return _unported(5710864)



func _c5b9470_3e() -> int:
	return _unported(5710976)



func _c5b9470_3f() -> int:
	return _unported(5711344)



func _c5b9470_40() -> int:
	return _unported(5711728)



func _c5b9470_41() -> int:
	return _unported(5712128)



func _c5b9470_42() -> int:
	return _unported(5712256)



func _c5b9470_43() -> int:
	return _unported(5712352)



func _c5b9470_4e() -> int:
	return _unported(5705648)



func _c5b9470_51() -> int:
	return _unported(5705968)



func _c5b9470_53() -> int:
	return _unported(5705744)



func _c5b9470_54() -> int:
	return _unported(5705856)



func _c5b9470_57() -> int:
	return _unported(5706320)



func _c5b9470_58() -> int:
	return _unported(5706896)



func _c5b9470_59() -> int:
	return _unported(5707376)



func _c5b9470_5b() -> int:
	return _unported(5707968)



func _c5b9470_5c() -> int:
	return _unported(5708736)



func _c5b9470_5d() -> int:
	return _unported(5708864)



func _c5b9470_5e() -> int:
	return _unported(5709008)



func _c5b9470_5f() -> int:
	return _unported(5709168)



func _c5b9470_61() -> int:
	return _unported(5709280)



func _c5b9470_66() -> int:
	return _unported(5717040)



func _c5b9470_67() -> int:
	return _unported(5717232)



func _c5b9470_6b() -> int:
	return _unported(5709280)



func _c5b9470_6d() -> int:
	return _unported(5717408)



func _c5b9470_6e() -> int:
	return _unported(5717552)



func _c5b9470_71() -> int:
	return _unported(5716944)



func _c5b9470_75() -> int:
	return _unported(5714640)



func _c5b9470_76() -> int:
	return _unported(5714992)



func _c5b9470_77() -> int:
	return _unported(5715744)



func _c5b9470_78() -> int:
	return _unported(5715408)



func _c5b9470_7c() -> int:
	return _unported(5715968)



func _c5b9470_7d() -> int:
	return _unported(5715856)



func _c5b9470_7e() -> int:
	return _unported(5716912)



func _c5b9470_7f() -> int:
	return _unported(5716928)



func _c5b9470_82() -> int:
	return _unported(5713104)



func _c5b9470_83() -> int:
	return _unported(5713328)



func _c5b9470_84() -> int:
	return _unported(5712608)



func _c5b9470_85() -> int:
	return _unported(5713840)



func _c5b9470_86() -> int:
	return _unported(5713552)



func _c5b9470_87() -> int:
	return _unported(5713936)



func _c5b9470_88() -> int:
	return _unported(5714544)



func _c5b9470_8a() -> int:
	return _unported(5712496)



func _c5b9470_8b() -> int:
	return _unported(5711744)



func _c5b9470_8c() -> int:
	return _unported(5714288)
