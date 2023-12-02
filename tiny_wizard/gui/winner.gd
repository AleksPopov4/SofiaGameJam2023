extends Control


func _on_pop_up_on_button_pressed():
	hide()
	get_tree().reload_current_scene()


func _on_pop_up_on_enter_pressed():
	hide()
	get_tree().reload_current_scene()
