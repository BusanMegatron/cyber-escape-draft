extends CanvasLayer


func _ready() -> void:
	$Retry.mouse_entered.connect($Retry.grab_focus)
	$Menu.mouse_entered.connect($Menu.grab_focus)


func _unhandled_input(event: InputEvent) -> void:
	if not visible:
		return
	if event.is_action_pressed("restart"):
		_retry()
	elif event.is_action_pressed("ui_cancel"):
		_menu()
	elif event.is_action_pressed("move_up") or event.is_action_pressed("move_down"):
		if $Retry.has_focus():
			$Menu.grab_focus()
		else:
			$Retry.grab_focus()


func _retry() -> void:
	get_tree().paused = false
	get_tree().reload_current_scene()


func _menu() -> void:
	get_tree().paused = false
	get_tree().change_scene_to_file("res://ui/main_menu.tscn")
