extends Shop

@onready var DRONE_SCENE = preload("res://tiny_wizard/pets/drone.tscn")

func ItemBought():
	var drone = DRONE_SCENE.instantiate()
	drone.followPosition = _player.PetsPosition.get_available_drone()
	if drone.followPosition:
		_player.get_node("Pets").add_child(drone)
	
	#_player.show_pet("Snake")
	#queue_free()
