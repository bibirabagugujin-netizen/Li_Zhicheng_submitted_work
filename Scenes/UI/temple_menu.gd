extends Control
@onready var grid_container: GridContainer = $VBoxContainer/HboxContainer/GridContainer
@onready var scrifice: Button = $VBoxContainer/HboxContainer/GridContainer/Scrifice

var current_building

func _ready() -> void:
	hide_menu()
	initialize()
	scrifice.pressed.connect(on_scrifice_button_pressed)

func initialize():
	EmptyButton._grab_foucs()


func deploy(_self):
	current_building = _self
	
	scrifice.grab_focus()

#----------------------------------------------------------------

func on_scrifice_button_pressed():
	if ResorsesManager.check_resorces_good([0,50,0,50,0,50]):
		TempUi.show_text("赢咯")
	else:
		TempUi.show_text("负担不起")

func show_menu():
	position = Vector2(0,0)
	GlobalManager.is_menu_opening = true

func hide_menu():
	position = Vector2(-10000,-10000)
	GlobalManager.is_menu_opening = false
