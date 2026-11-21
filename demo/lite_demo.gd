extends Node3D
## Free Smoke VFX demo: chimney smoke, smouldering ground and steam. W: wind, N: day / night,
## H or ?: help. Every key also has an on-screen button.
## Bottom right, in the button strip: a small link to the full PYROLUX page (opens in the
## browser only when clicked).

const STAGE := preload("res://demo/shared/demo_stage.gd")
const UI := preload("res://demo/shared/demo_ui.gd")
const P3: String = "res://addons/pyrolux_fx/presets/3d/"
const FULL_URL: String = "https://gennai.itch.io/pyrolux-fire-explosion-vfx"
const OPEN_URL: String = FULL_URL + "?utm_source=lite&utm_medium=demo&utm_campaign=free-smoke-vfx-godot-4"
const CORNER: float = 16.0
const FULL_TEXT: String = "Full version: PYROLUX on itch.io"
const FULL_TEXT_SHORT: String = "Full version"
const WIND: Vector3 = Vector3(2.2, 0.0, 0.6)

var stage: Node3D
var cam: Camera3D
var ui: UI
var full_button: PanelContainer
var _full_long_w: float = 0.0
var _full_short: bool = false
var _day: bool = true


func _ready() -> void:
	Pyrolux.wind = Vector3.ZERO
	stage = STAGE.new()
	add_child(stage)
	stage.call("set_daylight", true)
	var hut: Node3D = stage.call("hut", Vector3(-3.6, 0, -2.0))
	hut.name = "Hut"
	var chimney: BoxMesh = BoxMesh.new()
	chimney.size = Vector3(0.5, 1.3, 0.5)
	stage.call("add_mesh", chimney, Vector3(0.9, 3.4, 0.0), stage.call("mat", Color(0.3, 0.24, 0.21)), Vector3.ZERO, hut)
	stage.call("tree", Vector3(-7.5, 0, -4.0), 1.3)
	stage.call("tree", Vector3(6.5, 0, -5.0), 1.1)
	stage.call("rock", Vector3(5.2, 0, 0.6), 1.2)
	stage.call("rock", Vector3(2.4, 0, -1.2), 0.8)
	_add("smoke_chimney", Vector3(-2.7, 4.1, -2.0))
	_add("smoke_smoulder", Vector3(1.6, 0.0, -2.2))
	_add("smoke_steam", Vector3(4.4, 0.4, 0.6))
	cam = Camera3D.new()
	cam.fov = 58.0
	add_child(cam)
	cam.look_at_from_position(Vector3(0.4, 2.6, 10.0), Vector3(0.0, 3.7, 0.0))
	ui = UI.new()
	add_child(ui)
	ui.set_info("Free Smoke VFX", "Free sample of PYROLUX: chimney smoke, smouldering ground and steam.", "Pyrolux.spawn(self, \"smoke_chimney\", position)")
	ui.add_bar_button("Wind", "W", _toggle_wind)
	ui.add_bar_button("Day / night", "N", _toggle_day)
	ui.add_bar_gap()
	ui.add_bar_button("Help", "H", ui.show_help.bind(false))
	ui.help_heading = "Smoke demo"
	ui.help_rows = [
		{"keys": PackedStringArray(["W"]), "text": "Wind on / off (Pyrolux.wind bends every smoke column)"},
		{"keys": PackedStringArray(["N"]), "text": "Switch between day and night"},
		{"keys": PackedStringArray(["H", "?"]), "text": "Show this help again"},
		{"keys": PackedStringArray(), "text": "Bottom right button: opens the full PYROLUX page on itch.io"},
	]
	_add_full_button()
	ui.show_intro_once()


func _add(preset: String, pos: Vector3) -> void:
	var n: Node3D = (load(P3 + preset + ".tscn") as PackedScene).instantiate() as Node3D
	add_child(n)
	n.position = pos


func _unhandled_input(event: InputEvent) -> void:
	var k: InputEventKey = event as InputEventKey
	if k and k.pressed and not k.echo:
		if k.keycode == KEY_W:
			_toggle_wind()
		elif k.keycode == KEY_N:
			_toggle_day()


func _process(_delta: float) -> void:
	_place_full_button()


func _toggle_wind() -> void:
	Pyrolux.wind = Vector3.ZERO if Pyrolux.wind != Vector3.ZERO else WIND


func _toggle_day() -> void:
	_day = not _day
	stage.call("set_daylight", _day)


## A small two-line button at the right end of the bottom button strip, styled like the other
## buttons, so it covers nothing the strip does not already cover. Only a click opens the full
## pack's page in the browser; nothing pops up on its own.
func _add_full_button() -> void:
	full_button = ui.make_button(FULL_TEXT, "", _open_full, "tri_right", true)
	var l: Label = full_button.get_meta(&"label")
	l.add_theme_font_size_override(&"font_size", 16)
	l.add_theme_constant_override(&"line_spacing", -2)
	full_button.tooltip_text = FULL_URL
	full_button.set_anchors_preset(Control.PRESET_BOTTOM_RIGHT)
	full_button.grow_horizontal = Control.GROW_DIRECTION_BEGIN
	full_button.grow_vertical = Control.GROW_DIRECTION_BEGIN
	_pin_full_button(8.0)
	ui.frame.add_child(full_button)


func _pin_full_button(bottom: float) -> void:
	full_button.offset_left = -CORNER
	full_button.offset_right = -CORNER
	full_button.offset_top = -bottom
	full_button.offset_bottom = -bottom


## Sits in the strip, centred on its height. When the window is so narrow that the strip's own
## buttons reach the right end, it moves just above the strip; in a very small window it says
## only "Full version".
func _place_full_button() -> void:
	if full_button == null:
		return
	if _full_long_w <= 0.0 and not _full_short:
		_full_long_w = full_button.get_combined_minimum_size().x
	var short: bool = ui.frame.size.x - 2.0 * CORNER < _full_long_w
	if short != _full_short:
		_full_short = short
		ui.set_button_text(full_button, FULL_TEXT_SHORT if short else FULL_TEXT)
	var strip: Control = ui.bar.get_parent() as Control
	var sz: Vector2 = full_button.get_combined_minimum_size()
	var bottom: float = maxf(4.0, (strip.size.y - sz.y) * 0.5)
	var r: Rect2 = Rect2(ui.frame.size - Vector2(CORNER, bottom) - sz, sz).grow_individual(12.0, 0.0, 0.0, 0.0)
	for c in ui.bar.get_children():
		var bc: Control = c as Control
		if bc and bc.visible and Rect2(strip.position + ui.bar.position + bc.position, bc.size).intersects(r):
			bottom = strip.size.y + 8.0
			break
	if not is_equal_approx(full_button.offset_bottom, -bottom) or not is_equal_approx(full_button.offset_right, -CORNER):
		_pin_full_button(bottom)


func _open_full() -> void:
	OS.shell_open(OPEN_URL)
