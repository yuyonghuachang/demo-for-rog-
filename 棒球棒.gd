extends Sprite2D



@onready var shader_mat = material as ShaderMaterial

func _process(delta):
	
	shader_mat.set_shader_parameter("rotation", rotation+get_parent().rotation)
