extends Node2D
@onready var timer: Timer = $Timer
@export var 敌人场景:PackedScene
@onready var 玩家: CharacterBody2D = $"../CharacterBody2D"
@onready var 球: RigidBody2D = $"../RigidBody2D"
@onready var 生成位置: PathFollow2D = $Path2D/PathFollow2D



func _ready() -> void:
	pass
	



func _on_timer_timeout() -> void:
	var 敌人: Node= 敌人场景.instantiate()
	生成位置.progress_ratio = randf()
	敌人.position = 生成位置.position

	
	
	add_child(敌人)
	#敌人.body_shape_entered.connect(Callable(敌人, "_碰到"))
	pass # Replace with function body.
