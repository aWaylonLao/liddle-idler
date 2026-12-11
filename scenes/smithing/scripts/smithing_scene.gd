extends Control

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	%SmithTimer.timeout.connect(_on_smith_timer_timeout)

func _on_smith_timer_timeout() -> void:
	%Smither.smith()
