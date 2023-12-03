extends Node2D

var player = null

@onready var DRONE_SCENE = preload("res://tiny_wizard/pets/drone.tscn")

func take_Drone():
	var drone = DRONE_SCENE.instantiate()
	drone.followPosition = player.PetsPosition.get_available_drone()
	if drone.followPosition:
		player.get_node("Pets").add_child(drone)

func _on_area_2d_body_entered(body):
	if body.is_in_group("player"):
		$Label.show()
		player = body

func _on_area_2d_body_exited(body):
	$Label.hide()
	player = null

func _input(event):
	if event.is_action_pressed("drop_bomb") and player:
		take_Drone()
		queue_free()
