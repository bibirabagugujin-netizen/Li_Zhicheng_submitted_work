extends Node3D
@onready var site_menu: Control = SiteMenu
@onready var interactive_area: Area3D = $InteractiveArea
@onready var activeable_component: Node3D = $ActiveableComponent
@onready var building_phase_ui: Node3D = $building_phase_UI_3


@export_group("saveable")
@export var construct_building_name : String
@export var building_phase = 0

var max_building_phase  = 3

var is_interactive = false
var is_detail_showing = false
var is_menu_showing = false

var holo_instance

func _ready() -> void:
	activeable_component.active.connect(on_active)
	interactive_area.player_enter.connect(on_player_enter)
	interactive_area.player_exit.connect(on_player_exit)
	DayAndNightManager.phase_passed.connect(on_phase_passed)

func _process(delta: float) -> void:
	if (Input.is_action_pressed("detail")||is_interactive) && !is_detail_showing:
		show_detail()
	
	if !Input.is_action_pressed("detail") && !is_interactive && is_detail_showing:
		hide_detail()
	
	if (Input.is_action_pressed("Interacte")&&is_interactive) && !is_menu_showing:
		show_menu()
	
	if(Input.is_action_pressed("cancel")||!is_interactive)&& is_menu_showing:
		hide_menu()

func on_phase_passed():
	if activeable_component.is_active == true:
		functioned()

func on_active(_is_active):
	building_phase_ui.set_is_building(_is_active)


func on_player_enter():
	if DayAndNightManager.current_phase == DayAndNightManager.phase.night:
		return
	is_interactive = true
	DayAndNightManager.is_global_interactive = true

func on_player_exit():
	is_interactive = false
	DayAndNightManager.is_global_interactive = false

func show_detail():
	if DayAndNightManager.current_phase == DayAndNightManager.phase.night:
		return
	if is_detail_showing == false:
		is_detail_showing = true
		holo_instance = BuildingsAccessManager.buildings[construct_building_name]["holo"].instantiate()
		add_child(holo_instance)
		building_phase_ui.visible = true

func hide_detail():
	if is_detail_showing == true:
		is_detail_showing = false
		if is_instance_valid(holo_instance):
			holo_instance.queue_free()
		building_phase_ui.visible = false

func show_menu():
	if DayAndNightManager.current_phase == DayAndNightManager.phase.night:
		return
	is_menu_showing = true
	site_menu.deploy(self)
	site_menu.show_menu()

func hide_menu():
	is_menu_showing = false
	site_menu.hide_menu()
	site_menu.initialize()

func apply_build():
	var building_instance = BuildingsAccessManager.buildings[construct_building_name]["scene"].instantiate()
	get_parent().add_child(building_instance)
	building_instance.get_build()
	hide_menu()
	on_player_exit()
	hide_detail()
	activeable_component.change_activation(false)
	queue_free()
	

func cancel_build():
	hide_menu()
	on_player_exit()
	hide_detail()
	get_parent().remove()
	activeable_component.change_activation(false)
	ResorsesManager.change_resorces(construct_building_name,1)
	queue_free()
	#屎山注意--------------------------------------------------------------------------------------
	#----------------------------------------------------------------------------------------------
	if construct_building_name == "skill_center":
		BuildingsAccessManager.is_skill_building_avalable = true


func functioned():
	building_phase += 1
	building_phase_ui.set_current_building_phase(building_phase)
	if building_phase == max_building_phase:
		apply_build()

#-----------------------------------------------------------------------------------
func on_save_game(site_datas:Array[SiteData]):
	var my_data = SiteData.new()
	my_data.site_scene.pack(self)
	my_data.site_path = get_parent().get_path()
	print(my_data.site_scene)
	print(my_data.site_path)
	site_datas.append(my_data)
