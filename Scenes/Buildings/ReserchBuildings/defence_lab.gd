extends StanderdBuilding
@onready var reserch_phase_ui_3: Node3D = $reserch_phase_UI_3
@onready var activeable_component: Node3D = $ReserchActiveableComponent

@export_group("saveable")
@export var current_reserch_name :String = "n"
@export var current_reserch_phase :int = 0
@export var max_reserch_phase:int = 3
@export var is_reserching:bool = false

func _ready() -> void:
	super()
	activeable_component.active.connect(on_active)

func on_active(_is_active):
	reserch_phase_ui_3.set_is_reserching(_is_active)

func show_detail():
	super()
	if current_reserch_name != "n":
		reserch_phase_ui_3.visible = true

func hide_detail():
	super()
	reserch_phase_ui_3.visible = false


func functioned():
	if activeable_component.is_active == true:
		if current_reserch_name != "n":
			current_reserch_phase += 1
		reserch_phase_ui_3.set_current_reserch_phase(current_reserch_phase)
		if current_reserch_phase == max_reserch_phase:
			finish_reserch(current_reserch_name)

func begin_reserch(_reserch_name):
	is_reserching = true
	ReserchManager.reserch_status[_reserch_name]["is_studying"] = true
	current_reserch_name = _reserch_name
	current_reserch_phase = 0
	reserch_phase_ui_3.set_current_reserch_phase(current_reserch_phase)
	hide_menu()
	show_detail()

func finish_reserch(_reserch_name):
	is_reserching = false
	ReserchManager.reserch_status[_reserch_name]["is_studyed"] = true
	ReserchManager.reserch_status[_reserch_name]["is_studying"] = false
	current_reserch_name = "n"
	current_reserch_phase = 0
	reserch_phase_ui_3.set_current_reserch_phase(current_reserch_phase)
