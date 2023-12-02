extends Node2D
class_name Shop

@export var inventory : QuiverInventory
@export var coins_price := 3
@onready var price_label = %Label
var _player = null

func _ready():
	price_label.text = str(coins_price)

func _unhandled_input(event):
	if event.is_action_pressed("buy") and _player:
		if HasEnoughCoins():
			inventory.remove_item("Coin", coins_price)
			ItemBought()

func _on_area_2d_body_entered(body):
	create_tween().tween_property($DescriptionFrame, "scale", Vector2(1.0, 1.0), 0.5).set_trans(Tween.TRANS_CIRC)
	_player = body
	if HasEnoughCoins():
		price_label.modulate = Color.FOREST_GREEN
	else:
		price_label.modulate = Color.RED

func _on_area_2d_body_exited(body):
	create_tween().tween_property($DescriptionFrame, "scale", Vector2(0.0, 0.0), 0.5).set_trans(Tween.TRANS_CUBIC)
	price_label.modulate = Color.WHITE
	_player = null

func HasEnoughCoins() -> bool:
	return inventory.get_item_amount("Coin") >= coins_price
		
func ItemBought():
	pass
