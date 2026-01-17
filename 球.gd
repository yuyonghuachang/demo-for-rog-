extends RigidBody2D


@onready var shader_mat = material as ShaderMaterial
func _ready() -> void:
	pass # Replace with function body.
	
	
	
	
func _process(delta):
	
	shader_mat.set_shader_parameter("rotation", rotation)

func _碰到球(body_rid: RID, body: Node2D, body_shape_index: int, local_shape_index: int) -> void:
	
	
	if body == self :
		var body_shape_owner = body.shape_find_owner(body_shape_index)
		var body_shape_node = body.shape_owner_get_owner(body_shape_owner)

		var local_shape_owner = shape_find_owner(local_shape_index)
		var local_shape_node = shape_owner_get_owner(local_shape_owner)
		print('碰到球',body)
		local_shape_node.free()
