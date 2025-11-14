extends Enemy
@onready var animation_player: AnimationPlayer = $Skin/AnimationPlayer
@onready var check_timer: Timer = $CheckTimer

@export var  animation_tree: AnimationTree


@export var projectile:PackedScene


var player :Player
func _ready() -> void:
	super()
	actual_navigation_agent_3d.target_desired_distance = attack_range - 2
	player = get_tree().current_scene.find_child("Player")
	nav_map = actual_navigation_agent_3d.get_navigation_map()
	actual_navigation_agent_3d.velocity_computed.connect(_on_actual_navigation_agent_3d_velocity_computed)
	
	check_timer.wait_time = 0.3
	check_timer.start()
	check_timer.timeout.connect(on_check_timer_timeout)
	

func _process(delta: float) -> void:
	pass


func on_check_timer_timeout():
	if disire_target == null:
		serch_disire_target()
	if enemy_type == Datatype.enemy_types.ground:
		if is_instance_valid(disire_target):
			check_block()
	
	set_target_position()
	
	try_attack()
	if disire_target != null:
		if disire_target.is_destoryed == true:
			disire_target = null

#----------------------------------------------------索敌
@export var priority_allie_type:Datatype.allie_types
@export var player_chasing_radius:float
@export var max_chasing_radius:float
@export var hate_reset_time:float
@onready var hate_reset_timer: Timer = $HateResetTimer

@onready var actual_navigation_agent_3d: NavigationAgent3D = $ActualNavigationAgent3D


var nav_map
var disire_target = null
var current_target
var is_blocked = false
var is_player_hating = false

func check_player():
	if is_instance_valid(player):
		if priority_allie_type != Datatype.allie_types.player:
			if global_position.distance_to(player.global_position)< player_chasing_radius&&hate_reset_timer.is_stopped():
				current_target = player
				is_player_hating = true
			if global_position.distance_to(player.global_position)>max_chasing_radius&&current_target == player:
				clear_hate()
				is_player_hating = false
			var path = NavigationServer3D.map_get_path(nav_map,global_position,player.global_position, true,1)
			var last_distance
			var last_point
			if path.size() >0:
				last_point = path[path.size() - 1]
				last_distance = last_point.distance_to(player.global_position)
				if last_distance>attack_range&&current_target == player:
					clear_hate()
					is_player_hating = false

func clear_hate():	
	hate_reset_timer.start(hate_reset_time)
	current_target = null

func serch_disire_target():
	var min_distance = INF
	var closet_target = null
	var buildings = get_tree().get_nodes_in_group("Buildings")
	if priority_allie_type == Datatype.allie_types.player&&player.is_alive:
		disire_target = player
		return
	
	
	for building in buildings:
		if building.building_type == priority_allie_type&&building.is_destoryed == false:
			var path = NavigationServer3D.map_get_path(nav_map,global_position,building.global_position, true,2)
			var total_distance = 0.0
			for i in range(path.size() - 1):
				total_distance += path[i].distance_to(path[i + 1])
			if total_distance < min_distance:
				min_distance = total_distance
				closet_target = building
	
	if closet_target != null:
		disire_target = closet_target
	
	
	if disire_target == null:
		for building in buildings:
			if building.building_type != Datatype.allie_types.wall&&building.is_destoryed == false:
				var path = NavigationServer3D.map_get_path(nav_map,global_position,building.global_position,true,2)
				var total_distance = 0.0
				#print("global_pos",global_position,"bd_position",building.global_position,"path",path)
				for i in range(path.size() - 1):
					total_distance += path[i].distance_to(path[i + 1])
				if total_distance < min_distance:
					min_distance = total_distance
					closet_target = building
	
		if closet_target != null:	
			disire_target = closet_target
func check_block():
	var path = NavigationServer3D.map_get_path(nav_map,global_position,disire_target.global_position, true,1)
	var last_point = path[path.size() - 1]
	var last_distance = last_point.distance_to(disire_target.global_position)
	if last_distance>attack_range:
		is_blocked = true
	else :
		is_blocked = false
	#print(path)
	#print("lastpoint:",last_point)
	#print("lastdis:",last_distance)
	#print("is_blocked:",is_blocked)

#----------------------------------------------------战斗
@export var attack_type:Datatype.attack_types
@export var attack_range:int
@export var attack_power:int
@export var attack_cd:float
@onready var attack_cd_timer: Timer = $AttackCdTimer

var is_attacking:bool

func try_attack():
	if is_instance_valid(current_target):
		if global_position.distance_to(current_target.global_position)<attack_range&&attack_cd_timer.is_stopped():
			attack()

func attack():
	attack_cd_timer.start(attack_cd)
	animation_tree["parameters/Attack/request"] = AnimationNodeOneShot.ONE_SHOT_REQUEST_FIRE
	if attack_type == Datatype.attack_types.melee:
		melee_attack()
	elif attack_type==Datatype.attack_types.ranged:
		ranged_attack()

func melee_attack():
	if current_target.get("health_component")!= null:
		current_target.health_component.take_damage(attack_power)
	elif current_target.has_method("wall_get_hit"):
		current_target.wall_get_hit(attack_power)

func ranged_attack():
	var projectile_instance = projectile.instantiate()
	projectile_instance.damage = attack_power
	projectile_instance.position = head.global_position
	projectile_instance.target =current_target
	get_tree().root.add_child(projectile_instance)
#----------------------------------------------------移动
@export var move_speed:float
func set_target_position():
	#is_blocked = false
	if is_blocked == false:
		check_player()
		if is_player_hating == false:
			current_target = disire_target
		if  is_instance_valid(current_target): 
			if enemy_type == Datatype.enemy_types.ground:
				actual_navigation_agent_3d.navigation_layers = 1
			elif enemy_type  == Datatype.enemy_types.air:
				actual_navigation_agent_3d.navigation_layers = 4
			actual_navigation_agent_3d.target_position = current_target.global_position+current_target.global_position.direction_to(global_position)*1
	
	if is_blocked == true:
		check_wall()
		check_player()
		if is_player_hating == false&&is_wall_checked == false:
			current_target = disire_target
		if  is_instance_valid(current_target): 
			actual_navigation_agent_3d.navigation_layers = 2
			actual_navigation_agent_3d.target_position = current_target.global_position

func move():
	var next_location = actual_navigation_agent_3d.get_next_path_position()
	var new_velocity = (next_location-global_position).normalized()*move_speed
	actual_navigation_agent_3d.velocity = new_velocity


var is_wall_checked = false
func check_wall():
	var buildings = get_tree().get_nodes_in_group("Buildings")
	for building in buildings:
		if building.building_type == Datatype.allie_types.wall&&global_position.distance_to(building.global_position)<attack_range:
			current_target = building
			is_wall_checked = true
			return
	is_wall_checked = false



func _physics_process(delta: float) -> void:
	move()
	


func _on_actual_navigation_agent_3d_velocity_computed(safe_velocity: Vector3) -> void:
	velocity = safe_velocity
	var direction = Vector3.ZERO
	if velocity.length() > 0.1: 
		direction = -velocity.normalized()
	else :
		if  is_instance_valid(current_target): 
			direction = -(current_target.global_position - global_position).normalized()
	if direction.length()>0.1:
		rotation.y = lerp_angle(rotation.y, atan2(direction.x, direction.z) + PI, 0.1)
	
	if not is_on_floor():
		velocity += get_gravity()
	move_and_slide()
