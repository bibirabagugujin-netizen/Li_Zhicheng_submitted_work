extends DirectionalLight3D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	DayAndNightManager.change_light.connect(on_change_light)
	DayAndNightManager.change_light_angle.connect(on_change_angle)
	light_color = "e6e1d8"
	print(rotation)
	rotation = Vector3(-0.647518,1.691224,0.364775)

func on_change_light(_value):
	light_color = _value

func on_change_angle(x,y,z):
	rotation = Vector3(x,y,z)
