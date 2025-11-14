class_name Player
extends CharacterBody3D
@onready var health_component: Node3D = $HealthComponent
@onready var head: Node3D = $Head
@onready var cpu_particles_3d: CPUParticles3D = $CPUParticles3D


var is_alive :bool = true


const SPEED = 13.0

const JUMP_VELOCITY = 4.5
func _ready():
	health_component.kill.connect(on_kill)
	health_component.sig_take_damage.connect(on_take_damage)
	DayAndNightManager.night_end.connect(on_night_end)


func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	##if Input.is_action_just_pressed("ui_accept") and is_on_floor():
	##	velocity.y = JUMP_VELOCITY

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var input_dir := Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	var direction := (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	if direction:
		velocity.x = direction.x * SPEED
		velocity.z = direction.z * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		velocity.z = move_toward(velocity.z, 0, SPEED)
	
	velocity = velocity.rotated(Vector3.UP,0.5)
	if velocity !=Vector3.ZERO:
		cpu_particles_3d.emitting = true
	else:
		cpu_particles_3d.emitting = false
	if GlobalManager.is_menu_opening==false:
		move_and_slide()
	
	#----------------------------------------------------------------------------
	if DayAndNightManager.current_phase == DayAndNightManager.phase.night&&Input.is_action_pressed("Interacte"):
		cast_skill()
	if skill_cd.is_stopped() == false:
		skill_cd_progressive_bar.value = skill_cd.time_left
		skill_cd_bar.visible = true
	else:
		skill_cd_bar.visible = false
	combat()
	
	if health_component.current_health <= health_component.modified_health&&regen_timer.is_stopped():
		health_component.current_health += regen_per_sec*delta
		if health_component.current_health >= health_component.modified_health:
			health_component.progress_bar.visible = false
		health_component.progress_bar.value = health_component.current_health

#-------------------------------------------------------------------------------战斗模块
@onready var allies_targeting_component: AlliesTargetingComponent = $AlliesTargetingComponent
@onready var timer: Timer = $Timer
@export var regen_time:float
@export var regen_per_sec:float
@onready var regen_timer: Timer = $RegenTimer

@export var fire_cd:float
@export var projectile :PackedScene
@export var basic_damage:int
var modified_damage
func calculate_dynamic_power_multiply() -> float:
	var statue_buff_power = 0
	for statue in get_tree().get_nodes_in_group("Statue"):
		statue_buff_power+=statue.power_buff
	var dynamic_damage_multiply = 1 + statue_buff_power
	return dynamic_damage_multiply
var current_target = null
func combat():
	if current_target !=null&&global_position.distance_to(current_target.global_position)>allies_targeting_component.range:
		current_target = null
	if DayAndNightManager.current_phase == DayAndNightManager.phase.night&&is_alive == true:
		if current_target == null:
			current_target = allies_targeting_component.serch_target()
		
		if current_target != null&&timer.is_stopped():
			fire()

func fire():
	timer.start(fire_cd)
	var projectile_instance = projectile.instantiate()
	modified_damage = basic_damage * ReserchManager.calculate_player_power() *skill_multiple_power*calculate_dynamic_power_multiply()
	print("reser: ",ReserchManager.calculate_player_power(),"dyn: ",calculate_dynamic_power_multiply())
	projectile_instance.damage = modified_damage
	projectile_instance.position = head.global_position
	projectile_instance.target =current_target
	get_tree().root.add_child(projectile_instance)

func on_kill():
	TempUi.show_text("您被打死啦！")

func on_night_end():
	health_component.initiate_life()

func on_take_damage():
	regen_timer.start(regen_time)
#------------------------------------------------------------------------------skill system
@onready var skill_cd: Timer = $SkillCD
@onready var skill_cd_bar: Sprite3D = $SkillCdBar
@onready var skill_cd_progressive_bar: ProgressBar = $SubViewport2/SkillCdProgressiveBar
@onready var public_timer: Timer = $PublicTimer

var skill_multiple_power = 1


func cast_skill():
	if skill_cd.is_stopped() == true:
		call(SkillManager.current_skill)       
#------------------------------------------------------------------------------skill list
@onready var strong_shoot_projectile = load("res://Scenes/Projectile/StandardProjectile.tscn")
func strong_shoot():
	if is_instance_valid(current_target):
		skill_cd.start(7.0)
		skill_cd_progressive_bar.max_value = 7
		var projectile_instance = strong_shoot_projectile.instantiate()
		modified_damage = 20 * ReserchManager.calculate_player_power() * calculate_dynamic_power_multiply()
		projectile_instance.damage = modified_damage
		projectile_instance.position = head.global_position
		projectile_instance.target =current_target
		get_tree().root.add_child(projectile_instance)




@onready var grenade_projectile = load("res://Scenes/Projectile/GrenadeProjectile.tscn")
func grenade():
	if is_instance_valid(current_target):
		if ResorsesManager.check_resorces_good([0,0,1,0,0,0]):
			ResorsesManager.change_resorces_good([0,0,1,0,0,0],-1)
			skill_cd.start(5.0)
			skill_cd_progressive_bar.max_value = 5
			var projectile_instance = grenade_projectile.instantiate()
			modified_damage = 30 * ReserchManager.calculate_player_power()*calculate_dynamic_power_multiply()
			projectile_instance.damage = modified_damage
			projectile_instance.position = head.global_position
			projectile_instance.target =current_target
			get_tree().root.add_child(projectile_instance)
		else:
			TempUi.show_text("没有足够的资源")

@onready var pray_aura: MeshInstance3D = $PrayAura
func pray():
	if ResorsesManager.check_resorces_good([0,0,0,0,2,0]):
		ResorsesManager.change_resorces_good([0,0,0,0,2,0],-1)
		skill_cd.start(20)
		skill_cd_progressive_bar.max_value = 20
		public_timer.start(10)
		skill_multiple_power = 5
		pray_aura.visible = true
		await public_timer.timeout
		skill_multiple_power = 1
		pray_aura.visible = false
	else:
		TempUi.show_text("没有足够的资源")

#SL---------------------------------------------------------------------
@export var initiate_position:Vector3
func initiate():
	position = initiate_position
