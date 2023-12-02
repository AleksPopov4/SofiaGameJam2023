extends "res://tiny_wizard/player/weapon/bullet/arrow.gd"

func on_bullet_destroyed():
	super.on_bullet_destroyed()
	
	if collider.has_node("PoisonBehaviour"):
		collider.get_node("PoisonBehaviour").ApplyPoison()
