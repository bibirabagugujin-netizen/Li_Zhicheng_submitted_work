extends Control
@onready var grid_container: GridContainer = $VBoxContainer/HboxContainer/GridContainer

@onready var delete_button: Button = $VBoxContainer/HboxContainer/VBoxContainer/DeleteButton
@onready var label: Label = $VBoxContainer/Label

var current_building
var is_delete_pressed
var delete_hold_time :float = 0

func _ready() -> void:
	hide_menu()
	initialize()
	delete_button.pressed.connect(on_delete_button_pressed)

func _process(delta: float) -> void:
	if is_delete_pressed:
		if Input.is_action_pressed("Interacte")||Input.is_action_pressed("click"):
			delete_hold_time += delta      
			CameraManager.shake(delete_hold_time *0.3, 0.1)
			if delete_hold_time > 1.5:
				delete()
				is_delete_pressed = false
				delete_hold_time = 0
		else:
			is_delete_pressed = false
			delete_hold_time = 0


func initialize():
	for button in grid_container.get_children():
		button.queue_free()
	EmptyButton._grab_foucs()


func deploy(_self):
	current_building = _self
	if current_building.upgrade_name_1 != "n":
		if BuildingsAccessManager.buildings[current_building.upgrade_name_1]["upgradeable"] == true:
			var button = BuildingsAccessManager.buildings[current_building.upgrade_name_1]["button"].instantiate()
			button.pressed.connect(func():on_pressed(current_building.upgrade_name_1))
			button.mouse_entered.connect(func():on_mouse_entered(current_building.upgrade_name_1))
			button.mouse_exited.connect(func():on_mouse_exited(current_building.upgrade_name_1))
			button.focus_entered.connect(func():on_mouse_entered(current_building.upgrade_name_1))
			button.focus_exited.connect(func():on_mouse_exited(current_building.upgrade_name_1))
			grid_container.add_child(button)
	if current_building.upgrade_name_2 != "n":
		if BuildingsAccessManager.buildings[current_building.upgrade_name_2]["upgradeable"] == true:
			var button = BuildingsAccessManager.buildings[current_building.upgrade_name_2]["button"].instantiate()
			button.pressed.connect(func():on_pressed(current_building.upgrade_name_2))
			button.mouse_entered.connect(func():on_mouse_entered(current_building.upgrade_name_2))
			button.mouse_exited.connect(func():on_mouse_exited(current_building.upgrade_name_2))
			button.focus_entered.connect(func():on_mouse_entered(current_building.upgrade_name_2))
			button.focus_exited.connect(func():on_mouse_exited(current_building.upgrade_name_2))
			grid_container.add_child(button)
	if current_building.upgrade_name_3 != "n":
		if BuildingsAccessManager.buildings[current_building.upgrade_name_3]["upgradeable"] == true:
			var button = BuildingsAccessManager.buildings[current_building.upgrade_name_3]["button"].instantiate()
			button.pressed.connect(func():on_pressed(current_building.upgrade_name_3))
			button.mouse_entered.connect(func():on_mouse_entered(current_building.upgrade_name_3))
			button.mouse_exited.connect(func():on_mouse_exited(current_building.upgrade_name_3))
			button.focus_entered.connect(func():on_mouse_entered(current_building.upgrade_name_3))
			button.focus_exited.connect(func():on_mouse_exited(current_building.upgrade_name_3))
			grid_container.add_child(button)
	if current_building.upgrade_name_4 != "n":
		if BuildingsAccessManager.buildings[current_building.upgrade_name_4]["upgradeable"] == true:
			var button = BuildingsAccessManager.buildings[current_building.upgrade_name_4]["button"].instantiate()
			button.pressed.connect(func():on_pressed(current_building.upgrade_name_4))
			button.mouse_entered.connect(func():on_mouse_entered(current_building.upgrade_name_4))
			button.mouse_exited.connect(func():on_mouse_exited(current_building.upgrade_name_4))
			button.focus_entered.connect(func():on_mouse_entered(current_building.upgrade_name_4))
			button.focus_exited.connect(func():on_mouse_exited(current_building.upgrade_name_4))
			grid_container.add_child(button)
	
	if grid_container.get_child_count() > 0:
		grid_container.get_child(0).grab_focus()
	else:
		delete_button.grab_focus()

func on_pressed(_name):
	if ResorsesManager.check_resorces(_name):
		current_building.upgrade(_name)
		ResorsesManager.change_resorces(_name,-1)
	else :
		TempUi.show_small_text("没有足够的资源")
#这个地方很反直觉的在菜单里按钮上修改和检测资源

func on_mouse_entered(_name):
	label.text = BuildingsAccessManager.buildings[_name]["discription"]
	current_building.hide_holo()
	current_building.show_holo(_name)

func on_mouse_exited(_name):
	label.text = BuildingsAccessManager.buildings[current_building.building_name]["discription"]
	#得想想看
	current_building.hide_holo()



#----------------------------------------------------------------

func on_delete_button_pressed():
	is_delete_pressed = true

func delete():
	hide_menu()
	initialize()
	current_building.remove()

func show_menu():
	position = Vector2(0,0)
	GlobalManager.is_menu_opening = true

func hide_menu():
	position = Vector2(-10000,-10000)
	GlobalManager.is_menu_opening = false
