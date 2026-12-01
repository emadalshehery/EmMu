extends Control

const MENU_SCENE := "res://animation/main_menu.tscn"

func _ready() -> void:
	$BackButton.pressed.connect(func(): get_tree().change_scene_to_file(MENU_SCENE))
