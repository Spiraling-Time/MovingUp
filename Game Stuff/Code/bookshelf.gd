extends Node2D

var top = preload("res://Game Stuff/Scenes/bookshelftop.tscn")
var middle1 = preload("res://Game Stuff/Scenes/bookshelfmiddle1.tscn")
var middle2 = preload("res://Game Stuff/Scenes/bookshelfmiddle2.tscn")
var middle3 = preload("res://Game Stuff/Scenes/bookshelfmiddle3.tscn")

var camera

var parent

func _ready() -> void:
	parent = get_parent()
	camera = get_tree().current_scene.get_node("Camera2D")
	

func run(type):
	if type == "background":
		var pos = global_position.y
		#Make background run smoothly and efficiently hopefully
		var rand = randi_range(1,3)
		var new_middle = get("middle" + str(rand)).instantiate()
		add_child(new_middle)
		
	elif type == "shelf":
		var new_top = top.instantiate()
		add_child(new_top)

 #or
			#global_position.y >= parent.highest_shelf
