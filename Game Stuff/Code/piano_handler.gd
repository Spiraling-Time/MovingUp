extends Node2D

@onready var timer = $Timer

var difficulty = 0

var piano = preload("res://Game Stuff/Scenes/piano.tscn")

func _ready() -> void:
	timer.start()

func _on_timer_timeout(repeat:bool = true) -> void:
	var rand = randi_range(1,4)
	var new_piano = piano.instantiate()
	if rand == 1:
		new_piano.position.x = $column4.global_position.x
	elif rand == 2:
		new_piano.position.x = $column5.global_position.x
	elif rand == 3:
		new_piano.position.x = $column7.global_position.x
	elif rand == 4:
		new_piano.position.x = $column8.global_position.x
	new_piano.position.x += randi_range(20,-20)
	new_piano.position.y = get_tree().current_scene.get_node("nubert").global_position.y-200
	new_piano.rand = rand
	get_tree().current_scene.add_child(new_piano)
	if repeat and randi_range(0,1) == 0:
		await get_tree().create_timer(randi_range(1,2)).timeout
		_on_timer_timeout(false)
	timer.start(randi_range(7,11)-difficulty)
	
