extends Area2D

signal activated
signal status_changed

var player_nearby := false
var active := false
var hack: Tween


func _ready() -> void:
	body_entered.connect(_on_enter)
	body_exited.connect(_on_leave)
	$Progress.value_changed.connect(_show_percent)


func _on_enter(_body: Node2D) -> void:
	player_nearby = true
	status_changed.emit()


func _on_leave(_body: Node2D) -> void:
	player_nearby = false
	if hack and hack.is_running():
		hack.kill()
		$Progress.value = 0
		$Progress.hide()
	status_changed.emit()


func _unhandled_input(event: InputEvent) -> void:
	if not player_nearby or active or not event.is_action_pressed("interact"):
		return
	if hack and hack.is_running():
		return

	$Progress.show()
	hack = create_tween()
	hack.tween_property($Progress, "value", 100.0, 1.6)
	hack.finished.connect(_on_hack_finished)
	status_changed.emit()


func _show_percent(value: float) -> void:
	$Progress/Percent.text = str(int(value)) + " %"
	if value == 100:
		print("ProgressBar.value_changed  /  100 %")


func _on_hack_finished() -> void:
	print("Tween.finished  /  terminal")
	active = true
	$Progress.hide()
	$Sprite2D.texture = preload("res://assets/lab/terminal1.png")
	activated.emit()
