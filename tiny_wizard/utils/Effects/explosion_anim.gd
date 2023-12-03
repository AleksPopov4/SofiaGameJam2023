extends AnimatedSprite2D
class_name ExplosionAnim

var deal_damage = false

func _on_frame_changed():
	if frame == 2:
		$Area2D/CollisionShape2D.set_deferred("disabled", true)


func _on_area_2d_body_entered(body):
	if body.has_method("hit") and deal_damage:
		if body.is_in_group("player"):
			body.hit(2)
		else:
			body.hit(35)


func _on_animation_changed():
	if animation == "explosion":
		$AudioStreamPlayer2D.play()
		$Area2D/CollisionShape2D.set_deferred("disabled", false)


func _on_animation_finished():
	if animation == "explosion":
		queue_free()
