extends Node2D

var bookshelf = preload("res://Game Stuff/Scenes/bookshelf.tscn")

var camera

var highestShelf = 1000

var row_count = 0

@export var type: String

func _ready() -> void:
	camera = get_tree().current_scene.get_node("Camera2D")
	#Setup
	if type == "background":
		for i in range(15):
			await create_shelves(140) 
	elif type == "shelf":
		await create_shelves(80, false, true)
		for i in range(14):
			await create_shelves(140) 

func create_shelves(y, highest: bool = true, all: bool = false):
	row_count += 1
	var childs = get_children()
	#Standing shelf setup
	var numbers = []
	var count = 0
	var rand = []
	#Create a random amount of Standing shelves, ensuring a center one. Max 3 shelves
	if type == "shelf" and !all: 
		for i in range(8):
			numbers.append(i)
		if randi_range(0,1) == 0:
			for i in randi_range(1,3):
				rand.append(numbers.pop_at(randi() % numbers.size()))
		else:
			rand.append(numbers.pop_at(randi() % numbers.size()))
		rand.append(randi_range(2,6))
	#finish up standing shelf logic and make it whatever is spawned is spawned correctly
	for children in childs:
		if type == "shelf" and !all:
			if rand.find(count) == -1:
				count += 1
				continue
		count += 1
		#shelfs are spaced in 20s
		var pos = (row_count*-20)+y
		#if offscreen or already spawned there, don't do it again
		if (pos - camera.global_position.y > 120 or pos > highestShelf and type == "background" or
		pos >= highestShelf and type == "shelf"):
			continue
		else:
			#Make spawned things align correctly so overlap isn't bad
			var new_bookshelf = bookshelf.instantiate()
			new_bookshelf.position.y = pos
			new_bookshelf.modulate.a = 0.0
			children.add_child(new_bookshelf)
			children.move_child(new_bookshelf, 0)
			if highest:
				#if type == "background": children.highest_shelf = min(children.highest_shelf, pos)
				#elif type == "shelf": highestShelf = min(highestShelf, pos)
				highestShelf = min(highestShelf, pos)
			new_bookshelf.run(type)
	#Make spawned things align correctly so overlap isn't bad
	await get_tree().process_frame
	for children in childs:
		if children.get_child_count() > 0:
			children.get_child(0).modulate.a = 1.0

func cam_update():
		if type == "background": await create_shelves(140)
		#Spawn hopefully enough shelves
		elif type == "shelf": await create_shelves(140)
		#Clear useless shelves offscreen below. Hopefully works
		for children in get_children():
			for childs in children.get_children():
				if childs.global_position.y -200 > camera.global_position.y:
					childs.queue_free()
