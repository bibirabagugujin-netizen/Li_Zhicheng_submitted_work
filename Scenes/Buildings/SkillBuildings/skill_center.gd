extends StanderdBuilding
@onready var activeable_component: Node3D = $DefenceBuildingActiveableComponent


@export var skill_names:Array

@export_group("saveable")
@export var select_skill_name:String = "n"

func _ready() -> void:
	super()
	activeable_component.active.connect(on_active)
	DayAndNightManager.night_begin.connect(on_night_begin)
	DayAndNightManager.night_end.connect(on_night_end)

func on_active(_is_active):
	pass

func on_night_begin():
	if activeable_component.is_active == true:
		SkillManager.current_skill = select_skill_name
	if select_skill_name == "n" || activeable_component.is_active == false:
		SkillManager.current_skill = "strong_shoot"

func on_night_end():
	SkillManager.current_skill = "strong_shoot"

#屎山注意--------------------------------------------------------------------------------------
#----------------------------------------------------------------------------------------------

func get_build(): 
	super()
	BuildingsAccessManager.is_skill_building_avalable = false

func remove():
	super()
	BuildingsAccessManager.is_skill_building_avalable = true

func get_destoryed():
	super()
	SkillManager.current_skill = "strong_shoot"
#---------------------------switchabel components
func change_select_skill(_skill_name):
	select_skill_name = _skill_name
