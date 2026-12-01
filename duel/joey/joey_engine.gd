class_name JoeyEngine
extends JoeyPortZS





static func create(data_dir: String) -> JoeyEngine:
	var tables: = CardTables.new()
	if not tables.load_from(data_dir):
		return null
	var engine: = JoeyEngine.new(tables)
	if not engine.load_data(data_dir):
		return null
	return engine





func start_network(decks: Array[Dictionary], opts: int, rand_seed: int, transport: Object) -> void :
	assert (decks.size() == 2 and transport != null)
	network_transport = transport
	f5bdb20()
	var local: = int(bool(transport.get("is_host")))
	var first: = (opts & 1) ^ local
	m.set_u32(GAME_KIND, 3)
	m.set_u32(6238856, local)
	m.set_u32(6238860, first)
	m.set_u32(6238864, rand_seed)
	for relative in 2:
		var address: = 10833504 + relative * 226
		m.clear(address, 226)
		for row in [["main", 0, 220, 80], ["side", 160, 222, 15], ["fusion", 190, 224, 15]]:
			var ids: Variant = decks[relative].get(row[0], [])
			assert (ids.size() <= int(row[3]))
			for i in ids.size():
				m.set_u16(address + int(row[1]) + i * 2, f402460(int(ids[i])))
			m.set_u16(address + int(row[2]), ids.size())
	f5bfeb0(local, first, rand_seed)
