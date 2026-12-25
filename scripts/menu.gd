extends Control

# Both mouse hover and keyboard navigation select the same button.
func _ready() -> void:
	for button in $Buttons.get_children():
		button.mouse_entered.connect(button.grab_focus)
	$Buttons.get_child(0).grab_focus()


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_cancel") and name != "MainMenu":
		_menu()
	var direction := 0
	if event.is_action_pressed("move_down") or event.is_action_pressed("ui_down"):
		direction = 1
	elif event.is_action_pressed("move_up") or event.is_action_pressed("ui_up"):
		direction = -1
	if direction != 0:
		var button := get_viewport().gui_get_focus_owner()
		var index := button.get_index() if button else 0
		$Buttons.get_child(posmod(index + direction, $Buttons.get_child_count())).grab_focus()


func _start() -> void:
	get_tree().change_scene_to_file("res://scenes/main.tscn")


func _instructions() -> void:
	get_tree().change_scene_to_file("res://ui/instructions.tscn")


func _menu() -> void:
	get_tree().change_scene_to_file("res://ui/main_menu.tscn")


func _quit_game() -> void:
	get_tree().quit()
