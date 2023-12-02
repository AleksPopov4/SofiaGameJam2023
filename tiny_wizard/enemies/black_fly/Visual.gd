extends QuiverCharacterVisual


var _t := 0.0


func _process(delta):
	_t+=delta
	$AnimatedSprite2D.position.y = -60+1.2*sin(8*_t)
	
