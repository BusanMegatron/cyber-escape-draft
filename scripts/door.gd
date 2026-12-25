extends StaticBody2D

signal unlocked
signal exit_reached

var is_open := false


func _ready() -> void:
	$AnimationPlayer.animation_started.connect(_on_open_started)
	$AnimationPlayer.animation_finished.connect(_on_open_finished)
	$ExitArea.body_entered.connect(_on_exit_entered)


func unlock() -> void:
	if not is_open and not $AnimationPlayer.is_playing():
		$AnimationPlayer.play("open")


func _on_open_started(_animation: StringName) -> void:
	$OpenExit.show()


func _on_open_finished(animation: StringName) -> void:
	if animation == &"open":
		$Sprite2D.hide()
		$CollisionShape2D.set_deferred("disabled", true)
		print("AnimationPlayer.animation_finished  /  open")
		is_open = true
		unlocked.emit()


func _on_exit_entered(_body: Node2D) -> void:
	if is_open:
		exit_reached.emit()
