extends Area2D

@export var movement_speed: float = 100.0
@onready var navigation_agent: NavigationAgent2D = get_node("NavigationAgent2D")
@onready var character_body_2d: CharacterBody2D = $"../../CharacterBody2D"

var movement_delta: float

func _ready() -> void:
	navigation_agent.velocity_computed.connect(Callable(_on_velocity_computed))
	#body_shape_entered.connect(_碰到)
func _process(delta: float) -> void:
	set_movement_target(character_body_2d.position)
	



func set_movement_target(movement_target: Vector2):
	navigation_agent.set_target_position(movement_target)
	

func _physics_process(delta):
	# Do not query when the map has never synchronized and is empty.
	if NavigationServer2D.map_get_iteration_id(navigation_agent.get_navigation_map()) == 0:
		return
	if navigation_agent.is_navigation_finished():
		return
	#set_movement_target(character_body_2d.position)
	movement_delta = movement_speed * delta
	var next_path_position: Vector2 = navigation_agent.get_next_path_position()
	var new_velocity: Vector2 = global_position.direction_to(next_path_position) * movement_delta
	if navigation_agent.avoidance_enabled:
		navigation_agent.set_velocity(new_velocity)
	else:
		_on_velocity_computed(new_velocity)

func _on_velocity_computed(safe_velocity: Vector2) -> void:
	global_position = global_position.move_toward(global_position + safe_velocity, movement_delta)


func _碰到(body_rid: RID, body: Node2D, body_shape_index: int, local_shape_index: int) -> void:
	
	
	if body is RigidBody2D :
		var body_shape_owner = body.shape_find_owner(body_shape_index)
		var body_shape_node = body.shape_owner_get_owner(body_shape_owner)

		var local_shape_owner = shape_find_owner(local_shape_index)
		var local_shape_node = shape_owner_get_owner(local_shape_owner)
		print('碰到球',body)
		local_shape_node.get_parent().queue_free()
	if body is CharacterBody2D and body_shape_index== 1:
		print('碰到玩家',body)
		游戏管理.gameover()
