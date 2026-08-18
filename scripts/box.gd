extends Node3D

@onready var camera_p
@onready var ball_scene = preload("res://scenes/ball.tscn")
@onready var spawn_location = get_node("SpawnPath/SpawnLocation")
@onready var colors = [Color.ORANGE_RED, Color.DEEP_SKY_BLUE, Color.MEDIUM_VIOLET_RED, 
						Color.CHARTREUSE, Color.GOLD]
func _ready():
	spawn_orbs()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if Input.is_action_just_pressed("right_click"):
		spawn_orbs()
	
		

func spawn_orbs():
	for i in range(5):
		var ball = ball_scene.instantiate().duplicate()
		# TODO: put this into the ball's constructor
		ball.get_child(0).mesh.material.albedo_color = colors[randi_range(0, len(colors) - 1)]
		spawn_location.progress_ratio = randf()
		ball.position = spawn_location.position
		ball.position.y = 1
		add_child(ball)
