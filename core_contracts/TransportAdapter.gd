extends Node



enum Mode{
	OFFLINE_SINGLE, 
	LOCAL_LAN, 
	ONLINE_CUSTOM, 
}

var current_mode: Mode = Mode.LOCAL_LAN
var _online_provider: Object = null


func set_mode(mode: Mode) -> void :
	current_mode = mode
	var bus: = get_node_or_null("/root/EventBus")
	if bus != null:
		bus.transport_state_changed.emit(_mode_name(mode), {})


func get_mode() -> Mode:
	return current_mode


func register_online_provider(provider: Object) -> void :
	_online_provider = provider
	if provider != null:
		set_mode(Mode.ONLINE_CUSTOM)


func clear_online_provider() -> void :
	_online_provider = null
	set_mode(Mode.LOCAL_LAN)


func has_online_provider() -> bool:
	return _online_provider != null and is_instance_valid(_online_provider)


func is_session_active() -> bool:
	if current_mode == Mode.OFFLINE_SINGLE:
		return false
	if current_mode == Mode.ONLINE_CUSTOM and has_online_provider():
		return bool(_online_provider.call("is_session_active"))
	var lan: = get_node_or_null("/root/Lan")
	return lan != null and bool(lan.call("active"))


func is_host() -> bool:
	if current_mode == Mode.ONLINE_CUSTOM and has_online_provider():
		return bool(_online_provider.call("is_host"))
	var lan: = get_node_or_null("/root/Lan")
	return lan != null and bool(lan.get("is_host"))


func players_count() -> int:
	if current_mode == Mode.OFFLINE_SINGLE:
		return 1
	if current_mode == Mode.ONLINE_CUSTOM and has_online_provider():
		return int(_online_provider.call("players_count"))
	var lan: = get_node_or_null("/root/Lan")
	return int(lan.call("players")) if lan != null else 0


func send_packet(packet: PackedByteArray) -> bool:
	if current_mode == Mode.OFFLINE_SINGLE:
		return false
	if current_mode == Mode.ONLINE_CUSTOM and has_online_provider():
		return bool(_online_provider.call("send_packet", packet))
	var lan: = get_node_or_null("/root/Lan")
	return lan != null and bool(lan.call("send", packet))


func receive_packet() -> PackedByteArray:
	if current_mode == Mode.OFFLINE_SINGLE:
		return PackedByteArray()
	if current_mode == Mode.ONLINE_CUSTOM and has_online_provider():
		var data: Variant = _online_provider.call("receive_packet")
		return data if data is PackedByteArray else PackedByteArray()
	var lan: = get_node_or_null("/root/Lan")
	if lan == null:
		return PackedByteArray()
	var pkt: PackedByteArray = lan.call("receive")
	if pkt.size() >= 2:
		var bus: = get_node_or_null("/root/EventBus")
		if bus != null:
			bus.transport_packet_received.emit(pkt.decode_u16(0), pkt)
	return pkt


func close_session() -> void :
	if current_mode == Mode.ONLINE_CUSTOM and has_online_provider():
		_online_provider.call("close_session")
		return
	var lan: = get_node_or_null("/root/Lan")
	if lan != null:
		lan.call("close")


func _mode_name(mode: Mode) -> String:
	match mode:
		Mode.OFFLINE_SINGLE:
			return "offline_single"
		Mode.LOCAL_LAN:
			return "local_lan"
		Mode.ONLINE_CUSTOM:
			return "online_custom"
	return "unknown"
