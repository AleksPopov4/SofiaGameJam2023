extends Control

signal OnEnterPressed
signal OnButtonPressed

func _input(event):
	if event.is_action_pressed("ui_accept") and $TextureButton.is_visible_in_tree():
		emit_signal("OnEnterPressed")

func _on_texture_button_pressed():
	emit_signal("OnButtonPressed")
