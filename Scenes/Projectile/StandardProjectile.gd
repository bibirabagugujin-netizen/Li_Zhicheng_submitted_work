extends Node3D

@onready var timer: Timer = $Timer

@export var speed:int
@export var damage:int
@export var life_time:float
@export var max_parabola:int
@export var min_parabola:int

var target
var target_position
var current_direction
var shooting_direction


func _ready() -> void:
	initialize_arrow()

func _physics_process(delta: float) -> void:
	chasing_target(current_direction,speed,delta,target,timer)

func _on_hit_area_area_entered(area: Area3D) -> void:
	if area.get_parent() == target:
		area.get_hit(damage)
		queue_free()

func initialize_arrow():
	timer.start(life_time)
	var distance =global_position.distance_to(target.head.global_position)
	var direaction = (target.head.global_position-global_position).normalized()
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
	if !is_instance_valid(target):
		queue_free()
		return
	
	var distance =global_position.distance_to(target.head.global_position)
	var disired_direction = global_position.direction_to(target.head.global_position)
	v_current_direction = lerp(v_current_direction,disired_direction, clamp(0.6/distance,0.06,0.3))
	current_direction = v_current_direction.normalized()
	global_position+= current_direction * speed * delta
	
	look_at(global_transform.origin + current_direction, Vector3.UP)
	
	if timer.is_stopped():
		queue_free()
