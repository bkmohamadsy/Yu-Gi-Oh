extends AcceptDialog



var _buttons: Array[Button] = []
var _copied_code: = ""
const DialogTheme = preload("res://scenes/launcher/dialog_theme.gd")


func _bridge() -> Node:
	return get_node_or_null("/root/LocalizationBridge")


func _tr_ui(key: String, ar_default: String, fallback: String) -> String:
	var bridge: = _bridge()
	if bridge == null:
		return fallback
	return bridge.tr_ui(key, ar_default if bridge.is_arabic() else fallback)


func _ready() -> void :
	title = "Google Drive"
	min_size = Vector2i(470, 0)
	dialog_autowrap = true
	CloudSync.changed.connect(_refresh)
	custom_action.connect(_action)
	about_to_popup.connect(_refresh)


func _refresh() -> void :
	for button in _buttons:
		remove_button(button)
		button.queue_free()
	_buttons.clear()
	var spanish: = Assets.lang == "s"
	get_ok_button().text = _tr_ui("cloud_close", "إغلاق", "Cerrar" if spanish else "Close")
	var lines: = PackedStringArray()
	if not CloudSync.available():
		lines.append(_tr_ui("cloud_no_oauth", "المزامنة غير مهيأة في هذا الإصدار (عميل OAuth مفقود).", 
			"La sincronización no está configurada en esta versión (falta el cliente OAuth)." if spanish
			else "Sync is not configured in this build (missing OAuth client)."))
	else:
		match CloudSync.state:
			"off":
				lines.append(_tr_ui("cloud_off_desc", 
					"زامِن البطاقات والمجموعات والنتائج بين الحاسوب وأندرويد عبر Google Drive. لا يستطيع التطبيق رؤية سوى الملفات التي ينشئها بنفسه.", 
					"Sincroniza cartas, barajas y resultados entre PC y Android con tu Google Drive. El juego solo puede ver los archivos que crea él mismo." if spanish
					else "Sync cards, decks and results between PC and Android through your Google Drive. The game can only see the files it creates."))
				_add(_tr_ui("cloud_connect", "اتصال", "Conectar" if spanish else "Connect"), "link")
			"linking":
				if CloudSync.browser_mode:
					lines.append(_tr_ui("cloud_browser_linking", 
						"تم فتح متصفحك على صفحة Google: اختر حسابك واسمح بالوصول. ستُحدَّث هذه النافذة تلقائياً.", 
						"Se abrió tu navegador con la página de Google: elige tu cuenta y permite el acceso. Esta ventana se actualizará sola." if spanish
						else "Your browser opened Google's page: choose your account and allow access. This window updates by itself."))
					if CloudSync.verification_url != "":
						_add(_tr_ui("cloud_open_again", "فتح مرة أخرى", "Abrir de nuevo" if spanish else "Open again"), "open")
				elif CloudSync.user_code == "":
					lines.append(_tr_ui("cloud_contacting", "جارٍ الاتصال بـ Google…", "Conectando con Google…" if spanish else "Contacting Google…"))
				else:
					if _copied_code != CloudSync.user_code:
						_copied_code = CloudSync.user_code
						DisplayServer.clipboard_set(CloudSync.user_code)
					lines.append_array([
						_tr_ui("cloud_code_step1", "1. افتح %s", "1. Abre %s" if spanish else "1. Open %s") % CloudSync.verification_url, 
						_tr_ui("cloud_code_step2", "2. أدخل هذا الرمز (تم نسخه تلقائياً):", "2. Escribe este código (ya copiado):" if spanish else "2. Enter this code (already copied):"), 
						"        %s" % CloudSync.user_code, 
						_tr_ui("cloud_code_step3", "3. اختر حسابك واسمح بالوصول. ستُحدَّث هذه النافذة تلقائياً.", "3. Elige tu cuenta y permite el acceso. Esta ventana se actualizará sola." if spanish else "3. Choose your account and allow access. This window updates by itself."), 
					])
					_add(_tr_ui("cloud_open_page", "فتح الصفحة", "Abrir página" if spanish else "Open page"), "open")
				_add(_tr_ui("cancel", "إلغاء", "Cancelar" if spanish else "Cancel"), "cancel")
			"conflict":
				lines.append(_tr_ui("cloud_conflict_desc", 
					"تغيرت بيانات الحفظ على هذا الجهاز وفي Drive بشكل منفصل. أيهما تريد الاحتفاظ به؟ تبقى النسخة الأخرى متاحة كملف احتياطي .bak هنا وفي سجل إصدارات Drive.", 
					"Esta partida y la de Drive cambiaron por separado. ¿Cuál conservar? La descartada sigue disponible: aquí como respaldo .bak y en Drive en su historial de versiones." if spanish
					else "This save and the Drive save changed separately. Which one to keep? The other stays available: here as a .bak backup and in Drive's version history."))
				lines.append("")
				lines.append(_describe_side(CloudSync.conflict.local, _tr_ui("cloud_this_device", "هذا الجهاز", "Este dispositivo" if spanish else "This device"), spanish))
				lines.append(_describe_side(CloudSync.conflict.remote, "Drive", spanish))
				_add(_tr_ui("cloud_use_drive", "استخدام حفظ Drive", "Usar la de Drive" if spanish else "Use Drive save"), "remote")
				_add(_tr_ui("cloud_use_local", "استخدام هذا الجهاز", "Usar la de este dispositivo" if spanish else "Use this device"), "local")
			_:
				match CloudSync.state:
					"syncing":
						lines.append(_tr_ui("cloud_syncing", "جارٍ المزامنة…", "Sincronizando…" if spanish else "Syncing…"))
					"error":
						lines.append(_tr_ui("cloud_error_prefix", "خطأ: ", "Error: ") + CloudSync.detail)
					_:
						var never_str: = _tr_ui("cloud_never", "أبداً", "nunca" if spanish else "never")
						lines.append(_tr_ui("cloud_connected", "متصل. آخر مزامنة: %s", "Conectado. Última sincronización: %s" if spanish else "Connected. Last sync: %s")
							%(_date(CloudSync.last_sync) if CloudSync.last_sync > 0 else never_str))
						if CloudSync.detail != "":
							lines.append(CloudSync.detail)
				_add(_tr_ui("cloud_sync_now", "مزامنة الآن", "Sincronizar ahora" if spanish else "Sync now"), "sync")
				_add(_tr_ui("cloud_disconnect", "قطع الاتصال", "Desconectar" if spanish else "Disconnect"), "unlink")
		if CloudSync.state == "off" and CloudSync.detail != "":
			lines.append(CloudSync.detail)
	dialog_text = "\n".join(lines)
	DialogTheme.apply(self)
	reset_size()


func _add(text: String, action: String) -> void :
	_buttons.append(add_button(text, false, action))


func _action(action: StringName) -> void :
	match action:
		"link":
			CloudSync.link()
		"open":
			OS.shell_open(CloudSync.verification_url)
		"cancel":
			CloudSync.cancel_link()
		"sync":
			CloudSync.sync_now(true)
		"unlink":
			CloudSync.unlink()
		"local", "remote":
			CloudSync.resolve_conflict(action)


func _describe_side(side: Dictionary, label: String, spanish: bool) -> String:
	var tmpl: = _tr_ui("cloud_side_summary", "%s (%s، %s): %d بطاقة، %d مختلفة، %d انتصارات، %d هزائم", 
		"%s (%s, %s): %d cartas, %d distintas, %d victorias, %d derrotas" if spanish
		else "%s (%s, %s): %d cards, %d distinct, %d wins, %d losses")
	return tmpl % [label, side.device, _date(side.time), side.cards, side.distinct, side.wins, side.losses]


static func _describe(side: Dictionary, label: String, spanish: bool) -> String:
	return ("%s (%s, %s): %d cartas, %d distintas, %d victorias, %d derrotas" if spanish
		else "%s (%s, %s): %d cards, %d distinct, %d wins, %d losses") % [label, side.device, _date(side.time), 
		side.cards, side.distinct, side.wins, side.losses]


static func _date(unix: int) -> String:
	var local: = unix + int(Time.get_time_zone_from_system().get("bias", 0)) * 60
	return Time.get_datetime_string_from_unix_time(local, true).left(16)
