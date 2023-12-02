extends "res://tiny_wizard/pets/base_pet.gd"

@export var TIME_FOR_HEALING = 10
var _player = null
var _timeToHeal = 0.0

func _on_area_2d_body_entered(body):
	_player = body

func _physics_process(delta):
	if _player:
		_timeToHeal += delta
		if _timeToHeal >= TIME_FOR_HEALING:
			_timeToHeal = 0.0
			_player.heal_character(1)
			$AnimationPlayer.play("heal")
			print("heal succesfull")
			
		
