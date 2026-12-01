extends RefCounted



const GOLD: = Color(1.0, 0.82, 0.3)
const GOLD_LIGHT: = Color(1.0, 0.95, 0.7)
const OUTLINE: = Color(0.35, 0.08, 0.02)
const BACKGROUND: = Color(0.075, 0.05, 0.06)
const DANGER: = Color(0.2, 0.035, 0.03)
const TITLE_HEIGHT: = 46
const CLOSE_SVG: = "<svg xmlns='http://www.w3.org/2000/svg' width='24' height='24' viewBox='0 0 24 24' fill='none' stroke='#%s' stroke-width='2.4' stroke-linecap='round'><line x1='18' y1='6' x2='6' y2='18'/><line x1='6' y1='6' x2='18' y2='18'/></svg>"
const RADIO_ON_SVG: = "<svg xmlns='http://www.w3.org/2000/svg' width='18' height='18' viewBox='0 0 18 18'><circle cx='9' cy='9' r='7' fill='none' stroke='#%s' stroke-width='2'/><circle cx='9' cy='9' r='3.6' fill='#%s'/></svg>"
const RADIO_OFF_SVG: = "<svg xmlns='http://www.w3.org/2000/svg' width='18' height='18' viewBox='0 0 18 18'><circle cx='9' cy='9' r='7' fill='none' stroke='#%s' stroke-opacity='0.75' stroke-width='1.8'/></svg>"

static var _theme: Theme



static func apply(dialog: AcceptDialog, danger: = false) -> void :
	dialog.theme = theme()
	var loop: = Engine.get_main_loop() as SceneTree
	var bridge: = loop.root.get_node_or_null("LocalizationBridge") if loop != null and loop.root != null else null
	var is_ar: bool = bridge != null and bridge.is_arabic()
	if dialog.has_method("set_layout_direction"):
		dialog.call("set_layout_direction", Window.LAYOUT_DIRECTION_RTL if is_ar else Window.LAYOUT_DIRECTION_LTR)
	if is_ar:
		var ar_font: Font = bridge.get_arabic_font(true)
		if ar_font != null:
			dialog.add_theme_font_override("title_font", ar_font)
	else:
		dialog.remove_theme_font_override("title_font")
	for child in dialog.get_children(true):
		if child is Control:
			child.layout_direction = Control.LAYOUT_DIRECTION_RTL if is_ar else Control.LAYOUT_DIRECTION_LTR
			if child is Button and bridge != null:
				bridge.apply_rtl_control(child, is_ar)
	var lbl: = dialog.get_label()
	if lbl != null and bridge != null:
		bridge.apply_rtl_control(lbl, is_ar)
	var btns: Array = [dialog.get_ok_button()]
	if dialog is ConfirmationDialog:
		btns.append((dialog as ConfirmationDialog).get_cancel_button())
	for btn in btns:
		if btn != null and bridge != null:
			bridge.apply_rtl_control(btn, is_ar)

	dialog.transparent_bg = true
	dialog.get_ok_button().focus_mode = Control.FOCUS_ALL
	if danger:
		for state in ["normal", "hover", "pressed"]:
			var style: = _button(state)
			style.bg_color = DANGER.lightened(0.12) if state != "normal" else DANGER
			dialog.get_ok_button().add_theme_stylebox_override(state, style)


static func theme() -> Theme:
	if _theme != null:
		return _theme
	var mobile: = OS.has_feature("mobile") or Paths.cmdline_value("mobile-controls") == "true"
	_theme = Theme.new()
	_theme.default_font_size = 17

	var border: = StyleBoxFlat.new()
	border.bg_color = BACKGROUND
	border.border_color = GOLD.darkened(0.15)
	border.set_border_width_all(2)
	border.set_corner_radius_all(14)
	border.shadow_color = Color(0, 0, 0, 0.6)
	border.shadow_size = 18
	border.shadow_offset = Vector2(0, 6)
	border.expand_margin_left = 14
	border.expand_margin_right = 14
	border.expand_margin_bottom = 14
	border.expand_margin_top = TITLE_HEIGHT + 6
	border.anti_aliasing = true
	_theme.set_stylebox("embedded_border", "Window", border)
	_theme.set_stylebox("embedded_unfocused_border", "Window", border)
	_theme.set_constant("title_height", "Window", TITLE_HEIGHT)
	_theme.set_color("title_color", "Window", GOLD)
	_theme.set_font_size("title_font_size", "Window", 21)
	_theme.set_constant("title_outline_size", "Window", 6)
	_theme.set_color("title_outline_modulate", "Window", OUTLINE)
	_theme.set_icon("close", "Window", _close_icon(GOLD))
	_theme.set_icon("close_pressed", "Window", _close_icon(GOLD_LIGHT))
	_theme.set_constant("close_h_offset", "Window", 22)
	_theme.set_constant("close_v_offset", "Window", 32)

	var panel: = StyleBoxFlat.new()
	panel.bg_color = BACKGROUND
	panel.border_color = Color(GOLD, 0.22)
	panel.set_border_width_all(1)
	panel.set_corner_radius_all(9)
	panel.set_content_margin_all(18)
	panel.content_margin_bottom = 14
	panel.anti_aliasing = true
	_theme.set_stylebox("panel", "AcceptDialog", panel)
	_theme.set_constant("buttons_separation", "AcceptDialog", 16)
	_theme.set_constant("buttons_min_width", "AcceptDialog", 128)
	_theme.set_constant("buttons_min_height", "AcceptDialog", 48 if mobile else 38)
	_theme.set_color("font_color", "Label", GOLD_LIGHT)
	_theme.set_color("font_outline_color", "Label", Color(0, 0, 0, 0.7))
	_theme.set_constant("outline_size", "Label", 3)
	_theme.set_constant("line_spacing", "Label", 4)
	for state in ["normal", "hover", "pressed", "focus", "disabled"]:
		_theme.set_stylebox(state, "Button", _button(state))
	_theme.set_color("font_color", "Button", GOLD_LIGHT)
	_theme.set_color("font_hover_color", "Button", Color.WHITE)
	_theme.set_color("font_pressed_color", "Button", Color.WHITE)
	_theme.set_color("font_focus_color", "Button", Color.WHITE)
	_theme.set_color("font_disabled_color", "Button", Color(GOLD_LIGHT, 0.35))
	_theme.set_font_size("font_size", "Button", 16)
	return _theme


static func _button(state: String) -> StyleBoxFlat:
	var style: = StyleBoxFlat.new()
	style.bg_color = Color(0.11, 0.075, 0.12, 0.96) if state in ["hover", "pressed"] else Color(0.035, 0.025, 0.03)
	style.border_color = Color(GOLD, 0.25) if state == "disabled" else (Color(GOLD, 0.35) if state == "normal" else GOLD)
	style.draw_center = state != "focus"
	style.set_border_width_all(2 if state == "focus" else 1)
	style.set_corner_radius_all(7)
	style.anti_aliasing = true
	style.content_margin_left = 16
	style.content_margin_right = 16
	style.content_margin_top = 7
	style.content_margin_bottom = 7
	return style


static func _close_icon(color: Color) -> ImageTexture:
	var image: = Image.new()
	image.load_svg_from_string(CLOSE_SVG % color.to_html(false), 0.9)
	return ImageTexture.create_from_image(image)


static func _svg_icon(svg: String, scale: = 1.0) -> ImageTexture:
	var image: = Image.new()
	image.load_svg_from_string(svg, scale)
	return ImageTexture.create_from_image(image)


static func style_option_button(btn: OptionButton) -> void :
	if btn == null:
		return
	var mobile: = OS.has_feature("mobile") or Paths.cmdline_value("mobile-controls") == "true"
	btn.add_theme_color_override("font_color", GOLD_LIGHT)
	btn.add_theme_color_override("font_hover_color", Color.WHITE)
	btn.add_theme_color_override("font_pressed_color", Color.WHITE)
	btn.add_theme_color_override("font_focus_color", Color.WHITE)
	btn.add_theme_color_override("font_disabled_color", Color(GOLD_LIGHT, 0.35))
	btn.add_theme_font_size_override("font_size", 17 if mobile else 15)
	for state in ["normal", "hover", "pressed", "focus", "disabled"]:
		var st: = StyleBoxFlat.new()
		st.bg_color = Color(0.13, 0.09, 0.14, 0.96) if state in ["hover", "pressed"] else Color(0.065, 0.045, 0.08, 0.95)
		st.border_color = Color(GOLD, 0.25) if state == "disabled" else (Color(GOLD, 0.55) if state == "normal" else GOLD)
		st.draw_center = state != "focus"
		st.set_border_width_all(2 if state == "focus" else 1)
		st.set_corner_radius_all(8)
		st.anti_aliasing = true
		st.content_margin_left = 14
		st.content_margin_right = 14
		st.content_margin_top = 8 if mobile else 6
		st.content_margin_bottom = 8 if mobile else 6
		btn.add_theme_stylebox_override(state, st)
	var popup: = btn.get_popup()
	if popup == null:
		return
	popup.transparent_bg = true
	var p_panel: = StyleBoxFlat.new()
	p_panel.bg_color = Color(0.075, 0.05, 0.06, 0.98)
	p_panel.border_color = GOLD
	p_panel.set_border_width_all(2)
	p_panel.set_corner_radius_all(10)
	p_panel.shadow_color = Color(0, 0, 0, 0.65)
	p_panel.shadow_size = 12
	p_panel.content_margin_left = 10
	p_panel.content_margin_right = 10
	p_panel.content_margin_top = 8
	p_panel.content_margin_bottom = 8
	p_panel.anti_aliasing = true
	popup.add_theme_stylebox_override("panel", p_panel)
	var p_hover: = StyleBoxFlat.new()
	p_hover.bg_color = Color(0.24, 0.17, 0.07, 0.98)
	p_hover.border_color = GOLD
	p_hover.set_border_width_all(1)
	p_hover.set_corner_radius_all(6)
	p_hover.content_margin_left = 6
	p_hover.content_margin_right = 6
	p_hover.content_margin_top = 4
	p_hover.content_margin_bottom = 4
	p_hover.anti_aliasing = true
	popup.add_theme_stylebox_override("hover", p_hover)
	popup.add_theme_color_override("font_color", Color.WHITE)
	popup.add_theme_color_override("font_hover_color", GOLD_LIGHT)
	popup.add_theme_color_override("font_accelerator_color", GOLD_LIGHT)
	popup.add_theme_color_override("font_disabled_color", Color(0.55, 0.55, 0.55, 0.45))
	popup.add_theme_font_size_override("font_size", 18 if mobile else 15)
	popup.add_theme_constant_override("v_separation", 14 if mobile else 8)
	popup.add_theme_constant_override("h_separation", 10)
	popup.add_theme_constant_override("item_start_padding", 8)
	popup.add_theme_constant_override("item_end_padding", 8)
	var gold_hex: = GOLD.to_html(false)
	var light_hex: = GOLD_LIGHT.to_html(false)
	popup.add_theme_icon_override("radio_checked", _svg_icon(RADIO_ON_SVG % [gold_hex, light_hex]))
	popup.add_theme_icon_override("radio_unchecked", _svg_icon(RADIO_OFF_SVG % gold_hex))
	var loop: = Engine.get_main_loop() as SceneTree
	var bridge: = loop.root.get_node_or_null("LocalizationBridge") if loop != null and loop.root != null else null
	if bridge != null:
		var multi_font: Font = bridge.get_arabic_font(false)
		if multi_font != null:
			btn.add_theme_font_override("font", multi_font)
			popup.add_theme_font_override("font", multi_font)
