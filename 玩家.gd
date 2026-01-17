extends CharacterBody2D


const SPEED = 1000.0
const PUSH_MULTIPLIER = 100.0
@onready var shader_mat = material as ShaderMaterial
var 旋转
var 打击
func _process(delta)-> void:
	# 朝向鼠标方向
	#look_at(get_global_mouse_position())
	shader_mat.set_shader_parameter("rotation", rotation)


func _input(event):
	# 点击鼠标左键相对鼠标向右旋转90度
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
		打击 = true
	else:
		打击 =false



func _physics_process(delta: float) -> void:
	# Add the gravity.

	var directionx := Input.get_axis("ui_left", "ui_right")
	if directionx:
		velocity.x = directionx * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, 500)
		
	var directiony := Input.get_axis("ui_up","ui_down")
	if directiony:
		velocity.y = directiony * SPEED
	else:
		velocity.y = move_toward(velocity.y, 0, 500)
		
	if 打击 :
		旋转 = lerp_angle(rotation, (get_global_mouse_position()-global_position).angle()+deg_to_rad(180),delta*10)
	else:
		旋转 = lerp_angle(rotation, (get_global_mouse_position()-global_position).angle()+deg_to_rad(90),delta*10)
	
	
	rotation = 旋转
	 
	move_and_slide()

	# 检测碰撞并推动物体
	for i in get_slide_collision_count():
		var collision = get_slide_collision(i)
		var body = collision.get_collider()
		if body is RigidBody2D:
			var push_force = PUSH_MULTIPLIER * velocity.length() / SPEED
			#body.apply_impulse( push_force*collision.get_normal(), collision.get_position())


func _碰到玩家(body_rid: RID, body: Node2D, body_shape_index: int, local_shape_index: int) -> void:
	if body == self and body_shape_index== 1:
		print('碰到玩家',body_shape_index)

	pass # Replace with function body.
