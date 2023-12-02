extends Node

@export var initialDamagePerTick : int = 3
@onready var target = get_parent()
var totalDamage = initialDamagePerTick
var timeForNextTick : float = 1.0
var currentTimeForTick : float = 0.0
var enableBehaviour : bool = false

func ApplyPoison():
	if enableBehaviour:
		totalDamage += initialDamagePerTick
		$StopPoison.wait_time = 3
	else:
		enableBehaviour = true
		target.get_node("Visual").modulate = Color.GREEN
	$StopPoison.start()

func _process(delta):
	if enableBehaviour:
		currentTimeForTick += delta
		if currentTimeForTick >= timeForNextTick:
			target.hit(totalDamage, Vector2.ZERO, Color.GREEN)
			currentTimeForTick = 0.0
			

func _on_stop_poison_timeout():
	enableBehaviour = false
	totalDamage = initialDamagePerTick
	target.get_node("Visual").modulate = Color.WHITE
