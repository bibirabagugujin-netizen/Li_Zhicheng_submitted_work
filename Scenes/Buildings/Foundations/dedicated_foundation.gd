extends Node3D

@onready var interactive_area: Area3D = $InteractiveArea
@onready var dedicated_foundation_menu: Control = DedicatedFoundationMenu
@onready var aura_glowing: MeshInstance3D = $AuraGlowing
@onready var skin: CSGMesh3D = $Skin




@export var dedicated_building_name:String
@export var dedicated_building:Node3D

var holo_instance

var is_interactive = false
var is_detail_showing = false
var is_menu_showing = false
var is_built = false
var is_holo_showing = false

func _ready() -> void:
	interactive_area.player_enter.connect(on_player_enter)
	interactive_area.player_exit.connect(on_player_exit)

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
	show_holo()
	aura_glowing.visible = true
	is_detail_showing = true

func hide_detail():
	hide_holo()
	aura_glowing.visible = false
	is_detail_showing = false

func show_holo():
	dedicated_building.show_holo("n")
	if !is_holo_showing:
		is_holo_showing = true

func hide_holo():
	dedicated_building.hide_holo()
	is_holo_showing = false

func show_menu():
	if is_built||DayAndNightManager.current_phase == DayAndNightManager.phase.night:
		return
	is_menu_showing = true
	dedicated_foundation_menu.deploy(self)
	dedicated_foundation_menu.show_menu()

func hide_menu():
	is_menu_showing = false
	dedicated_foundation_menu.hide_menu()
	dedicated_foundation_menu.initialize()

func build():
	var site_instace = BuildingsAccessManager.buildings[dedicated_building_name]["building_site"].instantiate()
	site_instace.construct_building_name =dedicated_building_name
	site_instace.construct_building_path = dedicated_building.get_path()
	add_child(site_instace)
	dis_active()
	recalculate_guide_map()


func remove():
	#dedicated_building.initialize()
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

#------------------------------------------------------------------------------------------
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
