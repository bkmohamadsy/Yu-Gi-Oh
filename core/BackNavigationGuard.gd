extends Node



var _overlay: CanvasLayer
var _backdrop: ColorRect
var _center: CenterContainer
var _panel: PanelContainer
var _vbox: VBoxContainer
var _title_label: Label
var _message_label: Label
var _btn_row: HBoxContainer
var _cancel_btn: Button
var _confirm_btn: Button
var _modal_mode: = ""


func _ready() -> void :
	get_tree().quit_on_go_back = false
	get_tree().auto_accept_quit = false
	_build_modal()


func _notification(what: int) -> void :
	if not is_inside_tree():
		return
	if what == NOTIFICATION_WM_GO_BACK_REQUEST:
		handle_back_request()
	elif what == NOTIFICATION_WM_CLOSE_REQUEST:
		handle_close_request()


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


func is_modal_open() -> bool:
	return _overlay != null and _overlay.visible


func close_modal() -> void :
	_modal_mode = ""
	if _overlay != null:
		_overlay.visible = false


func _build_modal() -> void :
	_overlay = CanvasLayer.new()
	_overlay.layer = 200
	_overlay.visible = false
	add_child(_overlay)

	_backdrop = ColorRect.new()
	_backdrop.color = Color(0.01, 0.01, 0.03, 0.76)
	_backdrop.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	_backdrop.mouse_filter = Control.MOUSE_FILTER_STOP
	_overlay.add_child(_backdrop)

	_center = CenterContainer.new()
	_center.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	_center.mouse_filter = Control.MOUSE_FILTER_STOP
	_overlay.add_child(_center)

	_panel = PanelContainer.new()
	_panel.custom_minimum_size = Vector2(380, 0)
	var p_style: = StyleBoxFlat.new()
	p_style.bg_color = Color(0.075, 0.05, 0.06, 0.97)
	p_style.border_color = Color(1.0, 0.82, 0.3, 0.92)
	p_style.set_border_width_all(2)
	p_style.set_corner_radius_all(12)
	p_style.content_margin_left = 22
	p_style.content_margin_right = 22
	p_style.content_margin_top = 18
	p_style.content_margin_bottom = 18
	p_style.shadow_color = Color(0, 0, 0, 0.7)
	p_style.shadow_size = 16
	_panel.add_theme_stylebox_override("panel", p_style)
	_center.add_child(_panel)

	_vbox = VBoxContainer.new()
	_vbox.add_theme_constant_override("separation", 14)
	_panel.add_child(_vbox)

	_title_label = Label.new()
	_title_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_title_label.add_theme_font_size_override("font_size", 20)
	_title_label.add_theme_color_override("font_color", Color(1.0, 0.82, 0.3))
	_vbox.add_child(_title_label)

	_message_label = Label.new()
	_message_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_message_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	_message_label.custom_minimum_size = Vector2(336, 0)
	_message_label.add_theme_font_size_override("font_size", 16)
	_message_label.add_theme_color_override("font_color", Color(1.0, 0.95, 0.8))
	_vbox.add_child(_message_label)

	_btn_row = HBoxContainer.new()
	_btn_row.alignment = BoxContainer.ALIGNMENT_CENTER
	_btn_row.add_theme_constant_override("separation", 14)
	_vbox.add_child(_btn_row)

	_cancel_btn = Button.new()
	_cancel_btn.custom_minimum_size = Vector2(142, 42)
	_cancel_btn.pressed.connect(close_modal)
	_btn_row.add_child(_cancel_btn)

	_confirm_btn = Button.new()
	_confirm_btn.custom_minimum_size = Vector2(142, 42)
	_confirm_btn.pressed.connect(_on_confirm)
	_btn_row.add_child(_confirm_btn)


func _style_modal_button(btn: Button, danger: bool) -> void :
	btn.add_theme_font_size_override("font_size", 15)
	btn.add_theme_color_override("font_color", Color(1.0, 0.94, 0.84))
	btn.add_theme_color_override("font_hover_color", Color.WHITE)
	for state in ["normal", "hover", "pressed", "focus"]:
		var st: = StyleBoxFlat.new()
		if danger:
			st.bg_color = Color(0.36, 0.08, 0.07, 0.96) if state != "normal" else Color(0.24, 0.05, 0.05, 0.94)
			st.border_color = Color(0.95, 0.45, 0.38) if state != "normal" else Color(0.85, 0.35, 0.3, 0.8)
		else:
			st.bg_color = Color(0.18, 0.13, 0.06, 0.96) if state != "normal" else Color(0.1, 0.08, 0.05, 0.94)
			st.border_color = Color(1.0, 0.82, 0.3) if state != "normal" else Color(0.85, 0.65, 0.24, 0.8)
		st.set_border_width_all(1)
		st.set_corner_radius_all(8)
		btn.add_theme_stylebox_override(state, st)


func _open_modal(mode: String, title: String, message: String, cancel_text: String, confirm_text: String) -> void :
	_modal_mode = mode
	var ar: bool = _is_arabic()
	var bridge: = _bridge()
	_panel.layout_direction = Control.LAYOUT_DIRECTION_RTL if ar else Control.LAYOUT_DIRECTION_LTR
	_btn_row.layout_direction = Control.LAYOUT_DIRECTION_RTL if ar else Control.LAYOUT_DIRECTION_LTR
	_title_label.text = title
	_message_label.text = message
	_cancel_btn.text = cancel_text
	_confirm_btn.text = confirm_text
	_style_modal_button(_cancel_btn, false)
	_style_modal_button(_confirm_btn, true)
	if bridge != null:
		bridge.apply_rtl_control(_title_label, ar)
		bridge.apply_rtl_control(_message_label, ar)
		bridge.apply_rtl_control(_cancel_btn, ar)
		bridge.apply_rtl_control(_confirm_btn, ar)

		_title_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		_message_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		if ar:
			var bold_font: Font = bridge.get_arabic_font(true)
			if bold_font != null:
				_title_label.add_theme_font_override("font", bold_font)
	_overlay.visible = true
	var game_node: = get_node_or_null("/root/Game")
	if game_node != null and is_instance_valid(game_node.get("_mobile_pointer")) and game_node._mobile_pointer.has_method("_sync_touch_emulation"):
		game_node._mobile_pointer._sync_touch_emulation()
	_cancel_btn.grab_focus()


func _open_duel_surrender_modal() -> void :
	var title: = _tr_ui("back_duel_title", "الانسحاب من المبارزة", "Surrender Duel")
	var body: = _tr_ui("back_duel_prompt", "هل تريد الانسحاب من المبارزة والعودة للقائمة؟", "Do you want to surrender the duel and return to the menu?")
	var stay: = _tr_ui("back_duel_continue", "متابعة اللعب", "Continue Playing")
	var leave: = _tr_ui("back_duel_surrender", "انسحاب للقائمة", "Surrender to Menu")
	_open_modal("duel_surrender", title, body, stay, leave)


func _open_quit_modal() -> void :
	var title: = _tr_ui("back_exit_title", "الخروج من اللعبة", "Exit Game")
	var body: = _tr_ui("back_exit_prompt", "هل تريد الخروج من اللعبة؟", "Do you want to exit the game?")
	var stay: = _tr_ui("back_exit_stay", "البقاء", "Stay")
	var quit_lbl: = _tr_ui("back_exit_quit", "خروج", "Exit")
	_open_modal("quit_game", title, body, stay, quit_lbl)


func _on_confirm() -> void :
	var mode: = _modal_mode
	close_modal()
	if mode == "quit_game":
		var save_node: = get_node_or_null("/root/SaveData")
		if save_node != null and save_node.has_method("flush_all_pending"):
			save_node.call("flush_all_pending", "quit_modal")
		get_tree().quit()
	elif mode == "duel_surrender":
		var save_node: = get_node_or_null("/root/SaveData")
		if save_node != null and save_node.has_method("flush_all_pending"):
			save_node.call("flush_all_pending", "duel_surrender")
		var game_node: = get_node_or_null("/root/Game")
		if game_node != null:
			if is_instance_valid(game_node.get("_mobile_pointer")):
				game_node._mobile_pointer.cancel()
			var screen: Node = game_node.get("_screen")
			var g: = str(screen.get("game")) if is_instance_valid(screen) and screen.get("game") != null else str(game_node.get("current_game"))
			var audio_node: = get_node_or_null("/root/Audio")
			if audio_node != null:
				audio_node.stop_music()
			if g in ["yugi", "kaiba", "joey"]:
				game_node.open_title(g, "duel")
			else:
				game_node.open_launcher()


func _input(event: InputEvent) -> void :
	if not is_modal_open():
		return
	if event is InputEventKey and event.pressed and not event.echo:
		var code: int = event.keycode if event.keycode != 0 else event.physical_keycode
		if code in [KEY_ESCAPE, KEY_BACK] or event.is_action_pressed("ui_cancel"):
			get_viewport().set_input_as_handled()
			close_modal()


func _unhandled_input(event: InputEvent) -> void :
	if is_modal_open():
		return
	if event is InputEventKey and event.pressed and not event.echo:
		var code: int = event.keycode if event.keycode != 0 else event.physical_keycode
		if code == KEY_BACK:
			get_viewport().set_input_as_handled()
			handle_back_request()
		elif event.is_action_pressed("ui_cancel"):
			var game_node: = get_node_or_null("/root/Game")
			var screen: Node = game_node.get("_screen") if game_node != null else null
			if is_instance_valid(screen) and screen.get_script() != null:
				var sp: String = screen.get_script().resource_path
				if sp.ends_with("launcher.gd") or sp.ends_with("launcher_android.gd"):
					get_viewport().set_input_as_handled()
					handle_back_request()
				elif sp.ends_with("normal_duel.gd") or sp.ends_with("joey_native_normal.gd"):
					var d = screen.get("_duel")
					if d != null and d.dialog_open.is_empty() and d.list_open.is_empty() and (d.m.u32(10564616) & 2) == 0 and d.m.u8(10564620) < 2:
						get_viewport().set_input_as_handled()
						handle_back_request()


func handle_close_request() -> void :
	if is_modal_open():
		close_modal()
		return
	var game_node: = get_node_or_null("/root/Game")
	var screen: Node = game_node.get("_screen") if game_node != null else null
	if is_instance_valid(screen) and screen.get_script() != null:
		var sp: String = screen.get_script().resource_path
		if sp.ends_with("normal_duel.gd") or sp.ends_with("joey_native_normal.gd"):
			_open_duel_surrender_modal()
			return
	_open_quit_modal()


func handle_back_request() -> void :
	if is_modal_open():
		close_modal()
		return
	var game_node: = get_node_or_null("/root/Game")
	if game_node == null:
		_open_quit_modal()
		return
	var mp = game_node.get("_mobile_pointer")
	if is_instance_valid(mp) and mp.has_method("has_active_popup_or_bar") and mp.has_active_popup_or_bar():
		mp.cancel()
		return
	var screen: Node = game_node.get("_screen")
	if not is_instance_valid(screen) or screen.get_script() == null:
		_open_quit_modal()
		return
	var sp: String = screen.get_script().resource_path

	if sp.ends_with("launcher.gd") or sp.ends_with("launcher_android.gd"):
		var controls = screen.get("_controls")
		if is_instance_valid(controls):
			for dlg_name in ["_reset_dialog", "_reset_result", "_cloud_dialog"]:
				var dlg = controls.get(dlg_name)
				if is_instance_valid(dlg) and dlg.visible:
					dlg.hide()
					return
			if bool(controls.get("panel_open")):
				controls._open_panel(false)
				return
		_open_quit_modal()
		return

	if sp.ends_with("normal_duel.gd") or sp.ends_with("joey_native_normal.gd"):
		var duel_res = screen.get("_result")
		if is_instance_valid(duel_res):
			if duel_res.has_method("handle_back_action"):
				duel_res.call("handle_back_action")
			return
		var d = screen.get("_duel")
		if d == null:
			var audio_node: = get_node_or_null("/root/Audio")
			if audio_node != null:
				audio_node.stop_music()
			game_node.open_title(str(screen.get("game")), "duel")
			return
		var list_win = screen.get("_list_window")
		if is_instance_valid(list_win) or not d.list_open.is_empty():
			if int(d.list_open.get("mode", 0)) == 0:
				d.list_close(0)
				if is_instance_valid(list_win) and list_win.has_method("begin_close"):
					list_win.begin_close()
			else:
				screen._press_bits = int(screen._press_bits) | 256
			return
		if (d.m.u32(10564616) & 2) != 0 or d.m.u8(10564620) >= 2:
			screen._press_bits = int(screen._press_bits) | 256
			return
		_open_duel_surrender_modal()
		return

	if sp.ends_with("replay_viewer.gd"):
		var audio_node: = get_node_or_null("/root/Audio")
		if audio_node != null:
			audio_node.stop_music()
		var g: = str(screen.get("game"))
		if str(screen.get("kind")) == "tutorial" and int(screen.get("_lesson")) > 0:
			game_node.open_tutorial(g)
		else:
			game_node.open_title(g, "duel")
		return

	if sp.ends_with("deck_editor.gd"):
		var modal = screen.get("_modal")
		if is_instance_valid(modal):
			if modal.has_method("cancel"):
				modal.cancel()
			else:
				modal.queue_free()
				screen.set("_modal", null)
			return
		if screen.has_method("_leave"):
			screen._leave()
		return

	if screen.has_method("_back"):
		screen._back()
		return
	if screen.has_method("_close"):
		screen._close()
		return
	if sp.ends_with("card_list.gd"):
		var audio_node: = get_node_or_null("/root/Audio")
		if audio_node != null:
			audio_node.stop_music()
		if screen.has_method("_leave"):
			screen.call("_leave")
		else:
			var save_node: = get_node_or_null("/root/SaveData")
			if save_node != null and save_node.has_method("save"):
				save_node.call("save")
			game_node.open_title(str(screen.get("game")), "list")
		return
	if sp.ends_with("lan_connect.gd"):
		game_node.open_title(str(screen.get("game")), "duel")
		return
	if sp.ends_with("android_content_setup.gd"):
		game_node.open_launcher()
		return
	var cur: = str(game_node.get("current_game"))
	if cur in ["yugi", "kaiba", "joey"]:
		game_node.open_title(cur)
	else:
		_open_quit_modal()
