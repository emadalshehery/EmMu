extends CharacterBody2D
 
class_name Player
 
@onready var animated_sprite = $AnimatedSprite2D
@onready var dash : GPUParticles2D = $DashParticles
@onready var old_checkpoint_zone = get_node_or_null("../RichTextLabel3")
 
var speed = 125.0
var gravity = 900
 
#jump
var JumpPower = -275.0
var JumpsMade = 0
 
#dash
var DashSpeed = 500
var Dash = false
var CanDash = true
 
#wall jump
var WallSlideSpeed = 50.0
var WallJumpPush = 160.0
var WallJumpLock = 0.2
var WallJumping = false
var HasWallJump = false
 
func grant_wall_jump() -> void:
	HasWallJump = true
	Abilities.has_wall_jump = true
 
func _ready() -> void:
	if Abilities.has_wall_jump:
		HasWallJump = true
	if Abilities.checkpoint != null:
		global_position = Abilities.checkpoint
 
func _physics_process(delta):

	#back near RichTextLabel3 -> go back to the old (start) checkpoint
	if Abilities.checkpoint != null and old_checkpoint_zone and old_checkpoint_zone.get_global_rect().grow(64).has_point(global_position):
		Abilities.checkpoint = null
 
	if Input.is_action_pressed("camera_down"):
		$Camera2D.position.y = -100
	elif Input.is_action_pressed("camera_up"):
		$Camera2D.position.y = 75
	elif Input.is_action_pressed("camera_left"):
		$Camera2D.position.x = -100
	elif Input.is_action_pressed("camera_right"):
		$Camera2D.position.x = 100
	else:
		$Camera2D.position.x = 0
		$Camera2D.position.y = -22
	
	#gravity
	if not is_on_floor():
		velocity.y += gravity * delta
	else :
		JumpsMade = 0
 
	#wall slide
	if HasWallJump and is_on_wall_only() :
		velocity.y = minf(velocity.y, WallSlideSpeed)
 
	#get the direction
	var direction = Input.get_axis("move_left", "move_right")
	
	# jump
	if Input.is_action_just_released("jump") and velocity.y < 0:
		velocity.y = JumpPower / 4
 
	if Input.is_action_just_pressed("jump") :
		if HasWallJump and is_on_wall_only() :
			var away = get_wall_normal().x
			velocity = Vector2(away * WallJumpPush, JumpPower)
			animated_sprite.flip_h = away < 0
			JumpsMade = 1
			WallJumping = true
			$WallJumpTimer.start(WallJumpLock)
		elif is_on_floor() || JumpsMade < 2:
			velocity.y = JumpPower
			JumpsMade += 1
 
	#apply movment (paused briefly after a wall jump so the push isn't cancelled)
	if not WallJumping :
		if direction :
			velocity.x = direction * speed
		else :
			velocity.x = move_toward(velocity.x, 0, speed)
 
	#dash
	if Input.is_action_pressed("dash") and CanDash :
		Dash = true
		CanDash = false
		$DashTimer.start()
		$DashAgainTimer.start()
		var gravity = 0
	if Input.is_action_pressed("dash") and Input.is_action_pressed("jump") and CanDash :
		Dash = true
		CanDash = false
		$DashTimer.start()
		$DashAgainTimer.start()
	if direction :
		if Dash :
			velocity.x = direction * DashSpeed
			dash.emitting = true
		elif Dash :
			velocity.y = direction * DashSpeed
			dash.emitting = true
		else :
			dash.emitting = false
	dash.scale.x = -1 if direction < 0 else 1
 
#flip the sprite
	if direction > 0 and not WallJumping:
		animated_sprite.flip_h = false
	elif direction < 0 and not WallJumping:
		animated_sprite.flip_h = true
		
 
#play animations
	if is_on_floor():
		if direction == 0 :
			animated_sprite.play("idle")
		else :
			animated_sprite.play("walk")
	elif HasWallJump and is_on_wall_only() and velocity.y > 0 :
		animated_sprite.play("wall slide")
	elif (Input.is_action_pressed("jump") and JumpsMade == 2) :
		animated_sprite.play("jump")
	else:
		animated_sprite.play("fall")
 
	move_and_slide()
 
func _on_dash_timer_timeout() -> void:
	Dash = false 
 
 
func _on_dash_again_timer_timeout() -> void:
	CanDash = true
 
 
func _on_wall_jump_timer_timeout() -> void:
	WallJumping = false
