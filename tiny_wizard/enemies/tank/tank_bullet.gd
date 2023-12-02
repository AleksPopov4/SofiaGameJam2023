extends "res://top-down-shooter-core/bullets/bullet.gd"

func on_bullet_destroyed():
	collision_mask = 0
	_velocity = Vector2.ZERO
	set_physics_process(false)
	$Sprite2D.hide()
	$AnimatedSprite2D.play("explode")
	$AnimatedSprite2D.animation_finished.connect(destroy)
	Globals.emit_signal("CameraShake", 0.3, 1.5, 1)

func destroy():
	queue_free()

