extends Area2D

@onready var sprite = $Sprite2D
@onready var audio = $AudioStreamPlayer2D
@onready var coli = $CollisionShape2D
var camera

var rand

var speed = 0.01

var rot = 0.0


func _ready() -> void:
	if rand != 5:
		sprite.texture = load("res://Game Stuff/Assets/pianos/piano" + str(rand) + ".png")
	else:
		sprite.texture = preload("res://Game Stuff/Assets/pianos/piano5.png")
	if rand == 1:
		audio.stream = preload("res://Game Stuff/Sound Effects/freesound_community-b6-82017.mp3")
	elif rand == 2:
		audio.stream = preload("res://Game Stuff/Sound Effects/freesound_community-c6-102822.mp3")
	elif rand == 3:
		audio.stream = preload("res://Game Stuff/Sound Effects/freesound_community-f6-102819.mp3")
	elif rand == 4:
		audio.stream = preload("res://Game Stuff/Sound Effects/freesound_community-g6-82013.mp3")
	else:
		audio.stream = preload("res://Game Stuff/Sound Effects/snd_pianonoise.wav")
		audio.volume_db = 14.0
		var rect_shape = RectangleShape2D.new()
		rect_shape.size = Vector2(55.0, 39.0)
		speed = 2
		coli.shape = rect_shape
		if randi_range(0,1) == 0:
			sprite.flip_h = true
		if randi_range(0,1) == 0:
			rot = 20.0
		else:
			rot = -20.0
	audio.play()
	camera = get_tree().current_scene.get_node("Camera2D")


func _on_area_entered(area: Area2D) -> void:
	get_tree().current_scene.game_over()

func _physics_process(delta: float) -> void:
	position.y += 0.5+speed
	speed += 0.01
	sprite.rotation_degrees += rot
	coli.rotation_degrees += rot
	if global_position.y-132.0 > camera.global_position.y:
		queue_free()
