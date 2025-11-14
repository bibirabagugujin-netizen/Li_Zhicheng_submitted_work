extends CharacterBody3D
class_name Enemy

@export var enemy_type :Datatype.enemy_types
@export var enemy_variation:Datatype.enemy_variations

@onready var health_component: Node3D = $HealthComponent
@onready var head: Node3D = $Head



func _ready() -> void:
	health_component.kill.connect(on_kill)

func on_kill():
	print("i die")
	queue_free()
