extends Control

var current_site
var is_delete_pressed
var delete_hold_time :float = 0
@onready var active_button: Button = $VBoxContainer/HboxContainer/VBoxContainer/ActiveButton
@onready var delete_button: Button = $VBoxContainer/HboxContainer/VBoxContainer/DeleteButton
@onready var label: Label = $VBoxContainer/Label


func _ready() -> void:
	initialize()
	hide_menu()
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
	EmptyButton._grab_foucs()

func deploy(_self):
	current_site = _self
	label.text = BuildingsAccessManager.buildings[current_site.construct_building_name]["discription"]
	active_button.set_pressed_no_signal(current_site.activeable_component.is_active)
	active_button.grab_focus()

func show_menu():
	position = Vector2(0,0)
	GlobalManager.is_menu_opening = true

func hide_menu():
	position = Vector2(-10000,-10000)
	GlobalManager.is_menu_opening = false

func on_active_button_toggled(_bool):
	current_site.activeable_component.change_activation(_bool)

func on_delete_button_pressed():
	is_delete_pressed = true

func delete():
	hide_menu()
	initialize()
	if is_instance_valid(current_site):
		current_site.cancel_build()
