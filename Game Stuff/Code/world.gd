extends Node2D

const CAM_SPEED = 15.0

@onready var camera = $Camera2D

@onready var nubert = $nubert

@onready var bgHandler = $backgroundHandler
@onready var shHandler = $shelfHandler

@onready var scoreLabel = $CanvasLayer/Score


@onready var bgMusic = $AudioStreamPlayer

var prev_pos = 0

var score = 0

var done:bool = false

func _ready() -> void:	
	get_tree().paused = true
	
	scoreLabel.text = str(score)
	
	bgMusic.play()


func _process(delta: float) -> void:
	#camera
	if nubert.global_position.y - camera.global_position.y < -80:
		camera.position.y -= delta*CAM_SPEED*4
	else:
		camera.position.y -= delta*CAM_SPEED
	if camera.global_position.y - prev_pos <= -20:
		#var laps = floor(dif/-20.0)
		#for i in range(laps+1):
		prev_pos = camera.global_position.y
		await bgHandler.cam_update()
		await shHandler.cam_update()
	score = int(camera.position.y/-10)
	scoreLabel.text = str(score)


func _on_audio_stream_player_finished() -> void:
	bgMusic.play()

func game_over():
	if !done:
		done = true
		nubert.rotation_degrees = 180
		nubert.get_node("CollisionShape2D").disabled = true
		nubert.get_node("Area2D/CollisionShape2D").disabled = true
		$transition.end_game()
