class_name StanderdBuilding
extends Node3D
@onready var head: Node3D = $Head



@onready var interactive_area: Area3D = $InteractiveArea
@onready var menu: Control
@onready var aura_glowing: MeshInstance3D = $AuraGlowing
@onready var static_body_3d: StaticBody3D = $StaticBody3D

@onready var health_component: Node3D = $HealthComponent


@export var menu_name:String
@export var building_name : String
@export var upgrade_name_1 : String
@export var upgrade_name_2 : String
@export var upgrade_name_3 : String
@export var upgrade_name_4 : String
@export var building_type:Datatype.allie_types

var holo_instance

var is_interactive = false
var is_detail_showing = false
var is_menu_showing = false
var is_holo_showing = false
var is_destoryed = false

func _ready() -> void:
	menu = get_node("/root/" + menu_name)
	interactive_area.player_enter.connect(on_player_enter)
	interactive_area.player_exit.connect(on_player_exit)
	health_component.kill.connect(on_kill)
	DayAndNightManager.phase_passed.connect(on_phase_passed)
	
	var material = preload("res://Matirial/aura_glowing_material.tres").duplicate()
	aura_glowing.set_material_override(material)
	
	hide_detail()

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
	if DayAndNightManager.current_phase == DayAndNightManager.phase.night:
		return
	is_interactive = true
	DayAndNightManager.is_global_interactive = true

func on_player_exit():
	is_interactive = false
	DayAndNightManager.is_global_interactive = false

func on_phase_passed():
	if !is_destoryed:
		functioned()

func show_detail():
	if DayAndNightManager.current_phase == DayAndNightManager.phase.night:
		return
	is_detail_showing = true
	aura_glowing.visible = true

func hide_detail():
	is_detail_showing = false
	aura_glowing.visible = false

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
	if DayAndNightManager.current_phase == DayAndNightManager.phase.night:
		return
	is_menu_showing = true
	menu.deploy(self)
	menu.show_menu()

func hide_menu():
	is_menu_showing = false
	menu.hide_menu()
	menu.initialize()

func get_build():
	pass
func on_kill():
	get_destoryed()

func get_destoryed():
	if is_destoryed == false:
		is_destoryed = true
		static_body_3d.set_collision_layer_value(1,false)
		visible = false
		NavManager.bake()

func recover():
	is_destoryed = false
	static_body_3d.set_collision_layer_value(1,true)
	visible = true
	health_component.initiate_life()

func upgrade(upgrade_name):
	var upgrade_instance = BuildingsAccessManager.buildings[upgrade_name]["scene"].instantiate()
	get_parent().add_child(upgrade_instance)
	hide_menu()
	on_player_exit()
	hide_detail()
	remove_from_group("ActiveableBuilding")
	queue_free()
	ResorsesManager.calculate_work_point()

func remove():
	hide_menu()
	on_player_exit()
	hide_detail()
	get_parent().remove()
	remove_from_group("ActiveableBuilding")
	queue_free()
	ResorsesManager.calculate_work_point()

func functioned():
	pass

#---------------------------------------------------------------------------------
func on_save_game(building_datas:Array[BuildingData]):
	var my_data = BuildingData.new()
	my_data.building_scene.pack(self)
	my_data.building_path = get_parent().get_path()
	building_datas.append(my_data)
