extends MarginContainer

@export var inventory : QuiverInventory


@onready var counters = {
	'Bomb': $VBoxContainer/Bombs/BombsCount,
	'Key': $VBoxContainer/Keys/KeysCount,
	'Coin': $VBoxContainer/Coins/CoinsCount,
}

func _ready():
	inventory.item_changed.connect(on_item_changed)
	var coinCount = inventory.get_item_amount("Coin")
	if coinCount > 0:
		inventory.remove_item("Coin", coinCount)
#	for i in range(3):
#		inventory.add_item(preload("res://tiny_wizard/items/coin/coin.tres"))
#	inventory.add_item(preload("res://tiny_wizard/items/pickable_bomb/bomb.tres"))

func on_item_changed(item:QuiverItem):
	if counters.has(item.name):
		counters[item.name].text = str(inventory.get_item_amount(item))
