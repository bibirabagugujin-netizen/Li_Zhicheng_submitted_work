extends Control
@onready var grid_container: GridContainer = $VBoxContainer/HboxContainer/GridContainer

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
	for button in grid_container.get_children():
		button.queue_free()
	EmptyButton._grab_foucs()


func deploy(_self):
	current_building = _self
	
	active_button.set_pressed_no_signal(current_building.activeable_component.is_active)
	active_button.grab_focus()
	active_button.mouse_entered.connect(on_mouse_entered_active_button)
	active_button.focus_entered.connect(on_mouse_entered_active_button)
	
	for reserch_name in ReserchManager.reserch.keys():
		if current_building.is_reserching == false:
			if ReserchManager.reserch[reserch_name]["accessable"] == true && ReserchManager.reserch[reserch_name]["is_studyable"].call() == true:
				var button = ReserchManager.reserch[reserch_name]["button"].instantiate()
				button.pressed.connect(func():on_pressed(reserch_name,button))
				button.mouse_entered.connect(func():on_mouse_entered(reserch_name))
				button.mouse_exited.connect(func():on_mouse_exited(reserch_name))
				button.focus_entered.connect(func():on_mouse_entered(reserch_name))
				button.focus_exited.connect(func():on_mouse_exited(reserch_name))
				button.toggle_mode = true
				if current_building.current_reserch_name == reserch_name:
					button.set_pressed_no_signal(true)
				grid_container.add_child(button)
	if grid_container.get_child_count() > 0:
		grid_container.get_child(0).grab_focus()
	else:
		active_button.grab_focus()


func on_pressed(_name,_button):
	for button:Button in grid_container.get_children():
		button.set_pressed_no_signal(false)
	_button.set_pressed_no_signal(true)
	if ResorsesManager.check_resorces_good(ReserchManager.reserch[_name]["cost"]):
		current_building.begin_reserch(_name)
		current_building.activeable_component.change_activation(true)
		active_button.set_pressed_no_signal(true)
		ResorsesManager.change_resorces_good(ReserchManager.reserch[_name]["cost"],-1)
	else :
		TempUi.show_small_text("没有足够的资源")
#这个地方很反直觉的在菜单里按钮上修改和检测资源

func on_mouse_entered(_name):
	label.text = ReserchManager.reserch[_name]["discription"]

func on_mouse_exited(_name):
	pass


#----------------------------------------------------------------
func on_active_button_toggled(_bool):
	if current_building.current_reserch_name == "n":
		print("你还没有选择一个研究选项")
		active_button.set_pressed_no_signal(false)
		return
	current_building.activeable_component.change_activation(_bool)

func on_mouse_entered_active_button():
	label.text = "当前研究:"+str(current_building.current_reserch_name)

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
