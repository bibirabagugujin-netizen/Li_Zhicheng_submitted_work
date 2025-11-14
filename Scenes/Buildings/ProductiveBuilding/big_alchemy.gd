extends StanderdBuilding
@onready var activeable_component: Node3D = $ActiveableComponent

@export var mode_1_name:String
@export var mode_2_name:String
@export var mode_3_name:String
@export var mode_4_name:String

@export var producing_metal:int
@export var producing_steel:int
@export var producing_powder:int
@export var producing_gold:int
@export var producing_agate:int
@export var producing_ruby:int

@export_group("saveable")
@export var current_mode_name:String = "n"

func _ready() -> void:
	super()
	activeable_component.active.connect(on_active)
	if current_mode_name == "n":
		change_mode("both_powder_gold")

func on_active(_is_active):
	pass

func functioned():
	if activeable_component.is_active == true:
		ResorsesManager.product_resorces(producing_metal,producing_steel,producing_powder,producing_gold,producing_agate,producing_ruby)

#---------------------------switchabel components
func change_mode(_mode_name):
	current_mode_name = _mode_name
	if current_mode_name == mode_1_name:
		producing_metal = 0
		producing_steel = 0
		producing_powder = 12
		producing_gold = 0
		producing_agate = 0
		producing_ruby = 0
	elif current_mode_name == mode_2_name:
		producing_metal = 0
		producing_steel = 0
		producing_powder = 0
		producing_gold = 7
		producing_agate = 0
		producing_ruby = 0
	elif current_mode_name == mode_3_name:
		producing_metal = 0
		producing_steel = 0
		producing_powder = 8
		producing_gold = 5
		producing_agate = 0
		producing_ruby = 0
