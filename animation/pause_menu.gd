extends CanvasLayer
# Pause menu: press Esc (or Start on a gamepad) to pause, then Resume or Main Menu.

const MAIN_MENU_SCENE := "res://animation/main_menu.tscn"

@onready var resume_button: TextureButton = $Center/Buttons/ResumeButton
@onready var main_menu_button: TextureButton = $Center/Buttons/MainMenuButton

func _ready() -> void:
	# keep processing while the tree is paused, otherwise the buttons would freeze too
	process_mode = Node.PROCESS_MODE_ALWAYS
	# if the scene was reloaded while paused (e.g. a spike death), start unpaused
	get_tree().paused = false
	visible = false
	for b in [resume_button, main_menu_button]:
		MenuInput.setup(b)
	resume_button.pressed.connect(resume)
	main_menu_button.pressed.connect(_on_main_menu_pressed)

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("pause"):
		get_viewport().set_input_as_handled()
		if get_tree().paused:
			resume()
		else:
			pause()

func pause() -> void:
	get_tree().paused = true
	visible = true
	resume_button.grab_focus()   # so keyboard / gamepad can navigate right away

func resume() -> void:
	get_tree().paused = false
	visible = false

func _on_main_menu_pressed() -> void:
	get_tree().paused = false
	get_tree().change_scene_to_file(MAIN_MENU_SCENE)
