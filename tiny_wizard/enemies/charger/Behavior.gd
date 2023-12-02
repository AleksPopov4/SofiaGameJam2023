extends QuiverCharacterBehavior

const CHANGE_DIRECTION_TIME = 2.0

const CHARGE_MOVEMENT_SPEED := 800
const WANDER_MOVEMENT_SPEED := 90
const STUN_DURATION = 2.0
const RECHARGE_TIME = 3.0
const IMMUNE_TO_STUN_AFTER_CHARGE_TIME = 1.0

var _change_direction_time := randf()*CHANGE_DIRECTION_TIME
var _random_movement_direction := Vector2.ZERO

var _is_preparing_for_charge = false;
var _is_in_charge_mode = false;
var _is_stunned = false;

var _charge_direction = Vector2.ZERO
var _elapsed_charge_time = 9999.0;
var _elapsed_stun_time = 0.0
var _elapsed_immune_to_stun_time = 0.0

@export var wander_damage_reduction = 0.5
@onready var player_detector := $PlayerDetector 
@onready var animation_player := $"../AnimationPlayer"
@onready var animated_sprite := $"../Visual/AnimatedSprite2D"
	
func apply_damage_reduction(damage):
	if _is_stunned:
		return damage
		
	return damage * wander_damage_reduction

func _process(delta):
	if _is_in_charge_mode:
		_process_charge(delta)
	elif _is_stunned:
		_process_stunned(delta)
	else:
		_wander_around(delta)

func _process_charge(delta):
	_elapsed_immune_to_stun_time += delta
	if _is_preparing_for_charge:
		action.moving_direction = Vector2.ZERO
	else:
		action.moving_direction = _charge_direction

func _process_stunned(delta):
	_elapsed_stun_time += delta
	if _elapsed_stun_time >= STUN_DURATION:
		_restore_from_stun()
		
func _wander_around(delta):
	_elapsed_charge_time += delta
	
	_change_direction_time -= delta
	if _change_direction_time <= 0:
		_random_movement_direction = Vector2.RIGHT.rotated(randf()*2*PI) 
		_change_direction_time = CHANGE_DIRECTION_TIME
		
	var direction = Vector2.ZERO
	action.moving_direction = _random_movement_direction + 5 * direction
	
func on_wall_collision(collision: KinematicCollision2D)->void:
	if _is_in_charge_mode:
		# This fixes bug, where the enemy can stop within 2 walls and then everytime
		# the charge is activated on_wall_collision is called -> resulting in apply_stun_effect
		if _elapsed_immune_to_stun_time >= IMMUNE_TO_STUN_AFTER_CHARGE_TIME:
			_apply_stun_effect()
		else:
			action.moving_direction = collision.get_normal() 
	elif _is_stunned:
		pass
	else:
		action.moving_direction = collision.get_normal()

func _can_charge():
	if _is_in_charge_mode:
		return false
	
	return _elapsed_charge_time >= RECHARGE_TIME;
	
func _on_player_detector_body_entered(_body):
	if not _can_charge():
		return
		
	_is_preparing_for_charge = true
	animation_player.play("charge");
	_is_in_charge_mode = true
	_elapsed_charge_time = 0.0
	_elapsed_immune_to_stun_time = 0.0

func _on_player_detector_body_exited(_body):
	player_detector = null

func _on_animation_player_animation_finished(anim_name):
	if anim_name == "charge":
		_is_preparing_for_charge = false
		physics_stats.max_speed = CHARGE_MOVEMENT_SPEED
		_charge_direction = global_position.direction_to(player_detector.get_player_position_global()).normalized()

func _on_melee_weapon_body_entered(_body):
	_apply_stun_effect()
	
func _apply_stun_effect():
	_is_in_charge_mode = false
	_is_stunned = true
	_elapsed_stun_time = 0.0
	animated_sprite.speed_scale = 0.0
	animation_player.play_backwards("charge")

func _restore_from_stun():
	_is_stunned = false
	physics_stats.max_speed = WANDER_MOVEMENT_SPEED
	animated_sprite.speed_scale = 1.0
	_elapsed_charge_time = 0.0
