extends Node

var work_point:int = 0
var current_work_point:int = 0


var resorces = {
	"metal":0,
	"steel":0,
	"powder":0,
	"gold":0,
	"agate":0,
	"ruby":0
}

signal show_resorces

func calculate_work_point():
	current_work_point = work_point
	for building in get_tree().get_nodes_in_group("ActiveableBuilding"):
		current_work_point -= building.activeable_component.current_work_point_cost
	show_resorces.emit()

func apply_work_point():
	work_point = current_work_point
	show_resorces.emit()

func check_resorces(_building_name) -> bool:
	if resorces["metal"] < BuildingsAccessManager.buildings[_building_name]["cost"][0]:
		return false
	if resorces["steel"] < BuildingsAccessManager.buildings[_building_name]["cost"][1]:
		return false
	if resorces["powder"] < BuildingsAccessManager.buildings[_building_name]["cost"][2]:
		return false
	if resorces["gold"] < BuildingsAccessManager.buildings[_building_name]["cost"][3]:
		return false
	if resorces["agate"] < BuildingsAccessManager.buildings[_building_name]["cost"][4]:
		return false
	if resorces["ruby"] < BuildingsAccessManager.buildings[_building_name]["cost"][5]:
		return false
	return true

func check_resorces_good(_need :Array) ->bool:
	if resorces["metal"] < _need[0]:
		return false
	elif resorces["steel"] < _need[1]:
		return false
	elif resorces["powder"] < _need[2]:
		return false
	elif resorces["gold"] < _need[3]:
		return false
	elif resorces["agate"] < _need[4]:
		return false
	elif resorces["ruby"] < _need[5]:
		return false
	else:
		return true

func change_resorces_good(_need:Array,_zf) -> void:
	resorces["metal"]+= _need[0] * _zf
	resorces["steel"]+= _need[1] * _zf
	resorces["powder"]+= _need[2] * _zf
	resorces["gold"]+= _need[3] * _zf
	resorces["agate"]+= _need[4] * _zf
	resorces["ruby"]+= _need[5] * _zf
	show_resorces.emit()


func change_resorces(_building_name,zf):
	resorces["metal"]+= BuildingsAccessManager.buildings[_building_name]["cost"][0] * zf
	resorces["steel"]+= BuildingsAccessManager.buildings[_building_name]["cost"][1] * zf
	resorces["powder"]+= BuildingsAccessManager.buildings[_building_name]["cost"][2] * zf
	resorces["gold"]+= BuildingsAccessManager.buildings[_building_name]["cost"][3] * zf
	resorces["agate"]+= BuildingsAccessManager.buildings[_building_name]["cost"][4] * zf
	resorces["ruby"]+= BuildingsAccessManager.buildings[_building_name]["cost"][5] * zf
	show_resorces.emit()

func product_resorces(_1,_2,_3,_4,_5,_6):
	resorces["metal"]+= _1
	resorces["steel"]+= _2
	resorces["powder"]+= _3
	resorces["gold"]+= _4
	resorces["agate"]+= _5
	resorces["ruby"]+= _6
	show_resorces.emit()
