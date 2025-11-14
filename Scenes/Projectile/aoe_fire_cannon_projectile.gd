extends Node3D

@onready var timer: Timer = $Timer
@onready var effect_area: Area3D = $EffectArea
@onready var collision_shape_3d: CollisionShape3D = $EffectArea/CollisionShape3D
@onready var cpu_particles_3d: CPUParticles3D = $CPUParticles3D
@onready var csg_combiner_3d: CSGCombiner3D = $CSGCombiner3D

@export var speed:int
@export var damage:int
@export var life_time:float
@export var max_parabola:int
@export var min_parabola:int
@export var  aoe_radius:float
@export var burning_time:float
@export var burning_damage:float

var target
var target_position
var current_direction
var shooting_direction
var is_exploed :bool = false


func _ready() -> void:
	collision_shape_3d.shape.radius = aoe_radius
	initialize_arrow()

func _physics_process(delta: float) -> void:
	chasing_target(current_direction,speed,delta,target,timer)
	if global_position.distance_to(target_position) < 2&&is_exploed == false:
		is_exploed = true
		deploy_effect_area()
		cpu_particles_3d.global_position = target_position
		cpu_particles_3d.mesh.radius = aoe_radius/2
		cpu_particles_3d.mesh.height = aoe_radius
		cpu_particles_3d.emitting=true
		csg_combiner_3d.visible=false
		cpu_particles_3d.finished.connect(on_finished)

func _on_hit_area_area_entered(area: Area3D) -> void:
	if area.get_parent() == target&&is_exploed == false:
		is_exploed = true
		deploy_effect_area()
		cpu_particles_3d.global_position = target_position
		cpu_particles_3d.mesh.radius = aoe_radius/2
		cpu_particles_3d.mesh.height = aoe_radius
		cpu_particles_3d.emitting=true
		csg_combiner_3d.visible=false
		cpu_particles_3d.finished.connect(on_finished)

func on_finished():
	queue_free()

func deploy_effect_area():
	for area in effect_area.get_overlapping_areas():
		if area.get_parent().is_in_group("Enemy"):
			apply_effect(area)

func apply_effect(unit_area):
	unit_area.get_hit(damage)
	unit_area.get_burn(burning_time,burning_damage)

func initialize_arrow():
	timer.start(life_time)
	target_position = target.head.global_position
	var distance =global_position.distance_to(target_position)
	var direaction = (target_position-global_position).normalized()
	var up = Vector3(0,1,0)
	var axis = direaction.cross(up).normalized()
	var angle
	if distance <0:
		angle = min_parabola
	elif distance >30:
		angle = max_parabola
	else :
		angle = min_parabola + (distance/30)*(max_parabola-min_parabola)
	current_direction = Basis(axis, deg_to_rad(angle)) * direaction

func chasing_target(v_current_direction,speed,delta,target,timer:Timer):

	var distance =global_position.distance_to(target_position)
	var disired_direction = global_position.direction_to(target_position)
	v_current_direction = lerp(v_current_direction,disired_direction, clamp(0.6/distance,0.06,0.3))
	current_direction = v_current_direction.normalized()
	global_position+= current_direction * speed * delta
	
	look_at(global_transform.origin + current_direction, Vector3.UP)
	
	if timer.is_stopped():
		queue_free()
