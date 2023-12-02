extends "res://tiny_wizard/pets/base_pet.gd"

@onready var weapon := $DistanceWeapon
var _targets = []

func _ready():
	super._ready()
	weapon.connect("bullet_shot", func(): $AnimationPlayer.play("attack"))

func _on_area_2d_body_entered(body):
	if not _targets.has(body):
		_targets.append(body)
	
func _physics_process(delta):
	if not _targets.is_empty():
		weapon.shoot_at_target(_targets.front())

func _on_area_2d_body_exited(body):
	_targets.erase(body)


