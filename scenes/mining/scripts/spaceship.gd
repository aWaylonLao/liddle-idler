class_name Spaceship
extends TextureRect

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	self.pivot_offset = $%Muzzle.position
	self._start_self_idle()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _start_self_idle() -> void:
	self.pivot_offset = $%Muzzle.position
	var base_y := self.position.y
	var tween := create_tween().set_loops()
	
	tween.set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)
	# Rising: nose tilts up
	tween.tween_property(self, "position:y", base_y - 8.0, 1.4)
	tween.parallel().tween_property(self, "rotation_degrees", -1, .8)
	# Falling: nose tilts down
	tween.tween_property(self, "position:y", base_y + 8.0, 1.4)
	tween.parallel().tween_property(self, "rotation_degrees", 1, .8)
