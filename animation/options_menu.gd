extends Control

const MENU_SCENE := "res://animation/main_menu.tscn"

func _ready() -> void:
	create_tween().tween_property($Background, "modulate:a", 0.5, 0.3)
	MenuInput.setup($BackButton)
	$BackButton.pressed.connect(_back)
	$BackButton.grab_focus()

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_cancel"):
		_back()

func _back() -> void:
	get_tree().change_scene_to_file(MENU_SCENE)
