extends NavigationRegion3D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var map = get_navigation_map()
	print(map)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
