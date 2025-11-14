extends Area3D
@onready var health_component: Node3D = $"../HealthComponent"


func get_hit(_damage:float):
	if get_parent().get("health_component")!= null:
		get_parent().health_component.take_damage(_damage)
	elif get_parent().has_method("wall_get_hit"):
		get_parent().wall_get_hit(_damage)

func get_burn(_t,_d):
	health_component.get_burn(_t,_d)
