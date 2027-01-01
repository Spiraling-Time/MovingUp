extends CharacterBody2D

const MAX_SPEED = 400
const FRICTION = 1500

var acceleration = 20.0#400.0 #speed 300
var jump_speed = -200.0

var speed_mod = 0.0

var direction = 0.0

@onready var boot = $Sprite2D2
@onready var timer = $pressed
@onready var camera = $"../Camera2D"

#Godot documented gravity script with modifications
func _physics_process(delta):
	# Add the gravity.
	velocity += get_gravity() * delta

	## Handle Jump.
	#if Input.is_action_pressed("jump") and is_on_floor():
		#velocity.y = jump_speed
#
	## Get the input direction.
	#var direction = Input.get_axis("left", "right")
	
	
	if direction != 0:
		velocity.x = move_toward(velocity.x, direction * MAX_SPEED, (acceleration * delta)+speed_mod)
		if direction == 1:
			boot.flip_h = true
			boot.position.x = 7.0
		else:
			boot.flip_h = false
			boot.position.x = -7.0
	else:
		velocity.x = move_toward(velocity.x, 0.0, FRICTION * delta)
	move_and_slide()
	if global_position.y-132.0 > camera.global_position.y:
		get_tree().current_scene.get_node("transition").end_game()

func _on_pressed_timeout() -> void:
	direction = 0.0
	speed_mod = 0.0
