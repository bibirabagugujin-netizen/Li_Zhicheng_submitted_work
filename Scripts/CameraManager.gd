extends Node

var active_camera: Camera3D

func set_camera(camera: Camera3D):
	active_camera = camera

func shake(intensity: float = 0.1, duration: float = 0.5):
	if active_camera:
		var tween = get_tree().create_tween()
		for i in range(5):
			tween.tween_property(active_camera, "position", active_camera.position + Vector3(randf_range(-intensity, intensity), randf_range(-intensity, intensity), 0), 0.05)
			tween.tween_property(active_camera, "position", active_camera.position, 0.05)
