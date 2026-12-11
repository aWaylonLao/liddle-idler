extends TextureRect


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pivot_offset = %Miner.size / 2


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func swing() -> void:
	var tween := create_tween()
	tween.tween_property(%Miner, "rotation_degrees", 20.0, 0.15)
	tween.tween_property(%Miner, "rotation_degrees", 0.0, 0.15)
