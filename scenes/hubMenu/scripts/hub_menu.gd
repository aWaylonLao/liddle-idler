class_name HubMenu
extends Control

## The button that is selected when the hub first opens.
@export var default_button: NavButton

## References to the screen area and navigation bar.
@onready var _screen_slot: Control = %ScreenSlot
@onready var _nav_bar: Control = %NavBar

## Tracks the current screen.
var _current_screen: Node
var _current_packed: PackedScene

## Stores the player's total ore.
var total_ore: int = 0

func _ready() -> void:
	# Create a button group so only one button stays selected.
	var group := ButtonGroup.new()  # Radio Behavior: Only one stays pressed.
	
	# Set up each navigation button.
	for child in _nav_bar.get_children():
		var button := child as NavButton
		if button == null:
			continue
		# Make buttons selectable.
		button.toggle_mode = true
		button.button_group = group
		# Disable buttons without a screen.
		button.disabled = button.screen_scene == null  # Greys out buttons with no screen yet.
		# Connect buttons to switch screens.
		button.pressed.connect(show_screen.bind(button.screen_scene))
	# Open the default screen.
	if default_button:
		default_button.button_pressed = true
		show_screen(default_button.screen_scene)

func show_screen(scene: PackedScene) -> void:
	# Stop if the screen is invalid or already open.
	if scene == null or scene == _current_packed:
		return
	# Transfer collected ore from the mining screen and updates the total ore label.
	if _current_screen and _current_screen.has_method("transfer_ore"):
		total_ore += _current_screen.transfer_ore()
		%TotalOreLabel.text = "Ore: %d" % total_ore
	# Remove the previous screen.
	if _current_screen:
		_current_screen.queue_free()
	# Load and display the new screen.
	_current_packed = scene
	_current_screen = scene.instantiate()
	_screen_slot.add_child(_current_screen)
