extends Node

signal inventory_changed

# Each collected card has its own entry, even when the names match.
var items: Array[String] = []


func add_item(item_name: String) -> void:
	items.append(item_name)
	inventory_changed.emit()


func has_item(item_name: String) -> bool:
	return items.has(item_name)


func clear_inventory() -> void:
	if items.is_empty():
		return

	items.clear()
	inventory_changed.emit()
