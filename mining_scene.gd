extends Control

var ore: int = 0
var ore_per_swing: int = 1

func _ready() -> void:
	%MineTimer.timeout.connect(_on_mine_timer_timeout)
	%Miner.pivot_offset = %Miner.size / 2
	update_ui()

func _on_mine_timer_timeout() -> void:
	ore += ore_per_swing
	update_ui()
	swing()

func update_ui() -> void:
	%OreLabel.text = "Ore: %d" % ore

func swing() -> void:
	var tween := create_tween()
	tween.tween_property(%Miner, "rotation_degrees", 20.0, 0.15)
	tween.tween_property(%Miner, "rotation_degrees", 0.0, 0.15)
