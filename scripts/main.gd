extends Node2D

const WALL_SCENE = preload("res://scenes/wall.tscn")
const WALL_SIZE = 40
const CRATE = preload("res://assets/lab/crate.png")

@export_range(1, 2) var level := 1
@export var room_width := 960
@onready var player = $Room/Player
@onready var door = $Room/Door
@onready var terminal = $Room.get_node_or_null("TerminalArea")
@onready var cards_needed: int = $Room/Cards.get_child_count()
var finished := false


func _ready() -> void:
	Inventory.clear_inventory()
	generate_room()
	generate_obstacles()
	$Camera2D.limit_right = room_width + 128
	$HUD.setup(level, cards_needed, player.health)
	player.health_changed.connect($HUD.show_health)
	player.defeated.connect(_on_defeat)
	Inventory.inventory_changed.connect(_check_access)
	door.unlocked.connect(_update_hint)
	door.exit_reached.connect(_on_exit)
	if terminal:
		terminal.activated.connect(_check_access)
		terminal.status_changed.connect(_update_hint)
	_check_access()


func _process(_delta: float) -> void:
	$Camera2D.position.x = player.global_position.x


func _unhandled_input(event: InputEvent) -> void:
	if finished:
		return
	if event.is_action_pressed("restart"):
		get_tree().reload_current_scene()
	elif event.is_action_pressed("ui_cancel"):
		get_tree().change_scene_to_file("res://ui/main_menu.tscn")


func _check_access() -> void:
	var all_cards := Inventory.items.count("access_card") >= cards_needed
	if all_cards and (terminal == null or terminal.active):
		door.unlock()
	_update_hint()


func _update_hint() -> void:
	var message := "Získaj kartu vpravo dole."
	if door.is_open:
		message = "Vojdi do zelenej brány hore v strede."
	elif door.get_node("AnimationPlayer").is_playing():
		message = "Brána sa otvára…"
	elif terminal:
		if terminal.player_nearby and not terminal.active:
			message = "E   /   Aktivuj terminál"
			if terminal.hack and terminal.hack.is_running():
				message = "Zostaň pri termináli…"
		elif Inventory.items.count("access_card") < cards_needed:
			message = "Karty sú vľavo hore a vpravo dole."
		else:
			message = "Nájdi terminál vpravo hore."
	$HUD.set_hint(message)


func _on_exit() -> void:
	# Leave the physics callback before changing the scene.
	if finished:
		return
	finished = true
	if level == 1:
		get_tree().change_scene_to_file.call_deferred("res://scenes/level2.tscn")
	else:
		get_tree().change_scene_to_file.call_deferred("res://ui/victory.tscn")


func _on_defeat() -> void:
	if finished:
		return
	finished = true
	get_tree().paused = true
	$GameOver.show()
	$GameOver/Retry.grab_focus()


func create_wall(pos: Vector2, obstacle := false) -> void:
	var wall = WALL_SCENE.instantiate()
	wall.position = pos
	if obstacle:
		wall.get_node("Visual").texture = CRATE
	$Room/Walls.add_child(wall)


func generate_room() -> void:
	for x in range(20, room_width, WALL_SIZE):
		create_wall(Vector2(x, 20))
		create_wall(Vector2(x, 520))
	for y in range(60, 500, WALL_SIZE):
		create_wall(Vector2(20, y))
		create_wall(Vector2(room_width - 20, y))
	# A final half-block closes the 20 px gap at the bottom.
	for x in [20, room_width - 20]:
		create_wall(Vector2(x, 490))
		var block = $Room/Walls.get_child(-1)
		block.get_node("Visual").scale.y = 0.5
		var shape := RectangleShape2D.new()
		shape.size = Vector2(40, 20)
		block.get_node("CollisionShape2D").shape = shape


func generate_obstacles() -> void:
	if level == 1:
		for x in range(400, 560, WALL_SIZE):
			create_wall(Vector2(x, 160), true)
			create_wall(Vector2(x, 360), true)
		for y in range(200, 320, WALL_SIZE):
			create_wall(Vector2(720, y), true)
	else:
		for y in range(180, 380, WALL_SIZE):
			create_wall(Vector2(300, y), true)
			create_wall(Vector2(1100, y), true)
		for x in range(500, 940, WALL_SIZE):
			create_wall(Vector2(x, 260), true)
		for x in [60, 100, 140, 1300, 1340, 1380]:
			create_wall(Vector2(x, 260), true)
