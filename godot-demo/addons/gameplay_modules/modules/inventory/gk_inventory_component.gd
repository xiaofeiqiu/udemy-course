extends Node

signal inventory_changed
signal gold_changed(old_value: int, new_value: int)

@export var starting_gold: int = 0

var gold: int = 0
var items: Dictionary = {}
var restore_order: int = 30


func _ready() -> void:
	if gold == 0 and starting_gold > 0:
		gold = starting_gold


func reset_inventory(new_gold: int = 0) -> void:
	items.clear()
	var old_gold := gold
	gold = new_gold
	gold_changed.emit(old_gold, gold)
	inventory_changed.emit()


func add_gold(amount: int) -> void:
	if amount <= 0:
		return
	var old_gold := gold
	gold += amount
	gold_changed.emit(old_gold, gold)
	inventory_changed.emit()


func spend_gold(amount: int) -> bool:
	if amount <= 0:
		return true
	if gold < amount:
		return false
	var old_gold := gold
	gold -= amount
	gold_changed.emit(old_gold, gold)
	inventory_changed.emit()
	return true


func add_item(item_id: String, amount: int = 1) -> void:
	if item_id.is_empty() or amount <= 0:
		return
	items[item_id] = get_count(item_id) + amount
	inventory_changed.emit()


func remove_item(item_id: String, amount: int = 1) -> bool:
	if item_id.is_empty() or amount <= 0:
		return true
	if get_count(item_id) < amount:
		return false

	items[item_id] = get_count(item_id) - amount
	if int(items[item_id]) <= 0:
		items.erase(item_id)
	inventory_changed.emit()
	return true


func get_count(item_id: String) -> int:
	return int(items.get(item_id, 0))


func get_save_id() -> String:
	return "player.inventory"


func save_state() -> Dictionary:
	var serialized_items := {}
	for item_id in items.keys():
		serialized_items[str(item_id)] = int(items[item_id])
	return {
		"gold": gold,
		"items": serialized_items,
	}


func load_state(data: Dictionary, resolver: Variant = null) -> void:
	var old_gold := gold
	gold = int(data.get("gold", 0))
	items.clear()

	var saved_items: Dictionary = data.get("items", {})
	for item_id in saved_items.keys():
		var count := int(saved_items[item_id])
		if count > 0:
			items[str(item_id)] = count

	gold_changed.emit(old_gold, gold)
	inventory_changed.emit()

