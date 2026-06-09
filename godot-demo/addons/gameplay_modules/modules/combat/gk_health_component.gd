extends Node

signal health_changed(old_value: int, new_value: int)
signal died(source: Node)

@export var max_health: int = 100
@export var invulnerable: bool = false

var current_health: int = 100
var restore_order: int = 20


func _ready() -> void:
	current_health = clampi(current_health, 0, max_health)


func configure(new_max_health: int) -> void:
	max_health = maxi(1, new_max_health)
	current_health = max_health
	health_changed.emit(current_health, current_health)


func apply_damage(amount: int, source: Node = null, meta: Dictionary = {}) -> int:
	if invulnerable or amount <= 0 or not is_alive():
		return 0

	var old_value := current_health
	current_health = maxi(0, current_health - amount)
	var applied := old_value - current_health

	if applied > 0:
		health_changed.emit(old_value, current_health)
		if current_health == 0:
			died.emit(source)

	return applied


func heal(amount: int, source: Node = null) -> int:
	if amount <= 0 or current_health <= 0:
		return 0

	var old_value := current_health
	current_health = mini(max_health, current_health + amount)
	var applied := current_health - old_value

	if applied > 0:
		health_changed.emit(old_value, current_health)

	return applied


func revive(health_value: int = -1) -> void:
	var old_value := current_health
	current_health = max_health if health_value < 0 else clampi(health_value, 1, max_health)
	health_changed.emit(old_value, current_health)


func is_alive() -> bool:
	return current_health > 0


func get_save_id() -> String:
	var owner_name := "health"
	if get_parent() != null:
		owner_name = get_parent().name.to_snake_case()
	return "%s.health" % owner_name


func save_state() -> Dictionary:
	return {
		"max_health": max_health,
		"current_health": current_health,
	}


func load_state(data: Dictionary, resolver: Variant = null) -> void:
	max_health = maxi(1, int(data.get("max_health", max_health)))
	current_health = clampi(int(data.get("current_health", max_health)), 0, max_health)
	health_changed.emit(current_health, current_health)

