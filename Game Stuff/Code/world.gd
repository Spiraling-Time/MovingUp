extends Node2D

@onready var camera = $Camera2D

@onready var nubert = $nubert

@onready var bgHandler = $backgroundHandler
@onready var shHandler = $shelfHandler

var prev_pos = 0

func _ready() -> void:
	randomize()


func _physics_process(delta: float) -> void:
	if nubert.global_position.y - camera.global_position.y < -80:
		camera.position.y -= delta*120.0
	else:
		camera.position.y -= delta*60.0
	if camera.global_position.y - prev_pos <= -20:
		prev_pos = camera.global_position.y
		bgHandler.cam_update()
		shHandler.cam_update()
