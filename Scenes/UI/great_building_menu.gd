extends Control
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
	EmptyButton._grab_foucs()


func deploy(_self):
	current_building = _self
	label.text = BuildingsAccessManager.buildings[current_building.building_name]["discription"]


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
