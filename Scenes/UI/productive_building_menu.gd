extends Control
@onready var upgrade_container: GridContainer = $VBoxContainer/HboxContainer/VBoxContainer2/UpgradeContainer
@onready var production_container: GridContainer = $VBoxContainer/HboxContainer/VBoxContainer2/ProductionContainer


@onready var active_button: Button = $VBoxContainer/HboxContainer/VBoxContainer/ActiveButton
@onready var delete_button: Button = $VBoxContainer/HboxContainer/VBoxContainer/DeleteButton
@onready var label: Label = $VBoxContainer/Label

var current_building
var is_delete_pressed
var delete_hold_time :float = 0

func _ready() -> void:
	hide_menu()
	initialize()
	active_button.toggled.connect(on_active_button_toggled)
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
	for button in upgrade_container.get_children():
		button.queue_free()
	for button in production_container.get_children():
		button.queue_free()
	EmptyButton._grab_foucs()

func deploy(_self):
	current_building = _self
	#----------------------------------------------正确部署激活按钮并选中
	label.text = BuildingsAccessManager.buildings[current_building.building_name]["discription"]
	active_button.set_pressed_no_signal(current_building.activeable_component.is_active)
	active_button.grab_focus()
	#----------------------------------------------部署升级按钮
	if current_building.upgrade_name_1 != "n":
		if BuildingsAccessManager.buildings[current_building.upgrade_name_1]["upgradeable"] == true:
			var button = BuildingsAccessManager.buildings[current_building.upgrade_name_1]["button"].instantiate()
			button.pressed.connect(func():on_pressed(current_building.upgrade_name_1))
			button.mouse_entered.connect(func():on_mouse_entered(current_building.upgrade_name_1))
			button.mouse_exited.connect(func():on_mouse_exited(current_building.upgrade_name_1))
			button.focus_entered.connect(func():on_mouse_entered(current_building.upgrade_name_1))
			button.focus_exited.connect(func():on_mouse_exited(current_building.upgrade_name_1))
			upgrade_container.add_child(button)
	if current_building.upgrade_name_2 != "n":
		if BuildingsAccessManager.buildings[current_building.upgrade_name_2]["upgradeable"] == true:
			var button = BuildingsAccessManager.buildings[current_building.upgrade_name_2]["button"].instantiate()
			button.pressed.connect(func():on_pressed(current_building.upgrade_name_2))
			button.mouse_entered.connect(func():on_mouse_entered(current_building.upgrade_name_2))
			button.mouse_exited.connect(func():on_mouse_exited(current_building.upgrade_name_2))
			button.focus_entered.connect(func():on_mouse_entered(current_building.upgrade_name_2))
			button.focus_exited.connect(func():on_mouse_exited(current_building.upgrade_name_2))
			upgrade_container.add_child(button)
	if current_building.upgrade_name_3 != "n":
		if BuildingsAccessManager.buildings[current_building.upgrade_name_3]["upgradeable"] == true:
			var button = BuildingsAccessManager.buildings[current_building.upgrade_name_3]["button"].instantiate()
			button.pressed.connect(func():on_pressed(current_building.upgrade_name_3))
			button.mouse_entered.connect(func():on_mouse_entered(current_building.upgrade_name_3))
			button.mouse_exited.connect(func():on_mouse_exited(current_building.upgrade_name_3))
			button.focus_entered.connect(func():on_mouse_entered(current_building.upgrade_name_3))
			button.focus_exited.connect(func():on_mouse_exited(current_building.upgrade_name_3))
			upgrade_container.add_child(button)
	if current_building.upgrade_name_4 != "n":
		if BuildingsAccessManager.buildings[current_building.upgrade_name_4]["upgradeable"] == true:
			var button = BuildingsAccessManager.buildings[current_building.upgrade_name_4]["button"].instantiate()
			button.pressed.connect(func():on_pressed(current_building.upgrade_name_4))
			button.mouse_entered.connect(func():on_mouse_entered(current_building.upgrade_name_4))
			button.mouse_exited.connect(func():on_mouse_exited(current_building.upgrade_name_4))
			button.focus_entered.connect(func():on_mouse_entered(current_building.upgrade_name_4))
			button.focus_exited.connect(func():on_mouse_exited(current_building.upgrade_name_4))
			upgrade_container.add_child(button)
	#----------------------------------------------------------------------------------------------------------
	if current_building.mode_1_name != "n":
		if ProductionManager.modes[current_building.mode_1_name]["accessable"] == true:
			var button = ProductionManager.modes[current_building.mode_1_name]["button"].instantiate()
			button.pressed.connect(func():on_mode_pressed(current_building.mode_1_name,button))
			button.mouse_entered.connect(func():on_mode_mouse_entered(current_building.mode_1_name))
			button.mouse_exited.connect(func():on_mode_mouse_exited(current_building.mode_1_name))
			button.focus_entered.connect(func():on_mode_mouse_entered(current_building.mode_1_name))
			button.focus_exited.connect(func():on_mode_mouse_exited(current_building.mode_1_name))
			button.toggle_mode = true
			if current_building.current_mode_name == current_building.mode_1_name:
				button.set_pressed_no_signal(true)
			production_container.add_child(button)
	if current_building.mode_2_name != "n":
		if ProductionManager.modes[current_building.mode_2_name]["accessable"] == true:
			var button = ProductionManager.modes[current_building.mode_2_name]["button"].instantiate()
			button.pressed.connect(func():on_mode_pressed(current_building.mode_2_name,button))
			button.mouse_entered.connect(func():on_mode_mouse_entered(current_building.mode_2_name))
			button.mouse_exited.connect(func():on_mode_mouse_exited(current_building.mode_2_name))
			button.focus_entered.connect(func():on_mode_mouse_entered(current_building.mode_2_name))
			button.focus_exited.connect(func():on_mode_mouse_exited(current_building.mode_2_name))
			button.toggle_mode = true
			if current_building.current_mode_name == current_building.mode_2_name:
				button.set_pressed_no_signal(true)
			production_container.add_child(button)
	if current_building.mode_3_name != "n":
		if ProductionManager.modes[current_building.mode_3_name]["accessable"] == true:
			var button = ProductionManager.modes[current_building.mode_3_name]["button"].instantiate()
			button.pressed.connect(func():on_mode_pressed(current_building.mode_3_name,button))
			button.mouse_entered.connect(func():on_mode_mouse_entered(current_building.mode_3_name))
			button.mouse_exited.connect(func():on_mode_mouse_exited(current_building.mode_3_name))
			button.focus_entered.connect(func():on_mode_mouse_entered(current_building.mode_3_name))
			button.focus_exited.connect(func():on_mode_mouse_exited(current_building.mode_3_name))
			button.toggle_mode = true
			if current_building.current_mode_name == current_building.mode_3_name:
				button.set_pressed_no_signal(true)
			production_container.add_child(button)
	if current_building.mode_4_name != "n":
		if ProductionManager.modes[current_building.mode_4_name]["accessable"] == true:
			var button = ProductionManager.modes[current_building.mode_4_name]["button"].instantiate()
			button.pressed.connect(func():on_mode_pressed(current_building.mode_4_name,button))
			button.mouse_entered.connect(func():on_mode_mouse_entered(current_building.mode_4_name))
			button.mouse_exited.connect(func():on_mode_mouse_exited(current_building.mode_4_name))
			button.focus_entered.connect(func():on_mode_mouse_entered(current_building.mode_4_name))
			button.focus_exited.connect(func():on_mode_mouse_exited(current_building.mode_4_name))
			button.toggle_mode = true
			if current_building.current_mode_name == current_building.mode_4_name:
				button.set_pressed_no_signal(true)
			production_container.add_child(button)
	
	
	if upgrade_container.get_child_count() > 0:
		upgrade_container.get_child(0).grab_focus()

func show_menu():
	position = Vector2(0,0)
	GlobalManager.is_menu_opening = true

func hide_menu():
	position = Vector2(-10000,-10000)
	GlobalManager.is_menu_opening = false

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

func on_mode_pressed(_name,_button):
	for button:Button in production_container.get_children():
		button.set_pressed_no_signal(false)
	_button.set_pressed_no_signal(true)
	current_building.change_mode(ProductionManager.modes[_name]["mode_name"])

func on_mode_mouse_entered(_name):
	label.text = ProductionManager.modes[_name]["discription"]

func on_mode_mouse_exited(_name):
	label.text = ProductionManager.modes[current_building.current_mode_name]["discription"]


func on_active_button_toggled(_bool):
	current_building.activeable_component.change_activation(_bool)

func on_delete_button_pressed():
	is_delete_pressed = true

func delete():
	hide_menu()
	initialize()
	current_building.remove()
