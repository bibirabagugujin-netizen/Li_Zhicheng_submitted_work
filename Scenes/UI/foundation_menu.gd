extends Control
@onready var grid_container: GridContainer = $VBoxContainer/GridContainer
@onready var label: Label = $VBoxContainer/Label

var current_foundation

func _ready() -> void:
	hide_menu()
	initialize()

func initialize():
	for button in grid_container.get_children():
		button.queue_free()
	EmptyButton._grab_foucs()

func deploy(_self):
	current_foundation = _self
	for building_name in BuildingsAccessManager.buildings.keys():
		if BuildingsAccessManager.buildings[building_name][current_foundation.foundation_type] == true:
			#屎山注意--------------------------------------------------------------------------------------
			#----------------------------------------------------------------------------------------------
			if building_name =="skill_center":
				if BuildingsAccessManager.is_skill_building_avalable == true:
					var button = BuildingsAccessManager.buildings[building_name]["button"].instantiate()
					button.pressed.connect(func():on_pressed(building_name))
					button.mouse_entered.connect(func():on_mouse_entered(building_name))
					button.mouse_exited.connect(func():on_mouse_exited(building_name))
					button.focus_entered.connect(func():on_mouse_entered(building_name))
					button.focus_exited.connect(func():on_mouse_exited(building_name))
					grid_container.add_child(button)
			else :
				var button = BuildingsAccessManager.buildings[building_name]["button"].instantiate()
				button.pressed.connect(func():on_pressed(building_name))
				button.mouse_entered.connect(func():on_mouse_entered(building_name))
				button.mouse_exited.connect(func():on_mouse_exited(building_name))
				button.focus_entered.connect(func():on_mouse_entered(building_name))
				button.focus_exited.connect(func():on_mouse_exited(building_name))
				grid_container.add_child(button)

		if grid_container.get_child_count() > 0:
			grid_container.get_child(0).grab_focus()

func show_menu():
	position = Vector2(0,0)
	GlobalManager.is_menu_opening = true

func hide_menu():
	position = Vector2(-10000,-10000)
	GlobalManager.is_menu_opening = false

func on_pressed(_name):
	if ResorsesManager.check_resorces(_name):
		current_foundation.build(_name)
		ResorsesManager.change_resorces(_name,-1)
	else :
		TempUi.show_small_text("没有足够的资源")
#这个地方很反直觉的在菜单里按钮上修改和检测资源

func on_mouse_entered(_name):
	label.text = BuildingsAccessManager.buildings[_name]["discription"]
	current_foundation.hide_holo()
	current_foundation.show_holo(_name)

func on_mouse_exited(_name):
	current_foundation.hide_holo()
