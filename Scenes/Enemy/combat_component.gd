extends Node3D

func _ready() -> void:
	#super()
	
	move_type = get_parent().enemy_type

func _process(delta: float) -> void:
	serch_target()


#----------------------------------------------------索敌
@export var priority_allie_type:Datatype.allie_types
@export var player_chasing_radius:float
@export var max_chasing_radius:float
@export var hate_reset_time:float
@onready var hate_reset_timer: Timer = $HateResetTimer

var current_target

func serch_target():
	print(current_target)
	var min_distance = INF
	var closet_target = null
	var buildings = get_tree().get_nodes_in_group("Buildings")
	var player = get_tree().current_scene.find_child("Player")
	
	if is_instance_valid(player):
		if priority_allie_type != Datatype.allie_types.player:
			if global_position.distance_to(player.global_position)>max_chasing_radius&&current_target == player:
				clear_hate()
			if global_position.distance_to(player.global_position)< player_chasing_radius&&hate_reset_timer.is_stopped():
				current_target =player
				return
		elif priority_allie_type == Datatype.allie_types.player||current_target !=player:
			current_target =player
			return
	
	if current_target == null:
		for building in buildings:
			if building.building_type == priority_allie_type:
				var distance = global_position.distance_to(building.global_position)
				if distance < min_distance:
					closet_target = building
					min_distance = distance
		if closet_target == null:
			for building in buildings:
				var distance = global_position.distance_to(building.global_position)
				if distance < min_distance:
					closet_target = building
					min_distance = distance
		if closet_target != null:
			current_target = closet_target
			return


func clear_hate():
	hate_reset_timer.start(hate_reset_time)
	current_target = null

#----------------------------------------------------战斗
@export var attack_type:Datatype.attack_types
@export var attack_range:int
@export var attack_power:int
@export var attack_cd:float
@onready var attack_cd_timer: Timer = $AttackCdTimer


#----------------------------------------------------移动
@onready var navigation_agent_3d: NavigationAgent3D = $NavigationAgent3D

@export var move_speed:float
var move_type

func _physics_process(delta: float) -> void:
	if  is_instance_valid(current_target): 
		navigation_agent_3d.target_position = current_target.global_position
		var next_location = navigation_agent_3d.get_next_path_position()
		var new_velocity = (next_location-global_position).normalized()*move_speed
		navigation_agent_3d.velocity = new_velocity
