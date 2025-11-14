extends Node3D

@onready var interactive_area: Area3D = $InteractiveArea
@onready var foundation_menu: Control =FoundationMenu
@onready var skin: CSGMesh3D = $Skin

@onready var aura_glowing: MeshInstance3D = $AuraGlowing


@export var foundation_type:String
@export var main_color : Color

var holo_instance

var is_interactive = false
var is_detail_showing = false
var is_menu_showing = false
var is_built = false
var is_holo_showing = false

var navigation_region:NavigationRegion3D

func _ready() -> void:
	interactive_area.player_enter.connect(on_player_enter)
	interactive_area.player_exit.connect(on_player_exit)
	navigation_region = %NavigationRegion3D
	var material = preload("res://Matirial/aura_glowing_material.tres").duplicate()
	aura_glowing.set_material_override(material)
	material.set_shader_parameter("main_color", main_color)

func _process(delta: float) -> void:
	if (Input.is_action_pressed("detail")||is_interactive) && !is_detail_showing:
		show_detail()
	
	if !Input.is_action_pressed("detail") && !is_interactive && is_detail_showing:
		hide_detail()
	
	if (Input.is_action_pressed("Interacte")&&is_interactive) && !is_menu_showing:
		show_menu()
	
	if(Input.is_action_pressed("cancel")||!is_interactive)&& is_menu_showing:
		hide_menu()

func on_player_enter():
	if is_built||DayAndNightManager.current_phase == DayAndNightManager.phase.night:
		return
	is_interactive = true
	DayAndNightManager.is_global_interactive = true

func on_player_exit():
	is_interactive = false
	DayAndNightManager.is_global_interactive = false

func show_detail():
	if is_built||DayAndNightManager.current_phase == DayAndNightManager.phase.night:
		return
	is_detail_showing = true
	aura_glowing.visible = true

func hide_detail():
	is_detail_showing = false
	aura_glowing.visible= false

func show_holo(building_name):
	if !is_holo_showing:
		holo_instance = BuildingsAccessManager.buildings[building_name]["holo"].instantiate()
		is_holo_showing = true
		add_child(holo_instance)

func hide_holo():
	if is_instance_valid(holo_instance):
		is_holo_showing = false
		holo_instance.queue_free()

func show_menu():
	if is_built||DayAndNightManager.current_phase == DayAndNightManager.phase.night:
		return
	is_menu_showing = true
	foundation_menu.deploy(self)
	foundation_menu.show_menu()

func hide_menu():
	is_menu_showing = false
	foundation_menu.hide_menu()
	foundation_menu.initialize()

func build(building_name):
	var site_instace = BuildingsAccessManager.buildings[building_name]["building_site"].instantiate()
	site_instace.construct_building_name =building_name
	add_child(site_instace)
	dis_active()
	recalculate_guide_map()
	#屎山注意--------------------------------------------------------------------------------------
	#----------------------------------------------------------------------------------------------
	if building_name == "skill_center":
		BuildingsAccessManager.is_skill_building_avalable = false

func remove():
	re_active()
	recalculate_guide_map()

func dis_active():
	interactive_area.collision_mask = 32768
	is_built = true
	skin.visible = false

func re_active():
	interactive_area.collision_mask = 2
	is_built=false
	skin.visible = true

func recalculate_guide_map():
	NavManager.bake()

#---------------------------------------------------------------------------------------------------
func on_save_game(foundation_datas:Array[FoundationData]):
	var my_data = FoundationData.new()
	my_data.foundation_name = self.name
	my_data.is_built = is_built
	foundation_datas.append(my_data)

func on_load_game(foundation_datas:Array[FoundationData]):
	for foundation_data in foundation_datas:
		if foundation_data.foundation_name == self.name:
			is_built = foundation_data.is_built
			if is_built == true:
				dis_active()
			else:
				re_active()
