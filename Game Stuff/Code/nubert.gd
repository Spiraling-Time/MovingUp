extends CharacterBody2D

var speed = 300.0
var jump_speed = -400.0

@onready var boot = $Sprite2D2

#Godot documented gravity script with modifications
func _physics_process(delta):
	# Add the gravity.
	velocity += get_gravity() * delta

	# Handle Jump.
	if Input.is_action_pressed("jump") and is_on_floor():
		velocity.y = jump_speed

	# Get the input direction.
	var direction = Input.get_axis("left", "right")
	velocity.x = direction * speed

	move_and_slide()

func _process(delta: float) -> void:
	if Input.get_axis("left", "right") > 0.0:
		boot.flip_h = true
		boot.position.x = 7.0
	elif Input.get_axis("left", "right") < 0.0:
		boot.flip_h = false
		boot.position.x = -7.0
