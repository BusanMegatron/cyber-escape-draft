extends Area2D

@export var patrol_offset := Vector2(200, 0)
@export var speed := 100.0
@onready var start := position
@onready var target := start + patrol_offset


func _ready() -> void:
	set_physics_process(false)
	$VisibleOnScreenNotifier2D.screen_entered.connect(_wake_up, CONNECT_ONE_SHOT)
	body_entered.connect(_on_player_entered)


func _physics_process(delta: float) -> void:
	position = position.move_toward(target, speed * delta)
	if position == target:
		target = start if target != start else start + patrol_offset


func _on_player_entered(body: Node2D) -> void:
	if body.has_method("take_damage"):
		body.take_damage()


func _wake_up() -> void:
	print("VisibleOnScreenNotifier2D.screen_entered  /  ", name)
	set_physics_process(true)
