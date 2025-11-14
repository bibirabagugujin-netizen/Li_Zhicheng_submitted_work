extends Node3D

class_name RangeRing

@export var r:float
func _ready() -> void:
	call_deferred("show_range")
func show_range():
	var definition:int = 32
	var svp :=SubViewport.new()
	add_child(svp)
	
	svp.transparent_bg = true
	svp.size = Vector2i(2*r*definition,2*r*definition)
	
	var sp2d:= Sprite2D.new()
	var img = Image.create_empty(2*r*definition,2*r*definition,false,Image.FORMAT_RGBA8)
	sp2d.texture = ImageTexture.create_from_image(img)
	
	var shader:ShaderMaterial = load("res://Matirial/RangeRing.tres")
	
	shader.set_shader_parameter("width",0.1/r*0.5)
	sp2d.material = shader
	svp.add_child(sp2d)
	sp2d.centered = false
	svp.render_target_update_mode = svp.UpdateMode.UPDATE_ALWAYS
	await RenderingServer.frame_post_draw
	var texture : Texture = svp.get_texture()
	var decal := Decal.new()
	add_child(decal)
	
	decal.cull_mask = 1<<9
	decal.texture_albedo = ImageTexture.create_from_image(texture.get_image())
	decal.size = Vector3(2*r,20.0,2*r)
	svp.queue_free()
