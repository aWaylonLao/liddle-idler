extends TextureRect

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pivot_offset = Vector2(0, size.y)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func smith() -> void:
	var tween := create_tween()
	tween.tween_property(%Smither, "position:y", position.y - 150, 0.2)
	tween.tween_property(%Smither, "rotation_degrees", -20.0, 0.15)
	tween.tween_property(%Smither, "rotation_degrees", 0.0, 0.15)
	tween.tween_property(%Smither, "position:y", position.y, 0.2)
