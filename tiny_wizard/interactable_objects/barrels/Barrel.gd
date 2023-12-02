extends StaticBody2D

func _ready():
	$ExplosionAnim.deal_damage = true

func hit(damage, position):
	$AnimationPlayer.play("prepareExplosion")


func _on_explosion_anim_animation_finished():
	if $ExplosionAnim.animation == "explosion":
		queue_free()


func _on_animation_player_animation_finished(anim_name):
	$Sprite2D.hide()
	$CollisionShape2D.set_deferred("disabled", true)
	$ExplosionAnim.play("explosion")
	Globals.emit_signal("CameraShake", 0.3, 5, 20)
