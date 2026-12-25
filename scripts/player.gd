extends CharacterBody2D

signal health_changed(health: int)
signal defeated

@export var speed: float = 200.0
var health := 3
@onready var start_position := position


func _ready() -> void:
	$Invulnerability.timeout.connect(_on_invulnerability_timeout)


func _physics_process(_delta: float) -> void:
	var direction = Input.get_vector(
		"move_left", "move_right",
		"move_up", "move_down"
	)
	velocity = direction * speed
	move_and_slide()

	if direction.x != 0:
		$Sprite2D.flip_h = direction.x < 0


func take_damage() -> void:
	if not $Invulnerability.is_stopped() or health == 0:
		return
	health -= 1
	health_changed.emit(health)
	if health == 0:
		defeated.emit()
		return

	# Keep collected cards when returning to the spawn point.
	position = start_position
	$Sprite2D.modulate.a = 0.45
	$Invulnerability.start()


func _on_invulnerability_timeout() -> void:
	$Sprite2D.modulate.a = 1.0
