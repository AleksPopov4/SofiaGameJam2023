extends Area2D

@export var from_damage: int = 6
@export var to_damage: int = 10
var damage: int
@export var texture_attack : Texture
@onready var animaion_player = $"../AnimationPlayer"

const ATTACK_WAIT_TIME = 1.0
var _attackTimeCounter = 0.0
var targets = []

func _process(delta):
	_attackTimeCounter += delta
	if _attackTimeCounter >= ATTACK_WAIT_TIME and not targets.is_empty():
		_attackTimeCounter = 0.0
		for target in targets:
			attack_target(target)

func _on_body_entered(body):
	if not targets.has(body):
		targets.append(body)

func _on_body_exited(body):
	if targets.has(body):
		targets.erase(body)

func attack_target(target):
	animaion_player.play("attack")
	damage = randi_range(from_damage, to_damage)
	target.hit(damage, Vector2.ZERO, Color.DARK_RED)
	
	var attackSprite = Sprite2D.new()
	target.add_child(attackSprite)
	attackSprite.texture = texture_attack
	attackSprite.modulate = Color.DARK_RED
	attackSprite.scale = Vector2(0.3,0.3)
	attackSprite.global_position = target.global_position
	attackSprite.position.y -= 50
	attackSprite.z_index = 2
	
	var tweeny = create_tween()
	tweeny.tween_property(attackSprite, "modulate:a", 0.0, 1.0)
	tweeny.tween_callback(attackSprite.queue_free)
	
	
