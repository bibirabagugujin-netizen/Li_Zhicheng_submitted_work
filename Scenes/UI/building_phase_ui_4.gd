extends Node3D
@onready var progress_bar: ProgressBar = $SubViewport/HBoxContainer/ProgressBar
@onready var progress_bar_2: ProgressBar = $SubViewport/HBoxContainer/ProgressBar2
@onready var progress_bar_3: ProgressBar = $SubViewport/HBoxContainer/ProgressBar3
@onready var progress_bar_4: ProgressBar = $SubViewport/HBoxContainer/ProgressBar4

@export_group("saveable")
@export var current_building_phase =0
@export var is_building:bool
@export var current_building_phase_adding = 0

func _ready() -> void:
	GlobalBackgroundTimer.timer_on.connect(on_timer_on)
	GlobalBackgroundTimer.timer_off.connect(on_timer_off)

func set_current_building_phase(_phase):
	current_building_phase = _phase
	progress_bar.value = current_building_phase
	progress_bar_2.value = current_building_phase
	progress_bar_3.value = current_building_phase
	progress_bar_4.value = current_building_phase

func set_is_building(_bool):
	is_building = _bool
	if current_building_phase_adding == 1:
		current_building_phase_adding = 0
	progress_bar.value = current_building_phase + current_building_phase_adding
	progress_bar_2.value = current_building_phase + current_building_phase_adding
	progress_bar_3.value = current_building_phase + current_building_phase_adding
	progress_bar_4.value = current_building_phase + current_building_phase_adding


func on_timer_on():
	if current_building_phase_adding == 0  && is_building:
		current_building_phase_adding = 1
	progress_bar.value = current_building_phase + current_building_phase_adding
	progress_bar_2.value = current_building_phase + current_building_phase_adding
	progress_bar_3.value = current_building_phase + current_building_phase_adding
	progress_bar_4.value = current_building_phase + current_building_phase_adding


func on_timer_off():
	if current_building_phase_adding == 1:
		current_building_phase_adding = 0
	progress_bar.value = current_building_phase + current_building_phase_adding
	progress_bar_2.value = current_building_phase + current_building_phase_adding
	progress_bar_3.value = current_building_phase + current_building_phase_adding
	progress_bar_4.value = current_building_phase + current_building_phase_adding
