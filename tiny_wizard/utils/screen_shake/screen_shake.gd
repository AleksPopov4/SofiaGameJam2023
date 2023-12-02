extends Node2D

var current_shake_priority = 0

func _ready():
	Globals.connect("CameraShake", requestCameraShake)

func move_camera(vector):
	get_parent().offset = Vector2(randf_range(-vector.x, vector.x), randf_range(-vector.y, vector.y))

func _on_Tween_tween_completed(object, key):
	current_shake_priority = 0
	
func requestCameraShake(shake_length, shake_power, shake_priority):
	create_tween().tween_method(move_camera, Vector2.ZERO, Vector2(shake_power, shake_power), shake_length)
