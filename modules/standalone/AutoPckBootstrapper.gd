extends Control




const STREAM_BUFFER_BYTES: = 4 * 1024 * 1024
const EMBEDDED_MANIFEST_PATH: = "res://embedded_pack/embedded_manifest.json"
const EMBEDDED_PACK_DIR: = "res://embedded_pack"
const RECEIPT_FILENAME: = "validation_receipt.json"
const VALIDATED_CFG_FILENAME: = "validated.cfg"
const DESKTOP_VALIDATED_CFG_FILENAME: = "desktop_validated.cfg"

const PACK_VALIDATOR: = preload("res://core/android_content_pack.gd")
const LOCALE_GUARD: = preload("res://modules/standalone/LocaleGuard.gd")
const SAFE_AREA: = preload("res://modules/standalone/SafeAreaDisplay.gd")

const BG_TOP: = Color(0.03, 0.03, 0.08)
const BG_BOTTOM: = Color(0.12, 0.05, 0.16)
const GOLD: = Color(1.0, 0.82, 0.3)
const GOLD_LIGHT: = Color(1.0, 0.95, 0.7)

const UI_TEXTS: = {
	"a": {
		"title": "تحضير بيانات اللعبة", 
		"subtitle": "التجهيز التلقائي لأول مرة — يرجى عدم إغلاق التطبيق", 
		"assembling": "جارٍ تجميع حزمة موارد اللعبة…", 
		"verifying": "جارٍ التحقق من سلامة الحزمة…", 
		"mounting": "جارٍ تحميل البطاقات والأصوات والمبارزين…", 
		"failed": "تعذر تحضير موارد اللعبة: %s", 
		"retry": "إعادة المحاولة", 
	}, 
	"s": {
		"title": "PREPARANDO RECURSOS", 
		"subtitle": "Instalación inicial automática — no cierres la aplicación", 
		"assembling": "Ensamblando datos del juego…", 
		"verifying": "Verificando integridad del paquete…", 
		"mounting": "Cargando cartas, audios y duelistas…", 
		"failed": "No se pudieron preparar los recursos: %s", 
		"retry": "Reintentar", 
	}, 
	"e": {
		"title": "PREPARING GAME DATA", 
		"subtitle": "First-time automatic setup — please do not close the app", 
		"assembling": "Assembling game resource pack…", 
		"verifying": "Verifying pack integrity…", 
		"mounting": "Loading cards, audio, and duelists…", 
		"failed": "Failed to prepare game resources: %s", 
		"retry": "Retry", 
	}, 
	"g": {
		"title": "SPIELDATEN WERDEN VORBEREITET", 
		"subtitle": "Automatische Ersteinrichtung — bitte App nicht schließen", 
		"assembling": "Ressourcenpaket wird zusammengesetzt…", 
		"verifying": "Paketintegrität wird geprüft…", 
		"mounting": "Karten, Audio und Duellanten werden geladen…", 
		"failed": "Spieldaten konnten nicht vorbereitet werden: %s", 
		"retry": "Erneut versuchen", 
	}, 
	"f": {
		"title": "PRÉPARATION DES DONNÉES", 
		"subtitle": "Configuration automatique initiale — ne fermez pas l'application", 
		"assembling": "Assemblage du pack de ressources…", 
		"verifying": "Vérification de l'intégrité du pack…", 
		"mounting": "Chargement des cartes, sons et duellistes…", 
		"failed": "Impossible de préparer les ressources : %s", 
		"retry": "Réessayer", 
	}, 
	"i": {
		"title": "PREPARAZIONE DATI DI GIOCO", 
		"subtitle": "Configurazione automatica iniziale — non chiudere l'app", 
		"assembling": "Assemblaggio del pacchetto risorse…", 
		"verifying": "Verifica dell'integrità del pacchetto…", 
		"mounting": "Caricamento carte, audio e duellanti…", 
		"failed": "Impossibile preparare le risorse: %s", 
		"retry": "Riprova", 
	}, 
	"j": {
		"title": "ゲームデータを準備中", 
		"subtitle": "初回自動セットアップ中 — アプリを閉じないでください", 
		"assembling": "リソースパックを結合しています…", 
		"verifying": "パックの整合性を確認しています…", 
		"mounting": "カード・音声・デュエリストを読み込み中…", 
		"failed": "リソースの準備に失敗しました: %s", 
		"retry": "再試行", 
	}, 
}

var _safe_margins: MarginContainer
var _title_label: Label
var _subtitle_label: Label
var _progress_bar: ProgressBar
var _percent_label: Label
var _status_label: Label
var _retry_button: Button

var _worker: Thread
var _mutex: = Mutex.new()
var _bytes_written: int = 0
var _total_bytes: int = 0
var _last_emitted_bytes: int = -1
var _stage_key: = "assembling"
var _running: = false


static func receipt_path_for_pack(pack_path: String) -> String:
	return pack_path.get_base_dir().path_join(RECEIPT_FILENAME)


static func validated_cfg_path_for_pack(pack_path: String) -> String:
	return pack_path.get_base_dir().path_join(VALIDATED_CFG_FILENAME)


static func read_json_file(path: String) -> Variant:
	if path.is_empty() or not FileAccess.file_exists(path):
		return null
	var f: = FileAccess.open(path, FileAccess.READ)
	if f == null:
		return null
	var text: = f.get_as_text()
	f.close()
	return JSON.parse_string(text)


static func write_text_atomic(path: String, text: String) -> int:
	var dir_err: = DirAccess.make_dir_recursive_absolute(path.get_base_dir())
	if dir_err != OK:
		return dir_err
	var tmp: = path + ".tmp"
	var f: = FileAccess.open(tmp, FileAccess.WRITE)
	if f == null:
		return FileAccess.get_open_error()
	f.store_string(text)
	var err: = f.get_error()
	f.close()
	if err != OK:
		DirAccess.remove_absolute(tmp)
		return err
	var rename_err: = DirAccess.rename_absolute(tmp, path)
	if rename_err != OK:
		DirAccess.remove_absolute(tmp)
		return rename_err
	return OK


static func write_validated_cfg_atomic(cfg_path: String, stamp: String) -> int:
	var dir_err: = DirAccess.make_dir_recursive_absolute(cfg_path.get_base_dir())
	if dir_err != OK:
		return dir_err
	var cfg: = ConfigFile.new()
	cfg.set_value("content", "stamp", stamp)
	var tmp: = cfg_path + ".tmp"
	var save_err: = cfg.save(tmp)
	if save_err != OK:
		if FileAccess.file_exists(tmp):
			DirAccess.remove_absolute(tmp)
		return save_err
	var rename_err: = DirAccess.rename_absolute(tmp, cfg_path)
	if rename_err != OK:
		if FileAccess.file_exists(tmp):
			DirAccess.remove_absolute(tmp)
		return cfg.save(cfg_path)
	return OK


static func compute_file_stamp(file_path: String) -> String:
	var f: = FileAccess.open(file_path, FileAccess.READ)
	if f == null:
		return ""
	var length: = f.get_length()
	f.close()
	return "%d:%d" % [length, FileAccess.get_modified_time(file_path)]


static func is_valid_receipt_for_manifest(pack_path: String, manifest: Dictionary) -> bool:
	if pack_path.is_empty() or not FileAccess.file_exists(pack_path):
		return false
	var expected_bytes: = int(manifest.get("total_bytes", -1))
	var expected_sha: = str(manifest.get("sha256", "")).strip_edges().to_lower()
	if expected_bytes <= 0 or expected_sha.length() != 64:
		return false

	var f: = FileAccess.open(pack_path, FileAccess.READ)
	if f == null:
		return false
	var actual_bytes: = f.get_length()
	f.close()
	if actual_bytes != expected_bytes:
		return false

	var expected_stamp: = "%d:%d" % [actual_bytes, FileAccess.get_modified_time(pack_path)]
	var cfg: = ConfigFile.new()
	if cfg.load(validated_cfg_path_for_pack(pack_path)) != OK:
		return false
	if str(cfg.get_value("content", "stamp", "")) != expected_stamp:
		return false

	var receipt: Variant = read_json_file(receipt_path_for_pack(pack_path))
	if not receipt is Dictionary:
		return false
	if not bool(receipt.get("validated", false)):
		return false
	if str(receipt.get("sha256", "")).strip_edges().to_lower() != expected_sha:
		return false
	if int(receipt.get("total_bytes", -1)) != expected_bytes:
		return false
	return true


static func desktop_pack_candidates(storage_dir: String, base_dir: String) -> Array[String]:
	var candidates: Array[String] = ["res://bundled_data.pck"]
	if not base_dir.is_empty():
		var beside_exe: = base_dir.path_join("bundled_data.pck")
		if beside_exe not in candidates:
			candidates.append(beside_exe)
	if not storage_dir.is_empty():
		var in_storage: = storage_dir.path_join("bundled_data.pck")
		if in_storage not in candidates:
			candidates.append(in_storage)
		var in_content: = storage_dir.path_join("content/bundled_data.pck")
		if in_content not in candidates:
			candidates.append(in_content)
	return candidates


static func try_mount_desktop_pack(paths_node: Node) -> bool:
	if paths_node == null:
		return false
	var storage_dir: = str(paths_node.get("storage_dir"))
	var base_dir: = ""
	if paths_node.has_method("_base_dir"):
		base_dir = str(paths_node.call("_base_dir"))
	elif OS.has_feature("editor"):
		base_dir = ProjectSettings.globalize_path("res://").path_join("..").simplify_path()
	else:
		base_dir = OS.get_executable_path().get_base_dir()

	for candidate: String in desktop_pack_candidates(storage_dir, base_dir):
		if not FileAccess.file_exists(candidate):
			continue
		if candidate == str(paths_node.user_content_pack_path()):
			if paths_node.mount_user_content_pack():
				return true
			continue
		var stamp: = compute_file_stamp(candidate)
		if stamp.is_empty():
			continue
		var marker: = ""
		if not storage_dir.is_empty() and not bool(paths_node.get("storage_error")):
			marker = storage_dir.path_join("content").path_join(DESKTOP_VALIDATED_CFG_FILENAME)
		var cfg: = ConfigFile.new()
		var cache_hit: = not marker.is_empty() and cfg.load(marker) == OK\
		and str(cfg.get_value("content", "path", "")) == candidate\
		and str(cfg.get_value("content", "stamp", "")) == stamp
		if not cache_hit:
			var inspected: Dictionary = PACK_VALIDATOR.validate_pack(candidate)
			if not bool(inspected.get("ok", false)):
				continue
			if not marker.is_empty():
				DirAccess.make_dir_recursive_absolute(marker.get_base_dir())
				cfg.set_value("content", "path", candidate)
				cfg.set_value("content", "stamp", stamp)
				cfg.save(marker)
		if not ProjectSettings.load_resource_pack(candidate, false):
			continue
		paths_node.set("data_dir", "res://data")
		paths_node.set("_inventory_root", "")
		var installed: Variant = paths_node.get("_installed")
		if installed is Dictionary:
			installed.clear()
		if FileAccess.file_exists("res://data/inventory.json"):
			return true
	return false


static func is_instant_boot_ready(paths_node: Node) -> bool:
	if paths_node == null:
		return false
	if FileAccess.file_exists(EMBEDDED_MANIFEST_PATH):
		var manifest: Variant = read_json_file(EMBEDDED_MANIFEST_PATH)
		if not manifest is Dictionary:
			return false
		var target_pack: = str(paths_node.user_content_pack_path())
		if not is_valid_receipt_for_manifest(target_pack, manifest):
			return false
		if bool(paths_node.has_data()):
			return true
		return bool(paths_node.mount_user_content_pack()) and bool(paths_node.has_data())

	if bool(paths_node.has_data()):
		return true
	if try_mount_desktop_pack(paths_node):
		return true
	return false


static func needs_bootstrap(paths_node: Node) -> bool:
	if paths_node == null or bool(paths_node.get("storage_error")):
		return false
	if not FileAccess.file_exists(EMBEDDED_MANIFEST_PATH):
		return false
	return not is_instant_boot_ready(paths_node)


static func assemble_from_manifest(
	manifest_path: String, 
	parts_dir: String, 
	target_pack_path: String, 
	progress_cb: Callable = Callable(), 
	stage_cb: Callable = Callable()
) -> Dictionary:
	var manifest: Variant = read_json_file(manifest_path)
	if not manifest is Dictionary:
		return {"ok": false, "error": "manifest_missing_or_invalid"}

	var parts: Variant = manifest.get("parts", [])
	if not parts is Array or parts.is_empty():
		return {"ok": false, "error": "manifest_no_parts"}

	var expected_total_bytes: = int(manifest.get("total_bytes", -1))
	var expected_sha256: = str(manifest.get("sha256", "")).strip_edges().to_lower()
	if expected_total_bytes <= 0 or expected_sha256.length() != 64 or not expected_sha256.is_valid_hex_number(false):
		return {"ok": false, "error": "manifest_invalid_metadata"}

	var target_dir: = target_pack_path.get_base_dir()
	if DirAccess.make_dir_recursive_absolute(target_dir) != OK:
		return {"ok": false, "error": "mkdir_failed"}

	var temp_path: = target_pack_path + ".importing"
	if FileAccess.file_exists(temp_path):
		DirAccess.remove_absolute(temp_path)

	var output: = FileAccess.open(temp_path, FileAccess.WRITE)
	if output == null:
		return {"ok": false, "error": "open_temp_failed"}

	var full_hasher: = HashingContext.new()
	full_hasher.start(HashingContext.HASH_SHA256)

	var bytes_written: int = 0
	var max_chunk_bytes: int = 0
	var chunk_reads: int = 0

	if stage_cb.is_valid():
		stage_cb.call("assembling")

	for part_entry in parts:
		var part_name: = ""
		var expected_part_bytes: int = -1
		var expected_part_sha: = ""
		if part_entry is Dictionary:
			part_name = str(part_entry.get("name", ""))
			expected_part_bytes = int(part_entry.get("bytes", -1))
			expected_part_sha = str(part_entry.get("sha256", "")).strip_edges().to_lower()
		elif part_entry is String:
			part_name = part_entry

		if part_name.is_empty():
			output.close()
			DirAccess.remove_absolute(temp_path)
			return {"ok": false, "error": "invalid_part_entry"}

		var part_path: = parts_dir.path_join(part_name)
		var part_file: = FileAccess.open(part_path, FileAccess.READ)
		if part_file == null:
			output.close()
			DirAccess.remove_absolute(temp_path)
			return {"ok": false, "error": "missing_part:" + part_name}

		var part_len: = part_file.get_length()
		if expected_part_bytes > 0 and part_len != expected_part_bytes:
			part_file.close()
			output.close()
			DirAccess.remove_absolute(temp_path)
			return {"ok": false, "error": "part_size_mismatch:" + part_name}

		var part_hasher: = HashingContext.new()
		part_hasher.start(HashingContext.HASH_SHA256)
		var part_pos: int = 0
		while part_pos < part_len:
			var remaining: = part_len - part_pos
			var to_read: = mini(STREAM_BUFFER_BYTES, remaining)
			var buf: = part_file.get_buffer(to_read)
			if buf.is_empty():
				part_file.close()
				output.close()
				DirAccess.remove_absolute(temp_path)
				return {"ok": false, "error": "part_read_failed:" + part_name}
			if buf.size() > STREAM_BUFFER_BYTES:
				part_file.close()
				output.close()
				DirAccess.remove_absolute(temp_path)
				return {"ok": false, "error": "buffer_exceeded"}
			max_chunk_bytes = maxi(max_chunk_bytes, buf.size())
			chunk_reads += 1
			output.store_buffer(buf)
			if output.get_error() != OK:
				part_file.close()
				output.close()
				DirAccess.remove_absolute(temp_path)
				return {"ok": false, "error": "disk_write_failed"}
			full_hasher.update(buf)
			part_hasher.update(buf)
			part_pos += buf.size()
			bytes_written += buf.size()
			if progress_cb.is_valid():
				progress_cb.call(bytes_written, expected_total_bytes)

		part_file.close()
		if not expected_part_sha.is_empty():
			var actual_part_sha: = part_hasher.finish().hex_encode().to_lower()
			if actual_part_sha != expected_part_sha:
				output.close()
				DirAccess.remove_absolute(temp_path)
				return {"ok": false, "error": "part_sha256_mismatch:" + part_name}

	output.flush()
	var write_err: = output.get_error()
	output.close()
	if write_err != OK:
		DirAccess.remove_absolute(temp_path)
		return {"ok": false, "error": "output_close_failed"}

	if bytes_written != expected_total_bytes:
		DirAccess.remove_absolute(temp_path)
		return {"ok": false, "error": "total_bytes_mismatch"}

	var actual_sha256: = full_hasher.finish().hex_encode().to_lower()
	if actual_sha256 != expected_sha256:
		DirAccess.remove_absolute(temp_path)
		return {"ok": false, "error": "sha256_mismatch"}

	if stage_cb.is_valid():
		stage_cb.call("verifying")

	var inspected: Dictionary = PACK_VALIDATOR.validate_pack(temp_path)
	if not bool(inspected.get("ok", false)):
		DirAccess.remove_absolute(temp_path)
		return {"ok": false, "error": "pack_validation_failed:" + str(inspected.get("error", "unknown"))}

	var previous: = ""
	if FileAccess.file_exists(target_pack_path):
		previous = target_pack_path + ".previous-" + str(Time.get_ticks_usec())
		if DirAccess.rename_absolute(target_pack_path, previous) != OK:
			DirAccess.remove_absolute(temp_path)
			return {"ok": false, "error": "rename_previous_failed"}

	if DirAccess.rename_absolute(temp_path, target_pack_path) != OK:
		if not previous.is_empty() and FileAccess.file_exists(previous):
			DirAccess.rename_absolute(previous, target_pack_path)
		if FileAccess.file_exists(temp_path):
			DirAccess.remove_absolute(temp_path)
		return {"ok": false, "error": "atomic_rename_failed"}

	if not previous.is_empty() and FileAccess.file_exists(previous):
		DirAccess.remove_absolute(previous)

	var stamp: = compute_file_stamp(target_pack_path)
	if stamp.is_empty():
		return {"ok": false, "error": "stat_failed"}

	var cfg_err: = write_validated_cfg_atomic(validated_cfg_path_for_pack(target_pack_path), stamp)
	if cfg_err != OK:
		return {"ok": false, "error": "validated_cfg_write_failed"}

	var inventory_dict: Dictionary = inspected.get("inventory", {})
	var games_list: Array = manifest.get("games", inventory_dict.get("games", {}).keys())
	var cards_total: = int(manifest.get("cards_total", 0))
	var embedded_receipt: Variant = manifest.get("validation_receipt", {})
	var receipt: = {
		"format": 1, 
		"pack_path": target_pack_path, 
		"total_bytes": bytes_written, 
		"sha256": actual_sha256, 
		"games": games_list, 
		"cards_total": cards_total, 
		"validated": true, 
		"validation_receipt": embedded_receipt if embedded_receipt is Dictionary else {}, 
	}
	var receipt_err: = write_text_atomic(receipt_path_for_pack(target_pack_path), JSON.stringify(receipt, "  "))
	if receipt_err != OK:
		return {"ok": false, "error": "receipt_write_failed"}

	return {
		"ok": true, 
		"pack_path": target_pack_path, 
		"receipt": receipt, 
		"files": int(inspected.get("files", 0)), 
		"max_chunk_bytes": max_chunk_bytes, 
		"chunk_reads": chunk_reads, 
	}


func _enter_tree() -> void :
	var root: = get_tree().root
	if root != null:
		root.content_scale_aspect = Window.CONTENT_SCALE_ASPECT_EXPAND


func _ready() -> void :
	set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	LOCALE_GUARD.apply_startup_locale(get_tree())
	SAFE_AREA.apply_display_and_safe_area(get_tree().root, get_viewport(), get_tree())
	_build_ui()
	get_viewport().size_changed.connect(_on_viewport_resized)
	_on_viewport_resized()
	_start_assembly()


func _exit_tree() -> void :
	if _worker != null and _worker.is_started():
		_worker.wait_to_finish()


func _autoload(autoload_name: String) -> Node:
	return get_node_or_null("/root/" + autoload_name)


func _t(key: String) -> String:
	var assets: = _autoload("Assets")
	var code: = str(assets.get("lang")) if assets != null else "e"
	var table: Dictionary = UI_TEXTS.get(code, UI_TEXTS["e"])
	return str(table.get(key, UI_TEXTS["e"].get(key, key)))


func _build_ui() -> void :
	var bg: = ColorRect.new()
	bg.color = BG_TOP
	bg.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	add_child(bg)

	var grad: = Gradient.new()
	grad.colors = PackedColorArray([BG_TOP, BG_BOTTOM])
	var grad_tex: = GradientTexture2D.new()
	grad_tex.gradient = grad
	grad_tex.fill_from = Vector2(0.5, 0.0)
	grad_tex.fill_to = Vector2(0.5, 1.0)
	var bg_tex: = TextureRect.new()
	bg_tex.texture = grad_tex
	bg_tex.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	bg_tex.stretch_mode = TextureRect.STRETCH_SCALE
	bg_tex.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	bg_tex.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(bg_tex)

	_safe_margins = MarginContainer.new()
	_safe_margins.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	add_child(_safe_margins)

	var center: = CenterContainer.new()
	center.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	center.size_flags_vertical = Control.SIZE_EXPAND_FILL
	_safe_margins.add_child(center)

	var box: = VBoxContainer.new()
	box.custom_minimum_size = Vector2(560, 0)
	box.add_theme_constant_override("separation", 16)
	center.add_child(box)

	_title_label = Label.new()
	_title_label.text = _t("title")
	_title_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_title_label.add_theme_font_size_override("font_size", 32)
	_title_label.add_theme_color_override("font_color", GOLD)
	_title_label.add_theme_color_override("font_outline_color", Color(0.35, 0.08, 0.02))
	_title_label.add_theme_constant_override("outline_size", 4)
	box.add_child(_title_label)

	_subtitle_label = Label.new()
	_subtitle_label.text = _t("subtitle")
	_subtitle_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_subtitle_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	_subtitle_label.add_theme_font_size_override("font_size", 15)
	_subtitle_label.add_theme_color_override("font_color", GOLD_LIGHT.darkened(0.15))
	box.add_child(_subtitle_label)

	_progress_bar = ProgressBar.new()
	_progress_bar.min_value = 0.0
	_progress_bar.max_value = 100.0
	_progress_bar.value = 0.0
	_progress_bar.show_percentage = false
	_progress_bar.custom_minimum_size = Vector2(520, 28)

	var bar_bg: = StyleBoxFlat.new()
	bar_bg.bg_color = Color(0.06, 0.045, 0.08, 0.95)
	bar_bg.border_color = GOLD.darkened(0.45)
	bar_bg.set_border_width_all(2)
	bar_bg.set_corner_radius_all(8)
	var bar_fill: = StyleBoxFlat.new()
	bar_fill.bg_color = GOLD
	bar_fill.set_corner_radius_all(6)
	_progress_bar.add_theme_stylebox_override("background", bar_bg)
	_progress_bar.add_theme_stylebox_override("fill", bar_fill)
	box.add_child(_progress_bar)

	_percent_label = Label.new()
	_percent_label.text = "0%"
	_percent_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_percent_label.add_theme_font_size_override("font_size", 24)
	_percent_label.add_theme_color_override("font_color", GOLD_LIGHT)
	box.add_child(_percent_label)

	_status_label = Label.new()
	_status_label.text = _t("assembling")
	_status_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_status_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	_status_label.add_theme_font_size_override("font_size", 14)
	_status_label.add_theme_color_override("font_color", GOLD_LIGHT.darkened(0.2))
	box.add_child(_status_label)

	_retry_button = Button.new()
	_retry_button.text = _t("retry")
	_retry_button.custom_minimum_size = Vector2(180, 48)
	_retry_button.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
	_retry_button.visible = false
	_retry_button.pressed.connect(_start_assembly)
	box.add_child(_retry_button)

	var bridge: = _autoload("LocalizationBridge")
	if bridge != null and bool(bridge.call("is_arabic")):
		for ctrl in [_title_label, _subtitle_label, _status_label, _retry_button]:
			bridge.call("apply_rtl_control", ctrl, true)
		_title_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		_subtitle_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		_status_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		var bold_font: Font = bridge.call("get_arabic_font", true)
		if bold_font != null:
			_title_label.add_theme_font_override("font", bold_font)


func _on_viewport_resized() -> void :
	SAFE_AREA.apply_margins_to_container(_safe_margins, 24, get_viewport())
	SAFE_AREA.refresh_and_emit(get_viewport(), get_tree())


func _start_assembly() -> void :
	if _running:
		return
	_retry_button.visible = false
	_progress_bar.value = 0.0
	_percent_label.text = "0%"
	_status_label.text = _t("assembling")

	var manifest: Variant = read_json_file(EMBEDDED_MANIFEST_PATH)
	var expected_total: = int(manifest.get("total_bytes", 0)) if manifest is Dictionary else 0
	_mutex.lock()
	_bytes_written = 0
	_total_bytes = expected_total
	_last_emitted_bytes = -1
	_stage_key = "assembling"
	_mutex.unlock()

	var bus: = get_node_or_null("/root/EventBus")
	if bus != null:
		bus.emit_pack_started(expected_total)

	_running = true
	var paths: = _autoload("Paths")
	if paths == null:
		_running = false
		_on_assembly_failed("paths_autoload_missing")
		return
	var target_pack: = str(paths.call("user_content_pack_path"))
	var progress_cb: = func(written: int, total: int) -> void :
		_mutex.lock()
		_bytes_written = written
		_total_bytes = total
		_mutex.unlock()
	var stage_cb: = func(stage: String) -> void :
		_mutex.lock()
		_stage_key = stage
		_mutex.unlock()

	_worker = Thread.new()
	var err: = _worker.start(
		assemble_from_manifest.bind(
			EMBEDDED_MANIFEST_PATH, 
			EMBEDDED_PACK_DIR, 
			target_pack, 
			progress_cb, 
			stage_cb
		)
	)
	if err != OK:
		_running = false
		_on_assembly_failed("thread_start_failed:" + error_string(err))


func _process(_delta: float) -> void :
	if not _running:
		return
	_mutex.lock()
	var written: = _bytes_written
	var total: = _total_bytes
	var stage: = _stage_key
	_mutex.unlock()

	if total > 0:
		var pct: = clampf(float(written) * 100.0 / float(total), 0.0, 100.0)
		_progress_bar.value = pct
		_percent_label.text = "%d%%" % roundi(pct)
		if stage == "assembling":
			var written_mb: = float(written) / (1024.0 * 1024.0)
			var total_mb: = float(total) / (1024.0 * 1024.0)
			_status_label.text = "%s (%.1f MB / %.1f MB)" % [_t("assembling"), written_mb, total_mb]
		else:
			_status_label.text = _t(stage)
	else:
		_status_label.text = _t(stage)

	if written != _last_emitted_bytes and total > 0:
		_last_emitted_bytes = written
		var bus: = _autoload("EventBus")
		if bus != null:
			bus.emit_pack_progress(written, total)

	if _worker != null and not _worker.is_alive():
		var result: Variant = _worker.wait_to_finish()
		_worker = null
		_running = false
		if result is Dictionary and bool(result.get("ok", false)):
			_on_assembly_succeeded(result)
		else:
			var reason: = str(result.get("error", "unknown")) if result is Dictionary else "unknown"
			_on_assembly_failed(reason)


func _on_assembly_succeeded(result: Dictionary) -> void :
	_progress_bar.value = 100.0
	_percent_label.text = "100%"
	_status_label.text = _t("mounting")

	var paths: = _autoload("Paths")
	if paths == null or not bool(paths.call("mount_user_content_pack")):
		_on_assembly_failed("mount_user_content_pack_failed")
		return

	var assets: = _autoload("Assets")
	if assets != null:
		assets.call("reindex")
	var card_db: = _autoload("CardDB")
	if card_db != null:
		card_db.call("load_db")
	var audio: = _autoload("Audio")
	if audio != null:
		audio.call("reload_native_tables")
	var save_data: = _autoload("SaveData")
	if save_data != null:
		save_data.call("load_or_create")
	LOCALE_GUARD.sync_save_language(get_tree())

	var bus: = _autoload("EventBus")
	if bus != null:
		bus.emit_pack_completed(str(result.get("pack_path", "")), result.get("receipt", {}))

	_launch_after_bootstrap()


func _on_assembly_failed(reason: String) -> void :
	_status_label.text = _t("failed") % reason
	_retry_button.visible = true
	var bus: = _autoload("EventBus")
	if bus != null:
		bus.emit_pack_failed(reason)


func _launch_after_bootstrap() -> void :
	var paths: = _autoload("Paths")
	var debug_node: = _autoload("Debug")
	var game: = _autoload("Game")
	if game == null:
		return
	var start: = str(debug_node.call("start_override")) if debug_node != null else ""
	var ending: = str(paths.call("cmdline_value", "scene")) if paths != null else ""
	var scenario: = str(paths.call("cmdline_value", "scenario")) if paths != null else ""
	var games_list: Array = game.get("GAMES") if game.get("GAMES") is Array else ["yugi", "kaiba", "joey"]
	if ending in ["credits", "video"]:
		game.call("open_ending", start if start in games_list else "yugi", ending)
	elif ending == "joey-native":
		game.set("current_game", "joey")
		game.call("goto", load("res://scenes/duel/joey_native_normal.gd").new())
	elif ending == "joey-engine-harness":
		game.set("current_game", "joey")
		game.call("goto", load("res://scenes/duel/joey_native_duel.tscn").instantiate())
	elif ending == "lan":
		game.call("open_lan", "joey")
	elif scenario != "":
		game.call("open_normal_duel", start if start in games_list else "yugi")
	elif start in games_list:
		game.call("open_title", start)
	else:
		game.call("open_launcher")
	if game.get("_screen") != self:
		queue_free()
