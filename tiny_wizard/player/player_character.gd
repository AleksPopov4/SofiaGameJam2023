extends QuiverCharacter

@export var gui_path: NodePath
@onready var PetsPosition = $PetPositions

var arrow_types = {
	'normal': preload("res://tiny_wizard/player/weapon/bullet/arrow.tscn"),
	'violet': preload("res://tiny_wizard/player/weapon/bullet/violet_arrow.tscn"),
	'poison': preload("res://tiny_wizard/player/weapon/bullet/poison_arrow.tscn")
}

func _ready():
	Globals.connect("BOSS_DIED", OnBossDeath)
	Globals.connect("PLAYER_DIED", OnPlayerDeath)
	super._ready()
	#for pet in $Pets.get_children():
		#pet.get_node("Area2D").monitoring = false

func hit(damage:=1, from:=Vector2.ZERO, color := Color.WHITE):
	super.hit(damage, from)
	$Visual/AnimationPlayer.play("Blink")
	if not $AudioStreamPlayer.playing:
		$AudioStreamPlayer.play()

func _process(delta):
	if Input.is_action_just_pressed("drop_bomb"):
		inventory.use_item(self, "Bomb")

func change_arrow(arrow_scene):
	$Visual/DistanceWeapon.bullet_scene = arrow_scene
	var gui = get_node_or_null(gui_path)
	if gui != null:
		var scene = arrow_scene.instantiate()
		gui.change_bullet_ui(scene.icon, scene.labelName)
		
#func show_pet(pet_name):
	#var pet = $Pets.get_node(pet_name)
	#pet.get_node("Area2D").monitoring = true
	#pet.show()
	
func OnBossDeath():
	set_physics_process(false)
	
func OnPlayerDeath():
	pass
	#$AudioStreamPlayer.stop()
