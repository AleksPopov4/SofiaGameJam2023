extends Node2D

@onready var DamageLabel = preload("res://tiny_wizard/utils/show_damage/DamageLabel.tscn")

@export var xOffset = 30

func ShowDamage(damage, color):
	var label = DamageLabel.instantiate()
	get_tree().root.add_child(label)
	label.global_position = global_position
	
	var damageText = str(damage)
	label.text = damageText
	label.modulate = color
	
	var labelPos = global_position
	labelPos.x += randi_range(-xOffset, xOffset)
	labelPos.y += position.y
	
	var tweeny = get_tree().create_tween()
	tweeny.tween_property(label, "position", Vector2(labelPos.x, labelPos.y), 0.5).set_trans(Tween.TRANS_SINE)
	tweeny.tween_callback(label.queue_free)
