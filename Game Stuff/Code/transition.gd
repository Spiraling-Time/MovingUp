extends CanvasLayer

@onready var nubert = $"../nubert"

var done:bool = false

func _on_timer_timeout() -> void:
	get_tree().paused = false
	visible = false

func end_game():
	if !done:
		done = true
		get_tree().paused = true
		$end.play()
		while $end.get_playback_position() <= 2.4:
			nubert.position.y += 40.0
			await get_tree().process_frame
		get_tree().paused = false
		get_tree().change_scene_to_file("res://Game Stuff/Scenes/main_menu.tscn")
