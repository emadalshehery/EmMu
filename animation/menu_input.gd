class_name MenuInput
# Shared menu helper: hover/focus highlight + controller X acts like a left click.

const HOVER_SCALE := 1.15
const HOVER_BRIGHTNESS := 1.25

static func setup(button: BaseButton) -> void:
	# the mouse just moves focus, so mouse and controller share one highlight
	button.mouse_entered.connect(button.grab_focus)
	button.focus_entered.connect(_highlight.bind(button, true))
	button.focus_exited.connect(_highlight.bind(button, false))
	button.gui_input.connect(_on_gui_input.bind(button))

static func _highlight(button: BaseButton, on: bool) -> void:
	var b := HOVER_BRIGHTNESS if on else 1.0
	var tween := button.create_tween().set_parallel()
	tween.tween_property(button, "scale", Vector2.ONE * (HOVER_SCALE if on else 1.0), 0.1)
	tween.tween_property(button, "modulate", Color(b, b, b, 1.0), 0.1)

# X on Xbox = JOY_BUTTON_X, X (cross) on PlayStation = JOY_BUTTON_A
static func _on_gui_input(event: InputEvent, button: BaseButton) -> void:
	if event is InputEventJoypadButton and event.pressed and event.button_index in [JOY_BUTTON_A, JOY_BUTTON_X]:
		button.accept_event()
		button.pressed.emit()
