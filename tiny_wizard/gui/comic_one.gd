extends Control

func _ready():
	$AudioStreamPlayer.play()
	$First/Dialogue.messages.clear()
	$First/Dialogue.messages = ["An SOS message was received from an unknown ship."]
	
	var tween = create_tween()
	tween.tween_property($First/TextureRect, "modulate:a", 1.0, 2.0).from(0.0)
	tween.tween_callback($First/Dialogue.start_dialogue)

func _input(event):
	if event.is_action_pressed("ui_accept"):
		get_tree().change_scene_to_file("res://tiny_wizard/main.tscn")

func _on_dialogue_message_end():
	$Second/Dialogue.messages.clear()
	$Second/Dialogue.messages = ["So I decided to go and investigate."]
	
	var tween = create_tween()
	tween.tween_property($Second/TextureRect, "modulate:a", 1.0, 2.0).from(0.0)
	tween.tween_callback($Second/Dialogue.start_dialogue)


func _on_dialogue_message_end_2():
	$Third/Dialogue.messages.clear()
	$Third/Dialogue.messages = ["But I was not prepared for this...."]
	
	var tween = create_tween()
	tween.tween_property($Third/TextureRect, "modulate:a", 1.0, 2.0).from(0.0)
	tween.tween_callback($Third/Dialogue.start_dialogue)


func _on_dialogue_message_end_3():
	pass
	#get_tree().change_scene_to_file("res://tiny_wizard/main.tscn")
