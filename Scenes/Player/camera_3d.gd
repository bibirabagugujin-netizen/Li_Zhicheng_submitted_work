extends Camera3D
@onready var camera_piviot: Node3D = $".."

@export var curve:Curve

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	CameraManager.set_camera(self)

func _input(event: InputEvent) -> void:
	if Input.is_mouse_button_pressed(MOUSE_BUTTON_WHEEL_UP):
		size = size-3
	
	if Input.is_mouse_button_pressed(MOUSE_BUTTON_WHEEL_DOWN):
		size = size+3
	
	size = clamp(size,30,70)
	
	var size_map = curve.sample(remap(size,30,70,0,1))
	position.z =remap(size_map,0,1,30,200)
	camera_piviot.rotation_degrees.x = remap(size_map,0,1,-30,-50)
	
