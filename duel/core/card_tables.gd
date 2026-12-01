class_name CardTables
extends RefCounted











const MAX_INDEX: = 1115

var ids: = PackedInt32Array()
var int_ids: = PackedInt32Array()
var props: = PackedInt64Array()
var packs: = PackedInt32Array()


func load_from(data_dir: String) -> bool:
	var bin_dir: = data_dir.path_join("common/bin")
	var id_bytes: = FileAccess.get_file_as_bytes(bin_dir.path_join("card_id.bin"))
	var int_bytes: = FileAccess.get_file_as_bytes(bin_dir.path_join("card_intid.bin"))
	var prop_bytes: = FileAccess.get_file_as_bytes(bin_dir.path_join("card_prop.bin"))
	var pack_bytes: = FileAccess.get_file_as_bytes(bin_dir.path_join("card_pack.bin"))
	if id_bytes.is_empty() or int_bytes.is_empty() or prop_bytes.is_empty() or pack_bytes.is_empty():
		return false
	ids.resize(id_bytes.size() / 2)
	for i in ids.size():
		ids[i] = id_bytes.decode_u16(i * 2)
	int_ids.resize(int_bytes.size() / 2)
	for i in int_ids.size():
		int_ids[i] = int_bytes.decode_u16(i * 2)
	props.resize(prop_bytes.size() / 4)
	for i in props.size():
		props[i] = prop_bytes.decode_u32(i * 4)
	packs.resize(pack_bytes.size() / 2)
	for i in packs.size():
		packs[i] = pack_bytes.decode_u16(i * 2)
	return true



func id_of(index: int) -> int:
	index &= 65535
	if index > MAX_INDEX or index >= ids.size():
		return 65535
	return ids[index]



func index_of(card_id: int) -> int:
	card_id &= 65535
	if card_id > 3999:
		return 0
	return int_ids[card_id % 2000] + (1 if card_id > 1999 else 0)



func prop(index: int) -> int:
	index &= 2047
	return props[index] if index < props.size() else 0



func type_of(index: int) -> int:
	return (prop(index) >> 20) & 31
