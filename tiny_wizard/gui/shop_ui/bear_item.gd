extends "res://tiny_wizard/gui/shop_ui/base_item.gd"

func ItemBought():
	_player.show_pet("Bear")
	queue_free()
