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
	if BuildingsAccessManager.buildings[current_foundation.dedicated_building_name]["dedicated"] == true:
		var button = BuildingsAccessManager.buildings[current_foundation.dedicated_building_name]["button"].instantiate()
		button.pressed.connect(func():on_pressed(current_foundation.dedicated_building_name))
		button.mouse_entered.connect(func():on_mouse_entered(current_foundation.dedicated_building_name))
		button.mouse_exited.connect(func():on_mouse_exited(current_foundation.dedicated_building_name))
		button.focus_entered.connect(func():on_mouse_entered(current_foundation.dedicated_building_name))
		button.focus_exited.connect(func():on_mouse_exited(current_foundation.dedicated_building_name))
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
		current_foundation.build()
		ResorsesManager.change_resorces(_name,-1)
	else :
		print("you cant build "+_name)
#这个地方很反直觉的在菜单里按钮上修改和检测资源

func on_mouse_entered(_name):
	label.text = BuildingsAccessManager.buildings[_name]["discription"]
	current_foundation.hide_holo()
	current_foundation.show_holo()

func on_mouse_exited(_name):
	current_foundation.hide_holo()
