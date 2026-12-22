extends RefCounted

const INK := Color("#1b2b29")
const PAPER := Color("#f2e3c6")
const GOLD := Color("#e8bf77")
const MUTED := Color("#bbc7b5")
const GREEN := Color("#213832")
const LINE := Color("#5a7668")


static func frame(fill: Color, edge: Color, padding := 14, radius := 8) -> StyleBoxFlat:
	var style := StyleBoxFlat.new()
	style.bg_color = fill
	style.border_color = edge
	style.set_border_width_all(1)
	style.set_corner_radius_all(radius)
	style.content_margin_left = padding
	style.content_margin_right = padding
	style.content_margin_top = padding
	style.content_margin_bottom = padding
	return style


static func button_skin(button: Button, paper := false, selected := false) -> void:
	var fill := PAPER if paper else GREEN
	var ink := INK if paper else PAPER
	var edge := GOLD if selected else (Color("#ad905e") if paper else LINE)
	button.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
	button.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	button.add_theme_font_size_override("font_size", 17)
	for color_name in ["font_color", "font_hover_color", "font_pressed_color", "font_focus_color"]:
		button.add_theme_color_override(color_name, ink)
	button.add_theme_color_override("font_disabled_color", MUTED)
	button.add_theme_stylebox_override("normal", frame(fill, edge, 8))
	button.add_theme_stylebox_override("hover", frame(fill.lightened(0.09), GOLD, 8))
	button.add_theme_stylebox_override("pressed", frame(fill.darkened(0.10), GOLD, 8))
	button.add_theme_stylebox_override("focus", frame(Color.TRANSPARENT, GOLD, 8))
	button.add_theme_stylebox_override("disabled", frame(INK, LINE.darkened(0.35), 8))


static func illustration(parent: Control, texture: Texture2D) -> TextureRect:
	var background := TextureRect.new()
	background.texture = texture
	background.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	background.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_COVERED
	background.mouse_filter = Control.MOUSE_FILTER_IGNORE
	parent.add_child(background)
	background.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	parent.clip_contents = true
	return background
