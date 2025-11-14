extends Node3D
@onready var visual_avtive: Node3D = $"../VisualAvtive"

@export var work_point_cost:int = 2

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
	if DayAndNightManager.current_phase == DayAndNightManager.phase.morning:
		is_active = is_active_morning
	if DayAndNightManager.current_phase == DayAndNightManager.phase.afternoon:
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
	
	if get_parent().get("aura_glowing")!=null:
		if is_active:
			get_parent().aura_glowing.get_material_override().set_shader_parameter("main_color",Color(0.755, 0.947, 0.693))
		else:
			get_parent().aura_glowing.get_material_override().set_shader_parameter("main_color",Color(0.966, 0.532, 0.617))

func on_phase_passed():
	call_deferred("apply_activation")  
