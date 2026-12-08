extends Control

var gold: float = 0.0
var gold_per_second: float = 1.0

@onready var label: Label = $VBoxContainer/Label

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	gold += gold_per_second * delta
	label.text = "Gold: %d" % gold


func _on_button_pressed() -> void:
	gold += 1
