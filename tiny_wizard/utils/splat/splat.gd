extends Sprite2D

var splats = [preload("res://tiny_wizard/assets/placeholder_art/objects/splats/splat1.png"),
			preload("res://tiny_wizard/assets/placeholder_art/objects/splats/splat2.png"),
			preload("res://tiny_wizard/assets/placeholder_art/objects/splats/splat3.png")]

func InitSplat(object : QuiverCharacter):
	global_position = object.get_node("Visual").get_node("AnimatedSprite2D").global_position
	texture = splats.pick_random()
	modulate = get_object_color(object)
	
	var tweeny = create_tween()
	tweeny.tween_property(self, "modulate:a", 0.0, 10.0)
	tweeny.tween_callback(queue_free)

func get_object_color(object):
	var color = object.get_meta("color")
	if color == "red":
		return Color.BROWN
	elif color == "grey":
		return Color.DIM_GRAY
	elif color == "purple":
		return Color.DARK_MAGENTA
	
