extends RefCounted





const SUPPORTED_CODES: = ["a", "s", "e", "g", "f", "i", "j"]
const SUPPORTED_LOCALE_MAP: = {
	"ar": "a", 
	"es": "s", 
	"en": "e", 
	"de": "g", 
	"fr": "f", 
	"it": "i", 
	"ja": "j", 
}
const DEFAULT_LANGUAGE: = "e"


static func normalize_os_language(locale_language: String, full_locale: String = "") -> String:
	var raw: = locale_language.strip_edges()
	if raw.is_empty():
		raw = full_locale.strip_edges()
	if raw.is_empty():
		return ""
	return raw.replace("-", "_").get_slice("_", 0).to_lower()


static func is_supported_os_locale(locale_language: String, full_locale: String = "") -> bool:
	var primary: = normalize_os_language(locale_language, full_locale)
	return SUPPORTED_LOCALE_MAP.has(primary)


static func map_os_locale(locale_language: String, full_locale: String = "") -> String:
	var primary: = normalize_os_language(locale_language, full_locale)
	return str(SUPPORTED_LOCALE_MAP.get(primary, DEFAULT_LANGUAGE))


static func resolve_locale(
	cmdline_lang: String, 
	settings_path: String, 
	save_data: Dictionary, 
	os_locale_lang: String = OS.get_locale_language(), 
	os_locale: String = OS.get_locale()
) -> Dictionary:
	var cli: = cmdline_lang.strip_edges().to_lower()
	if cli in SUPPORTED_CODES:
		return {"code": cli, "source": "cmdline", "should_persist": false}
	if SUPPORTED_LOCALE_MAP.has(cli):
		return {"code": str(SUPPORTED_LOCALE_MAP[cli]), "source": "cmdline", "should_persist": false}

	if not settings_path.is_empty() and FileAccess.file_exists(settings_path):
		var cfg: = ConfigFile.new()
		if cfg.load(settings_path) == OK:
			var saved_cfg: = str(cfg.get_value("preferences", "language", "")).strip_edges().to_lower()
			if saved_cfg in SUPPORTED_CODES:
				return {"code": saved_cfg, "source": "settings_cfg", "should_persist": false}

	var save_settings: Variant = save_data.get("settings", {})
	if save_settings is Dictionary:
		var saved_json: = str(save_settings.get("language", "")).strip_edges().to_lower()
		if saved_json in SUPPORTED_CODES:
			return {"code": saved_json, "source": "save_data", "should_persist": true}

	var mapped: = map_os_locale(os_locale_lang, os_locale)
	var supported: = is_supported_os_locale(os_locale_lang, os_locale)
	var source: = "os_locale" if supported else "os_locale_fallback"
	return {"code": mapped, "source": source, "should_persist": true}


static func persist_to_settings(settings_path: String, code: String) -> int:
	if settings_path.is_empty() or code not in SUPPORTED_CODES:
		return ERR_INVALID_PARAMETER
	var parent_dir: = settings_path.get_base_dir()
	if not parent_dir.is_empty() and DirAccess.make_dir_recursive_absolute(parent_dir) != OK:
		return ERR_CANT_CREATE
	var cfg: = ConfigFile.new()
	if FileAccess.file_exists(settings_path):
		cfg.load(settings_path)
	cfg.set_value("preferences", "language", code)
	var tmp_path: = settings_path + ".locale.tmp"
	var err: = cfg.save(tmp_path)
	if err != OK:
		if FileAccess.file_exists(tmp_path):
			DirAccess.remove_absolute(tmp_path)
		return err
	err = DirAccess.rename_absolute(tmp_path, settings_path)
	if err != OK:
		if FileAccess.file_exists(tmp_path):
			DirAccess.remove_absolute(tmp_path)
		return cfg.save(settings_path)
	return OK


static func apply_startup_locale(tree: SceneTree = null) -> Dictionary:
	var loop: = tree if tree != null else (Engine.get_main_loop() as SceneTree)
	if loop == null or loop.root == null:
		var fallback_code: = map_os_locale(OS.get_locale_language(), OS.get_locale())
		return {"code": fallback_code, "source": "no_tree", "should_persist": false}

	var root: = loop.root
	var paths_node: = root.get_node_or_null("Paths")
	var assets_node: = root.get_node_or_null("Assets")
	var save_node: = root.get_node_or_null("SaveData")
	var bus_node: = root.get_node_or_null("EventBus")

	var cli_lang: = ""
	var settings_file: = ""
	var storage_error: = false
	var has_data: = false
	if paths_node != null:
		cli_lang = str(paths_node.cmdline_value("lang"))
		settings_file = str(paths_node.settings_path())
		storage_error = bool(paths_node.get("storage_error"))
		has_data = bool(paths_node.has_data())

	var save_dict: Dictionary = {}
	if save_node != null and save_node.get("data") is Dictionary:
		save_dict = save_node.get("data")

	var resolved: = resolve_locale(cli_lang, settings_file, save_dict)
	var code: = str(resolved["code"])
	var source: = str(resolved["source"])

	if assets_node != null:
		assets_node.set_language(code)

	if bool(resolved["should_persist"]) and not storage_error:
		if not settings_file.is_empty():
			persist_to_settings(settings_file, code)
		if has_data and save_node != null and not save_dict.is_empty() and str(save_node.get("persistence_error")) == "":
			var settings_section: Variant = save_dict.get_or_add("settings", {})
			if settings_section is Dictionary and str(settings_section.get("language", "")) != code:
				settings_section["language"] = code
				save_node.save()

	if bus_node != null:
		bus_node.emit_locale_initialized(code, source)
	else:
		_emit_locale_deferred.call_deferred(loop, code, source)

	return resolved


static func sync_save_language(tree: SceneTree = null) -> void :
	var loop: = tree if tree != null else (Engine.get_main_loop() as SceneTree)
	if loop == null or loop.root == null:
		return
	var root: = loop.root
	var paths_node: = root.get_node_or_null("Paths")
	var assets_node: = root.get_node_or_null("Assets")
	var save_node: = root.get_node_or_null("SaveData")
	if paths_node == null or assets_node == null or save_node == null:
		return
	if not bool(paths_node.has_data()) or bool(paths_node.get("storage_error")):
		return
	if str(save_node.get("persistence_error")) != "":
		return
	var save_dict: Variant = save_node.get("data")
	if not save_dict is Dictionary or save_dict.is_empty():
		return
	var lang_code: = str(assets_node.get("lang"))
	if lang_code not in SUPPORTED_CODES:
		lang_code = DEFAULT_LANGUAGE
	var settings_section: Variant = save_dict.get_or_add("settings", {})
	if settings_section is Dictionary and str(settings_section.get("language", "")) == "":
		settings_section["language"] = lang_code
		save_node.save()


static func _emit_locale_deferred(loop: SceneTree, code: String, source: String) -> void :
	if loop == null or loop.root == null:
		return
	var bus: = loop.root.get_node_or_null("EventBus")
	if bus != null:
		bus.emit_locale_initialized(code, source)
