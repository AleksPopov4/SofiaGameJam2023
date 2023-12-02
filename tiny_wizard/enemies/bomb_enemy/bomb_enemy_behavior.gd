extends QuiverCharacterBehavior

var _speed = 400
var _prepare_to_explode = false
var _explosion_radius : int = 100
var velocity = get_parent().velocity
var explosion_circle = 0.0
@export var explosion_damage :int = 2

func _ready():
	randomize()
	
	_speed = randi_range(400, 450)
	_explosion_radius = randi_range(170, 220)

#	$ExplodeTimer.wait_time = randi_range(2, 3)
	$ExplodeTimer.wait_time = 2
	$BounceTimer.wait_time = randi_range(5, 6)
	$BounceTimer.start()
	
	%ExplosionCollision.shape.radius = _explosion_radius
	
	var dir = Vector2(randf(), randf())
	velocity = dir.normalized() * _speed

func _draw():
	if _prepare_to_explode:
		explosion_circle += 1.5
		explosion_circle = clamp(explosion_circle, 0.0, _explosion_radius)
		draw_circle(Vector2.ZERO, explosion_circle, Color(255, 0, 0, 0.3))
	

func _physics_process(delta):
	if _prepare_to_explode:
		queue_redraw()
		$Label.text = str(int($ExplodeTimer.time_left) + 1)
	else:
		%Body.rotate(0.5)
		
	get_parent().move_and_collide(velocity * delta)
		

func on_wall_collision(collision: KinematicCollision2D)->void:
	velocity = velocity.bounce(collision.get_normal())

func _on_bounce_timer_timeout():
	queue_redraw()
	$Label.show()
	$ExplodeTimer.start()
	%YellowFireParticles.emitting = true
	%AnimationPlayer.play("PrepareToExplode")
	%MeleeCollision.set_deferred("disabled", true)
	%WorldCollision.set_deferred("disabled", true)
	%Body.rotation = 0
	velocity = Vector2.ZERO
	_prepare_to_explode = true


func _on_explode_timer_timeout():
	queue_redraw()
	%Body.hide()
	$Label.hide()
	%ExplosionAnim.play("explosion")
	%YellowFireParticles.emitting = false
	%ExplosionCollision.set_deferred("disabled", false)
	_prepare_to_explode = false

func _on_explosion_anim_animation_finished():
	get_parent().queue_free()


func _on_explosion_anim_frame_changed():
	if %ExplosionAnim.frame == 2:
		%ExplosionCollision.set_deferred("disabled", true)


func _on_explosion_area_body_entered(body):
	if body.has_method("hit") and body.is_in_group("player"):
		body.hit(explosion_damage)
		Globals.emit_signal("CameraShake", 0.5, 2, 10)
