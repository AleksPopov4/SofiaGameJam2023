extends CanvasLayer


@export var inventory : QuiverInventory

func _ready():
	Globals.connect("PLAYER_DIED", OnPlayerDeath)
	Globals.connect("BOSS_DIED", OnBossDeath)

func change_bullet_ui(new_texture, new_name):
	%BulletLabel.text = new_name
	%BulletUITexture.texture = new_texture
	if new_name == "POISON":
		%BulletUITexture.modulate = Color.GREEN
		

func OnPlayerDeath():
	$PopUp.show()

func OnBossDeath():
	$Winner.show()

func _on_pop_up_on_button_pressed():
	$PopUp.hide()
	get_tree().reload_current_scene()


func _on_pop_up_on_enter_pressed():
	$PopUp.hide()
	get_tree().reload_current_scene()

