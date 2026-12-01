extends Node



const ARABIC_LANG_CODE: = "a"
const UI_AR_PATH: = "res://localization/ar/ui_ar.json"
const CARDS_AR_PATH: = "res://localization/ar/cards_ar.json"
const DLG_AR_PATH: = "res://localization/ar/dlg_ara.json"
const FONT_REGULAR_PATH: = "res://assets/fonts/NotoSansArabic-Regular.ttf"
const FONT_BOLD_PATH: = "res://assets/fonts/NotoSansArabic-Bold.ttf"

var _ui_ar: Dictionary = {}
var _cards_by_index: Dictionary = {}
var _dlg_ar_list: Array = []
var _dlg_ar_dict: Dictionary = {}
var _font_regular: Font = null
var _font_bold: Font = null
var _fonts_loaded: = false


func _ready() -> void :
	reload_localization()


func is_arabic() -> bool:
	var assets_node: = get_node_or_null("/root/Assets")
	if assets_node != null:
		return str(assets_node.get("lang")) == ARABIC_LANG_CODE
	return false


func reload_localization() -> void :
	_ui_ar.clear()
	_cards_by_index.clear()
	_dlg_ar_list.clear()
	_dlg_ar_dict.clear()
	_font_regular = null
	_font_bold = null
	_fonts_loaded = false

	var ui_data: Variant = _load_json_safe(UI_AR_PATH)
	if ui_data is Dictionary:
		_ui_ar = ui_data

	var cards_data: Variant = _load_json_safe(CARDS_AR_PATH)
	if cards_data is Array:
		for item: Variant in cards_data:
			if item is Dictionary and item.has("index"):
				_cards_by_index[int(item["index"])] = item
	elif cards_data is Dictionary:
		for k: Variant in cards_data.keys():
			var entry: Variant = cards_data[k]
			if entry is Dictionary:
				var idx: = int(entry.get("index", int(str(k))))
				_cards_by_index[idx] = entry

	var dlg_data: Variant = _load_json_safe(DLG_AR_PATH)
	if dlg_data is Array:
		_dlg_ar_list = dlg_data
	elif dlg_data is Dictionary:
		_dlg_ar_dict = dlg_data


func tr_ui(key: String, default_text: String = "") -> String:
	var fb: = default_text if not default_text.is_empty() else key
	if not is_arabic():
		return fb
	if _ui_ar.has(key):
		var val: = str(_ui_ar[key])
		if not val.is_empty():
			return val
	return fb


func tr_card_name(index: int, fallback: String = "") -> String:
	if not is_arabic():
		return fallback
	if _cards_by_index.has(index):
		var entry: Dictionary = _cards_by_index[index]
		var val: = str(entry.get("name_ar", ""))
		if not val.is_empty():
			return val
	return fallback


func tr_card_desc(index: int, fallback: String = "") -> String:
	if not is_arabic():
		return fallback
	if _cards_by_index.has(index):
		var entry: Dictionary = _cards_by_index[index]
		var val: = str(entry.get("desc_ar", ""))
		if not val.is_empty():
			return val
	return fallback


func tr_dialog(idx: int, fallback: String = "") -> String:
	if not is_arabic():
		return fallback
	if idx >= 0 and idx < _dlg_ar_list.size():
		var val: = str(_dlg_ar_list[idx])
		if not val.is_empty():
			return val
	var k: = str(idx)
	if _dlg_ar_dict.has(k):
		var val: = str(_dlg_ar_dict[k])
		if not val.is_empty():
			return val
	return fallback


func get_arabic_font(bold: bool = false) -> Font:
	_ensure_fonts_loaded()
	if bold:
		if _font_bold != null:
			return _font_bold
		if _font_regular != null:
			return _font_regular
	elif _font_regular != null:
		return _font_regular
	elif _font_bold != null:
		return _font_bold
	return ThemeDB.fallback_font


func apply_rtl_control(ctrl: Control, is_rtl: bool = true) -> void :
	if ctrl == null:
		return
	ctrl.layout_direction = Control.LAYOUT_DIRECTION_RTL if is_rtl else Control.LAYOUT_DIRECTION_LTR
	if ctrl is Label:
		var lbl: = ctrl as Label
		lbl.text_direction = Control.TEXT_DIRECTION_RTL if is_rtl else Control.TEXT_DIRECTION_LTR
		if is_rtl and lbl.horizontal_alignment == HORIZONTAL_ALIGNMENT_LEFT:
			lbl.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
		elif not is_rtl and lbl.horizontal_alignment == HORIZONTAL_ALIGNMENT_RIGHT:
			lbl.horizontal_alignment = HORIZONTAL_ALIGNMENT_LEFT
	elif ctrl is RichTextLabel:
		var rtl_lbl: = ctrl as RichTextLabel
		rtl_lbl.text_direction = Control.TEXT_DIRECTION_RTL if is_rtl else Control.TEXT_DIRECTION_LTR
	elif ctrl is LineEdit:
		var le: = ctrl as LineEdit
		le.text_direction = Control.TEXT_DIRECTION_RTL if is_rtl else Control.TEXT_DIRECTION_LTR
		if is_rtl and le.horizontal_alignment == HORIZONTAL_ALIGNMENT_LEFT:
			le.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
		elif not is_rtl and le.horizontal_alignment == HORIZONTAL_ALIGNMENT_RIGHT:
			le.horizontal_alignment = HORIZONTAL_ALIGNMENT_LEFT
	elif ctrl is TextEdit:
		var te: = ctrl as TextEdit
		te.text_direction = Control.TEXT_DIRECTION_RTL if is_rtl else Control.TEXT_DIRECTION_LTR

	if ctrl is OptionButton:
		_ensure_fonts_loaded()
		var opt: = ctrl as OptionButton
		opt.text_direction = Control.TEXT_DIRECTION_RTL if is_rtl else Control.TEXT_DIRECTION_LTR
		if _font_regular != null:
			opt.add_theme_font_override("font", _font_regular)
		var popup: = opt.get_popup()
		if popup != null:
			if popup.has_method("set_layout_direction"):
				popup.call("set_layout_direction", Window.LAYOUT_DIRECTION_RTL if is_rtl else Window.LAYOUT_DIRECTION_LTR)
			if _font_regular != null:
				popup.add_theme_font_override("font", _font_regular)
		return

	if is_rtl:
		_ensure_fonts_loaded()
		if _font_regular != null:
			if ctrl is RichTextLabel:
				ctrl.add_theme_font_override("normal_font", _font_regular)
				if _font_bold != null:
					ctrl.add_theme_font_override("bold_font", _font_bold)
			else:
				ctrl.add_theme_font_override("font", _font_regular)
	else:
		if ctrl is RichTextLabel:
			ctrl.remove_theme_font_override("normal_font")
			ctrl.remove_theme_font_override("bold_font")
		else:
			ctrl.remove_theme_font_override("font")


func _ensure_fonts_loaded() -> void :
	if _fonts_loaded:
		return
	_fonts_loaded = true
	_font_regular = _load_font_safe(FONT_REGULAR_PATH)
	_font_bold = _load_font_safe(FONT_BOLD_PATH)
	var fb: = ThemeDB.fallback_font
	if fb != null:
		if _font_regular != null and not _font_regular.fallbacks.has(fb):
			var reg_fb: Array[Font] = _font_regular.fallbacks.duplicate()
			reg_fb.append(fb)
			_font_regular.fallbacks = reg_fb
		if _font_bold != null and not _font_bold.fallbacks.has(fb):
			var bold_fb: Array[Font] = _font_bold.fallbacks.duplicate()
			bold_fb.append(fb)
			_font_bold.fallbacks = bold_fb


func _load_font_safe(res_path: String) -> Font:
	if ResourceLoader.exists(res_path):
		var res: Resource = load(res_path)
		if res is Font:
			return res as Font
	if FileAccess.file_exists(res_path):
		var ff: = FontFile.new()
		var err: = ff.load_dynamic_font(res_path)
		if err == OK:
			return ff
		var raw: = FileAccess.get_file_as_bytes(res_path)
		if not raw.is_empty():
			ff.data = raw
			return ff
	return null


func _load_json_safe(res_path: String) -> Variant:
	if not FileAccess.file_exists(res_path):
		return null
	var raw: = FileAccess.get_file_as_string(res_path)
	if raw.is_empty():
		return null
	return JSON.parse_string(raw)
