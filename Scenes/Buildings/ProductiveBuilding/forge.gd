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

func _ready() -> void:
	super()
	activeable_component.active.connect(on_active)

func on_active(_is_active):
	pass

func functioned():
	if activeable_component.is_active == true:
		ResorsesManager.product_resorces(producing_metal,producing_steel,producing_powder,producing_gold,producing_agate,producing_ruby)
