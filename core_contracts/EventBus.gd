extends Node



signal pack_assembly_started(total_bytes: int)
signal pack_assembly_progress(bytes_written: int, total_bytes: int, progress: float)
signal pack_assembly_completed(pack_path: String, receipt: Dictionary)
signal pack_assembly_failed(reason: String)

signal locale_initialized(locale_code: String, source: String)
signal safe_area_updated(safe_rect: Rect2i)

signal game_selected(game_id: String)
signal duel_started(game_id: String, mode: int)
signal duel_ended(game_id: String, winner: int)

signal audio_cue_requested(cue_id: String, context: Dictionary)

signal transport_state_changed(state_name: String, metadata: Dictionary)
signal transport_packet_received(kind: int, payload: PackedByteArray)


func emit_pack_started(total_bytes: int) -> void :
	pack_assembly_started.emit(total_bytes)


func emit_pack_progress(bytes_written: int, total_bytes: int) -> void :
	var ratio: = 0.0 if total_bytes <= 0 else clampf(float(bytes_written) / float(total_bytes), 0.0, 1.0)
	pack_assembly_progress.emit(bytes_written, total_bytes, ratio)


func emit_pack_completed(pack_path: String, receipt: Dictionary) -> void :
	pack_assembly_completed.emit(pack_path, receipt)


func emit_pack_failed(reason: String) -> void :
	pack_assembly_failed.emit(reason)


func emit_locale_initialized(locale_code: String, source: String) -> void :
	locale_initialized.emit(locale_code, source)


func emit_safe_area_updated(safe_rect: Rect2i) -> void :
	safe_area_updated.emit(safe_rect)


func emit_audio_cue(cue_id: String, context: = {}) -> void :
	audio_cue_requested.emit(cue_id, context)
