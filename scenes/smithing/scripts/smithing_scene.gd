extends Control

func _ready() -> void:
	%SmithTimer.timeout.connect(_on_smith_timer_timeout)
	%MiningButton.pressed.connect(_on_mining_button_pressed)

func _on_smith_timer_timeout() -> void:
	%Smither.smith()

func _on_mining_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/mining/mining_scene.tscn")
