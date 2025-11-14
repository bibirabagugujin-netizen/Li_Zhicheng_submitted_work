extends Control
@onready var upgrade_container: GridContainer = $VBoxContainer/HboxContainer/VBoxContainer2/UpgradeContainer
@onready var skill_container: GridContainer = $VBoxContainer/HboxContainer/VBoxContainer2/SkillContainer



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
	for button in skill_container.get_children():
		button.queue_free()
	EmptyButton._grab_foucs()

func deploy(_self):
	current_building = _self
	#----------------------------------------------正确部署激活按钮并选中
	label.text = BuildingsAccessManager.buildings[current_building.building_name]["discription"]
	active_button.set_pressed_no_signal(current_building.activeable_component.is_active)
	if DayAndNightManager.current_phase == DayAndNightManager.phase.morning:
		active_button.disabled = true
	else:
		active_button.disabled =false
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
	for skill_name in current_building.skill_names:
		if SkillManager.skills[skill_name]["avalable"] == true:
			var button = SkillManager.skills[skill_name]["button"].instantiate()
			button.pressed.connect(func():on_skill_pressed(skill_name,button))
			button.mouse_entered.connect(func():on_skill_mouse_entered(skill_name))
			button.mouse_exited.connect(func():on_skill_mouse_exited(skill_name))
			button.focus_entered.connect(func():on_skill_mouse_entered(skill_name))
			button.focus_exited.connect(func():on_skill_mouse_exited(skill_name))
			button.toggle_mode = true
			if current_building.select_skill_name == skill_name:
				button.set_pressed_no_signal(true)
			skill_container.add_child(button)
	
	if skill_container.get_child_count() > 0:
		skill_container.get_child(0).grab_focus()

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
		print("you cant build "+_name)
#这个地方很反直觉的在菜单里按钮上修改和检测资源

func on_mouse_entered(_name):
	label.text = BuildingsAccessManager.buildings[_name]["discription"]
	current_building.hide_holo()
	current_building.show_holo(_name)

func on_mouse_exited(_name):
	label.text = BuildingsAccessManager.buildings[current_building.building_name]["discription"]
	#得想想看
	current_building.hide_holo()

func on_skill_pressed(_name,_button):
	for button:Button in skill_container.get_children():
		button.set_pressed_no_signal(false)
	_button.set_pressed_no_signal(true)
	current_building.change_select_skill(_name)
	current_building.hide_menu()

func on_skill_mouse_entered(_name):
	label.text = SkillManager.skills[_name]["discription"]

func on_skill_mouse_exited(_name):
	label.text = ""


func on_active_button_toggled(_bool):
	current_building.activeable_component.change_activation(_bool)

func on_delete_button_pressed():
	is_delete_pressed = true

func delete():
	hide_menu()
	initialize()
	current_building.remove()
