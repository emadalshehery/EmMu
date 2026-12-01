extends Control

const GAME_SCENE := "res://animation/the game.tscn"
const OPTIONS_SCENE := "res://animation/options_menu.tscn"

@onready var buttons := [$Center/Buttons/StartButton, $Center/Buttons/OptionsButton, $Center/Buttons/ExitButton]



func _ready() -> void:
	for b in buttons:
		b.pivot_offset = b.size / 2.0
		b.resized.connect(func(): b.pivot_offset = b.size / 2.0)
		b.mouse_entered.connect(_on_hover.bind(b, 1.15))
		b.mouse_exited.connect(_on_hover.bind(b, 1.0))
	$Center/Buttons/StartButton.pressed.connect(_on_start_pressed)
	$Center/Buttons/OptionsButton.pressed.connect(_on_options_pressed)
	$Center/Buttons/ExitButton.pressed.connect(_on_exit_pressed)

func _on_hover(button: TextureButton, target_scale: float) -> void:
	create_tween().tween_property(button, "scale", Vector2.ONE * target_scale, 0.1)

func _on_start_pressed() -> void:
	var start_button = $Center/Buttons/StartButton
	var tween = create_tween()
	tween.tween_property(start_button, "scale", Vector2.ONE * 1.4, 0.15)
	tween.parallel().tween_property(self, "modulate:a", 0.0, 0.3)
	tween.tween_callback(func(): get_tree().change_scene_to_file(GAME_SCENE))

func _on_options_pressed() -> void:
	get_tree().change_scene_to_file(OPTIONS_SCENE)

func _on_exit_pressed() -> void:
	get_tree().quit()
