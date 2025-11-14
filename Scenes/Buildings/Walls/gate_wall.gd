extends  WallUnit

@onready var static_body_3d_2: StaticBody3D = $StaticBody3D2

func _ready() -> void:
	my_unit.visible = false
	my_holo.visible = false
	my_upgrade_unit.visible = false
	my_upgrade_holo.visible = false
	
	static_body_3d.set_collision_layer_value(6,false)
	static_body_3d.set_collision_layer_value(5,false)
	static_body_3d_2.set_collision_layer_value(5,false)
	static_body_3d_2.set_collision_layer_value(6,false)
	remove_from_group("Buildings")


func wall_get_hit(_damage):
	get_parent().health_component.take_damage(_damage)

func apply_visual_and_collsiion():
	if get_parent().is_destoryed == true:
		static_body_3d.set_collision_layer_value(6,false)
		static_body_3d.set_collision_layer_value(5,false)
		static_body_3d_2.set_collision_layer_value(5,false)
		static_body_3d_2.set_collision_layer_value(6,false)
		remove_from_group("Buildings")
		my_unit.visible = false
		my_upgrade_unit.visible = false
		return
	
	if get_parent().is_built == false:
		static_body_3d.set_collision_layer_value(6,false)
		static_body_3d.set_collision_layer_value(5,false)
		static_body_3d_2.set_collision_layer_value(5,false)
		static_body_3d_2.set_collision_layer_value(6,false)
		remove_from_group("Buildings")
		my_unit.visible = false
		my_upgrade_unit.visible = false
		return
	
	if get_parent().is_built == true&&get_parent().is_upgrade == false:
		static_body_3d.set_collision_layer_value(6,false)
		static_body_3d.set_collision_layer_value(5,true)
		static_body_3d_2.set_collision_layer_value(5,false)
		static_body_3d_2.set_collision_layer_value(6,true)
		add_to_group("Buildings")
		my_unit.visible = true
		my_upgrade_unit.visible = false
		return
	
	if get_parent().is_built == true&&get_parent().is_upgrade == true:
		static_body_3d.set_collision_layer_value(6,false)
		static_body_3d.set_collision_layer_value(5,true)
		static_body_3d_2.set_collision_layer_value(5,false)
		static_body_3d_2.set_collision_layer_value(6,true)
		add_to_group("Buildings")
		my_unit.visible = false
		my_upgrade_unit.visible = true
		return

#func build_my_unit():
	#print("i build")
	#my_unit.visible = true
	#static_body_3d.set_collision_layer_value(6,false)
	#static_body_3d.set_collision_layer_value(5,true)
	#static_body_3d_2.set_collision_layer_value(5,false)
	#static_body_3d_2.set_collision_layer_value(6,true)
	#add_to_group("Buildings")
#
#func remove_my_unit():
	#my_unit.visible = false
	#static_body_3d.set_collision_layer_value(6,false)
	#static_body_3d.set_collision_layer_value(5,false)
	#static_body_3d_2.set_collision_layer_value(5,false)
	#static_body_3d_2.set_collision_layer_value(6,false)
	#remove_from_group("Buildings")
#
#func destory_my_unit():
	#my_unit.visible = false
	#static_body_3d.set_collision_layer_value(6,false)
	#static_body_3d.set_collision_layer_value(5,false)
	#static_body_3d_2.set_collision_layer_value(5,false)
	#static_body_3d_2.set_collision_layer_value(6,false)
	#remove_from_group("Buildings")
#
func recover():
	pass
