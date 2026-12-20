extends Control

@export var pulse_interval: float = 1
@export var pulse_duration: float = 0.35
@export var beam_width: float = 6.0

@onready var ship: TextureRect = %Spaceship
@onready var muzzle: Marker2D = %Muzzle
@onready var impact_point: Marker2D = %ImpactPoint
@onready var beam: Line2D = %Beam
@onready var pulse_timer: Timer = %MineTimer
@onready var asteroid: Asteroid = %Asteroid

var ore: int = 0
var ore_per_shot: int = 1
var _pulse_tween: Tween

func _ready() -> void:
	%MineTimer.timeout.connect(_on_mine_timer_timeout)
	
	beam.clear_points()
	beam.add_point(Vector2.ZERO)
	beam.add_point(Vector2.ZERO)
	beam.visible = false
	
	pulse_timer.wait_time = pulse_interval
	pulse_timer.timeout.connect(fire_pulse)
	
	set_mining(true)
	
	
func _process(_delta: float) -> void:
	if beam.visible:
		_update_beam_points()


func _on_mine_timer_timeout() -> void:
	ore += ore_per_shot
	update_ui()


func update_ui() -> void:
	%OreLabel.text = "Ore: %d" % ore
	
	
func _update_beam_points() -> void:
	beam.set_point_position(0, beam.to_local(muzzle.global_position))
	beam.set_point_position(1, beam.to_local(impact_point.global_position))
	
	
func fire_pulse() -> void:
	_update_beam_points()
	beam.visible = true
	beam.width = 0.0

	if _pulse_tween:
		_pulse_tween.kill()
	_pulse_tween = create_tween()
	_pulse_tween.set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_OUT)
	_pulse_tween.tween_property(beam, "width", beam_width, 0.05)
	_pulse_tween.tween_property(beam, "width", 0.0, pulse_duration - 0.05)
	_pulse_tween.tween_callback(beam.hide)
	
	asteroid.play_hit()
	
	
func set_mining(active: bool) -> void:
	if active:
		if pulse_timer.is_stopped():
			fire_pulse()
			pulse_timer.start()
	else:
		pulse_timer.stop()
