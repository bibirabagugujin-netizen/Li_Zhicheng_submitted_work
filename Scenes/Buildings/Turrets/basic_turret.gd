extends StanderdBuilding
@onready var activeable_component: Node3D = $DefenceBuildingActiveableComponent

@onready var allies_targeting_component: AlliesTargetingComponent = $AlliesTargetingComponent

@onready var timer: Timer = $Timer


@export var fire_cd:float
@export var basic_damage:int
var modified_damage
@export var projectile :PackedScene
@export var aoe_radius:float

var current_target = null

func _ready() -> void:
	super()

	activeable_component.active.connect(on_active)

#---------------------------每帧调用战斗
func _physics_process(delta: float) -> void:
	combat()

func on_active(_is_active):
	pass

#--------------------------------------------------------------------战斗模块
func combat():
	if DayAndNightManager.current_phase == DayAndNightManager.phase.night&&activeable_component.is_active == true&&is_destoryed == false:
		if current_target !=null&&global_position.distance_to(current_target.global_position)>allies_targeting_component.range:
			current_target = null
		if current_target == null:
			current_target = allies_targeting_component.serch_target()
		
		if current_target != null&&timer.is_stopped():
			fire()

func fire():
	timer.start(fire_cd)
	var projectile_instance = projectile.instantiate()
	modified_damage = basic_damage * ReserchManager.calculate_turret_power()
	projectile_instance.damage = modified_damage
	projectile_instance.position = head.global_position
	projectile_instance.target =current_target
	if aoe_radius!=0:
		projectile_instance.aoe_radius = aoe_radius
	get_tree().root.add_child(projectile_instance)

#-------------------------------------------------------------------------显示射程
@onready var range_ring: RangeRing = $RangeRing

func show_detail():
	super()
	if DayAndNightManager.current_phase == DayAndNightManager.phase.night:
		return
	range_ring.visible = true

func hide_detail():
	super()
	range_ring.visible = false
