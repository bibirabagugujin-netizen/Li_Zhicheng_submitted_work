extends NavigationRegion3D


func _ready() -> void:
	NavManager.bake_mesh.connect(on_bake_mesh)

func on_bake_mesh():
	print("bake")
	bake_navigation_mesh()
