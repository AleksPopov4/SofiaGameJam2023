extends CanvasLayer


@export var inventory : QuiverInventory
@export var end_screen_scene: PackedScene


func _ready():
	Globals.connect("PLAYER_DIED", OnPlayerDeath)
	Globals.connect("BOSS_DIED", OnBossDeath)

func change_bullet_ui(new_texture, new_name):
	%BulletLabel.text = new_name
	%BulletUITexture.texture = new_texture
	if new_name == "POISON":
		%BulletUITexture.modulate = Color.GREEN
		

func OnPlayerDeath():
	#$PopUp.show()
	var end_screen_instance = end_screen_scene.instantiate()
	add_child(end_screen_instance)
	end_screen_instance.set_defeat()

func OnBossDeath():
		get_tree().change_scene_to_file("res://tiny_wizard/gui/comic_ending_one.tscn")

func _on_pop_up_on_button_pressed():
	$PopUp.hide()
	get_tree().reload_current_scene()


func _on_pop_up_on_enter_pressed():
	$PopUp.hide()
	get_tree().reload_current_scene()

