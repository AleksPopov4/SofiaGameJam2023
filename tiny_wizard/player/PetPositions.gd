extends Node2D

var available_drones : Array = []

func _ready():
	for drone in range(get_child_count()):
		available_drones.append(true)

func get_available_drone() :
	for i in range(available_drones.size()):
		if available_drones[i]:
			available_drones[i] = false
			return get_child(i)
	return null
