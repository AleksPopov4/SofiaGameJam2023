extends "res://top-down-shooter-core/character/behavior/behavior.gd"


const CHANGE_DIRECTION_TIME = 2.5
var _t := randf() * CHANGE_DIRECTION_TIME

func _process(delta):
	_t -= delta
	if _t <= 0:
		action.moving_direction = Vector2.RIGHT.rotated(randf()*2*PI)
		_t = CHANGE_DIRECTION_TIME

func on_wall_collision(collision: KinematicCollision2D)->void:
	action.moving_direction = Vector2.RIGHT.rotated(randf()*2*PI)
