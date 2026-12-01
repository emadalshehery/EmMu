extends Control

const GAME_SCENE := "res://animation/the game.tscn"
const OPTIONS_SCENE := "res://animation/options_menu.tscn"

@onready var start_button: TextureButton = $Buttons/StartButton
@onready var options_button: TextureButton = $Buttons/OptionsButton
@onready var exit_button: TextureButton = $Buttons/ExitButton

func _ready() -> void:
	for b in [start_button, options_button, exit_button]:
		MenuInput.setup(b)
	start_button.pressed.connect(_on_start_pressed)
	options_button.pressed.connect(func(): get_tree().change_scene_to_file(OPTIONS_SCENE))
	exit_button.pressed.connect(get_tree().quit)
	# only take focus when this is the real menu, not a copy placed inside another scene
	if get_parent() == get_tree().root:
		start_button.grab_focus()

func _on_start_pressed() -> void:
	var tween := create_tween()
	tween.tween_property(self, "modulate:a", 0.0, 0.3)
	tween.tween_callback(func(): get_tree().change_scene_to_file(GAME_SCENE))
