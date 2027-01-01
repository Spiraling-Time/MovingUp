extends Node2D

@onready var sprite = $Sprite2D
@onready var audio = $AudioStreamPlayer2D
var camera

var rand

var speed = 0.5

var dir = randi_range(0,1)
var spin

func _ready() -> void:
	audio.play()
	camera = get_tree().current_scene.get_node("Camera2D")
	if dir == 0:
		sprite.flip_h = true
		spin = -20.0
	else: spin = 20.0




func _physics_process(delta: float) -> void:
	position.y += speed
	speed += 0.01
	rotation_degrees += spin
	
	if global_position.y-132.0 > camera.global_position.y:
		var new_piano = get_tree().current_scene.get_node("PianoHandler").piano.instantiate()
		new_piano.position.x = position.x
		new_piano.position.y = get_tree().current_scene.get_node("nubert").global_position.y-200
		new_piano.rand = 5
		get_tree().current_scene.add_child(new_piano)
		queue_free()
