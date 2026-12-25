extends Area2D

const Player = preload("res://scripts/player.gd")


func _ready() -> void:
	body_entered.connect(_on_body_entered)
	var hover := create_tween().set_loops()
	hover.tween_property($Sprite2D, "position:y", -4.0, 0.7)
	hover.tween_property($Sprite2D, "position:y", 0.0, 0.7)


func _on_body_entered(body: Node2D) -> void:
	if not (body is Player) or is_queued_for_deletion():
		return

	Inventory.add_item("access_card")
	queue_free()
