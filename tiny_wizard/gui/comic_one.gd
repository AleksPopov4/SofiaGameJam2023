extends Control

func _ready():
	$First/Dialogue.messages.clear()
	$First/Dialogue.messages = ["This is a test message"]
	
	var tween = create_tween()
	tween.tween_property($First/TextureRect, "modulate:a", 1.0, 2.0).from(0.0)
	tween.tween_callback($First/Dialogue.start_dialogue)


func _on_dialogue_message_end():
	$Second/Dialogue.messages.clear()
	$Second/Dialogue.messages = ["This is the second message"]
	
	var tween = create_tween()
	tween.tween_property($Second/TextureRect, "modulate:a", 1.0, 2.0).from(0.0)
	tween.tween_callback($Second/Dialogue.start_dialogue)


func _on_dialogue_message_end_2():
	$Third/Dialogue.messages.clear()
	$Third/Dialogue.messages = ["This is the third message"]
	
	var tween = create_tween()
	tween.tween_property($Third/TextureRect, "modulate:a", 1.0, 2.0).from(0.0)
	tween.tween_callback($Third/Dialogue.start_dialogue)
