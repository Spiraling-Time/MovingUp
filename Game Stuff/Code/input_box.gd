extends LineEdit

var words: String = "res://Game Stuff/nubert - Sheet1.csv"

@onready var nubert = $"../../nubert"

func _ready() -> void:
	grab_focus()

func _check_dict(direction: String, word: String) -> Array:
	var file: FileAccess = FileAccess.open(words, FileAccess.READ)
	
	if not file:
		print("Error opening file: ", FileAccess.get_open_error())
		return[false,false, ""]
	
	var has_word:bool = false
	var right_type:bool = false

		
	while !file.eof_reached():
		var line_data: PackedStringArray = file.get_csv_line()
		if line_data.size() < 2:
			continue

		if line_data[1].to_upper() == (word):
			has_word = true
			var type = line_data[0].to_upper()
			if type == "JUMP" or (type == "NO_JUMP" and (direction == "LEFT" or direction == "RIGHT")):
				right_type = true
			return[has_word, right_type, type]
	return[has_word, right_type, ""]


func _on_focus_exited() -> void:
	grab_focus()


func _on_text_submitted(new_text: String) -> void:
	var new_words = new_text.to_upper()
	new_words = new_words.split(" ", false)
	var length = new_words.size()
	if length == 2:
		var action1 = new_words[0]
		var direction1 = new_words[1]
		if _check_dict(direction1, action1) == [true,true, "JUMP"]:
			if nubert.is_on_floor():
				if direction1 == "LEFT" or direction1 == "RIGHT":
					nubert.velocity.y = nubert.jump_speed-(action1.replace(" ", "").length()*60)
				else:
					nubert.velocity.y = nubert.jump_speed-(action1.replace(" ", "").length()*80)
		if direction1 == "LEFT":
			nubert.direction = -1.0
			nubert.speed_mod = action1.replace(" ", "").length()*2
			nubert.timer.start()
		if direction1 == "RIGHT":
			nubert.direction = 1.0
			nubert.speed_mod = action1.replace(" ", "").length()*2
			nubert.timer.start()
		text = ""
	new_placeholder()

func new_placeholder():
	var file: FileAccess = FileAccess.open(words, FileAccess.READ)
	
	if not file:
		print("Error opening file: ", FileAccess.get_open_error())
		return[false,false, ""]
	
	var length = file.get_as_text().count(",")
	file.seek(0)
	var rand = randi_range(0,length-1)
	var count = 0
	
	while !file.eof_reached():

		var line_data: PackedStringArray = file.get_csv_line()
		if count == rand:
			var dir
			if line_data[0].to_upper() == "NO_JUMP" or randi_range(0,1) == 0:
				if randi_range(0,1) == 0:
					dir = "Left"
				else:
					dir = "Right"
			else:
				dir = "Up"
					
			placeholder_text = "Try " +line_data[1] + " " + dir
			break
		count += 1
		
