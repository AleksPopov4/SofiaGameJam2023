extends Control


func _ready():
	$AudioStreamPlayer.play()

func _on_start_button_pressed():
	get_tree().change_scene_to_file("res://tiny_wizard/gui/comic_one.tscn")


func _on_quit_button_pressed():
	get_tree().quit()
