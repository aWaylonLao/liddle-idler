extends Node


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_mining_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/mining/mining_scene.tscn")


func _on_selling_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/selling/selling_scene.tscn")
