extends Control

## Settings for the mining laser.
@export var pulse_interval: float = 1
@export var pulse_duration: float = 0.35
@export var beam_width: float = 6.0
## References to the spaceship, laser, timer, and asteroid.
@onready var ship: TextureRect = %Spaceship
@onready var muzzle: Marker2D = %Muzzle
@onready var impact_point: Marker2D = %ImpactPoint
@onready var beam: Line2D = %Beam
@onready var pulse_timer: Timer = %MineTimer
@onready var asteroid: Asteroid = %Asteroid

## Stores collected ore and how much ore is earned per shot.
var ore: int = 0
var ore_per_shot: int = 1
## Controls the laser animation.
var _pulse_tween: Tween

func _ready() -> void:
	# Connect the mining timer to collect ore.
	%MineTimer.timeout.connect(_on_mine_timer_timeout)
	# Set up the laser beam and hide it.
	beam.clear_points()
	beam.add_point(Vector2.ZERO)
	beam.add_point(Vector2.ZERO)
	beam.visible = false
	# Set the laser firing interval.
	pulse_timer.wait_time = pulse_interval
	pulse_timer.timeout.connect(fire_pulse)
<<<<<<< HEAD
	# Start mining automatically.
	set_mining(true)
=======
	
	pulse_timer.start()
>>>>>>> refs/remotes/origin/main
	
	
func _process(_delta: float) -> void:
	# Update the laser position while it is visible.
	if beam.visible:
		_update_beam_points()


func _on_mine_timer_timeout() -> void:
	# Add ore each time the timer finishes.
	ore += ore_per_shot
	# Update the ore label.
	update_ui()


func update_ui() -> void:
	# Display the amount of collected ore.
	%TempOreLabel.text = "Ore: %d" % ore
	
	
func _update_beam_points() -> void:
	# Set the laser's starting and ending positions.
	beam.set_point_position(0, beam.to_local(muzzle.global_position))
	beam.set_point_position(1, beam.to_local(impact_point.global_position))
	
	
func fire_pulse() -> void:
	# Position and show the laser.
	_update_beam_points()
	beam.visible = true
	beam.width = 0.0
	# Stop the previous laser animation if one exists.
	if _pulse_tween:
		_pulse_tween.kill()
		# Create a new laser animation.
	_pulse_tween = create_tween()
	_pulse_tween.set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_OUT)
	# Make the laser expand and shrink.
	_pulse_tween.tween_property(beam, "width", beam_width, 0.05)
	_pulse_tween.tween_property(beam, "width", 0.0, pulse_duration - 0.05)
	# Hide the laser after firing.
	_pulse_tween.tween_callback(beam.hide)
	# Play the asteroid hit animation.
	asteroid.play_hit()
	
	
<<<<<<< HEAD
func set_mining(active: bool) -> void:
	# Start mining if active.
	if active:
		if pulse_timer.is_stopped():
			fire_pulse()
			pulse_timer.start()
	# Stop mining if inactive.
	else:
		pulse_timer.stop()
		
func transfer_ore() -> int:
	# Save the collected ore before resetting.
	var collected_ore = ore
	# Reset temporary ore to zero.
	ore = 0
	# Send collected ore back to the Hub Menu.
	return collected_ore
=======
>>>>>>> refs/remotes/origin/main
