extends "res://top-down-shooter-core/character/behavior/behavior.gd"

var _player = null

func _ready():
	randomize()
	$DistanceWeapon.connect("bullet_shot", play_bullet_shot_anim )
	$DistanceWeapon.shoot_delay = randf_range(1.3, 2.0)

func _physics_process(delta):
	if _player:
		var direction = (_player.global_position - %Turret.global_position)
		var angleTo = %Turret.transform.x.angle_to(direction)
		%Turret.rotate(angleTo - 1.5)
		%DistanceWeapon.shoot_at_target(_player)

func _on_area_2d_body_entered(body):
	_player = body

func _on_area_2d_body_exited(body):
	_player = null

func play_bullet_shot_anim():
	%AnimatedSprite2D.show()
	%AnimatedSprite2D.play("default")

func _on_animated_sprite_2d_animation_finished():
	if %AnimatedSprite2D.animation == "default":
		%AnimatedSprite2D.hide()
