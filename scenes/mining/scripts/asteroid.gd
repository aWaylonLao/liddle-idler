class_name Asteroid
extends TextureRect

@export var flash_color: Color = Color(1.6, 1.4, 1.2)
@export var punch_scale: float = 0.97

var _hit_tween: Tween

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pivot_offset = size / 2.0


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func play_hit() -> void:
	if _hit_tween:
		_hit_tween.kill()

	modulate = flash_color
	scale = Vector2.ONE * punch_scale

	_hit_tween = create_tween().set_parallel(true)
	_hit_tween.tween_property(self, "modulate", Color.WHITE, 0.2)
	_hit_tween.tween_property(self, "scale", Vector2.ONE, 0.2) \
		.set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
