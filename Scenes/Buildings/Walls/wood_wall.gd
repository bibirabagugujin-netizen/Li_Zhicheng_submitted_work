extends  Node3D
class_name WallUnit
@export var my_holo:Node3D
@export var my_unit:Node3D
@export var my_upgrade_unit:Node3D
@export var my_upgrade_holo:Node3D
@export var building_type:Datatype.allie_types
@onready var static_body_3d: StaticBody3D = $StaticBody3D
@onready var hurt_area: Area3D = $HurtArea
@onready var head: Node3D = $Head

func _ready() -> void:
	my_unit.visible = false
	my_holo.visible = false
	my_upgrade_unit.visible = false
	my_upgrade_holo.visible = false
	static_body_3d.set_collision_layer_value(5,false)
	static_body_3d.set_collision_layer_value(6,false)
	remove_from_group("Buildings")


func wall_get_hit(_damage):
	get_parent().health_component.take_damage(_damage)

func apply_visual_and_collsiion():
	if get_parent().is_destoryed == true:
		static_body_3d.set_collision_layer_value(6,false)
		static_body_3d.set_collision_layer_value(5,false)
		remove_from_group("Buildings")
		my_unit.visible = false
		my_upgrade_unit.visible = false
		return
	
	if get_parent().is_built == false:
		static_body_3d.set_collision_layer_value(6,false)
		static_body_3d.set_collision_layer_value(5,false)
		remove_from_group("Buildings")
		my_unit.visible = false
		my_upgrade_unit.visible = false
		return
	
	if get_parent().is_built == true&&get_parent().is_upgrade == false:
		static_body_3d.set_collision_layer_value(6,true)
		static_body_3d.set_collision_layer_value(5,true)
		add_to_group("Buildings")
		my_unit.visible = true
		my_upgrade_unit.visible = false
		return
	
	if get_parent().is_built == true&&get_parent().is_upgrade == true:
		static_body_3d.set_collision_layer_value(6,true)
		static_body_3d.set_collision_layer_value(5,true)
		add_to_group("Buildings")
		my_unit.visible = false
		my_upgrade_unit.visible = true
		return



func show_my_holo():
	if get_parent().is_built == false:
		my_holo.visible = true
	elif get_parent().is_built == true:
		my_upgrade_holo.visible = true

func hide_my_holo():
	my_holo.visible = false
	my_upgrade_holo.visible = false

func recover():
	pass
