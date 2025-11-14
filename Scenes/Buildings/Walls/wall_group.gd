extends Node3D
class_name WallGroup

@onready var interactive_area: Area3D = $InteractiveArea
@onready var menu: Control
@onready var aura_glowing: MeshInstance3D = $AuraGlowing
@onready var health_component: Node3D = $HealthComponent


@export var menu_name:String
@export var building_name : String
@export var upgrade_name_1 : String
@export var upgrade_name_2 : String
@export var upgrade_name_3 : String
@export var upgrade_name_4 : String
@export var building_type:Datatype.allie_types

var is_built:bool = false
var is_upgrade:bool= false
var is_destoryed:bool = false

var holo_instance

var is_interactive = false
var is_detail_showing = false
var is_menu_showing = false
var is_holo_showing = false


func _ready() -> void:
	menu = get_node("/root/" + menu_name)
	interactive_area.player_enter.connect(on_player_enter)
	interactive_area.player_exit.connect(on_player_exit)
	DayAndNightManager.night_end.connect(on_night_end)
	health_component.kill.connect(on_kill)
	
	var material = preload("res://Matirial/aura_glowing_material.tres").duplicate()
	aura_glowing.set_material_override(material)

func _process(delta: float) -> void:
	if is_built:
		if (Input.is_action_pressed("detail")||is_interactive) && !is_detail_showing:
			show_detail()
		if !Input.is_action_pressed("detail") && !is_interactive && is_detail_showing:
			hide_detail()
		if (Input.is_action_pressed("Interacte")&&is_interactive) && !is_menu_showing:
			show_menu()
		if(Input.is_action_pressed("cancel")||!is_interactive)&& is_menu_showing:
			hide_menu()

func on_player_enter():
	if is_built:
		if DayAndNightManager.current_phase == DayAndNightManager.phase.night:
			return
		is_interactive = true
		DayAndNightManager.is_global_interactive = true

func on_player_exit():
	is_interactive = false
	DayAndNightManager.is_global_interactive = false

func on_night_end():
	if is_built:
		recover()

func show_detail():
	if is_built:
		if DayAndNightManager.current_phase == DayAndNightManager.phase.night:
			return
		is_detail_showing = true
		aura_glowing.visible = true

func hide_detail():
	is_detail_showing = false
	aura_glowing.visible = false

func show_holo(_name):
	if !is_holo_showing:
		for child in get_children():
			if child is WallUnit:
				child.show_my_holo()

func hide_holo():
	for child in get_children():
			if child is WallUnit:
				child.hide_my_holo()


func show_menu():
	if is_built:
		if DayAndNightManager.current_phase == DayAndNightManager.phase.night:
			return
		is_menu_showing = true
		menu.deploy(self)
		menu.show_menu()

func hide_menu():
	if is_built:
		is_menu_showing = false
		menu.hide_menu()
		menu.initialize()

#------------------------------------------------------------------
func initiate():
	pass


func build():
	is_built = true
	health_component.max_health = 700
	for child in get_children():
		if child is WallUnit:
			child.apply_visual_and_collsiion()
	NavManager.call_deferred("bake")

func upgrade(_name):
	is_upgrade = true
	upgrade_name_1 = "n"
	health_component.max_health = 2000
	is_built = true
	for child in get_children():
		if child is WallUnit:
			child.apply_visual_and_collsiion()
	
	
	hide_menu()
	on_player_exit()
	hide_detail()

func remove():
	is_built = false
	health_component.max_health = 0
	is_upgrade = false
	upgrade_name_1 = "stone_wall"
	for child in get_children():
		if child is WallUnit:
			child.apply_visual_and_collsiion()
	
	hide_menu()
	on_player_exit()
	hide_detail()
	get_parent().remove()


#------------------------------------------------------------------
func on_kill():
	get_destoryed()
func get_destoryed():
	is_destoryed = true
	for child in get_children():
		if child is WallUnit:
			child.apply_visual_and_collsiion()
	NavManager.call_deferred("bake")


func recover():
	if is_built:
		is_destoryed = false
		for child in get_children():
			if child is WallUnit:
				child.apply_visual_and_collsiion()
		health_component.initiate_life()
	NavManager.call_deferred("bake")

#----------------------------------------------------------------------save
func on_save_game(wall_group_datas:Array[WallGroupData]):
	var my_data = WallGroupData.new()
	my_data.wall_group_path = get_path()
	my_data.is_built = is_built
	my_data.is_upgrade = is_upgrade
	wall_group_datas.append(my_data)

func on_load_game(wall_group_datas:Array[WallGroupData]):
	for wall_group_data in wall_group_datas:
		if wall_group_data.wall_group_path == str(get_path()):
			is_built = wall_group_data.is_built
			is_upgrade = wall_group_data.is_upgrade
			if is_upgrade:
				upgrade_name_1 = "n"
			else:
				upgrade_name_1 = "stone_wall"
			for child in get_children():
				if child is WallUnit:
					child.apply_visual_and_collsiion()
			#if is_built == true:
				#build()
			#else:
				#is_built = false
				#for child in get_children():
					#if child is WallUnit:
						#child.apply_visual_and_collsiion()
				#hide_menu()
				#on_player_exit()
				#hide_detail()
