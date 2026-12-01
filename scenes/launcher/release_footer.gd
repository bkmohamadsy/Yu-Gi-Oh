extends Control

var _version: = Label.new()
var _status: = Label.new()
var _github: = LinkButton.new()
var _licenses: = LinkButton.new()
var _row: = HBoxContainer.new()
var _dialog: = ConfirmationDialog.new()
const DialogTheme = preload("res://scenes/launcher/dialog_theme.gd")


func _ready() -> void :
	mouse_filter = Control.MOUSE_FILTER_IGNORE
	_row.add_theme_constant_override("separation", 14)
	_row.add_child(_version)
	_row.add_child(_github)
	_row.add_child(_licenses)
	add_child(_row)
	add_child(_status)
	add_child(_dialog)
	DialogTheme.apply(_dialog)
	for control in [_version, _status, _github, _licenses]:
		control.add_theme_font_size_override("font_size", 12)
		control.add_theme_color_override("font_color", Color(0.85, 0.77, 0.57))
	_github.text = "GitHub ↗"
	_github.tooltip_text = Updates.REPOSITORY
	_github.pressed.connect( func() -> void : OS.shell_open(Updates.REPOSITORY))
	_licenses.pressed.connect(_open_licenses)
	_dialog.confirmed.connect(_confirm)
	_dialog.canceled.connect( func() -> void : Updates.cancel())
	Updates.changed.connect(refresh)
	get_viewport().size_changed.connect(_layout)
	refresh()
	Updates.check_once()


func _spanish() -> bool:
	return Assets.lang == "s"


func _bridge() -> Node:
	return get_node_or_null("/root/LocalizationBridge")


func _is_arabic() -> bool:
	var bridge: = _bridge()
	return bridge != null and bridge.is_arabic()


func _tr_ui(key: String, ar_default: String, fallback: String) -> String:
	var bridge: = _bridge()
	if bridge == null:
		return fallback
	return bridge.tr_ui(key, ar_default if bridge.is_arabic() else fallback)


func hint() -> String:
	match Updates.state:
		"validating", "checking":
			return _tr_ui("footer_checking", "جارٍ التحقق من التحديثات…", "Buscando actualizaciones…" if _spanish() else "Checking for updates…")
		"available":
			return _tr_ui("footer_available", "يتوفر %s · اضغط للتحديث", "Disponible %s · Pulsa actualizar" if _spanish() else "%s available · Press update") % Updates.available
		"current":
			return _tr_ui("footer_current", "لديك أحدث إصدار", "Tienes la versión más reciente" if _spanish() else "You have the latest version")
		"downloading":
			return _tr_ui("footer_downloading", "جارٍ التنزيل والتحقق…", "Descargando y verificando…" if _spanish() else "Downloading and verifying…")
		"installing":
			return _tr_ui("footer_installing", "جارٍ تثبيت التحديث…", "Actualizando…" if _spanish() else "Installing update…")

		"ready":
			return _tr_ui("footer_ready", "تم تنزيل التحديث · اضغط لتثبيته", "Actualización descargada · Pulsa actualizar para instalar" if _spanish() else "Update downloaded · Press update to install")
		"opened":
			return _tr_ui("footer_opened", "أكّد التثبيت في أندرويد", "Confirma la instalación en Android" if _spanish() else "Confirm installation in Android")
		"manual":
			return _tr_ui("footer_manual", "مفتاح توقيع مختلف: راجع التفاصيل", "Actualización con otra firma: consulta el aviso" if _spanish() else "Different signing key: see details")
		"error":
			return _tr_ui("footer_error", "تعذر التحقق من التحديث أو إكماله", "No se pudo comprobar o completar la actualización" if _spanish() else "Could not check or complete the update")
	return _tr_ui("footer_updates_github", "التحديثات من GitHub", "Actualizaciones desde GitHub" if _spanish() else "Updates from GitHub")


func refresh() -> void :
	var ar: bool = _is_arabic()
	var bridge: = _bridge()
	_row.layout_direction = Control.LAYOUT_DIRECTION_RTL if ar else Control.LAYOUT_DIRECTION_LTR
	_version.text = _tr_ui("footer_version_prefix", "الإصدار ", "Versión " if _spanish() else "Version ") + Updates.current
	_licenses.text = _tr_ui("footer_licenses", "التراخيص", "Licencias" if _spanish() else "Licenses")
	_status.text = hint()
	_status.tooltip_text = Updates.detail
	if bridge != null:
		for ctrl in [_version, _status, _github, _licenses]:
			bridge.apply_rtl_control(ctrl, ar)
		_status.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_layout.call_deferred()


func _layout() -> void :
	if not is_inside_tree():
		return
	var screen: = get_viewport_rect().size
	_row.size = _row.get_combined_minimum_size()
	_row.position = Vector2((screen.x - _row.size.x) / 2.0, screen.y - 54)
	_status.size = _status.get_minimum_size()
	_status.position = Vector2((screen.x - _status.size.x) / 2.0, screen.y - 31)


func open_update() -> void :
	if not Updates.supported():
		OS.shell_open(Updates.REPOSITORY + "/releases")
		return
	if Paths.android_platform() and Updates.state in ["ready", "opened"]:
		Updates.download()
		return
	if Updates.state != "available":
		Updates.check()
		return
	_dialog.title = _tr_ui("update_title", "تحديث", "Actualizar" if _spanish() else "Update")
	if Paths.android_platform():
		var ar_android: = "هل تريد تنزيل %s هنا؟\nسيطلب منك أندرويد تأكيد التثبيت. لا تقم بإلغاء تثبيت التطبيق.\nسيتم الحفاظ على مواردك وبيانات حفظك وإعداداتك."
		var fb_android: = ("Descargar %s aquí?\nAndroid te pedirá confirmar la instalación. No desinstales la aplicación.\nSe conservan tus recursos, partidas y ajustes." if _spanish()
			else "Download %s here?\nAndroid will ask you to confirm installation. Do not uninstall the app.\nYour resources, saves and settings are preserved.")
		_dialog.dialog_text = _tr_ui("update_body_android", ar_android, fb_android) % Updates.available
	else:
		var ar_desk: = "هل تريد تنزيل %s وإعادة تشغيل اللعبة؟\nسيتم الحفاظ على مواردك وبيانات حفظك وإعداداتك."
		var fb_desk: = ("Descargar %s y reiniciar el juego?\nSe conservan tus recursos, partidas y ajustes." if _spanish()
			else "Download %s and restart the game?\nYour resources, saves and settings are preserved.")
		_dialog.dialog_text = _tr_ui("update_body_desktop", ar_desk, fb_desk) % Updates.available
	_dialog.get_ok_button().text = _tr_ui("update_title", "تحديث", "Actualizar" if _spanish() else "Update")
	_dialog.get_ok_button().show()
	_dialog.get_cancel_button().text = _tr_ui("cancel", "إلغاء", "Cancelar" if _spanish() else "Cancel")
	DialogTheme.apply(_dialog)
	_dialog.popup_centered()


func _confirm() -> void :
	Updates.download()
	if Updates.state == "downloading":
		_dialog.hide_on_ok = false
		_dialog.get_ok_button().hide()
		_dialog.popup_centered.call_deferred()


func _process(_delta: float) -> void :
	if Updates.state == "downloading":
		var mb: float = Updates._http.get_downloaded_bytes() / 1048576.0
		var fraction: float = Updates.progress()
		_dialog.dialog_text = hint() + (" (%d %%, %.1f MB)" % [roundi(fraction * 100.0), mb] if fraction >= 0.0 else " (%.1f MB)" % mb)
	elif _dialog.visible and not _dialog.get_ok_button().visible:
		_dialog.hide()
		_dialog.hide_on_ok = true


func _open_licenses() -> void :

	var directory: = "" if Paths.android_platform() else BundledTools.prepare(true)
	OS.shell_open(directory if directory != "" else Updates.REPOSITORY + "/blob/main/THIRD_PARTY_NOTICES.md")
