extends Node
## Ajustes para la versión de navegador (itch.io). En PC y Android no hace nada.
## - El navegador solo captura el mouse tras un clic: se recaptura al hacer clic.
## - No hay fuentes del sistema: se añade una fuente propia con los símbolos del radar.
## - «Salir» no puede cerrar una pestaña: se ocultan esos botones.

const SYMBOLS_FONT_PATH := "res://resources/fonts/resonance_symbols.ttf"

var _hint_layer: CanvasLayer


func _ready() -> void:
	if not OS.has_feature("web"):
		return
	process_mode = Node.PROCESS_MODE_ALWAYS
	var base_font := ThemeDB.fallback_font
	var fallbacks := base_font.fallbacks
	fallbacks.append(load(SYMBOLS_FONT_PATH) as Font)
	base_font.fallbacks = fallbacks
	get_tree().node_added.connect(_on_node_added)
	for button in get_tree().root.find_children("ExitButton", "Button", true, false):
		button.hide()
	_create_hint()


func _on_node_added(node: Node) -> void:
	if node is Button and node.name == &"ExitButton":
		node.hide()


func _create_hint() -> void:
	_hint_layer = CanvasLayer.new()
	_hint_layer.layer = 90
	var hint := Label.new()
	hint.text = "Haz clic para mover la cámara  ·  P para pausar"
	hint.set_anchors_and_offsets_preset(Control.PRESET_CENTER_TOP, Control.PRESET_MODE_MINSIZE, 130)
	hint.grow_horizontal = Control.GROW_DIRECTION_BOTH
	hint.add_theme_font_size_override("font_size", 22)
	hint.add_theme_color_override("font_outline_color", Color.BLACK)
	hint.add_theme_constant_override("outline_size", 8)
	_hint_layer.add_child(hint)
	_hint_layer.hide()
	add_child(_hint_layer)


func _process(_delta: float) -> void:
	if _hint_layer != null:
		_hint_layer.visible = _needs_capture()


func _input(event: InputEvent) -> void:
	if _hint_layer == null:
		return
	if event is InputEventMouseButton and event.pressed and event.device != InputEvent.DEVICE_ID_EMULATION and _needs_capture():
		Input.mouse_mode = Input.MOUSE_MODE_CAPTURED


func _needs_capture() -> bool:
	if get_tree().paused or Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
		return false
	if get_node("/root/ControlSettings").touch_enabled():
		return false
	var player := get_tree().get_first_node_in_group("player")
	return player != null and not bool(player.get("controls_frozen")) and not bool(player.get("is_dead"))
