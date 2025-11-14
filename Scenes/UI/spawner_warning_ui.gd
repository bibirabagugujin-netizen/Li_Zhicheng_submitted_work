extends Control

@export var spawners: Array[Node3D]  # 需要追踪的 Spawner 们
@onready var camera = get_viewport().get_camera_3d()

func _process(delta):
	for spawner in spawners:
		update_spawner_indicator(spawner)

func update_spawner_indicator(spawner: Node3D):
	if not camera or not spawner:
		return
	var screen_size = get_viewport_rect().size
	var spawner_pos_3d = spawner.global_position
	var screen_pos = camera.unproject_position(spawner_pos_3d)



	# 计算边界位置（限制在屏幕范围内）
	var clamped_pos = screen_pos.clamp(Vector2(30, 30), screen_size - Vector2(30,30))

	var indicator = spawner.get_node("WarningIndicator")
	indicator.global_position = clamped_pos
