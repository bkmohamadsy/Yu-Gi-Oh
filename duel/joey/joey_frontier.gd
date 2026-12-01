class_name JoeyFrontier
extends JoeyDecl





var events: Array[Dictionary] = []


func present(kind: String, data: Dictionary = {}) -> void :
	var event: = data.duplicate()
	event["kind"] = kind
	events.append(event)


func _frontier(address: int, args: Array, value: int) -> int:
	present("%06x" % address, {"args": args})
	return value



func _frontier_empty_text(_out: int, _flag: int) -> void :
	pass




var defer_later: = false

var deferred_results: Dictionary = {}


func _deferred(address: int, args: Array, value: int) -> int:
	if not defer_later:
		return _unported(address)
	var text: = args.map( func(a): return a if a is String else "%x" % (int(a) & 4294967295))
	present("%06x(%s)" % [address, ",".join(text)])
	return int(deferred_results.get(address, value))



func _deferred_bytes(_address: int, _size: int) -> String:
	return ""


func f402290(a0: int) -> int:
	return _frontier(4203152, [a0], 0)


func f402560(a0: int) -> int:
	return _frontier(4203872, [a0], 0)


func f402be0(a0: int, a1: int) -> int:
	return _frontier(4205536, [a0, a1], 0)


func f4030f0(a0: int, a1: int) -> int:
	return _frontier(4206832, [a0, a1], 0)


func f403310(a0: int, a1: int, a2: int) -> int:
	return _frontier(4207376, [a0, a1, a2], 0)


func f403700(a0: int) -> int:
	return _frontier(4208384, [a0], 0)


func f403770(a0: int, a1: int, a2: int) -> int:
	return _frontier(4208496, [a0, a1, a2], 0)


func f403800(a0: int, a1: int) -> int:
	return _frontier(4208640, [a0, a1], 0)


func f403900(a0: int, a1: int, a2: int) -> int:
	return _frontier(4208896, [a0, a1, a2], 0)


func f403b20(a0: int) -> int:
	return _frontier(4209440, [a0], 0)


func f403b70(a0: int) -> int:
	return _frontier(4209520, [a0], 0)


func f403bc0(a0: int, a1: int) -> int:
	return _frontier(4209600, [a0, a1], 0)


func f403bf0(a0: int, a1: int) -> int:
	return _frontier(4209648, [a0, a1], 0)


func f403c20(a0: int, a1: int, a2: int) -> int:
	return _frontier(4209696, [a0, a1, a2], 0)


func f403c50(a0: int, a1: int) -> int:
	return _frontier(4209744, [a0, a1], 0)


func f403c80(a0: int, a1: int, a2: int) -> int:
	return _frontier(4209792, [a0, a1, a2], 0)


func f403cb0(a0: int, a1: int) -> int:
	return _frontier(4209840, [a0, a1], 0)


func f403ce0(a0: int, a1: int) -> int:
	return _frontier(4209888, [a0, a1], 0)


func f403d10(a0: int) -> int:
	return _frontier(4209936, [a0], 0)


func f403d40(a0: int, a1: int) -> int:
	return _frontier(4209984, [a0, a1], 0)


func f403dd0(a0: int) -> int:
	return _frontier(4210128, [a0], 0)


func f403e10(a0: int, a1: int) -> int:
	return _frontier(4210192, [a0, a1], 0)


func f403ec0(a0: int) -> int:
	return _frontier(4210368, [a0], 0)


func f403f00(a0: int) -> int:
	return _frontier(4210432, [a0], 0)


func f40a0a0(this_: int) -> int:
	return _frontier(4235424, [this_], 0)


func f40ca70() -> int:
	return _frontier(4246128, [], 0)


func f413a90(a0: int) -> int:
	return _frontier(4274832, [a0], 0)


func f413ac0() -> int:
	return _frontier(4274880, [], 0)


func f413ad0() -> int:
	return _frontier(4274896, [], 0)


func f413af0(a0: int) -> int:
	return _frontier(4274928, [a0], 0)


func f413b20() -> int:
	return _frontier(4274976, [], 0)


func f413b30(a0: int, a1: int) -> int:
	return _frontier(4274992, [a0, a1], 0)


func f413b80() -> int:
	return _frontier(4275072, [], 0)


func f413ba0(a0: int, a1: int, a2: int, a3: int) -> int:
	return _frontier(4275104, [a0, a1, a2, a3], 0)


func f414a20(this_: int, a0: int) -> int:
	return _frontier(4278816, [this_, a0], this_)


func f4166f0(this_: int, a0: int, a1: int, a2: int) -> int:
	return _frontier(4286192, [this_, a0, a1, a2], this_)


func f416a00(this_: int, a0: int, a1: int, a2: int, a3: int) -> int:
	return _frontier(4286976, [this_, a0, a1, a2, a3], this_)


func f4189d0(this_: int, a0: int) -> int:
	return _frontier(4295120, [this_, a0], 0)


func f418b50(this_: int, a0: int) -> int:
	return _frontier(4295504, [this_, a0], 0)


func f41cea0(a0: int, a1: int) -> int:
	return _frontier(4312736, [a0, a1], 0)


func f41cee0(a0: int, a1: int, a2: int) -> int:
	return _frontier(4312800, [a0, a1, a2], 0)


func f41cf60(a0: int, a1: int) -> int:
	return _frontier(4312928, [a0, a1], 0)


func f41d050(this_: int) -> int:
	return _frontier(4313168, [this_], 0)


func f41d0c0(this_: int) -> int:
	return _frontier(4313280, [this_], 0)


func f41d160(this_: int, a0: int, a1: int) -> int:
	return _frontier(4313440, [this_, a0, a1], 0)


func f41d3f0(this_: int, a0: int) -> int:
	return _frontier(4314096, [this_, a0], 0)


func f41d580(this_: int, a0: int) -> int:
	return _frontier(4314496, [this_, a0], 0)


func f41d6c0(this_: int, a0: int, a1: int) -> int:
	return _frontier(4314816, [this_, a0, a1], 0)


func f41db40(this_: int, a0: int, a1: int) -> int:
	return _frontier(4315968, [this_, a0, a1], 0)


func f41df00(this_: int, a0: int, a1: int) -> int:
	return _frontier(4316928, [this_, a0, a1], 0)


func f41f530(a0: int, a1: int, a2: int) -> int:
	return _frontier(4322608, [a0, a1, a2], 1)


func f41f550(a0: int, a1: int, a2: int) -> int:
	return _frontier(4322640, [a0, a1, a2], 0)


func f41f570() -> int:
	return _frontier(4322672, [], 0)


func f43a060(this_: int, a0: int, a1: int) -> int:
	return _frontier(4431968, [this_, a0, a1], 0)


func f43c550(this_: int, a0: int, a1: int, a2: int) -> int:
	return _frontier(4441424, [this_, a0, a1, a2], 0)


func f43c710(this_: int) -> int:
	return _frontier(4441872, [this_], 0)


func f43c720(this_: int) -> int:
	return _frontier(4441888, [this_], 0)


func f43c730(this_: int, a0: int) -> int:
	return _frontier(4441904, [this_, a0], 0)


func f43c750(this_: int) -> int:
	return _frontier(4441936, [this_], 0)


func f443e40(a0: int, a1: int) -> int:
	return _frontier(4472384, [a0, a1], 0)


func f449740(this_: int, a0: int) -> int:
	return _frontier(4495168, [this_, a0], 0)


func f449780(a0: int, a1: int) -> int:
	return _frontier(4495232, [a0, a1], 0)


func f4497b0(a0: int) -> int:
	return _frontier(4495280, [a0], 0)


func f449d50(a0: int) -> int:
	return _frontier(4496720, [a0], 0)


func f449df0() -> int:
	return _frontier(4496880, [], 0)


func f449e00() -> int:
	return _frontier(4496896, [], 0)


func f449e10() -> int:
	return _frontier(4496912, [], 0)


func f449e20() -> int:
	return _frontier(4496928, [], 1)


func f44ba00() -> int:
	return _frontier(4504064, [], 0)


func f44ba10() -> int:
	return _frontier(4504080, [], 0)


func f44ba70(a0: int) -> int:
	return _frontier(4504176, [a0], 0)


func f44bad0(a0: int) -> int:
	return _frontier(4504272, [a0], 0)


func f44ef40(a0: int) -> int:
	return _frontier(4517696, [a0], 0)


func f44efd0(this_: int, a0: int, a1: int) -> int:
	return _frontier(4517840, [this_, a0, a1], this_)


func f44f630(this_: int, a0: int, a1: int) -> int:
	return _frontier(4519472, [this_, a0, a1], this_)


func f44fcc0(this_: int, a0: int, a1: int) -> int:
	return _frontier(4521152, [this_, a0, a1], this_)


func f450260(this_: int, a0: int, a1: int) -> int:
	return _frontier(4522592, [this_, a0, a1], this_)


func f450730(this_: int, a0: int) -> int:
	return _frontier(4523824, [this_, a0], this_)


func f450c30(this_: int, a0: int, a1: int) -> int:
	return _frontier(4525104, [this_, a0, a1], this_)


func f4511d0(this_: int, a0: int, a1: int) -> int:
	return _frontier(4526544, [this_, a0, a1], this_)


func f4516a0(this_: int) -> int:
	return _frontier(4527776, [this_], this_)


func f451b80(this_: int, a0: int, a1: int) -> int:
	return _frontier(4529024, [this_, a0, a1], this_)


func f4520e0(this_: int, a0: int, a1: int, a2: int, a3: int, a4: int) -> int:
	return _frontier(4530400, [this_, a0, a1, a2, a3, a4], this_)


func f452f20(this_: int, a0: int) -> int:
	return _frontier(4534048, [this_, a0], this_)


func f4532c0(this_: int, a0: int) -> int:
	return _frontier(4534976, [this_, a0], this_)


func f453830(this_: int, a0: int) -> int:
	return _frontier(4536368, [this_, a0], this_)


func f453b60(this_: int) -> int:
	return _frontier(4537184, [this_], this_)


func f455d90(this_: int) -> int:
	return _frontier(4545936, [this_], this_)


func f456100(this_: int) -> int:
	return _frontier(4546816, [this_], this_)


func f456490(this_: int, a0: int, a1: int, a2: int) -> int:
	return _frontier(4547728, [this_, a0, a1, a2], this_)


func f4568c0(this_: int, a0: int) -> int:
	return _frontier(4548800, [this_, a0], this_)


func f4571d0(this_: int, a0: int) -> int:
	return _frontier(4551120, [this_, a0], this_)


func f4580f0(this_: int, a0: int, a1: int) -> int:
	return _frontier(4554992, [this_, a0, a1], this_)


func f458d00(this_: int) -> int:
	return _frontier(4558080, [this_], this_)


func f45cf80(this_: int, a0: int) -> int:
	return _frontier(4575104, [this_, a0], 0)


func f479b30() -> int:
	return _frontier(4692784, [], 0)


func f47c4d0(this_: int, a0: int) -> int:
	return _frontier(4703440, [this_, a0], 0)


func f47c4f0(this_: int, a0: int, a1: int, a2: int) -> int:
	return _frontier(4703472, [this_, a0, a1, a2], 0)


func f47c550(this_: int) -> int:
	return _frontier(4703568, [this_], 0)


func f4811f0(a0: int, a1: int) -> int:
	return _frontier(4723184, [a0, a1], 0)


func f481210() -> int:
	return _frontier(4723216, [], 0)


func f481230(this_: int, a0: int, a1: int) -> int:
	return _frontier(4723248, [this_, a0, a1], 0)


func f481a10() -> int:
	return _frontier(4725264, [], 0)


func f486ca0(a0: int, a1: int) -> int:
	return _frontier(4746400, [a0, a1], 0)


func f486cc0(a0: int, a1: int) -> int:
	return _frontier(4746432, [a0, a1], 0)


func f486ce0(a0: int, a1: int, a2: int) -> int:
	return _frontier(4746464, [a0, a1, a2], 0)


func f486d00(a0: int, a1: int, a2: int) -> int:
	return _frontier(4746496, [a0, a1, a2], 0)


func f486d20() -> int:
	return _frontier(4746528, [], 0)


func f486d30() -> int:
	return _frontier(4746544, [], 0)


func f48c3a0(this_: int, a0: int, a1: int, a2: int, a3: int, a4: int) -> int:
	return _frontier(4768672, [this_, a0, a1, a2, a3, a4], 0)


func f48cbd0(this_: int, a0: int) -> int:
	return _frontier(4770768, [this_, a0], 0)


func f48d0f0(this_: int, a0: int, a1: int) -> int:
	return _frontier(4772080, [this_, a0, a1], 0)


func f48d190(this_: int, a0: int, a1: int) -> int:
	return _frontier(4772240, [this_, a0, a1], 0)


func f48d230(this_: int) -> int:
	return _frontier(4772400, [this_], 0)


func f48d6a0(this_: int, a0: int) -> int:
	return _frontier(4773536, [this_, a0], 0)


func f48dd00(a0: int, a1: int) -> int:
	return _frontier(4775168, [a0, a1], 0)


func f48dd20(a0: int) -> int:
	return _frontier(4775200, [a0], 0)


func f547ce0() -> int:
	return _deferred(5536992, [], 0)


func f579a00(a0: int, a1: int) -> int:
	return _deferred(5741056, [_deferred_bytes(a0, 20), a1], 0)


func f579bc0(a0: int, a1: int) -> int:
	return _deferred(5741504, [_deferred_bytes(a0, 20), a1], 0)


func f579c40(a0: int, a1: int) -> int:
	return _deferred(5741632, [_deferred_bytes(a0, 20), a1], 0)


func f57a470(a0: int, a1: int) -> int:
	return _deferred(5743728, [_deferred_bytes(a0, 20), (a1 & 65535)], 0)


func f57a570(a0: int, a1: int) -> int:
	return _deferred(5743984, [_deferred_bytes(a0, 20), a1], 0)


func f57a630(a0: int, a1: int) -> int:
	return _deferred(5744176, [_deferred_bytes(a0, 20), a1], 0)


func f57a6e0(a0: int, a1: int) -> int:
	return _deferred(5744352, [_deferred_bytes(a0, 20), a1], 0)


func f57a790(a0: int, a1: int) -> int:
	return _deferred(5744528, [_deferred_bytes(a0, 20), a1], 0)


func f57a820(a0: int, a1: int) -> int:
	return _deferred(5744672, [_deferred_bytes(a0, 20), a1], 0)


func f57a8a0(a0: int, a1: int) -> int:
	return _deferred(5744800, [_deferred_bytes(a0, 20), a1], 0)


func f57a930(a0: int, a1: int) -> int:
	return _deferred(5744944, [_deferred_bytes(a0, 20), a1], 0)


func f57a9a0(a0: int, a1: int) -> int:
	return _deferred(5745056, [_deferred_bytes(a0, 20), a1], 0)


func f57aa30(a0: int, a1: int) -> int:
	return _deferred(5745200, [_deferred_bytes(a0, 20), a1], 0)


func f57aaa0(a0: int, a1: int) -> int:
	return _deferred(5745312, [_deferred_bytes(a0, 20), a1], 0)


func f57ac40(a0: int, a1: int) -> int:
	return _deferred(5745728, [_deferred_bytes(a0, 20), a1], 0)


func f57aca0(a0: int, a1: int) -> int:
	return _deferred(5745824, [_deferred_bytes(a0, 20), a1], 0)


func f57ad50(a0: int, a1: int) -> int:
	return _deferred(5746000, [_deferred_bytes(a0, 20), a1], 0)


func f57ada0(a0: int, a1: int) -> int:
	return _deferred(5746080, [_deferred_bytes(a0, 20), a1], 0)


func f57ae20(a0: int, a1: int) -> int:
	return _deferred(5746208, [_deferred_bytes(a0, 20), a1], 0)


func f57aec0(a0: int, a1: int) -> int:
	return _deferred(5746368, [_deferred_bytes(a0, 20), a1], 0)


func f57af30(a0: int, a1: int) -> int:
	return _deferred(5746480, [_deferred_bytes(a0, 20), a1], 0)


func f57b010(a0: int, a1: int) -> int:
	return _deferred(5746704, [_deferred_bytes(a0, 20), a1], 0)


func f57b0e0(a0: int, a1: int) -> int:
	return _deferred(5746912, [_deferred_bytes(a0, 20), a1], 0)


func f57b180(a0: int, a1: int) -> int:
	return _deferred(5747072, [_deferred_bytes(a0, 20), a1], 0)


func f57b1f0(a0: int, a1: int) -> int:
	return _deferred(5747184, [_deferred_bytes(a0, 20), a1], 0)


func f57b270(a0: int, a1: int) -> int:
	return _deferred(5747312, [_deferred_bytes(a0, 20), a1], 0)


func f57b2e0(a0: int, a1: int) -> int:
	return _deferred(5747424, [_deferred_bytes(a0, 20), a1], 0)


func f57b3b0(a0: int, a1: int) -> int:
	return _deferred(5747632, [_deferred_bytes(a0, 20), a1], 0)


func f57b4d0(a0: int, a1: int) -> int:
	return _deferred(5747920, [_deferred_bytes(a0, 20), a1], 0)


func f57b530(a0: int, a1: int) -> int:
	return _deferred(5748016, [_deferred_bytes(a0, 20), a1], 0)


func f57b5a0(a0: int, a1: int) -> int:
	return _deferred(5748128, [_deferred_bytes(a0, 20), a1], 0)


func f57b600(a0: int, a1: int) -> int:
	return _deferred(5748224, [_deferred_bytes(a0, 20), a1], 0)


func f57b680(a0: int, a1: int) -> int:
	return _deferred(5748352, [_deferred_bytes(a0, 20), a1], 0)


func f57b730(a0: int, a1: int) -> int:
	return _deferred(5748528, [_deferred_bytes(a0, 20), a1], 0)


func f57b7d0(a0: int, a1: int) -> int:
	return _deferred(5748688, [_deferred_bytes(a0, 20), a1], 0)


func f57b860(a0: int, a1: int) -> int:
	return _deferred(5748832, [_deferred_bytes(a0, 20), a1], 0)


func f57b910(a0: int, a1: int) -> int:
	return _deferred(5749008, [_deferred_bytes(a0, 20), a1], 0)


func f57b9a0(a0: int, a1: int) -> int:
	return _deferred(5749152, [_deferred_bytes(a0, 20), a1], 0)


func f57ba90(a0: int, a1: int) -> int:
	return _deferred(5749392, [_deferred_bytes(a0, 20), a1], 0)


func f57bb20(a0: int, a1: int) -> int:
	return _deferred(5749536, [_deferred_bytes(a0, 20), a1], 0)


func f57bbf0(a0: int, a1: int) -> int:
	return _deferred(5749744, [_deferred_bytes(a0, 20), a1], 0)


func f57bca0(a0: int, a1: int) -> int:
	return _deferred(5749920, [_deferred_bytes(a0, 20), a1], 0)


func f57bd30(a0: int, a1: int) -> int:
	return _deferred(5750064, [_deferred_bytes(a0, 20), a1], 0)


func f57bd90(a0: int, a1: int) -> int:
	return _deferred(5750160, [_deferred_bytes(a0, 20), a1], 0)


func f57be40(a0: int, a1: int) -> int:
	return _deferred(5750336, [_deferred_bytes(a0, 20), a1], 0)


func f57bf30(a0: int, a1: int) -> int:
	return _deferred(5750576, [_deferred_bytes(a0, 20), a1], 0)


func f57bfb0(a0: int, a1: int) -> int:
	return _deferred(5750704, [_deferred_bytes(a0, 20), a1], 0)


func f57c060(a0: int, a1: int) -> int:
	return _deferred(5750880, [_deferred_bytes(a0, 20), a1], 0)


func f57c100(a0: int, a1: int) -> int:
	return _deferred(5751040, [_deferred_bytes(a0, 20), a1], 0)


func f57c1c0(a0: int, a1: int) -> int:
	return _deferred(5751232, [_deferred_bytes(a0, 20), a1], 0)


func f57c250(a0: int, a1: int) -> int:
	return _deferred(5751376, [_deferred_bytes(a0, 20), a1], 0)


func f57c2b0(a0: int, a1: int) -> int:
	return _deferred(5751472, [_deferred_bytes(a0, 20), a1], 0)


func f57c310(a0: int, a1: int) -> int:
	return _deferred(5751568, [_deferred_bytes(a0, 20), a1], 0)


func f57c3b0(a0: int, a1: int) -> int:
	return _deferred(5751728, [_deferred_bytes(a0, 20), a1], 0)


func f57c5c0(a0: int) -> int:
	return _deferred(5752256, [_deferred_bytes(a0, 20)], 0)


func f57c5f0(a0: int) -> int:
	return _deferred(5752304, [_deferred_bytes(a0, 20)], 0)


func f57c660(a0: int) -> int:
	return _deferred(5752416, [_deferred_bytes(a0, 20)], 0)


func f57c680(a0: int) -> int:
	return _deferred(5752448, [_deferred_bytes(a0, 20)], 0)


func f57c6a0(a0: int) -> int:
	return _deferred(5752480, [_deferred_bytes(a0, 20)], 0)


func f57c6e0(a0: int) -> int:
	return _deferred(5752544, [_deferred_bytes(a0, 20)], 0)


func f57c910(a0: int) -> int:
	return _deferred(5753104, [_deferred_bytes(a0, 20)], 0)


func f57cb50(a0: int) -> int:
	return _deferred(5753680, [_deferred_bytes(a0, 20)], 0)


func f57cb80(a0: int) -> int:
	return _deferred(5753728, [_deferred_bytes(a0, 20)], 0)


func f57cc80(a0: int) -> int:
	return _deferred(5753984, [_deferred_bytes(a0, 20)], 0)


func f57ccc0(a0: int) -> int:
	return _deferred(5754048, [_deferred_bytes(a0, 20)], 0)


func f57cd40(a0: int) -> int:
	return _deferred(5754176, [_deferred_bytes(a0, 20)], 0)


func f57ce10(a0: int) -> int:
	return _deferred(5754384, [_deferred_bytes(a0, 20)], 0)


func f57ce80(a0: int, a1: int) -> int:
	return _deferred(5754496, [_deferred_bytes(a0, 20), a1], 0)


func f57d420(a0: int) -> int:
	return _deferred(5755936, [_deferred_bytes(a0, 20)], 0)


func f57d510(a0: int) -> int:
	return _deferred(5756176, [_deferred_bytes(a0, 20)], 0)


func f57d560(a0: int) -> int:
	return _deferred(5756256, [_deferred_bytes(a0, 20)], 0)


func f57d6a0(a0: int, a1: int) -> int:
	return _deferred(5756576, [_deferred_bytes(a0, 20), a1], 0)


func f57d7c0(a0: int) -> int:
	return _deferred(5756864, [_deferred_bytes(a0, 20)], 0)


func f57d870(a0: int) -> int:
	return _deferred(5757040, [_deferred_bytes(a0, 20)], 0)


func f57d8b0(a0: int) -> int:
	return _deferred(5757104, [_deferred_bytes(a0, 20)], 0)


func f57d8f0(a0: int) -> int:
	return _deferred(5757168, [_deferred_bytes(a0, 20)], 0)


func f57da50(a0: int, a1: int) -> int:
	return _deferred(5757520, [_deferred_bytes(a0, 20), a1], 0)


func f57dc10(a0: int) -> int:
	return _deferred(5757968, [_deferred_bytes(a0, 20)], 0)


func f57dc40(a0: int) -> int:
	return _deferred(5758016, [_deferred_bytes(a0, 20)], 0)


func f57ddd0(a0: int) -> int:
	return _deferred(5758416, [_deferred_bytes(a0, 20)], 0)


func f57ddf0(a0: int) -> int:
	return _deferred(5758448, [_deferred_bytes(a0, 20)], 0)


func f57de10(a0: int) -> int:
	return _deferred(5758480, [_deferred_bytes(a0, 20)], 0)


func f57de30(a0: int) -> int:
	return _deferred(5758512, [_deferred_bytes(a0, 20)], 0)


func f57e2b0(a0: int, a1: int, a2: int, a3: int) -> int:
	return _deferred(5759664, [a0, a1, a2, a3], 0)


func f57e3c0(a0: int, a1: int, a2: int) -> int:
	return _deferred(5759936, [a0, a1, a2], 0)


func f57ec70(a0: int, a1: int, a2: int) -> int:
	return _deferred(5762160, [a0, a1, a2], 0)


func f57ed20(a0: int, a1: int, a2: int) -> int:
	return _deferred(5762336, [a0, a1, a2], 0)


func f57ef90(a0: int, a1: int) -> int:
	return _deferred(5762960, [a0, a1], 0)


func f57f240(a0: int, a1: int, a2: int) -> int:
	return _deferred(5763648, [_deferred_bytes(a0, 20), a1, a2], 0)


func f57f2c0(a0: int) -> int:
	return _deferred(5763776, [_deferred_bytes(a0, 20)], 0)


func f57f2f0(a0: int, a1: int, a2: int) -> int:
	return _deferred(5763824, [_deferred_bytes(a0, 20), a1, a2], 0)


func f57f360(a0: int, a1: int, a2: int) -> int:
	return _deferred(5763936, [_deferred_bytes(a0, 20), a1, a2], 0)


func f57f490(a0: int, a1: int, a2: int) -> int:
	return _deferred(5764240, [_deferred_bytes(a0, 20), a1, a2], 0)


func f57f4c0(a0: int, a1: int, a2: int) -> int:
	return _deferred(5764288, [_deferred_bytes(a0, 20), a1, a2], 0)


func f57f510(a0: int) -> int:
	return _deferred(5764368, [_deferred_bytes(a0, 20)], 0)


func f57f550(a0: int) -> int:
	return _deferred(5764432, [_deferred_bytes(a0, 20)], 0)


func f57f570(a0: int) -> int:
	return _deferred(5764464, [_deferred_bytes(a0, 20)], 0)


func f57f5c0(a0: int, a1: int, a2: int) -> int:
	return _deferred(5764544, [_deferred_bytes(a0, 20), a1, a2], 0)


func f57f610(a0: int) -> int:
	return _deferred(5764624, [_deferred_bytes(a0, 20)], 0)


func f57f640(a0: int) -> int:
	return _deferred(5764672, [_deferred_bytes(a0, 20)], 0)


func f57f6a0(a0: int) -> int:
	return _deferred(5764768, [_deferred_bytes(a0, 20)], 0)


func f57f6f0(a0: int) -> int:
	return _deferred(5764848, [_deferred_bytes(a0, 20)], 0)


func f57f7b0(a0: int) -> int:
	return _deferred(5765040, [_deferred_bytes(a0, 20)], 0)


func f57f810(a0: int, a1: int, a2: int) -> int:
	return _deferred(5765136, [_deferred_bytes(a0, 20), a1, a2], 0)


func f57f8d0(a0: int) -> int:
	return _deferred(5765328, [_deferred_bytes(a0, 20)], 0)


func f57f930(a0: int, a1: int, a2: int) -> int:
	return _deferred(5765424, [_deferred_bytes(a0, 20), a1, a2], 0)


func f57f940(a0: int) -> int:
	return _deferred(5765440, [_deferred_bytes(a0, 20)], 0)


func f57f970(a0: int) -> int:
	return _deferred(5765488, [_deferred_bytes(a0, 20)], 0)


func f57f9b0(a0: int) -> int:
	return _deferred(5765552, [_deferred_bytes(a0, 20)], 0)


func f57f9f0(a0: int, a1: int, a2: int) -> int:
	return _deferred(5765616, [_deferred_bytes(a0, 20), a1, a2], 0)


func f57fa60(a0: int) -> int:
	return _deferred(5765728, [_deferred_bytes(a0, 20)], 0)


func f57fa90() -> int:
	return _deferred(5765776, [], 0)


func f57fac0() -> int:
	return _deferred(5765824, [], 0)


func f57fae0(a0: int, a1: int, a2: int) -> int:
	return _deferred(5765856, [_deferred_bytes(a0, 20), a1, a2], 0)


func f57fb70(a0: int) -> int:
	return _deferred(5766000, [_deferred_bytes(a0, 20)], 0)


func f57fc40(a0: int) -> int:
	return _deferred(5766208, [_deferred_bytes(a0, 20)], 0)


func f57fc70(a0: int, a1: int, a2: int) -> int:
	return _deferred(5766256, [_deferred_bytes(a0, 20), a1, a2], 0)


func f57ff50(a0: int, a1: int, a2: int) -> int:
	return _deferred(5766992, [_deferred_bytes(a0, 20), a1, a2], 0)


func f57ffd0(a0: int, a1: int, a2: int) -> int:
	return _deferred(5767120, [_deferred_bytes(a0, 20), a1, a2], 0)


func f580050(a0: int, a1: int, a2: int) -> int:
	return _deferred(5767248, [_deferred_bytes(a0, 20), a1, a2], 0)


func f5800a0(a0: int) -> int:
	return _deferred(5767328, [_deferred_bytes(a0, 20)], 0)


func f580100(a0: int, a1: int, a2: int) -> int:
	return _deferred(5767424, [_deferred_bytes(a0, 20), a1, a2], 0)


func f5801c0(a0: int, a1: int, a2: int) -> int:
	return _deferred(5767616, [_deferred_bytes(a0, 20), a1, a2], 0)


func f580330(a0: int) -> int:
	return _deferred(5767984, [_deferred_bytes(a0, 20)], 0)


func f580360(a0: int) -> int:
	return _deferred(5768032, [_deferred_bytes(a0, 20)], 0)


func f580450(a0: int) -> int:
	return _deferred(5768272, [_deferred_bytes(a0, 20)], 0)


func f5804f0(a0: int) -> int:
	return _deferred(5768432, [_deferred_bytes(a0, 20)], 0)


func f580600(a0: int) -> int:
	return _deferred(5768704, [_deferred_bytes(a0, 20)], 0)


func f5806c0(a0: int) -> int:
	return _deferred(5768896, [_deferred_bytes(a0, 20)], 0)


func f580710(a0: int) -> int:
	return _deferred(5768976, [_deferred_bytes(a0, 20)], 0)


func f580780(a0: int) -> int:
	return _deferred(5769088, [_deferred_bytes(a0, 20)], 0)


func f5807f0(a0: int) -> int:
	return _deferred(5769200, [_deferred_bytes(a0, 20)], 0)


func f580870(a0: int, a1: int, a2: int) -> int:
	return _deferred(5769328, [_deferred_bytes(a0, 20), a1, a2], 0)


func f580960(a0: int, a1: int, a2: int) -> int:
	return _deferred(5769568, [_deferred_bytes(a0, 20), a1, a2], 0)


func f580d20(a0: int, a1: int, a2: int) -> int:
	return _deferred(5770528, [_deferred_bytes(a0, 20), a1, a2], 0)


func f580d60(a0: int) -> int:
	return _deferred(5770592, [_deferred_bytes(a0, 20)], 0)


func f580de0(a0: int) -> int:
	return _deferred(5770720, [_deferred_bytes(a0, 20)], 0)


func f580e80(a0: int) -> int:
	return _deferred(5770880, [_deferred_bytes(a0, 20)], 0)


func f580ec0(a0: int, a1: int, a2: int) -> int:
	return _deferred(5770944, [_deferred_bytes(a0, 20), a1, a2], 0)


func f580f70(a0: int, a1: int, a2: int) -> int:
	return _deferred(5771120, [_deferred_bytes(a0, 20), a1, a2], 0)


func f581000(a0: int) -> int:
	return _deferred(5771264, [_deferred_bytes(a0, 20)], 0)


func f581040() -> int:
	return _deferred(5771328, [], 0)


func f581130(a0: int, a1: int, a2: int) -> int:
	return _deferred(5771568, [_deferred_bytes(a0, 20), a1, a2], 0)


func f5811b0(a0: int) -> int:
	return _deferred(5771696, [_deferred_bytes(a0, 20)], 0)


func f581210(a0: int, a1: int, a2: int) -> int:
	return _deferred(5771792, [_deferred_bytes(a0, 20), a1, a2], 0)


func f581330(a0: int) -> int:
	return _deferred(5772080, [_deferred_bytes(a0, 20)], 0)


func f581370(a0: int, a1: int, a2: int) -> int:
	return _deferred(5772144, [_deferred_bytes(a0, 20), a1, a2], 0)


func f5813d0(a0: int, a1: int, a2: int) -> int:
	return _deferred(5772240, [_deferred_bytes(a0, 20), a1, a2], 0)


func f581480(a0: int, a1: int, a2: int) -> int:
	return _deferred(5772416, [_deferred_bytes(a0, 20), a1, a2], 0)


func f5814d0(a0: int) -> int:
	return _deferred(5772496, [_deferred_bytes(a0, 20)], 0)


func f581540(a0: int, a1: int, a2: int) -> int:
	return _deferred(5772608, [_deferred_bytes(a0, 20), a1, a2], 0)


func f581600(a0: int) -> int:
	return _deferred(5772800, [_deferred_bytes(a0, 20)], 0)


func f581630(a0: int) -> int:
	return _deferred(5772848, [_deferred_bytes(a0, 20)], 0)


func f5816e0(a0: int) -> int:
	return _deferred(5773024, [_deferred_bytes(a0, 20)], 0)


func f581740() -> int:
	return _deferred(5773120, [], 0)


func f581770(a0: int) -> int:
	return _deferred(5773168, [_deferred_bytes(a0, 20)], 0)


func f581790(a0: int, a1: int, a2: int) -> int:
	return _deferred(5773200, [_deferred_bytes(a0, 20), a1, a2], 0)


func f5818c0(a0: int, a1: int, a2: int) -> int:
	return _deferred(5773504, [_deferred_bytes(a0, 20), a1, a2], 0)


func f581b30(a0: int) -> int:
	return _deferred(5774128, [_deferred_bytes(a0, 20)], 0)


func f581b80() -> int:
	return _deferred(5774208, [], 0)


func f581c30(a0: int) -> int:
	return _deferred(5774384, [_deferred_bytes(a0, 20)], 0)


func f581c90(a0: int, a1: int, a2: int) -> int:
	return _deferred(5774480, [_deferred_bytes(a0, 20), a1, a2], 0)


func f581cd0(a0: int) -> int:
	return _deferred(5774544, [_deferred_bytes(a0, 20)], 0)


func f581d60(a0: int) -> int:
	return _deferred(5774688, [_deferred_bytes(a0, 20)], 0)


func f581de0() -> int:
	return _deferred(5774816, [], 0)


func f581e10(a0: int) -> int:
	return _deferred(5774864, [_deferred_bytes(a0, 20)], 0)


func f581e80(a0: int) -> int:
	return _deferred(5774976, [_deferred_bytes(a0, 20)], 0)


func f581eb0(a0: int) -> int:
	return _deferred(5775024, [_deferred_bytes(a0, 20)], 0)


func f581ee0(a0: int, a1: int, a2: int) -> int:
	return _deferred(5775072, [_deferred_bytes(a0, 20), a1, a2], 0)


func f581f40(a0: int) -> int:
	return _deferred(5775168, [_deferred_bytes(a0, 20)], 0)


func f581fc0(a0: int) -> int:
	return _deferred(5775296, [_deferred_bytes(a0, 20)], 0)


func f582040(a0: int) -> int:
	return _deferred(5775424, [_deferred_bytes(a0, 20)], 0)


func f582080() -> int:
	return _deferred(5775488, [], 0)


func f5820a0(a0: int, a1: int, a2: int) -> int:
	return _deferred(5775520, [_deferred_bytes(a0, 20), a1, a2], 0)


func f5820e0(a0: int) -> int:
	return _deferred(5775584, [_deferred_bytes(a0, 20)], 0)


func f582140(a0: int) -> int:
	return _deferred(5775680, [_deferred_bytes(a0, 20)], 0)


func f5821a0(a0: int) -> int:
	return _deferred(5775776, [_deferred_bytes(a0, 20)], 0)


func f582200() -> int:
	return _deferred(5775872, [], 0)


func f582210(a0: int) -> int:
	return _deferred(5775888, [_deferred_bytes(a0, 20)], 0)


func f582250(a0: int) -> int:
	return _deferred(5775952, [_deferred_bytes(a0, 20)], 0)


func f582270(a0: int) -> int:
	return _deferred(5775984, [_deferred_bytes(a0, 20)], 0)


func f582330(a0: int) -> int:
	return _deferred(5776176, [_deferred_bytes(a0, 20)], 0)


func f582370(a0: int, a1: int, a2: int) -> int:
	return _deferred(5776240, [_deferred_bytes(a0, 20), a1, a2], 0)


func f582400(a0: int) -> int:
	return _deferred(5776384, [_deferred_bytes(a0, 20)], 0)


func f582440(a0: int) -> int:
	return _deferred(5776448, [_deferred_bytes(a0, 20)], 0)


func f582590(a0: int, a1: int) -> int:
	return _deferred(5776784, [_deferred_bytes(a0, 20), a1], 0)


func f582680(a0: int) -> int:
	return _deferred(5777024, [_deferred_bytes(a0, 20)], 0)


func f5826b0() -> int:
	return _deferred(5777072, [], 0)


func f5826d0(a0: int, a1: int, a2: int) -> int:
	return _deferred(5777104, [_deferred_bytes(a0, 20), a1, a2], 0)


func f582790(a0: int, a1: int, a2: int) -> int:
	return _deferred(5777296, [_deferred_bytes(a0, 20), a1, a2], 0)


func f582860(a0: int) -> int:
	return _deferred(5777504, [_deferred_bytes(a0, 20)], 0)


func f582890(a0: int) -> int:
	return _deferred(5777552, [_deferred_bytes(a0, 20)], 0)


func f582990(a0: int) -> int:
	return _deferred(5777808, [_deferred_bytes(a0, 20)], 0)


func f5829d0(a0: int, a1: int, a2: int) -> int:
	return _deferred(5777872, [_deferred_bytes(a0, 20), a1, a2], 0)


func f582ae0(a0: int) -> int:
	return _deferred(5778144, [_deferred_bytes(a0, 20)], 0)


func f582b60(a0: int, a1: int, a2: int) -> int:
	return _deferred(5778272, [_deferred_bytes(a0, 20), a1, a2], 0)


func f582be0() -> int:
	return _deferred(5778400, [], 0)


func f582bf0(a0: int) -> int:
	return _deferred(5778416, [_deferred_bytes(a0, 20)], 0)


func f582c40(a0: int, a1: int, a2: int) -> int:
	return _deferred(5778496, [_deferred_bytes(a0, 20), a1, a2], 0)


func f582c70(a0: int, a1: int, a2: int) -> int:
	return _deferred(5778544, [_deferred_bytes(a0, 20), a1, a2], 0)


func f582d30(a0: int) -> int:
	return _deferred(5778736, [_deferred_bytes(a0, 20)], 0)


func f582e40(a0: int) -> int:
	return _deferred(5779008, [_deferred_bytes(a0, 20)], 0)


func f582e60(a0: int) -> int:
	return _deferred(5779040, [_deferred_bytes(a0, 20)], 0)


func f582ea0(a0: int) -> int:
	return _deferred(5779104, [_deferred_bytes(a0, 20)], 0)


func f582ed0(a0: int, a1: int, a2: int) -> int:
	return _deferred(5779152, [_deferred_bytes(a0, 20), a1, a2], 0)


func f582f20(a0: int, a1: int, a2: int) -> int:
	return _deferred(5779232, [_deferred_bytes(a0, 20), a1, a2], 0)


func f582fa0(a0: int, a1: int, a2: int) -> int:
	return _deferred(5779360, [_deferred_bytes(a0, 20), a1, a2], 0)


func f583050(a0: int) -> int:
	return _deferred(5779536, [_deferred_bytes(a0, 20)], 0)


func f5830b0(a0: int) -> int:
	return _deferred(5779632, [_deferred_bytes(a0, 20)], 0)


func f583120() -> int:
	return _deferred(5779744, [], 0)


func f583150(a0: int) -> int:
	return _deferred(5779792, [_deferred_bytes(a0, 20)], 0)


func f583180(a0: int, a1: int, a2: int) -> int:
	return _deferred(5779840, [_deferred_bytes(a0, 20), a1, a2], 0)


func f5831f0(a0: int) -> int:
	return _deferred(5779952, [_deferred_bytes(a0, 20)], 0)


func f583240(a0: int, a1: int, a2: int) -> int:
	return _deferred(5780032, [_deferred_bytes(a0, 20), a1, a2], 0)


func f583340(a0: int, a1: int, a2: int) -> int:
	return _deferred(5780288, [_deferred_bytes(a0, 20), a1, a2], 0)


func f583370(a0: int, a1: int, a2: int) -> int:
	return _deferred(5780336, [_deferred_bytes(a0, 20), a1, a2], 0)


func f5833d0(a0: int, a1: int, a2: int) -> int:
	return _deferred(5780432, [_deferred_bytes(a0, 20), a1, a2], 0)


func f583400(a0: int) -> int:
	return _deferred(5780480, [_deferred_bytes(a0, 20)], 0)


func f5835f0(a0: int) -> int:
	return _deferred(5780976, [_deferred_bytes(a0, 20)], 0)


func f583be0(a0: int) -> int:
	return _deferred(5782496, [_deferred_bytes(a0, 20)], 0)


func f583d20(a0: int) -> int:
	return _deferred(5782816, [_deferred_bytes(a0, 20)], 0)


func f583f30() -> int:
	return _deferred(5783344, [], 0)


func f583f40(a0: int) -> int:
	return _deferred(5783360, [_deferred_bytes(a0, 20)], 0)


func f584040(a0: int) -> int:
	return _deferred(5783616, [_deferred_bytes(a0, 20)], 0)


func f584160(a0: int) -> int:
	return _deferred(5783904, [_deferred_bytes(a0, 20)], 0)


func f584270(a0: int) -> int:
	return _deferred(5784176, [_deferred_bytes(a0, 20)], 0)


func f5842e0(a0: int) -> int:
	return _deferred(5784288, [_deferred_bytes(a0, 20)], 0)


func f584360(a0: int) -> int:
	return _deferred(5784416, [_deferred_bytes(a0, 20)], 0)


func f584390(a0: int) -> int:
	return _deferred(5784464, [_deferred_bytes(a0, 20)], 0)


func f584440(a0: int) -> int:
	return _deferred(5784640, [_deferred_bytes(a0, 20)], 0)


func f5844a0(a0: int) -> int:
	return _deferred(5784736, [_deferred_bytes(a0, 20)], 0)


func f5844c0(a0: int) -> int:
	return _deferred(5784768, [_deferred_bytes(a0, 20)], 0)


func f584500(a0: int) -> int:
	return _deferred(5784832, [_deferred_bytes(a0, 20)], 0)


func f584610(a0: int, a1: int) -> int:
	return _deferred(5785104, [_deferred_bytes(a0, 20), a1], 0)


func f584660(a0: int, a1: int) -> int:
	return _deferred(5785184, [_deferred_bytes(a0, 20), a1], 0)


func f5846b0(a0: int, a1: int) -> int:
	return _deferred(5785264, [_deferred_bytes(a0, 20), a1], 0)


func f584930(a0: int) -> int:
	return _deferred(5785904, [_deferred_bytes(a0, 20)], 0)


func f5849d0(a0: int) -> int:
	return _deferred(5786064, [_deferred_bytes(a0, 20)], 0)


func f584a90(a0: int) -> int:
	return _deferred(5786256, [_deferred_bytes(a0, 20)], 0)


func f584c80(a0: int) -> int:
	return _deferred(5786752, [_deferred_bytes(a0, 20)], 0)


func f584cb0(a0: int) -> int:
	return _deferred(5786800, [_deferred_bytes(a0, 20)], 0)


func f584d00(a0: int) -> int:
	return _deferred(5786880, [_deferred_bytes(a0, 20)], 0)


func f584de0(a0: int) -> int:
	return _deferred(5787104, [_deferred_bytes(a0, 20)], 0)


func f584e60(a0: int) -> int:
	return _deferred(5787232, [_deferred_bytes(a0, 20)], 0)


func f585130(a0: int) -> int:
	return _deferred(5787952, [_deferred_bytes(a0, 20)], 0)


func f585170(a0: int) -> int:
	return _deferred(5788016, [_deferred_bytes(a0, 20)], 0)


func f585200(a0: int) -> int:
	return _deferred(5788160, [_deferred_bytes(a0, 20)], 0)


func f5852a0(a0: int) -> int:
	return _deferred(5788320, [_deferred_bytes(a0, 20)], 0)


func f585310(a0: int) -> int:
	return _deferred(5788432, [_deferred_bytes(a0, 20)], 0)


func f585350(a0: int) -> int:
	return _deferred(5788496, [_deferred_bytes(a0, 20)], 0)


func f5853b0(a0: int) -> int:
	return _deferred(5788592, [_deferred_bytes(a0, 20)], 0)


func f585420(a0: int) -> int:
	return _deferred(5788704, [_deferred_bytes(a0, 20)], 0)


func f585540(a0: int) -> int:
	return _deferred(5788992, [_deferred_bytes(a0, 20)], 0)


func f585640(a0: int) -> int:
	return _deferred(5789248, [_deferred_bytes(a0, 20)], 0)


func f585730(a0: int) -> int:
	return _deferred(5789488, [_deferred_bytes(a0, 20)], 0)


func f585970(a0: int) -> int:
	return _deferred(5790064, [_deferred_bytes(a0, 20)], 0)


func f5859c0(a0: int) -> int:
	return _deferred(5790144, [_deferred_bytes(a0, 20)], 0)


func f5859e0(a0: int) -> int:
	return _deferred(5790176, [_deferred_bytes(a0, 20)], 0)


func f585ae0(a0: int) -> int:
	return _deferred(5790432, [_deferred_bytes(a0, 20)], 0)


func f585b10(a0: int) -> int:
	return _deferred(5790480, [_deferred_bytes(a0, 20)], 0)


func f585bf0(a0: int) -> int:
	return _deferred(5790704, [_deferred_bytes(a0, 20)], 0)


func f585c80(a0: int) -> int:
	return _deferred(5790848, [_deferred_bytes(a0, 20)], 0)


func f585d30(a0: int) -> int:
	return _deferred(5791024, [_deferred_bytes(a0, 20)], 0)


func f585d50(a0: int) -> int:
	return _deferred(5791056, [_deferred_bytes(a0, 20)], 0)


func f585dc0(a0: int) -> int:
	return _deferred(5791168, [_deferred_bytes(a0, 20)], 0)


func f585e40(a0: int) -> int:
	return _deferred(5791296, [_deferred_bytes(a0, 20)], 0)


func f585e70(a0: int) -> int:
	return _deferred(5791344, [_deferred_bytes(a0, 20)], 0)


func f585f50(a0: int) -> int:
	return _deferred(5791568, [_deferred_bytes(a0, 20)], 0)


func f586040(a0: int) -> int:
	return _deferred(5791808, [_deferred_bytes(a0, 20)], 0)


func f5860e0(a0: int) -> int:
	return _deferred(5791968, [_deferred_bytes(a0, 20)], 0)


func f5861f0(a0: int) -> int:
	return _deferred(5792240, [_deferred_bytes(a0, 20)], 0)


func f586260(a0: int) -> int:
	return _deferred(5792352, [_deferred_bytes(a0, 20)], 0)


func f586290(a0: int) -> int:
	return _deferred(5792400, [_deferred_bytes(a0, 20)], 0)


func f586330(a0: int) -> int:
	return _deferred(5792560, [_deferred_bytes(a0, 20)], 0)


func f586500(a0: int, a1: int) -> int:
	return _deferred(5793024, [_deferred_bytes(a0, 20), a1], 0)


func f586540(a0: int) -> int:
	return _deferred(5793088, [_deferred_bytes(a0, 20)], 0)


func f5865c0(a0: int) -> int:
	return _deferred(5793216, [_deferred_bytes(a0, 20)], 0)


func f586850(a0: int) -> int:
	return _deferred(5793872, [_deferred_bytes(a0, 20)], 0)


func f5868a0(a0: int) -> int:
	return _deferred(5793952, [_deferred_bytes(a0, 20)], 0)


func f586b10(a0: int) -> int:
	return _deferred(5794576, [_deferred_bytes(a0, 20)], 0)


func f586b30(a0: int, a1: int) -> int:
	return _deferred(5794608, [_deferred_bytes(a0, 20), a1], 0)


func f586ef0(a0: int) -> int:
	return _deferred(5795568, [_deferred_bytes(a0, 20)], 0)


func f586fb0(a0: int) -> int:
	return _deferred(5795760, [_deferred_bytes(a0, 20)], 0)


func f5870c0(a0: int) -> int:
	return _deferred(5796032, [_deferred_bytes(a0, 20)], 0)


func f5871a0(a0: int) -> int:
	return _deferred(5796256, [_deferred_bytes(a0, 20)], 0)


func f5872b0(a0: int) -> int:
	return _deferred(5796528, [_deferred_bytes(a0, 20)], 0)


func f5875a0(a0: int) -> int:
	return _deferred(5797280, [_deferred_bytes(a0, 20)], 0)


func f5877e0(a0: int) -> int:
	return _deferred(5797856, [_deferred_bytes(a0, 20)], 0)


func f587950(a0: int) -> int:
	return _deferred(5798224, [_deferred_bytes(a0, 20)], 0)


func f587a90(a0: int, a1: int) -> int:
	return _deferred(5798544, [_deferred_bytes(a0, 20), a1], 0)


func f587e80(a0: int) -> int:
	return _deferred(5799552, [_deferred_bytes(a0, 20)], 0)


func f587f90(a0: int) -> int:
	return _deferred(5799824, [_deferred_bytes(a0, 20)], 0)


func f5881d0(a0: int) -> int:
	return _deferred(5800400, [_deferred_bytes(a0, 20)], 0)


func f588260(a0: int) -> int:
	return _deferred(5800544, [_deferred_bytes(a0, 20)], 0)


func f588380(a0: int) -> int:
	return _deferred(5800832, [_deferred_bytes(a0, 20)], 0)


func f5883c0(a0: int) -> int:
	return _deferred(5800896, [_deferred_bytes(a0, 20)], 0)


func f5885a0(a0: int) -> int:
	return _deferred(5801376, [_deferred_bytes(a0, 20)], 0)


func f588640(a0: int) -> int:
	return _deferred(5801536, [_deferred_bytes(a0, 20)], 0)


func f5886c0(a0: int, a1: int) -> int:
	return _deferred(5801664, [_deferred_bytes(a0, 20), a1], 0)


func f5887c0(a0: int) -> int:
	return _deferred(5801920, [_deferred_bytes(a0, 20)], 0)


func f588830(a0: int) -> int:
	return _deferred(5802032, [_deferred_bytes(a0, 20)], 0)


func f5889a0(a0: int) -> int:
	return _deferred(5802400, [_deferred_bytes(a0, 20)], 0)


func f588ae0(a0: int) -> int:
	return _deferred(5802720, [_deferred_bytes(a0, 20)], 0)


func f588b70(a0: int, a1: int) -> int:
	return _deferred(5802864, [_deferred_bytes(a0, 20), a1], 0)


func f588d30(a0: int) -> int:
	return _deferred(5803312, [_deferred_bytes(a0, 20)], 0)


func f588d90(a0: int, a1: int) -> int:
	return _deferred(5803408, [_deferred_bytes(a0, 20), a1], 0)


func f589030(a0: int, a1: int) -> int:
	return _deferred(5804080, [_deferred_bytes(a0, 20), a1], 0)


func f589160(a0: int) -> int:
	return _deferred(5804384, [_deferred_bytes(a0, 20)], 0)


func f589200(a0: int) -> int:
	return _deferred(5804544, [_deferred_bytes(a0, 20)], 0)


func f5892d0(a0: int) -> int:
	return _deferred(5804752, [_deferred_bytes(a0, 20)], 0)


func f589400(a0: int) -> int:
	return _deferred(5805056, [_deferred_bytes(a0, 20)], 0)


func f589480(a0: int) -> int:
	return _deferred(5805184, [_deferred_bytes(a0, 20)], 0)


func f589610(a0: int) -> int:
	return _deferred(5805584, [_deferred_bytes(a0, 20)], 0)


func f5897b0(a0: int) -> int:
	return _deferred(5806000, [_deferred_bytes(a0, 20)], 0)


func f5897e0(a0: int) -> int:
	return _deferred(5806048, [_deferred_bytes(a0, 20)], 0)


func f589830(a0: int) -> int:
	return _deferred(5806128, [_deferred_bytes(a0, 20)], 0)


func f589860(a0: int) -> int:
	return _deferred(5806176, [_deferred_bytes(a0, 20)], 0)


func f589920(a0: int) -> int:
	return _deferred(5806368, [_deferred_bytes(a0, 20)], 0)


func f589970(a0: int) -> int:
	return _deferred(5806448, [_deferred_bytes(a0, 20)], 0)


func f5899a0(a0: int) -> int:
	return _deferred(5806496, [_deferred_bytes(a0, 20)], 0)


func f589a90(a0: int) -> int:
	return _deferred(5806736, [_deferred_bytes(a0, 20)], 0)


func f589b10(a0: int) -> int:
	return _deferred(5806864, [_deferred_bytes(a0, 20)], 0)


func f589b70(a0: int) -> int:
	return _deferred(5806960, [_deferred_bytes(a0, 20)], 0)


func f589c00(a0: int, a1: int) -> int:
	return _deferred(5807104, [_deferred_bytes(a0, 20), a1], 0)


func f589c70(a0: int, a1: int) -> int:
	return _deferred(5807216, [_deferred_bytes(a0, 20), a1], 0)


func f589db0(a0: int) -> int:
	return _deferred(5807536, [_deferred_bytes(a0, 20)], 0)


func f589e60(a0: int) -> int:
	return _deferred(5807712, [_deferred_bytes(a0, 20)], 0)


func f589eb0(a0: int, a1: int) -> int:
	return _deferred(5807792, [_deferred_bytes(a0, 20), a1], 0)


func f58a140(a0: int) -> int:
	return _deferred(5808448, [_deferred_bytes(a0, 20)], 0)


func f58a170(a0: int) -> int:
	return _deferred(5808496, [_deferred_bytes(a0, 20)], 0)


func f58a200(a0: int) -> int:
	return _deferred(5808640, [_deferred_bytes(a0, 20)], 0)


func f58a250(a0: int) -> int:
	return _deferred(5808720, [_deferred_bytes(a0, 20)], 0)


func f58a2c0(a0: int) -> int:
	return _deferred(5808832, [_deferred_bytes(a0, 20)], 0)


func f58a4a0(a0: int) -> int:
	return _deferred(5809312, [_deferred_bytes(a0, 20)], 0)


func f58a660(a0: int) -> int:
	return _deferred(5809760, [_deferred_bytes(a0, 20)], 0)


func f58a690(a0: int) -> int:
	return _deferred(5809808, [_deferred_bytes(a0, 20)], 0)


func f58a880(a0: int) -> int:
	return _deferred(5810304, [_deferred_bytes(a0, 20)], 0)


func f58ac10(a0: int) -> int:
	return _deferred(5811216, [_deferred_bytes(a0, 20)], 0)


func f58add0(a0: int) -> int:
	return _deferred(5811664, [_deferred_bytes(a0, 20)], 0)


func f58afe0(a0: int) -> int:
	return _deferred(5812192, [_deferred_bytes(a0, 20)], 0)


func f58b040(a0: int) -> int:
	return _deferred(5812288, [_deferred_bytes(a0, 20)], 0)


func f58b3d0(a0: int, a1: int) -> int:
	return _deferred(5813200, [_deferred_bytes(a0, 20), a1], 0)


func f58b400(a0: int) -> int:
	return _deferred(5813248, [_deferred_bytes(a0, 20)], 0)


func f58b5e0(a0: int) -> int:
	return _deferred(5813728, [_deferred_bytes(a0, 20)], 0)


func f58b810(a0: int) -> int:
	return _deferred(5814288, [_deferred_bytes(a0, 20)], 0)


func f58b930(a0: int) -> int:
	return _deferred(5814576, [_deferred_bytes(a0, 20)], 0)


func f58b9a0(a0: int) -> int:
	return _deferred(5814688, [_deferred_bytes(a0, 20)], 0)


func f58ba80(a0: int) -> int:
	return _deferred(5814912, [_deferred_bytes(a0, 20)], 0)


func f58bb10(a0: int) -> int:
	return _deferred(5815056, [_deferred_bytes(a0, 20)], 0)


func f58bf40(a0: int) -> int:
	return _deferred(5816128, [_deferred_bytes(a0, 20)], 0)


func f58c080(a0: int) -> int:
	return _deferred(5816448, [_deferred_bytes(a0, 20)], 0)


func f58c2e0(a0: int) -> int:
	return _deferred(5817056, [_deferred_bytes(a0, 20)], 0)


func f58c430(a0: int) -> int:
	return _deferred(5817392, [_deferred_bytes(a0, 20)], 0)


func f58c490(a0: int) -> int:
	return _deferred(5817488, [_deferred_bytes(a0, 20)], 0)


func f58c890(a0: int) -> int:
	return _deferred(5818512, [_deferred_bytes(a0, 20)], 0)


func f58c950(a0: int) -> int:
	return _deferred(5818704, [_deferred_bytes(a0, 20)], 0)


func f58ca70(a0: int) -> int:
	return _deferred(5818992, [_deferred_bytes(a0, 20)], 0)


func f58cb70(a0: int) -> int:
	return _deferred(5819248, [_deferred_bytes(a0, 20)], 0)


func f58cc00(a0: int) -> int:
	return _deferred(5819392, [_deferred_bytes(a0, 20)], 0)


func f58cca0(a0: int) -> int:
	return _deferred(5819552, [_deferred_bytes(a0, 20)], 0)


func f58cdf0(a0: int) -> int:
	return _deferred(5819888, [_deferred_bytes(a0, 20)], 0)


func f58ceb0(a0: int) -> int:
	return _deferred(5820080, [_deferred_bytes(a0, 20)], 0)


func f58cf50(a0: int) -> int:
	return _deferred(5820240, [_deferred_bytes(a0, 20)], 0)


func f58cfa0(a0: int) -> int:
	return _deferred(5820320, [_deferred_bytes(a0, 20)], 0)


func f58cfd0(a0: int) -> int:
	return _deferred(5820368, [_deferred_bytes(a0, 20)], 0)


func f58d220(a0: int, a1: int) -> int:
	return _deferred(5820960, [_deferred_bytes(a0, 20), a1], 0)


func f58d380(a0: int) -> int:
	return _deferred(5821312, [_deferred_bytes(a0, 20)], 0)


func f58d480(a0: int, a1: int) -> int:
	return _deferred(5821568, [_deferred_bytes(a0, 20), a1], 0)


func f58d590(a0: int) -> int:
	return _deferred(5821840, [_deferred_bytes(a0, 20)], 0)


func f58d5e0(a0: int) -> int:
	return _deferred(5821920, [_deferred_bytes(a0, 20)], 0)


func f58d660(a0: int) -> int:
	return _deferred(5822048, [_deferred_bytes(a0, 20)], 0)


func f58d860(a0: int) -> int:
	return _deferred(5822560, [_deferred_bytes(a0, 20)], 0)


func f58d930(a0: int) -> int:
	return _deferred(5822768, [_deferred_bytes(a0, 20)], 0)


func f58d970(a0: int) -> int:
	return _deferred(5822832, [_deferred_bytes(a0, 20)], 0)


func f58da00(a0: int) -> int:
	return _deferred(5822976, [_deferred_bytes(a0, 20)], 0)


func f58da80(a0: int) -> int:
	return _deferred(5823104, [_deferred_bytes(a0, 20)], 0)


func f58dbd0(a0: int) -> int:
	return _deferred(5823440, [_deferred_bytes(a0, 20)], 0)


func f58dcc0(a0: int) -> int:
	return _deferred(5823680, [_deferred_bytes(a0, 20)], 0)


func f58de30(a0: int) -> int:
	return _deferred(5824048, [_deferred_bytes(a0, 20)], 0)


func f58dec0(a0: int) -> int:
	return _deferred(5824192, [_deferred_bytes(a0, 20)], 0)


func f58dfe0(a0: int) -> int:
	return _deferred(5824480, [_deferred_bytes(a0, 20)], 0)


func f58e160(a0: int) -> int:
	return _deferred(5824864, [_deferred_bytes(a0, 20)], 0)


func f58e1f0(a0: int) -> int:
	return _deferred(5825008, [_deferred_bytes(a0, 20)], 0)


func f58e2f0(a0: int) -> int:
	return _deferred(5825264, [_deferred_bytes(a0, 20)], 0)


func f58e3a0(a0: int) -> int:
	return _deferred(5825440, [_deferred_bytes(a0, 20)], 0)


func f58e4e0(a0: int, a1: int) -> int:
	return _deferred(5825760, [_deferred_bytes(a0, 20), a1], 0)


func f58e580(a0: int) -> int:
	return _deferred(5825920, [_deferred_bytes(a0, 20)], 0)


func f58e670(a0: int) -> int:
	return _deferred(5826160, [_deferred_bytes(a0, 20)], 0)


func f58e790(a0: int) -> int:
	return _deferred(5826448, [_deferred_bytes(a0, 20)], 0)


func f58e830(a0: int, a1: int) -> int:
	return _deferred(5826608, [_deferred_bytes(a0, 20), a1], 0)


func f58e850(a0: int) -> int:
	return _deferred(5826640, [_deferred_bytes(a0, 20)], 0)


func f58e950(a0: int) -> int:
	return _deferred(5826896, [_deferred_bytes(a0, 20)], 0)


func f58ea30(a0: int) -> int:
	return _deferred(5827120, [_deferred_bytes(a0, 20)], 0)


func f58eae0(a0: int) -> int:
	return _deferred(5827296, [_deferred_bytes(a0, 20)], 0)


func f58ecd0(a0: int) -> int:
	return _deferred(5827792, [_deferred_bytes(a0, 20)], 0)


func f58ed20(a0: int) -> int:
	return _deferred(5827872, [_deferred_bytes(a0, 20)], 0)


func f58ee30(a0: int) -> int:
	return _deferred(5828144, [_deferred_bytes(a0, 20)], 0)


func f58ee90(a0: int) -> int:
	return _deferred(5828240, [_deferred_bytes(a0, 20)], 0)


func f58eee0(a0: int) -> int:
	return _deferred(5828320, [_deferred_bytes(a0, 20)], 0)


func f58ef90(a0: int) -> int:
	return _deferred(5828496, [_deferred_bytes(a0, 20)], 0)


func f58f140(a0: int, a1: int) -> int:
	return _deferred(5828928, [_deferred_bytes(a0, 20), a1], 0)


func f58f1a0(a0: int) -> int:
	return _deferred(5829024, [_deferred_bytes(a0, 20)], 0)


func f58f2d0(a0: int) -> int:
	return _deferred(5829328, [_deferred_bytes(a0, 20)], 0)


func f58f3d0(a0: int) -> int:
	return _deferred(5829584, [_deferred_bytes(a0, 20)], 0)


func f58f4b0(a0: int, a1: int) -> int:
	return _deferred(5829808, [_deferred_bytes(a0, 20), a1], 0)


func f58f5d0(a0: int) -> int:
	return _deferred(5830096, [_deferred_bytes(a0, 20)], 0)


func f58f640(a0: int) -> int:
	return _deferred(5830208, [_deferred_bytes(a0, 20)], 0)


func f58f7e0(a0: int) -> int:
	return _deferred(5830624, [_deferred_bytes(a0, 20)], 0)


func f58f830(a0: int) -> int:
	return _deferred(5830704, [_deferred_bytes(a0, 20)], 0)


func f58f940(a0: int) -> int:
	return _deferred(5830976, [_deferred_bytes(a0, 20)], 0)


func f58f9f0(a0: int) -> int:
	return _deferred(5831152, [_deferred_bytes(a0, 20)], 0)


func f58fa90(a0: int, a1: int) -> int:
	return _deferred(5831312, [_deferred_bytes(a0, 20), a1], 0)


func f58ff70(a0: int) -> int:
	return _deferred(5832560, [_deferred_bytes(a0, 20)], 0)


func f590010(a0: int) -> int:
	return _deferred(5832720, [_deferred_bytes(a0, 20)], 0)


func f590080(a0: int) -> int:
	return _deferred(5832832, [_deferred_bytes(a0, 20)], 0)


func f5901a0(a0: int) -> int:
	return _deferred(5833120, [_deferred_bytes(a0, 20)], 0)


func f590410(a0: int) -> int:
	return _deferred(5833744, [_deferred_bytes(a0, 20)], 0)


func f5904b0(a0: int) -> int:
	return _deferred(5833904, [_deferred_bytes(a0, 20)], 0)


func f590640(a0: int) -> int:
	return _deferred(5834304, [_deferred_bytes(a0, 20)], 0)


func f5906b0(a0: int) -> int:
	return _deferred(5834416, [_deferred_bytes(a0, 20)], 0)


func f5907d0(a0: int) -> int:
	return _deferred(5834704, [_deferred_bytes(a0, 20)], 0)


func f590870(a0: int) -> int:
	return _deferred(5834864, [_deferred_bytes(a0, 20)], 0)


func f5909a0(a0: int) -> int:
	return _deferred(5835168, [_deferred_bytes(a0, 20)], 0)


func f590a20(a0: int) -> int:
	return _deferred(5835296, [_deferred_bytes(a0, 20)], 0)


func f590b60(a0: int) -> int:
	return _deferred(5835616, [_deferred_bytes(a0, 20)], 0)


func f590ba0(a0: int, a1: int) -> int:
	return _deferred(5835680, [_deferred_bytes(a0, 20), a1], 0)


func f590d80(a0: int) -> int:
	return _deferred(5836160, [_deferred_bytes(a0, 20)], 0)


func f591040(a0: int) -> int:
	return _deferred(5836864, [_deferred_bytes(a0, 20)], 0)


func f591210(a0: int) -> int:
	return _deferred(5837328, [_deferred_bytes(a0, 20)], 0)


func f5912b0(a0: int) -> int:
	return _deferred(5837488, [_deferred_bytes(a0, 20)], 0)


func f5912f0(a0: int) -> int:
	return _deferred(5837552, [_deferred_bytes(a0, 20)], 0)


func f5914a0(a0: int) -> int:
	return _deferred(5837984, [_deferred_bytes(a0, 20)], 0)


func f5916e0(a0: int, a1: int) -> int:
	return _deferred(5838560, [_deferred_bytes(a0, 20), a1], 0)


func f591760(a0: int, a1: int) -> int:
	return _deferred(5838688, [_deferred_bytes(a0, 20), a1], 0)


func f591890(a0: int) -> int:
	return _deferred(5838992, [_deferred_bytes(a0, 20)], 0)


func f5921c0(a0: int, a1: int) -> int:
	return _deferred(5841344, [_deferred_bytes(a0, 20), a1], 0)


func f593530(a0: int) -> int:
	return _deferred(5846320, [_deferred_bytes(a0, 20)], 0)


func f593740(a0: int, a1: int) -> int:
	return _deferred(5846848, [_deferred_bytes(a0, 20), a1], 0)


func f5938d0(a0: int) -> int:
	return _deferred(5847248, [_deferred_bytes(a0, 20)], 0)


func f593970(a0: int, a1: int) -> int:
	return _deferred(5847408, [_deferred_bytes(a0, 20), a1], 0)


func f593a20(a0: int, a1: int) -> int:
	return _deferred(5847584, [_deferred_bytes(a0, 20), a1], 0)


func f593ba0(a0: int, a1: int) -> int:
	return _deferred(5847968, [_deferred_bytes(a0, 20), a1], 0)


func f593bf0(a0: int) -> int:
	return _deferred(5848048, [_deferred_bytes(a0, 20)], 0)


func f593ca0(a0: int) -> int:
	return _deferred(5848224, [_deferred_bytes(a0, 20)], 0)


func f593cc0(a0: int) -> int:
	return _deferred(5848256, [_deferred_bytes(a0, 20)], 0)


func f593cf0(a0: int) -> int:
	return _deferred(5848304, [_deferred_bytes(a0, 20)], 0)


func f593f80(a0: int, a1: int) -> int:
	return _deferred(5848960, [_deferred_bytes(a0, 20), a1], 0)


func f594200(a0: int) -> int:
	return _deferred(5849600, [_deferred_bytes(a0, 20)], 0)


func f5944d0(a0: int, a1: int) -> int:
	return _deferred(5850320, [_deferred_bytes(a0, 20), a1], 0)


func f594520(a0: int) -> int:
	return _deferred(5850400, [_deferred_bytes(a0, 20)], 0)


func f594780(a0: int, a1: int) -> int:
	return _deferred(5851008, [_deferred_bytes(a0, 20), a1], 0)


func f594810(a0: int, a1: int) -> int:
	return _deferred(5851152, [_deferred_bytes(a0, 20), a1], 0)


func f594860(a0: int, a1: int) -> int:
	return _deferred(5851232, [_deferred_bytes(a0, 20), a1], 0)


func f5948b0(a0: int, a1: int) -> int:
	return _deferred(5851312, [_deferred_bytes(a0, 20), a1], 0)


func f594a10(a0: int, a1: int) -> int:
	return _deferred(5851664, [_deferred_bytes(a0, 20), a1], 0)


func f594b70(a0: int, a1: int) -> int:
	return _deferred(5852016, [_deferred_bytes(a0, 20), a1], 0)


func f594bb0(a0: int, a1: int) -> int:
	return _deferred(5852080, [_deferred_bytes(a0, 20), a1], 0)


func f594c00(a0: int) -> int:
	return _deferred(5852160, [_deferred_bytes(a0, 20)], 0)


func f594f00(a0: int) -> int:
	return _deferred(5852928, [_deferred_bytes(a0, 20)], 0)


func f5952c0(a0: int, a1: int) -> int:
	return _deferred(5853888, [_deferred_bytes(a0, 20), a1], 0)


func f595310(a0: int, a1: int) -> int:
	return _deferred(5853968, [_deferred_bytes(a0, 20), a1], 0)


func f595360(a0: int, a1: int) -> int:
	return _deferred(5854048, [_deferred_bytes(a0, 20), a1], 0)


func f595530(a0: int, a1: int) -> int:
	return _deferred(5854512, [_deferred_bytes(a0, 20), a1], 0)


func f595780(a0: int, a1: int) -> int:
	return _deferred(5855104, [_deferred_bytes(a0, 20), a1], 0)


func f595a90(a0: int, a1: int) -> int:
	return _deferred(5855888, [_deferred_bytes(a0, 20), a1], 0)


func f595ac0(a0: int) -> int:
	return _deferred(5855936, [_deferred_bytes(a0, 20)], 0)


func f595ce0(a0: int) -> int:
	return _deferred(5856480, [_deferred_bytes(a0, 20)], 0)


func f595d60(a0: int) -> int:
	return _deferred(5856608, [_deferred_bytes(a0, 20)], 0)


func f595f20(a0: int) -> int:
	return _deferred(5857056, [_deferred_bytes(a0, 20)], 0)


func f5961c0(a0: int) -> int:
	return _deferred(5857728, [_deferred_bytes(a0, 20)], 0)


func f5963e0(a0: int, a1: int) -> int:
	return _deferred(5858272, [_deferred_bytes(a0, 20), a1], 0)


func f5965e0(a0: int) -> int:
	return _deferred(5858784, [_deferred_bytes(a0, 20)], 0)


func f596910(a0: int) -> int:
	return _deferred(5859600, [_deferred_bytes(a0, 20)], 0)


func f596ba0(a0: int, a1: int) -> int:
	return _deferred(5860256, [_deferred_bytes(a0, 20), a1], 0)


func f596be0(a0: int) -> int:
	return _deferred(5860320, [_deferred_bytes(a0, 20)], 0)


func f596d70(a0: int) -> int:
	return _deferred(5860720, [_deferred_bytes(a0, 20)], 0)


func f597030(a0: int) -> int:
	return _deferred(5861424, [_deferred_bytes(a0, 20)], 0)


func f5971a0(a0: int, a1: int) -> int:
	return _deferred(5861792, [_deferred_bytes(a0, 20), a1], 0)


func f597270(a0: int, a1: int) -> int:
	return _deferred(5862000, [_deferred_bytes(a0, 20), a1], 0)


func f5974d0(a0: int, a1: int) -> int:
	return _deferred(5862608, [_deferred_bytes(a0, 20), a1], 0)


func f597520(a0: int, a1: int) -> int:
	return _deferred(5862688, [_deferred_bytes(a0, 20), a1], 0)


func f597570(a0: int, a1: int) -> int:
	return _deferred(5862768, [_deferred_bytes(a0, 20), a1], 0)


func f599850(a0: int) -> int:
	return _deferred(5871696, [_deferred_bytes(a0, 20)], 0)


func f5999d0(a0: int) -> int:
	return _deferred(5872080, [_deferred_bytes(a0, 20)], 0)


func f599e30(a0: int, a1: int, a2: int) -> int:
	return _deferred(5873200, [a0, (a1 & 65535), a2], 0)


func f5bd2d0() -> int:
	return _deferred(6017744, [], 0)


func f5bde30(a0: int, a1: int) -> int:
	return _frontier(6020656, ["*", a1], 0)


func f5bde70(a0: int, a1: int) -> int:
	return _frontier(6020720, ["*", a1], 0)


func f5bdec0(a0: int, a1: int) -> int:
	return _frontier(6020800, ["*", a1], 0)


func f5bdf20(a0: int, a1: int) -> int:
	return _frontier(6020896, ["*", a1], 0)


func f5bdf40(a0: int, a1: int, a2: int) -> int:
	return _frontier(6020928, ["*", a1, a2], 0)


func f5bdfc0(a0: int, a1: int, a2: int) -> int:
	return _frontier(6021056, ["*", "*", a2], 0)


func f5bee70() -> int:
	return _frontier(6024816, [], 0)


func f5bee80(a0: int, a1: int, a2: int) -> int:
	return _frontier(6024832, [a0, a1, a2], 0)


func f5beeb0() -> int:
	return _frontier(6024880, [], 0)


func f5beed0() -> int:
	return _frontier(6024912, [], 0)


func f5bf180() -> int:
	return _frontier(6025600, [], 0)


func f5bf1a0() -> int:
	return _frontier(6025632, [], 0)


func f5bf230(a0: int, a1: int, a2: int) -> int:
	return _frontier(6025776, [a0, a1, a2], 0)


func f5bf490(a0: int) -> int:
	return _frontier(6026384, [a0], 0)


func f5bf4b0() -> int:
	return _frontier(6026416, [], 0)


func f5bf590(a0: int, a1: int) -> int:
	_frontier_empty_text(a0, a1)
	return _frontier(6026640, [a0, a1], a0)


func f5bf800(a0: int) -> int:
	return _frontier(6027264, ["*"], 0)


func f5bf9a0(a0: int, a1: int) -> int:
	return _frontier(6027680, [a0, a1], 0)


func f5bf9c0() -> int:
	return _frontier(6027712, [], 0)


func f5bfcf0(this_: int, a0: int, a1: int, a2: int, a3: int) -> int:
	return _frontier(6028528, [this_, a0, a1, a2, a3], 0)


func f5c03d0(a0: int, a1: int) -> int:
	return _frontier(6030288, [a0, a1], 0)
