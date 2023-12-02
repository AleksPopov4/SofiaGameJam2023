extends Control

signal OnDead

@export var showHealthBar : bool = true

@export var healthyColor: Color = Color.GREEN
@export var cautionColor: Color = Color.YELLOW
@export var dangerColor: Color = Color.RED

@export_range(0, 1, 0.05) var cautionZone = 0.5
@export_range(0, 1, 0.05) var dangerZone = 0.25

@export var maxHealth := 100
var currentHealth := 100

@onready var healthOver = $HealthOver
@onready var healthUnder = $HealthUnder

func _ready():
	if not showHealthBar:
		hide()
	Refresh()
		
func Refresh():
	healthOver.tint_progress = healthyColor
	healthOver.max_value = maxHealth
	healthUnder.max_value = maxHealth
	healthOver.value = maxHealth
	healthUnder.value = maxHealth

func SetHealth(health):
	maxHealth = health
	currentHealth = health
	Refresh()

func TakeDamage(damage):
	if not showHealthBar:
		show()
		
	currentHealth = healthOver.value - damage
	
	healthOver.value = currentHealth
	
	var tween = create_tween().tween_property(healthUnder,"value",currentHealth,0.9).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)
	
	if currentHealth <= 0:
		emit_signal("OnDead")
		hide()
		return
	
	_assignColor(currentHealth)
	
func _assignColor(health):
	if health < healthOver.max_value * dangerZone:
		healthOver.tint_progress = dangerColor
	elif health < healthOver.max_value * cautionZone:
		healthOver.tint_progress = cautionColor
	else:
		healthOver.tint_progress = healthyColor
