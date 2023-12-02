extends Node2D

var speed = 300
@export var max_distance = 100
@export var followPosition : Marker2D

func _ready():
	randomize()
	set_as_top_level(true)
	speed = randi_range(400, 500)
	global_position = followPosition.global_position

func _process(delta):
	var desired_velocity = followPosition.global_position - global_position
	var distance = desired_velocity.length()

	var fraction = distance / max_distance
	var modified_speed = lerp(0, speed, fraction)

	desired_velocity = desired_velocity.normalized() * modified_speed
	global_position += desired_velocity * delta

