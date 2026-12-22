extends Control

signal mounted

const UI := preload("res://scripts/archive_ui.gd")
const LABEL_ITEM := &"exhibit_label"

var _label_card: Button
var _mount_point: Button
var _selected := false
var _finished := false


func setup(texture: Texture2D, title: String, description: String, complete: bool) -> void:
	custom_minimum_size.y = 340
	UI.illustration(self, texture)
	if complete:
		_show_label(title, description)
		return
	_mount_point = Button.new()
	_mount_point.text = "展台题签槽\n\n将题签拖到这里"
	_mount_point.pressed.connect(_place_selected)
	_mount_point.set_drag_forwarding(Callable(), _can_mount, _drop_label)
	UI.button_skin(_mount_point)
	_mount_point.add_theme_stylebox_override("normal", UI.frame(Color("#1b2b29d9"), UI.GOLD))
	add_child(_mount_point)
	_anchor(_mount_point, Rect2(0.60, 0.25, 0.36, 0.57))
	_label_card = Button.new()
	_label_card.text = "展品题签\n" + title
	_label_card.pressed.connect(_select_label)
	_label_card.set_drag_forwarding(_drag_label, Callable(), Callable())
	UI.button_skin(_label_card, true)
	_label_card.mouse_default_cursor_shape = Control.CURSOR_DRAG
	add_child(_label_card)
	_anchor(_label_card, Rect2(0.024, 0.72, 0.31, 0.22))


func _anchor(control: Control, rect: Rect2) -> void:
	control.anchor_left = rect.position.x
	control.anchor_top = rect.position.y
	control.anchor_right = rect.end.x
	control.anchor_bottom = rect.end.y


func _show_label(title: String, description: String) -> void:
	var panel := PanelContainer.new()
	panel.add_theme_stylebox_override("panel", UI.frame(UI.PAPER, UI.GOLD, 19, 5))
	add_child(panel)
	_anchor(panel, Rect2(0.566, 0.10, 0.394, 0.80))
	var copy := VBoxContainer.new()
	copy.add_theme_constant_override("separation", 11)
	panel.add_child(copy)
	_label(copy, title, 25)
	copy.add_child(HSeparator.new())
	var body := _label(copy, description, 18)
	body.size_flags_vertical = Control.SIZE_EXPAND_FILL
	_label(copy, "游戏撰写的展品说明 · 据浙大校报与档案馆资料", 14)


func _label(parent: Container, text: String, font_size: int) -> Label:
	var label := Label.new()
	label.text = text
	label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	label.add_theme_color_override("font_color", UI.INK)
	label.add_theme_font_size_override("font_size", font_size)
	parent.add_child(label)
	return label


func _select_label() -> void:
	_selected = not _selected
	UI.button_skin(_label_card, true, _selected)
	_mount_point.text = "展台题签槽\n\n点击放置题签" if _selected else "展台题签槽\n\n将题签拖到这里"


func _place_selected() -> void:
	if _selected:
		_place()
	else:
		_mount_point.text = "先选中左侧题签，或直接拖到这里"


func _drag_label(_position: Vector2) -> Variant:
	if _finished:
		return null
	var preview := Button.new()
	preview.text = _label_card.text
	preview.mouse_filter = Control.MOUSE_FILTER_IGNORE
	preview.size = Vector2(250, 72)
	UI.button_skin(preview, true, true)
	_label_card.set_drag_preview(preview)
	return LABEL_ITEM


func _can_mount(_position: Vector2, data: Variant) -> bool:
	return not _finished and data == LABEL_ITEM


func _drop_label(_position: Vector2, _data: Variant) -> void:
	_place()


func _place() -> void:
	_finished = true
	mounted.emit()
