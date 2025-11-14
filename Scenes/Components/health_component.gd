extends Node3D

@onready var progress_bar: ProgressBar = $SubViewport/ProgressBar
@onready var burning_timer: Timer = $BurningTimer


@export var max_health:float
var modified_health:float
var current_health:float
var burning_damage_per_sec = 0

signal kill
signal sig_take_damage

func _ready() -> void:
	initiate_life()
	DayAndNightManager.night_begin.connect(initiate_life)
	SlManager.loading_game.connect(initiate_life)

func _process(delta: float) -> void:
	if burning_timer.is_stopped() == false:
		current_health -=burning_damage_per_sec*delta
		progress_bar.value = current_health
		if current_health != modified_health:
			progress_bar.visible = true
		if current_health <= 0:
			kill.emit()

	
func initiate_life():
	if get_parent().is_in_group("Buildings"):
		modified_health = max_health *ReserchManager.calculate_turret_health()
	elif get_parent().is_in_group("Player"):
		modified_health = max_health * ReserchManager.calculate_player_health()
	else:
		modified_health = max_health
	current_health =modified_health
	progress_bar.max_value = modified_health
	progress_bar.visible = false

func take_damage(damage):
	sig_take_damage.emit()
	current_health -= damage
	progress_bar.value = current_health
	if current_health < modified_health:
		progress_bar.visible = true
	if current_health <= 0:
		kill.emit()

func get_burn(_t,_d):
	burning_timer.start(_t)
	burning_damage_per_sec = _d
