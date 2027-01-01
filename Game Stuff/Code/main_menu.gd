extends Node2D

var start:bool = false

var speed = 2

func _ready() -> void:
	$CanvasLayer/InputBox.grab_focus()


func _process(delta: float) -> void:
	if $Sprite2D.position.y > 143.0:
		$Sprite2D.position.y = -143.0
		if start:
			get_tree().change_scene_to_file("res://Game Stuff/Scenes/world.tscn")
	$Sprite2D.position.y += speed

func _on_input_box_text_submitted(new_text: String) -> void:
	if new_text.to_upper() == "START":
		$CanvasLayer/InputBox.visible = false
		speed = 4
		start = true
