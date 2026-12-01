extends CanvasLayer
# Pause menu: press Esc (or Start on a gamepad) to pause, then Continue or Exit.

@onready var continue_button: Button = $Center/Buttons/ContinueButton
@onready var exit_button: Button = $Center/Buttons/ExitButton

func _ready() -> void:
	# keep processing while the tree is paused, otherwise the buttons would freeze too
	process_mode = Node.PROCESS_MODE_ALWAYS
	# if the scene was reloaded while paused (e.g. a spike death), start unpaused
	get_tree().paused = false
	visible = false
	continue_button.pressed.connect(resume)
	exit_button.pressed.connect(_on_exit_pressed)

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
	continue_button.grab_focus()   # so keyboard / gamepad can navigate right away

func resume() -> void:
	get_tree().paused = false
	visible = false

func _on_exit_pressed() -> void:
	get_tree().quit()
