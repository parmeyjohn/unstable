extends Node3D

@onready var camera_point = get_node("CameraPoint")
@onready var launcher = get_node('CameraPoint/Launcher')

func _ready():
	pass
	
	
func _process(delta):
	if Input.is_action_pressed("cam_left"):
		camera_point.rotation.y -= delta
	if Input.is_action_pressed("cam_right"):
		camera_point.rotation.y += delta
	if Input.is_action_just_pressed("left_click"):
		launcher.launch()
