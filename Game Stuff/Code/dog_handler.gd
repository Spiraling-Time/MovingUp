extends Node2D

@onready var timer = $Timer

var difficulty = 0

var dog = preload("res://Game Stuff/Scenes/dog.tscn")

func _ready() -> void:
	timer.start()

func _on_timer_timeout() -> void:
	var rand = randi_range(1,6)
	var new_dog = dog.instantiate()
	if rand == 1:
		new_dog.position.x = $column4.global_position.x
	elif rand == 2:
		new_dog.position.x = $column5.global_position.x
	elif rand == 3:
		new_dog.position.x = $column7.global_position.x
	elif rand == 4:
		new_dog.position.x = $column8.global_position.x
	else:
		new_dog.position.x = $column6.global_position.x
	new_dog.position.y = get_tree().current_scene.get_node("nubert").global_position.y-300.0
	new_dog.rand = rand
	get_tree().current_scene.add_child(new_dog)
	timer.start(randi_range(8,12)-difficulty)
	
