extends "res://tiny_wizard/enemies/tank/Behavior.gd"

@onready var _target = $"../Visual/Turret/PositionMarker"
const DAMAGE_REDUCTION = 0.2
const ROTATION_SPEED = 3

func _physics_process(delta):
	%Turret.rotate(ROTATION_SPEED * delta)
	%DistanceWeapon.shoot_at_target(_target)

func apply_damage_reduction(damage):
	return damage * DAMAGE_REDUCTION
