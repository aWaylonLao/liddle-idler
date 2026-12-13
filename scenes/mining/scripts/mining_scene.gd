extends Control

var ore: int = 0
var ore_per_swing: int = 1

func _ready() -> void:
	%MineTimer.timeout.connect(_on_mine_timer_timeout)
	%SmithingButton.pressed.connect(_on_smithing_button_pressed)

func _on_mine_timer_timeout() -> void:
	ore += ore_per_swing
	%Miner.swing()
	update_ui()

func update_ui() -> void:
	%OreLabel.text = "Ore: %d" % ore

func _on_smithing_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/smithing/smithing_scene.tscn")
