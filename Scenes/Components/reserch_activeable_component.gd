extends Node3D
@onready var visual_avtive: Node3D = $"../VisualAvtive"

@export var work_point_cost:int = 2
@onready var parent_building: Node3D = $".."

@export_group("saveable")
@export var is_active = false
@export var is_active_morning = true
@export var is_active_afternoon = false
@export var current_work_point_cost = 0

signal active

func _ready() -> void:
	DayAndNightManager.phase_passed.connect(on_phase_passed)
	call_deferred("apply_activation")
 
func change_activation(_bool):
	if DayAndNightManager.current_phase == DayAndNightManager.phase.morning:
		is_active_morning = _bool
	if DayAndNightManager.current_phase == DayAndNightManager.phase.afternoon:
		is_active_afternoon = _bool
	apply_activation()

func apply_activation():
	if parent_building.current_reserch_name == "n":
		is_active = false
	elif DayAndNightManager.current_phase == DayAndNightManager.phase.morning:
		is_active = is_active_morning
	elif DayAndNightManager.current_phase == DayAndNightManager.phase.afternoon:
		is_active = is_active_afternoon
	
	if is_active:
		if DayAndNightManager.current_phase == DayAndNightManager.phase.morning:
			current_work_point_cost = work_point_cost
		if DayAndNightManager.current_phase == DayAndNightManager.phase.afternoon:
			current_work_point_cost = work_point_cost+1
	elif !is_active:
		current_work_point_cost = 0
	active.emit(is_active)
	ResorsesManager.calculate_work_point()
	
	if is_active == true:
		visual_avtive.show_active()
	else:
		visual_avtive.hide_active()

func on_phase_passed():
	call_deferred("apply_activation")  
