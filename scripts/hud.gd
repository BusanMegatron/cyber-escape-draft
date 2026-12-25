extends CanvasLayer

var cards_needed := 1


func setup(level: int, total: int, health: int) -> void:
	cards_needed = total
	$Sector.text = "01   LABORATÓRIUM" if level == 1 else "02   OCHRANNÁ ZÓNA"
	Inventory.inventory_changed.connect(update_hud)
	update_hud()
	show_health(health)


func update_hud() -> void:
	var count = Inventory.items.count("access_card")
	$Cards.text = "KARTY   %d / %d" % [count, cards_needed]


func show_health(health: int) -> void:
	for i in 3:
		$Health.get_child(i).color = Color("#ff5487") if i < health else Color("#392745")


func set_hint(text: String) -> void:
	$Hint.text = text
