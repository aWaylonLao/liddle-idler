class_name HubMenu
extends Control

## The button that is selected when the hub first opens.
@export var default_button: NavButton

@onready var _screen_slot: Control = %ScreenSlot
@onready var _nav_bar: Control = %NavBar

var _current_screen: Node
var _current_packed: PackedScene


func _ready() -> void:
	var group := ButtonGroup.new()  # radio behavior: only one stays pressed
	for child in _nav_bar.get_children():
		var button := child as NavButton
		if button == null:
			continue
		button.toggle_mode = true
		button.button_group = group
		button.disabled = button.screen_scene == null  # grey out buttons with no screen yet
		button.pressed.connect(show_screen.bind(button.screen_scene))

	if default_button:
		default_button.button_pressed = true
		show_screen(default_button.screen_scene)


func show_screen(scene: PackedScene) -> void:
	if scene == null or scene == _current_packed:
		return
	if _current_screen:
		_current_screen.queue_free()
	_current_packed = scene
	_current_screen = scene.instantiate()
	_screen_slot.add_child(_current_screen)
