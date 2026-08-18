extends Node3D

@onready var ball_scene = preload("res://scenes/ball.tscn")
@onready var launcher = get_node('.')

# Called when the node enters the scene tree for the first time.
func _ready():
	# maybe use an enum here or just make objects with desired data randomly
	# call function 'generate queue'
	var queue = [[Color.BLUE, "small", "normal"], [Color.RED, "large", "bomb"]]
	var ball = ball_scene.instantiate()
	ball.position = launcher.position
	ball.freeze = true
	add_child(ball)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass

func launch():
	var ball = get_child(0)
	ball.freeze = false
	ball.apply_impulse(-ball.basis.z * 5.0)
	
