extends QuiverBullet

@export var icon: Texture 
@export var labelName: String

func on_bullet_destroyed():
	collision_mask = 0
	_velocity = Vector2.ZERO
	set_physics_process(false)
	$AnimatedSprite2D.play("explode")
	$AnimatedSprite2D.animation_finished.connect(destroy)

func destroy():
	queue_free()

