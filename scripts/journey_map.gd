extends Control

signal location_selected(id: String)

const UI := preload("res://scripts/archive_ui.gd")

var _pins: Array
var _buttons: Array[Button] = []
var _marked: Dictionary
var _route_start := ""


func setup(texture: Texture2D, pins: Array, marked: Dictionary, route_start := "") -> void:
	_pins = pins
	_route_start = route_start
	custom_minimum_size = Vector2(535, 380)
	size_flags_horizontal = Control.SIZE_EXPAND_FILL
	UI.illustration(self, texture).show_behind_parent = true
	for pin: Dictionary in _pins:
		var button := Button.new()
		button.size = Vector2(150, 49)
		button.pressed.connect(func() -> void: location_selected.emit(pin["id"]))
		add_child(button)
		_buttons.append(button)
	refresh(marked)
	resized.connect(_layout)
	_layout()


func refresh(marked: Dictionary) -> void:
	_marked = marked
	for index in _pins.size():
		var pin: Dictionary = _pins[index]
		var visited := _marked.has(pin["id"])
		_buttons[index].text = pin["name"] + ("  ✓" if visited else "")
		UI.button_skin(_buttons[index], visited, visited)
	queue_redraw()


func _layout() -> void:
	for index in _pins.size():
		var point: Vector2 = _pins[index]["point"]
		_buttons[index].position = size * point - Vector2(_buttons[index].size.x * 0.5, 63)
	queue_redraw()


func _draw() -> void:
	if _pins.is_empty():
		return
	draw_rect(Rect2(Vector2.ZERO, size), Color("#1a2d2d2b"))
	draw_rect(Rect2(Vector2.ONE, size - Vector2(2, 2)), UI.GOLD.darkened(0.18), false, 2)
	if not _route_start.is_empty():
		var origin := Vector2.ZERO
		for pin: Dictionary in _pins:
			if pin["id"] == _route_start:
				origin = size * Vector2(pin["point"])
		for pin: Dictionary in _pins:
			if pin["id"] != _route_start and _marked.has(pin["id"]):
				var finish: Vector2 = size * Vector2(pin["point"])
				var bend := origin.lerp(finish, 0.52) + Vector2(0, 38)
				var curve := Curve2D.new()
				curve.add_point(origin, Vector2.ZERO, Vector2(-60, 55))
				curve.add_point(bend, Vector2(70, 10), Vector2(-70, -10))
				curve.add_point(finish, Vector2(55, 40))
				draw_polyline(curve.tessellate(), UI.INK, 7, true)
				draw_polyline(curve.tessellate(), UI.GOLD, 3, true)
	for pin: Dictionary in _pins:
		var point: Vector2 = size * Vector2(pin["point"])
		draw_circle(point, 9, UI.INK, true, -1, true)
		draw_circle(point, 6, UI.GOLD if _marked.has(pin["id"]) else UI.PAPER, true, -1, true)
