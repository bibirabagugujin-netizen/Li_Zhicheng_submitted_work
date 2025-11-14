extends Enemy
@onready var navigation_agent_3d: NavigationAgent3D = $NavigationAgent3D
@export var player:Player
func _ready() -> void:
	navigation_agent_3d.velocity_computed.connect(on_velocity_computed)

func _physics_process(delta: float) -> void:
	navigation_agent_3d.target_position = player.global_position
	var next_location = navigation_agent_3d.get_next_path_position()
	var new_velocity = (next_location-global_position).normalized()*1
	navigation_agent_3d.velocity = new_velocity

func on_velocity_computed():
	pass
