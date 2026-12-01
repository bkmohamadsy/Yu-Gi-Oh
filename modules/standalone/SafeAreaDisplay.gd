extends RefCounted





static func is_mobile_or_android() -> bool:
	return OS.has_feature("android") or OS.has_feature("mobile")


static func configure_immersive_fullscreen(window: Window = null) -> bool:
	if DisplayServer.get_name() == "headless":
		return false
	if is_mobile_or_android():
		DisplayServer.screen_set_orientation(DisplayServer.SCREEN_SENSOR_LANDSCAPE)
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_FULLSCREEN)
		if window != null:
			window.mode = Window.MODE_FULLSCREEN
		return true

	var forced_window: = ""
	var loop: = Engine.get_main_loop() as SceneTree
	if loop != null and loop.root != null:
		var paths_node: = loop.root.get_node_or_null("Paths")
		if paths_node != null and paths_node.has_method("cmdline_value"):
			forced_window = str(paths_node.cmdline_value("window"))
	if forced_window.is_empty():
		for arg: String in OS.get_cmdline_user_args():
			if arg.begins_with("--window="):
				forced_window = arg.get_slice("=", 1)
				break
	if forced_window.is_empty():
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_FULLSCREEN)
		if window != null:
			window.mode = Window.MODE_FULLSCREEN
		return true
	return false


static func compute_safe_insets(safe_rect: Rect2i, screen_size: Vector2i, viewport_size: Vector2) -> Dictionary:
	var vp_w: = maxf(viewport_size.x, 1.0)
	var vp_h: = maxf(viewport_size.y, 1.0)
	if screen_size.x <= 0 or screen_size.y <= 0 or safe_rect.size.x <= 0 or safe_rect.size.y <= 0:
		return {
			"left": 0.0, 
			"top": 0.0, 
			"right": 0.0, 
			"bottom": 0.0, 
			"safe_rect_viewport": Rect2(Vector2.ZERO, Vector2(vp_w, vp_h)), 
			"safe_rect_raw": safe_rect, 
		}
	var clamped_x: = clampi(safe_rect.position.x, 0, screen_size.x)
	var clamped_y: = clampi(safe_rect.position.y, 0, screen_size.y)
	var clamped_end_x: = clampi(safe_rect.position.x + safe_rect.size.x, clamped_x, screen_size.x)
	var clamped_end_y: = clampi(safe_rect.position.y + safe_rect.size.y, clamped_y, screen_size.y)

	var left_px: = float(clamped_x)
	var top_px: = float(clamped_y)
	var right_px: = float(screen_size.x - clamped_end_x)
	var bottom_px: = float(screen_size.y - clamped_end_y)

	var scale_x: = vp_w / float(screen_size.x)
	var scale_y: = vp_h / float(screen_size.y)

	var left: = left_px * scale_x
	var top: = top_px * scale_y
	var right: = right_px * scale_x
	var bottom: = bottom_px * scale_y

	var vp_rect: = Rect2(
		Vector2(left, top), 
		Vector2(maxf(0.0, vp_w - left - right), maxf(0.0, vp_h - top - bottom))
	)
	return {
		"left": left, 
		"top": top, 
		"right": right, 
		"bottom": bottom, 
		"safe_rect_viewport": vp_rect, 
		"safe_rect_raw": safe_rect, 
	}


static func get_current_safe_insets(viewport: Viewport = null) -> Dictionary:
	var vp_size: = viewport.get_visible_rect().size if viewport != null else Vector2(800.0, 600.0)
	if DisplayServer.get_name() == "headless":
		return compute_safe_insets(Rect2i(Vector2i.ZERO, Vector2i(vp_size)), Vector2i(vp_size), vp_size)
	var safe_rect: = DisplayServer.get_display_safe_area()
	var screen_size: = DisplayServer.window_get_size()
	if screen_size.x <= 0 or screen_size.y <= 0:
		screen_size = DisplayServer.screen_get_size(DisplayServer.window_get_current_screen())
	return compute_safe_insets(safe_rect, screen_size, vp_size)


static func refresh_and_emit(viewport: Viewport = null, tree: SceneTree = null) -> Dictionary:
	var insets: = get_current_safe_insets(viewport)
	var safe_rect: Rect2i = insets.get("safe_rect_raw", Rect2i())
	var loop: = tree if tree != null else (Engine.get_main_loop() as SceneTree)
	if loop != null and loop.root != null:
		var bus: = loop.root.get_node_or_null("EventBus")
		if bus != null:
			bus.emit_safe_area_updated(safe_rect)
	return insets


static func apply_margins_to_container(container: MarginContainer, base_margin: int = 0, viewport: Viewport = null) -> Dictionary:
	var insets: = get_current_safe_insets(viewport)
	if container != null:
		container.add_theme_constant_override("margin_left", base_margin + roundi(float(insets["left"])))
		container.add_theme_constant_override("margin_top", base_margin + roundi(float(insets["top"])))
		container.add_theme_constant_override("margin_right", base_margin + roundi(float(insets["right"])))
		container.add_theme_constant_override("margin_bottom", base_margin + roundi(float(insets["bottom"])))
	return insets


static func apply_display_and_safe_area(window: Window = null, viewport: Viewport = null, tree: SceneTree = null) -> Dictionary:
	configure_immersive_fullscreen(window)
	return refresh_and_emit(viewport, tree)


static func probe_platform_capabilities() -> Dictionary:
	return {
		"os_name": OS.get_name(), 
		"is_android": OS.has_feature("android"), 
		"is_mobile": OS.has_feature("mobile"), 
		"is_desktop": not OS.has_feature("android") and not OS.has_feature("ios"), 
		"display_driver": DisplayServer.get_name(), 
		"supports_touch": DisplayServer.is_touchscreen_available() or OS.has_feature("mobile") or OS.has_feature("android"), 
		"supports_mouse": true, 
		"supports_keyboard": true, 
		"supports_joypad": true, 
		"os_blocked": false, 
	}
