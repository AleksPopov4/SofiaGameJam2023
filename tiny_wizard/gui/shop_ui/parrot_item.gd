extends "res://tiny_wizard/gui/shop_ui/base_item.gd"

func ItemBought():
	_player.show_pet("Parrot")
	queue_free()
