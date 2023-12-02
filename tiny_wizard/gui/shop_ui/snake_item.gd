extends Shop

func ItemBought():
	_player.show_pet("Snake")
	queue_free()
